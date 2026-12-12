#include "ximage.h"
#include "resource.h"
#include <windowsx.h>
#include <shellapi.h>
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define FS_CLASS L"xImageFullScreenClass"

enum {
    FS_BTN_SAVE = 4101, FS_BTN_SAVEAS, FS_BTN_UNDO, FS_BTN_RESIZE, FS_BTN_CROP,
    FS_BTN_DRAW, FS_BTN_ROTL, FS_BTN_ROTR, FS_BTN_FLIPH, FS_BTN_FLIPV,
    FS_BTN_ADJUST, FS_BTN_FX, FS_BTN_REDEYE, FS_BTN_CLONE, FS_BTN_HEAL, FS_BTN_EXT,
    FS_BTN_FIRST, FS_BTN_PREV, FS_BTN_NEXT, FS_BTN_LAST, FS_BTN_FIT, FS_BTN_100,
    FS_BTN_ZIN, FS_BTN_ZOUT, FS_BTN_TAG, FS_BTN_SLIDE, FS_BTN_DEL, FS_BTN_EXIT, FS_BTN_QUIT,
    FS_BTN_SAVECOM
};

typedef struct {
    int idx;
    XImage *img;
} FsPrefetchSlot;

typedef struct {
    wchar_t **paths;
    int count;
    int idx;
    int nav_dir; /* +1 forward, -1 backward */
    wchar_t folder[MAX_PATH];
    XEditSession session;
    int frame_idx;
    int frame_cnt;
    bool is_mirror;

    HWND canvas;
    HWND top_panel, left_panel, right_panel, bottom_panel;
    HWND top_list;
    HWND right_exif, right_hist, right_comment;
    HWND hud_label;
    bool top_vis, left_vis, right_vis, bottom_vis;
    bool menu_open;
    bool top_list_populated;
    int right_loaded_idx;
    bool right_dirty;

    /* 2-slot background prefetcher for instant prev/next navigation */
    CRITICAL_SECTION pf_cs;
    CONDITION_VARIABLE pf_cv;
    bool pf_ready;
    bool pf_stop;
    int pf_gen;
    int pf_center_idx;
    int pf_dir;
    FsPrefetchSlot pf_slots[2];
    HANDLE pf_thread;
} FsState;

static HWND g_active_fs = NULL;
static wchar_t g_last_fs_path[MAX_PATH] = {0};
static bool g_fs_folder_modified = false;
static XImage *g_last_fs_img = NULL;
static wchar_t g_last_fs_img_path[MAX_PATH] = {0};

static bool fs_confirm(HWND hwnd, FsState *st) {
    if (!st || !st->session.is_dirty) return true;
    if (!xui_confirm_edits(hwnd, &st->session)) return false;
    if (!st->session.is_dirty) g_fs_folder_modified = true;
    return true;
}

bool xui_fullscreen_confirm_edits(void) {
    HWND hwnd = xui_fullscreen_get_active();
    return !hwnd || fs_confirm(hwnd, (FsState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA));
}

void xui_fullscreen_close_active(void) {
    if (g_active_fs && IsWindow(g_active_fs)) {
        SendMessageW(g_active_fs, WM_CLOSE, 0, 0);
    }
}

HWND xui_fullscreen_get_active(void) {
    return (g_active_fs && IsWindow(g_active_fs)) ? g_active_fs : NULL;
}

void xui_fullscreen_get_last_path(wchar_t *out, size_t cap) {
    if (!out || cap == 0) return;
    wcscpy_s(out, cap, g_last_fs_path);
}

bool xui_fullscreen_was_modified(void) {
    return g_fs_folder_modified;
}

XImage *xui_fullscreen_take_last_image(wchar_t *out_path, size_t cap) {
    XImage *im = g_last_fs_img;
    g_last_fs_img = NULL;
    if (out_path && cap > 0) {
        wcscpy_s(out_path, cap, im ? g_last_fs_img_path : L"");
    }
    g_last_fs_img_path[0] = 0;
    return im;
}

static bool fs_is_multiframe_ext(const wchar_t *path) {
    const wchar_t *ext = PathFindExtensionW(path);
    if (!ext || !ext[0]) return false;
    return _wcsicmp(ext, L".gif") == 0 || _wcsicmp(ext, L".tif") == 0 || _wcsicmp(ext, L".tiff") == 0 ||
           _wcsicmp(ext, L".webp") == 0 || _wcsicmp(ext, L".heic") == 0 || _wcsicmp(ext, L".heif") == 0 ||
           _wcsicmp(ext, L".ico") == 0 || _wcsicmp(ext, L".cur") == 0;
}

static int fs_wrap_index(int count, int idx) {
    if (count <= 0) return -1;
    if (idx < 0) return g_settings.wrap_navigation ? count - 1 : -1;
    if (idx >= count) return g_settings.wrap_navigation ? 0 : -1;
    return idx;
}

static void fs_prefetch_invalidate(FsState *st) {
    if (!st || !st->pf_ready) return;
    EnterCriticalSection(&st->pf_cs);
    st->pf_gen++;
    for (int i = 0; i < 2; i++) {
        ximg_free(st->pf_slots[i].img);
        st->pf_slots[i].img = NULL;
        st->pf_slots[i].idx = -1;
    }
    LeaveCriticalSection(&st->pf_cs);
}

static XImage *fs_prefetch_take(FsState *st, int idx) {
    if (!st || !st->pf_ready) return NULL;
    XImage *found = NULL;
    EnterCriticalSection(&st->pf_cs);
    for (int i = 0; i < 2; i++) {
        if (st->pf_slots[i].idx == idx && st->pf_slots[i].img) {
            found = st->pf_slots[i].img;
            st->pf_slots[i].img = NULL;
            st->pf_slots[i].idx = -1;
            break;
        }
    }
    LeaveCriticalSection(&st->pf_cs);
    return found;
}

