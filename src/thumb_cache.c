#include "ximage.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>
#include <wctype.h>

#define XTC_IDX_MAGIC        0x31495458u /* 'XTI1' */
#define XTC_IDX_VERSION      1u
#define XTC_DEFAULT_MAX_BYTES   (128ULL * 1024ULL * 1024ULL)
#define XTC_DEFAULT_MAX_ENTRIES 16000
#define XTC_TTL_SECONDS      (30u * 24u * 3600u)
#define XTC_MAX_BLOB_BYTES   (2u * 1024u * 1024u)
#define XTC_FLUSH_BATCH      64

typedef struct {
    uint32_t magic;
    uint32_t version;
    uint32_t count;
    uint32_t reserved;
} XThumbIdxHeader;

typedef struct {
    uint64_t hash1;
    uint64_t hash2;
    int64_t  file_size;
    uint64_t mtime;
    uint64_t data_offset;
    uint32_t data_size;
    int32_t  orig_w;
    int32_t  orig_h;
    uint32_t last_used;
    uint16_t flags;     /* 0=JPEG, 1=PNG */
    uint16_t max_px;
} XThumbIdxRec;

typedef struct {
    SRWLOCK lock;
    bool initialized;
    wchar_t cache_dir[MAX_PATH];
    wchar_t dat_path[MAX_PATH];
    wchar_t idx_path[MAX_PATH];

    HANDLE dat_handle;
    uint64_t dat_size;

    XThumbIdxRec *recs;
    int count;
    int cap;

    int32_t *ht_slots; /* index into recs[], -1 = empty */
    int ht_cap;        /* power of 2 */

    int dirty_writes;
    bool idx_dirty;

    uint64_t max_bytes;
    int max_entries;
} XThumbCache;

static XThumbCache g_tc = { SRWLOCK_INIT, false, {0}, {0}, {0}, INVALID_HANDLE_VALUE, 0, NULL, 0, 0, NULL, 0, 0, false, XTC_DEFAULT_MAX_BYTES, XTC_DEFAULT_MAX_ENTRIES };

static void hash_path_dual(const wchar_t *path, uint64_t *out_h1, uint64_t *out_h2) {
    uint64_t h1 = 14695981039346656037ULL;
    uint64_t h2 = 1099511628211ULL ^ 0x9E3779B97F4A7C15ULL;
    if (path) {
        for (const wchar_t *p = path; *p; p++) {
            wchar_t c = (wchar_t)towlower((wint_t)*p);
            if (c == L'/') c = L'\\';
            uint16_t u = (uint16_t)c;
            h1 ^= (uint64_t)(u & 0xFFu);
            h1 *= 1099511628211ULL;
            h1 ^= (uint64_t)(u >> 8);
            h1 *= 1099511628211ULL;

            h2 ^= (uint64_t)u + 0x9E3779B97F4A7C15ULL + (h2 << 6) + (h2 >> 2);
            h2 *= 0xBF58476D1CE4E5B9ULL;
        }
    }
    *out_h1 = h1;
    *out_h2 = h2;
}

static bool tc_ht_rebuild_locked(void) {
    int want = 256;
    while (want < g_tc.count * 2 + 64) want <<= 1;
    int32_t *slots = (int32_t *)malloc(sizeof(int32_t) * (size_t)want);
    if (!slots) return false;
    for (int i = 0; i < want; i++) slots[i] = -1;

    uint32_t mask = (uint32_t)(want - 1);
    for (int i = 0; i < g_tc.count; i++) {
        uint32_t idx = (uint32_t)(g_tc.recs[i].hash1 & mask);
        while (slots[idx] != -1) idx = (idx + 1u) & mask;
        slots[idx] = i;
    }

    free(g_tc.ht_slots);
    g_tc.ht_slots = slots;
    g_tc.ht_cap = want;
    return true;
}

static int tc_ht_find_locked(uint64_t h1, uint64_t h2) {
    if (!g_tc.ht_slots || g_tc.ht_cap <= 0) return -1;
    uint32_t mask = (uint32_t)(g_tc.ht_cap - 1);
    uint32_t idx = (uint32_t)(h1 & mask);
    for (int step = 0; step < g_tc.ht_cap; step++) {
        int32_t r = g_tc.ht_slots[idx];
        if (r < 0) return -1;
        if (g_tc.recs[r].hash1 == h1 && g_tc.recs[r].hash2 == h2) return r;
        idx = (idx + 1u) & mask;
    }
    return -1;
}

