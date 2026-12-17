use super::*;
pub static mut g_tc: XThumbCache = XThumbCache {
    lock: unsafe { std::mem::zeroed::<_RTL_SRWLOCK>() },
    initialized: false,
    cache_dir: unsafe { std::mem::zeroed::<[u16; 260]>() },
    dat_path: unsafe { std::mem::zeroed::<[u16; 260]>() },
    idx_path: unsafe { std::mem::zeroed::<[u16; 260]>() },
    dat_handle: (((-1i32) as i64) as *mut c_void),
    dat_size: 0u64,
    recs: std::ptr::null_mut::<XThumbIdxRec>(),
    count: 0i32,
    cap: 0i32,
    ht_slots: std::ptr::null_mut::<i32>(),
    ht_cap: 0i32,
    dirty_writes: 0i32,
    idx_dirty: false,
    max_bytes: ((128u64 * 1024u64) * 1024u64),
    max_entries: 16000i32,
};

pub unsafe extern "C" fn hash_path_dual(path: *mut u16, out_h1: *mut u64, out_h2: *mut u64) {
    let mut h1: u64 = 14695981039346656037u64;
    let mut h2: u64 = 1099511628211u64 ^ 11400714819323198485u64;
    if !(path).is_null() {
        {
            let mut p: *mut u16 = path;
            while (*p) != 0 {
                {
                    let mut c: u16 = towlower(*p);
                    if (c as i32) == 47i32 {
                        c = 92u16;
                    }
                    let u: u16 = c;
                    h1 ^= ((u as u32) & 255u32) as u64;
                    h1 = h1.wrapping_mul(1099511628211u64);
                    h1 ^= ((u as i32) >> 8i32) as u64;
                    h1 = h1.wrapping_mul(1099511628211u64);
                    h2 ^= (u as u64)
                        .wrapping_add(11400714819323198485)
                        .wrapping_add(h2 << 6)
                        .wrapping_add(h2 >> 2);
                    h2 = h2.wrapping_mul(13787848793156543929u64);
                }
                ({
                    let place = std::ptr::addr_of_mut!(p);
                    let prev = *place;
                    *place = prev.wrapping_offset(1);
                    prev
                });
            }
        }
    }
    (*out_h1) = h1;
    (*out_h2) = h2;
}

pub unsafe extern "C" fn tc_ht_rebuild_locked() -> bool {
    let mut want: i32 = 256i32;
    while want < ((g_tc.count * 2i32) + 64i32) {
        want <<= 1i32;
    }
    let slots: *mut i32 = (malloc(4u64 * (want as u64))) as *mut i32;
    if (slots).is_null() {
        return false;
    }
    {
        let mut i: i32 = 0i32;
        while i < want {
            {
                (*(slots).offset((i) as isize)) = -1i32;
            }
            i += 1;
        }
    }
    let mask: u32 = (want - 1i32) as u32;
    {
        let mut i: i32 = 0i32;
        while i < g_tc.count {
            {
                let mut idx: u32 =
                    ((*(g_tc.recs).offset((i) as isize)).hash1 & (mask as u64)) as u32;
                while (*(slots).offset((idx) as isize)) != (-1i32) {
                    idx = (idx + 1u32) & mask;
                }
                (*(slots).offset((idx) as isize)) = i;
            }
            i += 1;
        }
    }
    free((g_tc.ht_slots) as *mut c_void);
    g_tc.ht_slots = slots;
    g_tc.ht_cap = want;
    return true;
}

pub unsafe extern "C" fn tc_ht_find_locked(h1: u64, h2: u64) -> i32 {
    if ((g_tc.ht_slots).is_null()) || (g_tc.ht_cap <= 0i32) {
        return -1i32;
    }
    let mask: u32 = (g_tc.ht_cap - 1i32) as u32;
    let mut idx: u32 = (h1 & (mask as u64)) as u32;
    {
        let mut step: i32 = 0i32;
        while step < g_tc.ht_cap {
            {
                let r: i32 = *(g_tc.ht_slots).offset((idx) as isize);
                if r < 0i32 {
                    return -1i32;
                }
                if ((*(g_tc.recs).offset((r) as isize)).hash1 == h1)
                    && ((*(g_tc.recs).offset((r) as isize)).hash2 == h2)
                {
                    return r;
                }
                idx = (idx + 1u32) & mask;
            }
            step += 1;
        }
    }
    return -1i32;
}