static DWORD WINAPI fs_prefetch_thread_fn(LPVOID param) {
    FsState *st = (FsState *)param;
    CoInitializeEx(NULL, COINIT_MULTITHREADED);

    for (;;) {
        wchar_t path[MAX_PATH] = {0};
        int target = -1;
        int gen = 0;
        bool auto_rot = true;

        EnterCriticalSection(&st->pf_cs);
        while (!st->pf_stop) {
            if (st->count <= 1 || !st->paths) {
                SleepConditionVariableCS(&st->pf_cv, &st->pf_cs, INFINITE);
                continue;
            }
            int want[2];
            int dir = st->pf_dir >= 0 ? 1 : -1;
            want[0] = fs_wrap_index(st->count, st->pf_center_idx + dir);
            want[1] = fs_wrap_index(st->count, st->pf_center_idx - dir);

            /* Evict slots that are no longer adjacent to center */
            for (int s = 0; s < 2; s++) {
                if (st->pf_slots[s].idx >= 0 &&
                    st->pf_slots[s].idx != want[0] &&
                    st->pf_slots[s].idx != want[1]) {
                    ximg_free(st->pf_slots[s].img);
                    st->pf_slots[s].img = NULL;
                    st->pf_slots[s].idx = -1;
                }
            }

            target = -1;
            for (int k = 0; k < 2; k++) {
                int cand = want[k];
                if (cand < 0 || cand == st->pf_center_idx || cand >= st->count) continue;
                bool have = false;
                for (int s = 0; s < 2; s++) {
                    if (st->pf_slots[s].idx == cand) { have = true; break; }
                }
                if (!have) { target = cand; break; }
            }

            if (target >= 0) {
                wcscpy_s(path, MAX_PATH, st->paths[target]);
                gen = st->pf_gen;
                auto_rot = g_settings.auto_rotate_exif;
                break;
            }
            SleepConditionVariableCS(&st->pf_cv, &st->pf_cs, INFINITE);
        }
        bool stopping = st->pf_stop;
        LeaveCriticalSection(&st->pf_cs);
        if (stopping) break;

        if (target >= 0 && path[0]) {
            XImage *im = ximg_load(path, 0, auto_rot);
            bool stored = false;
            EnterCriticalSection(&st->pf_cs);
            if (!st->pf_stop && gen == st->pf_gen) {
                int slot = -1;
                for (int s = 0; s < 2; s++) {
                    if (st->pf_slots[s].idx < 0) { slot = s; break; }
                }
                if (slot < 0) {
                    ximg_free(st->pf_slots[1].img);
                    slot = 1;
                }
                st->pf_slots[slot].idx = target;
                st->pf_slots[slot].img = im;
                stored = true;
            }
            LeaveCriticalSection(&st->pf_cs);
            if (!stored) ximg_free(im);
        }
    }

    CoUninitialize();
    return 0;
}

static void fs_sync_right_panel(FsState *st) {
    if (!st || st->is_mirror || !st->right_vis) return;
    if (!st->right_dirty && st->right_loaded_idx == st->idx) return;
    st->right_loaded_idx = st->idx;
    st->right_dirty = false;

    if (st->right_hist && st->session.current) {
        XHistogram hist;
        xedit_compute_histogram(st->session.current, &hist);
        xui_hist_set_data(st->right_hist, &hist);
    }

    if (st->right_exif && st->idx >= 0 && st->idx < st->count) {
        const wchar_t *path = st->paths[st->idx];
        XMetadata m;
        xmeta_read(path, &m);
        if (st->session.current) {
            m.width = st->session.current->width;
            m.height = st->session.current->height;
        }
        bool tagged = false; int rating = 0;
        xdb_get_meta(path, &tagged, &rating, NULL);
        wchar_t info[1024];
        _snwprintf_s(info, 1024, _TRUNCATE,
            L"File: %s\r\nSize: %dx%d (%s)\r\nBytes: %lld\r\nCamera: %s %s\r\nDate: %s\r\nExp: %s  %s  ISO %s\r\nTag: %s  Rating: %d/5",
            PathFindFileNameW(path), m.width, m.height, m.format, (long long)m.file_size,
            m.camera_make, m.camera_model, m.date_taken, m.exposure, m.fnumber, m.iso,
            tagged ? L"Yes" : L"No", rating);
        SetWindowTextW(st->right_exif, info);

        if (st->right_comment) {
            wchar_t wcom[1024] = {0};
            MultiByteToWideChar(CP_UTF8, 0, m.jpeg_comment, -1, wcom, 1024);
            SetWindowTextW(st->right_comment, wcom);
            EnableWindow(st->right_comment, xmeta_is_jpeg(path));
        }
    }
}

static void fs_ensure_top_list(FsState *st) {
    if (!st || !st->top_list || st->top_list_populated) return;
    st->top_list_populated = true;
    SendMessageW(st->top_list, WM_SETREDRAW, FALSE, 0);
    SendMessageW(st->top_list, LB_INITSTORAGE, (WPARAM)st->count, (LPARAM)(st->count * 64));
    for (int i = 0; i < st->count; i++) {
        SendMessageW(st->top_list, LB_ADDSTRING, 0, (LPARAM)PathFindFileNameW(st->paths[i]));
    }
    SendMessageW(st->top_list, LB_SETCURSEL, (WPARAM)st->idx, 0);
    SendMessageW(st->top_list, WM_SETREDRAW, TRUE, 0);
}

static void fs_refresh_view(HWND hwnd, FsState *st) {
    (void)hwnd;
    if (!st->session.current) return;
    xui_canvas_set_image(st->canvas, st->session.current, true);

    st->right_dirty = true;
    if (st->right_vis) fs_sync_right_panel(st);

    if (st->hud_label && g_settings.fs_show_filename) {
        wchar_t buf[512];
        const wchar_t *fn = PathFindFileNameW(st->session.source_path);
        const wchar_t *key_hint = g_settings.esc_to_exit
            ? L"Enter: Browser  |  Esc: Exit App"
            : L"Enter/Esc: Browser";
        _snwprintf_s(buf, 512, _TRUNCATE, L"[%d/%d] %s%s  (%dx%d)  |  Arrows: Prev/Next  |  Screen edges: Fly-Out Panels  |  %s",
                     st->idx + 1, st->count > 0 ? st->count : 1, fn, st->session.is_dirty ? L"*" : L"",
                     st->session.current->width, st->session.current->height, key_hint);
        SetWindowTextW(st->hud_label, buf);
    }
    if (st->canvas) UpdateWindow(st->canvas);
}

static void fs_load_index(HWND hwnd, FsState *st, int index, int frame) {
    if (st->count <= 0) return;
    if (!fs_confirm(hwnd, st)) {
        if (st->top_list_populated) SendMessageW(st->top_list, LB_SETCURSEL, st->idx, 0);
        return;
    }
    int prev_idx = st->idx;
    if (index < 0) index = g_settings.wrap_navigation ? st->count - 1 : 0;
    if (index >= st->count) index = g_settings.wrap_navigation ? 0 : st->count - 1;
    st->nav_dir = (index < prev_idx && !(prev_idx == st->count - 1 && index == 0)) ? -1 : 1;
    st->idx = index;

    const wchar_t *path = st->paths[st->idx];
    if (!st->is_mirror && path && path[0]) {
        wcscpy_s(g_last_fs_path, MAX_PATH, path);
    }
    st->frame_cnt = fs_is_multiframe_ext(path) ? ximg_get_frame_count(path) : 1;
    if (frame < 0) frame = st->frame_cnt - 1;
    if (frame >= st->frame_cnt) frame = 0;
    st->frame_idx = frame;

    XImage *loaded = (st->frame_idx == 0) ? fs_prefetch_take(st, st->idx) : NULL;
    if (!loaded) {
        loaded = ximg_load(path, st->frame_idx, g_settings.auto_rotate_exif);
    }
    xsession_free(&st->session);
    if (!loaded) {
        xui_canvas_set_image(st->canvas, NULL, true);
        SetWindowTextW(st->hud_label, L"Could not open this image");
        st->right_dirty = true;
    }
    if (loaded) {
        xsession_init_take(&st->session, loaded, path);
        xui_canvas_set_tool(st->canvas, CANVAS_TOOL_VIEW);
        fs_refresh_view(hwnd, st);

        if (st->frame_idx == 0 && st->frame_cnt > 1) {
            int acnt = 0;
            XAnimFrame *af = ximg_load_animation(path, &acnt);
            if (af && acnt > 1) xui_canvas_set_animation(st->canvas, af, acnt);
        }
    }

    if (st->pf_ready && st->count > 1) {
        EnterCriticalSection(&st->pf_cs);
        st->pf_center_idx = st->idx;
        st->pf_dir = st->nav_dir;
        LeaveCriticalSection(&st->pf_cs);
        WakeConditionVariable(&st->pf_cv);
    }

    if (st->top_list && st->top_list_populated) {
        SendMessageW(st->top_list, LB_SETCURSEL, (WPARAM)st->idx, 0);
    }
}

