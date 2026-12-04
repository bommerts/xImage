#include "ximage.h"
#include <winhttp.h>
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void xupdate_parse_semver(const char *tag, int *maj, int *min, int *pat) {
    *maj = *min = *pat = 0;
    if (!tag) return;
    while (*tag == ' ' || *tag == 'v' || *tag == 'V') tag++;
    sscanf(tag, "%d.%d.%d", maj, min, pat);
}

bool xupdate_is_newer(int maj, int min, int pat, int cur_maj, int cur_min, int cur_pat) {
    if (maj != cur_maj) return maj > cur_maj;
    if (min != cur_min) return min > cur_min;
    return pat > cur_pat;
}

bool xupdate_should_check(bool enabled, int interval_hours, int64_t last_check_unix, int64_t now_unix, bool is_startup) {
    if (!enabled) return false;
    if (interval_hours <= 0) return is_startup; /* 0 = check on every launch */
    if (last_check_unix <= 0) return true;      /* never checked yet */
    if (now_unix < last_check_unix) return true; /* system clock moved backward */
    return (now_unix - last_check_unix) >= (int64_t)interval_hours * 3600;
}

static bool json_extract_string(const char *json, const char *key, char *out, size_t cap) {
    if (!json || !key || !out || cap == 0) return false;
    out[0] = 0;
    char pat[128];
    snprintf(pat, sizeof(pat), "\"%s\"", key);
    const char *p = strstr(json, pat);
    if (!p) return false;
    p += strlen(pat);
    while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') p++;
    if (*p != ':') return false;
    p++;
    while (*p == ' ' || *p == '\t' || *p == '\r' || *p == '\n') p++;
    if (*p != '"') return false;
    p++;

    size_t pos = 0;
    while (*p && *p != '"' && pos + 1 < cap) {
        if (*p == '\\' && p[1]) {
            p++;
            if (*p == 'n') out[pos++] = '\n';
            else if (*p == 'r') out[pos++] = '\r';
            else if (*p == 't') out[pos++] = '\t';
            else out[pos++] = *p;
            p++;
        } else {
            out[pos++] = *p++;
        }
    }
    out[pos] = 0;
    return true;
}

static bool ends_with_ci(const char *s, const char *suffix) {
    size_t sl = strlen(s), su = strlen(suffix);
    if (sl < su) return false;
    return _stricmp(s + sl - su, suffix) == 0;
}

static bool contains_ci(const char *hay, const char *needle) {
    if (!hay || !needle || !needle[0]) return false;
    size_t nlen = strlen(needle);
    for (const char *p = hay; *p; p++) {
        if (_strnicmp(p, needle, nlen) == 0) return true;
    }
    return false;
}

bool xupdate_parse_release_json(const char *json, int cur_maj, int cur_min, int cur_pat, XUpdateRelease *out_rel) {
    if (!json || !out_rel) return false;
    memset(out_rel, 0, sizeof(*out_rel));
    if (!json_extract_string(json, "tag_name", out_rel->tag_name, sizeof(out_rel->tag_name))) return false;
    json_extract_string(json, "name", out_rel->title, sizeof(out_rel->title));
    json_extract_string(json, "body", out_rel->notes, sizeof(out_rel->notes));
    json_extract_string(json, "html_url", out_rel->html_url, sizeof(out_rel->html_url));

    /* Prefer matching-arch standard Windows .zip (non-portable), falling back to matching .exe */
    const char *assets = strstr(json, "\"assets\"");
    if (assets) {
#if defined(_M_ARM64) || defined(__aarch64__)
        const bool want_arm64 = true;
#else
        const bool want_arm64 = false;
#endif
        int best_rank = -1;
        const char *scan = assets;
        while ((scan = strstr(scan, "\"browser_download_url\"")) != NULL) {
            char url[512] = {0};
            if (json_extract_string(scan, "browser_download_url", url, sizeof(url))) {
                const char *slash = strrchr(url, '/');
                const char *name = slash ? slash + 1 : "xImage-update.zip";
                bool is_zip = ends_with_ci(url, ".zip");
                bool is_exe = ends_with_ci(url, ".exe");
                bool is_win = contains_ci(name, "win") || is_exe;
                bool is_portable = contains_ci(name, "portable");
                bool is_arm64 = contains_ci(name, "arm64");

                if (want_arm64 != is_arm64) {
                    scan += 22;
                    continue;
                }

                int rank = -1;
                if (is_zip && is_win && !is_portable) rank = 4;
                else if (is_exe) rank = 3;
                else if (is_zip && is_win) rank = 2;
                else if (is_zip && !is_portable) rank = 1;

                if (rank > best_rank) {
                    best_rank = rank;
                    strcpy_s(out_rel->asset_url, sizeof(out_rel->asset_url), url);
                    strcpy_s(out_rel->asset_name, sizeof(out_rel->asset_name), name);
                }
            }
            scan += 22;
        }
    }

    xupdate_parse_semver(out_rel->tag_name, &out_rel->major, &out_rel->minor, &out_rel->patch);
    out_rel->update_available = xupdate_is_newer(out_rel->major, out_rel->minor, out_rel->patch, cur_maj, cur_min, cur_pat);
    return true;
}