static bool tc_overlapped_read(HANDLE h, uint64_t offset, void *buf, DWORD len, HANDLE io_evt) {
    if (h == INVALID_HANDLE_VALUE || len == 0) return false;
    HANDLE local_evt = NULL;
    if (!io_evt) {
        local_evt = CreateEventW(NULL, TRUE, FALSE, NULL);
        if (!local_evt) return false;
        io_evt = local_evt;
    } else {
        ResetEvent(io_evt);
    }

    OVERLAPPED ov;
    memset(&ov, 0, sizeof(ov));
    ov.Offset = (DWORD)(offset & 0xFFFFFFFFULL);
    ov.OffsetHigh = (DWORD)(offset >> 32);
    ov.hEvent = io_evt;

    DWORD rd = 0;
    BOOL ok = ReadFile(h, buf, len, &rd, &ov);
    if (!ok) {
        if (GetLastError() == ERROR_IO_PENDING) {
            ok = GetOverlappedResult(h, &ov, &rd, TRUE);
        }
    }
    if (local_evt) CloseHandle(local_evt);
    return (ok != FALSE && rd == len);
}

static bool tc_overlapped_write(HANDLE h, uint64_t offset, const void *buf, DWORD len, HANDLE io_evt) {
    if (h == INVALID_HANDLE_VALUE || len == 0) return false;
    HANDLE local_evt = NULL;
    if (!io_evt) {
        local_evt = CreateEventW(NULL, TRUE, FALSE, NULL);
        if (!local_evt) return false;
        io_evt = local_evt;
    } else {
        ResetEvent(io_evt);
    }

    OVERLAPPED ov;
    memset(&ov, 0, sizeof(ov));
    ov.Offset = (DWORD)(offset & 0xFFFFFFFFULL);
    ov.OffsetHigh = (DWORD)(offset >> 32);
    ov.hEvent = io_evt;

    DWORD wr = 0;
    BOOL ok = WriteFile(h, buf, len, &wr, &ov);
    if (!ok) {
        if (GetLastError() == ERROR_IO_PENDING) {
            ok = GetOverlappedResult(h, &ov, &wr, TRUE);
        }
    }
    if (local_evt) CloseHandle(local_evt);
    return (ok != FALSE && wr == len);
}

