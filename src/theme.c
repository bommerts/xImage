#include "ximage.h"
#include <dwmapi.h>

XTheme g_theme;
XEffectiveTheme g_effective_theme = EFF_THEME_LIGHT;

#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif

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

    if (eff == EFF_THEME_DARK) {
        g_theme.win_bg         = RGB(22, 25, 31);
        g_theme.surface_bg     = RGB(30, 34, 43);
        g_theme.panel_bg       = RGB(35, 40, 51);
        g_theme.canvas_bg      = RGB(17, 19, 24);
        g_theme.toolbar_bg     = RGB(27, 31, 39);
        g_theme.border         = RGB(52, 59, 72);
        g_theme.text_primary   = RGB(230, 237, 243);
        g_theme.text_secondary = RGB(154, 164, 178);
        g_theme.accent         = RGB(68, 147, 248);
        g_theme.selection_bg   = RGB(36, 59, 85);
        g_theme.hover_bg       = RGB(43, 49, 62);
        g_theme.input_bg       = RGB(21, 24, 30);
        g_theme.tag_badge      = RGB(245, 158, 11);
        g_theme.danger         = RGB(248, 81, 73);
    } else {
        g_theme.win_bg         = RGB(245, 246, 248);
        g_theme.surface_bg     = RGB(255, 255, 255);
        g_theme.panel_bg       = RGB(236, 239, 244);
        g_theme.canvas_bg      = RGB(228, 231, 236);
        g_theme.toolbar_bg     = RGB(249, 250, 251);
        g_theme.border         = RGB(208, 215, 222);
        g_theme.text_primary   = RGB(26, 31, 44);
        g_theme.text_secondary = RGB(87, 96, 106);
        g_theme.accent         = RGB(9, 105, 218);
        g_theme.selection_bg   = RGB(220, 235, 255);
        g_theme.hover_bg       = RGB(234, 239, 245);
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
        g_theme.font_small = CreateFontW(-11, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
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
    if (FAILED(DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE, &dark, sizeof(dark)))) {
        DwmSetWindowAttribute(hwnd, 19, &dark, sizeof(dark));
    }
    InvalidateRect(hwnd, NULL, TRUE);
}

void xtheme_cleanup(void) {
    destroy_brushes();
    if (g_theme.font_ui)    { DeleteObject(g_theme.font_ui);    g_theme.font_ui = NULL; }
    if (g_theme.font_bold)  { DeleteObject(g_theme.font_bold);  g_theme.font_bold = NULL; }
    if (g_theme.font_small) { DeleteObject(g_theme.font_small); g_theme.font_small = NULL; }
}
