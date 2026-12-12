#ifndef XIMAGE_ASSOC_H
#define XIMAGE_ASSOC_H

#include <windows.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <shellapi.h>
#include <stdbool.h>
#include <stdio.h>
#include <string.h>

#define XIMAGE_UNINSTALL_KEY L"Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImage"

static bool create_shortcut_lnk(const wchar_t *lnk_path, const wchar_t *target_exe, const wchar_t *work_dir, const wchar_t *desc, const wchar_t *args) {
    IShellLinkW *psl = NULL;
    if (FAILED(CoCreateInstance(&CLSID_ShellLink, NULL, CLSCTX_INPROC_SERVER, &IID_IShellLinkW, (void **)&psl)) || !psl) {
        return false;
    }
    if (FAILED(IShellLinkW_SetPath(psl, target_exe)) ||
        (args && FAILED(IShellLinkW_SetArguments(psl, args)))) {
        IShellLinkW_Release(psl);
        return false;
    }
    IShellLinkW_SetWorkingDirectory(psl, work_dir);
    IShellLinkW_SetDescription(psl, desc);

    IPersistFile *ppf = NULL;
    bool ok = false;
    if (SUCCEEDED(IShellLinkW_QueryInterface(psl, &IID_IPersistFile, (void **)&ppf)) && ppf) {
        ok = SUCCEEDED(IPersistFile_Save(ppf, lnk_path, TRUE));
        IPersistFile_Release(ppf);
    }
    IShellLinkW_Release(psl);
    return ok;
}

#define XIMAGE_ASSOC_PROGID      L"xImage.Image"
#define XIMAGE_ASSOC_APP_NAME    L"xImage"
#define XIMAGE_ASSOC_APP_EXE     L"xImage.exe"
#define XIMAGE_ASSOC_APP_DESC    L"Lightning-fast native Windows image viewer, editor, and batch converter."

static const wchar_t * const g_ximage_assoc_exts[] = {
    L".jpg", L".jpeg", L".jpe", L".jfif",
    L".png", L".bmp", L".dib", L".gif",
    L".webp", L".tif", L".tiff",
    L".heic", L".heif", L".avif", L".jxl",
    L".ico", L".cur", L".tga", L".pcx", L".psd", L".psb",
    L".jp2", L".wdp", L".jxr", L".dds",
    L".ppm", L".pgm", L".wmf", L".emf", L".svg",
    L".cr2", L".cr3", L".crw", L".nef", L".nrw", L".pef", L".raf",
    L".rwl", L".mrw", L".orf", L".srw", L".x3f", L".arw", L".sr2",
    L".srf", L".rw2", L".dng",
    NULL
};

static bool xassoc_reg_set_sz(HKEY key, const wchar_t *name, const wchar_t *val) {
    DWORD bytes = (DWORD)((wcslen(val) + 1) * sizeof(wchar_t));
    return RegSetValueExW(key, name, 0, REG_SZ, (const BYTE *)val, bytes) == ERROR_SUCCESS;
}

static bool xassoc_write_sz_path(const wchar_t *subkey, const wchar_t *name, const wchar_t *val) {
    HKEY hk = NULL;
    if (RegCreateKeyExW(HKEY_CURRENT_USER, subkey, 0, NULL, 0, KEY_WRITE, NULL, &hk, NULL) != ERROR_SUCCESS) {
        return false;
    }
    bool ok = xassoc_reg_set_sz(hk, name, val);
    RegCloseKey(hk);
    return ok;
}

/*
 * Register xImage in per-user Windows Registry (no admin required) so it appears
 * in Explorer "Open with" -> "Suggested apps" and Settings -> Apps -> Default apps.
 * `software_root` is normally L"Software" (tests may pass a sandbox subkey).
 */