static void fs_update_flyouts(HWND hwnd, FsState *st, int mx, int my) {
    if (st->is_mirror) return;
    RECT rc; GetClientRect(hwnd, &rc);
    int w = rc.right, h = rc.bottom;

    bool show_top = (my <= 24) || (st->top_vis && my <= 116);
    bool show_left = !show_top && ((mx <= 22) || (st->left_vis && mx <= 190));
    bool show_right = !show_top && ((mx >= w - 22) || (st->right_vis && mx >= w - 290));
    bool show_bot = (my >= h - 24) || (st->bottom_vis && my >= h - 56);

    if (show_top != st->top_vis) {
        st->top_vis = show_top;
        if (show_top) fs_ensure_top_list(st);
        ShowWindow(st->top_panel, show_top ? SW_SHOW : SW_HIDE);
    }
    if (show_left != st->left_vis) { st->left_vis = show_left; ShowWindow(st->left_panel, show_left ? SW_SHOW : SW_HIDE); }
    if (show_right != st->right_vis) {
        st->right_vis = show_right;
        if (show_right) fs_sync_right_panel(st);
        ShowWindow(st->right_panel, show_right ? SW_SHOW : SW_HIDE);
    }
    if (show_bot != st->bottom_vis) { st->bottom_vis = show_bot; ShowWindow(st->bottom_panel, show_bot ? SW_SHOW : SW_HIDE); }
}