static void add_github_auth_header(HINTERNET hReq) {
    wchar_t tok[256] = {0};
    DWORD n = GetEnvironmentVariableW(L"XIMAGE_GITHUB_TOKEN", tok, 256);
    if (n == 0) n = GetEnvironmentVariableW(L"GITHUB_TOKEN", tok, 256);
    if (n > 0 && n < 256) {
        wchar_t hdr[320];
        _snwprintf_s(hdr, 320, _TRUNCATE, L"Authorization: Bearer %s\r\n", tok);
        WinHttpAddRequestHeaders(hReq, hdr, (DWORD)-1, WINHTTP_ADDREQ_FLAG_ADD);
    }
}

bool xupdate_check_github(const wchar_t *owner, const wchar_t *repo, XUpdateRelease *out_rel) {
    if (!owner || !owner[0] || !repo || !repo[0] || !out_rel) return false;

    HINTERNET hSess = WinHttpOpen(L"xImage/" XIMAGE_VERSION_STR, WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, NULL, NULL, 0);
    if (!hSess) return false;
    WinHttpSetTimeouts(hSess, 8000, 8000, 10000, 15000);

    HINTERNET hConn = WinHttpConnect(hSess, L"api.github.com", INTERNET_DEFAULT_HTTPS_PORT, 0);
    if (!hConn) { WinHttpCloseHandle(hSess); return false; }

    wchar_t path[256];
    _snwprintf_s(path, 256, _TRUNCATE, L"/repos/%s/%s/releases/latest", owner, repo);
    HINTERNET hReq = WinHttpOpenRequest(hConn, L"GET", path, NULL, WINHTTP_NO_REFERER,
                                        WINHTTP_DEFAULT_ACCEPT_TYPES, WINHTTP_FLAG_SECURE);
    bool ok = false;
    if (hReq) {
        WinHttpAddRequestHeaders(hReq, L"Accept: application/vnd.github+json\r\n", (DWORD)-1, WINHTTP_ADDREQ_FLAG_ADD);
        add_github_auth_header(hReq);

        if (WinHttpSendRequest(hReq, WINHTTP_NO_ADDITIONAL_HEADERS, 0, NULL, 0, 0, 0) &&
            WinHttpReceiveResponse(hReq, NULL)) {
            DWORD status = 0, ssz = sizeof(status);
            WinHttpQueryHeaders(hReq, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER, NULL, &status, &ssz, NULL);
            if (status == 200) {
                size_t cap = 65536, len = 0;
                char *buf = (char *)malloc(cap);
                if (buf) {
                    DWORD avail = 0;
                    while (WinHttpQueryDataAvailable(hReq, &avail) && avail > 0) {
                        if (len + avail + 1 > cap) {
                            cap = (len + avail + 1) * 2;
                            char *nb = (char *)realloc(buf, cap);
                            if (!nb) break;
                            buf = nb;
                        }
                        DWORD rd = 0;
                        if (!WinHttpReadData(hReq, buf + len, avail, &rd) || rd == 0) break;
                        len += rd;
                    }
                    buf[len] = 0;
                    ok = xupdate_parse_release_json(buf, XIMAGE_VERSION_MAJOR, XIMAGE_VERSION_MINOR, XIMAGE_VERSION_PATCH, out_rel);
                    free(buf);
                }
            }
        }
        WinHttpCloseHandle(hReq);
    }

    WinHttpCloseHandle(hConn);
    WinHttpCloseHandle(hSess);
    return ok;
}

