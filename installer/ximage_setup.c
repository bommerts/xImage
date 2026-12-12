#define COBJMACROS
#define CINTERFACE
#define UNICODE
#define _UNICODE
#define WIN32_LEAN_AND_MEAN
#define _CRT_SECURE_NO_WARNINGS

#include <windows.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <shellapi.h>
#include <dwmapi.h>
#include <objbase.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "../src/ximage_assoc.h"

#define SETUP_VERSION_STR   L"1.5.0"
#define IDI_APP_ICON        101
#define IDR_XIMAGE_PAYLOAD  500
#define SETUP_CLASS         L"xImageSetupWindowClass"

#ifndef DWMWA_USE_IMMERSIVE_DARK_MODE
#define DWMWA_USE_IMMERSIVE_DARK_MODE 20
#endif

enum {
    IDC_ED_DIR = 101,
    IDC_BTN_BROWSE,
    IDC_CHK_DESKTOP,
    IDC_CHK_STARTMENU,
    IDC_CHK_ASSOC,
    IDC_CHK_LAUNCH,
    IDC_BTN_INSTALL,
    IDC_BTN_CANCEL
};

typedef struct {
    bool dark;
    COLORREF bg, panel, input_bg, border, text, text_dim, accent, hover;
    HBRUSH br_bg, br_input;
    HFONT font_title, font_ui, font_bold;

    HWND ed_dir, chk_desktop, chk_start, chk_assoc, chk_launch, btn_install;
    bool opt_desktop, opt_start, opt_assoc, opt_launch;
    bool launch_after_exit;
    wchar_t launch_exe[MAX_PATH];
    wchar_t launch_dir[MAX_PATH];
} SetupUI;

static SetupUI g_ui;

static bool detect_system_dark(void) {
    HKEY hKey = NULL;
    DWORD val = 1, sz = sizeof(val);
    if (RegOpenKeyExW(HKEY_CURRENT_USER,
                      L"Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize",
                      0, KEY_READ, &hKey) == ERROR_SUCCESS) {
        RegQueryValueExW(hKey, L"AppsUseLightTheme", NULL, NULL, (LPBYTE)&val, &sz);
        RegCloseKey(hKey);
    }
    return val == 0;
}

static void init_ui_theme(void) {
    g_ui.dark = detect_system_dark();
    if (g_ui.dark) {
        g_ui.bg = RGB(22, 25, 31);
        g_ui.panel = RGB(35, 40, 51);
        g_ui.input_bg = RGB(20, 23, 29);
        g_ui.border = RGB(56, 64, 78);
        g_ui.text = RGB(230, 237, 243);
        g_ui.text_dim = RGB(154, 164, 178);
        g_ui.accent = RGB(68, 147, 248);
        g_ui.hover = RGB(48, 56, 70);
    } else {
        g_ui.bg = RGB(245, 246, 248);
        g_ui.panel = RGB(234, 238, 244);
        g_ui.input_bg = RGB(255, 255, 255);
        g_ui.border = RGB(204, 211, 219);
        g_ui.text = RGB(26, 31, 44);
        g_ui.text_dim = RGB(87, 96, 106);
        g_ui.accent = RGB(9, 105, 218);
        g_ui.hover = RGB(222, 229, 238);
    }
    g_ui.br_bg = CreateSolidBrush(g_ui.bg);
    g_ui.br_input = CreateSolidBrush(g_ui.input_bg);
    g_ui.font_title = CreateFontW(-22, 0, 0, 0, FW_BOLD, FALSE, FALSE, FALSE,
        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, L"Segoe UI");
    g_ui.font_ui = CreateFontW(-13, 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, L"Segoe UI");
    g_ui.font_bold = CreateFontW(-13, 0, 0, 0, FW_SEMIBOLD, FALSE, FALSE, FALSE,
        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, L"Segoe UI");
}

static void get_default_install_dir(wchar_t *out, size_t cap) {
    wchar_t local_app[MAX_PATH];
    if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_LOCAL_APPDATA, NULL, 0, local_app))) {
        _snwprintf_s(out, cap, _TRUNCATE, L"%s\\Programs\\xImage", local_app);
    } else {
        wcscpy_s(out, cap, L"C:\\Program Files\\xImage");
    }
}

static void ensure_dir_recursive(const wchar_t *path) {
    wchar_t tmp[MAX_PATH];
    wcscpy_s(tmp, MAX_PATH, path);
    for (wchar_t *p = tmp + 3; *p; p++) {
        if (*p == L'\\' || *p == L'/') {
            wchar_t ch = *p;
            *p = 0;
            CreateDirectoryW(tmp, NULL);
            *p = ch;
        }
    }
    CreateDirectoryW(tmp, NULL);
}

static void write_reg_sz(HKEY key, const wchar_t *name, const wchar_t *val) {
    RegSetValueExW(key, name, 0, REG_SZ, (const BYTE *)val, (DWORD)((wcslen(val) + 1) * sizeof(wchar_t)));
}