pub unsafe extern "C" fn tc_overlapped_read(
    h: *mut c_void,
    offset: u64,
    buf: *mut c_void,
    len: u32,
    mut io_evt: *mut c_void,
) -> bool {
    if (h == (((-1i32) as i64) as *mut c_void)) || (len == 0u32) {
        return false;
    }
    let mut local_evt: *mut c_void = std::ptr::null_mut::<c_void>();
    if (io_evt).is_null() {
        local_evt = CreateEventW(
            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
            1i32,
            0i32,
            std::ptr::null_mut::<u16>(),
        );
        if (local_evt).is_null() {
            return false;
        }
        io_evt = local_evt;
    } else {
        ResetEvent(io_evt);
    }
    let mut ov: _OVERLAPPED = unsafe { std::mem::zeroed::<_OVERLAPPED>() };
    memset(
        (std::ptr::addr_of_mut!(ov)) as *mut c_void,
        0i32,
        32u64 as usize,
    );
    ov.inner2.inner0.Offset = (offset & 4294967295u64) as u32;
    ov.inner2.inner0.OffsetHigh = (offset >> 32i32) as u32;
    ov.hEvent = io_evt;
    let mut rd: u32 = 0u32;
    let mut ok: i32 = ReadFile(
        h,
        buf,
        len,
        std::ptr::addr_of_mut!(rd),
        std::ptr::addr_of_mut!(ov),
    );
    if !(ok != 0) {
        if GetLastError() == 997u32 {
            ok = GetOverlappedResult(
                h,
                std::ptr::addr_of_mut!(ov),
                std::ptr::addr_of_mut!(rd),
                1i32,
            );
        }
    }
    if !(local_evt).is_null() {
        CloseHandle(local_evt);
    }
    return (ok != 0i32) && (rd == len);
}

pub unsafe extern "C" fn tc_overlapped_write(
    h: *mut c_void,
    offset: u64,
    buf: *mut c_void,
    len: u32,
    mut io_evt: *mut c_void,
) -> bool {
    if (h == (((-1i32) as i64) as *mut c_void)) || (len == 0u32) {
        return false;
    }
    let mut local_evt: *mut c_void = std::ptr::null_mut::<c_void>();
    if (io_evt).is_null() {
        local_evt = CreateEventW(
            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
            1i32,
            0i32,
            std::ptr::null_mut::<u16>(),
        );
        if (local_evt).is_null() {
            return false;
        }
        io_evt = local_evt;
    } else {
        ResetEvent(io_evt);
    }
    let mut ov: _OVERLAPPED = unsafe { std::mem::zeroed::<_OVERLAPPED>() };
    memset(
        (std::ptr::addr_of_mut!(ov)) as *mut c_void,
        0i32,
        32u64 as usize,
    );
    ov.inner2.inner0.Offset = (offset & 4294967295u64) as u32;
    ov.inner2.inner0.OffsetHigh = (offset >> 32i32) as u32;
    ov.hEvent = io_evt;
    let mut wr: u32 = 0u32;
    let mut ok: i32 = WriteFile(
        h,
        buf,
        len,
        std::ptr::addr_of_mut!(wr),
        std::ptr::addr_of_mut!(ov),
    );
    if !(ok != 0) {
        if GetLastError() == 997u32 {
            ok = GetOverlappedResult(
                h,
                std::ptr::addr_of_mut!(ov),
                std::ptr::addr_of_mut!(wr),
                1i32,
            );
        }
    }
    if !(local_evt).is_null() {
        CloseHandle(local_evt);
    }
    return (ok != 0i32) && (wr == len);
}