static bool xassoc_register_ex(const wchar_t *exe_path, const wchar_t *software_root, bool notify_shell) {
    if (!exe_path || !exe_path[0] || !software_root || !software_root[0]) return false;

    wchar_t full_exe[MAX_PATH] = {0};
    DWORD n = GetFullPathNameW(exe_path, MAX_PATH, full_exe, NULL);
    if (n == 0 || n >= MAX_PATH) wcscpy_s(full_exe, MAX_PATH, exe_path);

    wchar_t exe_dir[MAX_PATH] = {0};
    wcscpy_s(exe_dir, MAX_PATH, full_exe);
    PathRemoveFileSpecW(exe_dir);

    wchar_t icon_val[MAX_PATH + 16];
    wchar_t open_cmd[MAX_PATH + 32];
    _snwprintf_s(icon_val, MAX_PATH + 16, _TRUNCATE, L"\"%s\",0", full_exe);
    _snwprintf_s(open_cmd, MAX_PATH + 32, _TRUNCATE, L"\"%s\" \"%%1\"", full_exe);

    wchar_t key[512];
    bool ok = true;

    /* 1. ProgID: HKCU\<root>\Classes\xImage.Image */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s", software_root, XIMAGE_ASSOC_PROGID);
    ok &= xassoc_write_sz_path(key, NULL, L"xImage Image");
    ok &= xassoc_write_sz_path(key, L"FriendlyTypeName", L"xImage Image");

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s\\DefaultIcon", software_root, XIMAGE_ASSOC_PROGID);
    ok &= xassoc_write_sz_path(key, NULL, icon_val);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s\\shell\\open", software_root, XIMAGE_ASSOC_PROGID);
    ok &= xassoc_write_sz_path(key, L"FriendlyAppName", XIMAGE_ASSOC_APP_NAME);
    ok &= xassoc_write_sz_path(key, L"Icon", icon_val);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s\\shell\\open\\command", software_root, XIMAGE_ASSOC_PROGID);
    ok &= xassoc_write_sz_path(key, NULL, open_cmd);

    /* 2. Application entry: HKCU\<root>\Classes\Applications\xImage.exe */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s", software_root, XIMAGE_ASSOC_APP_EXE);
    ok &= xassoc_write_sz_path(key, L"FriendlyAppName", XIMAGE_ASSOC_APP_NAME);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s\\DefaultIcon", software_root, XIMAGE_ASSOC_APP_EXE);
    ok &= xassoc_write_sz_path(key, NULL, icon_val);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s\\shell\\open", software_root, XIMAGE_ASSOC_APP_EXE);
    ok &= xassoc_write_sz_path(key, L"FriendlyAppName", XIMAGE_ASSOC_APP_NAME);
    ok &= xassoc_write_sz_path(key, L"Icon", icon_val);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s\\shell\\open\\command", software_root, XIMAGE_ASSOC_APP_EXE);
    ok &= xassoc_write_sz_path(key, NULL, open_cmd);

    /* SupportedTypes list */
    HKEY hSup = NULL;
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s\\SupportedTypes", software_root, XIMAGE_ASSOC_APP_EXE);
    if (RegCreateKeyExW(HKEY_CURRENT_USER, key, 0, NULL, 0, KEY_WRITE, NULL, &hSup, NULL) == ERROR_SUCCESS) {
        for (int i = 0; g_ximage_assoc_exts[i]; i++) {
            xassoc_reg_set_sz(hSup, g_ximage_assoc_exts[i], L"");
        }
        RegCloseKey(hSup);
    } else {
        ok = false;
    }

    /* 3. Per-extension OpenWithProgids (populates Explorer "Suggested apps") */
    for (int i = 0; g_ximage_assoc_exts[i]; i++) {
        HKEY hOwp = NULL;
        _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s\\OpenWithProgids", software_root, g_ximage_assoc_exts[i]);
        if (RegCreateKeyExW(HKEY_CURRENT_USER, key, 0, NULL, 0, KEY_WRITE, NULL, &hOwp, NULL) == ERROR_SUCCESS) {
            RegSetValueExW(hOwp, XIMAGE_ASSOC_PROGID, 0, REG_NONE, NULL, 0);
            RegCloseKey(hOwp);
        } else {
            ok = false;
        }
    }

    /* 4. Default Apps registration: Capabilities + RegisteredApplications */
    wchar_t cap_path[512];
    _snwprintf_s(cap_path, 512, _TRUNCATE, L"%s\\xImage\\Capabilities", software_root);
    ok &= xassoc_write_sz_path(cap_path, L"ApplicationName", XIMAGE_ASSOC_APP_NAME);
    ok &= xassoc_write_sz_path(cap_path, L"ApplicationDescription", XIMAGE_ASSOC_APP_DESC);
    ok &= xassoc_write_sz_path(cap_path, L"ApplicationIcon", icon_val);

    HKEY hFA = NULL;
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\FileAssociations", cap_path);
    if (RegCreateKeyExW(HKEY_CURRENT_USER, key, 0, NULL, 0, KEY_WRITE, NULL, &hFA, NULL) == ERROR_SUCCESS) {
        for (int i = 0; g_ximage_assoc_exts[i]; i++) {
            xassoc_reg_set_sz(hFA, g_ximage_assoc_exts[i], XIMAGE_ASSOC_PROGID);
        }
        RegCloseKey(hFA);
    } else {
        ok = false;
    }

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\RegisteredApplications", software_root);
    ok &= xassoc_write_sz_path(key, XIMAGE_ASSOC_APP_NAME, cap_path);

    /* 5. App Paths registration */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Microsoft\\Windows\\CurrentVersion\\App Paths\\%s", software_root, XIMAGE_ASSOC_APP_EXE);
    xassoc_write_sz_path(key, NULL, full_exe);
    if (exe_dir[0]) xassoc_write_sz_path(key, L"Path", exe_dir);

    if (notify_shell) {
        SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, NULL, NULL);
    }
    return ok;
}