bool xupdate_download_asset(const XUpdateRelease *rel, wchar_t *out_local_path, size_t cap) {
    if (!rel || !rel->asset_url[0] || !out_local_path) return false;

    wchar_t wurl[512];
    MultiByteToWideChar(CP_UTF8, 0, rel->asset_url, -1, wurl, 512);

    URL_COMPONENTS uc;
    memset(&uc, 0, sizeof(uc));
    uc.dwStructSize = sizeof(uc);
    wchar_t host[256] = {0}, url_path[512] = {0};
    uc.lpszHostName = host; uc.dwHostNameLength = 256;
    uc.lpszUrlPath = url_path; uc.dwUrlPathLength = 512;
    if (!WinHttpCrackUrl(wurl, 0, 0, &uc)) return false;

    wchar_t tmp[MAX_PATH], wname[128];
    GetTempPathW(MAX_PATH, tmp);
    MultiByteToWideChar(CP_UTF8, 0, rel->asset_name[0] ? rel->asset_name : "xImage-update.zip", -1, wname, 128);
    _snwprintf_s(out_local_path, cap, _TRUNCATE, L"%s%s", tmp, wname);

    HINTERNET hSess = WinHttpOpen(L"xImage/" XIMAGE_VERSION_STR, WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, NULL, NULL, 0);
    if (!hSess) return false;
    HINTERNET hConn = WinHttpConnect(hSess, host, uc.nPort, 0);
    if (!hConn) { WinHttpCloseHandle(hSess); return false; }

    DWORD flags = (uc.nScheme == INTERNET_SCHEME_HTTPS) ? WINHTTP_FLAG_SECURE : 0;
    HINTERNET hReq = WinHttpOpenRequest(hConn, L"GET", url_path, NULL, WINHTTP_NO_REFERER, WINHTTP_DEFAULT_ACCEPT_TYPES, flags);
    bool ok = false;
    if (hReq) {
        add_github_auth_header(hReq);
        if (WinHttpSendRequest(hReq, WINHTTP_NO_ADDITIONAL_HEADERS, 0, NULL, 0, 0, 0) &&
            WinHttpReceiveResponse(hReq, NULL)) {
            DWORD status = 0, ssz = sizeof(status);
            WinHttpQueryHeaders(hReq, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER, NULL, &status, &ssz, NULL);
            if (status >= 200 && status < 300) {
                FILE *f = _wfopen(out_local_path, L"wb");
                if (f) {
                    uint8_t chunk[32768];
                    DWORD avail = 0;
                    while (WinHttpQueryDataAvailable(hReq, &avail) && avail > 0) {
                        while (avail > 0) {
                            DWORD to_read = avail > sizeof(chunk) ? (DWORD)sizeof(chunk) : avail;
                            DWORD rd = 0;
                            if (!WinHttpReadData(hReq, chunk, to_read, &rd) || rd == 0) break;
                            fwrite(chunk, 1, rd, f);
                            avail -= rd;
                        }
                    }
                    fclose(f);
                    ok = true;
                }
            }
        }
        WinHttpCloseHandle(hReq);
    }

    WinHttpCloseHandle(hConn);
    WinHttpCloseHandle(hSess);
    return ok;
}

bool xupdate_create_apply_script(const wchar_t *asset_path, const wchar_t *install_dir, const wchar_t *exe_path,
                                 DWORD pid, wchar_t *out_script_path, size_t cap) {
    wchar_t tmp[MAX_PATH];
    GetTempPathW(MAX_PATH, tmp);
    _snwprintf_s(out_script_path, cap, _TRUNCATE, L"%sxImage_apply_update_%u.ps1", tmp, GetTickCount());

    FILE *f = _wfopen(out_script_path, L"wb");
    if (!f) return false;

    const wchar_t *ext = PathFindExtensionW(asset_path);
    bool is_zip = (ext && _wcsicmp(ext, L".zip") == 0);

    char a_utf8[512], d_utf8[512], e_utf8[512];
    WideCharToMultiByte(CP_UTF8, 0, asset_path, -1, a_utf8, 512, NULL, NULL);
    WideCharToMultiByte(CP_UTF8, 0, install_dir, -1, d_utf8, 512, NULL, NULL);
    WideCharToMultiByte(CP_UTF8, 0, exe_path, -1, e_utf8, 512, NULL, NULL);

    fprintf(f, "$ErrorActionPreference = 'Stop'\r\n");
    fprintf(f, "try { Wait-Process -Id %lu -Timeout 15 -ErrorAction SilentlyContinue } catch {}\r\n", (unsigned long)pid);
    fprintf(f, "Start-Sleep -Milliseconds 600\r\n");
    if (is_zip) {
        fprintf(f, "Expand-Archive -Path '%s' -DestinationPath '%s' -Force\r\n", a_utf8, d_utf8);
        fprintf(f, "Start-Process -FilePath '%s'\r\n", e_utf8);
    } else if (strstr(a_utf8, "Setup") != NULL || strstr(a_utf8, "setup") != NULL) {
        fprintf(f, "Start-Process -FilePath '%s' -ArgumentList '/S' -Wait\r\n", a_utf8);
        fprintf(f, "Start-Process -FilePath '%s'\r\n", e_utf8);
    } else {
        fprintf(f, "Copy-Item -Path '%s' -Destination '%s' -Force\r\n", a_utf8, e_utf8);
        fprintf(f, "Start-Process -FilePath '%s'\r\n", e_utf8);
    }
    fclose(f);
    return true;
}

bool xupdate_launch_installer(const wchar_t *asset_path) {
    wchar_t exe_path[MAX_PATH], install_dir[MAX_PATH], script_path[MAX_PATH];
    GetModuleFileNameW(NULL, exe_path, MAX_PATH);
    wcscpy_s(install_dir, MAX_PATH, exe_path);
    PathRemoveFileSpecW(install_dir);

    if (!xupdate_create_apply_script(asset_path, install_dir, exe_path, GetCurrentProcessId(), script_path, MAX_PATH)) {
        return false;
    }

    wchar_t cmd[1024];
    _snwprintf_s(cmd, 1024, _TRUNCATE, L"powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%s\"", script_path);

    STARTUPINFOW si;
    PROCESS_INFORMATION pi;
    memset(&si, 0, sizeof(si));
    memset(&pi, 0, sizeof(pi));
    si.cb = sizeof(si);
    if (CreateProcessW(NULL, cmd, NULL, NULL, FALSE, CREATE_NO_WINDOW, NULL, NULL, &si, &pi)) {
        CloseHandle(pi.hThread);
        CloseHandle(pi.hProcess);
        return true;
    }
    return false;
}
