#include "ximage.h"
#include <shlobj.h>
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wctype.h>
#include <wchar.h>
#include <errno.h>
#include <winsqlite/winsqlite3.h>

XSettings g_settings;

static sqlite3 *db;
static sqlite3_stmt *get_meta, *put_meta;
static bool db_failed;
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
    s->esc_to_exit = true;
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
    s->update_check_interval_hours = (int)GetPrivateProfileIntW(L"General", L"UpdateIntervalHours", 24, ini);
    if (s->update_check_interval_hours < 0) s->update_check_interval_hours = 24;
    if (s->update_check_interval_hours > 8760) s->update_check_interval_hours = 8760;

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
    s->esc_to_exit = GetPrivateProfileIntW(L"General", L"EscToExit", 1, ini) != 0;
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

typedef struct {
    wchar_t *data;
    size_t len;
    size_t cap;
} WBuf;

static void wbuf_append(WBuf *b, const wchar_t *s) {
    if (!b || !s) return;
    size_t slen = wcslen(s);
    if (b->len + slen + 1 > b->cap) {
        size_t ncap = b->cap ? b->cap * 2 : 4096;
        while (ncap < b->len + slen + 1) ncap *= 2;
        wchar_t *nd = (wchar_t *)realloc(b->data, ncap * sizeof(wchar_t));
        if (!nd) return;
        b->data = nd;
        b->cap = ncap;
    }
    memcpy(b->data + b->len, s, slen * sizeof(wchar_t));
    b->len += slen;
    b->data[b->len] = 0;
}

static void wbuf_kv_str(WBuf *b, const wchar_t *k, const wchar_t *v) {
    wbuf_append(b, k);
    wbuf_append(b, L"=");
    wbuf_append(b, v ? v : L"");
    wbuf_append(b, L"\r\n");
}

static void wbuf_kv_int(WBuf *b, const wchar_t *k, int val) {
    wchar_t tmp[64];
    _snwprintf_s(tmp, 64, _TRUNCATE, L"%s=%d\r\n", k, val);
    wbuf_append(b, tmp);
}

