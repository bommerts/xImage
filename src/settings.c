#include "ximage.h"
#include <shlobj.h>
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

XSettings g_settings;

static XFileMeta *g_meta_items = NULL;
static int g_meta_count = 0;
static int g_meta_cap = 0;
static wchar_t g_db_path[MAX_PATH] = {0};
static wchar_t g_thumb_dir[MAX_PATH] = {0};

static void get_exe_dir(wchar_t *out_dir, size_t cap) {
    GetModuleFileNameW(NULL, out_dir, (DWORD)cap);
    PathRemoveFileSpecW(out_dir);
}

bool xsettings_normalize_path(const wchar_t *in, wchar_t *out, size_t cap) {
    if (!in || !out || cap == 0) return false;

    /* Read and trim into a local buffer before touching out so in-place calls (in == out) are safe */
    const wchar_t *s = in;
    while (*s == L' ' || *s == L'\t' || *s == L'\r' || *s == L'\n' || *s == L'"') s++;

    wchar_t tmp[MAX_PATH] = {0};
    wcsncpy_s(tmp, MAX_PATH, s, _TRUNCATE);

    /* Trim trailing whitespace and quotes */
    size_t len = wcslen(tmp);
    while (len > 0 && (tmp[len - 1] == L' ' || tmp[len - 1] == L'\t' ||
                       tmp[len - 1] == L'\r' || tmp[len - 1] == L'\n' || tmp[len - 1] == L'"')) {
        tmp[--len] = 0;
    }
    if (len == 0) {
        out[0] = 0;
        return false;
    }

    for (size_t i = 0; i < len; i++) {
        if (tmp[i] == L'/') tmp[i] = L'\\';
    }

    wchar_t full[MAX_PATH] = {0};
    DWORD n = GetFullPathNameW(tmp, MAX_PATH, full, NULL);
    if (n > 0 && n < MAX_PATH) {
        wcsncpy_s(tmp, MAX_PATH, full, _TRUNCATE);
        len = wcslen(tmp);
    }
    wchar_t longp[MAX_PATH] = {0};
    DWORD ln = GetLongPathNameW(tmp, longp, MAX_PATH);
    if (ln > 0 && ln < MAX_PATH) {
        wcsncpy_s(tmp, MAX_PATH, longp, _TRUNCATE);
        len = wcslen(tmp);
    }

    /* Strip trailing backslash except for drive root like C:\ */
    while (len > 3 && tmp[len - 1] == L'\\') {
        tmp[--len] = 0;
    }
    if (len == 2 && tmp[1] == L':') {
        tmp[2] = L'\\';
        tmp[3] = 0;
    }

    wcsncpy_s(out, cap, tmp, _TRUNCATE);
    return out[0] != 0;
}

bool xsettings_get_parent_dir(const wchar_t *file_path, wchar_t *out_dir, size_t cap) {
    if (!out_dir || cap == 0) return false;
    wchar_t tmp[MAX_PATH] = {0};
    if (!xsettings_normalize_path(file_path, tmp, MAX_PATH)) {
        out_dir[0] = 0;
        return false;
    }
    if (!PathRemoveFileSpecW(tmp) || !tmp[0]) {
        out_dir[0] = 0;
        return false;
    }
    return xsettings_normalize_path(tmp, out_dir, cap);
}

void xsettings_init_defaults(XSettings *s) {
    memset(s, 0, sizeof(*s));
    s->theme_mode = THEME_SYSTEM; /* Follow System by default */
    s->auto_update_enabled = true;
    wcscpy_s(s->github_owner, 64, L"bommerts");
    wcscpy_s(s->github_repo, 64, L"xImage");
    s->update_check_interval_hours = 24;
    s->last_update_check_unix = 0;

    s->thumb_size = 160;
    s->show_folders = true;
    s->show_hidden = false;
    s->sort_field = SORT_NAME;
    s->sort_desc = false;

    if (FAILED(SHGetFolderPathW(NULL, CSIDL_MYPICTURES, NULL, 0, s->last_folder))) {
        wcscpy_s(s->last_folder, MAX_PATH, L"C:\\");
    }

    s->wheel_action = WHEEL_ZOOM;
    s->single_click_actual_size = true;
    s->auto_rotate_exif = true;
    s->smooth_scaling = true;
    s->fs_show_filename = true;
    s->wrap_navigation = true;

    s->magnifier_enabled = true;
    s->magnifier_size = 320;
    s->magnifier_zoom = 2.5;
    s->magnifier_shape = MAG_SQUARE;

    s->dual_monitor_preview = false;
    s->allow_dual_instances = true;
    s->default_jpeg_quality = 90;
    s->preserve_exif = true;
    s->default_resample = RESAMPLE_LANCZOS3;
    s->portable_mode = false;

    s->editor_count = 1;
    wcscpy_s(s->editors[0].name, 64, L"Microsoft Paint");
    wcscpy_s(s->editors[0].exe_path, MAX_PATH, L"mspaint.exe");
    wcscpy_s(s->editors[0].args, 128, L"\"{file}\"");

    s->has_win_placement = false;
    s->win_x = CW_USEDEFAULT;
    s->win_y = CW_USEDEFAULT;
    s->win_w = 1340;
    s->win_h = 840;
    s->win_maximized = false;
}

