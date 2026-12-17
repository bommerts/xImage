#include "ximage.h"
#include "resource.h"
#include <commctrl.h>
#include <commdlg.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <shellapi.h>
#include <windowsx.h>
#include <wincodec.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#define MAIN_CLASS   L"xImageMainClass"
#define THUMB_CLASS  L"xImageThumbGridClass"
#define STATUS_CLASS L"xImageStatusBarClass"
#define XIMAGE_COPYDATA_OPEN_PATH 0x58494D47u
#define MAX_THUMB_WORKERS 12
#define THUMB_REPAINT_TIMER_ID 88
#define UPDATE_CHECK_TIMER_ID  89
#define UPDATE_DEFER_TIMER_ID  90
#define UPDATE_POLL_INTERVAL_MS (5U * 60U * 1000U)
#define XTHUMB_MEM_BUDGET_BYTES (256ULL * 1024ULL * 1024ULL)

typedef struct {
    LONG gen;
    int vis_idx;
    int frame_idx;
    int frame_cnt;
    wchar_t path[MAX_PATH];
    XImage *img;
    XHistogram hist;
    XAnimFrame *anim;
    int anim_count;
} PreviewLoadResult;

enum {
    IDC_BTN_UP = 2001, IDC_BTN_REFRESH, IDC_BTN_FS, IDC_BTN_COMPARE, IDC_BTN_SLIDE,
    IDC_BTN_ROTL, IDC_BTN_ROTR, IDC_BTN_CROP, IDC_BTN_DRAW, IDC_BTN_BATCH,
    IDC_BTN_CAPTURE, IDC_BTN_PRINT, IDC_BTN_THEME, IDC_BTN_SETTINGS,
    IDC_ADDR_EDIT, IDC_ADDR_GO,
    IDC_FILTER_EDIT, IDC_CHK_TAGGED, IDC_CMB_RATING, IDC_CMB_SORT, IDC_BTN_SORTDIR, IDC_THUMB_SLIDER,
    IDC_TREE, IDC_PREVIEW_CANVAS, IDC_HISTOGRAM, IDC_THUMB_GRID, IDC_STATUSBAR
};

typedef struct {
    HWND hwnd;
    HINSTANCE hInst;

    HWND addr_edit, filter_edit, chk_tagged, cmb_rating, cmb_sort, btn_sortdir, thumb_slider, btn_theme;
    HWND tree, preview_canvas, histogram, thumb_grid, statusbar;
    HWND mirror_fs;

    wchar_t current_folder[MAX_PATH];
    wchar_t tree_root[MAX_PATH];
    bool tree_syncing;
    bool tree_user_nav;

    XBrowserItem *all_items;
    int all_count;
    int *vis_indices;
    int vis_count;
    int selected_vis;
    bool *selected_flags; /* multi-selection aligned with vis_indices */
    int scroll_y;

    XEditSession session;
    XImage *preview_thumb;
    int frame_idx;
    int frame_cnt;

    XUpdateRelease pending_update;
    bool has_pending_update;
    bool update_check_inflight;
    bool update_prompt_open;
    XUpdateRelease deferred_update;
    bool has_deferred_update;
    wchar_t status_parts[4][256];

    /* Multi-threaded background thumbnail worker pool */
    CRITICAL_SECTION thumb_cs;
    CONDITION_VARIABLE thumb_cv;
    bool thumb_cs_ready;
    HANDLE thumb_threads[MAX_THUMB_WORKERS];
    int thumb_worker_count;
    volatile LONG thumb_gen;
    volatile LONG thumb_stop;
    volatile LONG thumb_repaint_pending;
    bool thumb_repaint_timer_active;
    bool thumb_repaint_dirty;
    int thumb_active_workers;
    volatile LONG vis_first_hint;
    volatile LONG vis_last_hint;
    int ring_down;
    int ring_up;
    uint64_t thumb_mem_bytes;
    XImage **retired_thumbs;
    int retired_count;
    int retired_cap;
    volatile LONG in_live_resize;
    bool last_was_maximized;

    /* Dedicated async preview loader thread */
    CRITICAL_SECTION prev_cs;
    CONDITION_VARIABLE prev_cv;
    bool prev_cs_ready;
    HANDLE prev_thread;
    bool prev_stop;
    LONG prev_gen;
    bool prev_pending;
    wchar_t prev_req_path[MAX_PATH];
    int prev_req_frame;
    int prev_req_vis_idx;

    /* Reusable backbuffer, scroll cache & cached theme GDI objects */
    HDC thumb_buf_dc;
    HBITMAP thumb_buf_bm;
    HGDIOBJ thumb_buf_old;
    int thumb_buf_w, thumb_buf_h;
    int last_sb_max, last_sb_page, last_sb_pos;
    HPEN grid_pen_sel;
    HPEN grid_pen_norm;
    HBRUSH grid_br_cbg;
    HBRUSH grid_br_tag1;
    HBRUSH grid_br_tag0;
    HBRUSH grid_br_star;
    HBRUSH grid_br_ftab;
    HBRUSH grid_br_fbod;
    HBRUSH grid_br_fhi;

    /* Deferred open-to-fullscreen path (Explorer double-click & single-instance handoff) */
    wchar_t pending_open_path[MAX_PATH];
    int pending_show_cmd;
} AppState;

static AppState g_app;

static void join_path(wchar_t *out, size_t cap, const wchar_t *dir, const wchar_t *child) {
    if (!out || cap == 0) return;
    if (!dir || !dir[0]) { wcscpy_s(out, cap, child ? child : L""); return; }
    size_t len = wcslen(dir);
    if (len > 0 && (dir[len - 1] == L'\\' || dir[len - 1] == L'/')) {
        _snwprintf_s(out, cap, _TRUNCATE, L"%s%s", dir, child ? child : L"");
    } else {
        _snwprintf_s(out, cap, _TRUNCATE, L"%s\\%s", dir, child ? child : L"");
    }
}

static bool normalize_folder_path(const wchar_t *in, wchar_t *out, size_t cap) {
    return xsettings_normalize_path(in, out, cap);
}

static uint64_t filetime_to_u64(FILETIME ft) {
    return ((uint64_t)ft.dwHighDateTime << 32) | (uint64_t)ft.dwLowDateTime;
}

static void thumb_retire_locked(XImage *old_thumb) {
    if (!old_thumb) return;
    if (g_app.retired_count >= g_app.retired_cap) {
        int ncap = g_app.retired_cap ? g_app.retired_cap * 2 : 64;
        XImage **nr = (XImage **)realloc(g_app.retired_thumbs, sizeof(XImage *) * (size_t)ncap);
        if (!nr) return;
        g_app.retired_thumbs = nr;
        g_app.retired_cap = ncap;
    }
    g_app.retired_thumbs[g_app.retired_count++] = old_thumb;
}

/* Must only be called on the UI thread when no paint snapshot is in flight */
static void thumb_drain_retired_ui(void) {
    XImage **local = NULL;
    int count = 0;
    if (g_app.thumb_cs_ready) EnterCriticalSection(&g_app.thumb_cs);
    if (g_app.retired_count > 0) {
        local = g_app.retired_thumbs;
        count = g_app.retired_count;
        g_app.retired_thumbs = NULL;
        g_app.retired_count = 0;
        g_app.retired_cap = 0;
    }
    if (g_app.thumb_cs_ready) LeaveCriticalSection(&g_app.thumb_cs);
    for (int i = 0; i < count; i++) ximg_free(local[i]);
    free(local);
}

/* Enforce in-memory thumbnail RAM budget by evicting items farthest from viewport (UI thread only) */
static void thumb_evict_distant_ui(void) {
    if (g_app.thumb_mem_bytes <= XTHUMB_MEM_BUDGET_BYTES) return;
    if (!g_app.thumb_cs_ready) return;

    uint64_t target = (XTHUMB_MEM_BUDGET_BYTES * 3ULL) / 4ULL;
    EnterCriticalSection(&g_app.thumb_cs);
    if (g_app.thumb_mem_bytes > XTHUMB_MEM_BUDGET_BYTES &&
        g_app.vis_count > 0 && g_app.vis_indices && g_app.all_items) {
        int first = (int)g_app.vis_first_hint;
        int last = (int)g_app.vis_last_hint;
        int keep_lo = first - 64;
        int keep_hi = last + 64;
        int center = (first + last) / 2;

        /* Evict from whichever outer end is farther from the viewport center */
        int lo = 0;
        int hi = g_app.vis_count - 1;
        while (g_app.thumb_mem_bytes > target && (lo < keep_lo || hi > keep_hi)) {
            int pick = -1;
            int dist_lo = (lo < keep_lo) ? (center - lo) : -1;
            int dist_hi = (hi > keep_hi) ? (hi - center) : -1;
            if (dist_lo >= dist_hi && dist_lo >= 0) pick = lo++;
            else if (dist_hi >= 0) pick = hi--;
            else break;

            if (pick >= 0 && pick < g_app.vis_count) {
                int ai = g_app.vis_indices[pick];
                if (ai >= 0 && ai < g_app.all_count) {
                    XBrowserItem *it = &g_app.all_items[ai];
                    if (it->thumb && it->thumb_state == THUMB_READY) {
                        uint64_t bytes = (uint64_t)it->thumb->stride * (uint64_t)it->thumb->height;
                        if (g_app.thumb_mem_bytes >= bytes) g_app.thumb_mem_bytes -= bytes;
                        else g_app.thumb_mem_bytes = 0;
                        thumb_retire_locked(it->thumb);
                        it->thumb = NULL;
                        it->thumb_state = THUMB_NONE;
                        it->thumb_loaded = false;
                    }
                }
            }
        }
    }
    LeaveCriticalSection(&g_app.thumb_cs);
    thumb_drain_retired_ui();
}

static void thumb_update_viewport_hints_locked(int first, int last) {
    if (first < 0) first = 0;
    if (g_app.vis_count <= 0) {
        g_app.vis_first_hint = 0;
        g_app.vis_last_hint = 0;
        g_app.ring_down = 0;
        g_app.ring_up = -1;
        return;
    }
    if (first >= g_app.vis_count) first = g_app.vis_count - 1;
    if (last < first) last = first;
    if (last >= g_app.vis_count) last = g_app.vis_count - 1;

    if ((int)g_app.vis_first_hint != first || (int)g_app.vis_last_hint != last) {
        g_app.vis_first_hint = first;
        g_app.vis_last_hint = last;
        g_app.ring_down = last + 1;
        g_app.ring_up = first - 1;
    }
}

static void thumb_wake_workers(void) {
    if (g_app.thumb_cs_ready) {
        WakeAllConditionVariable(&g_app.thumb_cv);
    }
}

static void thumb_refresh_grid_gdi(void) {
    if (g_app.grid_pen_sel)  DeleteObject(g_app.grid_pen_sel);
    if (g_app.grid_pen_norm) DeleteObject(g_app.grid_pen_norm);
    if (g_app.grid_br_cbg)   DeleteObject(g_app.grid_br_cbg);
    if (g_app.grid_br_tag1)  DeleteObject(g_app.grid_br_tag1);
    if (g_app.grid_br_tag0)  DeleteObject(g_app.grid_br_tag0);
    if (g_app.grid_br_star)  DeleteObject(g_app.grid_br_star);
    if (g_app.grid_br_ftab)  DeleteObject(g_app.grid_br_ftab);
    if (g_app.grid_br_fbod)  DeleteObject(g_app.grid_br_fbod);
    if (g_app.grid_br_fhi)   DeleteObject(g_app.grid_br_fhi);

    g_app.grid_pen_sel  = CreatePen(PS_SOLID, 2, g_theme.accent);
    g_app.grid_pen_norm = CreatePen(PS_SOLID, 1, g_theme.border);
    g_app.grid_br_cbg   = CreateSolidBrush(g_theme.canvas_bg);
    g_app.grid_br_tag1  = CreateSolidBrush(g_theme.tag_badge);
    g_app.grid_br_tag0  = CreateSolidBrush(RGB(50, 55, 65));
    g_app.grid_br_star  = CreateSolidBrush(RGB(20, 20, 25));
    g_app.grid_br_ftab  = CreateSolidBrush(RGB(202, 138, 4));
    g_app.grid_br_fbod  = CreateSolidBrush(RGB(234, 179, 8));
    g_app.grid_br_fhi   = CreateSolidBrush(RGB(250, 204, 21));
}

static void thumb_destroy_grid_gdi(void) {
    if (g_app.grid_pen_sel)  { DeleteObject(g_app.grid_pen_sel);  g_app.grid_pen_sel = NULL; }
    if (g_app.grid_pen_norm) { DeleteObject(g_app.grid_pen_norm); g_app.grid_pen_norm = NULL; }
    if (g_app.grid_br_cbg)   { DeleteObject(g_app.grid_br_cbg);   g_app.grid_br_cbg = NULL; }
    if (g_app.grid_br_tag1)  { DeleteObject(g_app.grid_br_tag1);  g_app.grid_br_tag1 = NULL; }
    if (g_app.grid_br_tag0)  { DeleteObject(g_app.grid_br_tag0);  g_app.grid_br_tag0 = NULL; }
    if (g_app.grid_br_star)  { DeleteObject(g_app.grid_br_star);  g_app.grid_br_star = NULL; }
    if (g_app.grid_br_ftab)  { DeleteObject(g_app.grid_br_ftab);  g_app.grid_br_ftab = NULL; }
    if (g_app.grid_br_fbod)  { DeleteObject(g_app.grid_br_fbod);  g_app.grid_br_fbod = NULL; }
    if (g_app.grid_br_fhi)   { DeleteObject(g_app.grid_br_fhi);   g_app.grid_br_fhi = NULL; }
}

static DWORD WINAPI thumb_worker_thread(LPVOID param) {
    (void)param;
    CoInitializeEx(NULL, COINIT_MULTITHREADED);

    /* Per-worker reusable WIC factory, 256KB header scratch buffer, and overlapped I/O event */
    IWICImagingFactory *wic = NULL;
    CoCreateInstance(&CLSID_WICImagingFactory, NULL, CLSCTX_INPROC_SERVER,
                     &IID_IWICImagingFactory, (void **)&wic);
    uint8_t *scratch = (uint8_t *)malloc(262144);
    HANDLE io_evt = CreateEventW(NULL, TRUE, FALSE, NULL);

    for (;;) {
        wchar_t path[MAX_PATH] = {0};
        int64_t fsize = 0;
        uint64_t fmtime = 0;
        int item_idx = -1;
        int vis_idx = -1;
        int bw = 160, bh = 146;
        LONG gen = 0;
        bool need_flush_index = false;

        EnterCriticalSection(&g_app.thumb_cs);
        for (;;) {
            if (InterlockedCompareExchange(&g_app.thumb_stop, 0, 0) != 0) break;
            if (InterlockedCompareExchange(&g_app.in_live_resize, 0, 0) != 0) {
                SleepConditionVariableCS(&g_app.thumb_cv, &g_app.thumb_cs, 30);
                continue;
            }

            gen = g_app.thumb_gen;
            bw = g_settings.thumb_size;
            if (bw < 64) bw = 64;
            bh = bw - 14;
            if (bh < 48) bh = 48;

            if (g_app.vis_count > 0 && g_app.vis_indices && g_app.all_items && g_app.all_count > 0) {
                int first = (int)g_app.vis_first_hint;
                int last  = (int)g_app.vis_last_hint;
                if (first < 0) first = 0;
                if (last >= g_app.vis_count) last = g_app.vis_count - 1;

                /* Priority 1: Visible viewport items (always load immediately) */
                for (int vi = first; vi <= last && vi < g_app.vis_count; vi++) {
                    int ai = g_app.vis_indices[vi];
                    if (ai >= 0 && ai < g_app.all_count &&
                        !g_app.all_items[ai].is_folder &&
                        g_app.all_items[ai].thumb_state == THUMB_NONE) {
                        item_idx = ai;
                        vis_idx = vi;
                        break;
                    }
                }

                /* Priority 2: Outward expanding ring around viewport (scroll-ready preload of entire folder) */
                if (item_idx < 0 && g_app.thumb_mem_bytes < XTHUMB_MEM_BUDGET_BYTES) {
                    if (g_app.ring_up >= g_app.vis_count) g_app.ring_up = g_app.vis_count - 1;
                    if (g_app.ring_down < 0) g_app.ring_down = 0;
                    while (g_app.ring_down < g_app.vis_count || g_app.ring_up >= 0) {
                        if (g_app.ring_down < g_app.vis_count) {
                            int vi = g_app.ring_down++;
                            int ai = g_app.vis_indices[vi];
                            if (ai >= 0 && ai < g_app.all_count &&
                                !g_app.all_items[ai].is_folder &&
                                g_app.all_items[ai].thumb_state == THUMB_NONE) {
                                item_idx = ai;
                                vis_idx = vi;
                                break;
                            }
                        }
                        if (g_app.ring_up >= 0) {
                            int vi = g_app.ring_up--;
                            if (vi < g_app.vis_count) {
                                int ai = g_app.vis_indices[vi];
                                if (ai >= 0 && ai < g_app.all_count &&
                                    !g_app.all_items[ai].is_folder &&
                                    g_app.all_items[ai].thumb_state == THUMB_NONE) {
                                    item_idx = ai;
                                    vis_idx = vi;
                                    break;
                                }
                            }
                        }
                    }
                }
            }

            if (item_idx >= 0) {
                XBrowserItem *it = &g_app.all_items[item_idx];
                it->thumb_state = THUMB_LOADING;
                wcscpy_s(path, MAX_PATH, it->file_path);
                fsize = it->file_size;
                fmtime = filetime_to_u64(it->modified);
                g_app.thumb_active_workers++;
                break;
            }

            /* All thumbnails done; sleep with zero polling until woken */
            SleepConditionVariableCS(&g_app.thumb_cv, &g_app.thumb_cs, INFINITE);
        }
        bool stopping = (InterlockedCompareExchange(&g_app.thumb_stop, 0, 0) != 0);
        LeaveCriticalSection(&g_app.thumb_cs);

        if (stopping || item_idx < 0) break;

        int ow = 0, oh = 0;
        XImage *th = ximg_generate_thumbnail_ex(
            wic, scratch, scratch ? 262144 : 0, io_evt,
            path, fsize, fmtime, bw, bh, &ow, &oh);

        bool stored = false;
        bool is_visible_now = false;
        EnterCriticalSection(&g_app.thumb_cs);
        g_app.thumb_active_workers--;
        if (gen == g_app.thumb_gen && item_idx < g_app.all_count &&
            _wcsicmp(g_app.all_items[item_idx].file_path, path) == 0) {
            XBrowserItem *it = &g_app.all_items[item_idx];
            if (it->thumb) {
                uint64_t old_b = (uint64_t)it->thumb->stride * (uint64_t)it->thumb->height;
                if (g_app.thumb_mem_bytes >= old_b) g_app.thumb_mem_bytes -= old_b;
                else g_app.thumb_mem_bytes = 0;
                thumb_retire_locked(it->thumb);
            }
            it->thumb = th;
            if (ow > 0) it->width = ow;
            if (oh > 0) it->height = oh;
            it->thumb_target_w = bw;
            it->thumb_target_h = bh;
            it->thumb_state = THUMB_READY;
            it->thumb_loaded = true;
            if (th) {
                g_app.thumb_mem_bytes += (uint64_t)th->stride * (uint64_t)th->height;
            }
            stored = true;
            is_visible_now = (vis_idx >= (int)g_app.vis_first_hint && vis_idx <= (int)g_app.vis_last_hint) ||
                             (vis_idx < 0 || vis_idx >= g_app.vis_count || g_app.vis_indices[vis_idx] != item_idx);
        }
        if (g_app.thumb_active_workers == 0 && g_app.ring_down >= g_app.vis_count && g_app.ring_up < 0) {
            need_flush_index = true;
        }
        LeaveCriticalSection(&g_app.thumb_cs);

        if (!stored) {
            ximg_free(th);
        } else if (is_visible_now && g_app.thumb_grid && IsWindow(g_app.thumb_grid)) {
            if (InterlockedExchange(&g_app.thumb_repaint_pending, 1) == 0) {
                PostMessageW(g_app.thumb_grid, WM_APP_THUMB_LOADED, 0, 0);
            }
        }

        if (need_flush_index) {
            xthumb_cache_flush_index();
        }
    }

    if (io_evt) CloseHandle(io_evt);
    free(scratch);
    if (wic) IWICImagingFactory_Release(wic);
    CoUninitialize();
    return 0;
}

static bool is_multiframe_ext(const wchar_t *path);

static DWORD WINAPI preview_worker_thread(LPVOID param) {
    (void)param;
    CoInitializeEx(NULL, COINIT_MULTITHREADED);

    for (;;) {
        wchar_t path[MAX_PATH] = {0};
        int frame = 0;
        int vis_idx = -1;
        LONG gen = 0;
        bool auto_rot = true;

        EnterCriticalSection(&g_app.prev_cs);
        while (!g_app.prev_stop && !g_app.prev_pending) {
            SleepConditionVariableCS(&g_app.prev_cv, &g_app.prev_cs, INFINITE);
        }
        if (g_app.prev_stop) {
            LeaveCriticalSection(&g_app.prev_cs);
            break;
        }
        g_app.prev_pending = false;
        wcscpy_s(path, MAX_PATH, g_app.prev_req_path);
        frame = g_app.prev_req_frame;
        vis_idx = g_app.prev_req_vis_idx;
        gen = g_app.prev_gen;
        auto_rot = g_settings.auto_rotate_exif;
        LeaveCriticalSection(&g_app.prev_cs);

        if (!path[0]) continue;
        int fcnt = is_multiframe_ext(path) ? ximg_get_frame_count(path) : 1;
        if (frame < 0) frame = fcnt - 1;
        if (frame >= fcnt) frame = 0;

        XImage *loaded = ximg_load(path, frame, auto_rot);
        if (!loaded) continue;

        /* Skip stale preview work if the user already moved to a newer image */
        EnterCriticalSection(&g_app.prev_cs);
        bool stale = g_app.prev_stop || (gen != g_app.prev_gen);
        LeaveCriticalSection(&g_app.prev_cs);
        if (stale) {
            ximg_free(loaded);
            continue;
        }

        PreviewLoadResult *res = (PreviewLoadResult *)calloc(1, sizeof(PreviewLoadResult));
        if (!res) {
            ximg_free(loaded);
            continue;
        }
        res->gen = gen;
        res->vis_idx = vis_idx;
        res->frame_idx = frame;
        res->frame_cnt = fcnt;
        wcscpy_s(res->path, MAX_PATH, path);
        res->img = loaded;
        xedit_compute_histogram(loaded, &res->hist);
        if (frame == 0 && fcnt > 1) {
            res->anim = ximg_load_animation(path, &res->anim_count);
        }

        if (!g_app.hwnd || !IsWindow(g_app.hwnd) ||
            !PostMessageW(g_app.hwnd, WM_APP_PREVIEW_READY, 0, (LPARAM)res)) {
            ximg_free(res->img);
            ximg_free_animation(res->anim, res->anim_count);
            free(res);
        }
    }

    CoUninitialize();
    return 0;
}