pub unsafe extern "C" fn tc_flush_index_locked() {
    if ((!g_tc.initialized) || (!g_tc.idx_dirty)) || (!(g_tc.idx_path[0] != 0)) {
        return;
    }
    let mut tmp_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(tmp_path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s.tmp") as *mut u16),
        std::ptr::addr_of_mut!(g_tc.idx_path) as *mut u16,
    );
    let hf: *mut c_void = CreateFileW(
        std::ptr::addr_of_mut!(tmp_path) as *mut u16,
        1073741824u32,
        0u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        2u32,
        128u32,
        std::ptr::null_mut::<c_void>(),
    );
    if hf == (((-1i32) as i64) as *mut c_void) {
        return;
    }
    let mut hdr: XThumbIdxHeader = unsafe { std::mem::zeroed::<XThumbIdxHeader>() };
    hdr.magic = 826889304u32;
    hdr.version = 1u32;
    hdr.count = (g_tc.count) as u32;
    hdr.reserved = 0u32;
    let mut wr: u32 = 0u32;
    let mut ok: bool = (WriteFile(
        hf,
        (std::ptr::addr_of_mut!(hdr)) as *mut c_void,
        16u32,
        std::ptr::addr_of_mut!(wr),
        std::ptr::null_mut::<_OVERLAPPED>(),
    ) != 0)
        && ((wr as u64) == 16u64);
    if ((ok as i32) != 0) && (g_tc.count > 0i32) {
        let bytes: u32 = (((g_tc.count) as u64) * 64u64) as u32;
        ok = (WriteFile(
            hf,
            (g_tc.recs) as *mut c_void,
            bytes,
            std::ptr::addr_of_mut!(wr),
            std::ptr::null_mut::<_OVERLAPPED>(),
        ) != 0)
            && (wr == bytes);
    }
    CloseHandle(hf);
    if ok {
        if MoveFileExW(
            std::ptr::addr_of_mut!(tmp_path) as *mut u16,
            std::ptr::addr_of_mut!(g_tc.idx_path) as *mut u16,
            1u32,
        ) != 0
        {
            g_tc.idx_dirty = false;
            g_tc.dirty_writes = 0i32;
        } else {
            DeleteFileW(std::ptr::addr_of_mut!(tmp_path) as *mut u16);
        }
    } else {
        DeleteFileW(std::ptr::addr_of_mut!(tmp_path) as *mut u16);
    }
}

pub unsafe extern "C" fn tc_open_dat_locked() -> bool {
    if g_tc.dat_handle != (((-1i32) as i64) as *mut c_void) {
        return true;
    }
    g_tc.dat_handle = CreateFileW(
        std::ptr::addr_of_mut!(g_tc.dat_path) as *mut u16,
        2147483648u32 | 1073741824u32,
        1u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        4u32,
        (128i32 | 1073741824i32) as u32,
        std::ptr::null_mut::<c_void>(),
    );
    if g_tc.dat_handle == (((-1i32) as i64) as *mut c_void) {
        return false;
    }
    let mut li: _LARGE_INTEGER = unsafe { std::mem::zeroed::<_LARGE_INTEGER>() };
    if (GetFileSizeEx(g_tc.dat_handle, std::ptr::addr_of_mut!(li)) != 0) && (li.QuadPart >= 0i64) {
        g_tc.dat_size = (li.QuadPart) as u64;
    } else {
        g_tc.dat_size = 0u64;
    }
    return true;
}

pub unsafe extern "C" fn cmp_rec_lru_desc(a: *mut c_void, b: *mut c_void) -> i32 {
    let ra: *mut XThumbIdxRec = (a) as *mut XThumbIdxRec;
    let rb: *mut XThumbIdxRec = (b) as *mut XThumbIdxRec;
    if (*ra).last_used < (*rb).last_used {
        return 1i32;
    }
    if (*ra).last_used > (*rb).last_used {
        return -1i32;
    }
    if (*ra).data_offset < (*rb).data_offset {
        return 1i32;
    }
    if (*ra).data_offset > (*rb).data_offset {
        return -1i32;
    }
    return 0i32;
}