bool xsettings_detect_portable(const wchar_t *app_dir) {
    wchar_t p1[MAX_PATH], p2[MAX_PATH];
    _snwprintf_s(p1, MAX_PATH, _TRUNCATE, L"%s\\portable.txt", app_dir);
    _snwprintf_s(p2, MAX_PATH, _TRUNCATE, L"%s\\xImage.portable", app_dir);
    return (GetFileAttributesW(p1) != INVALID_FILE_ATTRIBUTES) ||
           (GetFileAttributesW(p2) != INVALID_FILE_ATTRIBUTES);
}

void xsettings_get_data_dir(wchar_t *out_dir, size_t cap, const wchar_t *override_app_dir) {
    wchar_t base[MAX_PATH];
    if (override_app_dir && override_app_dir[0]) {
        wcscpy_s(base, MAX_PATH, override_app_dir);
    } else {
        get_exe_dir(base, MAX_PATH);
    }

    if (xsettings_detect_portable(base)) {
        _snwprintf_s(out_dir, cap, _TRUNCATE, L"%s\\PortableData", base);
    } else {
        wchar_t appdata[MAX_PATH];
        if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_APPDATA, NULL, 0, appdata))) {
            _snwprintf_s(out_dir, cap, _TRUNCATE, L"%s\\xImage", appdata);
        } else {
            _snwprintf_s(out_dir, cap, _TRUNCATE, L"%s\\Data", base);
        }
    }
    CreateDirectoryW(out_dir, NULL);
}

static void get_ini_path(wchar_t *out_path, size_t cap, const wchar_t *override_data_dir) {
    wchar_t dir[MAX_PATH];
    if (override_data_dir && override_data_dir[0]) {
        wcscpy_s(dir, MAX_PATH, override_data_dir);
        CreateDirectoryW(dir, NULL);
    } else {
        xsettings_get_data_dir(dir, MAX_PATH, NULL);
    }
    _snwprintf_s(out_path, cap, _TRUNCATE, L"%s\\xImage.ini", dir);
}