static HWND mk_btn(HWND parent, const wchar_t *txt, int id, int x, int y, int w, int h) {
    HWND b = CreateWindowW(L"BUTTON", txt, WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, x, y, w, h, parent, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(b, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
    return b;
}

static LRESULT CALLBACK fs_panel_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    if (msg == WM_DRAWITEM) { xtheme_draw_button((const DRAWITEMSTRUCT *)lp); return TRUE; }
    if (msg == WM_COMMAND) return SendMessageW(GetParent(hwnd), msg, wp, lp);
    if (msg == WM_ERASEBKGND) {
        RECT rc; GetClientRect(hwnd, &rc);
        FillRect((HDC)wp, &rc, g_theme.br_panel_bg);
        return 1;
    }
    if (msg == WM_CTLCOLORSTATIC || msg == WM_CTLCOLORBTN) {
        HDC dc = (HDC)wp;
        SetTextColor(dc, g_theme.text_primary);
        SetBkColor(dc, g_theme.panel_bg);
        return (LRESULT)g_theme.br_panel_bg;
    }
    if (msg == WM_CTLCOLOREDIT || msg == WM_CTLCOLORLISTBOX) {
        HDC dc = (HDC)wp;
        SetTextColor(dc, g_theme.text_primary);
        SetBkColor(dc, g_theme.input_bg);
        return (LRESULT)g_theme.br_input_bg;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

static LRESULT CALLBACK fs_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    FsState *st = (FsState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);

    switch (msg) {
        case WM_CREATE: {
            CREATESTRUCTW *cs = (CREATESTRUCTW *)lp;
            st = (FsState *)cs->lpCreateParams;
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, (LONG_PTR)st);

            RECT rc; GetClientRect(hwnd, &rc);
            int w = rc.right, h = rc.bottom;

            st->canvas = xui_canvas_create(hwnd, cs->hInstance, 4001);
            MoveWindow(st->canvas, 0, 0, w, h, FALSE);

            if (!st->is_mirror) {
                st->hud_label = CreateWindowW(L"STATIC", L"", WS_CHILD | (g_settings.fs_show_filename ? WS_VISIBLE : 0),
                                              12, 8, w - 24, 22, hwnd, NULL, cs->hInstance, NULL);
                SendMessageW(st->hud_label, WM_SETFONT, (WPARAM)g_theme.font_bold, TRUE);

                /* Register theme-aware flyout panel helper class */
                WNDCLASSEXW pwc; memset(&pwc, 0, sizeof(pwc));
                pwc.cbSize = sizeof(pwc); pwc.lpfnWndProc = fs_panel_proc;
                pwc.hInstance = cs->hInstance; pwc.hbrBackground = NULL;
                pwc.lpszClassName = L"xImageFsFlyout";
                RegisterClassExW(&pwc);

                /* TOP FLY-OUT: Image strip (populated lazily on first hover) */
                st->top_panel = CreateWindowExW(WS_EX_TOPMOST, L"xImageFsFlyout", L"", WS_CHILD | WS_BORDER,
                                                0, 0, w, 108, hwnd, NULL, cs->hInstance, NULL);
                st->top_list = CreateWindowW(L"LISTBOX", L"", WS_CHILD | WS_VISIBLE | LBS_MULTICOLUMN | LBS_NOTIFY | WS_HSCROLL,
                                             8, 8, w - 16, 92, st->top_panel, (HMENU)4201, cs->hInstance, NULL);
                SendMessageW(st->top_list, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
                xtheme_style_control(st->top_list, 0);
                SendMessageW(st->top_list, LB_SETCOLUMNWIDTH, 160, 0);
                st->right_loaded_idx = -1;
                st->nav_dir = 1;

                if (st->count > 1) {
                    InitializeCriticalSection(&st->pf_cs);
                    InitializeConditionVariable(&st->pf_cv);
                    st->pf_ready = true;
                    st->pf_slots[0].idx = -1;
                    st->pf_slots[1].idx = -1;
                    st->pf_center_idx = st->idx;
                    st->pf_dir = 1;
                    st->pf_thread = CreateThread(NULL, 0, fs_prefetch_thread_fn, st, 0, NULL);
                    if (st->pf_thread) SetThreadPriority(st->pf_thread, THREAD_PRIORITY_BELOW_NORMAL);
                }

                /* LEFT FLY-OUT: Quick Editing & Retouching */
                int left_h = 494;
                int left_y = 112;
                if (left_y + left_h > h - 54) left_y = h - 54 - left_h;
                if (left_y < 8) left_y = 8;
                st->left_panel = CreateWindowW(L"xImageFsFlyout", L"", WS_CHILD | WS_BORDER,
                                               0, left_y, 184, left_h, hwnd, NULL, cs->hInstance, NULL);
                const struct { const wchar_t *t; int id; } lbtns[] = {
                    {L"Save Edits (Ctrl+S)", FS_BTN_SAVE}, {L"Save As (Quality)...", FS_BTN_SAVEAS},
                    {L"Undo (Ctrl+Z)", FS_BTN_UNDO},       {L"Resize (11 Filters)...", FS_BTN_RESIZE},
                    {L"Crop Board (X)", FS_BTN_CROP},      {L"Draw Board (Ctrl+D)", FS_BTN_DRAW},
                    {L"Rotate Left 90 (L)", FS_BTN_ROTL},  {L"Rotate Right 90 (R)", FS_BTN_ROTR},
                    {L"Flip Horizontal (H)", FS_BTN_FLIPH},{L"Flip Vertical (V)", FS_BTN_FLIPV},
                    {L"Adjust Colors/Levels", FS_BTN_ADJUST},{L"Special Effects...", FS_BTN_FX},
                    {L"Red-Eye Removal", FS_BTN_REDEYE},   {L"Clone Stamp Tool", FS_BTN_CLONE},
                    {L"Healing Brush Tool", FS_BTN_HEAL},  {L"External Editor (E)", FS_BTN_EXT}
                };
                for (int i = 0; i < 16; i++) {
                    mk_btn(st->left_panel, lbtns[i].t, lbtns[i].id, 8, 8 + i * 30, 166, 26);
                }

                /* RIGHT FLY-OUT: EXIF, Histogram, JPEG Comment */
                int right_h = 468;
                int right_y = 112;
                if (right_y + right_h > h - 54) right_y = h - 54 - right_h;
                if (right_y < 8) right_y = 8;
                st->right_panel = CreateWindowW(L"xImageFsFlyout", L"", WS_CHILD | WS_BORDER,
                                                w - 287, right_y, 287, right_h, hwnd, NULL, cs->hInstance, NULL);
                st->right_exif = CreateWindowW(L"STATIC", L"", WS_CHILD | WS_VISIBLE,
                                               10, 8, 265, 155, st->right_panel, NULL, cs->hInstance, NULL);
                SendMessageW(st->right_exif, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
                st->right_hist = xui_hist_create(st->right_panel, cs->hInstance, 4202);
                MoveWindow(st->right_hist, 10, 168, 265, 150, FALSE);
                st->right_comment = CreateWindowExW(WS_EX_CLIENTEDGE, L"EDIT", L"", WS_CHILD | WS_VISIBLE | ES_MULTILINE | ES_AUTOVSCROLL,
                                                    10, 326, 265, 96, st->right_panel, NULL, cs->hInstance, NULL);
                SendMessageW(st->right_comment, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
                xtheme_style_control(st->right_comment, 0);
                mk_btn(st->right_panel, L"Save JPEG Comment (Lossless)", FS_BTN_SAVECOM, 10, 428, 265, 28);

                /* BOTTOM FLY-OUT: Navigation & Controls */
                const wchar_t *quit_lbl = g_settings.esc_to_exit ? L"Quit App (Esc)" : L"Quit App";
                const struct { const wchar_t *t; int id; int w; } bbtns[] = {
                    {L"|<", FS_BTN_FIRST, 36}, {L"< Prev", FS_BTN_PREV, 60}, {L"Next >", FS_BTN_NEXT, 60}, {L">|", FS_BTN_LAST, 36},
                    {L"Fit", FS_BTN_FIT, 42},  {L"100%", FS_BTN_100, 48},    {L"-", FS_BTN_ZOUT, 32},      {L"+", FS_BTN_ZIN, 32},
                    {L"Tag", FS_BTN_TAG, 48},  {L"Slideshow", FS_BTN_SLIDE, 76}, {L"Delete", FS_BTN_DEL, 60},
                    {L"Exit Full Screen (Enter)", FS_BTN_EXIT, 154}, {quit_lbl, FS_BTN_QUIT, 102}
                };
                int bot_w = 18; /* 8px left + 8px right + 2px WS_BORDER */
                for (int i = 0; i < 13; i++) {
                    bot_w += bbtns[i].w + (i > 0 ? 5 : 0);
                }
                int bot_x = (w - bot_w) / 2;
                if (bot_x < 0) bot_x = 0;
                st->bottom_panel = CreateWindowW(L"xImageFsFlyout", L"", WS_CHILD | WS_BORDER,
                                                 bot_x, h - 50, bot_w, 44, hwnd, NULL, cs->hInstance, NULL);
                int bx = 8;
                for (int i = 0; i < 13; i++) {
                    mk_btn(st->bottom_panel, bbtns[i].t, bbtns[i].id, bx, 7, bbtns[i].w, 28);
                    bx += bbtns[i].w + 5;
                }

                SetTimer(hwnd, 99, 60, NULL); /* Poll cursor position for 4-edge flyouts even over child canvas */
            }

            if (st->count > 0) fs_load_index(hwnd, st, st->idx, 0);
            return 0;
        }

        case WM_TIMER:
            if (wp == 99 && st && !st->menu_open) {
                POINT pt;
                GetCursorPos(&pt);
                ScreenToClient(hwnd, &pt);
                fs_update_flyouts(hwnd, st, pt.x, pt.y);
            }
            return 0;

        case WM_CTLCOLORSTATIC: {
            HDC dc = (HDC)wp;
            SetTextColor(dc, g_theme.text_primary);
            SetBkColor(dc, g_theme.win_bg);
            return (LRESULT)g_theme.br_win_bg;
        }

        case WM_APP_NAV_NEXT: if (st) fs_load_index(hwnd, st, st->idx + 1, 0); return 0;
        case WM_APP_NAV_PREV: if (st) fs_load_index(hwnd, st, st->idx - 1, 0); return 0;

        case WM_APP_CANVAS_CONTEXT: {
            if (!st || st->is_mirror || !st->session.current) return 0;
            bool has_path = st->session.source_path[0] != 0;
            bool tagged = false; int rating = 0, ord = 0;
            if (has_path) xdb_get_meta(st->session.source_path, &tagged, &rating, &ord);
            HMENU pop = xui_build_image_context_menu(true, has_path,
                                                     st->session.undo_count > 0,
                                                     st->session.redo_count > 0,
                                                     tagged, rating);
            if (pop) {
                int sx = GET_X_LPARAM(lp);
                int sy = GET_Y_LPARAM(lp);
                st->menu_open = true;
                TrackPopupMenu(pop, TPM_RIGHTBUTTON, sx, sy, 0, hwnd, NULL);
                st->menu_open = false;
                DestroyMenu(pop);
            }
            return 0;
        }

        case WM_APP_RETOUCH_STROKE: {
            XRetouchStroke *s = (XRetouchStroke *)lp;
            if (st && st->session.current && s) {
                XImage *ed = xedit_clone_or_heal(st->session.current, s);
                if (ed) { xsession_commit(&st->session, ed); fs_refresh_view(hwnd, st); }
            }
            free(s);
            return 0;
        }

        case WM_APP_REDEYE_RECT: {
            RECT *rr = (RECT *)lp;
            if (st && st->session.current && rr) {
                XImage *ed = xedit_redeye_removal(st->session.current, rr->left, rr->top, rr->right - rr->left, rr->bottom - rr->top);
                if (ed) { xsession_commit(&st->session, ed); fs_refresh_view(hwnd, st); }
            }
            free(rr);
            return 0;
        }

        case WM_CLOSE:
            if (fs_confirm(hwnd, st)) DestroyWindow(hwnd);
            return 0;

        case WM_KEYDOWN:
            if (!st) break;
            if (wp == VK_ESCAPE) {
                bool ctrl = (GetKeyState(VK_CONTROL) & 0x8000) != 0;
                bool shift = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
                bool alt = (GetKeyState(VK_MENU) & 0x8000) != 0;
                bool is_repeat = ((lp & (1L << 30)) != 0);
                if (ctrl || shift || alt || is_repeat) return 0;
                if (!fs_confirm(hwnd, st)) return 0;
                if (g_settings.esc_to_exit) {
                    PostQuitMessage(0);
                }
                DestroyWindow(hwnd);
                return 0;
            }
            if (wp == VK_RETURN || wp == VK_F11) {
                if ((lp & (1L << 30)) != 0) return 0;
                SendMessageW(hwnd, WM_CLOSE, 0, 0);
                return 0;
            }
            if (wp == VK_RIGHT || wp == VK_DOWN || wp == VK_SPACE || wp == VK_NEXT) {
                if ((GetKeyState(VK_CONTROL) & 0x8000) && st->frame_cnt > 1) fs_load_index(hwnd, st, st->idx, st->frame_idx + 1);
                else fs_load_index(hwnd, st, st->idx + 1, 0);
                return 0;
            }
            if (wp == VK_LEFT || wp == VK_UP || wp == VK_BACK || wp == VK_PRIOR) {
                if ((GetKeyState(VK_CONTROL) & 0x8000) && st->frame_cnt > 1) fs_load_index(hwnd, st, st->idx, st->frame_idx - 1);
                else fs_load_index(hwnd, st, st->idx - 1, 0);
                return 0;
            }
            if (wp == VK_HOME) { fs_load_index(hwnd, st, 0, 0); return 0; }
            if (wp == VK_END)  { fs_load_index(hwnd, st, st->count - 1, 0); return 0; }
            if (wp == VK_OEM_PLUS || wp == VK_ADD) { xui_canvas_zoom_step(st->canvas, 1.25); return 0; }
            if (wp == VK_OEM_MINUS || wp == VK_SUBTRACT) { xui_canvas_zoom_step(st->canvas, 0.8); return 0; }
            if (wp == 'L') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_ROTL, 0); return 0; }
            if (wp == 'R' && (GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_RESIZE, 0); return 0; }
            if (wp == 'R') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_ROTR, 0); return 0; }
            if (wp == 'H') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_FLIPH, 0); return 0; }
            if (wp == 'V') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_FLIPV, 0); return 0; }
            if (wp == 'X') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_CROP, 0); return 0; }
            if (wp == 'E') { SendMessageW(hwnd, WM_COMMAND, FS_BTN_EXT, 0); return 0; }
            if (wp == 'W') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_EXPLORER, 0); return 0; }
            if (wp == VK_F2) { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_RENAME, 0); return 0; }
            if (wp == 'C' && (GetKeyState(VK_CONTROL) & 0x8000)) {
                bool sh = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
                SendMessageW(hwnd, WM_COMMAND, sh ? IDM_EDIT_COPY_FILE : IDM_EDIT_COPY_IMAGE, 0);
                return 0;
            }
            if (wp == 'C') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_COPY_TO, 0); return 0; }
            if (wp == 'M') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_MOVE_TO, 0); return 0; }
            if (wp == 'P' && (GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_PRINT, 0); return 0; }
            if (wp == 'S' && !(GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_SLIDE, 0); return 0; }
            if (wp == 'S' && (GetKeyState(VK_CONTROL) & 0x8000)) {
                bool sh = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
                SendMessageW(hwnd, WM_COMMAND, sh ? FS_BTN_SAVEAS : FS_BTN_SAVE, 0);
                return 0;
            }
            if (wp == 'Z' && (GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_UNDO, 0); return 0; }
            if (wp == 'Y' && (GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_REDO, 0); return 0; }
            if (wp == 'D' && (GetKeyState(VK_CONTROL) & 0x8000)) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_DRAW, 0); return 0; }
            if (wp == 'D') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_EXIF, 0); return 0; }
            if (wp == VK_OEM_5) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_TAG, 0); return 0; }
            if (wp >= '0' && wp <= '5' && !(GetKeyState(VK_CONTROL) & 0x8000)) {
                SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_RATE_0 + (wp - '0'), 0);
                return 0;
            }
            if (wp == VK_DELETE) { SendMessageW(hwnd, WM_COMMAND, FS_BTN_DEL, 0); return 0; }
            break;

        case WM_COMMAND: {
            if (!st) break;
            int id = LOWORD(wp);
            if (id == 4201 && HIWORD(wp) == LBN_SELCHANGE) {
                int sel = (int)SendMessageW(st->top_list, LB_GETCURSEL, 0, 0);
                if (sel >= 0 && sel < st->count && sel != st->idx) fs_load_index(hwnd, st, sel, 0);
                return 0;
            }
            switch (id) {
                case FS_BTN_FIRST: fs_load_index(hwnd, st, 0, 0); break;
                case IDM_VIEW_PREV_IMAGE:
                case FS_BTN_PREV:  fs_load_index(hwnd, st, st->idx - 1, 0); break;
                case IDM_VIEW_NEXT_IMAGE:
                case FS_BTN_NEXT:  fs_load_index(hwnd, st, st->idx + 1, 0); break;
                case FS_BTN_LAST:  fs_load_index(hwnd, st, st->count - 1, 0); break;
                case IDM_VIEW_BEST_FIT:
                case FS_BTN_FIT:   xui_canvas_fit(st->canvas); break;
                case IDM_VIEW_ACTUAL_SIZE:
                case FS_BTN_100:   xui_canvas_actual_size(st->canvas); break;
                case IDM_VIEW_FIT_ACTUAL: xui_canvas_toggle_fit_actual(st->canvas); break;
                case IDM_VIEW_ZOOM_IN:
                case FS_BTN_ZIN:   xui_canvas_zoom_step(st->canvas, 1.25); break;
                case IDM_VIEW_ZOOM_OUT:
                case FS_BTN_ZOUT:  xui_canvas_zoom_step(st->canvas, 0.8); break;
                case IDM_VIEW_FULLSCREEN:
                case FS_BTN_EXIT:  SendMessageW(hwnd, WM_CLOSE, 0, 0); return 0;
                case IDM_FILE_EXIT:
                case FS_BTN_QUIT:  if (fs_confirm(hwnd, st)) { PostQuitMessage(0); DestroyWindow(hwnd); } return 0;
                case IDM_EDIT_UNDO:
                case FS_BTN_UNDO:  if (xsession_undo(&st->session)) fs_refresh_view(hwnd, st); break;
                case IDM_EDIT_REDO: if (xsession_redo(&st->session)) fs_refresh_view(hwnd, st); break;
                case IDM_EDIT_COPY_IMAGE:
                    if (st->session.current) ximg_copy_to_clipboard(hwnd, st->session.current);
                    break;
                case IDM_EDIT_COPY_FILE:
                    if (st->session.source_path[0]) ximg_copy_file_to_clipboard(hwnd, st->session.source_path);
                    break;
                case IDM_EDIT_COPY_PATH:
                    if (st->session.source_path[0]) ximg_copy_text_to_clipboard(hwnd, st->session.source_path);
                    break;
                case IDM_FILE_SAVE:
                case FS_BTN_SAVE:
                    if (st->session.current && st->session.source_path[0]) {
                        if (ximg_save(st->session.current, st->session.source_path, g_settings.default_jpeg_quality)) {
                            xsession_mark_saved(&st->session);
                            g_fs_folder_modified = true;
                            fs_prefetch_invalidate(st);
                            fs_refresh_view(hwnd, st);
                        } else {
                            SendMessageW(hwnd, WM_COMMAND, FS_BTN_SAVEAS, 0);
                        }
                    }
                    break;
                case IDM_FILE_SAVE_AS:
                case FS_BTN_SAVEAS:
                    if (st->session.current) {
                        wchar_t saved[MAX_PATH] = {0};
                        if (xui_dlg_save_as_compare(hwnd, st->session.current, st->session.source_path, saved) && saved[0]) {
                            xsession_mark_saved(&st->session);
                            st->session.saved_copy = _wcsicmp(saved, st->session.source_path) != 0;
                            fs_prefetch_invalidate(st);
                            g_fs_folder_modified = true;
                        }
                    }
                    break;
                case IDM_FILE_COPY_TO:
                case IDM_FILE_MOVE_TO:
                    if (st->session.source_path[0]) {
                        wchar_t dest[MAX_PATH] = {0};
                        if (xui_browse_folder(hwnd, id == IDM_FILE_COPY_TO ? L"Copy To Folder" : L"Move To Folder", dest)) {
                            wchar_t tgt[MAX_PATH];
                            if (_snwprintf_s(tgt, MAX_PATH, _TRUNCATE, L"%s\\%s", dest, PathFindFileNameW(st->session.source_path)) < 0) break;
                            bool move = id == IDM_FILE_MOVE_TO;
                            if (move && !fs_confirm(hwnd, st)) break;
                            if (xui_transfer_file(hwnd, st->session.source_path, tgt, move) && move) {
                                xsession_free(&st->session);
                                g_fs_folder_modified = true;
                                if (st->top_list && st->top_list_populated) {
                                    SendMessageW(st->top_list, LB_DELETESTRING, (WPARAM)st->idx, 0);
                                }
                                if (st->pf_ready) EnterCriticalSection(&st->pf_cs);
                                fs_prefetch_invalidate(st);
                                free(st->paths[st->idx]);
                                memmove(&st->paths[st->idx], &st->paths[st->idx + 1], sizeof(wchar_t *) * (st->count - st->idx - 1));
                                st->count--;
                                if (st->pf_ready) LeaveCriticalSection(&st->pf_cs);
                                if (st->count <= 0) DestroyWindow(hwnd);
                                else fs_load_index(hwnd, st, st->idx < st->count ? st->idx : st->count - 1, 0);
                            }
                        }
                    }
                    break;
                case IDM_FILE_RENAME:
                    if (st->session.source_path[0]) {
                        wchar_t name[MAX_PATH];
                        wcscpy_s(name, MAX_PATH, PathFindFileNameW(st->session.source_path));
                        if (xui_dlg_input_text(hwnd, L"Rename Image", L"New filename:", name, MAX_PATH)) {
                            wchar_t dir[MAX_PATH], np[MAX_PATH];
                            wcscpy_s(dir, MAX_PATH, st->session.source_path);
                            PathRemoveFileSpecW(dir);
                            _snwprintf_s(np, MAX_PATH, _TRUNCATE, L"%s\\%s", dir, name);
                            if (MoveFileW(st->session.source_path, np)) {
                                xdb_rename_entry(st->session.source_path, np);
                                wcscpy_s(st->session.source_path, MAX_PATH, np);
                                wcscpy_s(g_last_fs_path, MAX_PATH, np);
                                if (st->idx >= 0 && st->idx < st->count) {
                                    if (st->pf_ready) EnterCriticalSection(&st->pf_cs);
                                    free(st->paths[st->idx]);
                                    st->paths[st->idx] = _wcsdup(np);
                                    fs_prefetch_invalidate(st);
                                    if (st->pf_ready) LeaveCriticalSection(&st->pf_cs);
                                    if (st->top_list && st->top_list_populated) {
                                        SendMessageW(st->top_list, LB_DELETESTRING, (WPARAM)st->idx, 0);
                                        SendMessageW(st->top_list, LB_INSERTSTRING, (WPARAM)st->idx, (LPARAM)PathFindFileNameW(np));
                                        SendMessageW(st->top_list, LB_SETCURSEL, (WPARAM)st->idx, 0);
                                    }
                                }
                                g_fs_folder_modified = true;
                                fs_refresh_view(hwnd, st);
                            }
                        }
                    }
                    break;
                case IDM_FILE_PRINT:
                    if (st->session.source_path[0]) {
                        const wchar_t *one[1] = { st->session.source_path };
                        xui_dlg_print(hwnd, one, 1);
                    }
                    break;
                case IDM_FILE_EMAIL:
                    if (st->session.source_path[0]) {
                        const wchar_t *one[1] = { st->session.source_path };
                        xui_dlg_email(hwnd, one, 1);
                    }
                    break;
                case IDM_FILE_EXPLORER:
                    if (st->session.source_path[0]) {
                        wchar_t arg[MAX_PATH + 16];
                        _snwprintf_s(arg, MAX_PATH + 16, _TRUNCATE, L"/select,\"%s\"", st->session.source_path);
                        ShellExecuteW(NULL, L"open", L"explorer.exe", arg, NULL, SW_SHOWNORMAL);
                    }
                    break;
                case IDM_EDIT_ROT_LEFT:
                case FS_BTN_ROTL: if (st->session.current) { xsession_commit(&st->session, xedit_rotate90(st->session.current, 3)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_ROT_RIGHT:
                case FS_BTN_ROTR: if (st->session.current) { xsession_commit(&st->session, xedit_rotate90(st->session.current, 1)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_ROT_180: if (st->session.current) { xsession_commit(&st->session, xedit_rotate90(st->session.current, 2)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_FLIP_H:
                case FS_BTN_FLIPH: if (st->session.current) { xsession_commit(&st->session, xedit_flip_h(st->session.current)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_FLIP_V:
                case FS_BTN_FLIPV: if (st->session.current) { xsession_commit(&st->session, xedit_flip_v(st->session.current)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_RESIZE:
                case FS_BTN_RESIZE: if (st->session.current) { XImage *r = xui_dlg_resize(hwnd, st->session.current); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_EDIT_CROP:
                case FS_BTN_CROP:   if (st->session.current) { XImage *r = xui_dlg_crop(hwnd, st->session.current); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_EDIT_DRAW:
                case FS_BTN_DRAW:   if (st->session.current) { XImage *r = xui_dlg_draw(hwnd, st->session.current); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_COLOR_LIGHTING:
                case FS_BTN_ADJUST: if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 0, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_COLOR_ADJUST:    if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 1, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_COLOR_LEVELS:    if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 2, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_COLOR_CURVES:    if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 3, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_SHARPEN_BLUR: if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 4, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_DROPSHADOW:
                case FS_BTN_FX:           if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_FRAMING:      if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_FRAMING); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_BUMPMAP:      if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_BUMPMAP); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_SKETCH:       if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_SKETCH); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_OILPAINT:     if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_OILPAINT); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_FX_LENS:         if (st->session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, st->session.current, 5, SPECIAL_FX_LENS); if (r) { xsession_commit(&st->session, r); fs_refresh_view(hwnd, st); } } break;
                case IDM_COLOR_GRAYSCALE:     if (st->session.current) { xsession_commit(&st->session, xedit_color_effect(st->session.current, COLOR_FX_GRAYSCALE)); fs_refresh_view(hwnd, st); } break;
                case IDM_COLOR_SEPIA:         if (st->session.current) { xsession_commit(&st->session, xedit_color_effect(st->session.current, COLOR_FX_SEPIA)); fs_refresh_view(hwnd, st); } break;
                case IDM_COLOR_NEGATIVE:      if (st->session.current) { xsession_commit(&st->session, xedit_color_effect(st->session.current, COLOR_FX_NEGATIVE)); fs_refresh_view(hwnd, st); } break;
                case IDM_COLOR_AUTO_COLOR:    if (st->session.current) { xsession_commit(&st->session, xedit_color_effect(st->session.current, COLOR_FX_AUTO_COLOR)); fs_refresh_view(hwnd, st); } break;
                case IDM_COLOR_AUTO_CONTRAST: if (st->session.current) { xsession_commit(&st->session, xedit_color_effect(st->session.current, COLOR_FX_AUTO_CONTRAST)); fs_refresh_view(hwnd, st); } break;
                case IDM_EDIT_REDEYE:
                case FS_BTN_REDEYE: xui_canvas_set_tool(st->canvas, CANVAS_TOOL_REDEYE); break;
                case IDM_EDIT_CLONE:
                case FS_BTN_CLONE:  xui_canvas_set_tool(st->canvas, CANVAS_TOOL_CLONE); break;
                case IDM_EDIT_HEAL:
                case FS_BTN_HEAL:   xui_canvas_set_tool(st->canvas, CANVAS_TOOL_HEAL); break;
                case IDM_EDIT_POINTER: xui_canvas_set_tool(st->canvas, CANVAS_TOOL_VIEW); break;
                case IDM_EDIT_EXIF:
                    if (st->session.source_path[0]) xui_dlg_exif_comment(hwnd, st->session.source_path);
                    break;
                case IDM_EDIT_EXT_EDITOR:
                case FS_BTN_EXT:    if (g_settings.editor_count > 0 && st->session.source_path[0]) xexternal_launch(&g_settings.editors[0], st->session.source_path); break;
                case IDM_CREATE_WALL_FILL:
                    if (st->session.source_path[0]) xcreate_set_wallpaper(st->session.source_path, 0);
                    break;
                case IDM_CREATE_WALL_FIT:
                    if (st->session.source_path[0]) xcreate_set_wallpaper(st->session.source_path, 1);
                    break;
                case IDM_CREATE_WALL_CENTER:
                    if (st->session.source_path[0]) xcreate_set_wallpaper(st->session.source_path, 2);
                    break;
                case IDM_VIEW_TAG_TOGGLE:
                case FS_BTN_TAG:
                    if (st->session.source_path[0]) {
                        bool t = false;
                        xdb_get_meta(st->session.source_path, &t, NULL, NULL);
                        if (!xdb_update(st->session.source_path, !t, 0, 0, XDB_TAG)) {
                            xui_msgbox(hwnd, L"Could not save the tag.", L"xImage", MB_OK | MB_ICONWARNING);
                            break;
                        }
                        g_fs_folder_modified = true;
                        st->right_dirty = true;
                        if (st->right_vis) fs_sync_right_panel(st);
                    }
                    break;
                case IDM_VIEW_RATE_0: case IDM_VIEW_RATE_1: case IDM_VIEW_RATE_2:
                case IDM_VIEW_RATE_3: case IDM_VIEW_RATE_4: case IDM_VIEW_RATE_5:
                    if (st->session.source_path[0]) {
                        if (!xdb_update(st->session.source_path, false, id - IDM_VIEW_RATE_0, 0, XDB_RATING)) {
                            xui_msgbox(hwnd, L"Could not save the rating.", L"xImage", MB_OK | MB_ICONWARNING);
                            break;
                        }
                        g_fs_folder_modified = true;
                        st->right_dirty = true;
                        if (st->right_vis) fs_sync_right_panel(st);
                    }
                    break;
                case IDM_TOOLS_SLIDESHOW:
                case FS_BTN_SLIDE:
                    xui_dlg_slideshow(hwnd, (const wchar_t **)st->paths, st->count);
                    break;
                case IDM_FILE_DELETE:
                case FS_BTN_DEL:
                    if (st->count > 0 && st->session.current && xui_msgbox(hwnd, L"Delete current image?", L"xImage", MB_YESNO | MB_ICONWARNING) == IDYES) {
                        if (!fs_confirm(hwnd, st)) break;
                        if (!DeleteFileW(st->paths[st->idx])) {
                            xui_msgbox(hwnd, L"Could not delete this image.", L"xImage", MB_OK | MB_ICONWARNING);
                            break;
                        }
                        xdb_remove(st->paths[st->idx]);
                        xsession_free(&st->session);
                        g_fs_folder_modified = true;
                        if (st->top_list && st->top_list_populated) {
                            SendMessageW(st->top_list, LB_DELETESTRING, (WPARAM)st->idx, 0);
                        }
                        if (st->pf_ready) EnterCriticalSection(&st->pf_cs);
                        if (st->pf_ready) {
                            st->pf_gen++;
                            for (int i = 0; i < 2; i++) {
                                ximg_free(st->pf_slots[i].img);
                                st->pf_slots[i].img = NULL;
                                st->pf_slots[i].idx = -1;
                            }
                        }
                        free(st->paths[st->idx]);
                        memmove(&st->paths[st->idx], &st->paths[st->idx + 1], sizeof(wchar_t *) * (st->count - st->idx - 1));
                        st->count--;
                        if (st->pf_ready) LeaveCriticalSection(&st->pf_cs);
                        if (st->count <= 0) DestroyWindow(hwnd);
                        else fs_load_index(hwnd, st, st->idx < st->count ? st->idx : st->count - 1, 0);
                    }
                    break;
                case FS_BTN_SAVECOM:
                    if (st->right_comment && xmeta_is_jpeg(st->session.source_path)) {
                        wchar_t wcom[1024]; char u8[4096];
                        GetWindowTextW(st->right_comment, wcom, 1024);
                        bool ok = WideCharToMultiByte(CP_UTF8, 0, wcom, -1, u8, sizeof(u8), NULL, NULL) > 0 &&
                                  xmeta_write_jpeg_comment_lossless(st->session.source_path, u8);
                        xui_msgbox(hwnd, ok ? L"JPEG comment saved losslessly." : L"Could not save the comment.",
                                   L"xImage", MB_OK | (ok ? MB_ICONINFORMATION : MB_ICONWARNING));
                    }
                    break;
            }
            SetFocus(hwnd);
            return 0;
        }

        case WM_DESTROY:
            if (g_active_fs == hwnd) g_active_fs = NULL;
            if (st) {
                KillTimer(hwnd, 99);
                if (st->pf_ready) {
                    EnterCriticalSection(&st->pf_cs);
                    st->pf_stop = true;
                    st->pf_gen++;
                    LeaveCriticalSection(&st->pf_cs);
                    WakeAllConditionVariable(&st->pf_cv);
                    if (st->pf_thread) {
                        WaitForSingleObject(st->pf_thread, INFINITE);
                        CloseHandle(st->pf_thread);
                        st->pf_thread = NULL;
                    }
                    for (int i = 0; i < 2; i++) {
                        ximg_free(st->pf_slots[i].img);
                        st->pf_slots[i].img = NULL;
                    }
                    DeleteCriticalSection(&st->pf_cs);
                    st->pf_ready = false;
                }
                if (!st->is_mirror && st->session.current && !st->session.is_dirty && !st->session.saved_copy && st->session.source_path[0]) {
                    ximg_free(g_last_fs_img);
                    g_last_fs_img = st->session.current;
                    st->session.current = NULL;
                    wcscpy_s(g_last_fs_img_path, MAX_PATH, st->session.source_path);
                }
                xsession_free(&st->session);
                for (int i = 0; i < st->count; i++) free(st->paths[i]);
                free(st->paths);
                free(st);
                SetWindowLongPtrW(hwnd, GWLP_USERDATA, 0);
            }
            return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

static void register_fs_class(HINSTANCE hInst) {
    static bool done = false;
    if (done) return;
    done = true;
    WNDCLASSEXW wc; memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.lpfnWndProc = fs_wndproc;
    wc.hInstance = hInst;
    wc.hIcon = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                 GetSystemMetrics(SM_CXICON), GetSystemMetrics(SM_CYICON), LR_DEFAULTCOLOR);
    wc.hIconSm = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                   GetSystemMetrics(SM_CXSMICON), GetSystemMetrics(SM_CYSMICON), LR_DEFAULTCOLOR);
    wc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    wc.hbrBackground = (HBRUSH)GetStockObject(BLACK_BRUSH);
    wc.lpszClassName = FS_CLASS;
    RegisterClassExW(&wc);
}

void xui_fullscreen_open(HWND owner, const wchar_t **paths, int count, int start_idx, const wchar_t *folder, const RECT *monitor_rect) {
    HINSTANCE hInst = GetModuleHandleW(NULL);
    register_fs_class(hInst);

    FsState *st = (FsState *)calloc(1, sizeof(FsState));
    st->count = count;
    st->idx = start_idx;
    if (folder) wcscpy_s(st->folder, MAX_PATH, folder);
    if (count > 0) {
        st->paths = (wchar_t **)calloc((size_t)count, sizeof(wchar_t *));
        for (int i = 0; i < count; i++) st->paths[i] = _wcsdup(paths[i]);
    }

    int x = 0, y = 0, w = GetSystemMetrics(SM_CXSCREEN), h = GetSystemMetrics(SM_CYSCREEN);
    if (monitor_rect) { x = monitor_rect->left; y = monitor_rect->top; w = monitor_rect->right - monitor_rect->left; h = monitor_rect->bottom - monitor_rect->top; }

    g_last_fs_path[0] = 0;
    g_fs_folder_modified = false;
    ximg_free(g_last_fs_img);
    g_last_fs_img = NULL;
    g_last_fs_img_path[0] = 0;
    if (count > 0 && start_idx >= 0 && start_idx < count && paths[start_idx]) {
        wcscpy_s(g_last_fs_path, MAX_PATH, paths[start_idx]);
    }
    bool owner_vis = (owner && IsWindowVisible(owner));
    DWORD ex_style = WS_EX_TOPMOST | (owner_vis ? 0 : WS_EX_APPWINDOW);
    HWND hwnd = CreateWindowExW(ex_style, FS_CLASS, L"xImage Full Screen", WS_POPUP | WS_VISIBLE,
                                x, y, w, h, owner, NULL, hInst, st);
    g_active_fs = hwnd;
    xtheme_apply_window(hwnd);
    BringWindowToTop(hwnd);
    SetActiveWindow(hwnd);
    SetForegroundWindow(hwnd);
    SetFocus(hwnd);

    /* Modal message loop for full-screen session */
    if (owner) EnableWindow(owner, FALSE);
    MSG msg;
    while (IsWindow(hwnd) && GetMessageW(&msg, NULL, 0, 0)) {
        if (msg.message == WM_KEYDOWN && (msg.hwnd == hwnd || IsChild(hwnd, msg.hwnd))) {
            FsState *fst = (FsState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
            bool in_comment = (fst && fst->right_comment && msg.hwnd == fst->right_comment);
            if (!in_comment || msg.wParam == VK_ESCAPE) {
                SendMessageW(hwnd, WM_KEYDOWN, msg.wParam, msg.lParam);
                continue;
            }
        }
        TranslateMessage(&msg);
        DispatchMessageW(&msg);
    }
    if (g_active_fs == hwnd) g_active_fs = NULL;
    MSG qm;
    bool quitting = PeekMessageW(&qm, NULL, WM_QUIT, WM_QUIT, PM_NOREMOVE) != FALSE;
    if (owner) {
        EnableWindow(owner, TRUE);
        if (!quitting && IsWindowVisible(owner)) SetForegroundWindow(owner);
    }
}

HWND xui_fullscreen_open_mirror(HWND owner, const RECT *monitor_rect) {
    HINSTANCE hInst = GetModuleHandleW(NULL);
    register_fs_class(hInst);
    FsState *st = (FsState *)calloc(1, sizeof(FsState));
    st->is_mirror = true;
    int x = monitor_rect->left, y = monitor_rect->top;
    int w = monitor_rect->right - monitor_rect->left, h = monitor_rect->bottom - monitor_rect->top;
    HWND hwnd = CreateWindowExW(0, FS_CLASS, L"xImage Secondary Monitor", WS_POPUP | WS_VISIBLE,
                                x, y, w, h, owner, NULL, hInst, st);
    xtheme_apply_window(hwnd);
    return hwnd;
}

void xui_fullscreen_mirror_show(HWND fs_hwnd, const wchar_t *path) {
    if (!fs_hwnd || !IsWindow(fs_hwnd) || !path) return;
    FsState *st = (FsState *)GetWindowLongPtrW(fs_hwnd, GWLP_USERDATA);
    if (!st) return;
    XImage *im = ximg_load(path, 0, g_settings.auto_rotate_exif);
    if (im) {
        xui_canvas_set_image(st->canvas, im, true);
        ximg_free(im);
    }
}