static LRESULT CALLBACK status_bar_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT) {
        PAINTSTRUCT ps;
        HDC hdc = BeginPaint(hwnd, &ps);
        RECT rc;
        GetClientRect(hwnd, &rc);
        int w = rc.right, h = rc.bottom;
        HDC mem = CreateCompatibleDC(hdc);
        HBITMAP bm = CreateCompatibleBitmap(hdc, w > 0 ? w : 1, h > 0 ? h : 1);
        HGDIOBJ ob = SelectObject(mem, bm);

        FillRect(mem, &rc, g_theme.br_toolbar_bg);
        RECT top_line = { 0, 0, w, 1 };
        FillRect(mem, &top_line, g_theme.br_border);

        int xs[5] = { 0, 210, 330, w - 260 > 380 ? w - 260 : 380, w };
        SetBkMode(mem, TRANSPARENT);
        SelectObject(mem, g_theme.font_small);

        for (int i = 0; i < 4; i++) {
            if (i > 0) {
                RECT div = { xs[i], 4, xs[i] + 1, h - 4 };
                FillRect(mem, &div, g_theme.br_border);
            }
            RECT tr = { xs[i] + 8, 2, xs[i + 1] - 6, h - 1 };
            SetTextColor(mem, i == 3 ? g_theme.text_primary : g_theme.text_secondary);
            DrawTextW(mem, g_app.status_parts[i], -1, &tr, DT_LEFT | DT_VCENTER | DT_SINGLELINE | DT_END_ELLIPSIS);
        }

        BitBlt(hdc, 0, 0, w, h, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob);
        DeleteObject(bm);
        DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

static void format_size(int64_t b, wchar_t *out, size_t cap) {
    if (b < 1024) _snwprintf_s(out, cap, _TRUNCATE, L"%lld B", (long long)b);
    else if (b < 1024 * 1024) _snwprintf_s(out, cap, _TRUNCATE, L"%.1f KB", b / 1024.0);
    else _snwprintf_s(out, cap, _TRUNCATE, L"%.2f MB", b / (1024.0 * 1024.0));
}

static bool browse_folder_dialog(HWND owner, const wchar_t *title, wchar_t *out_path) {
    return xui_browse_folder(owner, title, out_path);
}

static void update_status_bar(void) {
    int imgs = 0, sel = 0;
    int64_t total_b = 0;
    for (int i = 0; i < g_app.all_count; i++) {
        if (!g_app.all_items[i].is_folder) { imgs++; total_b += g_app.all_items[i].file_size; }
    }
    for (int i = 0; i < g_app.vis_count; i++) if (g_app.selected_flags[i]) sel++;

    wchar_t sz[32], p0[128], p1[64], p2[256], p3[128];
    format_size(total_b, sz, 32);
    _snwprintf_s(p0, 128, _TRUNCATE, L" %d images (%s)", imgs, sz);
    _snwprintf_s(p1, 64, _TRUNCATE, L" %d selected", sel);

    if (g_app.session.current) {
        _snwprintf_s(p2, 256, _TRUNCATE, L" %s%s  |  %dx%d  |  Page %d/%d",
                     PathFindFileNameW(g_app.session.source_path), g_app.session.is_dirty ? L"*" : L"",
                     g_app.session.current->width, g_app.session.current->height,
                     g_app.frame_idx + 1, g_app.frame_cnt > 0 ? g_app.frame_cnt : 1);
    } else {
        wcscpy_s(p2, 256, L" Ready");
    }

    const wchar_t *tname = (g_settings.theme_mode == THEME_LIGHT) ? L"Light"
                         : (g_settings.theme_mode == THEME_DARK)  ? L"Dark"
                         : (g_effective_theme == EFF_THEME_DARK ? L"Follow System (Dark)" : L"Follow System (Light)");
    _snwprintf_s(p3, 128, _TRUNCATE, L" %s%sTheme: %s",
                 g_settings.portable_mode ? L"[PORTABLE] " : L"",
                 g_app.has_pending_update ? L"[UPDATE READY] " : L"", tname);

    wcscpy_s(g_app.status_parts[0], 256, p0);
    wcscpy_s(g_app.status_parts[1], 256, p1);
    wcscpy_s(g_app.status_parts[2], 256, p2);
    wcscpy_s(g_app.status_parts[3], 256, p3);
    if (g_app.statusbar) InvalidateRect(g_app.statusbar, NULL, FALSE);
}

static void sync_theme_ui(void) {
    xtheme_apply_window(g_app.hwnd);
    thumb_refresh_grid_gdi();
    TreeView_SetBkColor(g_app.tree, g_theme.surface_bg);
    TreeView_SetTextColor(g_app.tree, g_theme.text_primary);
    TreeView_SetLineColor(g_app.tree, g_theme.border);

    xtheme_style_control(g_app.tree, 0);
    xtheme_style_control(g_app.thumb_grid, 0);
    xtheme_style_control(g_app.thumb_slider, 0);
    xtheme_style_control(g_app.cmb_rating, 1);
    xtheme_style_control(g_app.cmb_sort, 1);
    xtheme_style_control(g_app.chk_tagged, 2);

    HMENU menu = GetMenu(g_app.hwnd);
    CheckMenuItem(menu, IDM_VIEW_THEME_SYSTEM, g_settings.theme_mode == THEME_SYSTEM ? MF_CHECKED : MF_UNCHECKED);
    CheckMenuItem(menu, IDM_VIEW_THEME_LIGHT,  g_settings.theme_mode == THEME_LIGHT  ? MF_CHECKED : MF_UNCHECKED);
    CheckMenuItem(menu, IDM_VIEW_THEME_DARK,   g_settings.theme_mode == THEME_DARK   ? MF_CHECKED : MF_UNCHECKED);
    CheckMenuItem(menu, IDM_VIEW_SHOW_FOLDERS, g_settings.show_folders ? MF_CHECKED : MF_UNCHECKED);
    CheckMenuItem(menu, IDM_VIEW_DUAL_MONITOR, g_settings.dual_monitor_preview ? MF_CHECKED : MF_UNCHECKED);

    SetWindowTextW(g_app.btn_theme,
                   g_settings.theme_mode == THEME_LIGHT ? L"Light" :
                   (g_settings.theme_mode == THEME_DARK ? L"Dark" : L"System"));

    DrawMenuBar(g_app.hwnd);
    RedrawWindow(g_app.hwnd, NULL, NULL, RDW_INVALIDATE | RDW_ALLCHILDREN | RDW_UPDATENOW);
    if (g_app.mirror_fs && IsWindow(g_app.mirror_fs)) {
        xtheme_apply_window(g_app.mirror_fs);
        RedrawWindow(g_app.mirror_fs, NULL, NULL, RDW_INVALIDATE | RDW_ALLCHILDREN | RDW_UPDATENOW);
    }
    update_status_bar();
}

static void refresh_favorites_menu(void) {
    HMENU top = GetMenu(g_app.hwnd);
    HMENU fav = GetSubMenu(top, 6);
    if (!fav) return;
    while (GetMenuItemCount(fav) > 2) DeleteMenu(fav, 2, MF_BYPOSITION);
    for (int i = 0; i < g_settings.fav_count; i++) {
        AppendMenuW(fav, MF_STRING, IDM_FAV_BASE + i, g_settings.favorites[i]);
    }
}

typedef struct {
    const XImage *image;
    XHistogram histogram;
} PreviewStats;

static void CALLBACK compute_preview_stats(PTP_CALLBACK_INSTANCE instance, void *context, PTP_WORK work) {
    (void)instance;
    (void)work;
    PreviewStats *stats = context;
    xedit_compute_histogram(stats->image, &stats->histogram);
}

static void refresh_preview_session(void) {
    if (!g_app.session.current) {
        xui_canvas_set_image(g_app.preview_canvas, NULL, true);
        xui_hist_set_data(g_app.histogram, NULL);
        update_status_bar();
        return;
    }
    /* The canvas and histogram only read the session image. Join before
       returning to the message loop, where another edit could replace it. */
    PreviewStats stats = { g_app.session.current };
    PTP_WORK work = NULL;
    if ((size_t)stats.image->width * stats.image->height >= 512 * 1024)
        work = CreateThreadpoolWork(compute_preview_stats, &stats, NULL);
    if (work) SubmitThreadpoolWork(work);
    xui_canvas_set_image(g_app.preview_canvas, stats.image, true);
    if (work) {
        WaitForThreadpoolWorkCallbacks(work, FALSE);
        CloseThreadpoolWork(work);
    } else {
        xedit_compute_histogram(stats.image, &stats.histogram);
    }
    xui_hist_set_data(g_app.histogram, &stats.histogram);
    update_status_bar();
}

static bool is_multiframe_ext(const wchar_t *path) {
    const wchar_t *ext = PathFindExtensionW(path);
    if (!ext || !ext[0]) return false;
    return _wcsicmp(ext, L".gif") == 0 || _wcsicmp(ext, L".tif") == 0 || _wcsicmp(ext, L".tiff") == 0 ||
           _wcsicmp(ext, L".webp") == 0 || _wcsicmp(ext, L".heic") == 0 || _wcsicmp(ext, L".heif") == 0 ||
           _wcsicmp(ext, L".ico") == 0 || _wcsicmp(ext, L".cur") == 0;
}

static void clear_preview(void) {
    if (g_app.prev_cs_ready) {
        EnterCriticalSection(&g_app.prev_cs);
        g_app.prev_gen++;
        g_app.prev_pending = false;
        LeaveCriticalSection(&g_app.prev_cs);
    }
    xsession_free(&g_app.session);
    refresh_preview_session();
    ximg_free(g_app.preview_thumb);
    g_app.preview_thumb = NULL;
}

static bool allow_selection(int index) {
    if (index == g_app.selected_vis && g_app.session.current &&
        _wcsicmp(g_app.all_items[g_app.vis_indices[index]].file_path, g_app.session.source_path) == 0) return true;
    if (!xui_confirm_edits(g_app.hwnd, &g_app.session)) return false;
    if (g_app.session.is_dirty || g_app.all_items[g_app.vis_indices[index]].is_folder) clear_preview();
    return true;
}

static void load_preview_for_vis_index(int vis_idx, int frame) {
    if (vis_idx < 0 || vis_idx >= g_app.vis_count) return;
    XBrowserItem *it = &g_app.all_items[g_app.vis_indices[vis_idx]];
    if (it->is_folder) return;

    if (!xui_confirm_edits(g_app.hwnd, &g_app.session)) return;
    clear_preview();
    /* The cache may evict this thumbnail before decoding the preview finishes. */
    EnterCriticalSection(&g_app.thumb_cs);
    g_app.preview_thumb = ximg_clone(it->thumb);
    LeaveCriticalSection(&g_app.thumb_cs);
    if (g_app.preview_thumb) xui_canvas_set_image(g_app.preview_canvas, g_app.preview_thumb, true);

    if (g_app.prev_thread) {
        EnterCriticalSection(&g_app.prev_cs);
        g_app.prev_gen++;
        wcscpy_s(g_app.prev_req_path, MAX_PATH, it->file_path);
        g_app.prev_req_frame = frame;
        g_app.prev_req_vis_idx = vis_idx;
        g_app.prev_pending = true;
        LeaveCriticalSection(&g_app.prev_cs);
        WakeConditionVariable(&g_app.prev_cv);
        return;
    }

    /* Fallback synchronous path if preview thread is unavailable */
    g_app.frame_cnt = is_multiframe_ext(it->file_path) ? ximg_get_frame_count(it->file_path) : 1;
    if (frame < 0) frame = g_app.frame_cnt - 1;
    if (frame >= g_app.frame_cnt) frame = 0;
    g_app.frame_idx = frame;

    XImage *loaded = ximg_load(it->file_path, frame, g_settings.auto_rotate_exif);
    xsession_free(&g_app.session);
    if (loaded) {
        it->width = loaded->width;
        it->height = loaded->height;
        xsession_init_take(&g_app.session, loaded, it->file_path);
        refresh_preview_session();

        if (frame == 0 && g_app.frame_cnt > 1) {
            int acnt = 0;
            XAnimFrame *af = ximg_load_animation(it->file_path, &acnt);
            if (af && acnt > 1) xui_canvas_set_animation(g_app.preview_canvas, af, acnt);
        }
        if (g_app.mirror_fs && IsWindow(g_app.mirror_fs)) {
            xui_fullscreen_mirror_show(g_app.mirror_fs, it->file_path);
        }
    }
}

static void install_handoff_preview(XImage *img_owned, const wchar_t *path, int vis_idx) {
    if (!img_owned || !path || !path[0]) {
        ximg_free(img_owned);
        return;
    }
    if (g_app.prev_cs_ready) {
        EnterCriticalSection(&g_app.prev_cs);
        g_app.prev_gen++;
        g_app.prev_pending = false;
        LeaveCriticalSection(&g_app.prev_cs);
    }
    g_app.frame_idx = 0;
    g_app.frame_cnt = is_multiframe_ext(path) ? ximg_get_frame_count(path) : 1;
    if (vis_idx >= 0 && vis_idx < g_app.vis_count) {
        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[vis_idx]];
        it->width = img_owned->width;
        it->height = img_owned->height;
    }
    xsession_free(&g_app.session);
    xsession_init_take(&g_app.session, img_owned, path);
    refresh_preview_session();
    if (g_app.mirror_fs && IsWindow(g_app.mirror_fs)) {
        xui_fullscreen_mirror_show(g_app.mirror_fs, path);
    }
}

/* A command can arrive before the asynchronous preview. Never reuse the previous session. */
static bool ensure_selected_image(void) {
    int i = g_app.selected_vis;
    if (i < 0 || i >= g_app.vis_count) return g_app.session.current != NULL;
    XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
    if (it->is_folder || !g_app.selected_flags[i]) return false;
    if (g_app.session.current && !_wcsicmp(g_app.session.source_path, it->file_path)) return true;
    if (!xui_confirm_edits(g_app.hwnd, &g_app.session)) return false;
    XImage *img = ximg_load(it->file_path, 0, g_settings.auto_rotate_exif);
    if (!img) return false;
    install_handoff_preview(img, it->file_path, i);
    return true;
}

static int cmp_browser_idx(const void *a, const void *b) {
    const XBrowserItem *ia = &g_app.all_items[*(const int *)a];
    const XBrowserItem *ib = &g_app.all_items[*(const int *)b];
    if (ia->is_folder != ib->is_folder) return ia->is_folder ? -1 : 1;

    int res = 0;
    switch (g_settings.sort_field) {
        case SORT_DATE_MODIFIED: res = CompareFileTime(&ia->modified, &ib->modified); break;
        case SORT_SIZE:          res = (ia->file_size < ib->file_size) ? -1 : (ia->file_size > ib->file_size ? 1 : 0); break;
        case SORT_TYPE:          res = _wcsicmp(PathFindExtensionW(ia->file_name), PathFindExtensionW(ib->file_name)); break;
        case SORT_RATING:        res = ia->rating - ib->rating; break;
        case SORT_CUSTOM:        res = ia->custom_order - ib->custom_order; break;
        default:                 res = _wcsicmp(ia->file_name, ib->file_name); break;
    }
    return g_settings.sort_desc ? -res : res;
}

static void apply_filter_and_sort(void) {
    wchar_t q[128] = {0};
    if (g_app.filter_edit) GetWindowTextW(g_app.filter_edit, q, 128);
    bool tagged_only = g_app.chk_tagged && (GetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA) == 2);
    int min_rate = g_app.cmb_rating ? (int)SendMessageW(g_app.cmb_rating, CB_GETCURSEL, 0, 0) : 0;
    if (min_rate < 0) min_rate = 0;

    if (g_app.thumb_cs_ready) EnterCriticalSection(&g_app.thumb_cs);
    free(g_app.vis_indices);
    free(g_app.selected_flags);
    g_app.vis_indices = (int *)calloc((size_t)(g_app.all_count + 1), sizeof(int));
    g_app.selected_flags = (bool *)calloc((size_t)(g_app.all_count + 1), sizeof(bool));
    g_app.vis_count = 0;

    for (int i = 0; i < g_app.all_count; i++) {
        XBrowserItem *it = &g_app.all_items[i];
        if (q[0] && !StrStrIW(it->file_name, q)) continue;
        if (!it->is_folder) {
            if (tagged_only && !it->is_tagged) continue;
            if (min_rate > 0 && it->rating < min_rate) continue;
        }
        g_app.vis_indices[g_app.vis_count++] = i;
    }

    if (g_app.vis_count > 1) qsort(g_app.vis_indices, (size_t)g_app.vis_count, sizeof(int), cmp_browser_idx);
    g_app.selected_vis = -1;
    for (int i = 0; i < g_app.vis_count; ++i) {
        if (!_wcsicmp(g_app.all_items[g_app.vis_indices[i]].file_path, g_app.session.source_path)) {
            g_app.selected_vis = i;
            g_app.selected_flags[i] = true;
            break;
        }
    }
    g_app.scroll_y = 0;
    g_app.vis_first_hint = 0;
    g_app.vis_last_hint = g_app.vis_count > 0 ? (g_app.vis_count < 48 ? g_app.vis_count - 1 : 47) : 0;
    g_app.ring_down = (int)g_app.vis_last_hint + 1;
    g_app.ring_up = -1;
    if (g_app.thumb_cs_ready) LeaveCriticalSection(&g_app.thumb_cs);

    thumb_wake_workers();
    InvalidateRect(g_app.thumb_grid, NULL, TRUE);
    update_status_bar();
}

static void thumb_grid_metrics(HWND hwnd, int *out_cols, int *out_cell_w, int *out_cell_h);

static void sync_scroll_viewport_hints(HWND hwnd) {
    if (!hwnd || g_app.vis_count <= 0) return;
    int cols = 1, cw = 1, ch = 1;
    thumb_grid_metrics(hwnd, &cols, &cw, &ch);
    RECT rc;
    GetClientRect(hwnd, &rc);
    int h = rc.bottom - rc.top;
    if (h <= 0 || ch <= 0) return;
    int first_row = g_app.scroll_y / ch;
    int last_row = (g_app.scroll_y + h) / ch + 1;
    if (first_row < 0) first_row = 0;
    int first = first_row * cols;
    int last = (last_row + 1) * cols - 1;
    if (g_app.thumb_cs_ready) {
        EnterCriticalSection(&g_app.thumb_cs);
        thumb_update_viewport_hints_locked(first, last);
        LeaveCriticalSection(&g_app.thumb_cs);
    }
    thumb_wake_workers();
}

static void ensure_vis_item_visible(int idx) {
    if (!g_app.thumb_grid || idx < 0 || idx >= g_app.vis_count) return;
    int cols, cw, ch;
    thumb_grid_metrics(g_app.thumb_grid, &cols, &cw, &ch);
    RECT rc;
    GetClientRect(g_app.thumb_grid, &rc);
    int h = rc.bottom - rc.top;
    if (h <= 0 || ch <= 0) return;
    int row = idx / cols;
    int item_top = 8 + row * ch;
    int item_bot = item_top + ch;
    if (item_top < g_app.scroll_y) {
        g_app.scroll_y = item_top - 8;
        if (g_app.scroll_y < 0) g_app.scroll_y = 0;
    } else if (item_bot > g_app.scroll_y + h) {
        g_app.scroll_y = item_bot - h + 8;
        if (g_app.scroll_y < 0) g_app.scroll_y = 0;
    }
    sync_scroll_viewport_hints(g_app.thumb_grid);
}

static void select_vis_index(int idx) {
    if (g_app.vis_count <= 0) return;
    if (idx < 0) idx = g_settings.wrap_navigation ? (g_app.vis_count - 1) : 0;
    if (idx >= g_app.vis_count) idx = g_settings.wrap_navigation ? 0 : (g_app.vis_count - 1);
    if (!allow_selection(idx)) return;
    memset(g_app.selected_flags, 0, (size_t)g_app.vis_count);
    g_app.selected_flags[idx] = true;
    g_app.selected_vis = idx;
    ensure_vis_item_visible(idx);
    if (!g_app.all_items[g_app.vis_indices[idx]].is_folder &&
        _wcsicmp(g_app.session.source_path, g_app.all_items[g_app.vis_indices[idx]].file_path)) {
        load_preview_for_vis_index(idx, 0);
    }
    InvalidateRect(g_app.thumb_grid, NULL, FALSE);
    update_status_bar();
}

static void select_next_image(int step) {
    if (g_app.vis_count <= 0 || step == 0) return;
    int dir = step > 0 ? 1 : -1;
    int cur = g_app.selected_vis;
    if (cur < 0 || cur >= g_app.vis_count) cur = (dir > 0) ? -1 : g_app.vis_count;

    int cand = cur;
    for (int tried = 0; tried < g_app.vis_count; tried++) {
        cand += dir;
        if (cand < 0) {
            if (!g_settings.wrap_navigation) return;
            cand = g_app.vis_count - 1;
        } else if (cand >= g_app.vis_count) {
            if (!g_settings.wrap_navigation) return;
            cand = 0;
        }
        if (!g_app.all_items[g_app.vis_indices[cand]].is_folder) {
            select_vis_index(cand);
            return;
        }
    }
    select_vis_index(cur + dir);
}

static uint32_t hash_wstr_ci(const wchar_t *s) {
    uint32_t h = 2166136261u;
    if (s) {
        for (; *s; s++) {
            wchar_t c = *s;
            if (c >= L'A' && c <= L'Z') c = (wchar_t)(c - L'A' + L'a');
            h ^= (uint32_t)(c & 0xFFu);
            h *= 16777619u;
            h ^= (uint32_t)((c >> 8) & 0xFFu);
            h *= 16777619u;
        }
    }
    return h;
}

static void tree_sync_to_folder(const wchar_t *folder);
static void tree_ensure_sel_visible(void);