static void tc_flush_index_locked(void) {
    if (!g_tc.initialized || !g_tc.idx_dirty || !g_tc.idx_path[0]) return;

    wchar_t tmp_path[MAX_PATH];
    _snwprintf_s(tmp_path, MAX_PATH, _TRUNCATE, L"%s.tmp", g_tc.idx_path);
    HANDLE hf = CreateFileW(tmp_path, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    if (hf == INVALID_HANDLE_VALUE) return;

    XThumbIdxHeader hdr;
    hdr.magic = XTC_IDX_MAGIC;
    hdr.version = XTC_IDX_VERSION;
    hdr.count = (uint32_t)g_tc.count;
    hdr.reserved = 0;

    DWORD wr = 0;
    bool ok = (WriteFile(hf, &hdr, sizeof(hdr), &wr, NULL) && wr == sizeof(hdr));
    if (ok && g_tc.count > 0) {
        DWORD bytes = (DWORD)((size_t)g_tc.count * sizeof(XThumbIdxRec));
        ok = (WriteFile(hf, g_tc.recs, bytes, &wr, NULL) && wr == bytes);
    }
    CloseHandle(hf);

    if (ok) {
        if (MoveFileExW(tmp_path, g_tc.idx_path, MOVEFILE_REPLACE_EXISTING)) {
            g_tc.idx_dirty = false;
            g_tc.dirty_writes = 0;
        } else {
            DeleteFileW(tmp_path);
        }
    } else {
        DeleteFileW(tmp_path);
    }
}

static bool tc_open_dat_locked(void) {
    if (g_tc.dat_handle != INVALID_HANDLE_VALUE) return true;
    g_tc.dat_handle = CreateFileW(
        g_tc.dat_path,
        GENERIC_READ | GENERIC_WRITE,
        FILE_SHARE_READ,
        NULL,
        OPEN_ALWAYS,
        FILE_ATTRIBUTE_NORMAL | FILE_FLAG_OVERLAPPED,
        NULL);
    if (g_tc.dat_handle == INVALID_HANDLE_VALUE) return false;
    LARGE_INTEGER li;
    if (GetFileSizeEx(g_tc.dat_handle, &li) && li.QuadPart >= 0) {
        g_tc.dat_size = (uint64_t)li.QuadPart;
    } else {
        g_tc.dat_size = 0;
    }
    return true;
}

static int cmp_rec_lru_desc(const void *a, const void *b) {
    const XThumbIdxRec *ra = (const XThumbIdxRec *)a;
    const XThumbIdxRec *rb = (const XThumbIdxRec *)b;
    if (ra->last_used < rb->last_used) return 1;
    if (ra->last_used > rb->last_used) return -1;
    if (ra->data_offset < rb->data_offset) return 1;
    if (ra->data_offset > rb->data_offset) return -1;
    return 0;
}

/* Rewrites live entries up to 75% of budget into fresh files so real disk space is reclaimed */
static void tc_compact_locked(HANDLE io_evt) {
    if (!g_tc.initialized || g_tc.dat_handle == INVALID_HANDLE_VALUE) return;

    uint32_t now = (uint32_t)time(NULL);
    uint64_t target_bytes = (g_tc.max_bytes * 3ULL) / 4ULL;
    if (target_bytes < 4096ULL) target_bytes = 4096ULL;
    int target_entries = (g_tc.max_entries * 3) / 4;
    if (target_entries < 1) target_entries = 1;

    /* 1. Filter expired / out-of-range records */
    int live = 0;
    for (int i = 0; i < g_tc.count; i++) {
        XThumbIdxRec *r = &g_tc.recs[i];
        if (r->data_size == 0 || r->data_size > XTC_MAX_BLOB_BYTES) continue;
        if (r->data_offset + r->data_size > g_tc.dat_size) continue;
        if (now > r->last_used && (now - r->last_used) > XTC_TTL_SECONDS) continue;
        if (live != i) g_tc.recs[live] = *r;
        live++;
    }

    /* 2. Sort newest-used first and keep within target bytes & entry count */
    if (live > 1) qsort(g_tc.recs, (size_t)live, sizeof(XThumbIdxRec), cmp_rec_lru_desc);

    wchar_t tmp_dat[MAX_PATH];
    _snwprintf_s(tmp_dat, MAX_PATH, _TRUNCATE, L"%s.tmp", g_tc.dat_path);
    HANDLE h_out = CreateFileW(tmp_dat, GENERIC_WRITE, 0, NULL, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, NULL);
    if (h_out == INVALID_HANDLE_VALUE) return;

    uint8_t *copy_buf = NULL;
    size_t copy_cap = 0;
    uint64_t new_off = 0;
    int kept = 0;

    for (int i = 0; i < live && kept < target_entries; i++) {
        XThumbIdxRec r = g_tc.recs[i];
        if (new_off + r.data_size > target_bytes && kept > 0) continue;
        if (r.data_size > copy_cap) {
            uint8_t *nb = (uint8_t *)realloc(copy_buf, r.data_size);
            if (!nb) break;
            copy_buf = nb;
            copy_cap = r.data_size;
        }
        if (!tc_overlapped_read(g_tc.dat_handle, r.data_offset, copy_buf, r.data_size, io_evt)) {
            continue;
        }
        DWORD wr = 0;
        if (!WriteFile(h_out, copy_buf, r.data_size, &wr, NULL) || wr != r.data_size) {
            break;
        }
        r.data_offset = new_off;
        new_off += r.data_size;
        g_tc.recs[kept++] = r;
    }

    free(copy_buf);
    CloseHandle(h_out);

    CloseHandle(g_tc.dat_handle);
    g_tc.dat_handle = INVALID_HANDLE_VALUE;

    if (MoveFileExW(tmp_dat, g_tc.dat_path, MOVEFILE_REPLACE_EXISTING)) {
        g_tc.count = kept;
        g_tc.dat_size = new_off;
        g_tc.idx_dirty = true;
        tc_ht_rebuild_locked();
        tc_flush_index_locked();
    } else {
        DeleteFileW(tmp_dat);
    }

    tc_open_dat_locked();
}

void xthumb_cache_set_limits(uint64_t max_bytes, int max_entries) {
    AcquireSRWLockExclusive(&g_tc.lock);
    g_tc.max_bytes = max_bytes >= 8192ULL ? max_bytes : XTC_DEFAULT_MAX_BYTES;
    g_tc.max_entries = max_entries >= 4 ? max_entries : XTC_DEFAULT_MAX_ENTRIES;
    ReleaseSRWLockExclusive(&g_tc.lock);
}

void xthumb_cache_init(const wchar_t *cache_dir) {
    xthumb_cache_shutdown();
    if (!cache_dir || !cache_dir[0]) return;

    AcquireSRWLockExclusive(&g_tc.lock);
    CreateDirectoryW(cache_dir, NULL);
    wcscpy_s(g_tc.cache_dir, MAX_PATH, cache_dir);
    _snwprintf_s(g_tc.dat_path, MAX_PATH, _TRUNCATE, L"%s\\xthumbs_v1.dat", cache_dir);
    _snwprintf_s(g_tc.idx_path, MAX_PATH, _TRUNCATE, L"%s\\xthumbs_v1.idx", cache_dir);

    g_tc.initialized = true;
    g_tc.count = 0;
    g_tc.cap = 0;
    g_tc.dirty_writes = 0;
    g_tc.idx_dirty = false;

    if (tc_open_dat_locked()) {
        HANDLE h_idx = CreateFileW(g_tc.idx_path, GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
        if (h_idx != INVALID_HANDLE_VALUE) {
            XThumbIdxHeader hdr;
            DWORD rd = 0;
            if (ReadFile(h_idx, &hdr, sizeof(hdr), &rd, NULL) && rd == sizeof(hdr) &&
                hdr.magic == XTC_IDX_MAGIC && hdr.version == XTC_IDX_VERSION &&
                hdr.count > 0 && hdr.count <= 200000u) {
                g_tc.recs = (XThumbIdxRec *)malloc(sizeof(XThumbIdxRec) * (size_t)hdr.count);
                if (g_tc.recs) {
                    DWORD bytes = (DWORD)((size_t)hdr.count * sizeof(XThumbIdxRec));
                    if (ReadFile(h_idx, g_tc.recs, bytes, &rd, NULL) && rd == bytes) {
                        uint32_t now = (uint32_t)time(NULL);
                        int valid = 0;
                        uint64_t live_bytes = 0;
                        for (uint32_t i = 0; i < hdr.count; i++) {
                            XThumbIdxRec *r = &g_tc.recs[i];
                            if (r->data_size == 0 || r->data_size > XTC_MAX_BLOB_BYTES) continue;
                            if (r->data_offset + r->data_size > g_tc.dat_size) continue;
                            if (now > r->last_used && (now - r->last_used) > XTC_TTL_SECONDS) continue;
                            if (valid != (int)i) g_tc.recs[valid] = *r;
                            live_bytes += r->data_size;
                            valid++;
                        }
                        g_tc.count = valid;
                        g_tc.cap = (int)hdr.count;
                        if (valid != (int)hdr.count) g_tc.idx_dirty = true;
                        tc_ht_rebuild_locked();

                        /* Reclaim wasted disk space or oversized cache on startup */
                        bool too_big = (g_tc.dat_size > g_tc.max_bytes) || (g_tc.count > g_tc.max_entries);
                        bool fragmented = (g_tc.dat_size > (8ULL * 1024ULL * 1024ULL) &&
                                           live_bytes * 100ULL < g_tc.dat_size * 65ULL);
                        if (too_big || fragmented) {
                            CloseHandle(h_idx);
                            h_idx = INVALID_HANDLE_VALUE;
                            tc_compact_locked(NULL);
                        }
                    } else {
                        free(g_tc.recs);
                        g_tc.recs = NULL;
                    }
                }
            }
            if (h_idx != INVALID_HANDLE_VALUE) CloseHandle(h_idx);
        } else if (g_tc.dat_size > 0) {
            /* Orphan data file with no index: truncate to reclaim disk space */
            CloseHandle(g_tc.dat_handle);
            g_tc.dat_handle = INVALID_HANDLE_VALUE;
            DeleteFileW(g_tc.dat_path);
            g_tc.dat_size = 0;
            tc_open_dat_locked();
        }
    }

    if (!g_tc.ht_slots) tc_ht_rebuild_locked();
    ReleaseSRWLockExclusive(&g_tc.lock);
}

void xthumb_cache_flush_index(void) {
    AcquireSRWLockExclusive(&g_tc.lock);
    tc_flush_index_locked();
    ReleaseSRWLockExclusive(&g_tc.lock);
}

void xthumb_cache_shutdown(void) {
    AcquireSRWLockExclusive(&g_tc.lock);
    if (g_tc.initialized) {
        tc_flush_index_locked();
        if (g_tc.dat_handle != INVALID_HANDLE_VALUE) {
            CloseHandle(g_tc.dat_handle);
            g_tc.dat_handle = INVALID_HANDLE_VALUE;
        }
        free(g_tc.recs);
        free(g_tc.ht_slots);
        g_tc.recs = NULL;
        g_tc.ht_slots = NULL;
        g_tc.count = 0;
        g_tc.cap = 0;
        g_tc.ht_cap = 0;
        g_tc.dat_size = 0;
        g_tc.dirty_writes = 0;
        g_tc.idx_dirty = false;
        g_tc.initialized = false;
    }
    ReleaseSRWLockExclusive(&g_tc.lock);
}

void xthumb_cache_clear(void) {
    AcquireSRWLockExclusive(&g_tc.lock);
    if (g_tc.dat_handle != INVALID_HANDLE_VALUE) {
        CloseHandle(g_tc.dat_handle);
        g_tc.dat_handle = INVALID_HANDLE_VALUE;
    }
    g_tc.count = 0;
    g_tc.dat_size = 0;
    g_tc.dirty_writes = 0;
    g_tc.idx_dirty = false;
    tc_ht_rebuild_locked();

    if (g_tc.cache_dir[0]) {
        wchar_t pattern[MAX_PATH];
        _snwprintf_s(pattern, MAX_PATH, _TRUNCATE, L"%s\\*", g_tc.cache_dir);
        WIN32_FIND_DATAW fd;
        HANDLE h = FindFirstFileW(pattern, &fd);
        if (h != INVALID_HANDLE_VALUE) {
            do {
                if (!(fd.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY)) {
                    wchar_t fp[MAX_PATH];
                    _snwprintf_s(fp, MAX_PATH, _TRUNCATE, L"%s\\%s", g_tc.cache_dir, fd.cFileName);
                    DeleteFileW(fp);
                }
            } while (FindNextFileW(h, &fd));
            FindClose(h);
        }
        if (g_tc.initialized) tc_open_dat_locked();
    }
    ReleaseSRWLockExclusive(&g_tc.lock);
}

bool xthumb_cache_lookup(const wchar_t *path, int64_t file_size, uint64_t mtime,
                         uint8_t **out_blob, uint32_t *out_size,
                         int *out_orig_w, int *out_orig_h, uint16_t *out_flags,
                         HANDLE io_evt) {
    if (!path || !out_blob || !out_size) return false;
    *out_blob = NULL;
    *out_size = 0;

    uint64_t h1 = 0, h2 = 0;
    hash_path_dual(path, &h1, &h2);

    AcquireSRWLockShared(&g_tc.lock);
    if (!g_tc.initialized || g_tc.dat_handle == INVALID_HANDLE_VALUE) {
        ReleaseSRWLockShared(&g_tc.lock);
        return false;
    }

    int idx = tc_ht_find_locked(h1, h2);
    if (idx < 0) {
        ReleaseSRWLockShared(&g_tc.lock);
        return false;
    }

    XThumbIdxRec *r = &g_tc.recs[idx];
    if (r->file_size != file_size || r->mtime != mtime ||
        r->data_size == 0 || r->data_size > XTC_MAX_BLOB_BYTES ||
        r->data_offset + r->data_size > g_tc.dat_size) {
        ReleaseSRWLockShared(&g_tc.lock);
        return false;
    }

    uint64_t off = r->data_offset;
    uint32_t sz = r->data_size;
    int ow = r->orig_w;
    int oh = r->orig_h;
    uint16_t fl = r->flags;

    /* Refresh LRU timestamp at most once per hour (no lock upgrade needed) */
    uint32_t now = (uint32_t)time(NULL);
    if (now > r->last_used + 3600u) {
        InterlockedExchange((volatile LONG *)&r->last_used, (LONG)now);
    }

    uint8_t *buf = (uint8_t *)malloc(sz);
    bool ok = false;
    if (buf) {
        ok = tc_overlapped_read(g_tc.dat_handle, off, buf, sz, io_evt);
        if (!ok) {
            free(buf);
            buf = NULL;
        }
    }
    ReleaseSRWLockShared(&g_tc.lock);

    if (!ok) return false;
    *out_blob = buf;
    *out_size = sz;
    if (out_orig_w) *out_orig_w = ow;
    if (out_orig_h) *out_orig_h = oh;
    if (out_flags) *out_flags = fl;
    return true;
}

void xthumb_cache_store(const wchar_t *path, int64_t file_size, uint64_t mtime,
                        const uint8_t *blob, uint32_t size,
                        int orig_w, int orig_h, uint16_t flags, uint16_t max_px,
                        HANDLE io_evt) {
    if (!path || !blob || size == 0 || size > XTC_MAX_BLOB_BYTES) return;

    uint64_t h1 = 0, h2 = 0;
    hash_path_dual(path, &h1, &h2);
    uint32_t now = (uint32_t)time(NULL);

    AcquireSRWLockExclusive(&g_tc.lock);
    if (!g_tc.initialized) {
        ReleaseSRWLockExclusive(&g_tc.lock);
        return;
    }
    if (g_tc.dat_handle == INVALID_HANDLE_VALUE && !tc_open_dat_locked()) {
        ReleaseSRWLockExclusive(&g_tc.lock);
        return;
    }

    int existing = tc_ht_find_locked(h1, h2);
    if (existing >= 0) {
        XThumbIdxRec *r = &g_tc.recs[existing];
        if (r->file_size == file_size && r->mtime == mtime && r->max_px >= max_px) {
            r->last_used = now;
            ReleaseSRWLockExclusive(&g_tc.lock);
            return;
        }
    }

    uint64_t write_off = g_tc.dat_size;
    if (!tc_overlapped_write(g_tc.dat_handle, write_off, blob, size, io_evt)) {
        ReleaseSRWLockExclusive(&g_tc.lock);
        return;
    }
    g_tc.dat_size = write_off + size;

    if (existing >= 0) {
        XThumbIdxRec *r = &g_tc.recs[existing];
        r->file_size = file_size;
        r->mtime = mtime;
        r->data_offset = write_off;
        r->data_size = size;
        r->orig_w = orig_w;
        r->orig_h = orig_h;
        r->last_used = now;
        r->flags = flags;
        r->max_px = max_px;
    } else {
        if (g_tc.count >= g_tc.cap) {
            int ncap = g_tc.cap ? g_tc.cap * 2 : 256;
            XThumbIdxRec *nrecs = (XThumbIdxRec *)realloc(g_tc.recs, sizeof(XThumbIdxRec) * (size_t)ncap);
            if (!nrecs) {
                ReleaseSRWLockExclusive(&g_tc.lock);
                return;
            }
            g_tc.recs = nrecs;
            g_tc.cap = ncap;
        }
        int ni = g_tc.count++;
        XThumbIdxRec *r = &g_tc.recs[ni];
        r->hash1 = h1;
        r->hash2 = h2;
        r->file_size = file_size;
        r->mtime = mtime;
        r->data_offset = write_off;
        r->data_size = size;
        r->orig_w = orig_w;
        r->orig_h = orig_h;
        r->last_used = now;
        r->flags = flags;
        r->max_px = max_px;

        if (!g_tc.ht_slots || g_tc.count * 2 >= g_tc.ht_cap) {
            tc_ht_rebuild_locked();
        } else {
            uint32_t mask = (uint32_t)(g_tc.ht_cap - 1);
            uint32_t slot = (uint32_t)(h1 & mask);
            while (g_tc.ht_slots[slot] != -1) slot = (slot + 1u) & mask;
            g_tc.ht_slots[slot] = ni;
        }
    }

    g_tc.idx_dirty = true;
    g_tc.dirty_writes++;

    if (g_tc.dat_size > g_tc.max_bytes || g_tc.count > g_tc.max_entries) {
        tc_compact_locked(io_evt);
    } else if (g_tc.dirty_writes >= XTC_FLUSH_BATCH) {
        tc_flush_index_locked();
    }

    ReleaseSRWLockExclusive(&g_tc.lock);
}

void xthumb_cache_stats(int *out_entries, uint64_t *out_bytes) {
    AcquireSRWLockShared(&g_tc.lock);
    if (out_entries) *out_entries = g_tc.count;
    if (out_bytes) *out_bytes = g_tc.dat_size;
    ReleaseSRWLockShared(&g_tc.lock);
}