void xsettings_load(XSettings *s, const wchar_t *override_data_dir) {
    xsettings_init_defaults(s);
    wchar_t exe_dir[MAX_PATH];
    get_exe_dir(exe_dir, MAX_PATH);
    s->portable_mode = xsettings_detect_portable(exe_dir);

    wchar_t ini[MAX_PATH];
    get_ini_path(ini, MAX_PATH, override_data_dir);
    if (GetFileAttributesW(ini) == INVALID_FILE_ATTRIBUTES) return;

    s->theme_mode = (XThemeMode)GetPrivateProfileIntW(L"General", L"ThemeMode", THEME_SYSTEM, ini);
    s->auto_update_enabled = GetPrivateProfileIntW(L"General", L"AutoUpdateEnabled", 1, ini) != 0;
    GetPrivateProfileStringW(L"General", L"GitHubOwner", L"bommerts", s->github_owner, 64, ini);
    GetPrivateProfileStringW(L"General", L"GitHubRepo", L"xImage", s->github_repo, 64, ini);
    s->update_check_interval_hours = GetPrivateProfileIntW(L"General", L"UpdateIntervalHours", 24, ini);

    wchar_t buf[64];
    GetPrivateProfileStringW(L"General", L"LastUpdateCheck", L"0", buf, 64, ini);
    s->last_update_check_unix = _wcstoi64(buf, NULL, 10);

    s->thumb_size = GetPrivateProfileIntW(L"Browser", L"ThumbSize", 160, ini);
    if (s->thumb_size < 96) s->thumb_size = 96;
    if (s->thumb_size > 300) s->thumb_size = 300;
    s->show_folders = GetPrivateProfileIntW(L"Browser", L"ShowFolders", 1, ini) != 0;
    s->show_hidden = GetPrivateProfileIntW(L"Browser", L"ShowHidden", 0, ini) != 0;
    s->sort_field = (XSortField)GetPrivateProfileIntW(L"Browser", L"SortField", SORT_NAME, ini);
    s->sort_desc = GetPrivateProfileIntW(L"Browser", L"SortDesc", 0, ini) != 0;
    GetPrivateProfileStringW(L"Browser", L"LastFolder", s->last_folder, s->last_folder, MAX_PATH, ini);

    s->wheel_action = (XWheelAction)GetPrivateProfileIntW(L"Viewer", L"WheelAction", WHEEL_ZOOM, ini);
    s->single_click_actual_size = GetPrivateProfileIntW(L"Viewer", L"SingleClickActual", 1, ini) != 0;
    s->auto_rotate_exif = GetPrivateProfileIntW(L"Viewer", L"AutoRotateExif", 1, ini) != 0;
    s->smooth_scaling = GetPrivateProfileIntW(L"Viewer", L"SmoothScaling", 1, ini) != 0;
    s->fs_show_filename = GetPrivateProfileIntW(L"Viewer", L"FsShowFilename", 1, ini) != 0;
    s->wrap_navigation = GetPrivateProfileIntW(L"Viewer", L"WrapNav", 1, ini) != 0;

    s->magnifier_enabled = GetPrivateProfileIntW(L"Magnifier", L"Enabled", 1, ini) != 0;
    s->magnifier_size = GetPrivateProfileIntW(L"Magnifier", L"Size", 320, ini);
    GetPrivateProfileStringW(L"Magnifier", L"Zoom", L"2.5", buf, 64, ini);
    s->magnifier_zoom = wcstod(buf, NULL);
    if (s->magnifier_zoom < 1.5 || s->magnifier_zoom > 8.0) s->magnifier_zoom = 2.5;
    s->magnifier_shape = (XMagShape)GetPrivateProfileIntW(L"Magnifier", L"Shape", MAG_SQUARE, ini);

    s->dual_monitor_preview = GetPrivateProfileIntW(L"Advanced", L"DualMonitor", 0, ini) != 0;
    s->allow_dual_instances = GetPrivateProfileIntW(L"Advanced", L"DualInstances", 1, ini) != 0;
    s->default_jpeg_quality = GetPrivateProfileIntW(L"Advanced", L"JpegQuality", 90, ini);
    s->preserve_exif = GetPrivateProfileIntW(L"Advanced", L"PreserveExif", 1, ini) != 0;
    s->default_resample = (XResampleAlg)GetPrivateProfileIntW(L"Advanced", L"DefaultResample", RESAMPLE_LANCZOS3, ini);

    s->fav_count = GetPrivateProfileIntW(L"Favorites", L"Count", 0, ini);
    if (s->fav_count > XIMAGE_MAX_FAVS) s->fav_count = XIMAGE_MAX_FAVS;
    for (int i = 0; i < s->fav_count; i++) {
        wchar_t key[32];
        _snwprintf_s(key, 32, _TRUNCATE, L"Fav%d", i);
        GetPrivateProfileStringW(L"Favorites", key, L"", s->favorites[i], MAX_PATH, ini);
    }

    int ec = GetPrivateProfileIntW(L"Editors", L"Count", -1, ini);
    if (ec >= 0) {
        if (ec > XIMAGE_MAX_EDITORS) ec = XIMAGE_MAX_EDITORS;
        s->editor_count = ec;
        for (int i = 0; i < ec; i++) {
            wchar_t k1[32], k2[32], k3[32];
            _snwprintf_s(k1, 32, _TRUNCATE, L"Name%d", i);
            _snwprintf_s(k2, 32, _TRUNCATE, L"Exe%d", i);
            _snwprintf_s(k3, 32, _TRUNCATE, L"Args%d", i);
            GetPrivateProfileStringW(L"Editors", k1, L"", s->editors[i].name, 64, ini);
            GetPrivateProfileStringW(L"Editors", k2, L"", s->editors[i].exe_path, MAX_PATH, ini);
            GetPrivateProfileStringW(L"Editors", k3, L"\"{file}\"", s->editors[i].args, 128, ini);
        }
    }

    s->has_win_placement = GetPrivateProfileIntW(L"Window", L"HasPlacement", 0, ini) != 0;
    if (s->has_win_placement) {
        s->win_x = (int)GetPrivateProfileIntW(L"Window", L"X", CW_USEDEFAULT, ini);
        s->win_y = (int)GetPrivateProfileIntW(L"Window", L"Y", CW_USEDEFAULT, ini);
        s->win_w = (int)GetPrivateProfileIntW(L"Window", L"Width", 1340, ini);
        s->win_h = (int)GetPrivateProfileIntW(L"Window", L"Height", 840, ini);
        s->win_maximized = GetPrivateProfileIntW(L"Window", L"Maximized", 0, ini) != 0;
        if (s->win_w < 640) s->win_w = 640;
        if (s->win_h < 420) s->win_h = 420;
    }
}

