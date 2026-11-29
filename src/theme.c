#include "ximage.h"
#include <dwmapi.h>
#include <uxtheme.h>
#include <stdlib.h>
#include <string.h>

XTheme g_theme;
XEffectiveTheme g_effective_theme = EFF_THEME_LIGHT;

#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif

/* Standard Win32 UAH dark menu bar messages (Windows 10/11) */
#define WM_UAHDESTROYWINDOW    0x0090
#define WM_UAHDRAWMENU         0x0091
#define WM_UAHDRAWMENUITEM     0x0092
#define WM_UAHINITMENU         0x0093
#define WM_UAHMEASUREMENUITEM  0x0094
#define WM_UAHNCPAINTMENUPOPUP 0x0095

typedef union {
    struct {
        DWORD cx;
        DWORD cy;
    } rgsizeBar[2];
    struct {
        DWORD cx;
        DWORD cy;
    } rgsizePopup[4];
} UAHMENUITEMMETRICS;

typedef struct {
    DWORD rgcx[4];
} UAHMENUPOPUPMETRICS;

typedef struct {
    HMENU hmenu;
    HDC hdc;
    DWORD dwFlags;
} UAHMENU;

typedef struct {
    int iPosition;
    UAHMENUITEMMETRICS umim;
    UAHMENUPOPUPMETRICS umpm;
} UAHMENUITEM;

typedef struct {
    DRAWITEMSTRUCT dis;
    UAHMENU um;
    UAHMENUITEM umi;
} UAHDRAWMENUITEM;

typedef int (WINAPI *FnSetPreferredAppMode)(int appMode);
typedef void (WINAPI *FnFlushMenuThemes)(void);
typedef BOOL (WINAPI *FnAllowDarkModeForWindow)(HWND hwnd, BOOL allow);

static void apply_uxtheme_app_mode(XEffectiveTheme eff) {
    HMODULE hUx = GetModuleHandleW(L"uxtheme.dll");
    if (!hUx) hUx = LoadLibraryW(L"uxtheme.dll");
    if (!hUx) return;

    /* Ordinal 135: SetPreferredAppMode (2 = ForceDark, 3 = ForceLight) */
    FnSetPreferredAppMode fnSet = (FnSetPreferredAppMode)(void *)GetProcAddress(hUx, MAKEINTRESOURCEA(135));
    FnFlushMenuThemes fnFlush = (FnFlushMenuThemes)(void *)GetProcAddress(hUx, MAKEINTRESOURCEA(136));
    if (fnSet) fnSet(eff == EFF_THEME_DARK ? 2 : 3);
    if (fnFlush) fnFlush();
}

XEffectiveTheme xtheme_detect_windows_system(void) {
    HKEY hKey = NULL;
    DWORD val = 1;
    DWORD sz = sizeof(val);
    if (RegOpenKeyExW(HKEY_CURRENT_USER,
                      L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
                      0, KEY_READ, &hKey) == ERROR_SUCCESS) {
        if (RegQueryValueExW(hKey, L"AppsUseLightTheme", NULL, NULL, (LPBYTE)&val, &sz) == ERROR_SUCCESS) {
            RegCloseKey(hKey);
            return (val == 0) ? EFF_THEME_DARK : EFF_THEME_LIGHT;
        }
        RegCloseKey(hKey);
    }
    return EFF_THEME_LIGHT;
}

XEffectiveTheme xtheme_resolve(XThemeMode mode) {
    if (mode == THEME_LIGHT) return EFF_THEME_LIGHT;
    if (mode == THEME_DARK)  return EFF_THEME_DARK;
    return xtheme_detect_windows_system();
}

static void destroy_brushes(void) {
    if (g_theme.br_win_bg)       { DeleteObject(g_theme.br_win_bg);       g_theme.br_win_bg = NULL; }
    if (g_theme.br_surface_bg)   { DeleteObject(g_theme.br_surface_bg);   g_theme.br_surface_bg = NULL; }
    if (g_theme.br_panel_bg)     { DeleteObject(g_theme.br_panel_bg);     g_theme.br_panel_bg = NULL; }
    if (g_theme.br_toolbar_bg)   { DeleteObject(g_theme.br_toolbar_bg);   g_theme.br_toolbar_bg = NULL; }
    if (g_theme.br_input_bg)     { DeleteObject(g_theme.br_input_bg);     g_theme.br_input_bg = NULL; }
    if (g_theme.br_selection_bg) { DeleteObject(g_theme.br_selection_bg); g_theme.br_selection_bg = NULL; }
    if (g_theme.br_border)       { DeleteObject(g_theme.br_border);       g_theme.br_border = NULL; }
}