static void navigate_to_folder_ex(const wchar_t *folder, const wchar_t *select_file, bool load_preview) {
    wchar_t norm_folder[MAX_PATH] = {0};
    wchar_t sel_copy[MAX_PATH] = {0};
    if (select_file && select_file[0]) wcscpy_s(sel_copy, MAX_PATH, select_file);
    if (!normalize_folder_path(folder, norm_folder, MAX_PATH)) return;

    DWORD attr = GetFileAttributesW(norm_folder);
    if (attr == INVALID_FILE_ATTRIBUTES) return;
    if (!(attr & FILE_ATTRIBUTE_DIRECTORY)) {
        /* If user passed/typed a file path, open its containing folder and select it */
        wcscpy_s(sel_copy, MAX_PATH, norm_folder);
        if (!xsettings_get_parent_dir(sel_copy, norm_folder, MAX_PATH)) return;
    }

    if (!xui_confirm_edits(g_app.hwnd, &g_app.session)) return;
    clear_preview();
    bool folder_changed = (_wcsicmp(g_app.current_folder, norm_folder) != 0);
    if (folder_changed && g_app.filter_edit) {
        /* Clear stale search filter when switching to a different folder */
        SetWindowTextW(g_app.filter_edit, L"");
    }

    wcscpy_s(g_app.current_folder, MAX_PATH, norm_folder);
    if (folder_changed || _wcsicmp(g_settings.last_folder, norm_folder) != 0) {
        wcscpy_s(g_settings.last_folder, MAX_PATH, norm_folder);
        xsettings_save(&g_settings, NULL);
    }
    SetWindowTextW(g_app.addr_edit, norm_folder);
    {
        wchar_t wtitle[MAX_PATH + 32];
        _snwprintf_s(wtitle, MAX_PATH + 32, _TRUNCATE, L"xImage - %s", norm_folder);
        SetWindowTextW(g_app.hwnd, wtitle);
    }

    /* Fast directory enumeration via FindFirstFileExW (skips 8.3 names, uses large kernel fetch) */
    int cap = 128;
    int new_count = 0;
    XBrowserItem *new_items = (XBrowserItem *)calloc((size_t)cap, sizeof(XBrowserItem));

    wchar_t pattern[MAX_PATH];
    join_path(pattern, MAX_PATH, norm_folder, L"*");
    WIN32_FIND_DATAW fd;
    HANDLE h = FindFirstFileExW(pattern, FindExInfoBasic, &fd, FindExSearchNameMatch, NULL, FIND_FIRST_EX_LARGE_FETCH);
    if (h != INVALID_HANDLE_VALUE) {
        do {
            if (fd.cFileName[0] == L'.' &&
                (fd.cFileName[1] == 0 || (fd.cFileName[1] == L'.' && fd.cFileName[2] == 0))) continue;
            if (!g_settings.show_hidden && (fd.dwFileAttributes & FILE_ATTRIBUTE_HIDDEN)) continue;
            bool is_dir = (fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
            if (is_dir && !g_settings.show_folders) continue;
            if (!is_dir && !ximg_is_supported_file(fd.cFileName)) continue;

            if (new_count >= cap) {
                cap *= 2;
                XBrowserItem *grown = (XBrowserItem *)realloc(new_items, sizeof(XBrowserItem) * (size_t)cap);
                if (!grown) break;
                new_items = grown;
            }
            XBrowserItem *it = &new_items[new_count++];
            memset(it, 0, sizeof(*it));
            join_path(it->file_path, MAX_PATH, norm_folder, fd.cFileName);
            wcscpy_s(it->file_name, MAX_PATH, fd.cFileName);
            it->is_folder = is_dir;
            it->modified = fd.ftLastWriteTime;
            LARGE_INTEGER li; li.HighPart = (LONG)fd.nFileSizeHigh; li.LowPart = fd.nFileSizeLow;
            it->file_size = li.QuadPart;
            if (!is_dir) xdb_get_meta(it->file_path, &it->is_tagged, &it->rating, &it->custom_order);
        } while (FindNextFileW(h, &fd));
        FindClose(h);
    }

    int target_bw = g_settings.thumb_size < 64 ? 64 : g_settings.thumb_size;
    int target_bh = target_bw - 14;
    if (target_bh < 48) target_bh = 48;

    XBrowserItem *old_items = NULL;
    int old_count = 0;

    if (g_app.thumb_cs_ready) EnterCriticalSection(&g_app.thumb_cs);
    g_app.thumb_gen++;
    old_items = g_app.all_items;
    old_count = g_app.all_count;

    uint64_t preserved_bytes = 0;
    /* Preserve already-loaded thumbnails for unchanged files when refreshing the same folder */
    if (!folder_changed && old_items && old_count > 0 && new_count > 0) {
        int ht_cap = 64;
        while (ht_cap < old_count * 2 + 16) ht_cap <<= 1;
        int32_t *ht = (int32_t *)malloc(sizeof(int32_t) * (size_t)ht_cap);
        if (ht) {
            for (int i = 0; i < ht_cap; i++) ht[i] = -1;
            uint32_t mask = (uint32_t)(ht_cap - 1);
            for (int i = 0; i < old_count; i++) {
                if (!old_items[i].is_folder && old_items[i].thumb && old_items[i].thumb_state == THUMB_READY) {
                    uint32_t slot = hash_wstr_ci(old_items[i].file_name) & mask;
                    while (ht[slot] != -1) slot = (slot + 1u) & mask;
                    ht[slot] = i;
                }
            }
            for (int i = 0; i < new_count; i++) {
                XBrowserItem *ni = &new_items[i];
                if (ni->is_folder) continue;
                uint32_t slot = hash_wstr_ci(ni->file_name) & mask;
                for (int step = 0; step < ht_cap; step++) {
                    int oi = ht[slot];
                    if (oi < 0) break;
                    XBrowserItem *old = &old_items[oi];
                    if (_wcsicmp(old->file_name, ni->file_name) == 0 &&
                        old->file_size == ni->file_size &&
                        CompareFileTime(&old->modified, &ni->modified) == 0 &&
                        old->thumb_target_w == target_bw && old->thumb_target_h == target_bh) {
                        ni->thumb = old->thumb;
                        old->thumb = NULL;
                        ni->width = old->width;
                        ni->height = old->height;
                        ni->thumb_target_w = old->thumb_target_w;
                        ni->thumb_target_h = old->thumb_target_h;
                        ni->thumb_state = THUMB_READY;
                        ni->thumb_loaded = true;
                        if (ni->thumb) {
                            preserved_bytes += (uint64_t)ni->thumb->stride * (uint64_t)ni->thumb->height;
                        }
                        break;
                    }
                    slot = (slot + 1u) & mask;
                }
            }
            free(ht);
        }
    }

    g_app.all_items = new_items;
    g_app.all_count = new_count;
    g_app.thumb_mem_bytes = preserved_bytes;
    g_app.vis_count = 0; /* Old visible indices no longer refer to this array. */
    if (g_app.thumb_cs_ready) LeaveCriticalSection(&g_app.thumb_cs);

    /* Free unpreserved old thumbnails outside lock */
    for (int i = 0; i < old_count; i++) ximg_free(old_items[i].thumb);
    free(old_items);
    thumb_drain_retired_ui();

    apply_filter_and_sort();

    wchar_t sel_norm[MAX_PATH] = {0};
    if (sel_copy[0]) normalize_folder_path(sel_copy, sel_norm, MAX_PATH);
    const wchar_t *sel_name = sel_norm[0] ? PathFindFileNameW(sel_norm) : NULL;

    int target_vis = -1;
    for (int i = 0; i < g_app.vis_count; i++) {
        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
        if (sel_norm[0] && (_wcsicmp(it->file_path, sel_norm) == 0 ||
                            (sel_name && sel_name[0] && !it->is_folder && _wcsicmp(it->file_name, sel_name) == 0))) {
            target_vis = i;
            break;
        }
        if (!sel_norm[0] && !it->is_folder && target_vis < 0) target_vis = i;
    }
    if (target_vis >= 0) {
        g_app.selected_vis = target_vis;
        g_app.selected_flags[target_vis] = true;
        ensure_vis_item_visible(target_vis);

        /* Always center initial thumbnail priority around target_vis even when window is hidden */
        int pri_lo = target_vis - 24;
        int pri_hi = target_vis + 40;
        if (pri_lo < 0) pri_lo = 0;
        if (pri_hi >= g_app.vis_count) pri_hi = g_app.vis_count - 1;
        if (g_app.thumb_cs_ready) {
            EnterCriticalSection(&g_app.thumb_cs);
            thumb_update_viewport_hints_locked(pri_lo, pri_hi);
            LeaveCriticalSection(&g_app.thumb_cs);
        }
        if (load_preview) load_preview_for_vis_index(target_vis, 0);
    } else {
        xsession_free(&g_app.session);
        refresh_preview_session();
    }
    thumb_wake_workers();
    if (!g_app.tree_user_nav) {
        tree_sync_to_folder(norm_folder);
    }
    InvalidateRect(g_app.thumb_grid, NULL, TRUE);
}

static void navigate_to_folder(const wchar_t *folder, const wchar_t *select_file) {
    navigate_to_folder_ex(folder, select_file, true);
}

/* ==================== Folder Tree Helpers ==================== */

typedef DWORD (WINAPI *PFN_WNetGetConnectionW)(LPCWSTR, LPWSTR, LPDWORD);

static bool query_network_drive_remote(wchar_t letter, wchar_t *out, size_t cap) {
    if (!out || cap == 0) return false;
    out[0] = 0;

    /* Fast local registry lookup first (never stalls on offline shares) */
    wchar_t reg_path[32];
    _snwprintf_s(reg_path, 32, _TRUNCATE, L"Network\\%c", letter);
    HKEY hKey = NULL;
    if (RegOpenKeyExW(HKEY_CURRENT_USER, reg_path, 0, KEY_READ, &hKey) == ERROR_SUCCESS) {
        DWORD type = 0, cb = (DWORD)(cap * sizeof(wchar_t));
        LONG rc = RegQueryValueExW(hKey, L"RemotePath", NULL, &type, (LPBYTE)out, &cb);
        RegCloseKey(hKey);
        if (rc == ERROR_SUCCESS && (type == REG_SZ || type == REG_EXPAND_SZ) && out[0]) {
            out[cap - 1] = 0;
            return true;
        }
        out[0] = 0;
    }

    /* Fallback to WNetGetConnectionW for non-persistent mapped drives */
    static PFN_WNetGetConnectionW pWNetGetConnectionW = NULL;
    static bool mpr_tried = false;
    if (!mpr_tried) {
        mpr_tried = true;
        HMODULE hmpr = LoadLibraryW(L"mpr.dll");
        if (hmpr) {
            pWNetGetConnectionW = (PFN_WNetGetConnectionW)GetProcAddress(hmpr, "WNetGetConnectionW");
        }
    }
    if (pWNetGetConnectionW) {
        wchar_t local[4] = { letter, L':', 0 };
        DWORD len = (DWORD)cap;
        DWORD rc = pWNetGetConnectionW(local, out, &len);
        if ((rc == NO_ERROR || rc == ERROR_CONNECTION_UNAVAIL) && out[0]) {
            out[cap - 1] = 0;
            return true;
        }
        out[0] = 0;
    }
    return false;
}

static void tree_format_drive_label(const wchar_t *root, wchar_t *out, size_t cap) {
    if (!root || !out || cap == 0) return;
    UINT dt = GetDriveTypeW(root);
    if (dt == DRIVE_REMOTE) {
        wchar_t remote[MAX_PATH] = {0};
        if (query_network_drive_remote(root[0], remote, MAX_PATH)) {
            _snwprintf_s(out, cap, _TRUNCATE, L"%s (%s)", root, remote);
            return;
        }
        wcscpy_s(out, cap, root);
        return;
    }
    if (dt == DRIVE_FIXED || dt == DRIVE_REMOVABLE || dt == DRIVE_RAMDISK) {
        DWORD old_err = 0;
        SetThreadErrorMode(SEM_FAILCRITICALERRORS, &old_err);
        wchar_t vol[128] = {0};
        BOOL ok = GetVolumeInformationW(root, vol, 128, NULL, NULL, NULL, NULL, 0);
        SetThreadErrorMode(old_err, NULL);
        if (ok && vol[0]) {
            _snwprintf_s(out, cap, _TRUNCATE, L"%s (%s)", root, vol);
            return;
        }
        if (dt == DRIVE_FIXED) {
            _snwprintf_s(out, cap, _TRUNCATE, L"%s (Local Disk)", root);
            return;
        }
    }
    wcscpy_s(out, cap, root);
}

static HTREEITEM tree_add_dir(HWND tree, HTREEITEM parent, const wchar_t *label, const wchar_t *path) {
    TVINSERTSTRUCTW tvis;
    memset(&tvis, 0, sizeof(tvis));
    tvis.hParent = parent;
    tvis.hInsertAfter = TVI_LAST;
    tvis.item.mask = TVIF_TEXT | TVIF_PARAM | TVIF_CHILDREN;
    tvis.item.pszText = (LPWSTR)label;
    tvis.item.lParam = (LPARAM)_wcsdup(path);
    tvis.item.cChildren = 1;
    return TreeView_InsertItem(tree, &tvis);
}

static const wchar_t *tree_get_item_path(HWND tree, HTREEITEM item) {
    if (!tree || !item) return NULL;
    TVITEMW ti;
    memset(&ti, 0, sizeof(ti));
    ti.mask = TVIF_PARAM;
    ti.hItem = item;
    if (!TreeView_GetItem(tree, &ti)) return NULL;
    return (const wchar_t *)ti.lParam;
}

static void tree_free_params(HWND tree, HTREEITEM item) {
    while (item) {
        HTREEITEM child = TreeView_GetChild(tree, item);
        if (child) tree_free_params(tree, child);
        TVITEMW ti; memset(&ti, 0, sizeof(ti));
        ti.mask = TVIF_PARAM; ti.hItem = item;
        if (TreeView_GetItem(tree, &ti) && ti.lParam) free((void *)ti.lParam);
        item = TreeView_GetNextSibling(tree, item);
    }
}

static int cmp_wstr_ptr_ci(const void *a, const void *b) {
    const wchar_t *sa = *(const wchar_t *const *)a;
    const wchar_t *sb = *(const wchar_t *const *)b;
    return _wcsicmp(sa, sb);
}

static bool tree_populate_children(HWND tree, HTREEITEM item) {
    if (!tree || !item) return false;
    if (TreeView_GetChild(tree, item)) return true;

    const wchar_t *p = tree_get_item_path(tree, item);
    if (!p || !p[0]) return false;

    wchar_t pat[MAX_PATH];
    join_path(pat, MAX_PATH, p, L"*");

    int cap = 32, count = 0;
    wchar_t **names = (wchar_t **)malloc(sizeof(wchar_t *) * (size_t)cap);
    if (!names) return false;

    WIN32_FIND_DATAW fd;
    HANDLE fh = FindFirstFileExW(pat, FindExInfoBasic, &fd, FindExSearchNameMatch, NULL, FIND_FIRST_EX_LARGE_FETCH);
    if (fh != INVALID_HANDLE_VALUE) {
        do {
            if ((fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) &&
                !(fd.cFileName[0] == L'.' && (fd.cFileName[1] == 0 || (fd.cFileName[1] == L'.' && fd.cFileName[2] == 0))) &&
                (g_settings.show_hidden || !(fd.dwFileAttributes & FILE_ATTRIBUTE_HIDDEN))) {
                if (count >= cap) {
                    cap *= 2;
                    wchar_t **grown = (wchar_t **)realloc(names, sizeof(wchar_t *) * (size_t)cap);
                    if (!grown) break;
                    names = grown;
                }
                wchar_t *dup = _wcsdup(fd.cFileName);
                if (dup) names[count++] = dup;
            }
        } while (FindNextFileW(fh, &fd));
        FindClose(fh);
    }

    if (count > 1) {
        qsort(names, (size_t)count, sizeof(wchar_t *), cmp_wstr_ptr_ci);
    }
    for (int i = 0; i < count; i++) {
        wchar_t sub[MAX_PATH];
        join_path(sub, MAX_PATH, p, names[i]);
        tree_add_dir(tree, item, names[i], sub);
        free(names[i]);
    }
    free(names);

    if (count == 0) {
        TVITEMW ci;
        memset(&ci, 0, sizeof(ci));
        ci.mask = TVIF_CHILDREN;
        ci.hItem = item;
        ci.cChildren = 0;
        TreeView_SetItem(tree, &ci);
        return false;
    }
    return true;
}

static HTREEITEM tree_find_child_by_path(HWND tree, HTREEITEM parent, const wchar_t *target_path) {
    HTREEITEM h = parent ? TreeView_GetChild(tree, parent) : TreeView_GetRoot(tree);
    while (h) {
        const wchar_t *p = tree_get_item_path(tree, h);
        if (p && _wcsicmp(p, target_path) == 0) return h;
        h = TreeView_GetNextSibling(tree, h);
    }
    return NULL;
}

static void tree_ensure_sel_visible(void) {
    if (!g_app.tree) return;
    HTREEITEM sel = TreeView_GetSelection(g_app.tree);
    if (!sel) return;
    TreeView_EnsureVisible(g_app.tree, sel);
    SendMessageW(g_app.tree, WM_HSCROLL, SB_LEFT, 0);
    RECT irc, crc;
    if (TreeView_GetItemRect(g_app.tree, sel, &irc, TRUE) && GetClientRect(g_app.tree, &crc)) {
        if (irc.right > crc.right) {
            TreeView_EnsureVisible(g_app.tree, sel);
        }
    }
}

static void tree_sync_to_folder(const wchar_t *folder) {
    if (!g_app.tree || !folder || !folder[0]) return;
    wchar_t norm[MAX_PATH] = {0};
    if (!normalize_folder_path(folder, norm, MAX_PATH)) return;

    HTREEITEM cur = NULL;
    wchar_t cur_path[MAX_PATH] = {0};

    if (g_app.tree_root[0]) {
        size_t rlen = wcslen(g_app.tree_root);
        bool under = (_wcsnicmp(norm, g_app.tree_root, rlen) == 0) &&
                     (norm[rlen] == 0 || norm[rlen] == L'\\' || g_app.tree_root[rlen - 1] == L'\\');
        if (!under) return;
        cur = TreeView_GetRoot(g_app.tree);
        if (!cur) return;
        wcscpy_s(cur_path, MAX_PATH, g_app.tree_root);
    } else if (norm[0] && norm[1] == L':') {
        /* Expand from the drive letter root so full drive letter and path are always visible */
        wchar_t drv = (norm[0] >= L'a' && norm[0] <= L'z') ? (wchar_t)(norm[0] - L'a' + L'A') : norm[0];
        wchar_t root[8] = { drv, L':', L'\\', 0 };
        cur = tree_find_child_by_path(g_app.tree, NULL, root);
        if (!cur) {
            wchar_t label[MAX_PATH + 32];
            tree_format_drive_label(root, label, MAX_PATH + 32);
            cur = tree_add_dir(g_app.tree, TVI_ROOT, label, root);
        }
        if (!cur) return;
        wcscpy_s(cur_path, MAX_PATH, root);
    } else if (norm[0] == L'\\' && norm[1] == L'\\') {
        /* UNC share path: \\server\share\... */
        const wchar_t *s1 = wcschr(norm + 2, L'\\');
        if (!s1 || !s1[1]) return;
        const wchar_t *s2 = wcschr(s1 + 1, L'\\');
        size_t rlen = s2 ? (size_t)(s2 - norm) : wcslen(norm);
        if (rlen >= MAX_PATH) rlen = MAX_PATH - 1;
        wcsncpy_s(cur_path, MAX_PATH, norm, rlen);
        cur_path[rlen] = 0;
        cur = tree_find_child_by_path(g_app.tree, NULL, cur_path);
        if (!cur) {
            cur = tree_add_dir(g_app.tree, TVI_ROOT, cur_path, cur_path);
        }
        if (!cur) return;
    } else {
        return;
    }

    g_app.tree_syncing = true;
    SendMessageW(g_app.tree, WM_SETREDRAW, FALSE, 0);

    const wchar_t *rem = norm + wcslen(cur_path);
    while (*rem == L'\\') rem++;

    while (*rem) {
        const wchar_t *slash = wcschr(rem, L'\\');
        wchar_t seg[MAX_PATH] = {0};
        if (slash) {
            size_t slen = (size_t)(slash - rem);
            if (slen >= MAX_PATH) slen = MAX_PATH - 1;
            wcsncpy_s(seg, MAX_PATH, rem, slen);
            seg[slen] = 0;
            rem = slash + 1;
            while (*rem == L'\\') rem++;
        } else {
            wcscpy_s(seg, MAX_PATH, rem);
            rem += wcslen(rem);
        }
        if (!seg[0]) continue;

        wchar_t next_path[MAX_PATH];
        join_path(next_path, MAX_PATH, cur_path, seg);

        tree_populate_children(g_app.tree, cur);
        HTREEITEM next_item = tree_find_child_by_path(g_app.tree, cur, next_path);
        if (!next_item) {
            DWORD a = GetFileAttributesW(next_path);
            if (a != INVALID_FILE_ATTRIBUTES && (a & FILE_ATTRIBUTE_DIRECTORY)) {
                TVITEMW pi;
                memset(&pi, 0, sizeof(pi));
                pi.mask = TVIF_CHILDREN;
                pi.hItem = cur;
                pi.cChildren = 1;
                TreeView_SetItem(g_app.tree, &pi);
                next_item = tree_add_dir(g_app.tree, cur, seg, next_path);
            } else {
                break;
            }
        }
        if (!next_item) break;

        TreeView_Expand(g_app.tree, cur, TVE_EXPAND);
        cur = next_item;
        wcscpy_s(cur_path, MAX_PATH, next_path);
    }

    bool changed = (TreeView_GetSelection(g_app.tree) != cur);
    if (changed) {
        TreeView_SelectItem(g_app.tree, cur);
    }
    SendMessageW(g_app.tree, WM_SETREDRAW, TRUE, 0);
    tree_ensure_sel_visible();
    if (changed) InvalidateRect(g_app.tree, NULL, TRUE);
    g_app.tree_syncing = false;
}

static void rebuild_folder_tree(const wchar_t *custom_root) {
    g_app.tree_syncing = true;
    tree_free_params(g_app.tree, TreeView_GetRoot(g_app.tree));
    TreeView_DeleteAllItems(g_app.tree);

    if (custom_root && custom_root[0]) {
        wchar_t norm_root[MAX_PATH] = {0};
        if (!normalize_folder_path(custom_root, norm_root, MAX_PATH)) {
            wcscpy_s(norm_root, MAX_PATH, custom_root);
        }
        wcscpy_s(g_app.tree_root, MAX_PATH, norm_root);
        tree_add_dir(g_app.tree, TVI_ROOT, norm_root, norm_root);
        g_app.tree_syncing = false;
        return;
    }
    g_app.tree_root[0] = 0;

    int csidls[3] = { CSIDL_MYPICTURES, CSIDL_DESKTOP, CSIDL_PERSONAL };
    const wchar_t *labels[3] = { L"Pictures", L"Desktop", L"Documents" };
    for (int i = 0; i < 3; i++) {
        wchar_t p[MAX_PATH], norm[MAX_PATH] = {0};
        if (SUCCEEDED(SHGetFolderPathW(NULL, csidls[i], NULL, 0, p))) {
            if (!normalize_folder_path(p, norm, MAX_PATH)) wcscpy_s(norm, MAX_PATH, p);
            tree_add_dir(g_app.tree, TVI_ROOT, labels[i], norm);
        }
    }

    DWORD drives = GetLogicalDrives();
    for (int i = 0; i < 26; i++) {
        if (drives & (1u << i)) {
            wchar_t root[8] = { (wchar_t)(L'A' + i), L':', L'\\', 0 };
            if (GetDriveTypeW(root) != DRIVE_NO_ROOT_DIR) {
                wchar_t label[MAX_PATH + 32];
                tree_format_drive_label(root, label, MAX_PATH + 32);
                tree_add_dir(g_app.tree, TVI_ROOT, label, root);
            }
        }
    }
    g_app.tree_syncing = false;
}

/* ==================== Thumbnail Grid Custom Control ==================== */

static void thumb_grid_metrics(HWND hwnd, int *out_cols, int *out_cell_w, int *out_cell_h) {
    RECT rc; GetClientRect(hwnd, &rc);
    int cw = g_settings.thumb_size + 24;
    int ch = g_settings.thumb_size + 44;
    int cols = (rc.right - 16) / cw;
    if (cols < 1) cols = 1;
    *out_cols = cols; *out_cell_w = cw; *out_cell_h = ch;
}

static int thumb_hit_test(HWND hwnd, int mx, int my, bool *hit_tag_box) {
    int cols, cw, ch;
    thumb_grid_metrics(hwnd, &cols, &cw, &ch);
    int y = my + g_app.scroll_y - 8;
    int x = mx - 8;
    if (x < 0 || y < 0) return -1;
    int col = x / cw, row = y / ch;
    if (col >= cols) return -1;
    int idx = row * cols + col;
    if (idx < 0 || idx >= g_app.vis_count) return -1;
    if (hit_tag_box) {
        int lx = x % cw, ly = y % ch;
        *hit_tag_box = (lx >= 10 && lx <= 28 && ly >= 10 && ly <= 28);
    }
    return idx;
}

static LRESULT CALLBACK thumb_grid_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    static int drag_idx = -1;
    switch (msg) {
        case WM_ERASEBKGND: return 1;

        case WM_MOUSEWHEEL: {
            int delta = GET_WHEEL_DELTA_WPARAM(wp);
            g_app.scroll_y -= delta / 2;
            if (g_app.scroll_y < 0) g_app.scroll_y = 0;
            sync_scroll_viewport_hints(hwnd);
            InvalidateRect(hwnd, NULL, FALSE);
            return 0;
        }

        case WM_VSCROLL: {
            SCROLLINFO si; memset(&si, 0, sizeof(si)); si.cbSize = sizeof(si); si.fMask = SIF_ALL;
            GetScrollInfo(hwnd, SB_VERT, &si);
            int y = si.nPos;
            switch (LOWORD(wp)) {
                case SB_LINEUP:   y -= 40; break;
                case SB_LINEDOWN: y += 40; break;
                case SB_PAGEUP:   y -= (int)si.nPage; break;
                case SB_PAGEDOWN: y += (int)si.nPage; break;
                case SB_THUMBTRACK: y = si.nTrackPos; break;
            }
            if (y < 0) y = 0;
            g_app.scroll_y = y;
            sync_scroll_viewport_hints(hwnd);
            InvalidateRect(hwnd, NULL, FALSE);
            return 0;
        }

        case WM_LBUTTONDOWN: {
            SetFocus(hwnd);
            bool hit_tag = false;
            int idx = thumb_hit_test(hwnd, GET_X_LPARAM(lp), GET_Y_LPARAM(lp), &hit_tag);
            if (idx < 0) return 0;

            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[idx]];
            if (hit_tag && !it->is_folder) {
                if (xdb_update(it->file_path, !it->is_tagged, 0, 0, XDB_TAG)) it->is_tagged = !it->is_tagged;
                else xui_msgbox(hwnd, L"Could not save the tag.", L"xImage", MB_OK | MB_ICONWARNING);
                InvalidateRect(hwnd, NULL, FALSE);
                return 0;
            }

            if (!allow_selection(idx)) return 0;
            bool ctrl = (GetKeyState(VK_CONTROL) & 0x8000) != 0;
            bool shift = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
            if (ctrl && g_app.selected_flags[idx] && !xui_confirm_edits(g_app.hwnd, &g_app.session)) return 0;
            if (!ctrl && !shift) {
                memset(g_app.selected_flags, 0, (size_t)g_app.vis_count);
                g_app.selected_flags[idx] = true;
            } else if (ctrl) {
                g_app.selected_flags[idx] = !g_app.selected_flags[idx];
            } else if (shift && g_app.selected_vis >= 0) {
                int lo = g_app.selected_vis < idx ? g_app.selected_vis : idx;
                int hi = g_app.selected_vis > idx ? g_app.selected_vis : idx;
                for (int k = lo; k <= hi; k++) g_app.selected_flags[k] = true;
            }
            if (shift && !ctrl) g_app.selected_flags[idx] = true;
            g_app.selected_vis = idx;
            drag_idx = idx;
            if (!g_app.selected_flags[idx]) {
                drag_idx = -1;
                clear_preview();
                g_app.selected_vis = -1;
                for (int i = 0; i < g_app.vis_count; ++i) {
                    if (g_app.selected_flags[i]) { g_app.selected_vis = i; load_preview_for_vis_index(i, 0); break; }
                }
            } else if (!it->is_folder && _wcsicmp(g_app.session.source_path, it->file_path)) {
                load_preview_for_vis_index(idx, 0);
            }
            InvalidateRect(hwnd, NULL, FALSE);
            update_status_bar();
            return 0;
        }

        case WM_LBUTTONUP: {
            if (drag_idx >= 0) {
                int drop_idx = thumb_hit_test(hwnd, GET_X_LPARAM(lp), GET_Y_LPARAM(lp), NULL);
                if (drop_idx >= 0 && drop_idx != drag_idx && drop_idx < g_app.vis_count) {
                    if (drag_idx >= g_app.vis_count || drag_idx != g_app.selected_vis ||
                        g_app.all_items[g_app.vis_indices[drag_idx]].is_folder ||
                        g_app.all_items[g_app.vis_indices[drop_idx]].is_folder || !xdb_begin()) {
                        drag_idx = -1;
                        return 0;
                    }
                    EnterCriticalSection(&g_app.thumb_cs);
                    g_app.selected_vis = xbrowser_reorder(g_app.vis_indices, g_app.selected_flags,
                        g_app.vis_count, g_app.selected_vis, drag_idx, drop_idx);
                    LeaveCriticalSection(&g_app.thumb_cs);
                    int ord = 1;
                    for (int i = 0; i < g_app.vis_count; i++) {
                        XBrowserItem *bi = &g_app.all_items[g_app.vis_indices[i]];
                        if (!bi->is_folder) {
                            bi->custom_order = ord++;
                            xdb_update(bi->file_path, false, 0, bi->custom_order, XDB_ORDER);
                        }
                    }
                    if (!xdb_end()) xui_msgbox(g_app.hwnd, L"Could not save the new order.", L"xImage", MB_OK | MB_ICONWARNING);
                    g_settings.sort_field = SORT_CUSTOM;
                    SendMessageW(g_app.cmb_sort, CB_SETCURSEL, SORT_CUSTOM, 0);
                    InvalidateRect(hwnd, NULL, FALSE);
                }
                drag_idx = -1;
            }
            return 0;
        }

        case WM_LBUTTONDBLCLK: {
            int idx = thumb_hit_test(hwnd, GET_X_LPARAM(lp), GET_Y_LPARAM(lp), NULL);
            if (idx < 0) return 0;
            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[idx]];
            if (it->is_folder) navigate_to_folder(it->file_path, NULL);
            else SendMessageW(g_app.hwnd, WM_COMMAND, IDM_VIEW_FULLSCREEN, 0);
            return 0;
        }

        case WM_MBUTTONDOWN:
            SendMessageW(g_app.hwnd, WM_COMMAND, IDM_VIEW_FULLSCREEN, 0);
            return 0;

        case WM_RBUTTONUP: {
            int idx = thumb_hit_test(hwnd, GET_X_LPARAM(lp), GET_Y_LPARAM(lp), NULL);
            if (idx < 0 || g_app.all_items[g_app.vis_indices[idx]].is_folder || !allow_selection(idx)) return 0;
            if (!g_app.selected_flags[idx]) {
                memset(g_app.selected_flags, 0, (size_t)g_app.vis_count);
                g_app.selected_flags[idx] = true;
            }
            g_app.selected_vis = idx;
            if (_wcsicmp(g_app.session.source_path, g_app.all_items[g_app.vis_indices[idx]].file_path))
                load_preview_for_vis_index(idx, 0);
            InvalidateRect(hwnd, NULL, FALSE);
            HMENU pop = CreatePopupMenu();
            AppendMenuW(pop, MF_STRING, IDM_VIEW_FULLSCREEN, L"Open in Full Screen (Enter)");
            AppendMenuW(pop, MF_STRING, IDM_TOOLS_COMPARE, L"Compare Selected (up to 4)...");
            AppendMenuW(pop, MF_STRING, IDM_TOOLS_SLIDESHOW, L"Start Slideshow...");
            AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
            AppendMenuW(pop, MF_STRING, IDM_EDIT_COPY_IMAGE, L"Copy Image\tCtrl+C");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_COPY_FILE, L"Copy File\tCtrl+Shift+C");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_COPY_PATH, L"Copy File Path");
            AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
            AppendMenuW(pop, MF_STRING, IDM_VIEW_TAG_TOGGLE, L"Tag / Untag Selected (\\)");
            AppendMenuW(pop, MF_STRING, IDM_VIEW_RATE_5, L"Rate 5 Stars");
            AppendMenuW(pop, MF_STRING, IDM_VIEW_RATE_0, L"Clear Rating");
            AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
            AppendMenuW(pop, MF_STRING, IDM_EDIT_ROT_LEFT, L"Rotate Left 90");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_ROT_RIGHT, L"Rotate Right 90");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_CROP, L"Crop Board...");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_DRAW, L"Draw Board...");
            AppendMenuW(pop, MF_STRING, IDM_TOOLS_BATCH, L"Batch Convert / Rename...");
            AppendMenuW(pop, MF_STRING, IDM_EDIT_EXT_EDITOR, L"Edit with External Program (E)");
            AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
            AppendMenuW(pop, MF_STRING, IDM_FILE_COPY_TO, L"Copy to Folder...");
            AppendMenuW(pop, MF_STRING, IDM_FILE_MOVE_TO, L"Move to Folder...");
            AppendMenuW(pop, MF_STRING, IDM_FILE_RENAME, L"Rename...");
            AppendMenuW(pop, MF_STRING, IDM_FILE_DELETE, L"Delete");
            AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
            AppendMenuW(pop, MF_STRING, IDM_CREATE_CONTACT, L"Contact Sheet...");
            AppendMenuW(pop, MF_STRING, IDM_CREATE_MONTAGE, L"Photo Montage (Wallpaper Anywhere)...");
            AppendMenuW(pop, MF_STRING, IDM_CREATE_WALL_FILL, L"Set as Desktop Wallpaper");
            AppendMenuW(pop, MF_STRING, IDM_FILE_EXPLORER, L"Open in Explorer (W)");

            POINT pt; GetCursorPos(&pt);
            TrackPopupMenu(pop, TPM_RIGHTBUTTON, pt.x, pt.y, 0, g_app.hwnd, NULL);
            DestroyMenu(pop);
            return 0;
        }

        case WM_PAINT: {
            PAINTSTRUCT ps;
            HDC hdc = BeginPaint(hwnd, &ps);
            RECT rc; GetClientRect(hwnd, &rc);
            int w = rc.right, h = rc.bottom;
            if (w <= 0 || h <= 0) { EndPaint(hwnd, &ps); return 0; }

            if (!g_app.thumb_buf_dc || !g_app.thumb_buf_bm || g_app.thumb_buf_w < w || g_app.thumb_buf_h < h) {
                if (g_app.thumb_buf_dc && g_app.thumb_buf_old) SelectObject(g_app.thumb_buf_dc, g_app.thumb_buf_old);
                if (g_app.thumb_buf_bm) { DeleteObject(g_app.thumb_buf_bm); g_app.thumb_buf_bm = NULL; }
                if (!g_app.thumb_buf_dc) g_app.thumb_buf_dc = CreateCompatibleDC(hdc);
                int nw = w + 160, nh = h + 160;
                g_app.thumb_buf_bm = CreateCompatibleBitmap(hdc, nw, nh);
                g_app.thumb_buf_old = SelectObject(g_app.thumb_buf_dc, g_app.thumb_buf_bm);
                g_app.thumb_buf_w = nw;
                g_app.thumb_buf_h = nh;
            }
            HDC mem = g_app.thumb_buf_dc;

            FillRect(mem, &rc, g_theme.br_surface_bg);

            int cols, cw, ch;
            thumb_grid_metrics(hwnd, &cols, &cw, &ch);
            int total_rows = (g_app.vis_count + cols - 1) / cols;
            int content_h = total_rows * ch + 16;

            int sb_max = content_h > h ? content_h : h;
            if (g_app.scroll_y > sb_max - h) g_app.scroll_y = sb_max - h;
            if (g_app.scroll_y < 0) g_app.scroll_y = 0;
            if (sb_max != g_app.last_sb_max || h != g_app.last_sb_page || g_app.scroll_y != g_app.last_sb_pos) {
                SCROLLINFO si; memset(&si, 0, sizeof(si)); si.cbSize = sizeof(si);
                si.fMask = SIF_RANGE | SIF_PAGE | SIF_POS;
                si.nMin = 0; si.nMax = sb_max; si.nPage = (UINT)h; si.nPos = g_app.scroll_y;
                SetScrollInfo(hwnd, SB_VERT, &si, TRUE);
                g_app.last_sb_max = sb_max;
                g_app.last_sb_page = h;
                g_app.last_sb_pos = g_app.scroll_y;
            }

            int first_row = g_app.scroll_y / ch;
            int last_row = (g_app.scroll_y + h) / ch + 1;
            if (first_row < 0) first_row = 0;
            bool need_worker = false;
            bool live_resizing = (InterlockedCompareExchange(&g_app.in_live_resize, 0, 0) != 0);

            if (!g_app.grid_pen_sel) thumb_refresh_grid_gdi();
            HGDIOBJ hollow = GetStockObject(HOLLOW_BRUSH);

            /* Enforce RAM budget before taking a lock-free paint snapshot */
            if (g_app.thumb_mem_bytes > XTHUMB_MEM_BUDGET_BYTES) {
                thumb_evict_distant_ui();
            }

            /* Snapshot visible card thumbnail pointers under lock (~2 microseconds), then draw lock-free! */
            typedef struct {
                int vi;
                int row;
                int col;
                XBrowserItem *it;
                XImage *thumb;
                int thumb_state;
                int width;
                int height;
            } ThumbPaintSnap;

            int max_vis = (last_row - first_row + 1) * cols;
            if (max_vis < 1) max_vis = 1;
            ThumbPaintSnap stack_snaps[128];
            ThumbPaintSnap *snaps = (max_vis <= 128) ? stack_snaps : (ThumbPaintSnap *)malloc(sizeof(ThumbPaintSnap) * (size_t)max_vis);
            int snap_count = 0;

            if (g_app.thumb_cs_ready) EnterCriticalSection(&g_app.thumb_cs);
            thumb_update_viewport_hints_locked(first_row * cols, (last_row + 1) * cols - 1);
            if (snaps && g_app.vis_count > 0 && g_app.vis_indices && g_app.all_items) {
                for (int r = first_row; r <= last_row; r++) {
                    for (int c = 0; c < cols; c++) {
                        int vi = r * cols + c;
                        if (vi < 0 || vi >= g_app.vis_count) continue;
                        int ai = g_app.vis_indices[vi];
                        if (ai < 0 || ai >= g_app.all_count) continue;
                        XBrowserItem *it = &g_app.all_items[ai];
                        ThumbPaintSnap *s = &snaps[snap_count++];
                        s->vi = vi;
                        s->row = r;
                        s->col = c;
                        s->it = it;
                        s->thumb = it->thumb;
                        s->thumb_state = it->thumb_state;
                        s->width = it->width;
                        s->height = it->height;
                        if (!it->is_folder && s->thumb_state != THUMB_READY) need_worker = true;
                    }
                }
            }
            if (g_app.thumb_cs_ready) LeaveCriticalSection(&g_app.thumb_cs);

            SetBkMode(mem, TRANSPARENT);
            if (g_app.vis_count == 0) {
                const wchar_t *empty_msg = (g_app.all_count > 0)
                    ? L"No images match the current filter."
                    : L"No supported images in this folder.";
                SelectObject(mem, g_theme.font_ui);
                SetTextColor(mem, g_theme.text_secondary);
                DrawTextW(mem, empty_msg, -1, &rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
            }

            for (int si = 0; si < snap_count; si++) {
                ThumbPaintSnap *s = &snaps[si];
                XBrowserItem *it = s->it;
                int vi = s->vi;

                int cx = 8 + s->col * cw, cy = 8 + s->row * ch - g_app.scroll_y;
                RECT card = { cx + 4, cy + 4, cx + cw - 4, cy + ch - 4 };
                bool sel = g_app.selected_flags[vi];

                FillRect(mem, &card, sel ? g_theme.br_selection_bg : g_theme.br_panel_bg);
                HGDIOBJ op = SelectObject(mem, sel ? g_app.grid_pen_sel : g_app.grid_pen_norm);
                HGDIOBJ ob2 = SelectObject(mem, hollow);
                Rectangle(mem, card.left, card.top, card.right, card.bottom);
                SelectObject(mem, ob2); SelectObject(mem, op);

                int img_box = g_settings.thumb_size;
                RECT ibox = { card.left + 6, card.top + 6, card.right - 6, card.top + 6 + img_box - 10 };
                FillRect(mem, &ibox, g_app.grid_br_cbg);

                if (it->is_folder) {
                    int fw = (ibox.right - ibox.left) * 64 / 100;
                    int fh = (ibox.bottom - ibox.top) * 52 / 100;
                    int fx = ibox.left + ((ibox.right - ibox.left) - fw) / 2;
                    int fy = ibox.top + ((ibox.bottom - ibox.top) - fh) / 2 + 4;
                    RECT tab_r = { fx, fy - 11, fx + fw * 42 / 100, fy + 2 };
                    RECT body_r = { fx, fy, fx + fw, fy + fh };
                    RECT hi_r = { fx + 2, fy + 3, fx + fw - 2, fy + 7 };
                    FillRect(mem, &tab_r, g_app.grid_br_ftab);
                    FillRect(mem, &body_r, g_app.grid_br_fbod);
                    FillRect(mem, &hi_r, g_app.grid_br_fhi);
                } else {
                    if (s->thumb) {
                        int bw = ibox.right - ibox.left - 4, bh = ibox.bottom - ibox.top - 4;
                        int dw = s->thumb->width, dh = s->thumb->height;
                        if (dw > bw || dh > bh || (dw < bw - 2 && dh < bh - 2)) {
                            double sc = (double)bw / s->thumb->width;
                            if ((double)bh / s->thumb->height < sc) sc = (double)bh / s->thumb->height;
                            dw = (int)(s->thumb->width * sc + 0.5);
                            dh = (int)(s->thumb->height * sc + 0.5);
                            if (dw < 1) dw = 1;
                            if (dh < 1) dh = 1;
                            if (dw > bw) dw = bw;
                            if (dh > bh) dh = bh;
                        }
                        ximg_draw_to_hdc(mem, s->thumb, ibox.left + 2 + (bw - dw)/2, ibox.top + 2 + (bh - dh)/2, dw, dh, !live_resizing);
                    } else if (s->thumb_state != THUMB_READY) {
                        SelectObject(mem, g_theme.font_small);
                        SetTextColor(mem, g_theme.text_secondary);
                        DrawTextW(mem, L"...", -1, &ibox, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
                    } else {
                        const wchar_t *ext = PathFindExtensionW(it->file_name);
                        SelectObject(mem, g_theme.font_bold);
                        SetTextColor(mem, g_theme.text_secondary);
                        DrawTextW(mem, (ext && ext[0]) ? ext + 1 : L"IMG", -1, &ibox, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
                    }

                    /* Tag checkbox badge */
                    RECT tag_rc = { card.left + 8, card.top + 8, card.left + 22, card.top + 22 };
                    FillRect(mem, &tag_rc, it->is_tagged ? g_app.grid_br_tag1 : g_app.grid_br_tag0);
                    if (it->is_tagged) {
                        SelectObject(mem, g_theme.font_small);
                        SetTextColor(mem, RGB(255, 255, 255));
                        TextOutW(mem, tag_rc.left + 3, tag_rc.top - 1, L"T", 1);
                    }

                    /* Star rating badge */
                    if (it->rating > 0) {
                        wchar_t stars[8] = {0};
                        for (int st_i = 0; st_i < it->rating && st_i < 5; st_i++) stars[st_i] = L'*';
                        RECT sr = { ibox.right - 44, ibox.bottom - 16, ibox.right - 2, ibox.bottom - 2 };
                        FillRect(mem, &sr, g_app.grid_br_star);
                        SelectObject(mem, g_theme.font_bold);
                        SetTextColor(mem, RGB(251, 191, 36));
                        DrawTextW(mem, stars, -1, &sr, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
                    }
                }

                /* Filename + Dimensions */
                SelectObject(mem, g_theme.font_small);
                SetTextColor(mem, g_theme.text_primary);
                RECT fnr = { card.left + 4, ibox.bottom + 3, card.right - 4, ibox.bottom + 19 };
                DrawTextW(mem, it->file_name, -1, &fnr, DT_CENTER | DT_SINGLELINE | DT_END_ELLIPSIS);

                if (!it->is_folder) {
                    wchar_t sub[64], sz[24];
                    format_size(it->file_size, sz, 24);
                    if (s->width > 0) _snwprintf_s(sub, 64, _TRUNCATE, L"%dx%d | %s", s->width, s->height, sz);
                    else wcscpy_s(sub, 64, sz);
                    SetTextColor(mem, g_theme.text_secondary);
                    RECT dr = { card.left + 4, ibox.bottom + 18, card.right - 4, card.bottom - 2 };
                    DrawTextW(mem, sub, -1, &dr, DT_CENTER | DT_SINGLELINE | DT_END_ELLIPSIS);
                }
            }
            if (snaps && snaps != stack_snaps) free(snaps);

            /* Free any thumbnails retired by workers while painting */
            thumb_drain_retired_ui();
            if (need_worker && !live_resizing) thumb_wake_workers();

            BitBlt(hdc, 0, 0, w, h, mem, 0, 0, SRCCOPY);
            EndPaint(hwnd, &ps);
            return 0;
        }

        case WM_APP_THUMB_LOADED:
            InterlockedExchange(&g_app.thumb_repaint_pending, 0);
            if (!g_app.thumb_repaint_timer_active) {
                InvalidateRect(hwnd, NULL, FALSE);
                g_app.thumb_repaint_timer_active = true;
                g_app.thumb_repaint_dirty = false;
                SetTimer(hwnd, THUMB_REPAINT_TIMER_ID, 16, NULL);
            } else {
                g_app.thumb_repaint_dirty = true;
            }
            return 0;

        case WM_TIMER:
            if (wp == THUMB_REPAINT_TIMER_ID) {
                if (g_app.thumb_repaint_dirty) {
                    g_app.thumb_repaint_dirty = false;
                    InvalidateRect(hwnd, NULL, FALSE);
                } else {
                    KillTimer(hwnd, THUMB_REPAINT_TIMER_ID);
                    g_app.thumb_repaint_timer_active = false;
                }
                return 0;
            }
            break;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

/* ==================== Selected Files Helper ==================== */

static int collect_selected_files(const wchar_t ***out_list, bool fallback_all) {
    int cap = g_app.vis_count > 0 ? g_app.vis_count : 1;
    const wchar_t **arr = (const wchar_t **)calloc((size_t)cap, sizeof(wchar_t *));
    int n = 0;
    for (int i = 0; i < g_app.vis_count; i++) {
        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
        if (!it->is_folder && g_app.selected_flags[i]) arr[n++] = it->file_path;
    }
    if (n == 0 && fallback_all) {
        for (int i = 0; i < g_app.vis_count; i++) {
            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
            if (!it->is_folder) arr[n++] = it->file_path;
        }
    }
    *out_list = arr;
    return n;
}

/* ==================== Background Auto-Update Thread ==================== */

typedef struct {
    HWND target;
    wchar_t owner[64];
    wchar_t repo[64];
} UpdateCheckReq;

static void save_window_placement(HWND hwnd);

static void open_url_utf8(const char *url) {
    if (!url || !url[0]) return;
    wchar_t wurl[512] = {0};
    MultiByteToWideChar(CP_UTF8, 0, url, -1, wurl, 512);
    if (wurl[0]) ShellExecuteW(NULL, L"open", wurl, NULL, NULL, SW_SHOWNORMAL);
}

static DWORD WINAPI update_check_thread(LPVOID param) {
    UpdateCheckReq *req = (UpdateCheckReq *)param;
    if (!req) return 0;
    XUpdateRelease *rel = (XUpdateRelease *)calloc(1, sizeof(XUpdateRelease));
    bool ok = rel && xupdate_check_github(req->owner, req->repo, rel);
    if (ok) {
        if (!IsWindow(req->target) || !PostMessageW(req->target, WM_APP_UPDATE_READY, 1, (LPARAM)rel)) {
            free(rel);
        }
    } else {
        free(rel);
        if (IsWindow(req->target)) {
            PostMessageW(req->target, WM_APP_UPDATE_READY, 0, 0);
        }
    }
    free(req);
    return 0;
}

static void maybe_start_auto_update_check(HWND hwnd, bool is_startup) {
    if (!hwnd || !IsWindow(hwnd)) return;
    if (g_app.update_check_inflight || g_app.update_prompt_open) return;
    if (!xupdate_should_check(g_settings.auto_update_enabled,
                              g_settings.update_check_interval_hours,
                              g_settings.last_update_check_unix,
                              (int64_t)time(NULL),
                              is_startup)) {
        return;
    }
    UpdateCheckReq *req = (UpdateCheckReq *)calloc(1, sizeof(UpdateCheckReq));
    if (!req) return;
    req->target = hwnd;
    wcscpy_s(req->owner, 64, g_settings.github_owner);
    wcscpy_s(req->repo, 64, g_settings.github_repo);
    g_app.update_check_inflight = true;
    HANDLE th = CreateThread(NULL, 0, update_check_thread, req, 0, NULL);
    if (th) {
        CloseHandle(th);
    } else {
        g_app.update_check_inflight = false;
        free(req);
    }
}

static HWND pick_update_prompt_owner(void) {
    HWND fs = xui_fullscreen_get_active();
    if (fs && IsWindowVisible(fs)) return fs;
    if (g_app.hwnd && IsWindowVisible(g_app.hwnd)) return g_app.hwnd;
    return NULL;
}

static void handle_update_prompt(HWND owner, const XUpdateRelease *rel, bool show_uptodate_msg) {
    if (!rel) return;
    g_settings.last_update_check_unix = (int64_t)time(NULL);
    xsettings_save(&g_settings, NULL);

    if (rel->update_available) {
        g_app.pending_update = *rel;
        g_app.has_pending_update = true;
        update_status_bar();

        g_app.update_prompt_open = true;
        int act = xui_dlg_update_available(owner, rel);
        g_app.update_prompt_open = false;

        if (act == XUPD_ACT_DOWNLOAD && rel->asset_url[0]) {
            if (!xui_confirm_edits(owner, &g_app.session) || !xui_fullscreen_confirm_edits()) return;
            wchar_t local_asset[MAX_PATH] = {0};
            if (xupdate_download_asset(rel, local_asset, MAX_PATH) && xupdate_launch_installer(local_asset, rel)) {
                HWND active_fs = xui_fullscreen_get_active();
                if (active_fs) {
                    PostQuitMessage(0);
                    DestroyWindow(active_fs);
                } else if (g_app.hwnd && IsWindow(g_app.hwnd)) {
                    if (IsWindowVisible(g_app.hwnd)) save_window_placement(g_app.hwnd);
                    DestroyWindow(g_app.hwnd);
                }
            } else {
                xui_msgbox(owner, L"Download failed. Opening GitHub release page instead.", L"Auto-Update", MB_OK | MB_ICONWARNING);
                open_url_utf8(rel->html_url);
            }
        } else if ((act == XUPD_ACT_VIEW_PAGE || act == XUPD_ACT_DOWNLOAD) && rel->html_url[0]) {
            open_url_utf8(rel->html_url);
        }
    } else if (show_uptodate_msg) {
        wchar_t msg[256];
        _snwprintf_s(msg, 256, _TRUNCATE, L"xImage v%s is up to date!", XIMAGE_VERSION_STR);
        xui_msgbox(owner, msg, L"Check for Updates", MB_OK | MB_ICONINFORMATION);
    }
}

/* ==================== Layout & Main Window Proc ==================== */

static void layout_main_window(void) {
    RECT rc; GetClientRect(g_app.hwnd, &rc);
    int w = rc.right, h = rc.bottom;
    int top_h = 68;
    int status_h = 24;
    int body_h = h - top_h - status_h;
    if (body_h < 100) body_h = 100;

    int left_w = 320;
    int tree_h = body_h * 45 / 100;
    int hist_h = 135;
    int prev_h = body_h - tree_h - hist_h - 8;
    if (prev_h < 80) prev_h = 80;

    HWND goBtn = GetDlgItem(g_app.hwnd, IDC_ADDR_GO);
    HDWP dwp = BeginDeferWindowPos(7);
    if (dwp) {
        UINT fl = SWP_NOZORDER | SWP_NOACTIVATE;
        dwp = DeferWindowPos(dwp, g_app.addr_edit, NULL, 774, 5, w - 828 > 100 ? w - 828 : 100, 24, fl);
        if (goBtn) dwp = DeferWindowPos(dwp, goBtn, NULL, w - 48, 5, 42, 24, fl);
        dwp = DeferWindowPos(dwp, g_app.tree, NULL, 4, top_h, left_w - 6, tree_h, fl);
        dwp = DeferWindowPos(dwp, g_app.preview_canvas, NULL, 4, top_h + tree_h + 4, left_w - 6, prev_h, fl);
        dwp = DeferWindowPos(dwp, g_app.histogram, NULL, 4, top_h + tree_h + prev_h + 8, left_w - 6, hist_h, fl);
        dwp = DeferWindowPos(dwp, g_app.thumb_grid, NULL, left_w + 4, top_h, w - left_w - 8, body_h, fl);
        dwp = DeferWindowPos(dwp, g_app.statusbar, NULL, 0, h - status_h, w, status_h, fl);
        EndDeferWindowPos(dwp);
    }
    InvalidateRect(g_app.statusbar, NULL, FALSE);
}

static BOOL CALLBACK enum_secondary_mon(HMONITOR hMon, HDC dc, LPRECT r, LPARAM data) {
    (void)dc;
    MONITORINFO mi; mi.cbSize = sizeof(mi);
    if (GetMonitorInfoW(hMon, &mi) && !(mi.dwFlags & MONITORINFOF_PRIMARY)) {
        *(RECT *)data = *r;
        return FALSE;
    }
    return TRUE;
}

static void save_captured_and_select(XImage *cap) {
    if (!cap) return;
    SYSTEMTIME st; GetLocalTime(&st);
    wchar_t out[MAX_PATH];
    _snwprintf_s(out, MAX_PATH, _TRUNCATE, L"%s\\Capture_%04d%02d%02d_%02d%02d%02d.png",
                 g_app.current_folder, st.wYear, st.wMonth, st.wDay, st.wHour, st.wMinute, st.wSecond);
    ximg_save(cap, out, 95);
    ximg_free(cap);
    navigate_to_folder(g_app.current_folder, out);
}

static void save_window_placement(HWND hwnd) {
    if (!hwnd || !IsWindow(hwnd)) return;
    WINDOWPLACEMENT wp;
    memset(&wp, 0, sizeof(wp));
    wp.length = sizeof(wp);
    if (!GetWindowPlacement(hwnd, &wp)) return;

    int w = wp.rcNormalPosition.right - wp.rcNormalPosition.left;
    int h = wp.rcNormalPosition.bottom - wp.rcNormalPosition.top;
    if (w < 480 || h < 360) return;

    g_settings.has_win_placement = true;
    g_settings.win_x = wp.rcNormalPosition.left;
    g_settings.win_y = wp.rcNormalPosition.top;
    g_settings.win_w = w;
    g_settings.win_h = h;
    g_settings.win_maximized = (wp.showCmd == SW_SHOWMAXIMIZED);
    xsettings_save(&g_settings, NULL);
}

static LRESULT CALLBACK main_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    LRESULT mb_res = 0;
    if (xtheme_handle_menubar_msg(hwnd, msg, wp, lp, &mb_res)) return mb_res;

    switch (msg) {
        case WM_DRAWITEM:
            xtheme_draw_button((const DRAWITEMSTRUCT *)lp);
            return TRUE;

        case WM_CREATE: {
            g_app.hwnd = hwnd;
            HINSTANCE hi = g_app.hInst;

            /* Toolbar Row 1 */
            const struct { const wchar_t *t; int id; int w; } tbtns[] = {
                {L"Up", IDC_BTN_UP, 36}, {L"Refr", IDC_BTN_REFRESH, 42},
                {L"Full Screen", IDC_BTN_FS, 74}, {L"Compare", IDC_BTN_COMPARE, 64}, {L"Slideshow", IDC_BTN_SLIDE, 68},
                {L"RotL", IDC_BTN_ROTL, 42}, {L"RotR", IDC_BTN_ROTR, 42},
                {L"Crop", IDC_BTN_CROP, 46}, {L"Draw", IDC_BTN_DRAW, 46}, {L"Batch", IDC_BTN_BATCH, 48},
                {L"Capture", IDC_BTN_CAPTURE, 58}, {L"Print", IDC_BTN_PRINT, 44},
                {L"System", IDC_BTN_THEME, 56}, {L"Settings", IDC_BTN_SETTINGS, 58}
            };
            int bx = 6;
            for (int i = 0; i < 14; i++) {
                HWND b = CreateWindowW(L"BUTTON", tbtns[i].t, WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                       bx, 5, tbtns[i].w, 24, hwnd, (HMENU)(INT_PTR)tbtns[i].id, hi, NULL);
                SendMessageW(b, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
                if (tbtns[i].id == IDC_BTN_THEME) g_app.btn_theme = b;
                bx += tbtns[i].w + 3;
            }
            g_app.addr_edit = CreateWindowExW(0, L"EDIT", L"", WS_CHILD | WS_VISIBLE | WS_BORDER | ES_AUTOHSCROLL,
                                              770, 5, 420, 24, hwnd, (HMENU)IDC_ADDR_EDIT, hi, NULL);
            SendMessageW(g_app.addr_edit, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
            HWND gob = CreateWindowW(L"BUTTON", L"Go", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, 1200, 5, 42, 24, hwnd, (HMENU)IDC_ADDR_GO, hi, NULL);
            SendMessageW(gob, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);

            /* Filter / Sort Row 2 */
            HWND flbl = CreateWindowW(L"STATIC", L"Filter:", WS_CHILD | WS_VISIBLE, 8, 39, 38, 20, hwnd, NULL, hi, NULL);
            SendMessageW(flbl, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
            g_app.filter_edit = CreateWindowExW(0, L"EDIT", L"", WS_CHILD | WS_VISIBLE | WS_BORDER | ES_AUTOHSCROLL,
                                                48, 36, 150, 22, hwnd, (HMENU)IDC_FILTER_EDIT, hi, NULL);
            SendMessageW(g_app.filter_edit, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);

            g_app.chk_tagged = CreateWindowW(L"BUTTON", L"Tagged Only", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                             208, 36, 98, 22, hwnd, (HMENU)IDC_CHK_TAGGED, hi, NULL);
            SetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA, 1); /* 1=unchecked, 2=checked */
            SendMessageW(g_app.chk_tagged, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);

            g_app.cmb_rating = CreateWindowW(L"COMBOBOX", L"", WS_CHILD | WS_VISIBLE | CBS_DROPDOWNLIST,
                                             312, 36, 75, 160, hwnd, (HMENU)IDC_CMB_RATING, hi, NULL);
            SendMessageW(g_app.cmb_rating, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
            const wchar_t *rnames[] = { L"All *", L"1*+", L"2*+", L"3*+", L"4*+", L"5*" };
            for (int i = 0; i < 6; i++) SendMessageW(g_app.cmb_rating, CB_ADDSTRING, 0, (LPARAM)rnames[i]);
            SendMessageW(g_app.cmb_rating, CB_SETCURSEL, 0, 0);

            g_app.cmb_sort = CreateWindowW(L"COMBOBOX", L"", WS_CHILD | WS_VISIBLE | CBS_DROPDOWNLIST,
                                           394, 36, 122, 180, hwnd, (HMENU)IDC_CMB_SORT, hi, NULL);
            SendMessageW(g_app.cmb_sort, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
            const wchar_t *snames[] = { L"Sort: Name", L"Sort: Modified", L"Sort: Size", L"Sort: Type", L"Sort: Rating", L"Sort: Custom" };
            for (int i = 0; i < 6; i++) SendMessageW(g_app.cmb_sort, CB_ADDSTRING, 0, (LPARAM)snames[i]);
            SendMessageW(g_app.cmb_sort, CB_SETCURSEL, (WPARAM)g_settings.sort_field, 0);

            g_app.btn_sortdir = CreateWindowW(L"BUTTON", g_settings.sort_desc ? L"Desc" : L"Asc", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                              522, 36, 48, 22, hwnd, (HMENU)IDC_BTN_SORTDIR, hi, NULL);
            SendMessageW(g_app.btn_sortdir, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);

            HWND tlbl = CreateWindowW(L"STATIC", L"Thumb:", WS_CHILD | WS_VISIBLE, 584, 39, 46, 20, hwnd, NULL, hi, NULL);
            SendMessageW(tlbl, WM_SETFONT, (WPARAM)g_theme.font_small, TRUE);
            g_app.thumb_slider = CreateWindowW(TRACKBAR_CLASSW, L"", WS_CHILD | WS_VISIBLE | TBS_HORZ | TBS_NOTICKS,
                                               632, 36, 120, 22, hwnd, (HMENU)IDC_THUMB_SLIDER, hi, NULL);
            SendMessageW(g_app.thumb_slider, TBM_SETRANGE, TRUE, MAKELONG(96, 280));
            SendMessageW(g_app.thumb_slider, TBM_SETPOS, TRUE, g_settings.thumb_size);

            /* 3 Main Panes */
            g_app.tree = CreateWindowExW(0, WC_TREEVIEWW, L"",
                WS_CHILD | WS_VISIBLE | WS_BORDER | TVS_HASLINES | TVS_LINESATROOT | TVS_HASBUTTONS | TVS_SHOWSELALWAYS,
                0, 0, 100, 100, hwnd, (HMENU)IDC_TREE, hi, NULL);
            SendMessageW(g_app.tree, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
            TreeView_SetIndent(g_app.tree, 14);

            g_app.preview_canvas = xui_canvas_create(hwnd, hi, IDC_PREVIEW_CANVAS);
            g_app.histogram = xui_hist_create(hwnd, hi, IDC_HISTOGRAM);

            g_app.thumb_grid = CreateWindowExW(0, THUMB_CLASS, L"",
                WS_CHILD | WS_VISIBLE | WS_BORDER | WS_VSCROLL | WS_TABSTOP,
                0, 0, 100, 100, hwnd, (HMENU)IDC_THUMB_GRID, hi, NULL);

            g_app.statusbar = CreateWindowExW(0, STATUS_CLASS, L"", WS_CHILD | WS_VISIBLE,
                                              0, 0, 100, 24, hwnd, (HMENU)IDC_STATUSBAR, hi, NULL);

            DragAcceptFiles(hwnd, TRUE);
            g_app.selected_vis = -1;
            g_app.ring_down = 0;
            g_app.ring_up = -1;
            InitializeCriticalSection(&g_app.thumb_cs);
            InitializeConditionVariable(&g_app.thumb_cv);
            g_app.thumb_cs_ready = true;
            {
                SYSTEM_INFO si;
                GetSystemInfo(&si);
                int nw = (int)si.dwNumberOfProcessors / 2;
                if (nw < 2) nw = 2;
                if (nw > MAX_THUMB_WORKERS) nw = MAX_THUMB_WORKERS;
                g_app.thumb_worker_count = nw;
                for (int i = 0; i < nw; i++) {
                    HANDLE th = CreateThread(NULL, 0, thumb_worker_thread, NULL, 0, NULL);
                    if (th) SetThreadPriority(th, THREAD_PRIORITY_BELOW_NORMAL);
                    g_app.thumb_threads[i] = th;
                }
            }
            InitializeCriticalSection(&g_app.prev_cs);
            InitializeConditionVariable(&g_app.prev_cv);
            g_app.prev_cs_ready = true;
            g_app.prev_thread = CreateThread(NULL, 0, preview_worker_thread, NULL, 0, NULL);
            rebuild_folder_tree(NULL);
            refresh_favorites_menu();
            sync_theme_ui();
            layout_main_window();
            SetTimer(hwnd, UPDATE_CHECK_TIMER_ID, UPDATE_POLL_INTERVAL_MS, NULL);
            return 0;
        }

        case WM_SIZE:
            layout_main_window();
            if (IsWindowVisible(hwnd) && (wp == SIZE_MAXIMIZED || (wp == SIZE_RESTORED && g_app.last_was_maximized))) {
                g_app.last_was_maximized = (wp == SIZE_MAXIMIZED);
                save_window_placement(hwnd);
            } else if (wp == SIZE_MAXIMIZED) {
                g_app.last_was_maximized = true;
            }
            return 0;

        case WM_ENTERSIZEMOVE:
            InterlockedExchange(&g_app.in_live_resize, 1);
            return 0;

        case WM_EXITSIZEMOVE:
            InterlockedExchange(&g_app.in_live_resize, 0);
            save_window_placement(hwnd);
            thumb_wake_workers();
            if (g_app.thumb_grid) InvalidateRect(g_app.thumb_grid, NULL, FALSE);
            return 0;

        case WM_CLOSE:
            if (!xui_confirm_edits(hwnd, &g_app.session)) return 0;
            save_window_placement(hwnd);
            DestroyWindow(hwnd);
            return 0;

        case WM_SETTINGCHANGE:
            if (lp && _wcsicmp((const wchar_t *)lp, L"ImmersiveColorSet") == 0) {
                xtheme_refresh_system();
                sync_theme_ui();
            }
            return 0;

        case WM_CTLCOLORSTATIC:
        case WM_CTLCOLORBTN: {
            HDC dc = (HDC)wp;
            SetTextColor(dc, g_theme.text_primary);
            SetBkColor(dc, g_theme.win_bg);
            return (LRESULT)g_theme.br_win_bg;
        }
        case WM_CTLCOLOREDIT:
        case WM_CTLCOLORLISTBOX: {
            HDC dc = (HDC)wp;
            SetTextColor(dc, g_theme.text_primary);
            SetBkColor(dc, g_theme.input_bg);
            return (LRESULT)g_theme.br_input_bg;
        }
        case WM_ERASEBKGND: {
            RECT rc; GetClientRect(hwnd, &rc);
            FillRect((HDC)wp, &rc, g_theme.br_win_bg);
            return 1;
        }

        case WM_HSCROLL:
            if ((HWND)lp == g_app.thumb_slider) {
                int sz = (int)SendMessageW(g_app.thumb_slider, TBM_GETPOS, 0, 0);
                if (sz != g_settings.thumb_size) {
                    g_settings.thumb_size = sz;
                    InvalidateRect(g_app.thumb_grid, NULL, FALSE);
                }
                if (LOWORD(wp) == TB_ENDTRACK || LOWORD(wp) == SB_ENDSCROLL) {
                    xsettings_save(&g_settings, NULL);
                    int bw = g_settings.thumb_size < 64 ? 64 : g_settings.thumb_size;
                    int bh = bw - 14; if (bh < 48) bh = 48;
                    if (g_app.thumb_cs_ready) {
                        EnterCriticalSection(&g_app.thumb_cs);
                        for (int i = 0; i < g_app.all_count; i++) {
                            XBrowserItem *it = &g_app.all_items[i];
                            if (!it->is_folder && (it->thumb_target_w != bw || it->thumb_target_h != bh)) {
                                /* Keep existing thumb displayed while workers regenerate at exact new size from disk cache */
                                it->thumb_state = THUMB_NONE;
                            }
                        }
                        g_app.ring_down = (int)g_app.vis_last_hint + 1;
                        g_app.ring_up = (int)g_app.vis_first_hint - 1;
                        LeaveCriticalSection(&g_app.thumb_cs);
                        thumb_wake_workers();
                    }
                }
            }
            return 0;

        case WM_DROPFILES: {
            HDROP drop = (HDROP)wp;
            wchar_t file[MAX_PATH];
            if (DragQueryFileW(drop, 0, file, MAX_PATH)) {
                DWORD attr = GetFileAttributesW(file);
                if (attr != INVALID_FILE_ATTRIBUTES) {
                    if (attr & FILE_ATTRIBUTE_DIRECTORY) navigate_to_folder(file, NULL);
                    else {
                        wchar_t dir[MAX_PATH]; wcscpy_s(dir, MAX_PATH, file); PathRemoveFileSpecW(dir);
                        navigate_to_folder(dir, file);
                    }
                }
            }
            DragFinish(drop);
            return 0;
        }

        case WM_TIMER:
            if (wp == UPDATE_CHECK_TIMER_ID) {
                maybe_start_auto_update_check(hwnd, false);
                return 0;
            }
            if (wp == UPDATE_DEFER_TIMER_ID) {
                if (!g_app.has_deferred_update) {
                    KillTimer(hwnd, UPDATE_DEFER_TIMER_ID);
                    return 0;
                }
                HWND owner = pick_update_prompt_owner();
                if (!g_app.update_prompt_open && owner && IsWindowEnabled(owner)) {
                    XUpdateRelease rel = g_app.deferred_update;
                    g_app.has_deferred_update = false;
                    KillTimer(hwnd, UPDATE_DEFER_TIMER_ID);
                    handle_update_prompt(owner, &rel, false);
                }
                return 0;
            }
            break;

        case WM_APP_UPDATE_READY: {
            g_app.update_check_inflight = false;
            XUpdateRelease *rel = (XUpdateRelease *)lp;
            if (wp == 1 && rel) {
                if (!rel->update_available) {
                    g_settings.last_update_check_unix = (int64_t)time(NULL);
                    xsettings_save(&g_settings, NULL);
                } else {
                    HWND owner = pick_update_prompt_owner();
                    if (g_app.update_prompt_open || !owner || !IsWindowEnabled(owner)) {
                        g_settings.last_update_check_unix = (int64_t)time(NULL);
                        xsettings_save(&g_settings, NULL);
                        g_app.pending_update = *rel;
                        g_app.has_pending_update = true;
                        g_app.deferred_update = *rel;
                        g_app.has_deferred_update = true;
                        update_status_bar();
                        SetTimer(hwnd, UPDATE_DEFER_TIMER_ID, 500, NULL);
                    } else {
                        handle_update_prompt(owner, rel, false);
                    }
                }
            }
            free(rel);
            return 0;
        }

        case WM_APP_PREVIEW_READY: {
            PreviewLoadResult *res = (PreviewLoadResult *)lp;
            if (res) {
                bool valid = false;
                if (g_app.prev_cs_ready) {
                    EnterCriticalSection(&g_app.prev_cs);
                    valid = (res->gen == g_app.prev_gen);
                    LeaveCriticalSection(&g_app.prev_cs);
                }
                if (valid && res->img && !g_app.session.is_dirty && g_app.selected_vis >= 0 &&
                    g_app.selected_vis < g_app.vis_count &&
                    !_wcsicmp(g_app.all_items[g_app.vis_indices[g_app.selected_vis]].file_path, res->path)) {
                    g_app.frame_idx = res->frame_idx;
                    g_app.frame_cnt = res->frame_cnt;
                    if (res->vis_idx >= 0 && res->vis_idx < g_app.vis_count) {
                        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[res->vis_idx]];
                        if (_wcsicmp(it->file_path, res->path) == 0) {
                            it->width = res->img->width;
                            it->height = res->img->height;
                        }
                    }
                    xsession_free(&g_app.session);
                    xsession_init_take(&g_app.session, res->img, res->path);
                    res->img = NULL;
                    xui_canvas_set_image(g_app.preview_canvas, g_app.session.current, true);
                    xui_hist_set_data(g_app.histogram, &res->hist);
                    update_status_bar();

                    if (res->anim && res->anim_count > 1) {
                        xui_canvas_set_animation(g_app.preview_canvas, res->anim, res->anim_count);
                        res->anim = NULL;
                        res->anim_count = 0;
                    }
                    if (g_app.mirror_fs && IsWindow(g_app.mirror_fs)) {
                        xui_fullscreen_mirror_show(g_app.mirror_fs, res->path);
                    }
                }
                ximg_free(res->img);
                ximg_free_animation(res->anim, res->anim_count);
                free(res);
            }
            return 0;
        }

        case WM_APP_NAV_NEXT:
            select_next_image(1);
            return 0;

        case WM_APP_NAV_PREV:
            select_next_image(-1);
            return 0;

        case WM_APP_CANVAS_CONTEXT: {
            if (!g_app.session.current) return 0;
            bool has_path = g_app.session.source_path[0] != 0;
            bool tagged = false; int rating = 0, ord = 0;
            if (has_path) xdb_get_meta(g_app.session.source_path, &tagged, &rating, &ord);
            HMENU pop = xui_build_image_context_menu(false, has_path,
                                                     g_app.session.undo_count > 0,
                                                     g_app.session.redo_count > 0,
                                                     tagged, rating);
            if (pop) {
                TrackPopupMenu(pop, TPM_RIGHTBUTTON, GET_X_LPARAM(lp), GET_Y_LPARAM(lp), 0, hwnd, NULL);
                DestroyMenu(pop);
            }
            return 0;
        }

        case WM_APP_RETOUCH_STROKE: {
            XRetouchStroke *s = (XRetouchStroke *)lp;
            if (g_app.session.current && s) {
                XImage *ed = xedit_clone_or_heal(g_app.session.current, s);
                if (ed) { xsession_commit(&g_app.session, ed); refresh_preview_session(); }
            }
            free(s);
            return 0;
        }

        case WM_APP_REDEYE_RECT: {
            RECT *rr = (RECT *)lp;
            if (g_app.session.current && rr) {
                XImage *ed = xedit_redeye_removal(g_app.session.current, rr->left, rr->top, rr->right - rr->left, rr->bottom - rr->top);
                if (ed) { xsession_commit(&g_app.session, ed); refresh_preview_session(); }
            }
            free(rr);
            return 0;
        }

        case WM_NOTIFY: {
            NMHDR *nm = (NMHDR *)lp;
            if (nm->idFrom == IDC_THUMB_SLIDER && nm->code == NM_CUSTOMDRAW) {
                NMCUSTOMDRAW *cd = (NMCUSTOMDRAW *)lp;
                if (cd->dwDrawStage == CDDS_PREPAINT) return CDRF_NOTIFYITEMDRAW;
                if (cd->dwDrawStage == CDDS_ITEMPREPAINT) {
                    if (cd->dwItemSpec == TBCD_CHANNEL) {
                        HBRUSH cb = CreateSolidBrush(g_theme.border);
                        RECT cr = cd->rc;
                        cr.top = (cr.top + cr.bottom) / 2 - 2;
                        cr.bottom = cr.top + 4;
                        FillRect(cd->hdc, &cr, cb);
                        DeleteObject(cb);
                        return CDRF_SKIPDEFAULT;
                    }
                    if (cd->dwItemSpec == TBCD_THUMB) {
                        HBRUSH tb = CreateSolidBrush(g_theme.accent);
                        HPEN tp = CreatePen(PS_SOLID, 1, g_theme.accent);
                        HGDIOBJ ob = SelectObject(cd->hdc, tb), op = SelectObject(cd->hdc, tp);
                        RoundRect(cd->hdc, cd->rc.left + 1, cd->rc.top + 2, cd->rc.right - 1, cd->rc.bottom - 2, 6, 6);
                        SelectObject(cd->hdc, op); SelectObject(cd->hdc, ob);
                        DeleteObject(tb); DeleteObject(tp);
                        return CDRF_SKIPDEFAULT;
                    }
                }
                return CDRF_DODEFAULT;
            }
            if (nm->idFrom == IDC_TREE) {
                if (nm->code == TVN_ITEMEXPANDINGW) {
                    NMTREEVIEWW *tv = (NMTREEVIEWW *)lp;
                    if ((tv->action & TVE_EXPAND) && !TreeView_GetChild(g_app.tree, tv->itemNew.hItem)) {
                        tree_populate_children(g_app.tree, tv->itemNew.hItem);
                    }
                } else if (nm->code == TVN_SELCHANGEDW) {
                    if (!g_app.tree_syncing) {
                        NMTREEVIEWW *tv = (NMTREEVIEWW *)lp;
                        const wchar_t *p = (const wchar_t *)tv->itemNew.lParam;
                        if (p && _wcsicmp(p, g_app.current_folder) != 0) {
                            g_app.tree_user_nav = true;
                            navigate_to_folder(p, NULL);
                            g_app.tree_user_nav = false;
                        }
                    }
                } else if (nm->code == NM_RCLICK) {
                    HMENU pop = CreatePopupMenu();
                    AppendMenuW(pop, MF_STRING, ID_TREE_SET_ROOT, L"Set Root Here");
                    AppendMenuW(pop, MF_STRING, ID_TREE_RESET_ROOT, L"Reset Root to Computer");
                    AppendMenuW(pop, MF_STRING, IDM_FAV_ADD, L"Add to Favorites");
                    AppendMenuW(pop, MF_STRING, IDM_FILE_EXPLORER, L"Open in Explorer");
                    POINT pt; GetCursorPos(&pt);
                    TrackPopupMenu(pop, TPM_RIGHTBUTTON, pt.x, pt.y, 0, hwnd, NULL);
                    DestroyMenu(pop);
                }
            }
            return 0;
        }

        case WM_COPYDATA: {
            const COPYDATASTRUCT *cds = (const COPYDATASTRUCT *)lp;
            if (cds && cds->dwData == XIMAGE_COPYDATA_OPEN_PATH && cds->lpData && cds->cbData >= sizeof(wchar_t)) {
                wchar_t incoming[MAX_PATH] = {0};
                size_t max_chars = cds->cbData / sizeof(wchar_t);
                if (max_chars >= MAX_PATH) max_chars = MAX_PATH - 1;
                wcsncpy_s(incoming, MAX_PATH, (const wchar_t *)cds->lpData, max_chars);
                wchar_t norm[MAX_PATH] = {0};
                if (normalize_folder_path(incoming, norm, MAX_PATH)) {
                    HWND fs = xui_fullscreen_get_active();
                    if (fs && !IsWindowEnabled(fs)) return FALSE;
                    if (!fs && !IsWindowEnabled(hwnd)) return FALSE;
                    xui_fullscreen_close_active();
                    if (xui_fullscreen_get_active()) return FALSE;
                    wcscpy_s(g_app.pending_open_path, MAX_PATH, norm);
                    PostMessageW(hwnd, WM_APP_OPEN_PENDING, 0, 0);
                }
                return TRUE;
            }
            break;
        }

        case WM_APP_OPEN_PENDING: {
            while (g_app.pending_open_path[0]) {
                wchar_t path[MAX_PATH] = {0};
                wcscpy_s(path, MAX_PATH, g_app.pending_open_path);
                g_app.pending_open_path[0] = 0;

                if (!xui_confirm_edits(hwnd, &g_app.session)) break;
                DWORD a = GetFileAttributesW(path);
                if (a == INVALID_FILE_ATTRIBUTES) {
                    if (!IsWindowVisible(hwnd)) {
                        ShowWindow(hwnd, g_app.pending_show_cmd ? g_app.pending_show_cmd : SW_SHOWNORMAL);
                        UpdateWindow(hwnd);
                    }
                    break;
                }
                clear_preview();
                if (a & FILE_ATTRIBUTE_DIRECTORY) {
                    navigate_to_folder(path, NULL);
                    if (!IsWindowVisible(hwnd)) {
                        ShowWindow(hwnd, g_app.pending_show_cmd ? g_app.pending_show_cmd : SW_SHOWNORMAL);
                        UpdateWindow(hwnd);
                    } else if (IsIconic(hwnd)) {
                        ShowWindow(hwnd, SW_RESTORE);
                    }
                    SetForegroundWindow(hwnd);
                } else {
                    wchar_t dir[MAX_PATH] = {0};
                    xsettings_get_parent_dir(path, dir, MAX_PATH);

                    /* Reset active browser filters so all sibling images in the opened file's folder are visible */
                    if (g_app.filter_edit && GetWindowTextLengthW(g_app.filter_edit) > 0) {
                        SetWindowTextW(g_app.filter_edit, L"");
                    }
                    if (g_app.chk_tagged && GetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA) != 1) {
                        SetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA, 1);
                        InvalidateRect(g_app.chk_tagged, NULL, FALSE);
                    }
                    if (g_app.cmb_rating && SendMessageW(g_app.cmb_rating, CB_GETCURSEL, 0, 0) != 0) {
                        SendMessageW(g_app.cmb_rating, CB_SETCURSEL, 0, 0);
                    }

                    /* Enumerate folder & kick off parallel background thumbnail pool BEFORE entering fullscreen (skip wasted preview decode) */
                    if (dir[0]) navigate_to_folder_ex(dir, path, false);

                    const wchar_t **all = (const wchar_t **)calloc((size_t)(g_app.vis_count + 2), sizeof(wchar_t *));
                    const wchar_t *target_name = PathFindFileNameW(path);
                    int n = 0, start = -1;
                    for (int i = 0; i < g_app.vis_count; i++) {
                        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                        if (!it->is_folder) {
                            if (start < 0 && (_wcsicmp(it->file_path, path) == 0 ||
                                              (target_name && target_name[0] && _wcsicmp(it->file_name, target_name) == 0))) {
                                start = n;
                            }
                            all[n++] = it->file_path;
                        }
                    }
                    if (start < 0) {
                        /* Keep all other images in the folder navigable even if this file was hidden/filtered */
                        start = n;
                        all[n++] = path;
                    }
                    xui_fullscreen_open(hwnd, all, n, start, g_app.current_folder[0] ? g_app.current_folder : dir, NULL);
                    free(all);

                    MSG qm;
                    if (PeekMessageW(&qm, NULL, WM_QUIT, WM_QUIT, PM_NOREMOVE)) {
                        wchar_t dummy[MAX_PATH];
                        ximg_free(xui_fullscreen_take_last_image(dummy, MAX_PATH));
                        g_app.pending_open_path[0] = 0;
                        if (IsWindowVisible(hwnd)) save_window_placement(hwnd);
                        DestroyWindow(hwnd);
                        return 0;
                    }
                    if (!g_app.pending_open_path[0]) {
                        wchar_t last_viewed[MAX_PATH] = {0};
                        xui_fullscreen_get_last_path(last_viewed, MAX_PATH);
                        const wchar_t *sel_target = last_viewed[0] ? last_viewed : path;
                        const wchar_t *target_dir = g_app.current_folder[0] ? g_app.current_folder : dir;
                        bool fs_modified = xui_fullscreen_was_modified();

                        wchar_t handoff_path[MAX_PATH] = {0};
                        XImage *handoff_img = xui_fullscreen_take_last_image(handoff_path, MAX_PATH);

                        if (fs_modified || _wcsicmp(g_app.current_folder, target_dir) != 0 || g_app.vis_count == 0) {
                            if (target_dir[0]) {
                                navigate_to_folder_ex(target_dir, sel_target, handoff_img == NULL);
                            }
                        } else {
                            /* Fast path: keep all thumbnails generated while in fullscreen! */
                            wchar_t sel_norm[MAX_PATH] = {0};
                            normalize_folder_path(sel_target, sel_norm, MAX_PATH);
                            const wchar_t *sel_fn = sel_norm[0] ? PathFindFileNameW(sel_norm) : NULL;
                            int target_vis = g_app.selected_vis;
                            for (int i = 0; i < g_app.vis_count; i++) {
                                XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                                if (!it->is_folder &&
                                    (_wcsicmp(it->file_path, sel_norm) == 0 ||
                                     (sel_fn && sel_fn[0] && _wcsicmp(it->file_name, sel_fn) == 0))) {
                                    target_vis = i;
                                    break;
                                }
                            }
                            if (target_vis >= 0 && target_vis < g_app.vis_count) {
                                memset(g_app.selected_flags, 0, (size_t)g_app.vis_count);
                                g_app.selected_flags[target_vis] = true;
                                g_app.selected_vis = target_vis;
                            }
                        }

                        if (!IsWindowVisible(hwnd)) {
                            ShowWindow(hwnd, g_app.pending_show_cmd ? g_app.pending_show_cmd : SW_SHOWNORMAL);
                        } else if (IsIconic(hwnd)) {
                            ShowWindow(hwnd, SW_RESTORE);
                        }
                        tree_ensure_sel_visible();

                        if (g_app.selected_vis >= 0 && g_app.selected_vis < g_app.vis_count) {
                            ensure_vis_item_visible(g_app.selected_vis);
                            XBrowserItem *sel_it = &g_app.all_items[g_app.vis_indices[g_app.selected_vis]];
                            if (handoff_img && _wcsicmp(sel_it->file_path, handoff_path) == 0) {
                                install_handoff_preview(handoff_img, handoff_path, g_app.selected_vis);
                                handoff_img = NULL;
                            } else {
                                load_preview_for_vis_index(g_app.selected_vis, 0);
                            }
                            InvalidateRect(g_app.thumb_grid, NULL, FALSE);
                        }
                        UpdateWindow(hwnd);
                        ximg_free(handoff_img);
                        SetForegroundWindow(hwnd);
                        if (g_app.thumb_grid) SetFocus(g_app.thumb_grid);
                    } else {
                        wchar_t dummy[MAX_PATH];
                        ximg_free(xui_fullscreen_take_last_image(dummy, MAX_PATH));
                    }
                }
            }
            return 0;
        }

        case WM_COMMAND: {
            int id = LOWORD(wp), code = HIWORD(wp);
            if (((id >= IDC_BTN_ROTL && id <= IDC_BTN_DRAW) || id == IDM_FILE_SAVE || id == IDM_FILE_SAVE_AS || id == IDM_FILE_RENAME ||
                 id == IDM_FILE_EXPLORER || (id >= IDM_EDIT_UNDO && id <= IDM_FX_LENS) ||
                 (id >= IDM_CREATE_WALL_FILL && id <= IDM_CREATE_WALL_CENTER)) &&
                !ensure_selected_image()) return 0;
            if (id == IDM_FILE_MOVE_TO || id == IDM_FILE_DELETE || id == IDM_FILE_RENAME ||
                id == IDM_TOOLS_COMPARE || id == IDC_BTN_COMPARE || id == IDM_TOOLS_BATCH ||
                id == IDC_BTN_BATCH || id == IDM_VIEW_FULLSCREEN || id == IDC_BTN_FS) {
                if (g_app.session.is_dirty) {
                    if (!xui_confirm_edits(hwnd, &g_app.session)) return 0;
                    if (g_app.session.is_dirty) {
                        clear_preview();
                        load_preview_for_vis_index(g_app.selected_vis, 0);
                        if (id == IDM_FILE_RENAME && !ensure_selected_image()) return 0;
                    }
                }
            }
            if (id == IDC_FILTER_EDIT && code == EN_CHANGE) { apply_filter_and_sort(); return 0; }
            if (id == IDC_CHK_TAGGED) {
                LONG_PTR cur = GetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA);
                SetWindowLongPtrW(g_app.chk_tagged, GWLP_USERDATA, cur == 2 ? 1 : 2);
                InvalidateRect(g_app.chk_tagged, NULL, FALSE);
                apply_filter_and_sort();
                return 0;
            }
            if (id == IDC_CMB_RATING && code == CBN_SELCHANGE) { apply_filter_and_sort(); return 0; }
            if (id == IDC_CMB_SORT && code == CBN_SELCHANGE) {
                g_settings.sort_field = (XSortField)SendMessageW(g_app.cmb_sort, CB_GETCURSEL, 0, 0);
                xsettings_save(&g_settings, NULL);
                apply_filter_and_sort();
                return 0;
            }
            if (id == IDC_BTN_SORTDIR) {
                g_settings.sort_desc = !g_settings.sort_desc;
                SetWindowTextW(g_app.btn_sortdir, g_settings.sort_desc ? L"Desc" : L"Asc");
                xsettings_save(&g_settings, NULL);
                apply_filter_and_sort();
                return 0;
            }

            if (id >= IDM_FAV_BASE && id < IDM_FAV_BASE + XIMAGE_MAX_FAVS) {
                int fi = id - IDM_FAV_BASE;
                if (fi < g_settings.fav_count) navigate_to_folder(g_settings.favorites[fi], NULL);
                return 0;
            }

            switch (id) {
                case IDC_BTN_UP: {
                    wchar_t parent[MAX_PATH]; wcscpy_s(parent, MAX_PATH, g_app.current_folder);
                    if (PathRemoveFileSpecW(parent) && parent[0]) navigate_to_folder(parent, NULL);
                    break;
                }
                case IDC_ADDR_GO: {
                    wchar_t p[MAX_PATH], norm[MAX_PATH];
                    GetWindowTextW(g_app.addr_edit, p, MAX_PATH);
                    if (normalize_folder_path(p, norm, MAX_PATH) && GetFileAttributesW(norm) != INVALID_FILE_ATTRIBUTES) {
                        navigate_to_folder(norm, NULL);
                    }
                    break;
                }
                case IDC_BTN_REFRESH:
                case IDM_VIEW_REFRESH:
                    navigate_to_folder(g_app.current_folder, g_app.session.source_path[0] ? g_app.session.source_path : NULL);
                    break;

                case ID_TREE_SET_ROOT:   rebuild_folder_tree(g_app.current_folder); tree_sync_to_folder(g_app.current_folder); break;
                case ID_TREE_RESET_ROOT: rebuild_folder_tree(NULL); tree_sync_to_folder(g_app.current_folder); break;

                case IDM_FILE_OPEN: {
                    wchar_t buf[MAX_PATH] = {0};
                    OPENFILENAMEW ofn; memset(&ofn, 0, sizeof(ofn));
                    ofn.lStructSize = sizeof(ofn); ofn.hwndOwner = hwnd;
                    ofn.lpstrFilter = L"Images\0*.jpg;*.jpeg;*.png;*.bmp;*.gif;*.tif;*.tiff;*.webp;*.heic;*.ico;*.tga;*.pcx;*.psd;*.psb;*.cr2;*.nef;*.arw;*.dng\0Photoshop (*.psd;*.psb)\0*.psd;*.psb\0All Files\0*.*\0";
                    ofn.lpstrFile = buf; ofn.nMaxFile = MAX_PATH; ofn.Flags = OFN_FILEMUSTEXIST;
                    if (GetOpenFileNameW(&ofn)) {
                        wchar_t dir[MAX_PATH]; wcscpy_s(dir, MAX_PATH, buf); PathRemoveFileSpecW(dir);
                        navigate_to_folder(dir, buf);
                    }
                    break;
                }
                case IDM_FILE_NEW_INSTANCE: {
                    wchar_t exe[MAX_PATH], arg[MAX_PATH + 4];
                    GetModuleFileNameW(NULL, exe, MAX_PATH);
                    _snwprintf_s(arg, MAX_PATH + 4, _TRUNCATE, L"\"%s\"", g_app.current_folder);
                    ShellExecuteW(NULL, L"open", exe, arg, NULL, SW_SHOWNORMAL);
                    break;
                }
                case IDM_FILE_SAVE:
                    if (g_app.session.current && g_app.session.source_path[0]) {
                        if (ximg_save(g_app.session.current, g_app.session.source_path, g_settings.default_jpeg_quality)) {
                            xsession_mark_saved(&g_app.session);
                            navigate_to_folder(g_app.current_folder, g_app.session.source_path);
                        } else {
                            SendMessageW(hwnd, WM_COMMAND, IDM_FILE_SAVE_AS, 0);
                        }
                    }
                    break;
                case IDM_FILE_SAVE_AS:
                    if (g_app.session.current) {
                        wchar_t saved[MAX_PATH] = {0};
                        if (xui_dlg_save_as_compare(hwnd, g_app.session.current, g_app.session.source_path, saved) && saved[0]) {
                            xsession_mark_saved(&g_app.session);
                            wchar_t dir[MAX_PATH]; wcscpy_s(dir, MAX_PATH, saved); PathRemoveFileSpecW(dir);
                            navigate_to_folder(dir, saved);
                        }
                    }
                    break;
                case IDM_FILE_COPY_TO:
                case IDM_FILE_MOVE_TO: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    wchar_t dest[MAX_PATH] = {0};
                    if (cnt > 0 && browse_folder_dialog(hwnd, id == IDM_FILE_COPY_TO ? L"Copy To Folder" : L"Move To Folder", dest)) {
                        for (int i = 0; i < cnt; i++) {
                            wchar_t tgt[MAX_PATH];
                            if (_snwprintf_s(tgt, MAX_PATH, _TRUNCATE, L"%s\\%s", dest, PathFindFileNameW(files[i])) < 0) continue;
                            xui_transfer_file(hwnd, files[i], tgt, id == IDM_FILE_MOVE_TO);
                        }
                        if (id == IDM_FILE_MOVE_TO) navigate_to_folder(g_app.current_folder, NULL);
                    }
                    free(files);
                    break;
                }
                case IDM_FILE_RENAME:
                    if (g_app.session.source_path[0]) {
                        wchar_t name[MAX_PATH];
                        wcscpy_s(name, MAX_PATH, PathFindFileNameW(g_app.session.source_path));
                        if (xui_dlg_input_text(hwnd, L"Rename Image", L"New filename:", name, MAX_PATH)) {
                            wchar_t np[MAX_PATH];
                            _snwprintf_s(np, MAX_PATH, _TRUNCATE, L"%s\\%s", g_app.current_folder, name);
                            if (MoveFileW(g_app.session.source_path, np)) {
                                xdb_rename_entry(g_app.session.source_path, np);
                                navigate_to_folder(g_app.current_folder, np);
                            }
                        }
                    }
                    break;
                case IDM_FILE_DELETE: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    if (cnt > 0 && xui_msgbox(hwnd, L"Delete selected image(s)?", L"Confirm Delete", MB_YESNO | MB_ICONWARNING) == IDYES) {
                        int failed = 0;
                        for (int i = 0; i < cnt; i++) {
                            if (DeleteFileW(files[i])) xdb_remove(files[i]);
                            else ++failed;
                        }
                        if (failed) xui_msgbox(hwnd, L"Some files could not be deleted.", L"xImage", MB_OK | MB_ICONWARNING);
                        navigate_to_folder(g_app.current_folder, NULL);
                    }
                    free(files);
                    break;
                }
                case IDM_FILE_EMAIL: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    if (cnt > 0) xui_dlg_email(hwnd, files, cnt);
                    free(files);
                    break;
                }
                case IDC_BTN_PRINT:
                case IDM_FILE_PRINT: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    if (cnt > 0) xui_dlg_print(hwnd, files, cnt);
                    free(files);
                    break;
                }
                case IDM_FILE_SCAN:
                    xui_dlg_scanner(hwnd, g_app.current_folder);
                    navigate_to_folder(g_app.current_folder, NULL);
                    break;
                case IDM_FILE_EXPLORER: {
                    wchar_t arg[MAX_PATH + 16];
                    if (g_app.session.source_path[0]) _snwprintf_s(arg, MAX_PATH + 16, _TRUNCATE, L"/select,\"%s\"", g_app.session.source_path);
                    else _snwprintf_s(arg, MAX_PATH + 16, _TRUNCATE, L"\"%s\"", g_app.current_folder);
                    ShellExecuteW(NULL, L"open", L"explorer.exe", arg, NULL, SW_SHOWNORMAL);
                    break;
                }
                case IDM_FILE_EXIT: PostMessageW(hwnd, WM_CLOSE, 0, 0); break;

                case IDM_EDIT_UNDO: if (xsession_undo(&g_app.session)) refresh_preview_session(); break;
                case IDM_EDIT_REDO: if (xsession_redo(&g_app.session)) refresh_preview_session(); break;
                case IDM_EDIT_COPY_IMAGE: {
                    const wchar_t *sel_path = NULL;
                    if (g_app.selected_vis >= 0 && g_app.selected_vis < g_app.vis_count) {
                        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[g_app.selected_vis]];
                        if (!it->is_folder) sel_path = it->file_path;
                    }
                    if (g_app.session.current &&
                        (g_app.session.is_dirty || !sel_path || _wcsicmp(g_app.session.source_path, sel_path) == 0)) {
                        ximg_copy_to_clipboard(hwnd, g_app.session.current);
                    } else if (sel_path) {
                        XImage *tmp = ximg_load(sel_path, 0, g_settings.auto_rotate_exif);
                        if (tmp) { ximg_copy_to_clipboard(hwnd, tmp); ximg_free(tmp); }
                    }
                    break;
                }
                case IDM_EDIT_COPY_FILE:
                case IDM_EDIT_COPY_PATH: {
                    const wchar_t *p = g_app.session.source_path[0] ? g_app.session.source_path : NULL;
                    if (g_app.selected_vis >= 0 && g_app.selected_vis < g_app.vis_count) {
                        XBrowserItem *it = &g_app.all_items[g_app.vis_indices[g_app.selected_vis]];
                        if (!it->is_folder) p = it->file_path;
                    }
                    if (p) {
                        if (id == IDM_EDIT_COPY_FILE) ximg_copy_file_to_clipboard(hwnd, p);
                        else ximg_copy_text_to_clipboard(hwnd, p);
                    }
                    break;
                }
                case IDM_EDIT_RESIZE: if (g_app.session.current) { XImage *r = xui_dlg_resize(hwnd, g_app.session.current); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDC_BTN_CROP:
                case IDM_EDIT_CROP: if (g_app.session.current) { XImage *r = xui_dlg_crop(hwnd, g_app.session.current); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDC_BTN_DRAW:
                case IDM_EDIT_DRAW: if (g_app.session.current) { XImage *r = xui_dlg_draw(hwnd, g_app.session.current); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDC_BTN_ROTL:
                case IDM_EDIT_ROT_LEFT:  if (g_app.session.current) { xsession_commit(&g_app.session, xedit_rotate90(g_app.session.current, 3)); refresh_preview_session(); } break;
                case IDC_BTN_ROTR:
                case IDM_EDIT_ROT_RIGHT: if (g_app.session.current) { xsession_commit(&g_app.session, xedit_rotate90(g_app.session.current, 1)); refresh_preview_session(); } break;
                case IDM_EDIT_ROT_180:   if (g_app.session.current) { xsession_commit(&g_app.session, xedit_rotate90(g_app.session.current, 2)); refresh_preview_session(); } break;
                case IDM_EDIT_FLIP_H:    if (g_app.session.current) { xsession_commit(&g_app.session, xedit_flip_h(g_app.session.current)); refresh_preview_session(); } break;
                case IDM_EDIT_FLIP_V:    if (g_app.session.current) { xsession_commit(&g_app.session, xedit_flip_v(g_app.session.current)); refresh_preview_session(); } break;
                case IDM_EDIT_CLONE:     xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_CLONE); break;
                case IDM_EDIT_HEAL:      xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_HEAL); break;
                case IDM_EDIT_REDEYE:    xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_REDEYE); break;
                case IDM_EDIT_POINTER:   xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_VIEW); break;
                case IDM_EDIT_EXIF:      if (g_app.session.source_path[0]) xui_dlg_exif_comment(hwnd, g_app.session.source_path); break;
                case IDM_EDIT_EXT_EDITOR: if (g_settings.editor_count > 0 && g_app.session.source_path[0]) xexternal_launch(&g_settings.editors[0], g_app.session.source_path); break;

                case IDM_COLOR_LIGHTING: if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 0, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_COLOR_ADJUST:   if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 1, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_COLOR_LEVELS:   if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 2, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_COLOR_CURVES:   if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 3, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_SHARPEN_BLUR:if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 4, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_DROPSHADOW:  if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_DROPSHADOW); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_FRAMING:     if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_FRAMING); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_BUMPMAP:     if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_BUMPMAP); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_SKETCH:      if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_SKETCH); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_OILPAINT:    if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_OILPAINT); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;
                case IDM_FX_LENS:        if (g_app.session.current) { XImage *r = xui_dlg_adjust_effects(hwnd, g_app.session.current, 5, SPECIAL_FX_LENS); if (r) { xsession_commit(&g_app.session, r); refresh_preview_session(); } } break;

                case IDM_COLOR_GRAYSCALE:    if (g_app.session.current) { xsession_commit(&g_app.session, xedit_color_effect(g_app.session.current, COLOR_FX_GRAYSCALE)); refresh_preview_session(); } break;
                case IDM_COLOR_SEPIA:        if (g_app.session.current) { xsession_commit(&g_app.session, xedit_color_effect(g_app.session.current, COLOR_FX_SEPIA)); refresh_preview_session(); } break;
                case IDM_COLOR_NEGATIVE:     if (g_app.session.current) { xsession_commit(&g_app.session, xedit_color_effect(g_app.session.current, COLOR_FX_NEGATIVE)); refresh_preview_session(); } break;
                case IDM_COLOR_AUTO_COLOR:   if (g_app.session.current) { xsession_commit(&g_app.session, xedit_color_effect(g_app.session.current, COLOR_FX_AUTO_COLOR)); refresh_preview_session(); } break;
                case IDM_COLOR_AUTO_CONTRAST:if (g_app.session.current) { xsession_commit(&g_app.session, xedit_color_effect(g_app.session.current, COLOR_FX_AUTO_CONTRAST)); refresh_preview_session(); } break;

                case IDC_BTN_FS:
                case IDM_VIEW_FULLSCREEN: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, true);
                    if (cnt > 0) {
                        /* Pass all visible images, starting at selected */
                        free(files);
                        const wchar_t **all = (const wchar_t **)calloc((size_t)(g_app.vis_count + 1), sizeof(wchar_t *));
                        int n = 0, start = 0;
                        for (int i = 0; i < g_app.vis_count; i++) {
                            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                            if (!it->is_folder) {
                                if (i == g_app.selected_vis) start = n;
                                all[n++] = it->file_path;
                            }
                        }
                        if (n > 0) xui_fullscreen_open(hwnd, all, n, start, g_app.current_folder, NULL);
                        free(all);
                        MSG qm;
                        bool quit_req = PeekMessageW(&qm, NULL, WM_QUIT, WM_QUIT, PM_NOREMOVE) != FALSE;
                        if (!quit_req && !g_app.pending_open_path[0]) {
                            wchar_t last_viewed[MAX_PATH] = {0};
                            xui_fullscreen_get_last_path(last_viewed, MAX_PATH);
                            wchar_t handoff_path[MAX_PATH] = {0};
                            XImage *handoff_img = xui_fullscreen_take_last_image(handoff_path, MAX_PATH);

                            if (xui_fullscreen_was_modified()) {
                                navigate_to_folder_ex(g_app.current_folder, last_viewed[0] ? last_viewed : NULL, handoff_img == NULL);
                            } else if (last_viewed[0]) {
                                for (int i = 0; i < g_app.vis_count; i++) {
                                    XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                                    if (!it->is_folder && _wcsicmp(it->file_path, last_viewed) == 0) {
                                        memset(g_app.selected_flags, 0, (size_t)g_app.vis_count);
                                        g_app.selected_flags[i] = true;
                                        g_app.selected_vis = i;
                                        ensure_vis_item_visible(i);
                                        InvalidateRect(g_app.thumb_grid, NULL, FALSE);
                                        break;
                                    }
                                }
                            }
                            if (handoff_img && g_app.selected_vis >= 0 && g_app.selected_vis < g_app.vis_count &&
                                _wcsicmp(g_app.all_items[g_app.vis_indices[g_app.selected_vis]].file_path, handoff_path) == 0) {
                                install_handoff_preview(handoff_img, handoff_path, g_app.selected_vis);
                                handoff_img = NULL;
                            }
                            else if (g_app.selected_vis >= 0) load_preview_for_vis_index(g_app.selected_vis, 0);
                            ximg_free(handoff_img);
                            update_status_bar();
                        } else {
                            wchar_t dummy[MAX_PATH];
                            ximg_free(xui_fullscreen_take_last_image(dummy, MAX_PATH));
                            if (quit_req) {
                                if (IsWindowVisible(hwnd)) save_window_placement(hwnd);
                                DestroyWindow(hwnd);
                                return 0;
                            }
                        }
                    } else free(files);
                    break;
                }
                case IDM_VIEW_FIT_ACTUAL:  xui_canvas_toggle_fit_actual(g_app.preview_canvas); break;
                case IDM_VIEW_ACTUAL_SIZE: xui_canvas_actual_size(g_app.preview_canvas); break;
                case IDM_VIEW_BEST_FIT:    xui_canvas_fit(g_app.preview_canvas); break;
                case IDM_VIEW_NEXT_IMAGE:  select_next_image(1); break;
                case IDM_VIEW_PREV_IMAGE:  select_next_image(-1); break;
                case IDM_VIEW_ZOOM_IN:     xui_canvas_zoom_step(g_app.preview_canvas, 1.25); break;
                case IDM_VIEW_ZOOM_OUT:   xui_canvas_zoom_step(g_app.preview_canvas, 0.8); break;
                case IDM_VIEW_PREV_FRAME: if (g_app.selected_vis >= 0 && g_app.frame_cnt > 1) load_preview_for_vis_index(g_app.selected_vis, g_app.frame_idx - 1); break;
                case IDM_VIEW_NEXT_FRAME: if (g_app.selected_vis >= 0 && g_app.frame_cnt > 1) load_preview_for_vis_index(g_app.selected_vis, g_app.frame_idx + 1); break;

                case IDM_VIEW_SHOW_FOLDERS:
                    g_settings.show_folders = !g_settings.show_folders;
                    xsettings_save(&g_settings, NULL);
                    sync_theme_ui();
                    navigate_to_folder(g_app.current_folder, NULL);
                    break;

                case IDM_VIEW_DUAL_MONITOR:
                    g_settings.dual_monitor_preview = !g_settings.dual_monitor_preview;
                    xsettings_save(&g_settings, NULL);
                    if (g_settings.dual_monitor_preview) {
                        RECT sec = {0};
                        EnumDisplayMonitors(NULL, NULL, enum_secondary_mon, (LPARAM)&sec);
                        if (sec.right > sec.left) {
                            g_app.mirror_fs = xui_fullscreen_open_mirror(hwnd, &sec);
                            if (g_app.session.source_path[0]) xui_fullscreen_mirror_show(g_app.mirror_fs, g_app.session.source_path);
                        } else {
                            xui_msgbox(hwnd, L"Only one monitor detected.", L"Dual Monitor", MB_OK | MB_ICONINFORMATION);
                            g_settings.dual_monitor_preview = false;
                        }
                    } else if (g_app.mirror_fs) {
                        DestroyWindow(g_app.mirror_fs);
                        g_app.mirror_fs = NULL;
                    }
                    sync_theme_ui();
                    break;

                case IDM_VIEW_THEME_SYSTEM: xtheme_set_mode(THEME_SYSTEM); xsettings_save(&g_settings, NULL); sync_theme_ui(); break;
                case IDM_VIEW_THEME_LIGHT:  xtheme_set_mode(THEME_LIGHT);  xsettings_save(&g_settings, NULL); sync_theme_ui(); break;
                case IDM_VIEW_THEME_DARK:   xtheme_set_mode(THEME_DARK);   xsettings_save(&g_settings, NULL); sync_theme_ui(); break;
                case IDC_BTN_THEME: {
                    XThemeMode next = (g_settings.theme_mode == THEME_SYSTEM) ? THEME_LIGHT : (g_settings.theme_mode == THEME_LIGHT ? THEME_DARK : THEME_SYSTEM);
                    xtheme_set_mode(next); xsettings_save(&g_settings, NULL); sync_theme_ui();
                    break;
                }

                case IDM_VIEW_TAG_TOGGLE:
                    if (!xdb_begin()) {
                        xui_msgbox(hwnd, L"Could not save tags or ratings.", L"xImage", MB_OK | MB_ICONWARNING);
                        break;
                    }
                    for (int i = 0; i < g_app.vis_count; i++) {
                        if (g_app.selected_flags[i]) {
                            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                            if (!it->is_folder) {
                                it->is_tagged = !it->is_tagged;
                                xdb_update(it->file_path, it->is_tagged, 0, 0, XDB_TAG);
                            }
                        }
                    }
                    if (!xdb_end()) xui_msgbox(hwnd, L"Could not save tags or ratings.", L"xImage", MB_OK | MB_ICONWARNING);
                    InvalidateRect(g_app.thumb_grid, NULL, FALSE);
                    break;

                case IDM_VIEW_RATE_0: case IDM_VIEW_RATE_1: case IDM_VIEW_RATE_2:
                case IDM_VIEW_RATE_3: case IDM_VIEW_RATE_4: case IDM_VIEW_RATE_5: {
                    int rating = id - IDM_VIEW_RATE_0;
                    if (!xdb_begin()) {
                        xui_msgbox(hwnd, L"Could not save tags or ratings.", L"xImage", MB_OK | MB_ICONWARNING);
                        break;
                    }
                    for (int i = 0; i < g_app.vis_count; i++) {
                        if (g_app.selected_flags[i]) {
                            XBrowserItem *it = &g_app.all_items[g_app.vis_indices[i]];
                            if (!it->is_folder) {
                                it->rating = rating;
                                xdb_update(it->file_path, false, rating, 0, XDB_RATING);
                            }
                        }
                    }
                    if (!xdb_end()) xui_msgbox(hwnd, L"Could not save tags or ratings.", L"xImage", MB_OK | MB_ICONWARNING);
                    InvalidateRect(g_app.thumb_grid, NULL, FALSE);
                    break;
                }

                case IDC_BTN_COMPARE:
                case IDM_TOOLS_COMPARE: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    if (cnt < 2) { free(files); cnt = collect_selected_files(&files, true); }
                    if (cnt >= 2) xui_dlg_compare(hwnd, files, cnt > 4 ? 4 : cnt);
                    else xui_msgbox(hwnd, L"Select 2 to 4 images to compare.", L"Compare", MB_OK | MB_ICONINFORMATION);
                    free(files);
                    navigate_to_folder(g_app.current_folder, NULL);
                    break;
                }

                case IDC_BTN_SLIDE:
                case IDM_TOOLS_SLIDESHOW: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, false);
                    if (cnt < 2) { free(files); cnt = collect_selected_files(&files, true); }
                    if (cnt > 0) xui_dlg_slideshow(hwnd, files, cnt);
                    free(files);
                    break;
                }

                case IDC_BTN_BATCH:
                case IDM_TOOLS_BATCH: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, true);
                    xui_dlg_batch(hwnd, files, cnt, g_app.current_folder);
                    free(files);
                    navigate_to_folder(g_app.current_folder, NULL);
                    break;
                }

                case IDM_TOOLS_CAP_PRIMARY:
                    ShowWindow(hwnd, SW_MINIMIZE); Sleep(300);
                    { XImage *c = xcapture_primary_screen(); ShowWindow(hwnd, SW_RESTORE); save_captured_and_select(c); }
                    break;
                case IDM_TOOLS_CAP_ALL:
                    ShowWindow(hwnd, SW_MINIMIZE); Sleep(300);
                    { XImage *c = xcapture_all_monitors(); ShowWindow(hwnd, SW_RESTORE); save_captured_and_select(c); }
                    break;
                case IDM_TOOLS_CAP_WINDOW:
                    ShowWindow(hwnd, SW_MINIMIZE); Sleep(3000);
                    { XImage *c = xcapture_active_window(); ShowWindow(hwnd, SW_RESTORE); save_captured_and_select(c); }
                    break;
                case IDC_BTN_CAPTURE:
                case IDM_TOOLS_CAP_RECT:
                case IDM_TOOLS_CAP_FREEHAND: {
                    ShowWindow(hwnd, SW_MINIMIZE); Sleep(300);
                    XImage *full = xcapture_all_monitors();
                    XImage *cropped = xui_dlg_capture_overlay(hwnd, full, id == IDM_TOOLS_CAP_FREEHAND);
                    ximg_free(full);
                    ShowWindow(hwnd, SW_RESTORE);
                    save_captured_and_select(cropped);
                    break;
                }

                case IDM_CREATE_CONTACT: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, true);
                    if (cnt > 0) xui_dlg_contact_sheet(hwnd, files, cnt, g_app.current_folder);
                    free(files);
                    break;
                }
                case IDM_CREATE_MONTAGE: {
                    const wchar_t **files = NULL;
                    int cnt = collect_selected_files(&files, true);
                    if (cnt > 0) xui_dlg_montage(hwnd, files, cnt, g_app.current_folder);
                    free(files);
                    break;
                }
                case IDM_CREATE_WALL_FILL:   if (g_app.session.source_path[0]) xcreate_set_wallpaper(g_app.session.source_path, 0); break;
                case IDM_CREATE_WALL_FIT:    if (g_app.session.source_path[0]) xcreate_set_wallpaper(g_app.session.source_path, 1); break;
                case IDM_CREATE_WALL_CENTER: if (g_app.session.source_path[0]) xcreate_set_wallpaper(g_app.session.source_path, 2); break;

                case IDM_FAV_ADD:
                    if (g_settings.fav_count < XIMAGE_MAX_FAVS) {
                        wcscpy_s(g_settings.favorites[g_settings.fav_count++], MAX_PATH, g_app.current_folder);
                        xsettings_save(&g_settings, NULL);
                        refresh_favorites_menu();
                    }
                    break;

                case IDC_BTN_SETTINGS:
                case IDM_SET_PREFS:
                    if (xui_dlg_settings(hwnd)) {
                        sync_theme_ui();
                        navigate_to_folder(g_app.current_folder, NULL);
                        maybe_start_auto_update_check(hwnd, false);
                    }
                    break;

                case IDM_SET_CHECK_UPDATE: {
                    XUpdateRelease rel;
                    if (xupdate_check_github(g_settings.github_owner, g_settings.github_repo, &rel)) {
                        g_app.has_deferred_update = false;
                        KillTimer(hwnd, UPDATE_DEFER_TIMER_ID);
                        handle_update_prompt(hwnd, &rel, true);
                    } else {
                        xui_msgbox(hwnd, L"No published GitHub releases found yet (or repository is private without XIMAGE_GITHUB_TOKEN).",
                                   L"Check for Updates", MB_OK | MB_ICONINFORMATION);
                    }
                    break;
                }
                case IDM_SET_CLEAR_CACHE:
                    xdb_clear_thumb_cache();
                    xui_msgbox(hwnd, L"Thumbnail cache cleared.", L"xImage", MB_OK | MB_ICONINFORMATION);
                    break;
                case IDM_SET_ABOUT:
                    xui_msgbox(hwnd,
                        L"xImage v" XIMAGE_VERSION_STR L"\n\n"
                        L"Lightning-fast desktop image browser, full-screen viewer, editor, batch converter, and slideshow studio written in C and inspired by FastStone Image Viewer.\n\n"
                        L"- Light, Dark, and Follow System themes (default: Follow System)\n"
                        L"- GitHub Releases Auto-Update\n"
                        L"- Native C performance with zero external runtime dependencies",
                        L"About xImage", MB_OK | MB_ICONINFORMATION);
                    break;
            }
            return 0;
        }

        case WM_DESTROY:
            KillTimer(hwnd, UPDATE_CHECK_TIMER_ID);
            KillTimer(hwnd, UPDATE_DEFER_TIMER_ID);
            g_app.has_deferred_update = false;
            InterlockedExchange(&g_app.thumb_stop, 1);
            if (g_app.thumb_cs_ready) {
                EnterCriticalSection(&g_app.thumb_cs);
                g_app.thumb_gen++;
                LeaveCriticalSection(&g_app.thumb_cs);
                WakeAllConditionVariable(&g_app.thumb_cv);
            }
            for (int i = 0; i < g_app.thumb_worker_count; i++) {
                if (g_app.thumb_threads[i]) {
                    WaitForSingleObject(g_app.thumb_threads[i], INFINITE);
                    CloseHandle(g_app.thumb_threads[i]);
                    g_app.thumb_threads[i] = NULL;
                }
            }
            g_app.thumb_worker_count = 0;
            thumb_drain_retired_ui();
            if (g_app.thumb_cs_ready) { DeleteCriticalSection(&g_app.thumb_cs); g_app.thumb_cs_ready = false; }

            if (g_app.prev_cs_ready) {
                EnterCriticalSection(&g_app.prev_cs);
                g_app.prev_stop = true;
                g_app.prev_gen++;
                LeaveCriticalSection(&g_app.prev_cs);
                WakeAllConditionVariable(&g_app.prev_cv);
                if (g_app.prev_thread) {
                    WaitForSingleObject(g_app.prev_thread, INFINITE);
                    CloseHandle(g_app.prev_thread);
                    g_app.prev_thread = NULL;
                }
                MSG queued;
                while (PeekMessageW(&queued, hwnd, WM_APP_PREVIEW_READY, WM_APP_PREVIEW_READY, PM_REMOVE)) {
                    /* WM_QUIT bypasses the filter. WM_DESTROY posts it again after cleanup. */
                    if (queued.message != WM_APP_PREVIEW_READY || !queued.lParam) continue;
                    PreviewLoadResult *res = (PreviewLoadResult *)queued.lParam;
                    ximg_free(res->img);
                    ximg_free_animation(res->anim, res->anim_count);
                    free(res);
                }
                DeleteCriticalSection(&g_app.prev_cs);
                g_app.prev_cs_ready = false;
            }

            if (g_app.thumb_grid && g_app.thumb_repaint_timer_active) {
                KillTimer(g_app.thumb_grid, THUMB_REPAINT_TIMER_ID);
                g_app.thumb_repaint_timer_active = false;
            }
            thumb_destroy_grid_gdi();
            if (g_app.thumb_buf_dc && g_app.thumb_buf_old) SelectObject(g_app.thumb_buf_dc, g_app.thumb_buf_old);
            if (g_app.thumb_buf_bm) { DeleteObject(g_app.thumb_buf_bm); g_app.thumb_buf_bm = NULL; }
            if (g_app.thumb_buf_dc) { DeleteDC(g_app.thumb_buf_dc); g_app.thumb_buf_dc = NULL; }

            if (g_app.mirror_fs) DestroyWindow(g_app.mirror_fs);
            tree_free_params(g_app.tree, TreeView_GetRoot(g_app.tree));
            xsession_free(&g_app.session);
            ximg_free(g_app.preview_thumb);
            for (int i = 0; i < g_app.all_count; i++) ximg_free(g_app.all_items[i].thumb);
            free(g_app.all_items);
            free(g_app.vis_indices);
            free(g_app.selected_flags);
            PostQuitMessage(0);
            return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

