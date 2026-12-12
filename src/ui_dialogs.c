#include "ximage.h"
#include "resource.h"
#include <commctrl.h>
#include <commdlg.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <shellapi.h>
#include <mmsystem.h>
#include <windowsx.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ==================== Modal Helper Utilities ==================== */

static void run_modal(HWND owner, HWND dlg) {
    xtheme_apply_window(dlg);
    ShowWindow(dlg, SW_SHOW);
    SetForegroundWindow(dlg);
    UpdateWindow(dlg);
    if (owner) EnableWindow(owner, FALSE);
    MSG msg;
    while (IsWindow(dlg) && GetMessageW(&msg, NULL, 0, 0)) {
        if (!IsDialogMessageW(dlg, &msg)) {
            TranslateMessage(&msg);
            DispatchMessageW(&msg);
        }
    }
    if (owner) {
        EnableWindow(owner, TRUE);
        if (IsWindowVisible(owner)) SetForegroundWindow(owner);
    }
}

static bool dlg_chk_is_checked(HWND h) {
    return GetWindowLongPtrW(h, GWLP_USERDATA) == 2;
}

static bool handle_common_theme_msg(UINT msg, WPARAM wp, LPARAM lp, LRESULT *out) {
    if (msg == WM_DRAWITEM) {
        xtheme_draw_button((const DRAWITEMSTRUCT *)lp);
        *out = TRUE;
        return true;
    }
    if (msg == WM_COMMAND && HIWORD(wp) == BN_CLICKED && lp != 0) {
        HWND ctrl = (HWND)lp;
        LONG_PTR tag = GetWindowLongPtrW(ctrl, GWLP_USERDATA);
        if (tag == 1 || tag == 2) {
            SetWindowLongPtrW(ctrl, GWLP_USERDATA, tag == 2 ? 1 : 2);
            InvalidateRect(ctrl, NULL, FALSE);
        }
        return false; /* Let dialog proc handle any side-effects too */
    }
    if (msg == WM_NOTIFY && lp != 0) {
        NMHDR *nm = (NMHDR *)lp;
        if (nm->code == NM_CUSTOMDRAW && nm->hwndFrom) {
            wchar_t cls[32] = {0};
            GetClassNameW(nm->hwndFrom, cls, 32);
            if (_wcsicmp(cls, TRACKBAR_CLASSW) == 0) {
                NMCUSTOMDRAW *cd = (NMCUSTOMDRAW *)lp;
                if (cd->dwDrawStage == CDDS_PREPAINT) {
                    RECT rc; GetClientRect(nm->hwndFrom, &rc);
                    FillRect(cd->hdc, &rc, g_theme.br_win_bg);
                    *out = CDRF_NOTIFYITEMDRAW;
                    return true;
                }
                if (cd->dwDrawStage == CDDS_ITEMPREPAINT) {
                    if (cd->dwItemSpec == TBCD_CHANNEL) {
                        RECT tr = cd->rc;
                        int cy = (tr.top + tr.bottom) / 2;
                        RECT bar = { tr.left, cy - 2, tr.right, cy + 2 };
                        HBRUSH fb = CreateSolidBrush(g_theme.border);
                        FillRect(cd->hdc, &bar, fb);
                        DeleteObject(fb);
                        *out = CDRF_SKIPDEFAULT;
                        return true;
                    }
                    if (cd->dwItemSpec == TBCD_THUMB) {
                        HBRUSH fb = CreateSolidBrush(g_theme.accent);
                        HPEN bp = CreatePen(PS_SOLID, 1, g_theme.accent);
                        HGDIOBJ ob = SelectObject(cd->hdc, fb), op = SelectObject(cd->hdc, bp);
                        RoundRect(cd->hdc, cd->rc.left + 1, cd->rc.top + 1, cd->rc.right - 1, cd->rc.bottom - 1, 5, 5);
                        SelectObject(cd->hdc, op); SelectObject(cd->hdc, ob);
                        DeleteObject(fb); DeleteObject(bp);
                        *out = CDRF_SKIPDEFAULT;
                        return true;
                    }
                }
            }
        }
    }
    if (msg == WM_CTLCOLORSTATIC || msg == WM_CTLCOLORBTN || msg == WM_CTLCOLORDLG) {
        SetTextColor((HDC)wp, g_theme.text_primary);
        SetBkColor((HDC)wp, g_theme.win_bg);
        *out = (LRESULT)g_theme.br_win_bg;
        return true;
    }
    if (msg == WM_CTLCOLOREDIT || msg == WM_CTLCOLORLISTBOX) {
        SetTextColor((HDC)wp, g_theme.text_primary);
        SetBkColor((HDC)wp, g_theme.input_bg);
        *out = (LRESULT)g_theme.br_input_bg;
        return true;
    }
    return false;
}