static void write_ini_int(const wchar_t *sec, const wchar_t *key, int val, const wchar_t *ini) {
    wchar_t buf[32];
    _snwprintf_s(buf, 32, _TRUNCATE, L"%d", val);
    WritePrivateProfileStringW(sec, key, buf, ini);
}

void xsettings_save(const XSettings *s, const wchar_t *override_data_dir) {
    wchar_t ini[MAX_PATH];
    get_ini_path(ini, MAX_PATH, override_data_dir);

    write_ini_int(L"General", L"ThemeMode", (int)s->theme_mode, ini);
    write_ini_int(L"General", L"AutoUpdateEnabled", s->auto_update_enabled ? 1 : 0, ini);
    WritePrivateProfileStringW(L"General", L"GitHubOwner", s->github_owner, ini);
    WritePrivateProfileStringW(L"General", L"GitHubRepo", s->github_repo, ini);
    write_ini_int(L"General", L"UpdateIntervalHours", s->update_check_interval_hours, ini);

    wchar_t buf[64];
    _snwprintf_s(buf, 64, _TRUNCATE, L"%lld", (long long)s->last_update_check_unix);
    WritePrivateProfileStringW(L"General", L"LastUpdateCheck", buf, ini);

    write_ini_int(L"Browser", L"ThumbSize", s->thumb_size, ini);
    write_ini_int(L"Browser", L"ShowFolders", s->show_folders ? 1 : 0, ini);
    write_ini_int(L"Browser", L"ShowHidden", s->show_hidden ? 1 : 0, ini);
    write_ini_int(L"Browser", L"SortField", (int)s->sort_field, ini);
    write_ini_int(L"Browser", L"SortDesc", s->sort_desc ? 1 : 0, ini);
    WritePrivateProfileStringW(L"Browser", L"LastFolder", s->last_folder, ini);

    write_ini_int(L"Viewer", L"WheelAction", (int)s->wheel_action, ini);
    write_ini_int(L"Viewer", L"SingleClickActual", s->single_click_actual_size ? 1 : 0, ini);
    write_ini_int(L"Viewer", L"AutoRotateExif", s->auto_rotate_exif ? 1 : 0, ini);
    write_ini_int(L"Viewer", L"SmoothScaling", s->smooth_scaling ? 1 : 0, ini);
    write_ini_int(L"Viewer", L"FsShowFilename", s->fs_show_filename ? 1 : 0, ini);
    write_ini_int(L"Viewer", L"WrapNav", s->wrap_navigation ? 1 : 0, ini);

    write_ini_int(L"Magnifier", L"Enabled", s->magnifier_enabled ? 1 : 0, ini);
    write_ini_int(L"Magnifier", L"Size", s->magnifier_size, ini);
    _snwprintf_s(buf, 64, _TRUNCATE, L"%.2f", s->magnifier_zoom);
    WritePrivateProfileStringW(L"Magnifier", L"Zoom", buf, ini);
    write_ini_int(L"Magnifier", L"Shape", (int)s->magnifier_shape, ini);

    write_ini_int(L"Advanced", L"DualMonitor", s->dual_monitor_preview ? 1 : 0, ini);
    write_ini_int(L"Advanced", L"DualInstances", s->allow_dual_instances ? 1 : 0, ini);
    write_ini_int(L"Advanced", L"JpegQuality", s->default_jpeg_quality, ini);
    write_ini_int(L"Advanced", L"PreserveExif", s->preserve_exif ? 1 : 0, ini);
    write_ini_int(L"Advanced", L"DefaultResample", (int)s->default_resample, ini);

    write_ini_int(L"Favorites", L"Count", s->fav_count, ini);
    for (int i = 0; i < s->fav_count; i++) {
        wchar_t key[32];
        _snwprintf_s(key, 32, _TRUNCATE, L"Fav%d", i);
        WritePrivateProfileStringW(L"Favorites", key, s->favorites[i], ini);
    }

    write_ini_int(L"Editors", L"Count", s->editor_count, ini);
    for (int i = 0; i < s->editor_count; i++) {
        wchar_t k1[32], k2[32], k3[32];
        _snwprintf_s(k1, 32, _TRUNCATE, L"Name%d", i);
        _snwprintf_s(k2, 32, _TRUNCATE, L"Exe%d", i);
        _snwprintf_s(k3, 32, _TRUNCATE, L"Args%d", i);
        WritePrivateProfileStringW(L"Editors", k1, s->editors[i].name, ini);
        WritePrivateProfileStringW(L"Editors", k2, s->editors[i].exe_path, ini);
        WritePrivateProfileStringW(L"Editors", k3, s->editors[i].args, ini);
    }

    write_ini_int(L"Window", L"HasPlacement", s->has_win_placement ? 1 : 0, ini);
    if (s->has_win_placement) {
        write_ini_int(L"Window", L"X", s->win_x, ini);
        write_ini_int(L"Window", L"Y", s->win_y, ini);
        write_ini_int(L"Window", L"Width", s->win_w, ini);
        write_ini_int(L"Window", L"Height", s->win_h, ini);
        write_ini_int(L"Window", L"Maximized", s->win_maximized ? 1 : 0, ini);
    }
}