static void rebuild_palette(XEffectiveTheme eff) {
    destroy_brushes();
    g_effective_theme = eff;
    apply_uxtheme_app_mode(eff);

    if (eff == EFF_THEME_DARK) {
        g_theme.win_bg         = RGB(22, 25, 31);
        g_theme.surface_bg     = RGB(28, 32, 40);
        g_theme.panel_bg       = RGB(35, 40, 51);
        g_theme.canvas_bg      = RGB(17, 19, 24);
        g_theme.toolbar_bg     = RGB(27, 31, 39);
        g_theme.border         = RGB(54, 62, 76);
        g_theme.text_primary   = RGB(230, 237, 243);
        g_theme.text_secondary = RGB(154, 164, 178);
        g_theme.accent         = RGB(68, 147, 248);
        g_theme.selection_bg   = RGB(36, 59, 85);
        g_theme.hover_bg       = RGB(48, 56, 70);
        g_theme.input_bg       = RGB(20, 23, 29);
        g_theme.tag_badge      = RGB(245, 158, 11);
        g_theme.danger         = RGB(248, 81, 73);
    } else {
        g_theme.win_bg         = RGB(245, 246, 248);
        g_theme.surface_bg     = RGB(255, 255, 255);
        g_theme.panel_bg       = RGB(236, 239, 244);
        g_theme.canvas_bg      = RGB(228, 231, 236);
        g_theme.toolbar_bg     = RGB(249, 250, 251);
        g_theme.border         = RGB(204, 211, 219);
        g_theme.text_primary   = RGB(26, 31, 44);
        g_theme.text_secondary = RGB(87, 96, 106);
        g_theme.accent         = RGB(9, 105, 218);
        g_theme.selection_bg   = RGB(220, 235, 255);
        g_theme.hover_bg       = RGB(226, 232, 240);
        g_theme.input_bg       = RGB(255, 255, 255);
        g_theme.tag_badge      = RGB(217, 119, 6);
        g_theme.danger         = RGB(207, 34, 46);
    }

    g_theme.br_win_bg       = CreateSolidBrush(g_theme.win_bg);
    g_theme.br_surface_bg   = CreateSolidBrush(g_theme.surface_bg);
    g_theme.br_panel_bg     = CreateSolidBrush(g_theme.panel_bg);
    g_theme.br_toolbar_bg   = CreateSolidBrush(g_theme.toolbar_bg);
    g_theme.br_input_bg     = CreateSolidBrush(g_theme.input_bg);
    g_theme.br_selection_bg = CreateSolidBrush(g_theme.selection_bg);
    g_theme.br_border       = CreateSolidBrush(g_theme.border);

    if (!g_theme.font_ui) {
        g_theme.font_ui = CreateFontW(-13, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
            DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
        g_theme.font_bold = CreateFontW(-13, 0, 0, 0, FW_SEMIBOLD, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
            DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
        g_theme.font_small = CreateFontW(-12, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
            DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
    }
}

void xtheme_init(XThemeMode mode) {
    memset(&g_theme, 0, sizeof(g_theme));
    g_settings.theme_mode = mode;
    rebuild_palette(xtheme_resolve(mode));
}

void xtheme_set_mode(XThemeMode mode) {
    g_settings.theme_mode = mode;
    rebuild_palette(xtheme_resolve(mode));
}

void xtheme_refresh_system(void) {
    if (g_settings.theme_mode != THEME_SYSTEM) return;
    XEffectiveTheme eff = xtheme_detect_windows_system();
    if (eff != g_effective_theme) {
        rebuild_palette(eff);
    }
}

void xtheme_apply_window(HWND hwnd) {
    if (!hwnd) return;
    BOOL dark = (g_effective_theme == EFF_THEME_DARK) ? TRUE : FALSE;

    HMODULE hUx = GetModuleHandleW(L"uxtheme.dll");
    if (hUx) {
        FnAllowDarkModeForWindow fnAllow = (FnAllowDarkModeForWindow)(void *)GetProcAddress(hUx, MAKEINTRESOURCEA(133));
        if (fnAllow) fnAllow(hwnd, dark);
    }

    if (FAILED(DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE, &dark, sizeof(dark)))) {
        DwmSetWindowAttribute(hwnd, 19, &dark, sizeof(dark));
    }

    SetWindowPos(hwnd, NULL, 0, 0, 0, 0, SWP_NOMOVE | SWP_NOSIZE | SWP_NOZORDER | SWP_FRAMECHANGED);
    InvalidateRect(hwnd, NULL, TRUE);
}

void xtheme_style_control(HWND ctrl, int kind) {
    if (!ctrl) return;
    bool dark = (g_effective_theme == EFF_THEME_DARK);
    if (kind == 0) {
        SetWindowTheme(ctrl, dark ? L"DarkMode_Explorer" : L"Explorer", NULL);
    } else if (kind == 1) {
        SetWindowTheme(ctrl, dark ? L"DarkMode_CFD" : L"CFD", NULL);
    } else if (kind == 2) {
        /* Disable visual style override on CheckBox so WM_CTLCOLORSTATIC colors the label cleanly */
        SetWindowTheme(ctrl, L"", L"");
    }
    InvalidateRect(ctrl, NULL, TRUE);
}

static void draw_menubar_bottom_line(HWND hwnd) {
    MENUBARINFO mbi;
    memset(&mbi, 0, sizeof(mbi));
    mbi.cbSize = sizeof(mbi);
    if (!GetMenuBarInfo(hwnd, OBJID_MENU, 0, &mbi)) return;

    RECT wr;
    GetWindowRect(hwnd, &wr);
    RECT line = mbi.rcBar;
    OffsetRect(&line, -wr.left, -wr.top);
    line.top = line.bottom;
    line.bottom = line.top + 1;

    HDC hdc = GetWindowDC(hwnd);
    if (hdc) {
        FillRect(hdc, &line, g_theme.br_border);
        ReleaseDC(hwnd, hdc);
    }
}

bool xtheme_handle_menubar_msg(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp, LRESULT *out_res) {
    switch (msg) {
        case WM_UAHDRAWMENU: {
            UAHMENU *pUDM = (UAHMENU *)lp;
            MENUBARINFO mbi;
            memset(&mbi, 0, sizeof(mbi));
            mbi.cbSize = sizeof(mbi);
            if (pUDM && GetMenuBarInfo(hwnd, OBJID_MENU, 0, &mbi)) {
                RECT wr;
                GetWindowRect(hwnd, &wr);
                RECT rc = mbi.rcBar;
                OffsetRect(&rc, -wr.left, -wr.top);
                FillRect(pUDM->hdc, &rc, g_theme.br_toolbar_bg);
            }
            *out_res = 0;
            return true;
        }

        case WM_UAHDRAWMENUITEM: {
            UAHDRAWMENUITEM *pUDMI = (UAHDRAWMENUITEM *)lp;
            if (!pUDMI) { *out_res = 0; return true; }

            wchar_t text[128] = {0};
            MENUITEMINFOW mii;
            memset(&mii, 0, sizeof(mii));
            mii.cbSize = sizeof(mii);
            mii.fMask = MIIM_STRING;
            mii.dwTypeData = text;
            mii.cch = 127;
            GetMenuItemInfoW(pUDMI->um.hmenu, pUDMI->umi.iPosition, TRUE, &mii);

            UINT st = pUDMI->dis.itemState;
            HBRUSH bg = g_theme.br_toolbar_bg;
            if (st & (ODS_SELECTED | ODS_HOTLIGHT)) bg = g_theme.br_selection_bg;
            FillRect(pUDMI->um.hdc, &pUDMI->dis.rcItem, bg);

            COLORREF tc = (st & (ODS_INACTIVE | ODS_GRAYED | ODS_DISABLED)) ? g_theme.text_secondary : g_theme.text_primary;
            SetBkMode(pUDMI->um.hdc, TRANSPARENT);
            SetTextColor(pUDMI->um.hdc, tc);
            HGDIOBJ of = SelectObject(pUDMI->um.hdc, g_theme.font_ui);
            DWORD dt_flags = DT_CENTER | DT_VCENTER | DT_SINGLELINE;
            if (st & ODS_NOACCEL) dt_flags |= DT_HIDEPREFIX;
            DrawTextW(pUDMI->um.hdc, text, -1, &pUDMI->dis.rcItem, dt_flags);
            SelectObject(pUDMI->um.hdc, of);

            *out_res = 0;
            return true;
        }

        case WM_NCPAINT:
        case WM_NCACTIVATE: {
            *out_res = DefWindowProcW(hwnd, msg, wp, lp);
            draw_menubar_bottom_line(hwnd);
            return true;
        }
    }
    return false;
}

void xtheme_draw_button(const DRAWITEMSTRUCT *dis) {
    if (!dis || dis->CtlType != ODT_BUTTON) return;
    HDC dc = dis->hDC;
    RECT rc = dis->rcItem;
    bool pressed = (dis->itemState & ODS_SELECTED) != 0;
    bool disabled = (dis->itemState & ODS_DISABLED) != 0;
    bool focused = (dis->itemState & ODS_FOCUS) != 0;

    /* Check if this owner-drawn button is acting as a themed checkbox (GWLP_USERDATA == 1 or 2) */
    LONG_PTR chk_tag = GetWindowLongPtrW(dis->hwndItem, GWLP_USERDATA);
    if (chk_tag == 1 || chk_tag == 2) {
        bool is_checked = (chk_tag == 2);
        FillRect(dc, &rc, g_theme.br_win_bg);

        int by = rc.top + ((rc.bottom - rc.top) - 15) / 2;
        RECT box = { rc.left + 1, by, rc.left + 16, by + 15 };
        HBRUSH fb = CreateSolidBrush(is_checked ? g_theme.accent : g_theme.input_bg);
        HPEN bp = CreatePen(PS_SOLID, 1, is_checked ? g_theme.accent : g_theme.border);
        HGDIOBJ ob = SelectObject(dc, fb), op = SelectObject(dc, bp);
        RoundRect(dc, box.left, box.top, box.right, box.bottom, 4, 4);
        SelectObject(dc, op); SelectObject(dc, ob);
        DeleteObject(fb); DeleteObject(bp);

        if (is_checked) {
            HPEN cp = CreatePen(PS_SOLID, 2, RGB(255, 255, 255));
            HGDIOBJ ocp = SelectObject(dc, cp);
            MoveToEx(dc, box.left + 3, box.top + 7, NULL);
            LineTo(dc, box.left + 6, box.top + 11);
            LineTo(dc, box.left + 12, box.top + 4);
            SelectObject(dc, ocp);
            DeleteObject(cp);
        }

        wchar_t text[128] = {0};
        GetWindowTextW(dis->hwndItem, text, 128);
        SetBkMode(dc, TRANSPARENT);
        SetTextColor(dc, disabled ? g_theme.text_secondary : g_theme.text_primary);
        HGDIOBJ of = SelectObject(dc, g_theme.font_small);
        RECT tr = { box.right + 6, rc.top, rc.right, rc.bottom };
        DrawTextW(dc, text, -1, &tr, DT_LEFT | DT_VCENTER | DT_SINGLELINE);
        SelectObject(dc, of);
        return;
    }

    POINT pt;
    GetCursorPos(&pt);
    ScreenToClient(dis->hwndItem, &pt);
    bool hot = !disabled && PtInRect(&rc, pt);

    COLORREF fill = pressed ? g_theme.selection_bg : (hot ? g_theme.hover_bg : g_theme.panel_bg);
    COLORREF border = (pressed || hot || focused) ? g_theme.accent : g_theme.border;
    COLORREF txt = disabled ? g_theme.text_secondary : g_theme.text_primary;

    HBRUSH bg = CreateSolidBrush(g_theme.win_bg);
    FillRect(dc, &rc, bg);
    DeleteObject(bg);

    HBRUSH fb = CreateSolidBrush(fill);
    HPEN bp = CreatePen(PS_SOLID, 1, border);
    HGDIOBJ ob = SelectObject(dc, fb);
    HGDIOBJ op = SelectObject(dc, bp);
    RoundRect(dc, rc.left, rc.top, rc.right, rc.bottom, 6, 6);
    SelectObject(dc, op);
    SelectObject(dc, ob);
    DeleteObject(fb);
    DeleteObject(bp);

    wchar_t text[128] = {0};
    GetWindowTextW(dis->hwndItem, text, 128);
    SetBkMode(dc, TRANSPARENT);
    SetTextColor(dc, txt);
    HGDIOBJ of = SelectObject(dc, g_theme.font_small);
    DrawTextW(dc, text, -1, (LPRECT)&rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
    SelectObject(dc, of);
}

void xtheme_cleanup(void) {
    destroy_brushes();
    if (g_theme.font_ui)    { DeleteObject(g_theme.font_ui);    g_theme.font_ui = NULL; }
    if (g_theme.font_bold)  { DeleteObject(g_theme.font_bold);  g_theme.font_bold = NULL; }
    if (g_theme.font_small) { DeleteObject(g_theme.font_small); g_theme.font_small = NULL; }
}
