#include "ximage.h"
#include <winhttp.h>
#include <bcrypt.h>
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
    return *p == '"';
}

/* Extract one asset at a time. An uploader object or another asset must never supply its digest. */
static const char *asset_end(const char *p) {
    int depth = 0;
    bool quoted = false;
    for (; *p; ++p) {
        if (quoted && *p == '\\' && p[1]) { ++p; continue; }
        if (*p == '"') quoted = !quoted;
        if (!quoted && *p == '{') ++depth;
        if (!quoted && *p == '}' && --depth == 0) return p + 1;
    }
    return NULL;
}

bool xupdate_parse_release_json(const char *json, int cur_maj, int cur_min, int cur_pat,
                          XUpdateRelease *out_rel, bool installed) {
    if (!json || !out_rel) return false;
    memset(out_rel, 0, sizeof(*out_rel));
    if (!json_extract_string(json, "tag_name", out_rel->tag_name, sizeof(out_rel->tag_name))) return false;
    json_extract_string(json, "name", out_rel->title, sizeof(out_rel->title));
    json_extract_string(json, "body", out_rel->notes, sizeof(out_rel->notes));
    json_extract_string(json, "html_url", out_rel->html_url, sizeof(out_rel->html_url));
    const char *ver = out_rel->tag_name;
    if (*ver == 'v' || *ver == 'V') ++ver;
    if (!*ver || strspn(ver, "0123456789.") != strlen(ver)) return false;
    char expected[128];
#if defined(_M_ARM64) || defined(__aarch64__)
    snprintf(expected, sizeof(expected), installed ? "xImage-Setup-%s-arm64.exe" : "xImage-ARM64-%s-win.zip", ver);
#else
    snprintf(expected, sizeof(expected), installed ? "xImage-Setup-%s.exe" : "xImage-%s-win-x64.zip", ver);
#endif
    const char *assets = strstr(json, "\"assets\"");
    const char *scan = assets ? strchr(assets, '[') : NULL;
    if (scan) ++scan;
    while (scan) {
        scan += strspn(scan, " \t\r\n,");
        if (*scan == ']') break;
        if (*scan != '{') return false;
        const char *end = asset_end(scan);
        if (!end) return false;
        size_t len = (size_t)(end - scan);
        char *asset = (char *)malloc(len + 1);
        if (!asset) return false;
        memcpy(asset, scan, len);
        asset[len] = 0;
        char url[512] = {0};
        if (json_extract_string(asset, "browser_download_url", url, sizeof(url))) {
            const char *name = strrchr(url, '/');
            if (name && !_stricmp(name + 1, expected) && !_strnicmp(url, "https://github.com/", 19)) {
                strcpy_s(out_rel->asset_url, sizeof(out_rel->asset_url), url);
                strcpy_s(out_rel->asset_name, sizeof(out_rel->asset_name), name + 1);
                const char *size = strstr(asset, "\"size\"");
                if (size && (size = strchr(size + 6, ':'))) out_rel->asset_size = _strtoi64(size + 1, NULL, 10);
                char digest[80] = {0};
                if (json_extract_string(asset, "digest", digest, sizeof(digest)) &&
                    !strncmp(digest, "sha256:", 7) && strlen(digest + 7) == 64 &&
                    strspn(digest + 7, "0123456789abcdefABCDEF") == 64)
                    strcpy_s(out_rel->sha256, sizeof(out_rel->sha256), digest + 7);
                free(asset);
                break;
            }
        }
        free(asset);
        scan = end;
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
                    bool complete = false;
                    while (WinHttpQueryDataAvailable(hReq, &avail)) {
                        if (avail == 0) { complete = true; break; }
                        if (len + avail > 4 * 1024 * 1024) break;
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
                    ok = complete && xupdate_parse_release_json(buf, XIMAGE_VERSION_MAJOR, XIMAGE_VERSION_MINOR, XIMAGE_VERSION_PATCH,
                                                   out_rel, !g_settings.portable_mode && xsettings_installed_copy(false));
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

bool xupdate_verify_file(const wchar_t *path, const XUpdateRelease *rel) {
    if (!rel || rel->asset_size <= 0 || strlen(rel->sha256) != 64) return false;
    FILE *f = _wfopen(path, L"rb");
    if (!f) return false;
    BCRYPT_ALG_HANDLE alg = NULL;
    BCRYPT_HASH_HANDLE hash = NULL;
    bool ok = BCryptOpenAlgorithmProvider(&alg, BCRYPT_SHA256_ALGORITHM, NULL, 0) == 0 &&
              BCryptCreateHash(alg, &hash, NULL, 0, NULL, 0, 0) == 0;
    uint8_t buffer[32768], digest[32];
    size_t n;
    int64_t total = 0;
    while (ok && (n = fread(buffer, 1, sizeof(buffer), f)) != 0) {
        total += n;
        ok = total <= rel->asset_size && BCryptHashData(hash, buffer, (ULONG)n, 0) == 0;
    }
    ok = ok && feof(f) && !ferror(f) && total == rel->asset_size &&
         BCryptFinishHash(hash, digest, sizeof(digest), 0) == 0;
    if (hash) BCryptDestroyHash(hash);
    if (alg) BCryptCloseAlgorithmProvider(alg, 0);
    fclose(f);
    if (!ok) return false;
    char actual[65];
    for (int i = 0; i < 32; ++i) snprintf(actual + 2*i, 3, "%02x", digest[i]);
    return !_stricmp(actual, rel->sha256);
}

bool xupdate_download_asset(const XUpdateRelease *rel, wchar_t *out_local_path, size_t cap) {
    if (!rel || !out_local_path || !cap || !rel->asset_name[0] || strlen(rel->sha256) != 64 ||
        rel->asset_size <= 0 || rel->asset_size > 128 * 1024 * 1024 ||
        _strnicmp(rel->asset_url, "https://github.com/", 19)) return false;
    out_local_path[0] = 0;
    wchar_t tmp[MAX_PATH], url[512], name[128], path[MAX_PATH];
    DWORD len = GetTempPathW(MAX_PATH, tmp);
    if (!len || len >= MAX_PATH ||
        !MultiByteToWideChar(CP_UTF8, 0, rel->asset_url, -1, url, 512) ||
        !MultiByteToWideChar(CP_UTF8, 0, rel->asset_name, -1, name, 128) ||
        PathFindFileNameW(name) != name ||
        _snwprintf_s(path, MAX_PATH, _TRUNCATE, L"%s%lu-%llu-%s", tmp, GetCurrentProcessId(), GetTickCount64(), name) < 0 ||
        wcslen(path) >= cap) return false;
    HINTERNET session = WinHttpOpen(L"xImage/" XIMAGE_VERSION_STR, WINHTTP_ACCESS_TYPE_DEFAULT_PROXY, NULL, NULL, 0);
    if (!session) return false;
    WinHttpSetTimeouts(session, 8000, 8000, 10000, 30000);
    HINTERNET conn = WinHttpConnect(session, L"github.com", INTERNET_DEFAULT_HTTPS_PORT, 0);
    HINTERNET req = conn ? WinHttpOpenRequest(conn, L"GET", url + 18, NULL, WINHTTP_NO_REFERER,
                                              WINHTTP_DEFAULT_ACCEPT_TYPES, WINHTTP_FLAG_SECURE) : NULL;
    DWORD status = 0, size = sizeof(status);
    bool ok = req && WinHttpSendRequest(req, WINHTTP_NO_ADDITIONAL_HEADERS, 0, NULL, 0, 0, 0) &&
              WinHttpReceiveResponse(req, NULL) &&
              WinHttpQueryHeaders(req, WINHTTP_QUERY_STATUS_CODE | WINHTTP_QUERY_FLAG_NUMBER, NULL, &status, &size, NULL) &&
              status == 200;
    FILE *f = ok ? _wfopen(path, L"wbx") : NULL;
    if (f) {
        uint8_t chunk[32768];
        int64_t total = 0;
        for (;;) {
            DWORD rd = 0;
            if (!WinHttpReadData(req, chunk, sizeof(chunk), &rd)) { ok = false; break; }
            if (rd == 0) break;
            total += rd;
            if (total > rel->asset_size || fwrite(chunk, 1, rd, f) != rd) { ok = false; break; }
        }
        if (fclose(f) || total != rel->asset_size) ok = false;
        if (ok && xupdate_verify_file(path, rel)) wcscpy_s(out_local_path, cap, path);
        else DeleteFileW(path);
    }
    if (req) WinHttpCloseHandle(req);
    if (conn) WinHttpCloseHandle(conn);
    WinHttpCloseHandle(session);
    return out_local_path[0] != 0;
}

bool xupdate_create_apply_script(DWORD pid, wchar_t *out_script_path, size_t cap) {
    wchar_t tmp[MAX_PATH];
    DWORD len = GetTempPathW(MAX_PATH, tmp);
    if (!len || len >= MAX_PATH ||
        _snwprintf_s(out_script_path, cap, _TRUNCATE, L"%sxImage_apply_update_%lu_%llu.ps1",
                     tmp, pid, GetTickCount64()) < 0) return false;
    FILE *f = _wfopen(out_script_path, L"wbx");
    if (!f) return false;
    /* Paths are parameters so apostrophes, brackets and non-ASCII names stay literal. */
    fprintf(f, "param([string]$asset,[string]$exe,[string]$digest)\r\n"
               "$ErrorActionPreference = 'Stop'\r\n"
               "try {\r\n"
               "  if (Get-Process -Id %lu -ErrorAction SilentlyContinue) { Wait-Process -Id %lu -Timeout 60 }\r\n"
               "  if ((Get-FileHash -LiteralPath $asset -Algorithm SHA256).Hash -ne $digest) { throw 'Checksum mismatch' }\r\n"
               "  if ($asset.EndsWith('.zip')) {\r\n"
               "    $stage = Join-Path ([IO.Path]::GetDirectoryName($exe)) ([guid]::NewGuid().ToString('N'))\r\n"
               "    try {\r\n"
               "      Expand-Archive -LiteralPath $asset -DestinationPath $stage\r\n"
               "      [IO.File]::Replace((Join-Path $stage 'xImage.exe'), $exe, (Join-Path $stage 'previous.exe'))\r\n"
               "    } finally { if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force } }\r\n"
               "  } else {\r\n"
               "    $p = Start-Process -FilePath $asset -ArgumentList '/S --update' -WindowStyle Hidden -Wait -PassThru\r\n"
               "    if ($p.ExitCode -ne 0) { throw 'Installation failed' }\r\n"
               "  }\r\n"
               "  Start-Process -FilePath $exe\r\n"
               "} finally { Remove-Item -LiteralPath $asset,$PSCommandPath -Force -ErrorAction SilentlyContinue }\r\n",
               (unsigned long)pid, (unsigned long)pid);
    bool ok = !ferror(f);
    if (fclose(f)) ok = false;
    if (!ok) DeleteFileW(out_script_path);
    return ok;
}

bool xupdate_launch_installer(const wchar_t *asset_path, const XUpdateRelease *rel) {
    wchar_t exe_path[MAX_PATH], script_path[MAX_PATH];
    DWORD n = GetModuleFileNameW(NULL, exe_path, MAX_PATH);
    if (!n || n >= MAX_PATH || !xupdate_verify_file(asset_path, rel) ||
        !xupdate_create_apply_script(GetCurrentProcessId(), script_path, MAX_PATH)) {
        DeleteFileW(asset_path);
        return false;
    }
    wchar_t cmd[1280];
    _snwprintf_s(cmd, _countof(cmd), _TRUNCATE,
        L"powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%s\" \"%s\" \"%s\" %hs",
        script_path, asset_path, exe_path, rel->sha256);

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
    DeleteFileW(script_path);
    DeleteFileW(asset_path);
    return false;
}