void xsettings_set_portable(XSettings *s, bool enabled, const wchar_t *override_app_dir) {
    wchar_t base[MAX_PATH];
    if (override_app_dir && override_app_dir[0]) wcscpy_s(base, MAX_PATH, override_app_dir);
    else get_exe_dir(base, MAX_PATH);

    wchar_t marker[MAX_PATH];
    _snwprintf_s(marker, MAX_PATH, _TRUNCATE, L"%s\\portable.txt", base);
    if (enabled) {
        FILE *f = _wfopen(marker, L"wb");
        if (f) {
            fputs("xImage Portable Mode Enabled\r\n", f);
            fclose(f);
        }
    } else {
        DeleteFileW(marker);
    }

    s->portable_mode = enabled;
    wchar_t data_dir[MAX_PATH];
    xsettings_get_data_dir(data_dir, MAX_PATH, base);
    xsettings_save(s, data_dir);
}

/* ==================== File Metadata Database (Tags, Ratings, Order) ==================== */

static void xdb_save_file(void) {
    if (!g_db_path[0]) return;
    FILE *f = _wfopen(g_db_path, L"wb");
    if (!f) return;
    uint32_t magic = 0x584D4442; /* 'XMDB' */
    uint32_t ver = 1;
    uint32_t cnt = (uint32_t)g_meta_count;
    fwrite(&magic, sizeof(magic), 1, f);
    fwrite(&ver, sizeof(ver), 1, f);
    fwrite(&cnt, sizeof(cnt), 1, f);
    if (cnt > 0) {
        fwrite(g_meta_items, sizeof(XFileMeta), cnt, f);
    }
    fclose(f);
}

void xdb_init(const wchar_t *data_dir) {
    xdb_shutdown();
    CreateDirectoryW(data_dir, NULL);
    _snwprintf_s(g_db_path, MAX_PATH, _TRUNCATE, L"%s\\xImage_meta.db", data_dir);
    _snwprintf_s(g_thumb_dir, MAX_PATH, _TRUNCATE, L"%s\\thumbcache", data_dir);
    CreateDirectoryW(g_thumb_dir, NULL);

    FILE *f = _wfopen(g_db_path, L"rb");
    if (!f) return;
    uint32_t magic = 0, ver = 0, cnt = 0;
    if (fread(&magic, sizeof(magic), 1, f) == 1 && magic == 0x584D4442 &&
        fread(&ver, sizeof(ver), 1, f) == 1 && ver == 1 &&
        fread(&cnt, sizeof(cnt), 1, f) == 1 && cnt < 500000) {
        g_meta_items = (XFileMeta *)malloc(sizeof(XFileMeta) * (cnt + 16));
        if (g_meta_items) {
            g_meta_cap = (int)cnt + 16;
            g_meta_count = (int)fread(g_meta_items, sizeof(XFileMeta), cnt, f);
        }
    }
    fclose(f);
}