static bool extract_payload_exe(const wchar_t *dest_exe) {
    HRSRC hRes = FindResourceW(NULL, MAKEINTRESOURCEW(IDR_XIMAGE_PAYLOAD), RT_RCDATA);
    if (!hRes) return false;
    HGLOBAL hMem = LoadResource(NULL, hRes);
    if (!hMem) return false;
    DWORD sz = SizeofResource(NULL, hRes);
    const void *data = LockResource(hMem);
    if (!data || sz == 0) return false;

    wchar_t dir[MAX_PATH], tmp[MAX_PATH];
    wcscpy_s(dir, MAX_PATH, dest_exe);
    if (!PathRemoveFileSpecW(dir) || !GetTempFileNameW(dir, L"xim", 0, tmp)) return false;
    FILE *f = _wfopen(tmp, L"wb");
    bool ok = f && fwrite(data, 1, sz, f) == sz;
    if (f && fclose(f)) ok = false;
    if (ok && MoveFileExW(tmp, dest_exe, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH)) return true;
    DeleteFileW(tmp);
    return false;
}

static bool perform_install(const wchar_t *install_dir, bool mk_desktop, bool mk_start, bool reg_assoc,
                            wchar_t *out_exe, size_t out_exe_cap, wchar_t *err_buf, size_t err_cap) {
    ensure_dir_recursive(install_dir);

    wchar_t exe_dest[MAX_PATH], uninst_dest[MAX_PATH], self_path[MAX_PATH];
    _snwprintf_s(exe_dest, MAX_PATH, _TRUNCATE, L"%s\\xImage.exe", install_dir);
    _snwprintf_s(uninst_dest, MAX_PATH, _TRUNCATE, L"%s\\xImage-Uninstall.exe", install_dir);
    GetModuleFileNameW(NULL, self_path, MAX_PATH);

    if (!extract_payload_exe(exe_dest)) {
        _snwprintf_s(err_buf, err_cap, _TRUNCATE,
            L"Could not write %s.\nMake sure xImage is closed and you have write permission to the selected folder.", exe_dest);
        return false;
    }

    if (_wcsicmp(self_path, uninst_dest) != 0) {
        if (!CopyFileW(self_path, uninst_dest, FALSE)) {
            wcscpy_s(err_buf, err_cap, L"Could not write the uninstaller.");
            return false;
        }
    }

    /* Desktop shortcut */
    if (mk_desktop) {
        wchar_t desk[MAX_PATH], lnk[MAX_PATH];
        if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_DESKTOPDIRECTORY, NULL, 0, desk))) {
            _snwprintf_s(lnk, MAX_PATH, _TRUNCATE, L"%s\\xImage.lnk", desk);
            create_shortcut_lnk(lnk, exe_dest, install_dir, L"xImage Image Viewer & Editor", NULL);
        }
    }

    /* Start Menu shortcuts */
    if (!mk_start) {
        wchar_t progs[MAX_PATH], ulnk[MAX_PATH];
        if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_PROGRAMS, NULL, 0, progs)) &&
            _snwprintf_s(ulnk, MAX_PATH, _TRUNCATE, L"%s\\xImage\\Uninstall xImage.lnk", progs) > 0 &&
            PathFileExistsW(ulnk)) {
            create_shortcut_lnk(ulnk, uninst_dest, install_dir, L"Uninstall xImage", L"--uninstall");
        }
    }
    if (mk_start) {
        wchar_t progs[MAX_PATH], sm_dir[MAX_PATH], lnk[MAX_PATH], ulnk[MAX_PATH];
        if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_PROGRAMS, NULL, 0, progs))) {
            _snwprintf_s(sm_dir, MAX_PATH, _TRUNCATE, L"%s\\xImage", progs);
            ensure_dir_recursive(sm_dir);
            _snwprintf_s(lnk, MAX_PATH, _TRUNCATE, L"%s\\xImage.lnk", sm_dir);
            _snwprintf_s(ulnk, MAX_PATH, _TRUNCATE, L"%s\\Uninstall xImage.lnk", sm_dir);
            create_shortcut_lnk(lnk, exe_dest, install_dir, L"xImage Image Viewer & Editor", NULL);
            if (!create_shortcut_lnk(ulnk, uninst_dest, install_dir, L"Uninstall xImage", L"--uninstall")) {
                wcscpy_s(err_buf, err_cap, L"Could not create the uninstall shortcut.");
                return false;
            }
        }
    }

    /* Register Add/Remove Programs (Apps & Features) entry */
    HKEY hKey = NULL;
    if (RegCreateKeyExW(HKEY_CURRENT_USER,
                        L"Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImage",
                        0, NULL, 0, KEY_WRITE, NULL, &hKey, NULL) == ERROR_SUCCESS) {
        wchar_t uninst_cmd[MAX_PATH + 32];
        _snwprintf_s(uninst_cmd, MAX_PATH + 32, _TRUNCATE, L"\"%s\" --uninstall", uninst_dest);
        write_reg_sz(hKey, L"DisplayName", L"xImage");
        write_reg_sz(hKey, L"DisplayVersion", SETUP_VERSION_STR);
        write_reg_sz(hKey, L"Publisher", L"bommerts");
        write_reg_sz(hKey, L"InstallLocation", install_dir);
        write_reg_sz(hKey, L"DisplayIcon", exe_dest);
        write_reg_sz(hKey, L"UninstallString", uninst_cmd);
        write_reg_sz(hKey, L"URLInfoAbout", L"https://github.com/bommerts/xImage");
        DWORD no_mod = 1, est_kb = 500;
        RegSetValueExW(hKey, L"NoModify", 0, REG_DWORD, (const BYTE *)&no_mod, sizeof(no_mod));
        RegSetValueExW(hKey, L"NoRepair", 0, REG_DWORD, (const BYTE *)&no_mod, sizeof(no_mod));
        RegSetValueExW(hKey, L"EstimatedSize", 0, REG_DWORD, (const BYTE *)&est_kb, sizeof(est_kb));
        RegCloseKey(hKey);
    }

    /* Register image file associations (Open With Suggested Apps + Default Apps) */
    if (reg_assoc) {
        xassoc_register(exe_dest);
    }

    if (out_exe && out_exe_cap > 0) {
        wcscpy_s(out_exe, out_exe_cap, exe_dest);
    }
    return true;
}