static void xassoc_unregister_ex(const wchar_t *software_root, bool notify_shell) {
    if (!software_root || !software_root[0]) return;
    wchar_t key[512];

    /* Remove RegisteredApplications value */
    HKEY hk = NULL;
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\RegisteredApplications", software_root);
    if (RegOpenKeyExW(HKEY_CURRENT_USER, key, 0, KEY_SET_VALUE, &hk) == ERROR_SUCCESS) {
        RegDeleteValueW(hk, XIMAGE_ASSOC_APP_NAME);
        RegCloseKey(hk);
    }

    /* Remove xImage\Capabilities tree */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\xImage\\Capabilities", software_root);
    RegDeleteTreeW(HKEY_CURRENT_USER, key);
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\xImage", software_root);
    RegDeleteKeyW(HKEY_CURRENT_USER, key); /* Only succeeds if empty */

    /* Remove ProgID and Applications\xImage.exe trees */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s", software_root, XIMAGE_ASSOC_PROGID);
    RegDeleteTreeW(HKEY_CURRENT_USER, key);

    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\Applications\\%s", software_root, XIMAGE_ASSOC_APP_EXE);
    RegDeleteTreeW(HKEY_CURRENT_USER, key);

    /* Remove only our ProgID value from each extension's OpenWithProgids */
    for (int i = 0; g_ximage_assoc_exts[i]; i++) {
        _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Classes\\%s\\OpenWithProgids", software_root, g_ximage_assoc_exts[i]);
        if (RegOpenKeyExW(HKEY_CURRENT_USER, key, 0, KEY_SET_VALUE, &hk) == ERROR_SUCCESS) {
            RegDeleteValueW(hk, XIMAGE_ASSOC_PROGID);
            RegCloseKey(hk);
        }
    }

    /* Remove App Paths */
    _snwprintf_s(key, 512, _TRUNCATE, L"%s\\Microsoft\\Windows\\CurrentVersion\\App Paths\\%s", software_root, XIMAGE_ASSOC_APP_EXE);
    RegDeleteTreeW(HKEY_CURRENT_USER, key);

    if (notify_shell) {
        SHChangeNotify(SHCNE_ASSOCCHANGED, SHCNF_IDLIST, NULL, NULL);
    }
}

static bool xassoc_register(const wchar_t *exe_path) {
    return xassoc_register_ex(exe_path, L"Software", true);
}

static void xassoc_unregister(void) {
    xassoc_unregister_ex(L"Software", true);
}

static bool xassoc_open_default_apps_ui(void) {
    HINSTANCE r = ShellExecuteW(NULL, L"open", L"ms-settings:defaultapps?registeredAppUser=xImage", NULL, NULL, SW_SHOWNORMAL);
    if ((INT_PTR)r <= 32) {
        r = ShellExecuteW(NULL, L"open", L"ms-settings:defaultapps", NULL, NULL, SW_SHOWNORMAL);
    }
    return (INT_PTR)r > 32;
}

#endif /* XIMAGE_ASSOC_H */