static bool handle_global_keydown(HWND hwnd, WPARAM vk, LPARAM lp) {
    HWND foc = GetFocus();
    bool is_repeat = ((lp & (1L << 30)) != 0);
    bool ctrl = (GetKeyState(VK_CONTROL) & 0x8000) != 0;
    bool shift = (GetKeyState(VK_SHIFT) & 0x8000) != 0;
    bool alt = (GetKeyState(VK_MENU) & 0x8000) != 0;

    if (foc == g_app.addr_edit || foc == g_app.filter_edit) {
        if (foc == g_app.addr_edit && vk == VK_RETURN) {
            SendMessageW(hwnd, WM_COMMAND, IDC_ADDR_GO, 0);
            return true;
        }
        if (vk == VK_ESCAPE && !ctrl && !shift && !alt) {
            if (is_repeat) return true;
            if (foc == g_app.addr_edit) {
                wchar_t cur_txt[MAX_PATH] = {0};
                GetWindowTextW(g_app.addr_edit, cur_txt, MAX_PATH);
                if (g_app.current_folder[0] && _wcsicmp(cur_txt, g_app.current_folder) != 0) {
                    SetWindowTextW(g_app.addr_edit, g_app.current_folder);
                    if (g_app.thumb_grid) SetFocus(g_app.thumb_grid);
                    return true;
                }
            } else if (foc == g_app.filter_edit && GetWindowTextLengthW(g_app.filter_edit) > 0) {
                SetWindowTextW(g_app.filter_edit, L"");
                if (g_app.thumb_grid) SetFocus(g_app.thumb_grid);
                return true;
            }
            if (g_settings.esc_to_exit) {
                PostMessageW(hwnd, WM_CLOSE, 0, 0);
                return true;
            }
        }
        return false;
    }
    if (ctrl && vk == 'Z') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_UNDO, 0); return true; }
    if (ctrl && vk == 'Y') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_REDO, 0); return true; }
    if (ctrl && shift && vk == 'C') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_COPY_FILE, 0); return true; }
    if (ctrl && vk == 'C') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_COPY_IMAGE, 0); return true; }
    if (ctrl && shift && vk == 'S') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_SAVE_AS, 0); return true; }
    if (ctrl && vk == 'S') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_SAVE, 0); return true; }
    if (ctrl && vk == 'O') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_OPEN, 0); return true; }
    if (ctrl && vk == 'R') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_RESIZE, 0); return true; }
    if (ctrl && vk == 'D') { SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_DRAW, 0); return true; }
    if (ctrl && vk == 'P') { SendMessageW(hwnd, WM_COMMAND, IDM_FILE_PRINT, 0); return true; }
    if (ctrl && vk == VK_PRIOR) { SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_PREV_FRAME, 0); return true; }
    if (ctrl && vk == VK_NEXT)  { SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_NEXT_FRAME, 0); return true; }
    if (ctrl) return false;

    bool in_nav_ctrl = (foc == g_app.tree || foc == g_app.cmb_rating || foc == g_app.cmb_sort || foc == g_app.thumb_slider);
    if (!in_nav_ctrl) {
        if (vk == VK_RIGHT || vk == VK_LEFT || vk == VK_UP || vk == VK_DOWN ||
            vk == VK_PRIOR || vk == VK_NEXT || vk == VK_HOME || vk == VK_END) {
            if (g_app.vis_count > 0) {
                if (foc == g_app.thumb_grid && (vk == VK_UP || vk == VK_DOWN || vk == VK_PRIOR || vk == VK_NEXT)) {
                    int cols = 1, cw = 1, ch = 1;
                    thumb_grid_metrics(g_app.thumb_grid, &cols, &cw, &ch);
                    int cur = g_app.selected_vis >= 0 ? g_app.selected_vis : 0;
                    int delta = (vk == VK_DOWN) ? cols : (vk == VK_UP ? -cols : (vk == VK_NEXT ? cols * 2 : -cols * 2));
                    int tgt = cur + delta;
                    if (tgt < 0) tgt = (vk == VK_UP && cur > 0) ? cur - 1 : 0;
                    if (tgt >= g_app.vis_count) tgt = (vk == VK_DOWN && cur + 1 < g_app.vis_count) ? cur + 1 : g_app.vis_count - 1;
                    select_vis_index(tgt);
                } else if (vk == VK_RIGHT || vk == VK_DOWN || vk == VK_NEXT) {
                    if (foc == g_app.thumb_grid) select_vis_index((g_app.selected_vis >= 0 ? g_app.selected_vis : -1) + 1);
                    else select_next_image(1);
                } else if (vk == VK_LEFT || vk == VK_UP || vk == VK_PRIOR) {
                    if (foc == g_app.thumb_grid) select_vis_index((g_app.selected_vis >= 0 ? g_app.selected_vis : 1) - 1);
                    else select_next_image(-1);
                } else if (vk == VK_HOME) {
                    select_vis_index(0);
                } else if (vk == VK_END) {
                    select_vis_index(g_app.vis_count - 1);
                }
            }
            return true;
        }
    }

    switch (vk) {
        case VK_ESCAPE:
            if (!shift && !alt && !is_repeat && g_settings.esc_to_exit) {
                if ((foc == g_app.cmb_rating || foc == g_app.cmb_sort) &&
                    SendMessageW(foc, CB_GETDROPPEDSTATE, 0, 0)) {
                    return false;
                }
                PostMessageW(hwnd, WM_CLOSE, 0, 0);
                return true;
            }
            return false;
        case VK_RETURN: case VK_F11:
            if (!is_repeat) SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_FULLSCREEN, 0);
            return true;
        case VK_F2:     SendMessageW(hwnd, WM_COMMAND, IDM_FILE_RENAME, 0); return true;
        case VK_F3:     SendMessageW(hwnd, WM_COMMAND, IDM_TOOLS_BATCH, 0); return true;
        case VK_F5:     SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_REFRESH, 0); return true;
        case VK_F12:    SendMessageW(hwnd, WM_COMMAND, IDM_SET_PREFS, 0); return true;
        case VK_DELETE: SendMessageW(hwnd, WM_COMMAND, IDM_FILE_DELETE, 0); return true;
        case 'L':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_ROT_LEFT, 0); return true;
        case 'R':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_ROT_RIGHT, 0); return true;
        case 'H':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_FLIP_H, 0); return true;
        case 'V':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_FLIP_V, 0); return true;
        case 'X':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_CROP, 0); return true;
        case 'D':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_EXIF, 0); return true;
        case 'E':       SendMessageW(hwnd, WM_COMMAND, IDM_EDIT_EXT_EDITOR, 0); return true;
        case 'W':       SendMessageW(hwnd, WM_COMMAND, IDM_FILE_EXPLORER, 0); return true;
        case 'P':       SendMessageW(hwnd, WM_COMMAND, IDM_TOOLS_COMPARE, 0); return true;
        case 'S':       SendMessageW(hwnd, WM_COMMAND, IDM_TOOLS_SLIDESHOW, 0); return true;
        case 'C':       SendMessageW(hwnd, WM_COMMAND, IDM_FILE_COPY_TO, 0); return true;
        case 'M':       SendMessageW(hwnd, WM_COMMAND, IDM_FILE_MOVE_TO, 0); return true;
        case VK_OEM_5:  SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_TAG_TOGGLE, 0); return true;
        case '0': case '1': case '2': case '3': case '4': case '5':
            SendMessageW(hwnd, WM_COMMAND, IDM_VIEW_RATE_0 + (vk - '0'), 0); return true;
    }
    return false;
}