static HWND add_lbl(HWND p, const wchar_t *t, int x, int y, int w, int h) {
    HWND c = CreateWindowW(L"STATIC", t, WS_CHILD | WS_VISIBLE, x, y, w, h, p, NULL, NULL, NULL);
    SendMessageW(c, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    return c;
}
static HWND add_edit(HWND p, const wchar_t *t, int id, int x, int y, int w, int h, DWORD extra) {
    HWND c = CreateWindowExW(0, L"EDIT", t, WS_CHILD | WS_VISIBLE | WS_BORDER | WS_TABSTOP | ES_AUTOHSCROLL | extra, x, y, w, h, p, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(c, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    xtheme_style_control(c, 0);
    return c;
}
static HWND add_btn(HWND p, const wchar_t *t, int id, int x, int y, int w, int h) {
    HWND c = CreateWindowW(L"BUTTON", t, WS_CHILD | WS_VISIBLE | WS_TABSTOP | BS_OWNERDRAW, x, y, w, h, p, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(c, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    return c;
}
static HWND add_chk(HWND p, const wchar_t *t, int id, int x, int y, int w, int h, bool chk) {
    HWND c = CreateWindowW(L"BUTTON", t, WS_CHILD | WS_VISIBLE | WS_TABSTOP | BS_OWNERDRAW, x, y, w, h, p, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(c, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    SetWindowLongPtrW(c, GWLP_USERDATA, chk ? 2 : 1);
    return c;
}
static HWND add_cmb(HWND p, int id, int x, int y, int w, int h) {
    HWND c = CreateWindowW(L"COMBOBOX", L"", WS_CHILD | WS_VISIBLE | WS_TABSTOP | CBS_DROPDOWNLIST | WS_VSCROLL, x, y, w, h, p, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(c, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    xtheme_style_control(c, 1);
    return c;
}
static HWND add_slider(HWND p, int id, int x, int y, int w, int h, int mn, int mx, int val) {
    HWND c = CreateWindowW(TRACKBAR_CLASSW, L"", WS_CHILD | WS_VISIBLE | TBS_HORZ | TBS_NOTICKS, x, y, w, h, p, (HMENU)(INT_PTR)id, NULL, NULL);
    SendMessageW(c, TBM_SETRANGE, TRUE, MAKELONG(mn, mx));
    SendMessageW(c, TBM_SETPOS, TRUE, val);
    xtheme_style_control(c, 0);
    return c;
}

static void register_dlg_class(const wchar_t *cls, WNDPROC proc) {
    HINSTANCE hInst = GetModuleHandleW(NULL);
    WNDCLASSEXW wc; memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc); wc.style = CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = proc; wc.hInstance = hInst;
    wc.hIcon = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                 GetSystemMetrics(SM_CXICON), GetSystemMetrics(SM_CYICON), LR_DEFAULTCOLOR);
    wc.hIconSm = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                   GetSystemMetrics(SM_CXSMICON), GetSystemMetrics(SM_CYSMICON), LR_DEFAULTCOLOR);
    wc.hCursor = LoadCursorW(NULL, IDC_ARROW); wc.lpszClassName = cls;
    RegisterClassExW(&wc);
}

typedef UINT (WINAPI *PFN_GetDpiForWindow)(HWND);
typedef BOOL (WINAPI *PFN_AdjustWindowRectExForDpi)(LPRECT, DWORD, BOOL, DWORD, UINT);

static UINT dlg_get_dpi(HWND ref_wnd) {
    HMODULE hUser = GetModuleHandleW(L"user32.dll");
    if (hUser && ref_wnd && IsWindow(ref_wnd)) {
        PFN_GetDpiForWindow fn = (PFN_GetDpiForWindow)(void *)GetProcAddress(hUser, "GetDpiForWindow");
        if (fn) {
            UINT dpi = fn(ref_wnd);
            if (dpi >= 96) return dpi;
        }
    }
    HDC dc = GetDC(NULL);
    UINT dpi = dc ? (UINT)GetDeviceCaps(dc, LOGPIXELSY) : 96;
    if (dc) ReleaseDC(NULL, dc);
    return dpi >= 96 ? dpi : 96;
}

static void dlg_adjust_window_rect(RECT *rc, DWORD style, DWORD ex_style, UINT dpi) {
    HMODULE hUser = GetModuleHandleW(L"user32.dll");
    if (hUser) {
        PFN_AdjustWindowRectExForDpi fn =
            (PFN_AdjustWindowRectExForDpi)(void *)GetProcAddress(hUser, "AdjustWindowRectExForDpi");
        if (fn && fn(rc, style, FALSE, ex_style, dpi)) return;
    }
    AdjustWindowRectEx(rc, style, FALSE, ex_style);
}

static void get_work_area(HWND owner, RECT *out_work) {
    POINT origin = { 0, 0 };
    HMONITOR mon = (owner && IsWindow(owner))
        ? MonitorFromWindow(owner, MONITOR_DEFAULTTONEAREST)
        : MonitorFromPoint(origin, MONITOR_DEFAULTTOPRIMARY);
    MONITORINFO mi;
    memset(&mi, 0, sizeof(mi));
    mi.cbSize = sizeof(mi);
    if (mon && GetMonitorInfoW(mon, &mi)) {
        *out_work = mi.rcWork;
        return;
    }
    out_work->left = 0;
    out_work->top = 0;
    out_work->right = GetSystemMetrics(SM_CXSCREEN);
    out_work->bottom = GetSystemMetrics(SM_CYSCREEN);
}

static void center_rect(HWND owner, int w, int h, int *ox, int *oy) {
    RECT work;
    get_work_area(owner, &work);
    RECT rc;
    int x, y;
    if (owner && IsWindow(owner) && IsWindowVisible(owner) && !IsIconic(owner) && GetWindowRect(owner, &rc)) {
        x = rc.left + (rc.right - rc.left - w) / 2;
        y = rc.top + (rc.bottom - rc.top - h) / 2;
    } else {
        x = work.left + (work.right - work.left - w) / 2;
        y = work.top + (work.bottom - work.top - h) / 2;
    }
    if (x + w > work.right)  x = work.right - w;
    if (y + h > work.bottom) y = work.bottom - h;
    if (x < work.left) x = work.left;
    if (y < work.top)  y = work.top;
    *ox = x;
    *oy = y;
}

static HWND create_modal_window(HWND owner, const wchar_t *cls, const wchar_t *title,
                                DWORD style, DWORD ex_style,
                                int client_w, int client_h,
                                int min_client_w, int min_client_h,
                                bool clamp_to_work) {
    if (owner && IsWindow(owner) && (GetWindowLongPtrW(owner, GWL_EXSTYLE) & WS_EX_TOPMOST)) {
        ex_style |= WS_EX_TOPMOST;
    }
    UINT dpi = dlg_get_dpi(owner);
    RECT wr = { 0, 0, client_w, client_h };
    dlg_adjust_window_rect(&wr, style, ex_style, dpi);
    int nc_w = (wr.right - wr.left) - client_w;
    int nc_h = (wr.bottom - wr.top) - client_h;

    int target_cw = client_w;
    int target_ch = client_h;
    if (clamp_to_work) {
        RECT work;
        get_work_area(owner, &work);
        int max_cw = (work.right - work.left) - nc_w - 24;
        int max_ch = (work.bottom - work.top) - nc_h - 24;
        if (max_cw > 0 && target_cw > max_cw) target_cw = max_cw;
        if (max_ch > 0 && target_ch > max_ch) target_ch = max_ch;
        if (min_client_w > 0 && target_cw < min_client_w) target_cw = min_client_w;
        if (min_client_h > 0 && target_ch < min_client_h) target_ch = min_client_h;
    }

    int win_w = target_cw + nc_w;
    int win_h = target_ch + nc_h;
    int x, y;
    center_rect(owner, win_w, win_h, &x, &y);

    HWND dlg = CreateWindowExW(ex_style, cls, title, style, x, y, win_w, win_h, owner, NULL, NULL, NULL);
    if (!dlg) return NULL;

    /* Verify actual client area on the window's monitor (handles PerMonitorV2 non-client scaling) */
    RECT cr, actual_wr;
    if (GetClientRect(dlg, &cr) && GetWindowRect(dlg, &actual_wr)) {
        int dw = target_cw - cr.right;
        int dh = target_ch - cr.bottom;
        if (dw != 0 || dh != 0) {
            int new_w = (actual_wr.right - actual_wr.left) + dw;
            int new_h = (actual_wr.bottom - actual_wr.top) + dh;
            center_rect(owner, new_w, new_h, &x, &y);
            SetWindowPos(dlg, NULL, x, y, new_w, new_h, SWP_NOZORDER | SWP_NOACTIVATE);
        }
    }
    return dlg;
}

/* ==================== 1. Simple Input Dialog ==================== */

typedef struct { wchar_t *buf; size_t cap; bool ok; HWND edit; } InputState;

static LRESULT CALLBACK input_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    InputState *st = (InputState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_COMMAND) {
        if (LOWORD(wp) == IDOK && st) { GetWindowTextW(st->edit, st->buf, (int)st->cap); st->ok = true; DestroyWindow(hwnd); return 0; }
        if (LOWORD(wp) == IDCANCEL) { DestroyWindow(hwnd); return 0; }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

bool xui_dlg_input_text(HWND owner, const wchar_t *title, const wchar_t *prompt, wchar_t *buf, size_t cap) {
    register_dlg_class(L"xImgInputDlg", input_proc);
    HWND dlg = create_modal_window(owner, L"xImgInputDlg", title, WS_POPUP | WS_CAPTION | WS_SYSMENU,
                                   WS_EX_DLGMODALFRAME, 408, 124, 0, 0, false);
    InputState st = { buf, cap, false, NULL };
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);
    add_lbl(dlg, prompt, 14, 14, 380, 20);
    st.edit = add_edit(dlg, buf, 101, 14, 38, 380, 26, 0);
    add_btn(dlg, L"OK", IDOK, 224, 80, 80, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, 314, 80, 80, 28);
    SetFocus(st.edit);
    run_modal(owner, dlg);
    return st.ok;
}

/* ==================== 1b. Theme-Aware Message Box ==================== */

typedef struct {
    const wchar_t *text;
    UINT flags;
    int result;
    int cancel_result;
    int default_result;
    RECT text_rc;
    int footer_y;
} MsgBoxState;

static LRESULT CALLBACK msgbox_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    MsgBoxState *st = (MsgBoxState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;

    if (msg == WM_ERASEBKGND) {
        return 1;
    }
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps;
        HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);

        FillRect(dc, &rc, g_theme.br_win_bg);

        /* Subtle themed footer strip */
        RECT foot = { 0, st->footer_y, rc.right, rc.bottom };
        FillRect(dc, &foot, g_theme.br_toolbar_bg);
        HPEN sep = CreatePen(PS_SOLID, 1, g_theme.border);
        HGDIOBJ osep = SelectObject(dc, sep);
        MoveToEx(dc, 0, st->footer_y, NULL);
        LineTo(dc, rc.right, st->footer_y);
        SelectObject(dc, osep);
        DeleteObject(sep);

        /* Crisp themed icon badge on left */
        UINT ic_flag = st->flags & 0xF0u;
        COLORREF badge_col = g_theme.accent;
        const wchar_t *glyph = L"i";
        if (ic_flag == MB_ICONERROR) { badge_col = g_theme.danger; glyph = L"!"; }
        else if (ic_flag == MB_ICONWARNING) { badge_col = g_theme.tag_badge; glyph = L"!"; }
        else if (ic_flag == MB_ICONQUESTION) { badge_col = g_theme.accent; glyph = L"?"; }

        HBRUSH bbr = CreateSolidBrush(badge_col);
        HPEN bpn = CreatePen(PS_SOLID, 1, badge_col);
        HGDIOBJ ob = SelectObject(dc, bbr), op = SelectObject(dc, bpn);
        Ellipse(dc, 20, 22, 54, 56);
        SelectObject(dc, op); SelectObject(dc, ob);
        DeleteObject(bbr); DeleteObject(bpn);

        SetBkMode(dc, TRANSPARENT);
        SetTextColor(dc, RGB(255, 255, 255));
        HFONT f_glyph = CreateFontW(-20, 0, 0, 0, FW_BOLD, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
            DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
        HGDIOBJ ofg = SelectObject(dc, f_glyph);
        RECT grc = { 20, 22, 54, 56 };
        DrawTextW(dc, glyph, -1, &grc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
        SelectObject(dc, ofg);
        DeleteObject(f_glyph);

        /* Body text */
        SetTextColor(dc, g_theme.text_primary);
        HGDIOBJ of = SelectObject(dc, g_theme.font_ui);
        RECT tr = st->text_rc;
        DrawTextW(dc, st->text ? st->text : L"", -1, &tr, DT_LEFT | DT_WORDBREAK | DT_NOPREFIX);
        SelectObject(dc, of);

        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_KEYDOWN && st) {
        if (wp == VK_RETURN || wp == VK_SPACE) { st->result = st->default_result; DestroyWindow(hwnd); return 0; }
        if (wp == VK_ESCAPE) { st->result = st->cancel_result; DestroyWindow(hwnd); return 0; }
        if ((st->flags & 0x0Fu) == MB_YESNO) {
            if (wp == 'Y') { st->result = IDYES; DestroyWindow(hwnd); return 0; }
            if (wp == 'N') { st->result = IDNO; DestroyWindow(hwnd); return 0; }
        }
    }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == IDOK || id == IDCANCEL || id == IDYES || id == IDNO) {
            st->result = id;
            DestroyWindow(hwnd);
            return 0;
        }
    }
    if (msg == WM_CLOSE && st) {
        st->result = st->cancel_result;
        DestroyWindow(hwnd);
        return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

int xui_msgbox(HWND owner, const wchar_t *text, const wchar_t *title, UINT flags) {
    register_dlg_class(L"xImgMsgBoxDlg", msgbox_proc);

    UINT btn_type = flags & 0x0Fu;
    int text_w = 360;

    HDC sdc = GetDC(NULL);
    HGDIOBJ of = SelectObject(sdc, g_theme.font_ui);
    RECT calc = { 0, 0, text_w, 0 };
    DrawTextW(sdc, text ? text : L"", -1, &calc, DT_CALCRECT | DT_WORDBREAK | DT_NOPREFIX);
    SelectObject(sdc, of);
    ReleaseDC(NULL, sdc);

    int body_h = (calc.bottom - calc.top);
    if (body_h < 40) body_h = 40;
    if (body_h > 360) body_h = 360;

    int client_w = 20 + 34 + 16 + text_w + 24;
    if (client_w < 380) client_w = 380;
    int footer_y = 22 + body_h + 22;
    int client_h = footer_y + 52;

    DWORD style = WS_POPUP | WS_CAPTION | WS_SYSMENU;
    DWORD ex_style = WS_EX_DLGMODALFRAME;
    HWND dlg = create_modal_window(owner, L"xImgMsgBoxDlg", title ? title : L"xImage",
                                   style, ex_style, client_w, client_h, 0, 0, false);
    MsgBoxState st;
    memset(&st, 0, sizeof(st));
    st.text = text;
    st.flags = flags;
    st.footer_y = footer_y;
    st.text_rc.left = 70;
    st.text_rc.top = 22;
    st.text_rc.right = client_w - 22;
    st.text_rc.bottom = footer_y - 12;

    if (btn_type == MB_YESNOCANCEL) {
        st.default_result = IDYES;
        st.cancel_result = st.result = IDCANCEL;
        HWND save = add_btn(dlg, L"Save", IDYES, client_w - 278, footer_y + 11, 82, 30);
        add_btn(dlg, L"Discard", IDNO, client_w - 188, footer_y + 11, 82, 30);
        add_btn(dlg, L"Cancel", IDCANCEL, client_w - 98, footer_y + 11, 82, 30);
        SetFocus(save);
    } else if (btn_type == MB_YESNO) {
        st.default_result = IDYES;
        st.cancel_result = IDNO;
        st.result = IDNO;
        HWND b_yes = add_btn(dlg, L"Yes", IDYES, client_w - 188, footer_y + 11, 82, 30);
        add_btn(dlg, L"No", IDNO, client_w - 98, footer_y + 11, 82, 30);
        SetFocus(b_yes);
    } else if (btn_type == MB_OKCANCEL) {
        st.default_result = IDOK;
        st.cancel_result = IDCANCEL;
        st.result = IDCANCEL;
        HWND b_ok = add_btn(dlg, L"OK", IDOK, client_w - 188, footer_y + 11, 82, 30);
        add_btn(dlg, L"Cancel", IDCANCEL, client_w - 98, footer_y + 11, 82, 30);
        SetFocus(b_ok);
    } else {
        st.default_result = IDOK;
        st.cancel_result = IDOK;
        st.result = IDOK;
        HWND b_ok = add_btn(dlg, L"OK", IDOK, client_w - 98, footer_y + 11, 82, 30);
        SetFocus(b_ok);
    }

    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);
    run_modal(owner, dlg);
    return st.result;
}

bool xui_confirm_edits(HWND owner, XEditSession *s) {
    if (!s->is_dirty) return true;
    wchar_t msg[MAX_PATH + 80];
    _snwprintf_s(msg, _countof(msg), _TRUNCATE, L"Save changes to %s before continuing?", PathFindFileNameW(s->source_path));
    int answer = xui_msgbox(owner, msg, L"Unsaved changes", MB_YESNOCANCEL | MB_ICONWARNING);
    if (answer == IDNO) return true;
    if (answer != IDYES) return false;
    wchar_t saved[MAX_PATH] = {0};
    if (!ximg_save(s->current, s->source_path, g_settings.default_jpeg_quality)) {
        if (!xui_dlg_save_as_compare(owner, s->current, s->source_path, saved)) return false;
    }
    xsession_mark_saved(s);
    s->saved_copy = saved[0] && _wcsicmp(saved, s->source_path);
    return true;
}

bool xui_transfer_file(HWND owner, const wchar_t *source, const wchar_t *target, bool move) {
    if (_wcsicmp(source, target) == 0) return false;
    bool replace = GetFileAttributesW(target) != INVALID_FILE_ATTRIBUTES;
    if (replace) {
        wchar_t msg[MAX_PATH + 64];
        _snwprintf_s(msg, _countof(msg), _TRUNCATE, L"Replace this existing file?\n\n%s", target);
        if (xui_msgbox(owner, msg, L"File already exists", MB_YESNO | MB_ICONWARNING) != IDYES) return false;
    }
    if (move) {
        DWORD flags = MOVEFILE_COPY_ALLOWED | (replace ? MOVEFILE_REPLACE_EXISTING : 0);
        if (MoveFileExW(source, target, flags)) {
            xdb_rename_entry(source, target);
            return true;
        }
    } else if (CopyFileW(source, target, !replace)) return true;
    xui_msgbox(owner, L"Could not transfer the file. Check the destination and permissions.", L"xImage", MB_OK | MB_ICONWARNING);
    return false;
}

/* ==================== 2. Resize / Resample (11 Algorithms) ==================== */

typedef struct { const XImage *src; XImage *result; HWND edW, edH, chkAsp, cmbAlg; bool updating; } ResizeState;

static LRESULT CALLBACK resize_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    ResizeState *st = (ResizeState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp), code = HIWORD(wp);
        if (!st->updating && code == EN_CHANGE && (id == 101 || id == 102) &&
            dlg_chk_is_checked(st->chkAsp)) {
            wchar_t b[32]; GetWindowTextW(id == 101 ? st->edW : st->edH, b, 32);
            int val = _wtoi(b);
            if (val > 0) {
                st->updating = true;
                if (id == 101) {
                    int nh = (int)(val * (double)st->src->height / st->src->width + 0.5);
                    _snwprintf_s(b, 32, _TRUNCATE, L"%d", nh > 0 ? nh : 1);
                    SetWindowTextW(st->edH, b);
                } else {
                    int nw = (int)(val * (double)st->src->width / st->src->height + 0.5);
                    _snwprintf_s(b, 32, _TRUNCATE, L"%d", nw > 0 ? nw : 1);
                    SetWindowTextW(st->edW, b);
                }
                st->updating = false;
            }
        }
        if (id == IDOK) {
            wchar_t bw[32], bh[32];
            GetWindowTextW(st->edW, bw, 32); GetWindowTextW(st->edH, bh, 32);
            int nw = _wtoi(bw), nh = _wtoi(bh);
            int alg = (int)SendMessageW(st->cmbAlg, CB_GETCURSEL, 0, 0);
            if (nw > 0 && nh > 0) st->result = xedit_resize(st->src, nw, nh, (XResampleAlg)alg);
            DestroyWindow(hwnd);
            return 0;
        }
        if (id == IDCANCEL) { DestroyWindow(hwnd); return 0; }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

XImage *xui_dlg_resize(HWND owner, const XImage *src) {
    register_dlg_class(L"xImgResizeDlg", resize_proc);
    HWND dlg = create_modal_window(owner, L"xImgResizeDlg", L"Resize / Resample (11 Algorithms)",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   412, 228, 0, 0, false);
    ResizeState st; memset(&st, 0, sizeof(st)); st.src = src;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    wchar_t info[64], sw[32], sh[32];
    _snwprintf_s(info, 64, _TRUNCATE, L"Original Dimensions: %d x %d px", src->width, src->height);
    _snwprintf_s(sw, 32, _TRUNCATE, L"%d", src->width);
    _snwprintf_s(sh, 32, _TRUNCATE, L"%d", src->height);
    add_lbl(dlg, info, 16, 14, 380, 20);
    add_lbl(dlg, L"Width:", 16, 48, 50, 20);  st.edW = add_edit(dlg, sw, 101, 70, 45, 95, 24, ES_NUMBER);
    add_lbl(dlg, L"Height:", 185, 48, 50, 20); st.edH = add_edit(dlg, sh, 102, 240, 45, 95, 24, ES_NUMBER);
    st.chkAsp = add_chk(dlg, L"Preserve aspect ratio", 103, 16, 82, 220, 22, true);
    add_lbl(dlg, L"Resampling Algorithm (11 options):", 16, 114, 300, 20);
    st.cmbAlg = add_cmb(dlg, 104, 16, 138, 380, 240);
    for (int i = 0; i < RESAMPLE_COUNT; i++) SendMessageW(st.cmbAlg, CB_ADDSTRING, 0, (LPARAM)xedit_resample_name((XResampleAlg)i));
    SendMessageW(st.cmbAlg, CB_SETCURSEL, (WPARAM)g_settings.default_resample, 0);

    add_btn(dlg, L"Apply Resize", IDOK, 200, 182, 105, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, 316, 182, 80, 28);
    run_modal(owner, dlg);
    return st.result;
}

/* ==================== 3. Interactive Crop Board ==================== */

typedef struct {
    const XImage *src; XImage *result;
    HWND cmb_ratio, lbl_info;
    bool drag; POINT p1, p2; double aspect;
    RECT img_rect;
} CropState;

static LRESULT CALLBACK crop_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    CropState *st = (CropState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        FillRect(mem, &rc, g_theme.br_win_bg);

        RECT area = { 10, 10, rc.right - 10, rc.bottom - 52 };
        HBRUSH cbg = CreateSolidBrush(g_theme.canvas_bg); FillRect(mem, &area, cbg); DeleteObject(cbg);

        int aw = area.right - area.left, ah = area.bottom - area.top;
        double sc = (double)aw / st->src->width;
        if ((double)ah / st->src->height < sc) sc = (double)ah / st->src->height;
        int dw = (int)(st->src->width * sc), dh = (int)(st->src->height * sc);
        st->img_rect.left = area.left + (aw - dw) / 2;
        st->img_rect.top = area.top + (ah - dh) / 2;
        st->img_rect.right = st->img_rect.left + dw;
        st->img_rect.bottom = st->img_rect.top + dh;
        ximg_draw_to_hdc(mem, st->src, st->img_rect.left, st->img_rect.top, dw, dh, true);

        if (abs(st->p2.x - st->p1.x) > 2 && abs(st->p2.y - st->p1.y) > 2) {
            HPEN pen = CreatePen(PS_SOLID, 2, RGB(56, 189, 248));
            HGDIOBJ op = SelectObject(mem, pen), ob2 = SelectObject(mem, GetStockObject(HOLLOW_BRUSH));
            Rectangle(mem, st->p1.x, st->p1.y, st->p2.x, st->p2.y);
            SelectObject(mem, ob2); SelectObject(mem, op); DeleteObject(pen);
        }

        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_LBUTTONDOWN && st) {
        st->drag = true; SetCapture(hwnd);
        st->p1.x = st->p2.x = GET_X_LPARAM(lp);
        st->p1.y = st->p2.y = GET_Y_LPARAM(lp);
        return 0;
    }
    if (msg == WM_MOUSEMOVE && st && st->drag) {
        int mx = GET_X_LPARAM(lp), my = GET_Y_LPARAM(lp);
        if (st->aspect > 0.0) {
            int dx = mx - st->p1.x;
            int dy = (int)(abs(dx) / st->aspect) * (my >= st->p1.y ? 1 : -1);
            my = st->p1.y + dy;
        }
        st->p2.x = mx; st->p2.y = my;
        InvalidateRect(hwnd, NULL, FALSE);
        return 0;
    }
    if (msg == WM_LBUTTONUP && st && st->drag) { st->drag = false; ReleaseCapture(); return 0; }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 201 && HIWORD(wp) == CBN_SELCHANGE) {
            static const double ratios[] = { 0.0, 1.0, 4.0/3.0, 1.5, 16.0/9.0, 1.25, 0.7071, 8.5/11.0 };
            int sel = (int)SendMessageW(st->cmb_ratio, CB_GETCURSEL, 0, 0);
            st->aspect = (sel >= 0 && sel < 8) ? ratios[sel] : 0.0;
        } else if (id == IDOK) {
            int dw = st->img_rect.right - st->img_rect.left;
            int dh = st->img_rect.bottom - st->img_rect.top;
            if (dw > 0 && dh > 0 && abs(st->p2.x - st->p1.x) > 4 && abs(st->p2.y - st->p1.y) > 4) {
                int lx = st->p1.x < st->p2.x ? st->p1.x : st->p2.x;
                int ty = st->p1.y < st->p2.y ? st->p1.y : st->p2.y;
                int rx = st->p1.x > st->p2.x ? st->p1.x : st->p2.x;
                int by = st->p1.y > st->p2.y ? st->p1.y : st->p2.y;
                int ix = (int)((lx - st->img_rect.left) * (double)st->src->width / dw);
                int iy = (int)((ty - st->img_rect.top) * (double)st->src->height / dh);
                int iw = (int)((rx - lx) * (double)st->src->width / dw);
                int ih = (int)((by - ty) * (double)st->src->height / dh);
                st->result = xedit_crop(st->src, ix, iy, iw, ih);
            }
            DestroyWindow(hwnd);
        } else if (id == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

XImage *xui_dlg_crop(HWND owner, const XImage *src) {
    register_dlg_class(L"xImgCropDlg", crop_proc);
    HWND dlg = create_modal_window(owner, L"xImgCropDlg", L"Crop Board (Drag to select region)",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   900, 620, 480, 320, true);
    CropState st; memset(&st, 0, sizeof(st)); st.src = src;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    RECT rc; GetClientRect(dlg, &rc);
    add_lbl(dlg, L"Aspect Ratio:", 12, rc.bottom - 36, 85, 22);
    st.cmb_ratio = add_cmb(dlg, 201, 100, rc.bottom - 38, 170, 200);
    const wchar_t *rn[] = { L"Freeform", L"1:1 Square", L"4:3", L"3:2 Photo", L"16:9 Wide", L"5:4", L"Paper A4", L"Paper Letter" };
    for (int i = 0; i < 8; i++) SendMessageW(st.cmb_ratio, CB_ADDSTRING, 0, (LPARAM)rn[i]);
    SendMessageW(st.cmb_ratio, CB_SETCURSEL, 0, 0);
    add_btn(dlg, L"Apply Crop", IDOK, rc.right - 205, rc.bottom - 40, 100, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, rc.right - 95, rc.bottom - 40, 82, 28);
    run_modal(owner, dlg);
    return st.result;
}

/* ==================== 4. Interactive Draw Board ==================== */

typedef struct {
    const XImage *src; XImage *preview; XImage *result;
    XAnnotation annots[XIMAGE_MAX_ANNOTS]; int count;
    XAnnotation draft; bool drawing;
    HWND cmb_tool, cmb_col, ed_text, chk_shadow;
    RECT img_rect;
} DrawBoardState;

static COLORREF draw_pick_color(int idx) {
    static const COLORREF cols[] = { RGB(255,45,45), RGB(250,204,21), RGB(59,130,246), RGB(34,197,94), RGB(255,255,255), RGB(17,17,17) };
    return (idx >= 0 && idx < 6) ? cols[idx] : cols[0];
}

static void draw_rebuild_preview(DrawBoardState *st) {
    ximg_free(st->preview);
    XAnnotation tmp[XIMAGE_MAX_ANNOTS + 1];
    memcpy(tmp, st->annots, sizeof(XAnnotation) * (size_t)st->count);
    int tot = st->count;
    if (st->drawing) tmp[tot++] = st->draft;
    st->preview = xedit_render_annotations(st->src, tmp, tot);
}

static POINT draw_to_img(DrawBoardState *st, int mx, int my) {
    int dw = st->img_rect.right - st->img_rect.left;
    int dh = st->img_rect.bottom - st->img_rect.top;
    POINT p = {0, 0};
    if (dw <= 0 || dh <= 0) return p;
    p.x = (LONG)((mx - st->img_rect.left) * (double)st->src->width / dw);
    p.y = (LONG)((my - st->img_rect.top) * (double)st->src->height / dh);
    return p;
}

static LRESULT CALLBACK draw_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    DrawBoardState *st = (DrawBoardState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        FillRect(mem, &rc, g_theme.br_win_bg);
        RECT area = { 10, 44, rc.right - 10, rc.bottom - 50 };
        HBRUSH cbg = CreateSolidBrush(g_theme.canvas_bg); FillRect(mem, &area, cbg); DeleteObject(cbg);
        const XImage *show = st->preview ? st->preview : st->src;
        int aw = area.right - area.left, ah = area.bottom - area.top;
        double sc = (double)aw / show->width; if ((double)ah / show->height < sc) sc = (double)ah / show->height;
        int dw = (int)(show->width * sc), dh = (int)(show->height * sc);
        st->img_rect.left = area.left + (aw - dw)/2; st->img_rect.top = area.top + (ah - dh)/2;
        st->img_rect.right = st->img_rect.left + dw; st->img_rect.bottom = st->img_rect.top + dh;
        ximg_draw_to_hdc(mem, show, st->img_rect.left, st->img_rect.top, dw, dh, true);
        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_LBUTTONDOWN && st) {
        int mx = GET_X_LPARAM(lp), my = GET_Y_LPARAM(lp);
        if (my < 44) return 0;
        POINT ip = draw_to_img(st, mx, my);
        memset(&st->draft, 0, sizeof(st->draft));
        st->draft.tool = (XAnnotTool)SendMessageW(st->cmb_tool, CB_GETCURSEL, 0, 0);
        st->draft.color = draw_pick_color((int)SendMessageW(st->cmb_col, CB_GETCURSEL, 0, 0));
        st->draft.stroke_width = st->src->width / 250 + 3;
        st->draft.shadow = dlg_chk_is_checked(st->chk_shadow);
        GetWindowTextW(st->ed_text, st->draft.text, 128);
        st->draft.x1 = st->draft.x2 = ip.x;
        st->draft.y1 = st->draft.y2 = ip.y;
        if (st->draft.tool == ANNOT_TEXT) {
            if (st->count < XIMAGE_MAX_ANNOTS) st->annots[st->count++] = st->draft;
            draw_rebuild_preview(st); InvalidateRect(hwnd, NULL, FALSE);
            return 0;
        }
        st->drawing = true; SetCapture(hwnd);
        return 0;
    }
    if (msg == WM_MOUSEMOVE && st && st->drawing) {
        POINT ip = draw_to_img(st, GET_X_LPARAM(lp), GET_Y_LPARAM(lp));
        st->draft.x2 = ip.x; st->draft.y2 = ip.y;
        if (st->draft.tool == ANNOT_FREEHAND) {
            st->draft.pts = (POINT *)realloc(st->draft.pts, sizeof(POINT) * (size_t)(st->draft.pt_count + 1));
            st->draft.pts[st->draft.pt_count++] = ip;
        }
        draw_rebuild_preview(st); InvalidateRect(hwnd, NULL, FALSE);
        return 0;
    }
    if (msg == WM_LBUTTONUP && st && st->drawing) {
        st->drawing = false; ReleaseCapture();
        if (st->count < XIMAGE_MAX_ANNOTS) st->annots[st->count++] = st->draft;
        else free(st->draft.pts);
        draw_rebuild_preview(st); InvalidateRect(hwnd, NULL, FALSE);
        return 0;
    }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 301 && st->count > 0) { free(st->annots[--st->count].pts); draw_rebuild_preview(st); InvalidateRect(hwnd, NULL, FALSE); }
        else if (id == 302) { for (int i = 0; i < st->count; i++) free(st->annots[i].pts); st->count = 0; draw_rebuild_preview(st); InvalidateRect(hwnd, NULL, FALSE); }
        else if (id == IDOK) { st->result = xedit_render_annotations(st->src, st->annots, st->count); DestroyWindow(hwnd); }
        else if (id == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

XImage *xui_dlg_draw(HWND owner, const XImage *src) {
    register_dlg_class(L"xImgDrawDlg", draw_proc);
    HWND dlg = create_modal_window(owner, L"xImgDrawDlg", L"Draw Board - Annotate Image",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   960, 640, 710, 360, true);
    DrawBoardState st; memset(&st, 0, sizeof(st)); st.src = src;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    RECT rc; GetClientRect(dlg, &rc);
    st.cmb_tool = add_cmb(dlg, 201, 10, 8, 120, 200);
    const wchar_t *tn[] = { L"Arrow", L"Line", L"Rectangle", L"Oval", L"Highlight", L"Text", L"Callout", L"Freehand" };
    for (int i = 0; i < 8; i++) SendMessageW(st.cmb_tool, CB_ADDSTRING, 0, (LPARAM)tn[i]);
    SendMessageW(st.cmb_tool, CB_SETCURSEL, 0, 0);

    st.cmb_col = add_cmb(dlg, 202, 138, 8, 95, 180);
    const wchar_t *cn[] = { L"Red", L"Yellow", L"Blue", L"Green", L"White", L"Black" };
    for (int i = 0; i < 6; i++) SendMessageW(st.cmb_col, CB_ADDSTRING, 0, (LPARAM)cn[i]);
    SendMessageW(st.cmb_col, CB_SETCURSEL, 0, 0);

    add_lbl(dlg, L"Text:", 244, 11, 36, 20);
    st.ed_text = add_edit(dlg, L"Annotation", 203, 282, 8, 170, 24, 0);
    st.chk_shadow = add_chk(dlg, L"Shadow", 204, 464, 9, 82, 22, true);
    add_btn(dlg, L"Undo", 301, 554, 7, 65, 26);
    add_btn(dlg, L"Clear", 302, 626, 7, 65, 26);

    add_btn(dlg, L"Apply Annotations", IDOK, rc.right - 230, rc.bottom - 40, 130, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, rc.right - 92, rc.bottom - 40, 80, 28);
    run_modal(owner, dlg);
    for (int i = 0; i < st.count; i++) free(st.annots[i].pts);
    ximg_free(st.preview);
    return st.result;
}

/* ==================== 5. Adjust Colors / Lighting / Levels / Curves / Effects ==================== */

typedef struct {
    const XImage *full_src; XImage *prev_src; XImage *prev_out; XImage *result;
    int mode; /* 0=Lighting,1=Colors,2=Levels,3=Curves,4=Sharpen/Blur,5=SpecialFX */
    XSpecialEffect fx;
    HWND cmb_mode, cmb_fx, sl[6];
} AdjustState;

static XImage *adjust_apply_to(AdjustState *st, const XImage *in) {
    int v[6];
    for (int i = 0; i < 6; i++) v[i] = (int)SendMessageW(st->sl[i], TBM_GETPOS, 0, 0);

    switch (st->mode) {
        case 0: {
            XLightingOpts o = { v[0] - 100.0, v[1] - 100.0, v[2] - 100.0, v[3] - 100.0 };
            return xedit_lighting(in, &o);
        }
        case 1: {
            XColorOpts o; memset(&o, 0, sizeof(o));
            o.brightness = v[0] - 100.0; o.contrast = v[1] - 100.0;
            o.gamma = 0.2 + (v[2] / 100.0) * 1.6;
            o.red = v[3] - 100.0; o.green = v[4] - 100.0; o.blue = v[5] - 100.0;
            return xedit_colors(in, &o);
        }
        case 2: {
            XLevelsOpts o = { v[0], 0.2 + (v[1] / 100.0) * 1.6, v[2] < v[0] + 5 ? v[0] + 5 : v[2], v[3], v[4], 0 };
            return xedit_levels(in, &o);
        }
        case 3: {
            XCurvesOpts o;
            o.y[0] = v[0]; o.y[1] = v[1]; o.y[2] = v[2]; o.y[3] = v[3]; o.y[4] = v[4];
            return xedit_curves(in, &o);
        }
        case 4:
            return (v[1] > 100) ? xedit_blur(in, (v[1] - 100) / 10 + 1) : xedit_sharpen(in, v[0] / 40.0);
        default: {
            XSpecialFxOpts o = { st->fx, v[0] / 8 + 2, v[1] - 100, RGB(255,255,255), RGB(0,0,0) };
            return xedit_special_effect(in, &o);
        }
    }
}

static void adjust_reset_sliders(AdjustState *st) {
    for (int i = 0; i < 6; i++) SendMessageW(st->sl[i], TBM_SETRANGE, TRUE, MAKELONG(0, 200));
    if (st->mode == 2) {
        SendMessageW(st->sl[0], TBM_SETRANGE, TRUE, MAKELONG(0, 240)); SendMessageW(st->sl[0], TBM_SETPOS, TRUE, 0);
        SendMessageW(st->sl[1], TBM_SETPOS, TRUE, 50);
        SendMessageW(st->sl[2], TBM_SETRANGE, TRUE, MAKELONG(15, 255)); SendMessageW(st->sl[2], TBM_SETPOS, TRUE, 255);
        SendMessageW(st->sl[3], TBM_SETRANGE, TRUE, MAKELONG(0, 255)); SendMessageW(st->sl[3], TBM_SETPOS, TRUE, 0);
        SendMessageW(st->sl[4], TBM_SETRANGE, TRUE, MAKELONG(0, 255)); SendMessageW(st->sl[4], TBM_SETPOS, TRUE, 255);
        SendMessageW(st->sl[5], TBM_SETPOS, TRUE, 100);
    } else if (st->mode == 3) {
        int defs[5] = { 0, 64, 128, 192, 255 };
        for (int i = 0; i < 5; i++) {
            SendMessageW(st->sl[i], TBM_SETRANGE, TRUE, MAKELONG(0, 255));
            SendMessageW(st->sl[i], TBM_SETPOS, TRUE, defs[i]);
        }
    } else if (st->mode == 1) {
        for (int i = 0; i < 6; i++) SendMessageW(st->sl[i], TBM_SETPOS, TRUE, i == 2 ? 50 : 100);
    } else if (st->mode == 5) {
        SendMessageW(st->sl[0], TBM_SETPOS, TRUE, 64);
        SendMessageW(st->sl[1], TBM_SETPOS, TRUE, 140);
    } else {
        for (int i = 0; i < 6; i++) SendMessageW(st->sl[i], TBM_SETPOS, TRUE, 100);
    }
}

static LRESULT CALLBACK adjust_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    AdjustState *st = (AdjustState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        FillRect(mem, &rc, g_theme.br_win_bg);

        /* Side-by-side Original vs Live Preview */
        int px = 312, pw = (rc.right - 332) / 2, ph = rc.bottom - 76;
        if (pw < 40) pw = 40;
        if (ph < 40) ph = 40;
        const XImage *imgs[2] = { st->prev_src, st->prev_out ? st->prev_out : st->prev_src };
        const wchar_t *titles[2] = { L"Original", L"Live Preview" };
        for (int k = 0; k < 2; k++) {
            RECT box = { px + k * (pw + 8), 28, px + k * (pw + 8) + pw, 28 + ph };
            HBRUSH cbg = CreateSolidBrush(g_theme.canvas_bg); FillRect(mem, &box, cbg); DeleteObject(cbg);
            SetBkMode(mem, TRANSPARENT); SetTextColor(mem, g_theme.text_primary); SelectObject(mem, g_theme.font_bold);
            TextOutW(mem, box.left + 6, 8, titles[k], (int)wcslen(titles[k]));
            double sc = (double)pw / imgs[k]->width; if ((double)ph / imgs[k]->height < sc) sc = (double)ph / imgs[k]->height;
            int dw = (int)(imgs[k]->width * sc), dh = (int)(imgs[k]->height * sc);
            ximg_draw_to_hdc(mem, imgs[k], box.left + (pw - dw)/2, box.top + (ph - dh)/2, dw, dh, true);
        }

        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_HSCROLL && st) {
        ximg_free(st->prev_out);
        st->prev_out = adjust_apply_to(st, st->prev_src);
        InvalidateRect(hwnd, NULL, FALSE);
        return 0;
    }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 201 && HIWORD(wp) == CBN_SELCHANGE) {
            st->mode = (int)SendMessageW(st->cmb_mode, CB_GETCURSEL, 0, 0);
            adjust_reset_sliders(st);
            ximg_free(st->prev_out); st->prev_out = adjust_apply_to(st, st->prev_src);
            InvalidateRect(hwnd, NULL, FALSE);
        } else if (id == 202 && HIWORD(wp) == CBN_SELCHANGE) {
            st->fx = (XSpecialEffect)SendMessageW(st->cmb_fx, CB_GETCURSEL, 0, 0);
            ximg_free(st->prev_out); st->prev_out = adjust_apply_to(st, st->prev_src);
            InvalidateRect(hwnd, NULL, FALSE);
        } else if (id == 301) {
            adjust_reset_sliders(st);
            ximg_free(st->prev_out); st->prev_out = adjust_apply_to(st, st->prev_src);
            InvalidateRect(hwnd, NULL, FALSE);
        } else if (id == IDOK) {
            st->result = adjust_apply_to(st, st->full_src);
            DestroyWindow(hwnd);
        } else if (id == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

XImage *xui_dlg_adjust_effects(HWND owner, const XImage *src, int initial_tab, XSpecialEffect initial_fx) {
    register_dlg_class(L"xImgAdjustDlg", adjust_proc);
    HWND dlg = create_modal_window(owner, L"xImgAdjustDlg", L"Adjustments & Special Effects",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   1040, 580, 640, 544, true);
    AdjustState st; memset(&st, 0, sizeof(st));
    st.full_src = src; st.mode = initial_tab; st.fx = initial_fx;
    st.prev_src = (src->width > 480 || src->height > 480)
        ? xedit_resize(src, src->width > src->height ? 480 : (int)(480.0 * src->width / src->height),
                       src->height >= src->width ? 480 : (int)(480.0 * src->height / src->width), RESAMPLE_BILINEAR)
        : ximg_clone(src);
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    add_lbl(dlg, L"Adjustment Mode:", 12, 10, 286, 20);
    st.cmb_mode = add_cmb(dlg, 201, 12, 32, 286, 200);
    const wchar_t *mn[] = { L"Lighting (Shadows/Highlights)", L"Colors (Bright/Contrast/Gamma/RGB)", L"Levels (Black/Mid/White)", L"Curves (5-Point Tone)", L"Sharpen / Gaussian Blur", L"Special Effects (6 Effects)" };
    for (int i = 0; i < 6; i++) SendMessageW(st.cmb_mode, CB_ADDSTRING, 0, (LPARAM)mn[i]);
    SendMessageW(st.cmb_mode, CB_SETCURSEL, initial_tab, 0);

    add_lbl(dlg, L"Special Effect:", 12, 66, 286, 20);
    st.cmb_fx = add_cmb(dlg, 202, 12, 88, 286, 200);
    const wchar_t *fn[] = { L"Drop Shadow", L"Framing / Mat Border", L"Bump Map (Relief)", L"Pencil Sketch", L"Oil Painting", L"Lens / Spherize" };
    for (int i = 0; i < 6; i++) SendMessageW(st.cmb_fx, CB_ADDSTRING, 0, (LPARAM)fn[i]);
    SendMessageW(st.cmb_fx, CB_SETCURSEL, (WPARAM)initial_fx, 0);

    const wchar_t *sl_lbls[6] = { L"Param 1 (Shadows / Bright / Black / Radius):", L"Param 2 (Highlights / Contrast / Gamma / Blur):",
                                  L"Param 3 (Contrast / Gamma / White / Mid):", L"Param 4 (Saturation / Red / OutBlk / Hi):",
                                  L"Param 5 (Green / OutWht / Whites):", L"Param 6 (Blue Channel):" };
    for (int i = 0; i < 6; i++) {
        add_lbl(dlg, sl_lbls[i], 12, 128 + i * 62, 290, 20);
        st.sl[i] = add_slider(dlg, 400 + i, 12, 148 + i * 62, 286, 28, 0, 200, 100);
    }
    adjust_reset_sliders(&st);
    st.prev_out = adjust_apply_to(&st, st.prev_src);

    RECT rc; GetClientRect(dlg, &rc);
    add_btn(dlg, L"Reset", 301, 12, rc.bottom - 40, 80, 28);
    add_btn(dlg, L"Apply Changes", IDOK, rc.right - 220, rc.bottom - 40, 120, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, rc.right - 92, rc.bottom - 40, 80, 28);
    run_modal(owner, dlg);
    ximg_free(st.prev_src); ximg_free(st.prev_out);
    return st.result;
}

/* ==================== 6. Save As Side-by-Side Quality Comparison ==================== */

typedef struct {
    const XImage *src; const wchar_t *src_path; wchar_t *out_saved; bool ok;
    HWND cmb_fmt, sl_qual, lbl_size;
    uint8_t *encoded; size_t encoded_sz;
    XImage *comp_prev;
} SaveAsState;

static void saveas_recompute(SaveAsState *st) {
    free(st->encoded); st->encoded = NULL; st->encoded_sz = 0;
    ximg_free(st->comp_prev); st->comp_prev = NULL;

    const wchar_t *exts[] = { L".jpg", L".png", L".bmp", L".tif", L".gif", L".tga", L".pdf" };
    int fi = (int)SendMessageW(st->cmb_fmt, CB_GETCURSEL, 0, 0);
    if (fi < 0 || fi >= 7) fi = 0;
    int q = (int)SendMessageW(st->sl_qual, TBM_GETPOS, 0, 0);

    st->encoded = ximg_encode_memory(st->src, exts[fi], q, &st->encoded_sz);
    wchar_t buf[128];
    _snwprintf_s(buf, 128, _TRUNCATE, L"Quality: %d%%   |   Estimated Output Size: %.1f KB (%zu bytes)",
                 q, st->encoded_sz / 1024.0, st->encoded_sz);
    if (fi == 5 || fi == 6) wcscpy_s(buf, 128, L"Size estimate unavailable for this format");
    SetWindowTextW(st->lbl_size, buf);

    if (st->encoded && st->encoded_sz > 0 && fi != 6) {
        wchar_t tmp[MAX_PATH], tf[MAX_PATH];
        GetTempPathW(MAX_PATH, tmp);
        if (!GetTempFileNameW(tmp, L"xqp", 0, tf)) return;
        FILE *f = _wfopen(tf, L"wb");
        if (f) { fwrite(st->encoded, 1, st->encoded_sz, f); fclose(f); st->comp_prev = ximg_load(tf, 0, false); }
        DeleteFileW(tf);
    }
}

static LRESULT CALLBACK saveas_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    SaveAsState *st = (SaveAsState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        FillRect(mem, &rc, g_theme.br_win_bg);
        int pw = (rc.right - 36) / 2, ph = rc.bottom - 110;
        const XImage *imgs[2] = { st->src, st->comp_prev ? st->comp_prev : st->src };
        for (int k = 0; k < 2; k++) {
            RECT box = { 12 + k * (pw + 12), 52, 12 + k * (pw + 12) + pw, 52 + ph };
            HBRUSH cbg = CreateSolidBrush(g_theme.canvas_bg); FillRect(mem, &box, cbg); DeleteObject(cbg);
            double sc = (double)pw / imgs[k]->width; if ((double)ph / imgs[k]->height < sc) sc = (double)ph / imgs[k]->height;
            int dw = (int)(imgs[k]->width * sc), dh = (int)(imgs[k]->height * sc);
            ximg_draw_to_hdc(mem, imgs[k], box.left + (pw - dw)/2, box.top + (ph - dh)/2, dw, dh, true);
        }
        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_HSCROLL && st) { saveas_recompute(st); InvalidateRect(hwnd, NULL, FALSE); return 0; }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 201 && HIWORD(wp) == CBN_SELCHANGE) { saveas_recompute(st); InvalidateRect(hwnd, NULL, FALSE); }
        else if (id == IDOK) {
            const wchar_t *exts[] = { L"jpg", L"png", L"bmp", L"tif", L"gif", L"tga", L"pdf" };
            int fi = (int)SendMessageW(st->cmb_fmt, CB_GETCURSEL, 0, 0);
            wchar_t out[MAX_PATH] = {0};
            if (st->src_path && st->src_path[0]) {
                wcscpy_s(out, MAX_PATH, PathFindFileNameW(st->src_path));
                PathRemoveExtensionW(out);
            } else wcscpy_s(out, MAX_PATH, L"image");
            wcscat_s(out, MAX_PATH, L"."); wcscat_s(out, MAX_PATH, exts[fi >= 0 && fi < 7 ? fi : 0]);
            OPENFILENAMEW ofn; memset(&ofn, 0, sizeof(ofn));
            ofn.lStructSize = sizeof(ofn); ofn.hwndOwner = hwnd;
            ofn.lpstrFilter = L"All Supported\0*.*\0"; ofn.lpstrFile = out; ofn.nMaxFile = MAX_PATH;
            ofn.lpstrDefExt = exts[fi >= 0 && fi < 7 ? fi : 0];
            ofn.Flags = OFN_OVERWRITEPROMPT | OFN_PATHMUSTEXIST;
            if (GetSaveFileNameW(&ofn)) {
                int q = (int)SendMessageW(st->sl_qual, TBM_GETPOS, 0, 0);
                if (ximg_save(st->src, out, q)) {
                    if (st->out_saved) wcscpy_s(st->out_saved, MAX_PATH, out);
                    st->ok = true;
                    DestroyWindow(hwnd);
                } else {
                    xui_msgbox(hwnd, L"Could not save this file. Choose a new name and a supported format. Multi-page originals are protected.", L"Save As", MB_OK | MB_ICONWARNING);
                }
            }
        } else if (id == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

bool xui_dlg_save_as_compare(HWND owner, const XImage *src, const wchar_t *src_path, wchar_t *out_saved_path) {
    register_dlg_class(L"xImgSaveAsDlg", saveas_proc);
    HWND dlg = create_modal_window(owner, L"xImgSaveAsDlg", L"Save As - Quality & File Size Compare",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   944, 580, 640, 360, true);
    SaveAsState st; memset(&st, 0, sizeof(st)); st.src = src; st.src_path = src_path; st.out_saved = out_saved_path;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    RECT rc; GetClientRect(dlg, &rc);
    add_lbl(dlg, L"Format:", 12, 14, 52, 20);
    st.cmb_fmt = add_cmb(dlg, 201, 68, 11, 80, 200);
    const wchar_t *fmts[] = { L"JPG", L"PNG", L"BMP", L"TIFF", L"GIF", L"TGA", L"PDF" };
    for (int i = 0; i < 7; i++) SendMessageW(st.cmb_fmt, CB_ADDSTRING, 0, (LPARAM)fmts[i]);
    SendMessageW(st.cmb_fmt, CB_SETCURSEL, 0, 0);

    add_lbl(dlg, L"Quality:", 162, 14, 52, 20);
    st.sl_qual = add_slider(dlg, 202, 218, 11, 160, 26, 5, 100, g_settings.default_jpeg_quality);
    int sz_w = rc.right - 402;
    if (sz_w < 180) sz_w = 180;
    st.lbl_size = add_lbl(dlg, L"Calculating...", 390, 14, sz_w, 20);

    add_btn(dlg, L"Save File...", IDOK, rc.right - 205, rc.bottom - 40, 105, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, rc.right - 92, rc.bottom - 40, 80, 28);
    saveas_recompute(&st);
    run_modal(owner, dlg);
    free(st.encoded); ximg_free(st.comp_prev);
    return st.ok;
}

/* ==================== 7. Compare Side-by-Side (up to 4 images) ==================== */

typedef struct { HWND canvases[4]; HWND labels[4]; HWND del_btns[4]; int count; HWND chk_sync; bool syncing; const wchar_t *paths[4]; } CompareState;

static void compare_layout(HWND hwnd, CompareState *st) {
    if (!st || st->count <= 0) return;
    RECT rc; GetClientRect(hwnd, &rc);
    int cols = st->count <= 1 ? 1 : 2, rows = st->count <= 2 ? 1 : 2;
    int cw = (rc.right - 16) / cols;
    int ch = (rc.bottom - 52) / rows;
    if (cw < 120) cw = 120;
    if (ch < 80) ch = 80;
    for (int i = 0; i < st->count; i++) {
        int c = i % cols, r = i / cols;
        int px = 8 + c * cw, py = 44 + r * ch;
        int lw = cw - 88;
        if (lw < 20) lw = 20;
        if (st->labels[i]) MoveWindow(st->labels[i], px + 4, py, lw, 20, TRUE);
        if (st->del_btns[i]) MoveWindow(st->del_btns[i], px + cw - 76, py - 2, 68, 22, TRUE);
        if (st->canvases[i]) MoveWindow(st->canvases[i], px + 4, py + 24, cw - 12, ch - 32, TRUE);
    }
}

static LRESULT CALLBACK compare_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    CompareState *st = (CompareState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_SIZE && st) {
        compare_layout(hwnd, st);
        return 0;
    }
    if (msg == WM_APP_VIEW_SYNC && st && !st->syncing && dlg_chk_is_checked(st->chk_sync)) {
        st->syncing = true;
        double z, ox, oy;
        xui_canvas_get_view((HWND)wp, &z, &ox, &oy);
        for (int i = 0; i < st->count; i++) {
            if (st->canvases[i] != (HWND)wp) xui_canvas_sync_view(st->canvases[i], z, ox, oy);
        }
        st->syncing = false;
        return 0;
    }
    if (msg == WM_KEYDOWN && wp == VK_ESCAPE) {
        DestroyWindow(hwnd);
        return 0;
    }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 301) for (int i = 0; i < st->count; i++) xui_canvas_fit(st->canvases[i]);
        else if (id == 302) for (int i = 0; i < st->count; i++) xui_canvas_actual_size(st->canvases[i]);
        else if (id == 303) for (int i = 0; i < st->count; i++) xui_canvas_zoom_step(st->canvases[i], 1.25);
        else if (id == 304) for (int i = 0; i < st->count; i++) xui_canvas_zoom_step(st->canvases[i], 0.8);
        else if (id >= 500 && id < 504) {
            int k = id - 500;
            if (k < st->count && xui_msgbox(hwnd, L"Delete this image?", L"Cull Image", MB_YESNO | MB_ICONWARNING) == IDYES) {
                if (!DeleteFileW(st->paths[k])) {
                    xui_msgbox(hwnd, L"Could not delete this image.", L"xImage", MB_OK | MB_ICONWARNING);
                    return 0;
                }
                xdb_remove(st->paths[k]);
                xui_canvas_set_image(st->canvases[k], NULL, true);
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_dlg_compare(HWND owner, const wchar_t **paths, int count) {
    if (count > 4) count = 4;
    register_dlg_class(L"xImgCompareDlg", compare_proc);
    HWND dlg = create_modal_window(owner, L"xImgCompareDlg",
                                   L"Compare Images Side-by-Side (Synchronized Zoom & Pan)",
                                   WS_OVERLAPPEDWINDOW, 0,
                                   1220, 720, 520, 360, true);
    CompareState st; memset(&st, 0, sizeof(st)); st.count = count;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    st.chk_sync = add_chk(dlg, L"Synchronize Zoom && Pan", 300, 12, 8, 180, 24, true);
    add_btn(dlg, L"Fit All", 301, 200, 7, 65, 26);
    add_btn(dlg, L"100% All", 302, 272, 7, 72, 26);
    add_btn(dlg, L"Zoom +", 303, 352, 7, 65, 26);
    add_btn(dlg, L"Zoom -", 304, 424, 7, 65, 26);

    HINSTANCE hi = GetModuleHandleW(NULL);

    for (int i = 0; i < count; i++) {
        st.paths[i] = paths[i];
        st.labels[i] = add_lbl(dlg, PathFindFileNameW(paths[i]), 0, 0, 100, 20);
        st.del_btns[i] = add_btn(dlg, L"Delete", 500 + i, 0, 0, 68, 22);
        st.canvases[i] = xui_canvas_create(dlg, hi, 600 + i);
    }
    compare_layout(dlg, &st);
    for (int i = 0; i < count; i++) {
        XImage *im = ximg_load(paths[i], 0, g_settings.auto_rotate_exif);
        if (im) { xui_canvas_set_image(st.canvases[i], im, true); ximg_free(im); }
    }
    run_modal(owner, dlg);
}

/* ==================== 8. Musical Slideshow (156 Transitions + MCI Audio) ==================== */

typedef struct {
    const wchar_t **paths; int count; int idx;
    XImage *prev_img; XImage *cur_img;
    HBITMAP frames[3];
    uint32_t *pixels[3];
    int frame_w, frame_h;
    ULONGLONG transition_start;
    int trans_id; bool random_trans; double progress;
    bool playing; bool paused;
    wchar_t music_path[MAX_PATH];
    HWND cmb_trans, chk_rand, ed_sec, ed_music;
} SlideState;

static void slide_stop_music(void) { mciSendStringW(L"close ximg_bgm", NULL, 0, NULL); }

static void slide_start_music(const wchar_t *path) {
    if (!path || !path[0]) return;
    slide_stop_music();
    wchar_t cmd[MAX_PATH + 64];
    _snwprintf_s(cmd, MAX_PATH + 64, _TRUNCATE, L"open \"%s\" alias ximg_bgm", path);
    if (mciSendStringW(cmd, NULL, 0, NULL) == 0) {
        mciSendStringW(L"play ximg_bgm repeat", NULL, 0, NULL);
    }
}

static void slide_free_frames(SlideState *st) {
    for (int i = 0; i < 3; i++) {
        if (st->frames[i]) DeleteObject(st->frames[i]);
        st->frames[i] = NULL;
        st->pixels[i] = NULL;
    }
}

static void slide_draw_fit(HDC dc, const XImage *img, int w, int h) {
    if (!img) return;
    double scale = fmin((double)w / img->width, (double)h / img->height);
    int dw = (int)fmax(1, img->width * scale), dh = (int)fmax(1, img->height * scale);
    ximg_draw_to_hdc(dc, img, (w-dw)/2, (h-dh)/2, dw, dh, true);
}

/* Fit both images once per transition, then reuse the three screen-sized buffers. */
static bool slide_prepare_frames(SlideState *st, HDC dc, int w, int h) {
    if (st->frames[2] && st->frame_w == w && st->frame_h == h) return true;
    slide_free_frames(st);
    BITMAPINFO bi = {0};
    bi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bi.bmiHeader.biWidth = w;
    bi.bmiHeader.biHeight = -h;
    bi.bmiHeader.biPlanes = 1;
    bi.bmiHeader.biBitCount = 32;
    for (int i = 0; i < 3; i++) {
        st->frames[i] = CreateDIBSection(dc, &bi, DIB_RGB_COLORS, (void **)&st->pixels[i], NULL, 0);
        if (!st->frames[i]) { slide_free_frames(st); return false; }
        if (i < 2) {
            HGDIOBJ prev = SelectObject(dc, st->frames[i]);
            PatBlt(dc, 0, 0, w, h, BLACKNESS);
            slide_draw_fit(dc, i ? st->cur_img : st->prev_img, w, h);
            SelectObject(dc, prev);
        }
    }
    GdiFlush();
    st->frame_w = w;
    st->frame_h = h;
    return true;
}

static void slide_advance(HWND hwnd, SlideState *st, int delta) {
    if (st->count <= 0) return;
    st->idx = (st->idx + delta + st->count) % st->count;
    slide_free_frames(st);
    ximg_free(st->prev_img);
    st->prev_img = st->cur_img;
    st->cur_img = ximg_load(st->paths[st->idx], 0, g_settings.auto_rotate_exif);
    st->trans_id = st->random_trans ? (rand() % xslide_get_transition_count()) : st->trans_id;
    st->progress = 0.0;
    st->transition_start = GetTickCount64();
    SetTimer(hwnd, 2, 25, NULL); /* 40fps transition timer */
    InvalidateRect(hwnd, NULL, FALSE);
}

static LRESULT CALLBACK slide_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    SlideState *st = (SlideState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if ((!st || !st->playing) && handle_common_theme_msg(msg, wp, lp, &cc)) return cc;

    if (msg == WM_PAINT && st && st->playing) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        int w = rc.right, h = rc.bottom;
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, w, h);
        HGDIOBJ ob = SelectObject(mem, bm);
        FillRect(mem, &rc, (HBRUSH)GetStockObject(BLACK_BRUSH));

        if (st->cur_img) {
            const XSlideshowTransition *tr = xslide_get_transition(st->trans_id);
            if (st->progress < 1.0 && slide_prepare_frames(st, mem, w, h)) {
                xslide_render(tr, st->pixels[0], st->pixels[1], st->pixels[2], w, h, st->progress);
                SelectObject(mem, st->frames[2]);
            } else {
                slide_draw_fit(mem, st->cur_img, w, h);
            }

            wchar_t cap[256];
            _snwprintf_s(cap, 256, _TRUNCATE, L"[%d/%d] %s  -  #%d %s  (Space: Pause, Esc: Stop)",
                         st->idx + 1, st->count, PathFindFileNameW(st->paths[st->idx]), tr->id, tr->name);
            SetBkColor(mem, RGB(0,0,0)); SetBkMode(mem, OPAQUE); SetTextColor(mem, RGB(255,255,255));
            SelectObject(mem, g_theme.font_ui);
            TextOutW(mem, 20, h - 34, cap, (int)wcslen(cap));
        }

        BitBlt(dc, 0, 0, w, h, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        if (st->frames[2]) GdiFlush();
        EndPaint(hwnd, &ps);
        return 0;
    }

    if (msg == WM_ERASEBKGND) {
        if (!st || !st->playing) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); }
        return 1;
    }

    if (msg == WM_TIMER && st && st->playing) {
        if (wp == 1 && !st->paused) slide_advance(hwnd, st, 1);
        else if (wp == 2) {
            st->progress = (GetTickCount64() - st->transition_start) / 425.0;
            if (st->progress >= 1.0) {
                st->progress = 1.0;
                KillTimer(hwnd, 2);
                slide_free_frames(st);
                ximg_free(st->prev_img);
                st->prev_img = NULL;
            }
            InvalidateRect(hwnd, NULL, FALSE);
        }
        return 0;
    }

    if (msg == WM_KEYDOWN && st && st->playing) {
        if (wp == VK_ESCAPE) { DestroyWindow(hwnd); return 0; }
        if (wp == VK_SPACE) { st->paused = !st->paused; return 0; }
        if (wp == VK_RIGHT) { slide_advance(hwnd, st, 1); return 0; }
        if (wp == VK_LEFT)  { slide_advance(hwnd, st, -1); return 0; }
    }

    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 301) {
            wchar_t mf[MAX_PATH] = {0};
            OPENFILENAMEW ofn; memset(&ofn, 0, sizeof(ofn));
            ofn.lStructSize = sizeof(ofn); ofn.hwndOwner = hwnd;
            ofn.lpstrFilter = L"Audio (MP3, WAV, WMA)\0*.mp3;*.wav;*.wma\0All Files\0*.*\0";
            ofn.lpstrFile = mf; ofn.nMaxFile = MAX_PATH; ofn.Flags = OFN_FILEMUSTEXIST;
            if (GetOpenFileNameW(&ofn)) { wcscpy_s(st->music_path, MAX_PATH, mf); SetWindowTextW(st->ed_music, mf); }
        } else if (id == IDOK) {
            st->trans_id = (int)SendMessageW(st->cmb_trans, CB_GETCURSEL, 0, 0);
            st->random_trans = dlg_chk_is_checked(st->chk_rand);
            wchar_t sb[32]; GetWindowTextW(st->ed_sec, sb, 32);
            int sec = _wtoi(sb); if (sec < 1) sec = 4;

            /* Hide setup controls & enter full-screen playback */
            HWND child = GetWindow(hwnd, GW_CHILD);
            while (child) { ShowWindow(child, SW_HIDE); child = GetWindow(child, GW_HWNDNEXT); }
            SetWindowLongW(hwnd, GWL_STYLE, WS_POPUP | WS_VISIBLE);
            SetWindowPos(hwnd, HWND_TOPMOST, 0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN), SWP_FRAMECHANGED);

            st->playing = true; st->idx = -1;
            if (st->music_path[0]) slide_start_music(st->music_path);
            slide_advance(hwnd, st, 1);
            SetTimer(hwnd, 1, (UINT)(sec * 1000), NULL);
            SetFocus(hwnd);
        } else if (id == IDCANCEL) DestroyWindow(hwnd);
    }

    if (msg == WM_DESTROY && st) {
        KillTimer(hwnd, 1); KillTimer(hwnd, 2);
        slide_stop_music();
        slide_free_frames(st);
        ximg_free(st->prev_img); ximg_free(st->cur_img);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_dlg_slideshow(HWND owner, const wchar_t **paths, int count) {
    register_dlg_class(L"xImgSlideDlg", slide_proc);
    HWND dlg = create_modal_window(owner, L"xImgSlideDlg", L"Musical Slideshow (156 Transition Effects)",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   542, 240, 0, 0, false);
    SlideState st; memset(&st, 0, sizeof(st)); st.paths = paths; st.count = count;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    add_lbl(dlg, L"Transition Effect (156 available):", 16, 16, 260, 20);
    st.cmb_trans = add_cmb(dlg, 201, 16, 38, 510, 260);
    int tcnt = xslide_get_transition_count();
    for (int i = 0; i < tcnt; i++) {
        const XSlideshowTransition *t = xslide_get_transition(i);
        wchar_t label[128];
        _snwprintf_s(label, 128, _TRUNCATE, L"#%03d [%s] %s", t->id, t->category, t->name);
        SendMessageW(st.cmb_trans, CB_ADDSTRING, 0, (LPARAM)label);
    }
    SendMessageW(st.cmb_trans, CB_SETCURSEL, 0, 0);

    st.chk_rand = add_chk(dlg, L"Randomize across all 156 transitions", 202, 16, 74, 280, 22, true);
    add_lbl(dlg, L"Interval (sec):", 320, 76, 95, 20);
    st.ed_sec = add_edit(dlg, L"4", 203, 420, 73, 55, 24, ES_NUMBER);

    add_lbl(dlg, L"Background Music (MP3 / WMA / WAV):", 16, 114, 280, 20);
    st.ed_music = add_edit(dlg, L"", 204, 16, 138, 415, 24, 0);
    add_btn(dlg, L"Browse...", 301, 440, 137, 86, 26);

    add_btn(dlg, L"Start Slideshow", IDOK, 310, 192, 125, 30);
    add_btn(dlg, L"Cancel", IDCANCEL, 444, 192, 82, 30);
    run_modal(owner, dlg);
}

/* ==================== 9. Batch Convert & Rename ==================== */

typedef struct {
    const wchar_t **files; int count;
    HWND ed_out, cmb_fmt, ed_q, chk_res, ed_w, ed_h, cmb_alg, chk_gray, ed_wm;
    HWND ed_tmpl, ed_start, ed_srch, ed_repl, cmb_case;
} BatchDlgState;

static LRESULT CALLBACK batch_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    BatchDlgState *st = (BatchDlgState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == 301) { /* Convert */
            XBatchConvertOpts o; memset(&o, 0, sizeof(o));
            GetWindowTextW(st->ed_out, o.out_dir, MAX_PATH);
            const wchar_t *fmts[] = { L"jpg", L"png", L"bmp", L"tif", L"gif", L"tga", L"pdf" };
            int fi = (int)SendMessageW(st->cmb_fmt, CB_GETCURSEL, 0, 0);
            wcscpy_s(o.format, 16, fmts[fi >= 0 && fi < 7 ? fi : 0]);
            wchar_t b[32];
            GetWindowTextW(st->ed_q, b, 32); o.quality = _wtoi(b); if (o.quality < 10) o.quality = 90;
            o.overwrite = false;
            o.enable_resize = dlg_chk_is_checked(st->chk_res);
            GetWindowTextW(st->ed_w, b, 32); o.resize_w = _wtoi(b);
            GetWindowTextW(st->ed_h, b, 32); o.resize_h = _wtoi(b);
            o.keep_aspect = true;
            o.resample_alg = (XResampleAlg)SendMessageW(st->cmb_alg, CB_GETCURSEL, 0, 0);
            o.grayscale = dlg_chk_is_checked(st->chk_gray);
            GetWindowTextW(st->ed_wm, o.watermark_text, 128);
            o.enable_watermark = o.watermark_text[0] != 0;

            int failed = 0;
            int ok = xbatch_convert(st->files, st->count, &o, &failed);
            wchar_t msgb[128];
            _snwprintf_s(msgb, 128, _TRUNCATE, L"Batch Convert complete!\nSucceeded: %d\nSkipped existing files or failed: %d", ok, failed);
            xui_msgbox(hwnd, msgb, L"Batch Convert", MB_OK | MB_ICONINFORMATION);
        } else if (id == 302) { /* Rename */
            XBatchRenameOpts o; memset(&o, 0, sizeof(o));
            GetWindowTextW(st->ed_tmpl, o.tmpl, 128);
            wchar_t b[32]; GetWindowTextW(st->ed_start, b, 32); o.start_num = _wtoi(b);
            o.step = 1;
            GetWindowTextW(st->ed_srch, o.search, 64);
            GetWindowTextW(st->ed_repl, o.replace, 64);
            o.case_mode = (int)SendMessageW(st->cmb_case, CB_GETCURSEL, 0, 0);

            int failed = 0;
            int ok = xbatch_rename(st->files, st->count, &o, &failed);
            wchar_t msgb[128];
            _snwprintf_s(msgb, 128, _TRUNCATE, L"Batch Rename complete!\nRenamed: %d\nFailed: %d", ok, failed);
            xui_msgbox(hwnd, msgb, L"Batch Rename", MB_OK | MB_ICONINFORMATION);
            DestroyWindow(hwnd);
        } else if (id == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_dlg_batch(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir) {
    register_dlg_class(L"xImgBatchDlg", batch_proc);
    HWND dlg = create_modal_window(owner, L"xImgBatchDlg", L"Batch Convert & Batch Rename",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   604, 398, 0, 0, false);
    BatchDlgState st; memset(&st, 0, sizeof(st)); st.files = paths; st.count = count;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    wchar_t hdr[128], outd[MAX_PATH];
    _snwprintf_s(hdr, 128, _TRUNCATE, L"BATCH CONVERT (%d file(s) queued)", count);
    _snwprintf_s(outd, MAX_PATH, _TRUNCATE, L"%s\\Converted", default_dir);
    add_lbl(dlg, hdr, 16, 12, 400, 20);
    add_lbl(dlg, L"Output Dir:", 16, 38, 72, 20); st.ed_out = add_edit(dlg, outd, 201, 92, 35, 495, 24, 0);
    add_lbl(dlg, L"Format:", 16, 70, 55, 20); st.cmb_fmt = add_cmb(dlg, 202, 74, 67, 82, 200);
    const wchar_t *fmts[] = { L"JPG", L"PNG", L"BMP", L"TIFF", L"GIF", L"TGA", L"PDF" };
    for (int i = 0; i < 7; i++) SendMessageW(st.cmb_fmt, CB_ADDSTRING, 0, (LPARAM)fmts[i]);
    SendMessageW(st.cmb_fmt, CB_SETCURSEL, 0, 0);
    add_lbl(dlg, L"Quality:", 172, 70, 52, 20); st.ed_q = add_edit(dlg, L"90", 203, 226, 67, 50, 24, ES_NUMBER);
    st.chk_gray = add_chk(dlg, L"Grayscale", 204, 294, 68, 95, 22, false);

    st.chk_res = add_chk(dlg, L"Resize W/H:", 205, 16, 102, 104, 22, false);
    st.ed_w = add_edit(dlg, L"1920", 206, 124, 100, 62, 24, ES_NUMBER);
    st.ed_h = add_edit(dlg, L"1080", 207, 194, 100, 62, 24, ES_NUMBER);
    st.cmb_alg = add_cmb(dlg, 208, 266, 100, 195, 220);
    for (int i = 0; i < RESAMPLE_COUNT; i++) SendMessageW(st.cmb_alg, CB_ADDSTRING, 0, (LPARAM)xedit_resample_name((XResampleAlg)i));
    SendMessageW(st.cmb_alg, CB_SETCURSEL, 0, 0);

    add_lbl(dlg, L"Watermark:", 16, 136, 72, 20); st.ed_wm = add_edit(dlg, L"", 209, 92, 133, 300, 24, 0);
    add_btn(dlg, L"Convert All", 301, 465, 132, 122, 28);

    add_lbl(dlg, L"BATCH RENAME (Tokens: #### sequence, $N orig name, $Y $M $D date)", 16, 188, 560, 20);
    add_lbl(dlg, L"Template:", 16, 218, 70, 20); st.ed_tmpl = add_edit(dlg, L"Photo_$Y$M$D_####", 210, 92, 215, 240, 24, 0);
    add_lbl(dlg, L"Start #:", 348, 218, 52, 20); st.ed_start = add_edit(dlg, L"1", 211, 404, 215, 55, 24, ES_NUMBER);
    add_lbl(dlg, L"Search:", 16, 252, 70, 20); st.ed_srch = add_edit(dlg, L"", 212, 92, 249, 170, 24, 0);
    add_lbl(dlg, L"Replace:", 278, 252, 60, 20); st.ed_repl = add_edit(dlg, L"", 213, 342, 249, 170, 24, 0);
    add_lbl(dlg, L"Case:", 16, 286, 70, 20); st.cmb_case = add_cmb(dlg, 214, 92, 283, 150, 120);
    SendMessageW(st.cmb_case, CB_ADDSTRING, 0, (LPARAM)L"Keep Original");
    SendMessageW(st.cmb_case, CB_ADDSTRING, 0, (LPARAM)L"lowercase");
    SendMessageW(st.cmb_case, CB_ADDSTRING, 0, (LPARAM)L"UPPERCASE");
    SendMessageW(st.cmb_case, CB_SETCURSEL, 0, 0);
    add_btn(dlg, L"Rename All", 302, 465, 282, 122, 28);

    add_btn(dlg, L"Close", IDCANCEL, 505, 352, 82, 28);
    run_modal(owner, dlg);
}

/* ==================== 10. Contact Sheet, Montage, Print, Scanner, Email, EXIF ==================== */

void xui_dlg_contact_sheet(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir) {
    wchar_t out[MAX_PATH];
    _snwprintf_s(out, MAX_PATH, _TRUNCATE, L"%s\\ContactSheet.png", default_dir);
    OPENFILENAMEW ofn; memset(&ofn, 0, sizeof(ofn));
    ofn.lStructSize = sizeof(ofn); ofn.hwndOwner = owner;
    ofn.lpstrFilter = L"PNG Image\0*.png\0JPEG Image\0*.jpg\0Multi-Page PDF\0*.pdf\0";
    ofn.lpstrFile = out; ofn.nMaxFile = MAX_PATH; ofn.Flags = OFN_OVERWRITEPROMPT;
    if (!GetSaveFileNameW(&ofn)) return;

    XContactSheetOpts o; memset(&o, 0, sizeof(o));
    o.cols = 4; o.rows = 5; o.page_w = 1800; o.page_h = 2540; o.margin = 60; o.spacing = 28;
    o.bg_color = RGB(255,255,255); o.text_color = RGB(30,30,30);
    wcscpy_s(o.header, 128, L"xImage Contact Sheet");
    wcscpy_s(o.footer, 128, L"Created with xImage");
    o.show_names = true; o.show_dims = true; o.drop_shadow = true;

    if (xcreate_save_contact_sheet(paths, count, &o, out)) {
        xui_msgbox(owner, L"Contact sheet created successfully!", L"Contact Sheet", MB_OK | MB_ICONINFORMATION);
    } else {
        xui_msgbox(owner, L"Could not save every page. Check the output names and permissions.", L"Contact Sheet", MB_OK | MB_ICONWARNING);
    }
}

void xui_dlg_montage(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir) {
    XMontageOpts o; memset(&o, 0, sizeof(o));
    o.canvas_w = GetSystemMetrics(SM_CXSCREEN);
    o.canvas_h = GetSystemMetrics(SM_CYSCREEN);
    o.bg_color = RGB(27, 30, 38); o.frame_color = RGB(255, 255, 255);
    o.frame_width = 14; o.random_tilt = true; o.drop_shadow = true; o.seed = GetTickCount();

    XImage *montage = xcreate_montage(paths, count, &o);
    if (!montage) return;

    wchar_t out[MAX_PATH];
    _snwprintf_s(out, MAX_PATH, _TRUNCATE, L"%s\\xImage_Montage.png", default_dir);
    bool ok = ximg_save_ex(montage, out, 95, false);
    ximg_free(montage);
    if (!ok) {
        xui_msgbox(owner, L"Could not save the montage. Check whether xImage_Montage.png already exists.", L"Photo Montage", MB_OK | MB_ICONWARNING);
        return;
    }

    if (xui_msgbox(owner, L"Artistic photo montage saved to xImage_Montage.png!\n\nSet it as your Desktop Wallpaper now?",
                   L"Wallpaper Anywhere", MB_YESNO | MB_ICONQUESTION) == IDYES) {
        xcreate_set_wallpaper(out, 0);
    }
}

void xui_dlg_print(HWND owner, const wchar_t **paths, int count) {
    XPrintOpts o; memset(&o, 0, sizeof(o));
    o.cols = 1; o.rows = 1; o.margin_in = 0.5; o.fit_to_cell = true; o.print_filename = true;
    xprint_images(owner, paths, count, &o);
}

void xui_dlg_scanner(HWND owner, const wchar_t *default_dir) {
    XImage *pages[32]; int cnt = 0;
    while (cnt < 32) {
        XImage *pg = xscanner_acquire_page(owner);
        if (!pg) {
            if (cnt == 0) xui_msgbox(owner, L"No scanner acquired or scan cancelled.", L"Scanner (WIA)", MB_OK | MB_ICONINFORMATION);
            break;
        }
        pages[cnt++] = pg;
        if (xui_msgbox(owner, L"Page scanned! Scan another page into this batch?", L"Batch Scan", MB_YESNO | MB_ICONQUESTION) != IDYES) break;
    }
    if (cnt > 0) {
        wchar_t out[MAX_PATH];
        _snwprintf_s(out, MAX_PATH, _TRUNCATE, L"%s\\ScannedBatch.pdf", default_dir);
        OPENFILENAMEW ofn; memset(&ofn, 0, sizeof(ofn));
        ofn.lStructSize = sizeof(ofn); ofn.hwndOwner = owner;
        ofn.lpstrFilter = cnt > 1 ? L"PDF Document\0*.pdf\0" :
            L"PDF Document\0*.pdf\0PNG Image\0*.png\0JPEG Image\0*.jpg\0TIFF\0*.tif\0";
        ofn.lpstrFile = out; ofn.nMaxFile = MAX_PATH; ofn.Flags = OFN_OVERWRITEPROMPT;
        ofn.lpstrDefExt = L"pdf";
        while (GetSaveFileNameW(&ofn)) {
            bool pdf = !_wcsicmp(PathFindExtensionW(out), L".pdf");
            if (cnt > 1 && !pdf) {
                xui_msgbox(owner, L"Choose a PDF filename to save all pages.", L"Batch Scan", MB_OK | MB_ICONWARNING);
                continue;
            }
            if (pdf ? ximg_save_pdf_pages(pages, cnt, out, 90) : ximg_save(pages[0], out, 90)) break;
            xui_msgbox(owner, L"Save failed. Choose another destination.", L"Batch Scan", MB_OK | MB_ICONWARNING);
        }
        for (int i = 0; i < cnt; i++) ximg_free(pages[i]);
    }
}

void xui_dlg_email(HWND owner, const wchar_t **paths, int count) {
    wchar_t tmp[MAX_PATH], out_dir[MAX_PATH], first[MAX_PATH] = {0};
    GetTempPathW(MAX_PATH, tmp);
    _snwprintf_s(out_dir, MAX_PATH, _TRUNCATE, L"%sxImage_Email_%u", tmp, GetTickCount());
    int n = xcreate_export_email(paths, count, 1600, 82, out_dir, first);
    if (n > 0) {
        ShellExecuteW(NULL, L"open", L"mailto:?subject=Shared%20Photos", NULL, NULL, SW_SHOWNORMAL);
        wchar_t arg[MAX_PATH + 16];
        _snwprintf_s(arg, MAX_PATH + 16, _TRUNCATE, L"/select,\"%s\"", first);
        ShellExecuteW(NULL, L"open", L"explorer.exe", arg, NULL, SW_SHOWNORMAL);
    }
}

typedef struct { const wchar_t *path; HWND ed_com; } ExifDlgState;

static LRESULT CALLBACK exif_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    ExifDlgState *st = (ExifDlgState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_COMMAND && st) {
        if (LOWORD(wp) == IDOK) {
            wchar_t wcom[1024]; char u8[1024];
            GetWindowTextW(st->ed_com, wcom, 1024);
            WideCharToMultiByte(CP_UTF8, 0, wcom, -1, u8, 1024, NULL, NULL);
            if (xmeta_write_jpeg_comment_lossless(st->path, u8))
                xui_msgbox(hwnd, L"JPEG comment saved losslessly (zero recompression).", L"EXIF & Comment", MB_OK | MB_ICONINFORMATION);
            DestroyWindow(hwnd);
        } else if (LOWORD(wp) == IDCANCEL) DestroyWindow(hwnd);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_dlg_exif_comment(HWND owner, const wchar_t *file_path) {
    register_dlg_class(L"xImgExifDlg", exif_proc);
    HWND dlg = create_modal_window(owner, L"xImgExifDlg", L"EXIF Metadata & Lossless JPEG Comment",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   508, 352, 0, 0, false);
    ExifDlgState st = { file_path, NULL };
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    XMetadata m; xmeta_read(file_path, &m);
    wchar_t info[1024];
    _snwprintf_s(info, 1024, _TRUNCATE,
        L"File: %s\r\nFormat: %s  |  Dimensions: %d x %d  |  File Size: %lld bytes\r\n"
        L"Camera: %s %s\r\nDate Taken: %s\r\nExposure: %s   Aperture: %s   ISO: %s   Focal: %s",
        PathFindFileNameW(file_path), m.format, m.width, m.height, (long long)m.file_size,
        m.camera_make, m.camera_model, m.date_taken, m.exposure, m.fnumber, m.iso, m.focal_length);
    add_lbl(dlg, info, 16, 14, 476, 130);
    add_lbl(dlg, L"JPEG Comment (Lossless COM marker):", 16, 154, 360, 20);
    wchar_t wcom[1024] = {0}; MultiByteToWideChar(CP_UTF8, 0, m.jpeg_comment, -1, wcom, 1024);
    st.ed_com = add_edit(dlg, wcom, 101, 16, 178, 476, 110, ES_MULTILINE | ES_AUTOVSCROLL | ES_WANTRETURN);
    EnableWindow(st.ed_com, xmeta_is_jpeg(file_path));

    HWND okb = add_btn(dlg, L"Save Comment", IDOK, 290, 306, 110, 28);
    EnableWindow(okb, xmeta_is_jpeg(file_path));
    add_btn(dlg, L"Close", IDCANCEL, 410, 306, 82, 28);
    run_modal(owner, dlg);
}

/* ==================== 11. Comprehensive Settings Dialog ==================== */

static const int k_upd_freq_hours[] = { 0, 1, 6, 12, 24, 168, 720 };
static const wchar_t *k_upd_freq_labels[] = {
    L"Every Launch",
    L"Every Hour",
    L"Every 6 Hours",
    L"Every 12 Hours",
    L"Daily (Default)",
    L"Weekly",
    L"Monthly"
};
#define UPD_FREQ_PRESET_COUNT ((int)(sizeof(k_upd_freq_hours) / sizeof(k_upd_freq_hours[0])))

typedef struct {
    bool saved;
    XThemeMode prev_theme;
    int custom_upd_hours;
    bool has_custom_upd_hours;
    HWND cmb_theme, chk_upd, cmb_upd_freq, ed_owner, ed_repo, chk_port, chk_dual, chk_esc_exit;
    HWND cmb_wheel, chk_click, chk_rot, chk_smooth, chk_mag, ed_msz, ed_mzm, cmb_mshp;
    HWND ed_ext_exe;
} SetDlgState;

static void settings_retheme_dlg(HWND hwnd, SetDlgState *st) {
    xtheme_apply_window(hwnd);
    xtheme_style_control(st->cmb_theme, 1);
    xtheme_style_control(st->cmb_upd_freq, 1);
    xtheme_style_control(st->cmb_wheel, 1);
    xtheme_style_control(st->cmb_mshp, 1);
    xtheme_style_control(st->ed_owner, 0);
    xtheme_style_control(st->ed_repo, 0);
    xtheme_style_control(st->ed_msz, 0);
    xtheme_style_control(st->ed_mzm, 0);
    xtheme_style_control(st->ed_ext_exe, 0);
    RedrawWindow(hwnd, NULL, NULL, RDW_INVALIDATE | RDW_ALLCHILDREN | RDW_ERASE | RDW_UPDATENOW);
}

static LRESULT CALLBACK settings_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    SetDlgState *st = (SetDlgState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;
    if (msg == WM_ERASEBKGND) { RECT rc; GetClientRect(hwnd, &rc); FillRect((HDC)wp, &rc, g_theme.br_win_bg); return 1; }
    if (msg == WM_COMMAND && st) {
        if (LOWORD(wp) == 101 && HIWORD(wp) == CBN_SELCHANGE) {
            XThemeMode preview_mode = (XThemeMode)SendMessageW(st->cmb_theme, CB_GETCURSEL, 0, 0);
            xtheme_set_mode(preview_mode);
            settings_retheme_dlg(hwnd, st);
            return 0;
        }
        if (LOWORD(wp) == 102 && HIWORD(wp) == BN_CLICKED) {
            EnableWindow(st->cmb_upd_freq, dlg_chk_is_checked(st->chk_upd));
            return 0;
        }
        if (LOWORD(wp) == 116) {
            bool reg_ok = xsettings_register_file_assocs(NULL, NULL);
            if (!reg_ok) {
                xui_msgbox(hwnd, L"Could not register Windows file associations for xImage.", L"Default App", MB_OK | MB_ICONERROR);
            } else if (!xsettings_open_default_apps()) {
                xui_msgbox(hwnd,
                    L"xImage has been registered for image file types!\n\n"
                    L"You can now choose xImage under Explorer 'Open with' or Windows Settings -> Apps -> Default apps.",
                    L"Default App", MB_OK | MB_ICONINFORMATION);
            }
            return 0;
        }
        if (LOWORD(wp) == IDOK) {
            g_settings.theme_mode = (XThemeMode)SendMessageW(st->cmb_theme, CB_GETCURSEL, 0, 0);
            g_settings.auto_update_enabled = dlg_chk_is_checked(st->chk_upd);
            int fsel = (int)SendMessageW(st->cmb_upd_freq, CB_GETCURSEL, 0, 0);
            if (fsel >= 0 && fsel < UPD_FREQ_PRESET_COUNT) {
                g_settings.update_check_interval_hours = k_upd_freq_hours[fsel];
            } else if (st->has_custom_upd_hours && fsel == UPD_FREQ_PRESET_COUNT) {
                g_settings.update_check_interval_hours = st->custom_upd_hours;
            }
            GetWindowTextW(st->ed_owner, g_settings.github_owner, 64);
            GetWindowTextW(st->ed_repo, g_settings.github_repo, 64);
            g_settings.allow_dual_instances = dlg_chk_is_checked(st->chk_dual);
            g_settings.esc_to_exit = dlg_chk_is_checked(st->chk_esc_exit);
            g_settings.wheel_action = (XWheelAction)SendMessageW(st->cmb_wheel, CB_GETCURSEL, 0, 0);
            g_settings.single_click_actual_size = dlg_chk_is_checked(st->chk_click);
            g_settings.auto_rotate_exif = dlg_chk_is_checked(st->chk_rot);
            g_settings.smooth_scaling = dlg_chk_is_checked(st->chk_smooth);
            g_settings.magnifier_enabled = dlg_chk_is_checked(st->chk_mag);
            wchar_t b[32];
            GetWindowTextW(st->ed_msz, b, 32); g_settings.magnifier_size = _wtoi(b);
            GetWindowTextW(st->ed_mzm, b, 32); g_settings.magnifier_zoom = wcstod(b, NULL);
            g_settings.magnifier_shape = (XMagShape)SendMessageW(st->cmb_mshp, CB_GETCURSEL, 0, 0);

            GetWindowTextW(st->ed_ext_exe, g_settings.editors[0].exe_path, MAX_PATH);
            if (g_settings.editor_count == 0) g_settings.editor_count = 1;

            bool want_port = dlg_chk_is_checked(st->chk_port);
            if (want_port != g_settings.portable_mode) xsettings_set_portable(&g_settings, want_port, NULL);
            else xsettings_save(&g_settings, NULL);

            xtheme_set_mode(g_settings.theme_mode);
            st->saved = true;
            DestroyWindow(hwnd);
        } else if (LOWORD(wp) == IDCANCEL) {
            xtheme_set_mode(st->prev_theme);
            DestroyWindow(hwnd);
        }
    }
    if (msg == WM_CLOSE && st && !st->saved) {
        xtheme_set_mode(st->prev_theme);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

bool xui_dlg_settings(HWND owner) {
    register_dlg_class(L"xImgSetDlg", settings_proc);
    HWND dlg = create_modal_window(owner, L"xImgSetDlg", L"xImage Settings",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME,
                                   542, 586, 0, 0, false);
    SetDlgState st; memset(&st, 0, sizeof(st));
    st.prev_theme = g_settings.theme_mode;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    add_lbl(dlg, L"Theme Mode:", 16, 16, 120, 20);
    st.cmb_theme = add_cmb(dlg, 101, 145, 13, 240, 120);
    SendMessageW(st.cmb_theme, CB_ADDSTRING, 0, (LPARAM)L"Follow System (Default)");
    SendMessageW(st.cmb_theme, CB_ADDSTRING, 0, (LPARAM)L"Light Mode");
    SendMessageW(st.cmb_theme, CB_ADDSTRING, 0, (LPARAM)L"Dark Mode");
    SendMessageW(st.cmb_theme, CB_SETCURSEL, (WPARAM)g_settings.theme_mode, 0);

    st.chk_upd = add_chk(dlg, L"Enable Auto-Update from GitHub Releases", 102, 16, 50, 350, 22, g_settings.auto_update_enabled);
    add_lbl(dlg, L"Check Frequency:", 16, 80, 120, 20);
    st.cmb_upd_freq = add_cmb(dlg, 118, 145, 77, 240, 220);
    int matched_idx = -1;
    for (int i = 0; i < UPD_FREQ_PRESET_COUNT; i++) {
        SendMessageW(st.cmb_upd_freq, CB_ADDSTRING, 0, (LPARAM)k_upd_freq_labels[i]);
        if (k_upd_freq_hours[i] == g_settings.update_check_interval_hours) matched_idx = i;
    }
    if (matched_idx < 0 && g_settings.update_check_interval_hours > 0) {
        wchar_t custom_lbl[64];
        _snwprintf_s(custom_lbl, 64, _TRUNCATE, L"Every %d Hours (Custom)", g_settings.update_check_interval_hours);
        SendMessageW(st.cmb_upd_freq, CB_ADDSTRING, 0, (LPARAM)custom_lbl);
        st.has_custom_upd_hours = true;
        st.custom_upd_hours = g_settings.update_check_interval_hours;
        matched_idx = UPD_FREQ_PRESET_COUNT;
    }
    if (matched_idx < 0) matched_idx = 4; /* Daily (24h) */
    SendMessageW(st.cmb_upd_freq, CB_SETCURSEL, (WPARAM)matched_idx, 0);
    EnableWindow(st.cmb_upd_freq, g_settings.auto_update_enabled);

    add_lbl(dlg, L"GitHub Owner:", 16, 112, 95, 20); st.ed_owner = add_edit(dlg, g_settings.github_owner, 103, 115, 109, 140, 24, 0);
    add_lbl(dlg, L"Repo:", 270, 112, 45, 20); st.ed_repo = add_edit(dlg, g_settings.github_repo, 104, 320, 109, 150, 24, 0);

    st.chk_port = add_chk(dlg, L"Portable Mode (store settings && DB in app folder for USB)", 105, 16, 144, 460, 22, g_settings.portable_mode);
    st.chk_dual = add_chk(dlg, L"Allow Dual / Multiple Instances", 106, 16, 170, 300, 22, g_settings.allow_dual_instances);
    st.chk_esc_exit = add_chk(dlg, L"Press Esc key to exit xImage", 117, 16, 196, 300, 22, g_settings.esc_to_exit);

    add_lbl(dlg, L"Mouse Wheel Action:", 16, 232, 130, 20);
    st.cmb_wheel = add_cmb(dlg, 107, 155, 229, 210, 120);
    SendMessageW(st.cmb_wheel, CB_ADDSTRING, 0, (LPARAM)L"Zoom In / Out");
    SendMessageW(st.cmb_wheel, CB_ADDSTRING, 0, (LPARAM)L"Next / Previous Image");
    SendMessageW(st.cmb_wheel, CB_ADDSTRING, 0, (LPARAM)L"Scroll Vertically");
    SendMessageW(st.cmb_wheel, CB_SETCURSEL, (WPARAM)g_settings.wheel_action, 0);

    st.chk_click = add_chk(dlg, L"Single-click toggles Best Fit / Actual Size (100%)", 108, 16, 262, 380, 22, g_settings.single_click_actual_size);
    st.chk_rot = add_chk(dlg, L"Auto-rotate images by EXIF orientation", 109, 16, 286, 320, 22, g_settings.auto_rotate_exif);
    st.chk_smooth = add_chk(dlg, L"Smooth high-quality scaling", 110, 16, 310, 260, 22, g_settings.smooth_scaling);

    st.chk_mag = add_chk(dlg, L"Enable One-Click Magnifier (hold Left click)", 111, 16, 344, 360, 22, g_settings.magnifier_enabled);
    wchar_t ms[16], mz[16];
    _snwprintf_s(ms, 16, _TRUNCATE, L"%d", g_settings.magnifier_size);
    _snwprintf_s(mz, 16, _TRUNCATE, L"%.1f", g_settings.magnifier_zoom);
    add_lbl(dlg, L"Mag Size:", 16, 376, 65, 20); st.ed_msz = add_edit(dlg, ms, 112, 84, 373, 60, 24, ES_NUMBER);
    add_lbl(dlg, L"Zoom:", 158, 376, 45, 20); st.ed_mzm = add_edit(dlg, mz, 113, 208, 373, 55, 24, 0);
    st.cmb_mshp = add_cmb(dlg, 114, 280, 373, 110, 100);
    SendMessageW(st.cmb_mshp, CB_ADDSTRING, 0, (LPARAM)L"Square");
    SendMessageW(st.cmb_mshp, CB_ADDSTRING, 0, (LPARAM)L"Circle");
    SendMessageW(st.cmb_mshp, CB_SETCURSEL, (WPARAM)g_settings.magnifier_shape, 0);

    add_lbl(dlg, L"Primary External Editor (Hotkey E):", 16, 416, 250, 20);
    st.ed_ext_exe = add_edit(dlg, g_settings.editors[0].exe_path, 115, 16, 438, 510, 24, 0);

    add_lbl(dlg, L"Windows File Associations:", 16, 472, 190, 20);
    add_btn(dlg, L"Register && Set as Default App...", 116, 16, 494, 235, 28);

    add_btn(dlg, L"Save Settings", IDOK, 320, 540, 115, 28);
    add_btn(dlg, L"Cancel", IDCANCEL, 444, 540, 82, 28);
    run_modal(owner, dlg);
    return st.saved;
}

/* ==================== 11b. Update Available Notification Dialog ==================== */

typedef struct {
    wchar_t heading[160];
    wchar_t subline[160];
    HWND ed_notes;
    int footer_y;
    int action;
    int default_action;
} UpdateDlgState;

static void normalize_notes_crlf(const char *utf8, wchar_t *out, size_t cap) {
    if (!out || cap == 0) return;
    out[0] = 0;
    if (!utf8 || !utf8[0]) {
        wcscpy_s(out, cap, L"A new version of xImage is ready to download from GitHub Releases.");
        return;
    }
    wchar_t *raw = (wchar_t *)calloc(4096, sizeof(wchar_t));
    if (!raw) {
        wcscpy_s(out, cap, L"A new version of xImage is ready to download from GitHub Releases.");
        return;
    }
    MultiByteToWideChar(CP_UTF8, 0, utf8, -1, raw, 4096);
    size_t pos = 0;
    for (size_t i = 0; raw[i] && pos + 2 < cap; i++) {
        if (raw[i] == L'\r') {
            out[pos++] = L'\r';
            if (raw[i + 1] == L'\n') { out[pos++] = L'\n'; i++; }
            else out[pos++] = L'\n';
        } else if (raw[i] == L'\n') {
            out[pos++] = L'\r';
            out[pos++] = L'\n';
        } else {
            out[pos++] = raw[i];
        }
    }
    out[pos] = 0;
    free(raw);
    if (!out[0]) {
        wcscpy_s(out, cap, L"A new version of xImage is ready to download from GitHub Releases.");
    }
}

static LRESULT CALLBACK update_dlg_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    UpdateDlgState *st = (UpdateDlgState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (msg == WM_CTLCOLORSTATIC && st && st->ed_notes && (HWND)lp == st->ed_notes) {
        SetTextColor((HDC)wp, g_theme.text_primary);
        SetBkColor((HDC)wp, g_theme.input_bg);
        return (LRESULT)g_theme.br_input_bg;
    }
    LRESULT cc = 0;
    if (handle_common_theme_msg(msg, wp, lp, &cc)) return cc;

    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps;
        HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        FillRect(dc, &rc, g_theme.br_win_bg);

        /* Themed footer strip matching xui_msgbox */
        RECT foot = { 0, st->footer_y, rc.right, rc.bottom };
        FillRect(dc, &foot, g_theme.br_toolbar_bg);
        HPEN sep = CreatePen(PS_SOLID, 1, g_theme.border);
        HGDIOBJ osep = SelectObject(dc, sep);
        MoveToEx(dc, 0, st->footer_y, NULL);
        LineTo(dc, rc.right, st->footer_y);
        SelectObject(dc, osep);
        DeleteObject(sep);

        /* Accent icon badge with crisp upward arrow */
        HBRUSH bbr = CreateSolidBrush(g_theme.accent);
        HPEN bpn = CreatePen(PS_SOLID, 1, g_theme.accent);
        HGDIOBJ ob = SelectObject(dc, bbr), op = SelectObject(dc, bpn);
        Ellipse(dc, 16, 18, 50, 52);
        SelectObject(dc, op); SelectObject(dc, ob);
        DeleteObject(bbr); DeleteObject(bpn);

        HPEN ap = CreatePen(PS_SOLID, 2, RGB(255, 255, 255));
        HGDIOBJ oap = SelectObject(dc, ap);
        MoveToEx(dc, 33, 42, NULL); LineTo(dc, 33, 27);
        MoveToEx(dc, 27, 33, NULL); LineTo(dc, 33, 27); LineTo(dc, 39, 33);
        SelectObject(dc, oap);
        DeleteObject(ap);

        SetBkMode(dc, TRANSPARENT);
        SetTextColor(dc, g_theme.text_primary);
        HGDIOBJ of = SelectObject(dc, g_theme.font_bold);
        RECT hrc = { 62, 17, rc.right - 16, 36 };
        DrawTextW(dc, st->heading, -1, &hrc, DT_LEFT | DT_VCENTER | DT_SINGLELINE | DT_END_ELLIPSIS | DT_NOPREFIX);

        SetTextColor(dc, g_theme.text_secondary);
        SelectObject(dc, g_theme.font_small);
        RECT src_rc = { 62, 36, rc.right - 16, 54 };
        DrawTextW(dc, st->subline, -1, &src_rc, DT_LEFT | DT_VCENTER | DT_SINGLELINE | DT_END_ELLIPSIS | DT_NOPREFIX);
        SelectObject(dc, of);

        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_COMMAND && st) {
        int id = LOWORD(wp);
        if (id == IDOK) {
            st->action = st->default_action;
            DestroyWindow(hwnd);
            return 0;
        }
        if (id == 102) {
            st->action = XUPD_ACT_VIEW_PAGE;
            DestroyWindow(hwnd);
            return 0;
        }
        if (id == IDCANCEL) {
            st->action = XUPD_ACT_LATER;
            DestroyWindow(hwnd);
            return 0;
        }
    }
    if (msg == WM_CLOSE && st) {
        st->action = XUPD_ACT_LATER;
        DestroyWindow(hwnd);
        return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

int xui_dlg_update_available(HWND owner, const XUpdateRelease *rel) {
    if (!rel) return XUPD_ACT_LATER;
    register_dlg_class(L"xImgUpdateDlg", update_dlg_proc);

    DWORD style = WS_POPUP | WS_CAPTION | WS_SYSMENU;
    DWORD ex_style = WS_EX_DLGMODALFRAME;

    int client_w = 500;
    int footer_y = 290;
    int client_h = footer_y + 52;
    HWND dlg = create_modal_window(owner, L"xImgUpdateDlg", L"xImage Update Available",
                                   style, ex_style, client_w, client_h, 0, 0, false);
    if (!dlg) return XUPD_ACT_LATER;

    UpdateDlgState st;
    memset(&st, 0, sizeof(st));
    st.footer_y = footer_y;
    st.action = XUPD_ACT_LATER;

    wchar_t wtag[64] = {0};
    MultiByteToWideChar(CP_UTF8, 0, rel->tag_name[0] ? rel->tag_name : "new", -1, wtag, 64);
    _snwprintf_s(st.heading, 160, _TRUNCATE, L"A new version of xImage (%s) is available!", wtag);
    _snwprintf_s(st.subline, 160, _TRUNCATE, L"Installed: v%s   |   Latest: %s", XIMAGE_VERSION_STR, wtag);

    add_lbl(dlg, L"Release Notes:", 16, 68, 160, 20);
    wchar_t *wnotes = (wchar_t *)calloc(8192, sizeof(wchar_t));
    if (wnotes) normalize_notes_crlf(rel->notes, wnotes, 8192);
    st.ed_notes = CreateWindowExW(0, L"EDIT", wnotes ? wnotes : L"",
        WS_CHILD | WS_VISIBLE | WS_BORDER | WS_VSCROLL | WS_TABSTOP | ES_MULTILINE | ES_READONLY | ES_AUTOVSCROLL,
        16, 90, client_w - 32, 184, dlg, (HMENU)101, NULL, NULL);
    free(wnotes);
    SendMessageW(st.ed_notes, WM_SETFONT, (WPARAM)g_theme.font_ui, TRUE);
    xtheme_style_control(st.ed_notes, 0);

    bool has_asset = rel->asset_url[0] != 0;
    bool has_page = rel->html_url[0] != 0;
    HWND focus_btn = NULL;

    if (has_asset) {
        st.default_action = XUPD_ACT_DOWNLOAD;
        if (has_page) {
            add_btn(dlg, L"View on GitHub", 102, 16, footer_y + 11, 118, 30);
        }
        focus_btn = add_btn(dlg, L"Download && Update", IDOK, client_w - 248, footer_y + 11, 142, 30);
        add_btn(dlg, L"Later", IDCANCEL, client_w - 98, footer_y + 11, 82, 30);
    } else if (has_page) {
        st.default_action = XUPD_ACT_VIEW_PAGE;
        focus_btn = add_btn(dlg, L"Open Release Page", 102, client_w - 248, footer_y + 11, 142, 30);
        add_btn(dlg, L"Later", IDCANCEL, client_w - 98, footer_y + 11, 82, 30);
    } else {
        st.default_action = XUPD_ACT_LATER;
        focus_btn = add_btn(dlg, L"OK", IDCANCEL, client_w - 98, footer_y + 11, 82, 30);
    }

    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);
    if (focus_btn) SetFocus(focus_btn);
    run_modal(owner, dlg);
    return st.action;
}

/* ==================== 12. Interactive Screen Capture Overlay ==================== */

typedef struct {
    const XImage *full; bool freehand; XImage *result;
    bool drag; POINT p1, p2;
    POINT *pts; int pt_cnt;
} CapState;

static LRESULT CALLBACK cap_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    CapState *st = (CapState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (msg == WM_ERASEBKGND) return 1;
    if (msg == WM_KEYDOWN && wp == VK_ESCAPE) { DestroyWindow(hwnd); return 0; }
    if (msg == WM_PAINT && st) {
        PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
        RECT rc; GetClientRect(hwnd, &rc);
        HDC mem = CreateCompatibleDC(dc); HBITMAP bm = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        HGDIOBJ ob = SelectObject(mem, bm);
        ximg_draw_to_hdc(mem, st->full, 0, 0, rc.right, rc.bottom, false);
        if (st->drag) {
            HPEN pen = CreatePen(PS_SOLID, 2, st->freehand ? RGB(255,80,40) : RGB(56,189,248));
            HGDIOBJ op = SelectObject(mem, pen), ob2 = SelectObject(mem, GetStockObject(HOLLOW_BRUSH));
            if (st->freehand && st->pt_cnt >= 2) Polyline(mem, st->pts, st->pt_cnt);
            else Rectangle(mem, st->p1.x, st->p1.y, st->p2.x, st->p2.y);
            SelectObject(mem, ob2); SelectObject(mem, op); DeleteObject(pen);
        }
        BitBlt(dc, 0, 0, rc.right, rc.bottom, mem, 0, 0, SRCCOPY);
        SelectObject(mem, ob); DeleteObject(bm); DeleteDC(mem);
        EndPaint(hwnd, &ps);
        return 0;
    }
    if (msg == WM_LBUTTONDOWN && st) {
        st->drag = true; SetCapture(hwnd);
        st->p1.x = st->p2.x = GET_X_LPARAM(lp); st->p1.y = st->p2.y = GET_Y_LPARAM(lp);
        if (st->freehand) {
            st->pt_cnt = 1; st->pts = (POINT *)realloc(st->pts, sizeof(POINT)); st->pts[0] = st->p1;
        }
        return 0;
    }
    if (msg == WM_MOUSEMOVE && st && st->drag) {
        st->p2.x = GET_X_LPARAM(lp); st->p2.y = GET_Y_LPARAM(lp);
        if (st->freehand) {
            st->pts = (POINT *)realloc(st->pts, sizeof(POINT) * (size_t)(st->pt_cnt + 1));
            st->pts[st->pt_cnt++] = st->p2;
        }
        InvalidateRect(hwnd, NULL, FALSE);
        return 0;
    }
    if (msg == WM_LBUTTONUP && st && st->drag) {
        st->drag = false; ReleaseCapture();
        if (st->freehand && st->pt_cnt >= 3) {
            st->result = xcapture_freehand_polygon(st->full, st->pts, st->pt_cnt);
        } else if (!st->freehand && abs(st->p2.x - st->p1.x) > 4 && abs(st->p2.y - st->p1.y) > 4) {
            int lx = st->p1.x < st->p2.x ? st->p1.x : st->p2.x;
            int ty = st->p1.y < st->p2.y ? st->p1.y : st->p2.y;
            st->result = xedit_crop(st->full, lx, ty, abs(st->p2.x - st->p1.x), abs(st->p2.y - st->p1.y));
        }
        DestroyWindow(hwnd);
        return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

XImage *xui_dlg_capture_overlay(HWND owner, const XImage *full_screen, bool freehand) {
    if (!full_screen) return NULL;
    register_dlg_class(L"xImgCapOverlay", cap_proc);
    int vx = GetSystemMetrics(SM_XVIRTUALSCREEN), vy = GetSystemMetrics(SM_YVIRTUALSCREEN);
    int vw = GetSystemMetrics(SM_CXVIRTUALSCREEN), vh = GetSystemMetrics(SM_CYVIRTUALSCREEN);
    HWND dlg = CreateWindowExW(WS_EX_TOPMOST, L"xImgCapOverlay", L"Capture", WS_POPUP | WS_VISIBLE, vx, vy, vw, vh, owner, NULL, NULL, NULL);
    CapState st; memset(&st, 0, sizeof(st)); st.full = full_screen; st.freehand = freehand;
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);
    SetCursor(LoadCursorW(NULL, IDC_CROSS));
    run_modal(owner, dlg);
    free(st.pts);
    return st.result;
}