pub unsafe extern "C" fn tc_compact_locked(io_evt: *mut c_void) {
    if (!g_tc.initialized) || (g_tc.dat_handle == (((-1i32) as i64) as *mut c_void)) {
        return;
    }
    let now: u32 = (_time64(std::ptr::null_mut::<i64>())) as u32;
    let mut target_bytes: u64 = (g_tc.max_bytes * 3u64) / 4u64;
    if target_bytes < 4096u64 {
        target_bytes = 4096u64;
    }
    let mut target_entries: i32 = (g_tc.max_entries * 3i32) / 4i32;
    if target_entries < 1i32 {
        target_entries = 1i32;
    }
    let mut live: i32 = 0i32;
    {
        let mut i: i32 = 0i32;
        while i < g_tc.count {
            'step1: {
                let r: *mut XThumbIdxRec =
                    (std::ptr::addr_of_mut!((*(g_tc.recs).offset((i) as isize))));
                if ((*r).data_size == 0u32) || ((*r).data_size > ((2u32 * 1024u32) * 1024u32)) {
                    break 'step1;
                }
                if ((*r).data_offset + (((*r).data_size) as u64)) > g_tc.dat_size {
                    break 'step1;
                }
                if (now > (*r).last_used)
                    && ((now).wrapping_sub((*r).last_used) > ((30u32 * 24u32) * 3600u32))
                {
                    break 'step1;
                }
                if live != i {
                    (*(g_tc.recs).offset((live) as isize)) = *r;
                }
                live += 1;
            }
            i += 1;
        }
    }
    if live > 1i32 {
        qsort(
            (g_tc.recs) as *mut c_void,
            live as u64,
            64u64,
            (cmp_rec_lru_desc) as *mut c_void,
        );
    }
    let mut tmp_dat: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(tmp_dat) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s.tmp") as *mut u16),
        std::ptr::addr_of_mut!(g_tc.dat_path) as *mut u16,
    );
    let h_out: *mut c_void = CreateFileW(
        std::ptr::addr_of_mut!(tmp_dat) as *mut u16,
        1073741824u32,
        0u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        2u32,
        128u32,
        std::ptr::null_mut::<c_void>(),
    );
    if h_out == (((-1i32) as i64) as *mut c_void) {
        return;
    }
    let mut copy_buf: *mut u8 = std::ptr::null_mut::<u8>();
    let mut copy_cap: u64 = 0u64;
    let mut new_off: u64 = 0u64;
    let mut kept: i32 = 0i32;
    {
        let mut i: i32 = 0i32;
        'repeat2: while (i < live) && (kept < target_entries) {
            'step2: {
                let mut r: XThumbIdxRec = *(g_tc.recs).offset((i) as isize);
                if ((new_off + ((r.data_size) as u64)) > target_bytes) && (kept > 0i32) {
                    break 'step2;
                }
                if ((r.data_size) as u64) > copy_cap {
                    let nb: *mut u8 =
                        (realloc((copy_buf) as *mut c_void, (r.data_size) as u64)) as *mut u8;
                    if (nb).is_null() {
                        break 'repeat2;
                    }
                    copy_buf = nb;
                    copy_cap = (r.data_size) as u64;
                }
                if !tc_overlapped_read(
                    g_tc.dat_handle,
                    r.data_offset,
                    (copy_buf) as *mut c_void,
                    r.data_size,
                    io_evt,
                ) {
                    break 'step2;
                }
                let mut wr: u32 = 0u32;
                if (!(WriteFile(
                    h_out,
                    (copy_buf) as *mut c_void,
                    r.data_size,
                    std::ptr::addr_of_mut!(wr),
                    std::ptr::null_mut::<_OVERLAPPED>(),
                ) != 0))
                    || (wr != r.data_size)
                {
                    break 'repeat2;
                }
                r.data_offset = new_off;
                new_off += (r.data_size) as u64;
                (*(g_tc.recs).offset(
                    ({
                        let place = std::ptr::addr_of_mut!(kept);
                        let prev = *place;
                        *place = prev + 1i32;
                        prev
                    }) as isize,
                )) = r;
            }
            i += 1;
        }
    }
    free((copy_buf) as *mut c_void);
    CloseHandle(h_out);
    CloseHandle(g_tc.dat_handle);
    g_tc.dat_handle = ((-1i32) as i64) as *mut c_void;
    if MoveFileExW(
        std::ptr::addr_of_mut!(tmp_dat) as *mut u16,
        std::ptr::addr_of_mut!(g_tc.dat_path) as *mut u16,
        1u32,
    ) != 0
    {
        g_tc.count = kept;
        g_tc.dat_size = new_off;
        g_tc.idx_dirty = true;
        tc_ht_rebuild_locked();
        tc_flush_index_locked();
    } else {
        DeleteFileW(std::ptr::addr_of_mut!(tmp_dat) as *mut u16);
    }
    tc_open_dat_locked();
}