int WINAPI wWinMain(HINSTANCE hInst, HINSTANCE hPrev, LPWSTR lpCmdLine, int nCmdShow) {
    (void)hPrev;
    CoInitializeEx(NULL, COINIT_APARTMENTTHREADED);
    INITCOMMONCONTROLSEX icc = { sizeof(icc), ICC_WIN95_CLASSES | ICC_BAR_CLASSES | ICC_TREEVIEW_CLASSES };
    InitCommonControlsEx(&icc);

    memset(&g_app, 0, sizeof(g_app));
    g_app.hInst = hInst;
    g_app.selected_vis = -1;
    g_app.ring_up = -1;

    xsettings_load(&g_settings, NULL);
    if (!g_settings.portable_mode) xsettings_installed_copy(true);
    xtheme_init(g_settings.theme_mode);

    /* Parse first command-line path argument cleanly (handles quotes & spaces) */
    wchar_t cli_arg[MAX_PATH] = {0};
    {
        int argc = 0;
        LPWSTR *argv = CommandLineToArgvW(GetCommandLineW(), &argc);
        if (argv) {
            if (argc > 1 && argv[1] && argv[1][0]) {
                normalize_folder_path(argv[1], cli_arg, MAX_PATH);
            }
            LocalFree(argv);
        } else if (lpCmdLine && lpCmdLine[0]) {
            normalize_folder_path(lpCmdLine, cli_arg, MAX_PATH);
        }
    }

    HANDLE single_mutex = NULL;
    if (!g_settings.allow_dual_instances) {
        single_mutex = CreateMutexW(NULL, TRUE, L"xImage_SingleInstance");
        if (GetLastError() == ERROR_ALREADY_EXISTS) {
            HWND existing = FindWindowW(MAIN_CLASS, NULL);
            if (existing) {
                DWORD pid = 0;
                GetWindowThreadProcessId(existing, &pid);
                if (pid) AllowSetForegroundWindow(pid);
                if (cli_arg[0]) {
                    COPYDATASTRUCT cds;
                    cds.dwData = XIMAGE_COPYDATA_OPEN_PATH;
                    cds.cbData = (DWORD)((wcslen(cli_arg) + 1) * sizeof(wchar_t));
                    cds.lpData = cli_arg;
                    SendMessageW(existing, WM_COPYDATA, 0, (LPARAM)&cds);
                } else {
                    if (!IsWindowVisible(existing)) ShowWindow(existing, SW_SHOWNORMAL);
                    else if (IsIconic(existing)) ShowWindow(existing, SW_RESTORE);
                    SetForegroundWindow(existing);
                }
            } else {
                xui_msgbox(NULL, L"xImage is already running.", L"xImage", MB_OK | MB_ICONINFORMATION);
            }
            if (single_mutex) CloseHandle(single_mutex);
            xtheme_cleanup();
            CoUninitialize();
            return 0;
        }
    }

    wchar_t data_dir[MAX_PATH];
    xsettings_get_data_dir(data_dir, MAX_PATH, NULL);
    xdb_init(data_dir);

    xui_canvas_register(hInst);
    xui_hist_register(hInst);

    WNDCLASSEXW twc; memset(&twc, 0, sizeof(twc));
    twc.cbSize = sizeof(twc); twc.style = CS_HREDRAW | CS_VREDRAW | CS_DBLCLKS;
    twc.lpfnWndProc = thumb_grid_proc; twc.hInstance = hInst;
    twc.hCursor = LoadCursorW(NULL, IDC_ARROW); twc.lpszClassName = THUMB_CLASS;
    RegisterClassExW(&twc);

    WNDCLASSEXW swc; memset(&swc, 0, sizeof(swc));
    swc.cbSize = sizeof(swc); swc.style = CS_HREDRAW | CS_VREDRAW;
    swc.lpfnWndProc = status_bar_proc; swc.hInstance = hInst;
    swc.hCursor = LoadCursorW(NULL, IDC_ARROW); swc.lpszClassName = STATUS_CLASS;
    RegisterClassExW(&swc);

    HICON hIconBig = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                       GetSystemMetrics(SM_CXICON), GetSystemMetrics(SM_CYICON), LR_DEFAULTCOLOR);
    HICON hIconSm  = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                       GetSystemMetrics(SM_CXSMICON), GetSystemMetrics(SM_CYSMICON), LR_DEFAULTCOLOR);

    WNDCLASSEXW mwc; memset(&mwc, 0, sizeof(mwc));
    mwc.cbSize = sizeof(mwc); mwc.style = 0;
    mwc.lpfnWndProc = main_wndproc; mwc.hInstance = hInst;
    mwc.hIcon = hIconBig;
    mwc.hIconSm = hIconSm;
    mwc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    mwc.lpszMenuName = MAKEINTRESOURCEW(100);
    mwc.lpszClassName = MAIN_CLASS;
    RegisterClassExW(&mwc);

    int wx = CW_USEDEFAULT, wy = CW_USEDEFAULT, ww = 1340, wh = 840;
    int show_cmd = nCmdShow;
    if (g_settings.has_win_placement && g_settings.win_w >= 480 && g_settings.win_h >= 360) {
        ww = g_settings.win_w;
        wh = g_settings.win_h;
        RECT saved_rc = { g_settings.win_x, g_settings.win_y, g_settings.win_x + ww, g_settings.win_y + wh };
        if (MonitorFromRect(&saved_rc, MONITOR_DEFAULTTONULL) != NULL) {
            wx = g_settings.win_x;
            wy = g_settings.win_y;
        }
        if (g_settings.win_maximized) {
            show_cmd = SW_SHOWMAXIMIZED;
        }
    }

    HWND hwnd = CreateWindowExW(0, MAIN_CLASS, L"xImage", WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN,
                                wx, wy, ww, wh, NULL, NULL, hInst, NULL);
    g_app.pending_show_cmd = show_cmd;

    /* Open command-line folder/file or last folder (normalized cleanly) */
    wchar_t start_folder[MAX_PATH] = {0}, start_file[MAX_PATH] = {0};
    normalize_folder_path(g_settings.last_folder, start_folder, MAX_PATH);
    if (cli_arg[0]) {
        DWORD a = GetFileAttributesW(cli_arg);
        if (a != INVALID_FILE_ATTRIBUTES) {
            if (a & FILE_ATTRIBUTE_DIRECTORY) {
                wcscpy_s(start_folder, MAX_PATH, cli_arg);
            } else {
                wcscpy_s(start_file, MAX_PATH, cli_arg);
                xsettings_get_parent_dir(cli_arg, start_folder, MAX_PATH);
            }
        }
    }
    if (!start_folder[0] || GetFileAttributesW(start_folder) == INVALID_FILE_ATTRIBUTES) {
        if (FAILED(SHGetFolderPathW(NULL, CSIDL_MYPICTURES, NULL, 0, start_folder)) ||
            GetFileAttributesW(start_folder) == INVALID_FILE_ATTRIBUTES) {
            if (FAILED(SHGetFolderPathW(NULL, CSIDL_PROFILE, NULL, 0, start_folder))) {
                wcscpy_s(start_folder, MAX_PATH, L"C:\\");
            }
        }
    }
    if (start_file[0]) {
        /* Opened directly from Explorer/CLI: jump straight into full screen (Enter returns to browser, Esc exits app) */
        wcscpy_s(g_app.pending_open_path, MAX_PATH, start_file);
        PostMessageW(hwnd, WM_APP_OPEN_PENDING, 0, 0);
    } else {
        ShowWindow(hwnd, show_cmd);
        UpdateWindow(hwnd);
        navigate_to_folder(start_folder, NULL);
    }

    /* Background GitHub Auto-Update check if enabled and due */
    maybe_start_auto_update_check(hwnd, true);

    MSG msg;
    while (GetMessageW(&msg, NULL, 0, 0)) {
        if (msg.message == WM_KEYDOWN && (msg.hwnd == hwnd || IsChild(hwnd, msg.hwnd))) {
            if (handle_global_keydown(hwnd, msg.wParam, msg.lParam)) continue;
        }
        TranslateMessage(&msg);
        DispatchMessageW(&msg);
    }

    if (IsWindow(hwnd)) DestroyWindow(hwnd);
    xtheme_cleanup();
    xdb_shutdown();
    if (single_mutex) CloseHandle(single_mutex);
    CoUninitialize();
    return (int)msg.wParam;
}