void xdb_shutdown(void) {
    free(g_meta_items);
    g_meta_items = NULL;
    g_meta_count = 0;
    g_meta_cap = 0;
}

static int xdb_find_index(const wchar_t *file_path) {
    for (int i = 0; i < g_meta_count; i++) {
        if (_wcsicmp(g_meta_items[i].file_path, file_path) == 0) return i;
    }
    return -1;
}

void xdb_get_meta(const wchar_t *file_path, bool *is_tagged, int *rating, int *custom_order) {
    int idx = xdb_find_index(file_path);
    if (idx >= 0) {
        if (is_tagged) *is_tagged = g_meta_items[idx].is_tagged;
        if (rating) *rating = g_meta_items[idx].rating;
        if (custom_order) *custom_order = g_meta_items[idx].custom_order;
    } else {
        if (is_tagged) *is_tagged = false;
        if (rating) *rating = 0;
        if (custom_order) *custom_order = 0;
    }
}

void xdb_set_meta(const wchar_t *file_path, bool is_tagged, int rating, int custom_order) {
    if (rating < 0) rating = 0;
    if (rating > 5) rating = 5;
    int idx = xdb_find_index(file_path);
    if (idx < 0) {
        if (g_meta_count >= g_meta_cap) {
            int new_cap = g_meta_cap ? g_meta_cap * 2 : 64;
            XFileMeta *tmp = (XFileMeta *)realloc(g_meta_items, sizeof(XFileMeta) * new_cap);
            if (!tmp) return;
            g_meta_items = tmp;
            g_meta_cap = new_cap;
        }
        idx = g_meta_count++;
        memset(&g_meta_items[idx], 0, sizeof(XFileMeta));
        wcscpy_s(g_meta_items[idx].file_path, MAX_PATH, file_path);
    }
    g_meta_items[idx].is_tagged = is_tagged;
    g_meta_items[idx].rating = rating;
    g_meta_items[idx].custom_order = custom_order;
    xdb_save_file();
}

void xdb_rename_entry(const wchar_t *old_path, const wchar_t *new_path) {
    int idx = xdb_find_index(old_path);
    if (idx >= 0) {
        wcscpy_s(g_meta_items[idx].file_path, MAX_PATH, new_path);
        xdb_save_file();
    }
}

void xdb_clear_thumb_cache(void) {
    if (!g_thumb_dir[0]) return;
    wchar_t pattern[MAX_PATH];
    _snwprintf_s(pattern, MAX_PATH, _TRUNCATE, L"%s\\*", g_thumb_dir);
    WIN32_FIND_DATAW fd;
    HANDLE h = FindFirstFileW(pattern, &fd);
    if (h != INVALID_HANDLE_VALUE) {
        do {
            if (!(fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)) {
                wchar_t fp[MAX_PATH];
                _snwprintf_s(fp, MAX_PATH, _TRUNCATE, L"%s\\%s", g_thumb_dir, fd.cFileName);
                DeleteFileW(fp);
            }
        } while (FindNextFileW(h, &fd));
        FindClose(h);
    }
}

/* ==================== Windows File Associations (Open With / Default Apps) ==================== */

#include "ximage_assoc.h"

bool xsettings_register_file_assocs(const wchar_t *override_exe_path, const wchar_t *override_software_root) {
    wchar_t exe[MAX_PATH] = {0};
    if (override_exe_path && override_exe_path[0]) {
        wcscpy_s(exe, MAX_PATH, override_exe_path);
    } else {
        GetModuleFileNameW(NULL, exe, MAX_PATH);
    }
    bool is_prod = (!override_software_root || !override_software_root[0]);
    const wchar_t *root = is_prod ? L"Software" : override_software_root;
    return xassoc_register_ex(exe, root, is_prod);
}

void xsettings_unregister_file_assocs(const wchar_t *override_software_root) {
    bool is_prod = (!override_software_root || !override_software_root[0]);
    const wchar_t *root = is_prod ? L"Software" : override_software_root;
    xassoc_unregister_ex(root, is_prod);
}

bool xsettings_open_default_apps(void) {
    return xassoc_open_default_apps_ui();
}