static int setup_msgbox(HWND owner, const wchar_t *text, const wchar_t *title, UINT flags);

static int perform_uninstall(bool silent) {
    if (!silent && setup_msgbox(NULL, L"Uninstall xImage from your computer?", L"Uninstall xImage",
                                MB_YESNO | MB_ICONQUESTION) != IDYES) {
        return 0;
    }

    wchar_t install_dir[MAX_PATH] = {0};
    HKEY hKey = NULL;
    DWORD sz = sizeof(install_dir);
    if (RegOpenKeyExW(HKEY_CURRENT_USER, L"Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImage",
                      0, KEY_READ, &hKey) == ERROR_SUCCESS) {
        RegQueryValueExW(hKey, L"InstallLocation", NULL, NULL, (LPBYTE)install_dir, &sz);
        RegCloseKey(hKey);
    }
    if (!install_dir[0]) {
        GetModuleFileNameW(NULL, install_dir, MAX_PATH);
        PathRemoveFileSpecW(install_dir);
    }

    /* Remove executable */
    wchar_t exe_p[MAX_PATH];
    _snwprintf_s(exe_p, MAX_PATH, _TRUNCATE, L"%s\\xImage.exe", install_dir);
    DeleteFileW(exe_p);

    /* Remove shortcuts */
    wchar_t desk[MAX_PATH], progs[MAX_PATH], lnk[MAX_PATH];
    if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_DESKTOPDIRECTORY, NULL, 0, desk))) {
        _snwprintf_s(lnk, MAX_PATH, _TRUNCATE, L"%s\\xImage.lnk", desk);
        DeleteFileW(lnk);
    }
    if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_PROGRAMS, NULL, 0, progs))) {
        wchar_t sm[MAX_PATH];
        _snwprintf_s(sm, MAX_PATH, _TRUNCATE, L"%s\\xImage", progs);
        _snwprintf_s(lnk, MAX_PATH, _TRUNCATE, L"%s\\xImage.lnk", sm); DeleteFileW(lnk);
        _snwprintf_s(lnk, MAX_PATH, _TRUNCATE, L"%s\\Uninstall xImage.lnk", sm); DeleteFileW(lnk);
        RemoveDirectoryW(sm);
    }

    RegDeleteKeyW(HKEY_CURRENT_USER, L"Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImage");
    xassoc_unregister();

    /* Schedule self-cleanup of xImage-Uninstall.exe and folder */
    wchar_t self_p[MAX_PATH], cmd[1024];
    GetModuleFileNameW(NULL, self_p, MAX_PATH);
    _snwprintf_s(cmd, 1024, _TRUNCATE,
                 L"cmd.exe /C ping 127.0.0.1 -n 2 >nul & del /F /Q \"%s\" & rmdir \"%s\"",
                 self_p, install_dir);
    STARTUPINFOW si; PROCESS_INFORMATION pi;
    memset(&si, 0, sizeof(si)); memset(&pi, 0, sizeof(pi)); si.cb = sizeof(si);
    if (CreateProcessW(NULL, cmd, NULL, NULL, FALSE, CREATE_NO_WINDOW, NULL, NULL, &si, &pi)) {
        CloseHandle(pi.hThread); CloseHandle(pi.hProcess);
    }

    if (!silent) {
        setup_msgbox(NULL, L"xImage has been uninstalled.", L"Uninstall xImage", MB_OK | MB_ICONINFORMATION);
    }
    return 0;
}

typedef struct {
    const wchar_t *text;
    UINT flags;
    int result;
    int def_res;
    int cancel_res;
    RECT text_rc;
    int footer_y;
} SetupMsgState;