pub unsafe extern "C" fn xthumb_cache_set_limits(max_bytes: u64, max_entries: i32) {
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    g_tc.max_bytes = if max_bytes >= 8192u64 {
        max_bytes
    } else {
        (128u64 * 1024u64) * 1024u64
    };
    g_tc.max_entries = if max_entries >= 4i32 {
        max_entries
    } else {
        16000i32
    };
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_init(cache_dir: *mut u16) {
    xthumb_cache_shutdown();
    if ((cache_dir).is_null()) || (!((*(cache_dir).offset((0i32) as isize)) != 0)) {
        return;
    }
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    CreateDirectoryW(cache_dir, std::ptr::null_mut::<_SECURITY_ATTRIBUTES>());
    wcscpy_s(
        std::ptr::addr_of_mut!(g_tc.cache_dir) as *mut u16,
        260u64,
        cache_dir,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(g_tc.dat_path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xthumbs_v1.dat") as *mut u16),
        cache_dir,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(g_tc.idx_path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xthumbs_v1.idx") as *mut u16),
        cache_dir,
    );
    g_tc.initialized = true;
    g_tc.count = 0i32;
    g_tc.cap = 0i32;
    g_tc.dirty_writes = 0i32;
    g_tc.idx_dirty = false;
    if tc_open_dat_locked() {
        let mut h_idx: *mut c_void = CreateFileW(
            std::ptr::addr_of_mut!(g_tc.idx_path) as *mut u16,
            2147483648u32,
            1u32,
            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
            3u32,
            128u32,
            std::ptr::null_mut::<c_void>(),
        );
        if h_idx != (((-1i32) as i64) as *mut c_void) {
            let mut hdr: XThumbIdxHeader = unsafe { std::mem::zeroed::<XThumbIdxHeader>() };
            let mut rd: u32 = 0u32;
            if (((((ReadFile(
                h_idx,
                (std::ptr::addr_of_mut!(hdr)) as *mut c_void,
                16u32,
                std::ptr::addr_of_mut!(rd),
                std::ptr::null_mut::<_OVERLAPPED>(),
            ) != 0)
                && ((rd as u64) == 16u64))
                && (hdr.magic == 826889304u32))
                && (hdr.version == 1u32))
                && (hdr.count > 0u32))
                && (hdr.count <= 200000u32)
            {
                g_tc.recs = (malloc(64u64 * ((hdr.count) as u64))) as *mut XThumbIdxRec;
                if !(g_tc.recs).is_null() {
                    let bytes: u32 = (((hdr.count) as u64) * 64u64) as u32;
                    if (ReadFile(
                        h_idx,
                        (g_tc.recs) as *mut c_void,
                        bytes,
                        std::ptr::addr_of_mut!(rd),
                        std::ptr::null_mut::<_OVERLAPPED>(),
                    ) != 0)
                        && (rd == bytes)
                    {
                        let now: u32 = (_time64(std::ptr::null_mut::<i64>())) as u32;
                        let mut valid: i32 = 0i32;
                        let mut live_bytes: u64 = 0u64;
                        {
                            let mut i: u32 = 0u32;
                            while i < hdr.count {
                                'step1: {
                                    let r: *mut XThumbIdxRec = (std::ptr::addr_of_mut!(
                                        (*(g_tc.recs).offset((i) as isize))
                                    ));
                                    if ((*r).data_size == 0u32)
                                        || ((*r).data_size > ((2u32 * 1024u32) * 1024u32))
                                    {
                                        break 'step1;
                                    }
                                    if ((*r).data_offset + (((*r).data_size) as u64))
                                        > g_tc.dat_size
                                    {
                                        break 'step1;
                                    }
                                    if (now > (*r).last_used)
                                        && ((now).wrapping_sub((*r).last_used)
                                            > ((30u32 * 24u32) * 3600u32))
                                    {
                                        break 'step1;
                                    }
                                    if valid != (i as i32) {
                                        (*(g_tc.recs).offset((valid) as isize)) = *r;
                                    }
                                    live_bytes += ((*r).data_size) as u64;
                                    valid += 1;
                                }
                                i += 1;
                            }
                        }
                        g_tc.count = valid;
                        g_tc.cap = (hdr.count) as i32;
                        if valid != ((hdr.count) as i32) {
                            g_tc.idx_dirty = true;
                        }
                        tc_ht_rebuild_locked();
                        let too_big: bool =
                            (g_tc.dat_size > g_tc.max_bytes) || (g_tc.count > g_tc.max_entries);
                        let fragmented: bool = (g_tc.dat_size > ((8u64 * 1024u64) * 1024u64))
                            && ((live_bytes * 100u64) < (g_tc.dat_size * 65u64));
                        if ((too_big as i32) != 0) || ((fragmented as i32) != 0) {
                            CloseHandle(h_idx);
                            h_idx = ((-1i32) as i64) as *mut c_void;
                            tc_compact_locked(std::ptr::null_mut::<c_void>());
                        }
                    } else {
                        free((g_tc.recs) as *mut c_void);
                        g_tc.recs = std::ptr::null_mut::<XThumbIdxRec>();
                    }
                }
            }
            if h_idx != (((-1i32) as i64) as *mut c_void) {
                CloseHandle(h_idx);
            }
        } else {
            if g_tc.dat_size > 0u64 {
                CloseHandle(g_tc.dat_handle);
                g_tc.dat_handle = ((-1i32) as i64) as *mut c_void;
                DeleteFileW(std::ptr::addr_of_mut!(g_tc.dat_path) as *mut u16);
                g_tc.dat_size = 0u64;
                tc_open_dat_locked();
            }
        }
    }
    if (g_tc.ht_slots).is_null() {
        tc_ht_rebuild_locked();
    }
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_flush_index() {
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    tc_flush_index_locked();
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_shutdown() {
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    if g_tc.initialized {
        tc_flush_index_locked();
        if g_tc.dat_handle != (((-1i32) as i64) as *mut c_void) {
            CloseHandle(g_tc.dat_handle);
            g_tc.dat_handle = ((-1i32) as i64) as *mut c_void;
        }
        free((g_tc.recs) as *mut c_void);
        free((g_tc.ht_slots) as *mut c_void);
        g_tc.recs = std::ptr::null_mut::<XThumbIdxRec>();
        g_tc.ht_slots = std::ptr::null_mut::<i32>();
        g_tc.count = 0i32;
        g_tc.cap = 0i32;
        g_tc.ht_cap = 0i32;
        g_tc.dat_size = 0u64;
        g_tc.dirty_writes = 0i32;
        g_tc.idx_dirty = false;
        g_tc.initialized = false;
    }
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_clear() {
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    if g_tc.dat_handle != (((-1i32) as i64) as *mut c_void) {
        CloseHandle(g_tc.dat_handle);
        g_tc.dat_handle = ((-1i32) as i64) as *mut c_void;
    }
    g_tc.count = 0i32;
    g_tc.dat_size = 0u64;
    g_tc.dirty_writes = 0i32;
    g_tc.idx_dirty = false;
    tc_ht_rebuild_locked();
    if g_tc.cache_dir[0] != 0 {
        let mut pattern: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(pattern) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\*") as *mut u16),
            std::ptr::addr_of_mut!(g_tc.cache_dir) as *mut u16,
        );
        let mut fd: _WIN32_FIND_DATAW = unsafe { std::mem::zeroed::<_WIN32_FIND_DATAW>() };
        let h: *mut c_void = FindFirstFileW(
            std::ptr::addr_of_mut!(pattern) as *mut u16,
            std::ptr::addr_of_mut!(fd),
        );
        if h != (((-1i32) as i64) as *mut c_void) {
            loop {
                {
                    if !((fd.dwFileAttributes & 16u32) != 0) {
                        let mut fp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                        _snwprintf_s(
                            std::ptr::addr_of_mut!(fp) as *mut u16,
                            260u64,
                            (-1i32) as u64,
                            (windows_sys::w!("%s\\%s") as *mut u16),
                            std::ptr::addr_of_mut!(g_tc.cache_dir) as *mut u16,
                            std::ptr::addr_of_mut!(fd.cFileName) as *mut u16,
                        );
                        DeleteFileW(std::ptr::addr_of_mut!(fp) as *mut u16);
                    }
                }
                if !(FindNextFileW(h, std::ptr::addr_of_mut!(fd)) != 0) {
                    break;
                }
            }
            FindClose(h);
        }
        if g_tc.initialized {
            tc_open_dat_locked();
        }
    }
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_lookup(
    path: *mut u16,
    file_size: i64,
    mtime: u64,
    out_blob: *mut *mut u8,
    out_size: *mut u32,
    out_orig_w: *mut i32,
    out_orig_h: *mut i32,
    out_flags: *mut u16,
    io_evt: *mut c_void,
) -> bool {
    if (((path).is_null()) || ((out_blob).is_null())) || ((out_size).is_null()) {
        return false;
    }
    (*out_blob) = std::ptr::null_mut::<u8>();
    (*out_size) = 0u32;
    let mut h1: u64 = 0u64;
    let mut h2: u64 = 0u64;
    hash_path_dual(path, std::ptr::addr_of_mut!(h1), std::ptr::addr_of_mut!(h2));
    AcquireSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
    if (!g_tc.initialized) || (g_tc.dat_handle == (((-1i32) as i64) as *mut c_void)) {
        ReleaseSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
        return false;
    }
    let idx: i32 = tc_ht_find_locked(h1, h2);
    if idx < 0i32 {
        ReleaseSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
        return false;
    }
    let r: *mut XThumbIdxRec = (std::ptr::addr_of_mut!((*(g_tc.recs).offset((idx) as isize))));
    if (((((*r).file_size != file_size) || ((*r).mtime != mtime)) || ((*r).data_size == 0u32))
        || ((*r).data_size > ((2u32 * 1024u32) * 1024u32)))
        || (((*r).data_offset + (((*r).data_size) as u64)) > g_tc.dat_size)
    {
        ReleaseSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
        return false;
    }
    let off: u64 = (*r).data_offset;
    let sz: u32 = (*r).data_size;
    let ow: i32 = (*r).orig_w;
    let oh: i32 = (*r).orig_h;
    let fl: u16 = (*r).flags;
    let now: u32 = (_time64(std::ptr::null_mut::<i64>())) as u32;
    if now > ((*r).last_used + 3600u32) {
        InterlockedExchange(
            (std::ptr::addr_of_mut!((*r).last_used)) as *mut i32,
            now as i32,
        );
    }
    let mut buf: *mut u8 = (malloc(sz as u64)) as *mut u8;
    let mut ok: bool = false;
    if !(buf).is_null() {
        ok = tc_overlapped_read(g_tc.dat_handle, off, (buf) as *mut c_void, sz, io_evt);
        if !ok {
            free((buf) as *mut c_void);
            buf = std::ptr::null_mut::<u8>();
        }
    }
    ReleaseSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
    if !ok {
        return false;
    }
    (*out_blob) = buf;
    (*out_size) = sz;
    if !(out_orig_w).is_null() {
        (*out_orig_w) = ow;
    }
    if !(out_orig_h).is_null() {
        (*out_orig_h) = oh;
    }
    if !(out_flags).is_null() {
        (*out_flags) = fl;
    }
    return true;
}

pub unsafe extern "C" fn xthumb_cache_store(
    path: *mut u16,
    file_size: i64,
    mtime: u64,
    blob: *mut u8,
    size: u32,
    orig_w: i32,
    orig_h: i32,
    flags: u16,
    max_px: u16,
    io_evt: *mut c_void,
) {
    if ((((path).is_null()) || ((blob).is_null())) || (size == 0u32))
        || (size > ((2u32 * 1024u32) * 1024u32))
    {
        return;
    }
    let mut h1: u64 = 0u64;
    let mut h2: u64 = 0u64;
    hash_path_dual(path, std::ptr::addr_of_mut!(h1), std::ptr::addr_of_mut!(h2));
    let now: u32 = (_time64(std::ptr::null_mut::<i64>())) as u32;
    AcquireSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
    if !g_tc.initialized {
        ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
        return;
    }
    if (g_tc.dat_handle == (((-1i32) as i64) as *mut c_void)) && (!tc_open_dat_locked()) {
        ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
        return;
    }
    let existing: i32 = tc_ht_find_locked(h1, h2);
    if existing >= 0i32 {
        let r: *mut XThumbIdxRec =
            (std::ptr::addr_of_mut!((*(g_tc.recs).offset((existing) as isize))));
        if (((*r).file_size == file_size) && ((*r).mtime == mtime))
            && ((((*r).max_px) as i32) >= (max_px as i32))
        {
            (*r).last_used = now;
            ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
            return;
        }
    }
    let write_off: u64 = g_tc.dat_size;
    if !tc_overlapped_write(
        g_tc.dat_handle,
        write_off,
        (blob) as *mut c_void,
        size,
        io_evt,
    ) {
        ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
        return;
    }
    g_tc.dat_size = write_off + (size as u64);
    if existing >= 0i32 {
        let r: *mut XThumbIdxRec =
            (std::ptr::addr_of_mut!((*(g_tc.recs).offset((existing) as isize))));
        (*r).file_size = file_size;
        (*r).mtime = mtime;
        (*r).data_offset = write_off;
        (*r).data_size = size;
        (*r).orig_w = orig_w;
        (*r).orig_h = orig_h;
        (*r).last_used = now;
        (*r).flags = flags;
        (*r).max_px = max_px;
    } else {
        if g_tc.count >= g_tc.cap {
            let ncap: i32 = if g_tc.cap != 0 {
                g_tc.cap * 2i32
            } else {
                256i32
            };
            let nrecs: *mut XThumbIdxRec =
                (realloc((g_tc.recs) as *mut c_void, 64u64 * (ncap as u64))) as *mut XThumbIdxRec;
            if (nrecs).is_null() {
                ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
                return;
            }
            g_tc.recs = nrecs;
            g_tc.cap = ncap;
        }
        let ni: i32 = {
            let place = std::ptr::addr_of_mut!(g_tc.count);
            let prev = *place;
            *place = prev + 1i32;
            prev
        };
        let r: *mut XThumbIdxRec = (std::ptr::addr_of_mut!((*(g_tc.recs).offset((ni) as isize))));
        (*r).hash1 = h1;
        (*r).hash2 = h2;
        (*r).file_size = file_size;
        (*r).mtime = mtime;
        (*r).data_offset = write_off;
        (*r).data_size = size;
        (*r).orig_w = orig_w;
        (*r).orig_h = orig_h;
        (*r).last_used = now;
        (*r).flags = flags;
        (*r).max_px = max_px;
        if ((g_tc.ht_slots).is_null()) || ((g_tc.count * 2i32) >= g_tc.ht_cap) {
            tc_ht_rebuild_locked();
        } else {
            let mask: u32 = (g_tc.ht_cap - 1i32) as u32;
            let mut slot: u32 = (h1 & (mask as u64)) as u32;
            while (*(g_tc.ht_slots).offset((slot) as isize)) != (-1i32) {
                slot = (slot + 1u32) & mask;
            }
            (*(g_tc.ht_slots).offset((slot) as isize)) = ni;
        }
    }
    g_tc.idx_dirty = true;
    g_tc.dirty_writes += 1;
    if (g_tc.dat_size > g_tc.max_bytes) || (g_tc.count > g_tc.max_entries) {
        tc_compact_locked(io_evt);
    } else {
        if g_tc.dirty_writes >= 64i32 {
            tc_flush_index_locked();
        }
    }
    ReleaseSRWLockExclusive(std::ptr::addr_of_mut!(g_tc.lock));
}

pub unsafe extern "C" fn xthumb_cache_stats(out_entries: *mut i32, out_bytes: *mut u64) {
    AcquireSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
    if !(out_entries).is_null() {
        (*out_entries) = g_tc.count;
    }
    if !(out_bytes).is_null() {
        (*out_bytes) = g_tc.dat_size;
    }
    ReleaseSRWLockShared(std::ptr::addr_of_mut!(g_tc.lock));
}