void xsettings_save(const XSettings *s, const wchar_t *override_data_dir) {
    wchar_t ini[MAX_PATH];
    get_ini_path(ini, MAX_PATH, override_data_dir);

    WBuf wb = {0};
    wbuf_append(&wb, L"[General]\r\n");
    wbuf_kv_int(&wb, L"ThemeMode", (int)s->theme_mode);
    wbuf_kv_int(&wb, L"AutoUpdateEnabled", s->auto_update_enabled ? 1 : 0);
    wbuf_kv_int(&wb, L"EscToExit", s->esc_to_exit ? 1 : 0);
    wbuf_kv_str(&wb, L"GitHubOwner", s->github_owner);
    wbuf_kv_str(&wb, L"GitHubRepo", s->github_repo);
    wbuf_kv_int(&wb, L"UpdateIntervalHours", s->update_check_interval_hours);
    {
        wchar_t buf[64];
        _snwprintf_s(buf, 64, _TRUNCATE, L"%lld", (long long)s->last_update_check_unix);
        wbuf_kv_str(&wb, L"LastUpdateCheck", buf);
    }

    wbuf_append(&wb, L"\r\n[Browser]\r\n");
    wbuf_kv_int(&wb, L"ThumbSize", s->thumb_size);
    wbuf_kv_int(&wb, L"ShowFolders", s->show_folders ? 1 : 0);
    wbuf_kv_int(&wb, L"ShowHidden", s->show_hidden ? 1 : 0);
    wbuf_kv_int(&wb, L"SortField", (int)s->sort_field);
    wbuf_kv_int(&wb, L"SortDesc", s->sort_desc ? 1 : 0);
    wbuf_kv_str(&wb, L"LastFolder", s->last_folder);

    wbuf_append(&wb, L"\r\n[Viewer]\r\n");
    wbuf_kv_int(&wb, L"WheelAction", (int)s->wheel_action);
    wbuf_kv_int(&wb, L"SingleClickActual", s->single_click_actual_size ? 1 : 0);
    wbuf_kv_int(&wb, L"AutoRotateExif", s->auto_rotate_exif ? 1 : 0);
    wbuf_kv_int(&wb, L"SmoothScaling", s->smooth_scaling ? 1 : 0);
    wbuf_kv_int(&wb, L"FsShowFilename", s->fs_show_filename ? 1 : 0);
    wbuf_kv_int(&wb, L"WrapNav", s->wrap_navigation ? 1 : 0);

    wbuf_append(&wb, L"\r\n[Magnifier]\r\n");
    wbuf_kv_int(&wb, L"Enabled", s->magnifier_enabled ? 1 : 0);
    wbuf_kv_int(&wb, L"Size", s->magnifier_size);
    {
        wchar_t buf[64];
        _snwprintf_s(buf, 64, _TRUNCATE, L"%.2f", s->magnifier_zoom);
        wbuf_kv_str(&wb, L"Zoom", buf);
    }
    wbuf_kv_int(&wb, L"Shape", (int)s->magnifier_shape);

    wbuf_append(&wb, L"\r\n[Advanced]\r\n");
    wbuf_kv_int(&wb, L"DualMonitor", s->dual_monitor_preview ? 1 : 0);
    wbuf_kv_int(&wb, L"DualInstances", s->allow_dual_instances ? 1 : 0);
    wbuf_kv_int(&wb, L"JpegQuality", s->default_jpeg_quality);
    wbuf_kv_int(&wb, L"PreserveExif", s->preserve_exif ? 1 : 0);
    wbuf_kv_int(&wb, L"DefaultResample", (int)s->default_resample);

    wbuf_append(&wb, L"\r\n[Favorites]\r\n");
    wbuf_kv_int(&wb, L"Count", s->fav_count);
    for (int i = 0; i < s->fav_count; i++) {
        wchar_t key[32];
        _snwprintf_s(key, 32, _TRUNCATE, L"Fav%d", i);
        wbuf_kv_str(&wb, key, s->favorites[i]);
    }

    wbuf_append(&wb, L"\r\n[Editors]\r\n");
    wbuf_kv_int(&wb, L"Count", s->editor_count);
    for (int i = 0; i < s->editor_count; i++) {
        wchar_t k1[32], k2[32], k3[32];
        _snwprintf_s(k1, 32, _TRUNCATE, L"Name%d", i);
        _snwprintf_s(k2, 32, _TRUNCATE, L"Exe%d", i);
        _snwprintf_s(k3, 32, _TRUNCATE, L"Args%d", i);
        wbuf_kv_str(&wb, k1, s->editors[i].name);
        wbuf_kv_str(&wb, k2, s->editors[i].exe_path);
        wbuf_kv_str(&wb, k3, s->editors[i].args);
    }

    wbuf_append(&wb, L"\r\n[Window]\r\n");
    wbuf_kv_int(&wb, L"HasPlacement", s->has_win_placement ? 1 : 0);
    if (s->has_win_placement) {
        wbuf_kv_int(&wb, L"X", s->win_x);
        wbuf_kv_int(&wb, L"Y", s->win_y);
        wbuf_kv_int(&wb, L"Width", s->win_w);
        wbuf_kv_int(&wb, L"Height", s->win_h);
        wbuf_kv_int(&wb, L"Maximized", s->win_maximized ? 1 : 0);
    }

    /* Flush Win32 INI cache, then write UTF-16LE with BOM in one single I/O call */
    WritePrivateProfileStringW(NULL, NULL, NULL, ini);
    HANDLE hf = CreateFileW(ini, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    if (hf != INVALID_HANDLE_VALUE) {
        uint16_t bom = 0xFEFF;
        DWORD wr = 0;
        WriteFile(hf, &bom, sizeof(bom), &wr, NULL);
        if (wb.data && wb.len > 0) {
            WriteFile(hf, wb.data, (DWORD)(wb.len * sizeof(wchar_t)), &wr, NULL);
        }
        CloseHandle(hf);
    }
    WritePrivateProfileStringW(NULL, NULL, NULL, ini);
    free(wb.data);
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

/* Keep each edit in a row, so concurrent windows never save stale folder snapshots. */
static int path_compare(void *unused, int n, const void *a, int m, const void *b) {
    (void)unused;
    return CompareStringOrdinal(a, n / 2, b, m / 2, TRUE) - CSTR_EQUAL;
}

static bool db_exec(const char *sql) {
    return db && sqlite3_exec(db, sql, NULL, NULL, NULL) == SQLITE_OK;
}

bool xdb_begin(void) {
    if (!db_exec("BEGIN IMMEDIATE")) return false;
    db_failed = false;
    return true;
}

void xdb_cancel(void) {
    db_exec("ROLLBACK");
}

bool xdb_end(void) {
    if (!db_failed && db_exec("COMMIT")) return true;
    xdb_cancel();
    return false;
}

static bool db_bind(sqlite3_stmt *st, int i, const wchar_t *path) {
    return path && sqlite3_bind_text16(st, i, path, -1, SQLITE_TRANSIENT) == SQLITE_OK;
}

bool xdb_update(const wchar_t *path, bool tagged, int rating, int order, int fields) {
    if (!put_meta) return false;
    if (rating < 0) rating = 0;
    if (rating > 5) rating = 5;
    bool ok = db_bind(put_meta, 1, path) &&
              sqlite3_bind_int(put_meta, 2, tagged) == SQLITE_OK &&
              sqlite3_bind_int(put_meta, 3, rating) == SQLITE_OK &&
              sqlite3_bind_int(put_meta, 4, order) == SQLITE_OK &&
              sqlite3_bind_int(put_meta, 5, fields) == SQLITE_OK &&
              sqlite3_step(put_meta) == SQLITE_DONE;
    sqlite3_reset(put_meta);
    if (!ok) db_failed = true;
    return ok;
}

void xdb_set_meta(const wchar_t *path, bool tagged, int rating, int order) {
    xdb_update(path, tagged, rating, order, XDB_ALL);
}

static bool import_legacy(const wchar_t *dir) {
    sqlite3_stmt *st = NULL;
    if (sqlite3_prepare_v2(db, "PRAGMA user_version", -1, &st, NULL) != SQLITE_OK) return false;
    int version = sqlite3_step(st) == SQLITE_ROW ? sqlite3_column_int(st, 0) : -1;
    sqlite3_finalize(st);
    if (version != 0) return version == 1;

    wchar_t path[MAX_PATH];
    if (_snwprintf_s(path, MAX_PATH, _TRUNCATE, L"%s\\xImage_meta.db", dir) < 0) return false;
    FILE *f = _wfopen(path, L"rb");
    if (!f) return errno == ENOENT;
    uint32_t header[3];
    bool ok = fread(header, sizeof(header), 1, f) == 1 && header[0] == 0x584D4442 &&
              header[1] == 1 && header[2] <= 500000;
    XFileMeta item;
    for (uint32_t i = 0; ok && i < header[2]; ++i) {
        ok = fread(&item, sizeof(item), 1, f) == 1 &&
             wmemchr(item.file_path, 0, MAX_PATH) &&
             xdb_update(item.file_path, item.is_tagged, item.rating, item.custom_order, XDB_ALL);
    }
    fclose(f);
    return ok;
}

void xdb_init(const wchar_t *data_dir) {
    xdb_shutdown();
    CreateDirectoryW(data_dir, NULL);
    _snwprintf_s(g_thumb_dir, MAX_PATH, _TRUNCATE, L"%s\\thumbcache", data_dir);
    xthumb_cache_init(g_thumb_dir);
    wchar_t path[MAX_PATH];
    if (_snwprintf_s(path, MAX_PATH, _TRUNCATE, L"%s\\xImage_meta.sqlite", data_dir) < 0 ||
        sqlite3_open16(path, &db) != SQLITE_OK) goto fail;
    sqlite3_busy_timeout(db, 5000);
    /* Cap at 512 MiB with default 4 KiB pages. Reclaim empty pages on commit. */
    if (sqlite3_create_collation16(db, L"winpath", SQLITE_UTF16, NULL, path_compare) != SQLITE_OK ||
        !db_exec("PRAGMA page_size=4096; PRAGMA max_page_count=131072; PRAGMA auto_vacuum=FULL;"
                 "PRAGMA journal_mode=DELETE; PRAGMA journal_size_limit=0;") ||
        !xdb_begin() ||
        !db_exec("CREATE TABLE IF NOT EXISTS meta(path TEXT PRIMARY KEY COLLATE winpath,"
                 "tag INTEGER, rating INTEGER, position INTEGER) WITHOUT ROWID;"
                 "CREATE TRIGGER IF NOT EXISTS prune_update AFTER UPDATE ON meta "
                 "WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;"
                 "CREATE TRIGGER IF NOT EXISTS prune_insert AFTER INSERT ON meta "
                 "WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;") ||
        sqlite3_prepare_v2(db, "SELECT tag,rating,position FROM meta WHERE path=?1", -1, &get_meta, NULL) != SQLITE_OK ||
        sqlite3_prepare_v2(db, "INSERT INTO meta VALUES(?1,?2,?3,?4) ON CONFLICT(path) DO UPDATE SET "
                          "tag=CASE WHEN ?5&1 THEN ?2 ELSE tag END,"
                          "rating=CASE WHEN ?5&2 THEN ?3 ELSE rating END,"
                          "position=CASE WHEN ?5&4 THEN ?4 ELSE position END", -1, &put_meta, NULL) != SQLITE_OK ||
        !import_legacy(data_dir) || !db_exec("PRAGMA user_version=1") || !xdb_end()) goto fail;
    return;
fail:
    xdb_shutdown();
}

void xdb_shutdown(void) {
    xthumb_cache_shutdown();
    sqlite3_finalize(get_meta);
    sqlite3_finalize(put_meta);
    get_meta = put_meta = NULL;
    sqlite3_close(db);
    db = NULL;
}

void xdb_get_meta(const wchar_t *file_path, bool *tagged, int *rating, int *order) {
    bool found = get_meta && db_bind(get_meta, 1, file_path) && sqlite3_step(get_meta) == SQLITE_ROW;
    if (tagged) *tagged = found && sqlite3_column_int(get_meta, 0);
    if (rating) *rating = found ? sqlite3_column_int(get_meta, 1) : 0;
    if (order) *order = found ? sqlite3_column_int(get_meta, 2) : 0;
    if (get_meta) sqlite3_reset(get_meta);
}

static void change_path(const wchar_t *path, const wchar_t *new_path) {
    sqlite3_stmt *st = NULL;
    const char *sql = new_path ? "UPDATE OR REPLACE meta SET path=?2 WHERE path=?1" : "DELETE FROM meta WHERE path=?1";
    if (!db || sqlite3_prepare_v2(db, sql, -1, &st, NULL) != SQLITE_OK ||
        !db_bind(st, 1, path) || (new_path && !db_bind(st, 2, new_path)) ||
        sqlite3_step(st) != SQLITE_DONE) db_failed = true;
    sqlite3_finalize(st);
}

void xdb_rename_entry(const wchar_t *old_path, const wchar_t *new_path) {
    change_path(old_path, new_path);
}

void xdb_remove(const wchar_t *path) {
    change_path(path, NULL);
}

void xdb_clear_thumb_cache(void) {
    xthumb_cache_clear();
}

/* ==================== Windows File Associations (Open With / Default Apps) ==================== */

#include "ximage_assoc.h"

/* Older versions installed updates from a ZIP. Only repair the registered installation. */
bool xsettings_installed_copy(bool repair) {
    wchar_t dir[MAX_PATH], exe[MAX_PATH];
    DWORD bytes = sizeof(dir);
    if (RegGetValueW(HKEY_CURRENT_USER, XIMAGE_UNINSTALL_KEY, L"InstallLocation", RRF_RT_REG_SZ,
                     NULL, dir, &bytes) != ERROR_SUCCESS || !dir[0] ||
        !GetModuleFileNameW(NULL, exe, MAX_PATH) || !PathRemoveFileSpecW(exe) || _wcsicmp(exe, dir)) return false;
    if (!repair) return true;
    wchar_t ver[64] = {0};
    bytes = sizeof(ver);
    RegGetValueW(HKEY_CURRENT_USER, XIMAGE_UNINSTALL_KEY, L"DisplayVersion", RRF_RT_REG_SZ, NULL, ver, &bytes);
    if (_wcsicmp(ver, XIMAGE_VERSION_STR)) {
        wchar_t progs[MAX_PATH], link[MAX_PATH], target[MAX_PATH];
        if (SUCCEEDED(SHGetFolderPathW(NULL, CSIDL_PROGRAMS, NULL, 0, progs)) &&
            _snwprintf_s(link, MAX_PATH, _TRUNCATE, L"%s\\xImage\\Uninstall xImage.lnk", progs) > 0 &&
            _snwprintf_s(target, MAX_PATH, _TRUNCATE, L"%s\\xImage-Uninstall.exe", dir) > 0 &&
            PathFileExistsW(link) && PathFileExistsW(target)) {
            create_shortcut_lnk(link, target, dir, L"Uninstall xImage", L"--uninstall");
        }
        RegSetKeyValueW(HKEY_CURRENT_USER, XIMAGE_UNINSTALL_KEY, L"DisplayVersion", REG_SZ,
                        XIMAGE_VERSION_STR, sizeof(XIMAGE_VERSION_STR));
    }
    return true;
}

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