static LRESULT CALLBACK setup_msg_proc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    SetupMsgState *st = (SetupMsgState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    switch (msg) {
        case WM_ERASEBKGND: return 1;
        case WM_PAINT:
            if (st) {
                PAINTSTRUCT ps; HDC dc = BeginPaint(hwnd, &ps);
                RECT rc; GetClientRect(hwnd, &rc);
                FillRect(dc, &rc, g_ui.br_bg);
                RECT foot = { 0, st->footer_y, rc.right, rc.bottom };
                HBRUSH fbr = CreateSolidBrush(g_ui.dark ? RGB(27, 31, 39) : RGB(236, 239, 244));
                FillRect(dc, &foot, fbr); DeleteObject(fbr);
                HPEN sep = CreatePen(PS_SOLID, 1, g_ui.border);
                HGDIOBJ os = SelectObject(dc, sep);
                MoveToEx(dc, 0, st->footer_y, NULL); LineTo(dc, rc.right, st->footer_y);
                SelectObject(dc, os); DeleteObject(sep);

                COLORREF bcol = ((st->flags & 0xF0u) == MB_ICONERROR) ? RGB(220, 53, 69) : g_ui.accent;
                const wchar_t *gl = ((st->flags & 0xF0u) == MB_ICONQUESTION) ? L"?" : (((st->flags & 0xF0u) == MB_ICONERROR) ? L"!" : L"i");
                HBRUSH bb = CreateSolidBrush(bcol); HPEN bp = CreatePen(PS_SOLID, 1, bcol);
                HGDIOBJ ob = SelectObject(dc, bb), op = SelectObject(dc, bp);
                Ellipse(dc, 20, 20, 52, 52);
                SelectObject(dc, op); SelectObject(dc, ob); DeleteObject(bb); DeleteObject(bp);

                SetBkMode(dc, TRANSPARENT);
                SetTextColor(dc, RGB(255, 255, 255));
                HGDIOBJ of = SelectObject(dc, g_ui.font_title);
                RECT gr = { 20, 20, 52, 52 };
                DrawTextW(dc, gl, -1, &gr, DT_CENTER | DT_VCENTER | DT_SINGLELINE);

                SetTextColor(dc, g_ui.text);
                SelectObject(dc, g_ui.font_ui);
                RECT tr = st->text_rc;
                DrawTextW(dc, st->text ? st->text : L"", -1, &tr, DT_LEFT | DT_WORDBREAK | DT_NOPREFIX);
                SelectObject(dc, of);
                EndPaint(hwnd, &ps);
                return 0;
            }
            break;
        case WM_DRAWITEM: {
            const DRAWITEMSTRUCT *dis = (const DRAWITEMSTRUCT *)lp;
            HDC dc = dis->hDC; RECT rc = dis->rcItem;
            bool primary = (dis->CtlID == IDOK || dis->CtlID == IDYES);
            bool pressed = (dis->itemState & ODS_SELECTED) != 0;
            FillRect(dc, &rc, g_ui.br_bg);
            COLORREF fill = primary ? g_ui.accent : (pressed ? g_ui.hover : g_ui.panel);
            COLORREF bord = primary ? g_ui.accent : g_ui.border;
            HBRUSH fb = CreateSolidBrush(fill); HPEN bp = CreatePen(PS_SOLID, 1, bord);
            HGDIOBJ ob = SelectObject(dc, fb), op = SelectObject(dc, bp);
            RoundRect(dc, rc.left, rc.top, rc.right, rc.bottom, 6, 6);
            SelectObject(dc, op); SelectObject(dc, ob); DeleteObject(fb); DeleteObject(bp);
            wchar_t txt[64] = {0}; GetWindowTextW(dis->hwndItem, txt, 64);
            SetBkMode(dc, TRANSPARENT);
            SetTextColor(dc, primary ? RGB(255, 255, 255) : g_ui.text);
            HGDIOBJ of = SelectObject(dc, primary ? g_ui.font_bold : g_ui.font_ui);
            DrawTextW(dc, txt, -1, (LPRECT)&rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
            SelectObject(dc, of);
            return TRUE;
        }
        case WM_KEYDOWN:
            if (st) {
                if (wp == VK_RETURN || wp == VK_SPACE) { st->result = st->def_res; DestroyWindow(hwnd); return 0; }
                if (wp == VK_ESCAPE) { st->result = st->cancel_res; DestroyWindow(hwnd); return 0; }
            }
            break;
        case WM_COMMAND:
            if (st) {
                int id = LOWORD(wp);
                if (id == IDOK || id == IDCANCEL || id == IDYES || id == IDNO) {
                    st->result = id; DestroyWindow(hwnd); return 0;
                }
            }
            break;
        case WM_CLOSE:
            if (st) { st->result = st->cancel_res; DestroyWindow(hwnd); return 0; }
            break;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

typedef UINT (WINAPI *PFN_SetupGetDpiForWindow)(HWND);
typedef BOOL (WINAPI *PFN_SetupAdjustWindowRectExForDpi)(LPRECT, DWORD, BOOL, DWORD, UINT);

static void setup_center_clamp(HWND owner, int w, int h, int *ox, int *oy) {
    POINT origin = { 0, 0 };
    HMONITOR mon = (owner && IsWindow(owner))
        ? MonitorFromWindow(owner, MONITOR_DEFAULTTONEAREST)
        : MonitorFromPoint(origin, MONITOR_DEFAULTTOPRIMARY);
    MONITORINFO mi;
    memset(&mi, 0, sizeof(mi));
    mi.cbSize = sizeof(mi);
    RECT work = { 0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN) };
    if (mon && GetMonitorInfoW(mon, &mi)) work = mi.rcWork;

    RECT orc;
    int x = work.left + (work.right - work.left - w) / 2;
    int y = work.top + (work.bottom - work.top - h) / 2;
    if (owner && IsWindow(owner) && IsWindowVisible(owner) && GetWindowRect(owner, &orc)) {
        x = orc.left + (orc.right - orc.left - w) / 2;
        y = orc.top + (orc.bottom - orc.top - h) / 2;
    }
    if (x + w > work.right)  x = work.right - w;
    if (y + h > work.bottom) y = work.bottom - h;
    if (x < work.left) x = work.left;
    if (y < work.top)  y = work.top;
    *ox = x;
    *oy = y;
}

static HWND setup_create_window(HINSTANCE hi, HWND owner, const wchar_t *cls, const wchar_t *title,
                                DWORD style, DWORD ex_style, int client_w, int client_h) {
    UINT dpi = 96;
    HMODULE hUser = GetModuleHandleW(L"user32.dll");
    if (hUser && owner && IsWindow(owner)) {
        PFN_SetupGetDpiForWindow fnDpi = (PFN_SetupGetDpiForWindow)(void *)GetProcAddress(hUser, "GetDpiForWindow");
        if (fnDpi) {
            UINT d = fnDpi(owner);
            if (d >= 96) dpi = d;
        }
    }
    if (dpi == 96) {
        HDC sdc = GetDC(NULL);
        if (sdc) {
            UINT d = (UINT)GetDeviceCaps(sdc, LOGPIXELSY);
            if (d >= 96) dpi = d;
            ReleaseDC(NULL, sdc);
        }
    }

    RECT wr = { 0, 0, client_w, client_h };
    bool adjusted = false;
    if (hUser) {
        PFN_SetupAdjustWindowRectExForDpi fnAdj =
            (PFN_SetupAdjustWindowRectExForDpi)(void *)GetProcAddress(hUser, "AdjustWindowRectExForDpi");
        if (fnAdj && fnAdj(&wr, style, FALSE, ex_style, dpi)) adjusted = true;
    }
    if (!adjusted) AdjustWindowRectEx(&wr, style, FALSE, ex_style);

    int ww = wr.right - wr.left;
    int wh = wr.bottom - wr.top;
    int x, y;
    setup_center_clamp(owner, ww, wh, &x, &y);

    HWND wnd = CreateWindowExW(ex_style, cls, title, style, x, y, ww, wh, owner, NULL, hi, NULL);
    if (!wnd) return NULL;

    RECT cr, awr;
    if (GetClientRect(wnd, &cr) && GetWindowRect(wnd, &awr)) {
        int dw = client_w - cr.right;
        int dh = client_h - cr.bottom;
        if (dw != 0 || dh != 0) {
            int nw = (awr.right - awr.left) + dw;
            int nh = (awr.bottom - awr.top) + dh;
            setup_center_clamp(owner, nw, nh, &x, &y);
            SetWindowPos(wnd, NULL, x, y, nw, nh, SWP_NOZORDER | SWP_NOACTIVATE);
        }
    }
    return wnd;
}

static int setup_msgbox(HWND owner, const wchar_t *text, const wchar_t *title, UINT flags) {
    HINSTANCE hi = GetModuleHandleW(NULL);
    WNDCLASSEXW wc; memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc); wc.lpfnWndProc = setup_msg_proc;
    wc.hInstance = hi; wc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    wc.hIcon = (HICON)LoadImageW(hi, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON, 32, 32, LR_DEFAULTCOLOR);
    wc.hIconSm = (HICON)LoadImageW(hi, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON, 16, 16, LR_DEFAULTCOLOR);
    wc.lpszClassName = L"xImageSetupMsgBox";
    RegisterClassExW(&wc);

    HDC sdc = GetDC(NULL);
    HGDIOBJ of = SelectObject(sdc, g_ui.font_ui);
    RECT calc = { 0, 0, 320, 0 };
    DrawTextW(sdc, text ? text : L"", -1, &calc, DT_CALCRECT | DT_WORDBREAK | DT_NOPREFIX);
    SelectObject(sdc, of); ReleaseDC(NULL, sdc);

    int bh = calc.bottom - calc.top; if (bh < 36) bh = 36;
    int cw = 410, fy = 20 + bh + 22, ch = fy + 50;
    HWND dlg = setup_create_window(hi, owner, L"xImageSetupMsgBox", title ? title : L"xImage Setup",
                                   WS_POPUP | WS_CAPTION | WS_SYSMENU, WS_EX_DLGMODALFRAME, cw, ch);
    BOOL dark = g_ui.dark ? TRUE : FALSE;
    DwmSetWindowAttribute(dlg, DWMWA_USE_IMMERSIVE_DARK_MODE, &dark, sizeof(dark));

    SetupMsgState st; memset(&st, 0, sizeof(st));
    st.text = text; st.flags = flags; st.footer_y = fy;
    st.text_rc.left = 68; st.text_rc.top = 20; st.text_rc.right = cw - 20; st.text_rc.bottom = fy - 10;
    if ((flags & 0x0Fu) == MB_YESNO) {
        st.def_res = IDYES; st.cancel_res = IDNO; st.result = IDNO;
        HWND by = CreateWindowW(L"BUTTON", L"Yes", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, cw - 182, fy + 10, 78, 30, dlg, (HMENU)IDYES, hi, NULL);
        CreateWindowW(L"BUTTON", L"No", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, cw - 96, fy + 10, 78, 30, dlg, (HMENU)IDNO, hi, NULL);
        SetFocus(by);
    } else {
        st.def_res = IDOK; st.cancel_res = IDOK; st.result = IDOK;
        HWND bo = CreateWindowW(L"BUTTON", L"OK", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, cw - 96, fy + 10, 78, 30, dlg, (HMENU)IDOK, hi, NULL);
        SetFocus(bo);
    }
    SetWindowLongPtrW(dlg, GWLP_USERDATA, (LONG_PTR)&st);

    if (owner) EnableWindow(owner, FALSE);
    ShowWindow(dlg, SW_SHOW); UpdateWindow(dlg);
    MSG m;
    while (IsWindow(dlg) && GetMessageW(&m, NULL, 0, 0)) {
        TranslateMessage(&m); DispatchMessageW(&m);
    }
    if (owner) { EnableWindow(owner, TRUE); SetForegroundWindow(owner); }
    return st.result;
}

static void draw_owner_ctrl(const DRAWITEMSTRUCT *dis) {
    HDC dc = dis->hDC;
    RECT rc = dis->rcItem;
    int id = (int)dis->CtlID;

    if (id == IDC_CHK_DESKTOP || id == IDC_CHK_STARTMENU || id == IDC_CHK_ASSOC || id == IDC_CHK_LAUNCH) {
        bool checked = (id == IDC_CHK_DESKTOP) ? g_ui.opt_desktop
                     : (id == IDC_CHK_STARTMENU ? g_ui.opt_start
                     : (id == IDC_CHK_ASSOC ? g_ui.opt_assoc : g_ui.opt_launch));
        FillRect(dc, &rc, g_ui.br_bg);
        int by = rc.top + ((rc.bottom - rc.top) - 16) / 2;
        RECT box = { rc.left + 1, by, rc.left + 17, by + 16 };
        HBRUSH fb = CreateSolidBrush(checked ? g_ui.accent : g_ui.input_bg);
        HPEN bp = CreatePen(PS_SOLID, 1, checked ? g_ui.accent : g_ui.border);
        HGDIOBJ ob = SelectObject(dc, fb), op = SelectObject(dc, bp);
        RoundRect(dc, box.left, box.top, box.right, box.bottom, 4, 4);
        SelectObject(dc, op); SelectObject(dc, ob); DeleteObject(fb); DeleteObject(bp);

        if (checked) {
            HPEN cp = CreatePen(PS_SOLID, 2, RGB(255,255,255));
            HGDIOBJ ocp = SelectObject(dc, cp);
            MoveToEx(dc, box.left + 3, box.top + 8, NULL);
            LineTo(dc, box.left + 7, box.top + 12);
            LineTo(dc, box.left + 13, box.top + 4);
            SelectObject(dc, ocp); DeleteObject(cp);
        }
        wchar_t text[128] = {0}; GetWindowTextW(dis->hwndItem, text, 128);
        SetBkMode(dc, TRANSPARENT); SetTextColor(dc, g_ui.text);
        SelectObject(dc, g_ui.font_ui);
        RECT tr = { box.right + 8, rc.top, rc.right, rc.bottom };
        DrawTextW(dc, text, -1, &tr, DT_LEFT | DT_VCENTER | DT_SINGLELINE);
        return;
    }

    bool primary = (id == IDC_BTN_INSTALL);
    bool pressed = (dis->itemState & ODS_SELECTED) != 0;
    COLORREF fill = primary ? g_ui.accent : (pressed ? g_ui.hover : g_ui.panel);
    COLORREF bdr = primary ? g_ui.accent : g_ui.border;
    COLORREF tc = primary ? RGB(255,255,255) : g_ui.text;

    FillRect(dc, &rc, g_ui.br_bg);
    HBRUSH fb = CreateSolidBrush(fill);
    HPEN bp = CreatePen(PS_SOLID, 1, bdr);
    HGDIOBJ ob = SelectObject(dc, fb), op = SelectObject(dc, bp);
    RoundRect(dc, rc.left, rc.top, rc.right, rc.bottom, 6, 6);
    SelectObject(dc, op); SelectObject(dc, ob); DeleteObject(fb); DeleteObject(bp);

    wchar_t text[64] = {0}; GetWindowTextW(dis->hwndItem, text, 64);
    SetBkMode(dc, TRANSPARENT); SetTextColor(dc, tc);
    SelectObject(dc, primary ? g_ui.font_bold : g_ui.font_ui);
    DrawTextW(dc, text, -1, (LPRECT)&rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
}

static LRESULT CALLBACK setup_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    switch (msg) {
        case WM_ERASEBKGND: {
            RECT rc; GetClientRect(hwnd, &rc);
            FillRect((HDC)wp, &rc, g_ui.br_bg);
            return 1;
        }
        case WM_CTLCOLORSTATIC:
            SetTextColor((HDC)wp, g_ui.text); SetBkColor((HDC)wp, g_ui.bg);
            return (LRESULT)g_ui.br_bg;
        case WM_CTLCOLOREDIT:
            SetTextColor((HDC)wp, g_ui.text); SetBkColor((HDC)wp, g_ui.input_bg);
            return (LRESULT)g_ui.br_input;
        case WM_DRAWITEM:
            draw_owner_ctrl((const DRAWITEMSTRUCT *)lp);
            return TRUE;

        case WM_COMMAND: {
            int id = LOWORD(wp);
            if (id == IDC_CHK_DESKTOP)        { g_ui.opt_desktop = !g_ui.opt_desktop; InvalidateRect(g_ui.chk_desktop, NULL, FALSE); }
            else if (id == IDC_CHK_STARTMENU) { g_ui.opt_start = !g_ui.opt_start; InvalidateRect(g_ui.chk_start, NULL, FALSE); }
            else if (id == IDC_CHK_ASSOC)     { g_ui.opt_assoc = !g_ui.opt_assoc; InvalidateRect(g_ui.chk_assoc, NULL, FALSE); }
            else if (id == IDC_CHK_LAUNCH)    { g_ui.opt_launch = !g_ui.opt_launch; InvalidateRect(g_ui.chk_launch, NULL, FALSE); }
            else if (id == IDC_BTN_BROWSE) {
                BROWSEINFOW bi; memset(&bi, 0, sizeof(bi));
                bi.hwndOwner = hwnd; bi.lpszTitle = L"Choose xImage Installation Folder";
                bi.ulFlags = BIF_RETURNONLYFSDIRS | BIF_NEWDIALOGSTYLE;
                PIDLIST_ABSOLUTE pidl = SHBrowseForFolderW(&bi);
                if (pidl) {
                    wchar_t picked[MAX_PATH];
                    if (SHGetPathFromIDListW(pidl, picked)) SetWindowTextW(g_ui.ed_dir, picked);
                    CoTaskMemFree(pidl);
                }
            } else if (id == IDC_BTN_INSTALL) {
                wchar_t dir[MAX_PATH], exe_dest[MAX_PATH] = {0}, err[512] = {0};
                GetWindowTextW(g_ui.ed_dir, dir, MAX_PATH);
                if (!dir[0]) get_default_install_dir(dir, MAX_PATH);
                EnableWindow(g_ui.btn_install, FALSE);
                if (perform_install(dir, g_ui.opt_desktop, g_ui.opt_start, g_ui.opt_assoc, exe_dest, MAX_PATH, err, 512)) {
                    setup_msgbox(hwnd, L"xImage " SETUP_VERSION_STR L" has been installed successfully!", L"xImage " SETUP_VERSION_STR L" Setup", MB_OK | MB_ICONINFORMATION);
                    if (g_ui.opt_launch && exe_dest[0]) {
                        g_ui.launch_after_exit = true;
                        wcscpy_s(g_ui.launch_exe, MAX_PATH, exe_dest);
                        wcscpy_s(g_ui.launch_dir, MAX_PATH, dir);
                        AllowSetForegroundWindow(ASFW_ANY);
                    }
                    ShowWindow(hwnd, SW_HIDE);
                    DestroyWindow(hwnd);
                } else {
                    EnableWindow(g_ui.btn_install, TRUE);
                    setup_msgbox(hwnd, err, L"Installation Error", MB_OK | MB_ICONERROR);
                }
            } else if (id == IDC_BTN_CANCEL) {
                DestroyWindow(hwnd);
            }
            return 0;
        }
        case WM_DESTROY:
            PostQuitMessage(0);
            return 0;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

int WINAPI wWinMain(HINSTANCE hInst, HINSTANCE hPrev, LPWSTR lpCmdLine, int nCmdShow) {
    (void)hPrev; (void)nCmdShow;
    CoInitializeEx(NULL, COINIT_APARTMENTTHREADED);

    bool is_uninstall = (lpCmdLine && (wcsstr(lpCmdLine, L"--uninstall") || wcsstr(lpCmdLine, L"/uninstall")));
    bool is_silent = (lpCmdLine && (wcsstr(lpCmdLine, L"/S") || wcsstr(lpCmdLine, L"--silent")));

    memset(&g_ui, 0, sizeof(g_ui));
    g_ui.opt_desktop = true;
    g_ui.opt_start = true;
    g_ui.opt_assoc = true;
    g_ui.opt_launch = true;
    init_ui_theme();

    if (is_uninstall) {
        int r = perform_uninstall(is_silent);
        DeleteObject(g_ui.br_bg); DeleteObject(g_ui.br_input);
        DeleteObject(g_ui.font_title); DeleteObject(g_ui.font_ui); DeleteObject(g_ui.font_bold);
        CoUninitialize();
        return r;
    }

    if (is_silent) {
        wchar_t dir[MAX_PATH], err[512];
        get_default_install_dir(dir, MAX_PATH);
        bool updating = wcsstr(lpCmdLine, L"--update") != NULL;
        if (updating) {
            DWORD size = sizeof(dir);
            if (RegGetValueW(HKEY_CURRENT_USER, XIMAGE_UNINSTALL_KEY, L"InstallLocation", RRF_RT_REG_SZ,
                             NULL, dir, &size) != ERROR_SUCCESS || !dir[0]) return 1;
        }
        /* In-place updates retain shortcuts and association preferences. */
        bool ok = perform_install(dir, !updating, !updating, !updating, NULL, 0, err, 512);
        DeleteObject(g_ui.br_bg); DeleteObject(g_ui.br_input);
        DeleteObject(g_ui.font_title); DeleteObject(g_ui.font_ui); DeleteObject(g_ui.font_bold);
        CoUninitialize();
        return ok ? 0 : 1;
    }

    HICON hIconBig = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                       GetSystemMetrics(SM_CXICON), GetSystemMetrics(SM_CYICON), LR_DEFAULTCOLOR);
    HICON hIconSm  = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON,
                                       GetSystemMetrics(SM_CXSMICON), GetSystemMetrics(SM_CYSMICON), LR_DEFAULTCOLOR);
    HICON hIconHdr = (HICON)LoadImageW(hInst, MAKEINTRESOURCEW(IDI_APP_ICON), IMAGE_ICON, 48, 48, LR_DEFAULTCOLOR);

    WNDCLASSEXW wc; memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc); wc.lpfnWndProc = setup_wndproc;
    wc.hInstance = hInst; wc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    wc.hIcon = hIconBig; wc.hIconSm = hIconSm;
    wc.lpszClassName = SETUP_CLASS;
    RegisterClassExW(&wc);

    HWND hwnd = setup_create_window(hInst, NULL, SETUP_CLASS, L"xImage " SETUP_VERSION_STR L" Setup",
                                    WS_OVERLAPPED | WS_CAPTION | WS_SYSMENU | WS_MINIMIZEBOX, 0,
                                    528, 356);
    BOOL dark = g_ui.dark ? TRUE : FALSE;
    DwmSetWindowAttribute(hwnd, DWMWA_USE_IMMERSIVE_DARK_MODE, &dark, sizeof(dark));

    HWND logo = CreateWindowW(L"STATIC", NULL, WS_CHILD | WS_VISIBLE | SS_ICON | SS_REALSIZEIMAGE,
                              24, 20, 48, 48, hwnd, NULL, hInst, NULL);
    SendMessageW(logo, STM_SETICON, (WPARAM)hIconHdr, 0);

    HWND hdr = CreateWindowW(L"STATIC", L"Install xImage " SETUP_VERSION_STR, WS_CHILD | WS_VISIBLE, 84, 20, 420, 32, hwnd, NULL, hInst, NULL);
    SendMessageW(hdr, WM_SETFONT, (WPARAM)g_ui.font_title, TRUE);

    HWND sub = CreateWindowW(L"STATIC", L"Lightning-Fast Native Windows Image Viewer, Editor && Batch Converter",
                             WS_CHILD | WS_VISIBLE, 84, 54, 420, 22, hwnd, NULL, hInst, NULL);
    SendMessageW(sub, WM_SETFONT, (WPARAM)g_ui.font_ui, TRUE);

    HWND dlbl = CreateWindowW(L"STATIC", L"Installation Folder:", WS_CHILD | WS_VISIBLE, 24, 96, 200, 20, hwnd, NULL, hInst, NULL);
    SendMessageW(dlbl, WM_SETFONT, (WPARAM)g_ui.font_bold, TRUE);

    wchar_t def_dir[MAX_PATH];
    get_default_install_dir(def_dir, MAX_PATH);
    g_ui.ed_dir = CreateWindowExW(0, L"EDIT", def_dir, WS_CHILD | WS_VISIBLE | WS_BORDER | ES_AUTOHSCROLL,
                                  24, 120, 392, 26, hwnd, (HMENU)IDC_ED_DIR, hInst, NULL);
    SendMessageW(g_ui.ed_dir, WM_SETFONT, (WPARAM)g_ui.font_ui, TRUE);

    CreateWindowW(L"BUTTON", L"Browse...", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW, 424, 119, 80, 28, hwnd, (HMENU)IDC_BTN_BROWSE, hInst, NULL);

    g_ui.chk_desktop = CreateWindowW(L"BUTTON", L"Create Desktop shortcut", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                     24, 162, 260, 24, hwnd, (HMENU)IDC_CHK_DESKTOP, hInst, NULL);
    g_ui.chk_start   = CreateWindowW(L"BUTTON", L"Create Start Menu shortcut", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                     24, 192, 260, 24, hwnd, (HMENU)IDC_CHK_STARTMENU, hInst, NULL);
    g_ui.chk_assoc   = CreateWindowW(L"BUTTON", L"Register for image files (Open With && Default Apps)", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                     24, 222, 420, 24, hwnd, (HMENU)IDC_CHK_ASSOC, hInst, NULL);
    g_ui.chk_launch  = CreateWindowW(L"BUTTON", L"Launch xImage " SETUP_VERSION_STR L" after installation", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                     24, 252, 300, 24, hwnd, (HMENU)IDC_CHK_LAUNCH, hInst, NULL);

    g_ui.btn_install = CreateWindowW(L"BUTTON", L"Install xImage " SETUP_VERSION_STR, WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                                     256, 304, 152, 32, hwnd, (HMENU)IDC_BTN_INSTALL, hInst, NULL);
    CreateWindowW(L"BUTTON", L"Cancel", WS_CHILD | WS_VISIBLE | BS_OWNERDRAW,
                  418, 304, 86, 32, hwnd, (HMENU)IDC_BTN_CANCEL, hInst, NULL);

    ShowWindow(hwnd, SW_SHOW);
    UpdateWindow(hwnd);

    MSG msg;
    while (GetMessageW(&msg, NULL, 0, 0)) {
        TranslateMessage(&msg);
        DispatchMessageW(&msg);
    }

    if (g_ui.launch_after_exit && g_ui.launch_exe[0]) {
        ShellExecuteW(NULL, L"open", g_ui.launch_exe, NULL, g_ui.launch_dir, SW_SHOWNORMAL);
    }

    DeleteObject(g_ui.br_bg); DeleteObject(g_ui.br_input);
    DeleteObject(g_ui.font_title); DeleteObject(g_ui.font_ui); DeleteObject(g_ui.font_bold);
    CoUninitialize();
    return 0;
}
