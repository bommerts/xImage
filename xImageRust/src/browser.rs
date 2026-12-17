// The worker posts only a notification. Replacing a pending preview drops
// stale frames immediately, including when the window closes before delivery.
static PENDING_PREVIEW: std::sync::Mutex<Option<PreviewLoadResult>> = std::sync::Mutex::new(None);
use super::*;
pub static mut g_app: AppState = unsafe { std::mem::zeroed::<AppState>() };

pub unsafe extern "C" fn join_path(out: *mut u16, cap: u64, dir: *mut u16, child: *mut u16) {
    if ((out).is_null()) || (cap == 0u64) {
        return;
    }
    if ((dir).is_null()) || (!((*(dir).offset((0i32) as isize)) != 0)) {
        wcscpy_s(
            out,
            cap,
            if !(child).is_null() {
                child
            } else {
                (windows_sys::w!("") as *mut u16)
            },
        );
        return;
    }
    let len: u64 = wcslen(dir);
    if (len > 0u64)
        && ((((*(dir).offset(((len).wrapping_sub(1u64)) as isize)) as i32) == 92i32)
            || (((*(dir).offset(((len).wrapping_sub(1u64)) as isize)) as i32) == 47i32))
    {
        _snwprintf_s(
            out,
            cap,
            (-1i32) as u64,
            (windows_sys::w!("%s%s") as *mut u16),
            dir,
            if !(child).is_null() {
                child
            } else {
                (windows_sys::w!("") as *mut u16)
            },
        );
    } else {
        _snwprintf_s(
            out,
            cap,
            (-1i32) as u64,
            (windows_sys::w!("%s\\%s") as *mut u16),
            dir,
            if !(child).is_null() {
                child
            } else {
                (windows_sys::w!("") as *mut u16)
            },
        );
    }
}

pub unsafe extern "C" fn normalize_folder_path(in_: *mut u16, out: *mut u16, cap: u64) -> bool {
    return xsettings_normalize_path(in_, out, cap);
}

pub unsafe extern "C" fn filetime_to_u64(ft: _FILETIME) -> u64 {
    return (((ft.dwHighDateTime) as u64) << 32i32) | ((ft.dwLowDateTime) as u64);
}

pub unsafe extern "C" fn thumb_retire_locked(old_thumb: *mut XImage) {
    if (old_thumb).is_null() {
        return;
    }
    if g_app.retired_count >= g_app.retired_cap {
        let ncap: i32 = if g_app.retired_cap != 0 {
            g_app.retired_cap * 2i32
        } else {
            64i32
        };
        let nr: *mut *mut XImage =
            (realloc((g_app.retired_thumbs) as *mut c_void, 8u64 * (ncap as u64)))
                as *mut *mut XImage;
        if (nr).is_null() {
            return;
        }
        g_app.retired_thumbs = nr;
        g_app.retired_cap = ncap;
    }
    (*(g_app.retired_thumbs).offset(
        ({
            let place = std::ptr::addr_of_mut!(g_app.retired_count);
            let prev = *place;
            *place = prev + 1i32;
            prev
        }) as isize,
    )) = old_thumb;
}

pub unsafe extern "C" fn thumb_drain_retired_ui() {
    let mut local: *mut *mut XImage = std::ptr::null_mut::<*mut XImage>();
    let mut count: i32 = 0i32;
    if g_app.thumb_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    if g_app.retired_count > 0i32 {
        local = g_app.retired_thumbs;
        count = g_app.retired_count;
        g_app.retired_thumbs = std::ptr::null_mut::<*mut XImage>();
        g_app.retired_count = 0i32;
        g_app.retired_cap = 0i32;
    }
    if g_app.thumb_cs_ready {
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    {
        let mut i: i32 = 0i32;
        while i < count {
            {
                ximg_free(*(local).offset((i) as isize));
            }
            i += 1;
        }
    }
    free((local) as *mut c_void);
}

pub unsafe extern "C" fn thumb_evict_distant_ui() {
    if g_app.thumb_mem_bytes <= ((256u64 * 1024u64) * 1024u64) {
        return;
    }
    if !g_app.thumb_cs_ready {
        return;
    }
    let target: u64 = (((256u64 * 1024u64) * 1024u64) * 3u64) / 4u64;
    EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    if (((g_app.thumb_mem_bytes > ((256u64 * 1024u64) * 1024u64)) && (g_app.vis_count > 0i32))
        && (!(g_app.vis_indices).is_null()))
        && (!(g_app.all_items).is_null())
    {
        let first: i32 = g_app.vis_first_hint;
        let last: i32 = g_app.vis_last_hint;
        let keep_lo: i32 = first - 64i32;
        let keep_hi: i32 = last + 64i32;
        let center: i32 = (first + last) / 2i32;
        let mut lo: i32 = 0i32;
        let mut hi: i32 = g_app.vis_count - 1i32;
        while (g_app.thumb_mem_bytes > target) && ((lo < keep_lo) || (hi > keep_hi)) {
            let mut pick: i32 = -1i32;
            let dist_lo: i32 = if lo < keep_lo { center - lo } else { -1i32 };
            let dist_hi: i32 = if hi > keep_hi { hi - center } else { -1i32 };
            if (dist_lo >= dist_hi) && (dist_lo >= 0i32) {
                pick = {
                    let place = std::ptr::addr_of_mut!(lo);
                    let prev = *place;
                    *place = prev + 1i32;
                    prev
                };
            } else {
                if dist_hi >= 0i32 {
                    pick = {
                        let place = std::ptr::addr_of_mut!(hi);
                        let prev = *place;
                        *place = prev - 1i32;
                        prev
                    };
                } else {
                    break;
                }
            }
            if (pick >= 0i32) && (pick < g_app.vis_count) {
                let ai: i32 = *(g_app.vis_indices).offset((pick) as isize);
                if (ai >= 0i32) && (ai < g_app.all_count) {
                    let it: *mut XBrowserItem =
                        (std::ptr::addr_of_mut!((*(g_app.all_items).offset((ai) as isize))));
                    if (!((*it).thumb).is_null()) && ((*it).thumb_state == THUMB_READY) {
                        let bytes: u64 =
                            (((*(*it).thumb).stride) as u64) * (((*(*it).thumb).height) as u64);
                        if g_app.thumb_mem_bytes >= bytes {
                            g_app.thumb_mem_bytes -= bytes;
                        } else {
                            g_app.thumb_mem_bytes = 0u64;
                        }
                        thumb_retire_locked((*it).thumb);
                        (*it).thumb = std::ptr::null_mut::<XImage>();
                        (*it).thumb_state = THUMB_NONE;
                        (*it).thumb_loaded = false;
                    }
                }
            }
        }
    }
    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    thumb_drain_retired_ui();
}

pub unsafe extern "C" fn thumb_update_viewport_hints_locked(mut first: i32, mut last: i32) {
    if first < 0i32 {
        first = 0i32;
    }
    if g_app.vis_count <= 0i32 {
        g_app.vis_first_hint = 0i32;
        g_app.vis_last_hint = 0i32;
        g_app.ring_down = 0i32;
        g_app.ring_up = -1i32;
        return;
    }
    if first >= g_app.vis_count {
        first = g_app.vis_count - 1i32;
    }
    if last < first {
        last = first;
    }
    if last >= g_app.vis_count {
        last = g_app.vis_count - 1i32;
    }
    if (g_app.vis_first_hint != first) || (g_app.vis_last_hint != last) {
        g_app.vis_first_hint = first;
        g_app.vis_last_hint = last;
        g_app.ring_down = last + 1i32;
        g_app.ring_up = first - 1i32;
    }
}

pub unsafe extern "C" fn thumb_wake_workers() {
    if g_app.thumb_cs_ready {
        WakeAllConditionVariable(std::ptr::addr_of_mut!(g_app.thumb_cv));
    }
}

pub unsafe extern "C" fn thumb_refresh_grid_gdi() {
    if !(g_app.grid_pen_sel).is_null() {
        DeleteObject((g_app.grid_pen_sel) as *mut c_void);
    }
    if !(g_app.grid_pen_norm).is_null() {
        DeleteObject((g_app.grid_pen_norm) as *mut c_void);
    }
    if !(g_app.grid_br_cbg).is_null() {
        DeleteObject((g_app.grid_br_cbg) as *mut c_void);
    }
    if !(g_app.grid_br_tag1).is_null() {
        DeleteObject((g_app.grid_br_tag1) as *mut c_void);
    }
    if !(g_app.grid_br_tag0).is_null() {
        DeleteObject((g_app.grid_br_tag0) as *mut c_void);
    }
    if !(g_app.grid_br_star).is_null() {
        DeleteObject((g_app.grid_br_star) as *mut c_void);
    }
    if !(g_app.grid_br_ftab).is_null() {
        DeleteObject((g_app.grid_br_ftab) as *mut c_void);
    }
    if !(g_app.grid_br_fbod).is_null() {
        DeleteObject((g_app.grid_br_fbod) as *mut c_void);
    }
    if !(g_app.grid_br_fhi).is_null() {
        DeleteObject((g_app.grid_br_fhi) as *mut c_void);
    }
    g_app.grid_pen_sel = CreatePen(0i32, 2i32, g_theme.accent);
    g_app.grid_pen_norm = CreatePen(0i32, 1i32, g_theme.border);
    g_app.grid_br_cbg = CreateSolidBrush(g_theme.canvas_bg);
    g_app.grid_br_tag1 = CreateSolidBrush(g_theme.tag_badge);
    g_app.grid_br_tag0 = CreateSolidBrush(((50i32 | (55i32 << 8i32)) as u32) | (65u32 << 16i32));
    g_app.grid_br_star = CreateSolidBrush(((20i32 | (20i32 << 8i32)) as u32) | (25u32 << 16i32));
    g_app.grid_br_ftab = CreateSolidBrush(((202i32 | (138i32 << 8i32)) as u32) | (4u32 << 16i32));
    g_app.grid_br_fbod = CreateSolidBrush(((234i32 | (179i32 << 8i32)) as u32) | (8u32 << 16i32));
    g_app.grid_br_fhi = CreateSolidBrush(((250i32 | (204i32 << 8i32)) as u32) | (21u32 << 16i32));
}

pub unsafe extern "C" fn thumb_destroy_grid_gdi() {
    if !(g_app.grid_pen_sel).is_null() {
        DeleteObject((g_app.grid_pen_sel) as *mut c_void);
        g_app.grid_pen_sel = std::ptr::null_mut::<HPEN__>();
    }
    if !(g_app.grid_pen_norm).is_null() {
        DeleteObject((g_app.grid_pen_norm) as *mut c_void);
        g_app.grid_pen_norm = std::ptr::null_mut::<HPEN__>();
    }
    if !(g_app.grid_br_cbg).is_null() {
        DeleteObject((g_app.grid_br_cbg) as *mut c_void);
        g_app.grid_br_cbg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_tag1).is_null() {
        DeleteObject((g_app.grid_br_tag1) as *mut c_void);
        g_app.grid_br_tag1 = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_tag0).is_null() {
        DeleteObject((g_app.grid_br_tag0) as *mut c_void);
        g_app.grid_br_tag0 = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_star).is_null() {
        DeleteObject((g_app.grid_br_star) as *mut c_void);
        g_app.grid_br_star = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_ftab).is_null() {
        DeleteObject((g_app.grid_br_ftab) as *mut c_void);
        g_app.grid_br_ftab = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_fbod).is_null() {
        DeleteObject((g_app.grid_br_fbod) as *mut c_void);
        g_app.grid_br_fbod = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_app.grid_br_fhi).is_null() {
        DeleteObject((g_app.grid_br_fhi) as *mut c_void);
        g_app.grid_br_fhi = std::ptr::null_mut::<HBRUSH__>();
    }
}

pub unsafe extern "C" fn thumb_worker_thread(param: *mut c_void) -> u32 {
    {
        let _ = param;
    };
    CoInitializeEx(std::ptr::null_mut::<c_void>(), COINIT_MULTITHREADED as u32);
    let mut wic: *mut IWICImagingFactory = std::ptr::null_mut::<IWICImagingFactory>();
    CoCreateInstance(
        std::ptr::addr_of_mut!(CLSID_WICImagingFactory2),
        std::ptr::null_mut::<IUnknown>(),
        CLSCTX_INPROC_SERVER as u32,
        std::ptr::addr_of_mut!(IID_IWICImagingFactory),
        (std::ptr::addr_of_mut!(wic)) as *mut *mut c_void,
    );
    let scratch: *mut u8 = (malloc(262144u64)) as *mut u8;
    let io_evt: *mut c_void = CreateEventW(
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        1i32,
        0i32,
        std::ptr::null_mut::<u16>(),
    );
    {
        'repeat1: loop {
            {
                let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut fsize: i64 = 0i64;
                let mut fmtime: u64 = 0u64;
                let mut item_idx: i32 = -1i32;
                let mut vis_idx: i32 = -1i32;
                let mut bw: i32 = 160i32;
                let mut bh: i32 = 146i32;
                let mut gen_: i32 = 0i32;
                let mut need_flush_index: bool = false;
                EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                {
                    'repeat2: loop {
                        'step2: {
                            if InterlockedCompareExchange(
                                std::ptr::addr_of_mut!(g_app.thumb_stop),
                                0i32,
                                0i32,
                            ) != 0i32
                            {
                                break 'repeat2;
                            }
                            if InterlockedCompareExchange(
                                std::ptr::addr_of_mut!(g_app.in_live_resize),
                                0i32,
                                0i32,
                            ) != 0i32
                            {
                                SleepConditionVariableCS(
                                    std::ptr::addr_of_mut!(g_app.thumb_cv),
                                    std::ptr::addr_of_mut!(g_app.thumb_cs),
                                    30u32,
                                );
                                break 'step2;
                            }
                            gen_ = g_app.thumb_gen;
                            bw = g_settings.thumb_size;
                            if bw < 64i32 {
                                bw = 64i32;
                            }
                            bh = bw - 14i32;
                            if bh < 48i32 {
                                bh = 48i32;
                            }
                            if (((g_app.vis_count > 0i32) && (!(g_app.vis_indices).is_null()))
                                && (!(g_app.all_items).is_null()))
                                && (g_app.all_count > 0i32)
                            {
                                let mut first: i32 = g_app.vis_first_hint;
                                let mut last: i32 = g_app.vis_last_hint;
                                if first < 0i32 {
                                    first = 0i32;
                                }
                                if last >= g_app.vis_count {
                                    last = g_app.vis_count - 1i32;
                                }
                                {
                                    let mut vi: i32 = first;
                                    'repeat3: while (vi <= last) && (vi < g_app.vis_count) {
                                        {
                                            let ai: i32 =
                                                *(g_app.vis_indices).offset((vi) as isize);
                                            if (((ai >= 0i32) && (ai < g_app.all_count))
                                                && (!(*(g_app.all_items).offset((ai) as isize))
                                                    .is_folder))
                                                && ((*(g_app.all_items).offset((ai) as isize))
                                                    .thumb_state
                                                    == THUMB_NONE)
                                            {
                                                item_idx = ai;
                                                vis_idx = vi;
                                                break 'repeat3;
                                            }
                                        }
                                        vi += 1;
                                    }
                                }
                                if (item_idx < 0i32)
                                    && (g_app.thumb_mem_bytes < ((256u64 * 1024u64) * 1024u64))
                                {
                                    if g_app.ring_up >= g_app.vis_count {
                                        g_app.ring_up = g_app.vis_count - 1i32;
                                    }
                                    if g_app.ring_down < 0i32 {
                                        g_app.ring_down = 0i32;
                                    }
                                    while (g_app.ring_down < g_app.vis_count)
                                        || (g_app.ring_up >= 0i32)
                                    {
                                        if g_app.ring_down < g_app.vis_count {
                                            let vi: i32 = {
                                                let place = std::ptr::addr_of_mut!(g_app.ring_down);
                                                let prev = *place;
                                                *place = prev + 1i32;
                                                prev
                                            };
                                            let ai: i32 =
                                                *(g_app.vis_indices).offset((vi) as isize);
                                            if (((ai >= 0i32) && (ai < g_app.all_count))
                                                && (!(*(g_app.all_items).offset((ai) as isize))
                                                    .is_folder))
                                                && ((*(g_app.all_items).offset((ai) as isize))
                                                    .thumb_state
                                                    == THUMB_NONE)
                                            {
                                                item_idx = ai;
                                                vis_idx = vi;
                                                break;
                                            }
                                        }
                                        if g_app.ring_up >= 0i32 {
                                            let vi: i32 = {
                                                let place = std::ptr::addr_of_mut!(g_app.ring_up);
                                                let prev = *place;
                                                *place = prev - 1i32;
                                                prev
                                            };
                                            if vi < g_app.vis_count {
                                                let ai: i32 =
                                                    *(g_app.vis_indices).offset((vi) as isize);
                                                if (((ai >= 0i32) && (ai < g_app.all_count))
                                                    && (!(*(g_app.all_items)
                                                        .offset((ai) as isize))
                                                    .is_folder))
                                                    && ((*(g_app.all_items).offset((ai) as isize))
                                                        .thumb_state
                                                        == THUMB_NONE)
                                                {
                                                    item_idx = ai;
                                                    vis_idx = vi;
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            if item_idx >= 0i32 {
                                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                    (*(g_app.all_items).offset((item_idx) as isize))
                                ));
                                (*it).thumb_state = THUMB_LOADING;
                                wcscpy_s(
                                    std::ptr::addr_of_mut!(path) as *mut u16,
                                    260u64,
                                    std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                                );
                                fsize = (*it).file_size;
                                fmtime = filetime_to_u64((*it).modified);
                                g_app.thumb_active_workers += 1;
                                break 'repeat2;
                            }
                            SleepConditionVariableCS(
                                std::ptr::addr_of_mut!(g_app.thumb_cv),
                                std::ptr::addr_of_mut!(g_app.thumb_cs),
                                4294967295u32,
                            );
                        }
                    }
                }
                let stopping: bool = InterlockedCompareExchange(
                    std::ptr::addr_of_mut!(g_app.thumb_stop),
                    0i32,
                    0i32,
                ) != 0i32;
                LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                if ((stopping as i32) != 0) || (item_idx < 0i32) {
                    break 'repeat1;
                }
                let mut ow: i32 = 0i32;
                let mut oh: i32 = 0i32;
                let th: *mut XImage = ximg_generate_thumbnail_ex(
                    (wic) as *mut c_void,
                    scratch,
                    (if !(scratch).is_null() {
                        262144i32
                    } else {
                        0i32
                    }) as u64,
                    io_evt,
                    std::ptr::addr_of_mut!(path) as *mut u16,
                    fsize,
                    fmtime,
                    bw,
                    bh,
                    std::ptr::addr_of_mut!(ow),
                    std::ptr::addr_of_mut!(oh),
                );
                let mut stored: bool = false;
                let mut is_visible_now: bool = false;
                EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                g_app.thumb_active_workers -= 1;
                if ((gen_ == g_app.thumb_gen) && (item_idx < g_app.all_count))
                    && (_wcsicmp(
                        std::ptr::addr_of_mut!(
                            (*(g_app.all_items).offset((item_idx) as isize)).file_path
                        ) as *mut u16,
                        std::ptr::addr_of_mut!(path) as *mut u16,
                    ) == 0i32)
                {
                    let it: *mut XBrowserItem =
                        (std::ptr::addr_of_mut!((*(g_app.all_items).offset((item_idx) as isize))));
                    if !((*it).thumb).is_null() {
                        let old_b: u64 =
                            (((*(*it).thumb).stride) as u64) * (((*(*it).thumb).height) as u64);
                        if g_app.thumb_mem_bytes >= old_b {
                            g_app.thumb_mem_bytes -= old_b;
                        } else {
                            g_app.thumb_mem_bytes = 0u64;
                        }
                        thumb_retire_locked((*it).thumb);
                    }
                    (*it).thumb = th;
                    if ow > 0i32 {
                        (*it).width = ow;
                    }
                    if oh > 0i32 {
                        (*it).height = oh;
                    }
                    (*it).thumb_target_w = bw;
                    (*it).thumb_target_h = bh;
                    (*it).thumb_state = THUMB_READY;
                    (*it).thumb_loaded = true;
                    if !(th).is_null() {
                        g_app.thumb_mem_bytes += (((*th).stride) as u64) * (((*th).height) as u64);
                    }
                    stored = true;
                    is_visible_now = ((vis_idx >= g_app.vis_first_hint)
                        && (vis_idx <= g_app.vis_last_hint))
                        || (((vis_idx < 0i32) || (vis_idx >= g_app.vis_count))
                            || ((*(g_app.vis_indices).offset((vis_idx) as isize)) != item_idx));
                }
                if ((g_app.thumb_active_workers == 0i32) && (g_app.ring_down >= g_app.vis_count))
                    && (g_app.ring_up < 0i32)
                {
                    need_flush_index = true;
                }
                LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                if !stored {
                    ximg_free(th);
                } else {
                    if (((is_visible_now as i32) != 0) && (!(g_app.thumb_grid).is_null()))
                        && (IsWindow(g_app.thumb_grid) != 0)
                    {
                        if InterlockedExchange(
                            std::ptr::addr_of_mut!(g_app.thumb_repaint_pending),
                            1i32,
                        ) == 0i32
                        {
                            PostMessageW(g_app.thumb_grid, (32768i32 + 16i32) as u32, 0u64, 0i64);
                        }
                    }
                }
                if need_flush_index {
                    xthumb_cache_flush_index();
                }
            }
        }
    }
    if !(io_evt).is_null() {
        CloseHandle(io_evt);
    }
    free((scratch) as *mut c_void);
    if !(wic).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
            (*(*wic).lpVtbl).Release,
        ))(wic);
    }
    CoUninitialize();
    return 0u32;
}

pub unsafe extern "C" fn preview_worker_thread(param: *mut c_void) -> u32 {
    {
        let _ = param;
    };
    CoInitializeEx(std::ptr::null_mut::<c_void>(), COINIT_MULTITHREADED as u32);
    {
        'repeat1: loop {
            'step1: {
                let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut frame: i32 = 0i32;
                let mut vis_idx: i32 = -1i32;
                let mut gen_: i32 = 0i32;
                let mut auto_rot: bool = true;
                EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                while (!g_app.prev_stop) && (!g_app.prev_pending) {
                    SleepConditionVariableCS(
                        std::ptr::addr_of_mut!(g_app.prev_cv),
                        std::ptr::addr_of_mut!(g_app.prev_cs),
                        4294967295u32,
                    );
                }
                if g_app.prev_stop {
                    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                    break 'repeat1;
                }
                g_app.prev_pending = false;
                wcscpy_s(
                    std::ptr::addr_of_mut!(path) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(g_app.prev_req_path) as *mut u16,
                );
                frame = g_app.prev_req_frame;
                vis_idx = g_app.prev_req_vis_idx;
                gen_ = g_app.prev_gen;
                auto_rot = g_settings.auto_rotate_exif;
                LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                if !(path[0] != 0) {
                    break 'step1;
                }
                let fcnt: i32 = if ((is_multiframe_ext(std::ptr::addr_of_mut!(path) as *mut u16))
                    as i32)
                    != 0
                {
                    ximg_get_frame_count(std::ptr::addr_of_mut!(path) as *mut u16)
                } else {
                    1i32
                };
                if frame < 0i32 {
                    frame = fcnt - 1i32;
                }
                if frame >= fcnt {
                    frame = 0i32;
                }
                let loaded: *mut XImage =
                    ximg_load(std::ptr::addr_of_mut!(path) as *mut u16, frame, auto_rot);
                if (loaded).is_null() {
                    break 'step1;
                }
                EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                let stale: bool = (((g_app.prev_stop) as i32) != 0) || (gen_ != g_app.prev_gen);
                LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                if stale {
                    ximg_free(loaded);
                    break 'step1;
                }

                let img = Box::from_raw(loaded);
                let mut hist: XHistogram = std::mem::zeroed();
                img.histogram(&mut hist);
                let anim = if frame == 0 && fcnt > 1 {
                    ximg_load_animation(path.as_mut_ptr())
                } else {
                    Vec::new()
                };
                let result = PreviewLoadResult {
                    gen_,
                    vis_idx,
                    frame_idx: frame,
                    frame_cnt: fcnt,
                    path,
                    img,
                    hist,
                    anim,
                };
                let mut pending = PENDING_PREVIEW.lock().unwrap();
                *pending = Some(result);
                if g_app.hwnd.is_null() || PostMessageW(g_app.hwnd, 32786, 0, 0) == 0 {
                    *pending = None;
                }
            }
        }
    }
    CoUninitialize();
    return 0u32;
}

pub unsafe extern "C" fn status_bar_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    if msg == 20u32 {
        return 1i64;
    }
    if msg == 15u32 {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let hdc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let w: i32 = rc.right;
        let h: i32 = rc.bottom;
        let mem: *mut HDC__ = CreateCompatibleDC(hdc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(
            hdc,
            if w > 0i32 { w } else { 1i32 },
            if h > 0i32 { h } else { 1i32 },
        );
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_toolbar_bg);
        let mut top_line: tagRECT = tagRECT {
            left: 0i32,
            top: 0i32,
            right: w,
            bottom: 1i32,
        };
        FillRect(mem, std::ptr::addr_of_mut!(top_line), g_theme.br_border);
        let xs: [i32; 5] = [
            0i32,
            210i32,
            330i32,
            (if (w - 260i32) > 380i32 {
                w - 260i32
            } else {
                380i32
            }),
            w,
        ];
        SetBkMode(mem, 1i32);
        SelectObject(mem, (g_theme.font_small) as *mut c_void);
        {
            let mut i: i32 = 0i32;
            while i < 4i32 {
                {
                    if i > 0i32 {
                        let mut div: tagRECT = tagRECT {
                            left: xs[i as usize],
                            top: 4i32,
                            right: (xs[i as usize] + 1i32),
                            bottom: (h - 4i32),
                        };
                        FillRect(mem, std::ptr::addr_of_mut!(div), g_theme.br_border);
                    }
                    let mut tr: tagRECT = tagRECT {
                        left: (xs[i as usize] + 8i32),
                        top: 2i32,
                        right: (xs[(i + 1i32) as usize] - 6i32),
                        bottom: (h - 1i32),
                    };
                    SetTextColor(
                        mem,
                        if i == 3i32 {
                            g_theme.text_primary
                        } else {
                            g_theme.text_secondary
                        },
                    );
                    DrawTextW(
                        mem,
                        std::ptr::addr_of_mut!(g_app.status_parts[i as usize]) as *mut u16,
                        -1i32,
                        std::ptr::addr_of_mut!(tr),
                        (((0i32 | 4i32) | 32i32) | 32768i32) as u32,
                    );
                }
                i += 1;
            }
        }
        BitBlt(hdc, 0i32, 0i32, w, h, mem, 0i32, 0i32, 13369376u32);
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn format_size(b: i64, out: *mut u16, cap: u64) {
    if b < 1024i64 {
        _snwprintf_s(
            out,
            cap,
            (-1i32) as u64,
            (windows_sys::w!("%lld B") as *mut u16),
            b,
        );
    } else {
        if b < ((1024i32 * 1024i32) as i64) {
            _snwprintf_s(
                out,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%.1f KB") as *mut u16),
                (b as f64) / 1024.0f64,
            );
        } else {
            _snwprintf_s(
                out,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%.2f MB") as *mut u16),
                (b as f64) / (1024.0f64 * 1024.0f64),
            );
        }
    }
}

pub unsafe extern "C" fn browse_folder_dialog(
    owner: *mut HWND__,
    title: *mut u16,
    out_path: *mut u16,
) -> bool {
    return xui_browse_folder(owner, title, out_path);
}

pub unsafe extern "C" fn update_status_bar() {
    let mut imgs: i32 = 0i32;
    let mut sel: i32 = 0i32;
    let mut total_b: i64 = 0i64;
    {
        let mut i: i32 = 0i32;
        while i < g_app.all_count {
            {
                if !(*(g_app.all_items).offset((i) as isize)).is_folder {
                    imgs += 1;
                    total_b += (*(g_app.all_items).offset((i) as isize)).file_size;
                }
            }
            i += 1;
        }
    }
    {
        let mut i: i32 = 0i32;
        while i < g_app.vis_count {
            {
                if *(g_app.selected_flags).offset((i) as isize) {
                    sel += 1;
                }
            }
            i += 1;
        }
    }
    let mut sz: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
    let mut p0: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    let mut p1: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    let mut p2: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
    let mut p3: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    format_size(total_b, std::ptr::addr_of_mut!(sz) as *mut u16, 32u64);
    _snwprintf_s(
        std::ptr::addr_of_mut!(p0) as *mut u16,
        128u64,
        (-1i32) as u64,
        (windows_sys::w!(" %d images (%s)") as *mut u16),
        imgs,
        std::ptr::addr_of_mut!(sz) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(p1) as *mut u16,
        64u64,
        (-1i32) as u64,
        (windows_sys::w!(" %d selected") as *mut u16),
        sel,
    );
    if !(app_image()).is_null() {
        _snwprintf_s(
            std::ptr::addr_of_mut!(p2) as *mut u16,
            256u64,
            (-1i32) as u64,
            (windows_sys::w!(" %s%s  |  %dx%d  |  Page %d/%d") as *mut u16),
            PathFindFileNameW(std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16),
            if ((g_app.session.is_dirty) as i32) != 0 {
                (windows_sys::w!("*") as *mut u16)
            } else {
                (windows_sys::w!("") as *mut u16)
            },
            (*app_image()).width,
            (*app_image()).height,
            g_app.frame_idx + 1i32,
            if g_app.frame_cnt > 0i32 {
                g_app.frame_cnt
            } else {
                1i32
            },
        );
    } else {
        wcscpy_s(
            std::ptr::addr_of_mut!(p2) as *mut u16,
            256u64,
            (windows_sys::w!(" Ready") as *mut u16),
        );
    }
    let tname: *mut u16 = if g_settings.theme_mode == THEME_LIGHT {
        (windows_sys::w!("Light") as *mut u16)
    } else {
        if g_settings.theme_mode == THEME_DARK {
            (windows_sys::w!("Dark") as *mut u16)
        } else {
            if g_effective_theme == EFF_THEME_DARK {
                (windows_sys::w!("Follow System (Dark)") as *mut u16)
            } else {
                (windows_sys::w!("Follow System (Light)") as *mut u16)
            }
        }
    };
    _snwprintf_s(
        std::ptr::addr_of_mut!(p3) as *mut u16,
        128u64,
        (-1i32) as u64,
        (windows_sys::w!(" %s%sTheme: %s") as *mut u16),
        if ((g_settings.portable_mode) as i32) != 0 {
            (windows_sys::w!("[PORTABLE] ") as *mut u16)
        } else {
            (windows_sys::w!("") as *mut u16)
        },
        if ((g_app.has_pending_update) as i32) != 0 {
            (windows_sys::w!("[UPDATE READY] ") as *mut u16)
        } else {
            (windows_sys::w!("") as *mut u16)
        },
        tname,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(g_app.status_parts[0]) as *mut u16,
        256u64,
        std::ptr::addr_of_mut!(p0) as *mut u16,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(g_app.status_parts[1]) as *mut u16,
        256u64,
        std::ptr::addr_of_mut!(p1) as *mut u16,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(g_app.status_parts[2]) as *mut u16,
        256u64,
        std::ptr::addr_of_mut!(p2) as *mut u16,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(g_app.status_parts[3]) as *mut u16,
        256u64,
        std::ptr::addr_of_mut!(p3) as *mut u16,
    );
    if !(g_app.statusbar).is_null() {
        InvalidateRect(g_app.statusbar, std::ptr::null_mut::<tagRECT>(), 0i32);
    }
}

pub unsafe extern "C" fn sync_theme_ui() {
    xtheme_apply_window(g_app.hwnd);
    thumb_refresh_grid_gdi();
    ((SendMessageW(
        g_app.tree,
        (4352i32 + 29i32) as u32,
        0u64,
        (g_theme.surface_bg) as i64,
    )) as u32);
    ((SendMessageW(
        g_app.tree,
        (4352i32 + 30i32) as u32,
        0u64,
        (g_theme.text_primary) as i64,
    )) as u32);
    ((SendMessageW(
        g_app.tree,
        (4352i32 + 40i32) as u32,
        0u64,
        (g_theme.border) as i64,
    )) as u32);
    xtheme_style_control(g_app.tree, 0i32);
    xtheme_style_control(g_app.thumb_grid, 0i32);
    xtheme_style_control(g_app.thumb_slider, 0i32);
    xtheme_style_control(g_app.cmb_rating, 1i32);
    xtheme_style_control(g_app.cmb_sort, 1i32);
    xtheme_style_control(g_app.chk_tagged, 2i32);
    let menu: *mut HMENU__ = GetMenu(g_app.hwnd);
    CheckMenuItem(
        menu,
        1409u32,
        (if g_settings.theme_mode == THEME_SYSTEM {
            8i32
        } else {
            0i32
        }) as u32,
    );
    CheckMenuItem(
        menu,
        1410u32,
        (if g_settings.theme_mode == THEME_LIGHT {
            8i32
        } else {
            0i32
        }) as u32,
    );
    CheckMenuItem(
        menu,
        1411u32,
        (if g_settings.theme_mode == THEME_DARK {
            8i32
        } else {
            0i32
        }) as u32,
    );
    CheckMenuItem(
        menu,
        1407u32,
        (if ((g_settings.show_folders) as i32) != 0 {
            8i32
        } else {
            0i32
        }) as u32,
    );
    CheckMenuItem(
        menu,
        1408u32,
        (if ((g_settings.dual_monitor_preview) as i32) != 0 {
            8i32
        } else {
            0i32
        }) as u32,
    );
    SetWindowTextW(
        g_app.btn_theme,
        if g_settings.theme_mode == THEME_LIGHT {
            (windows_sys::w!("Light") as *mut u16)
        } else {
            if g_settings.theme_mode == THEME_DARK {
                (windows_sys::w!("Dark") as *mut u16)
            } else {
                (windows_sys::w!("System") as *mut u16)
            }
        },
    );
    DrawMenuBar(g_app.hwnd);
    RedrawWindow(
        g_app.hwnd,
        std::ptr::null_mut::<tagRECT>(),
        std::ptr::null_mut::<HRGN__>(),
        ((1i32 | 128i32) | 256i32) as u32,
    );
    if (!(g_app.mirror_fs).is_null()) && (IsWindow(g_app.mirror_fs) != 0) {
        xtheme_apply_window(g_app.mirror_fs);
        RedrawWindow(
            g_app.mirror_fs,
            std::ptr::null_mut::<tagRECT>(),
            std::ptr::null_mut::<HRGN__>(),
            ((1i32 | 128i32) | 256i32) as u32,
        );
    }
    update_status_bar();
}

pub unsafe extern "C" fn refresh_favorites_menu() {
    let top: *mut HMENU__ = GetMenu(g_app.hwnd);
    let fav: *mut HMENU__ = GetSubMenu(top, 6i32);
    if (fav).is_null() {
        return;
    }
    while GetMenuItemCount(fav) > 2i32 {
        DeleteMenu(fav, 2u32, 1024u32);
    }
    {
        let mut i: i32 = 0i32;
        while i < g_settings.fav_count {
            {
                AppendMenuW(
                    fav,
                    0u32,
                    (1710i32 + i) as u64,
                    std::ptr::addr_of_mut!(g_settings.favorites[i as usize]) as *mut u16,
                );
            }
            i += 1;
        }
    }
}

unsafe fn shared_app_image() -> Option<Arc<XImage>> {
    (&*std::ptr::addr_of!(g_app.session.current)).clone()
}

pub unsafe fn refresh_preview_session() {
    let Some(image) = shared_app_image() else {
        xui_canvas_set_image(g_app.preview_canvas, std::ptr::null_mut(), true);
        xui_hist_set_data(g_app.histogram, std::ptr::null_mut());
        update_status_bar();
        return;
    };
    let mut hist: XHistogram = std::mem::zeroed();
    let canvas = g_app.preview_canvas;
    image.with_histogram(&mut hist, || {
        xui_canvas_set_shared(canvas, Some(Arc::clone(&image)), true);
    });
    xui_hist_set_data(g_app.histogram, &mut hist);
    update_status_bar();
}
pub unsafe extern "C" fn is_multiframe_ext(path: *mut u16) -> bool {
    let ext: *mut u16 = PathFindExtensionW(path);
    if ((ext).is_null()) || (!((*(ext).offset((0i32) as isize)) != 0)) {
        return false;
    }
    return (((((((_wcsicmp(ext, (windows_sys::w!(".gif") as *mut u16)) == 0i32)
        || (_wcsicmp(ext, (windows_sys::w!(".tif") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".tiff") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".webp") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".heic") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".heif") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".ico") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".cur") as *mut u16)) == 0i32);
}

pub unsafe extern "C" fn clear_preview() {
    if g_app.prev_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
        g_app.prev_gen += 1;
        g_app.prev_pending = false;
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
    }
    xsession_free(std::ptr::addr_of_mut!(g_app.session));
    refresh_preview_session();
}

pub unsafe extern "C" fn allow_selection(index: i32) -> bool {
    if ((index == g_app.selected_vis) && (!(app_image()).is_null()))
        && (_wcsicmp(
            std::ptr::addr_of_mut!(
                (*(g_app.all_items)
                    .offset((*(g_app.vis_indices).offset((index) as isize)) as isize))
                .file_path
            ) as *mut u16,
            std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
        ) == 0i32)
    {
        return true;
    }
    if !xui_confirm_edits(g_app.hwnd, std::ptr::addr_of_mut!(g_app.session)) {
        return false;
    }
    if (((g_app.session.is_dirty) as i32) != 0)
        || ((((*(g_app.all_items).offset((*(g_app.vis_indices).offset((index) as isize)) as isize))
            .is_folder) as i32)
            != 0)
    {
        clear_preview();
    }
    return true;
}

pub unsafe extern "C" fn load_preview_for_vis_index(vis_idx: i32, mut frame: i32) {
    if (vis_idx < 0i32) || (vis_idx >= g_app.vis_count) {
        return;
    }
    let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
        (*(g_app.all_items).offset((*(g_app.vis_indices).offset((vis_idx) as isize)) as isize))
    ));
    if (*it).is_folder {
        return;
    }
    if !xui_confirm_edits(g_app.hwnd, std::ptr::addr_of_mut!(g_app.session)) {
        return;
    }
    clear_preview();
    EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    let preview = (*it).thumb.as_ref().and_then(XImage::duplicate);
    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    if let Some(mut preview) = preview {
        xui_canvas_set_image(g_app.preview_canvas, &mut preview, true);
    }
    if !(g_app.prev_thread).is_null() {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
        g_app.prev_gen += 1;
        wcscpy_s(
            std::ptr::addr_of_mut!(g_app.prev_req_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
        );
        g_app.prev_req_frame = frame;
        g_app.prev_req_vis_idx = vis_idx;
        g_app.prev_pending = true;
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
        WakeConditionVariable(std::ptr::addr_of_mut!(g_app.prev_cv));
        return;
    }
    g_app.frame_cnt =
        if ((is_multiframe_ext(std::ptr::addr_of_mut!((*it).file_path) as *mut u16)) as i32) != 0 {
            ximg_get_frame_count(std::ptr::addr_of_mut!((*it).file_path) as *mut u16)
        } else {
            1i32
        };
    if frame < 0i32 {
        frame = g_app.frame_cnt - 1i32;
    }
    if frame >= g_app.frame_cnt {
        frame = 0i32;
    }
    g_app.frame_idx = frame;
    let loaded: *mut XImage = ximg_load(
        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
        frame,
        g_settings.auto_rotate_exif,
    );
    xsession_free(std::ptr::addr_of_mut!(g_app.session));
    if !(loaded).is_null() {
        (*it).width = (*loaded).width;
        (*it).height = (*loaded).height;
        xsession_init_take(
            std::ptr::addr_of_mut!(g_app.session),
            loaded,
            std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
        );
        refresh_preview_session();
        if (frame == 0i32) && (g_app.frame_cnt > 1i32) {
            xui_canvas_set_animation(
                g_app.preview_canvas,
                ximg_load_animation((*it).file_path.as_mut_ptr()),
            );
        }
        if (!(g_app.mirror_fs).is_null()) && (IsWindow(g_app.mirror_fs) != 0) {
            xui_fullscreen_mirror_show(
                g_app.mirror_fs,
                std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
            );
        }
    }
}

pub unsafe extern "C" fn install_handoff_preview(
    img_owned: *mut XImage,
    path: *mut u16,
    vis_idx: i32,
) {
    if (((img_owned).is_null()) || ((path).is_null()))
        || (!((*(path).offset((0i32) as isize)) != 0))
    {
        ximg_free(img_owned);
        return;
    }
    if g_app.prev_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
        g_app.prev_gen += 1;
        g_app.prev_pending = false;
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
    }
    g_app.frame_idx = 0i32;
    g_app.frame_cnt = if ((is_multiframe_ext(path)) as i32) != 0 {
        ximg_get_frame_count(path)
    } else {
        1i32
    };
    if (vis_idx >= 0i32) && (vis_idx < g_app.vis_count) {
        let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
            (*(g_app.all_items).offset((*(g_app.vis_indices).offset((vis_idx) as isize)) as isize))
        ));
        (*it).width = (*img_owned).width;
        (*it).height = (*img_owned).height;
    }
    xsession_free(std::ptr::addr_of_mut!(g_app.session));
    xsession_init_take(std::ptr::addr_of_mut!(g_app.session), img_owned, path);
    refresh_preview_session();
    if (!(g_app.mirror_fs).is_null()) && (IsWindow(g_app.mirror_fs) != 0) {
        xui_fullscreen_mirror_show(g_app.mirror_fs, path);
    }
}

pub unsafe extern "C" fn ensure_selected_image() -> bool {
    let i: i32 = g_app.selected_vis;
    if (i < 0i32) || (i >= g_app.vis_count) {
        return app_image() != std::ptr::null_mut::<XImage>();
    }
    let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
        (*(g_app.all_items).offset((*(g_app.vis_indices).offset((i) as isize)) as isize))
    ));
    if ((((*it).is_folder) as i32) != 0) || (!(*(g_app.selected_flags).offset((i) as isize))) {
        return false;
    }
    if (!(app_image()).is_null())
        && (!(_wcsicmp(
            std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
            std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
        ) != 0))
    {
        return true;
    }
    if !xui_confirm_edits(g_app.hwnd, std::ptr::addr_of_mut!(g_app.session)) {
        return false;
    }
    let img: *mut XImage = ximg_load(
        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
        0i32,
        g_settings.auto_rotate_exif,
    );
    if (img).is_null() {
        return false;
    }
    install_handoff_preview(img, std::ptr::addr_of_mut!((*it).file_path) as *mut u16, i);
    return true;
}

pub unsafe extern "C" fn cmp_browser_idx(a: *mut c_void, b: *mut c_void) -> i32 {
    let ia: *mut XBrowserItem =
        (std::ptr::addr_of_mut!((*(g_app.all_items).offset((*((a) as *mut i32)) as isize))));
    let ib: *mut XBrowserItem =
        (std::ptr::addr_of_mut!((*(g_app.all_items).offset((*((b) as *mut i32)) as isize))));
    if (((*ia).is_folder) as i32) != (((*ib).is_folder) as i32) {
        return if (((*ia).is_folder) as i32) != 0 {
            -1i32
        } else {
            1i32
        };
    }
    let mut res: i32 = 0i32;
    'switch1: {
        match g_settings.sort_field {
            1 => {
                res = CompareFileTime(
                    (std::ptr::addr_of_mut!((*ia).modified)),
                    (std::ptr::addr_of_mut!((*ib).modified)),
                );
                break 'switch1;
            }
            2 => {
                res = if (*ia).file_size < (*ib).file_size {
                    -1i32
                } else {
                    if (*ia).file_size > (*ib).file_size {
                        1i32
                    } else {
                        0i32
                    }
                };
                break 'switch1;
            }
            3 => {
                res = _wcsicmp(
                    PathFindExtensionW(std::ptr::addr_of_mut!((*ia).file_name) as *mut u16),
                    PathFindExtensionW(std::ptr::addr_of_mut!((*ib).file_name) as *mut u16),
                );
                break 'switch1;
            }
            4 => {
                res = (*ia).rating - (*ib).rating;
                break 'switch1;
            }
            5 => {
                res = (*ia).custom_order - (*ib).custom_order;
                break 'switch1;
            }
            _ => {
                res = _wcsicmp(
                    std::ptr::addr_of_mut!((*ia).file_name) as *mut u16,
                    std::ptr::addr_of_mut!((*ib).file_name) as *mut u16,
                );
                break 'switch1;
            }
        }
    }
    return if ((g_settings.sort_desc) as i32) != 0 {
        -res
    } else {
        res
    };
}

pub unsafe extern "C" fn apply_filter_and_sort() {
    let mut q: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    if !(g_app.filter_edit).is_null() {
        GetWindowTextW(
            g_app.filter_edit,
            std::ptr::addr_of_mut!(q) as *mut u16,
            128i32,
        );
    }
    let tagged_only: bool =
        (!(g_app.chk_tagged).is_null()) && (GetWindowLongPtrW(g_app.chk_tagged, -21i32) == 2i64);
    let mut min_rate: i32 = if !(g_app.cmb_rating).is_null() {
        (SendMessageW(g_app.cmb_rating, 327u32, 0u64, 0i64)) as i32
    } else {
        0i32
    };
    if min_rate < 0i32 {
        min_rate = 0i32;
    }
    if g_app.thumb_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    free((g_app.vis_indices) as *mut c_void);
    free((g_app.selected_flags) as *mut c_void);
    g_app.vis_indices = (calloc((g_app.all_count + 1i32) as u64, 4u64)) as *mut i32;
    g_app.selected_flags = (calloc((g_app.all_count + 1i32) as u64, 1u64)) as *mut bool;
    g_app.vis_count = 0i32;
    {
        let mut i: i32 = 0i32;
        while i < g_app.all_count {
            'step1: {
                let it: *mut XBrowserItem =
                    (std::ptr::addr_of_mut!((*(g_app.all_items).offset((i) as isize))));
                if (((q[0]) as i32) != 0)
                    && ((StrStrIW(
                        std::ptr::addr_of_mut!((*it).file_name) as *mut u16,
                        std::ptr::addr_of_mut!(q) as *mut u16,
                    ))
                    .is_null())
                {
                    break 'step1;
                }
                if !(*it).is_folder {
                    if ((tagged_only as i32) != 0) && (!(*it).is_tagged) {
                        break 'step1;
                    }
                    if (min_rate > 0i32) && ((*it).rating < min_rate) {
                        break 'step1;
                    }
                }
                (*(g_app.vis_indices).offset(
                    ({
                        let place = std::ptr::addr_of_mut!(g_app.vis_count);
                        let prev = *place;
                        *place = prev + 1i32;
                        prev
                    }) as isize,
                )) = i;
            }
            i += 1;
        }
    }
    if g_app.vis_count > 1i32 {
        qsort(
            (g_app.vis_indices) as *mut c_void,
            (g_app.vis_count) as u64,
            4u64,
            (cmp_browser_idx) as *mut c_void,
        );
    }
    g_app.selected_vis = -1i32;
    {
        let mut i: i32 = 0i32;
        'repeat2: while i < g_app.vis_count {
            {
                if !(_wcsicmp(
                    std::ptr::addr_of_mut!(
                        (*(g_app.all_items)
                            .offset((*(g_app.vis_indices).offset((i) as isize)) as isize))
                        .file_path
                    ) as *mut u16,
                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                ) != 0)
                {
                    g_app.selected_vis = i;
                    (*(g_app.selected_flags).offset((i) as isize)) = true;
                    break 'repeat2;
                }
            }
            i += 1;
        }
    }
    g_app.scroll_y = 0i32;
    g_app.vis_first_hint = 0i32;
    g_app.vis_last_hint = if g_app.vis_count > 0i32 {
        if g_app.vis_count < 48i32 {
            g_app.vis_count - 1i32
        } else {
            47i32
        }
    } else {
        0i32
    };
    g_app.ring_down = g_app.vis_last_hint + 1i32;
    g_app.ring_up = -1i32;
    if g_app.thumb_cs_ready {
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    thumb_wake_workers();
    InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 1i32);
    update_status_bar();
}

pub unsafe extern "C" fn sync_scroll_viewport_hints(hwnd: *mut HWND__) {
    if ((hwnd).is_null()) || (g_app.vis_count <= 0i32) {
        return;
    }
    let mut cols: i32 = 1i32;
    let mut cw: i32 = 1i32;
    let mut ch: i32 = 1i32;
    thumb_grid_metrics(
        hwnd,
        std::ptr::addr_of_mut!(cols),
        std::ptr::addr_of_mut!(cw),
        std::ptr::addr_of_mut!(ch),
    );
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let h: i32 = rc.bottom - rc.top;
    if (h <= 0i32) || (ch <= 0i32) {
        return;
    }
    let mut first_row: i32 = g_app.scroll_y / ch;
    let last_row: i32 = ((g_app.scroll_y + h) / ch) + 1i32;
    if first_row < 0i32 {
        first_row = 0i32;
    }
    let first: i32 = first_row * cols;
    let last: i32 = ((last_row + 1i32) * cols) - 1i32;
    if g_app.thumb_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
        thumb_update_viewport_hints_locked(first, last);
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    thumb_wake_workers();
}

pub unsafe extern "C" fn ensure_vis_item_visible(idx: i32) {
    if (((g_app.thumb_grid).is_null()) || (idx < 0i32)) || (idx >= g_app.vis_count) {
        return;
    }
    let mut cols: i32 = 0;
    let mut cw: i32 = 0;
    let mut ch: i32 = 0;
    thumb_grid_metrics(
        g_app.thumb_grid,
        std::ptr::addr_of_mut!(cols),
        std::ptr::addr_of_mut!(cw),
        std::ptr::addr_of_mut!(ch),
    );
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(g_app.thumb_grid, std::ptr::addr_of_mut!(rc));
    let h: i32 = rc.bottom - rc.top;
    if (h <= 0i32) || (ch <= 0i32) {
        return;
    }
    let row: i32 = idx / cols;
    let item_top: i32 = 8i32 + (row * ch);
    let item_bot: i32 = item_top + ch;
    if item_top < g_app.scroll_y {
        g_app.scroll_y = item_top - 8i32;
        if g_app.scroll_y < 0i32 {
            g_app.scroll_y = 0i32;
        }
    } else {
        if item_bot > (g_app.scroll_y + h) {
            g_app.scroll_y = (item_bot - h) + 8i32;
            if g_app.scroll_y < 0i32 {
                g_app.scroll_y = 0i32;
            }
        }
    }
    sync_scroll_viewport_hints(g_app.thumb_grid);
}

pub unsafe extern "C" fn select_vis_index(mut idx: i32) {
    if g_app.vis_count <= 0i32 {
        return;
    }
    if idx < 0i32 {
        idx = if ((g_settings.wrap_navigation) as i32) != 0 {
            g_app.vis_count - 1i32
        } else {
            0i32
        };
    }
    if idx >= g_app.vis_count {
        idx = if ((g_settings.wrap_navigation) as i32) != 0 {
            0i32
        } else {
            g_app.vis_count - 1i32
        };
    }
    if !allow_selection(idx) {
        return;
    }
    memset(
        (g_app.selected_flags) as *mut c_void,
        0i32,
        ((g_app.vis_count) as u64) as usize,
    );
    (*(g_app.selected_flags).offset((idx) as isize)) = true;
    g_app.selected_vis = idx;
    ensure_vis_item_visible(idx);
    if (!(*(g_app.all_items).offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
        .is_folder)
        && (_wcsicmp(
            std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
            std::ptr::addr_of_mut!(
                (*(g_app.all_items).offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
                    .file_path
            ) as *mut u16,
        ) != 0)
    {
        load_preview_for_vis_index(idx, 0i32);
    }
    InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 0i32);
    update_status_bar();
}

pub unsafe extern "C" fn select_next_image(step: i32) {
    if (g_app.vis_count <= 0i32) || (step == 0i32) {
        return;
    }
    let dir: i32 = if step > 0i32 { 1i32 } else { -1i32 };
    let mut cur: i32 = g_app.selected_vis;
    if (cur < 0i32) || (cur >= g_app.vis_count) {
        cur = if dir > 0i32 { -1i32 } else { g_app.vis_count };
    }
    let mut cand: i32 = cur;
    {
        let mut tried: i32 = 0i32;
        while tried < g_app.vis_count {
            {
                cand += dir;
                if cand < 0i32 {
                    if !g_settings.wrap_navigation {
                        return;
                    }
                    cand = g_app.vis_count - 1i32;
                } else {
                    if cand >= g_app.vis_count {
                        if !g_settings.wrap_navigation {
                            return;
                        }
                        cand = 0i32;
                    }
                }
                if !(*(g_app.all_items)
                    .offset((*(g_app.vis_indices).offset((cand) as isize)) as isize))
                .is_folder
                {
                    select_vis_index(cand);
                    return;
                }
            }
            tried += 1;
        }
    }
    select_vis_index(cur + dir);
}

pub unsafe extern "C" fn hash_wstr_ci(mut s: *mut u16) -> u32 {
    let mut h: u32 = 2166136261u32;
    if !(s).is_null() {
        {
            while (*s) != 0 {
                {
                    let mut c: u16 = *s;
                    if ((c as i32) >= 65i32) && ((c as i32) <= 90i32) {
                        c = (((c as i32) - 65i32) + 97i32) as u16;
                    }
                    h ^= (c as u32) & 255u32;
                    h = h.wrapping_mul(16777619u32);
                    h ^= (((c as i32) >> 8i32) as u32) & 255u32;
                    h = h.wrapping_mul(16777619u32);
                }
                ({
                    let place = std::ptr::addr_of_mut!(s);
                    let prev = *place;
                    *place = prev.wrapping_offset(1);
                    prev
                });
            }
        }
    }
    return h;
}

pub unsafe extern "C" fn navigate_to_folder_ex(
    folder: *mut u16,
    select_file: *mut u16,
    load_preview: bool,
) {
    let mut norm_folder: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut sel_copy: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if (!(select_file).is_null()) && (((*(select_file).offset((0i32) as isize)) as i32) != 0) {
        wcscpy_s(
            std::ptr::addr_of_mut!(sel_copy) as *mut u16,
            260u64,
            select_file,
        );
    }
    if !normalize_folder_path(
        folder,
        std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        260u64,
    ) {
        return;
    }
    let attr: u32 = GetFileAttributesW(std::ptr::addr_of_mut!(norm_folder) as *mut u16);
    if attr == ((-1i32) as u32) {
        return;
    }
    if !((attr & 16u32) != 0) {
        wcscpy_s(
            std::ptr::addr_of_mut!(sel_copy) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        );
        if !xsettings_get_parent_dir(
            std::ptr::addr_of_mut!(sel_copy) as *mut u16,
            std::ptr::addr_of_mut!(norm_folder) as *mut u16,
            260u64,
        ) {
            return;
        }
    }
    if !xui_confirm_edits(g_app.hwnd, std::ptr::addr_of_mut!(g_app.session)) {
        return;
    }
    clear_preview();
    let folder_changed: bool = _wcsicmp(
        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
        std::ptr::addr_of_mut!(norm_folder) as *mut u16,
    ) != 0i32;
    if ((folder_changed as i32) != 0) && (!(g_app.filter_edit).is_null()) {
        SetWindowTextW(g_app.filter_edit, (windows_sys::w!("") as *mut u16));
    }
    wcscpy_s(
        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
        260u64,
        std::ptr::addr_of_mut!(norm_folder) as *mut u16,
    );
    if ((folder_changed as i32) != 0)
        || (_wcsicmp(
            std::ptr::addr_of_mut!(g_settings.last_folder) as *mut u16,
            std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        ) != 0i32)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(g_settings.last_folder) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        );
        xsettings_save(
            std::ptr::addr_of_mut!(g_settings),
            std::ptr::null_mut::<u16>(),
        );
    }
    SetWindowTextW(
        g_app.addr_edit,
        std::ptr::addr_of_mut!(norm_folder) as *mut u16,
    );
    {
        let mut wtitle: [u16; 292] = unsafe { std::mem::zeroed::<[u16; 292]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(wtitle) as *mut u16,
            (260i32 + 32i32) as u64,
            (-1i32) as u64,
            (windows_sys::w!("xImage - %s") as *mut u16),
            std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        );
        SetWindowTextW(g_app.hwnd, std::ptr::addr_of_mut!(wtitle) as *mut u16);
    }
    let mut cap: i32 = 128i32;
    let mut new_count: i32 = 0i32;
    let mut new_items: *mut XBrowserItem = (calloc(cap as u64, 1112u64)) as *mut XBrowserItem;
    let mut pattern: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    join_path(
        std::ptr::addr_of_mut!(pattern) as *mut u16,
        260u64,
        std::ptr::addr_of_mut!(norm_folder) as *mut u16,
        (windows_sys::w!("*") as *mut u16),
    );
    let mut fd: _WIN32_FIND_DATAW = unsafe { std::mem::zeroed::<_WIN32_FIND_DATAW>() };
    let h: *mut c_void = FindFirstFileExW(
        std::ptr::addr_of_mut!(pattern) as *mut u16,
        FindExInfoBasic,
        (std::ptr::addr_of_mut!(fd)) as *mut c_void,
        FindExSearchNameMatch,
        std::ptr::null_mut::<c_void>(),
        2u32,
    );
    if h != (((-1i32) as i64) as *mut c_void) {
        'repeat1: loop {
            'step1: {
                if (((fd.cFileName[0]) as i32) == 46i32)
                    && ((((fd.cFileName[1]) as i32) == 0i32)
                        || ((((fd.cFileName[1]) as i32) == 46i32)
                            && (((fd.cFileName[2]) as i32) == 0i32)))
                {
                    break 'step1;
                }
                if (!g_settings.show_hidden) && ((fd.dwFileAttributes & 2u32) != 0) {
                    break 'step1;
                }
                let is_dir: bool = (fd.dwFileAttributes & 16u32) != 0u32;
                if ((is_dir as i32) != 0) && (!g_settings.show_folders) {
                    break 'step1;
                }
                if (!is_dir)
                    && (!ximg_is_supported_file(std::ptr::addr_of_mut!(fd.cFileName) as *mut u16))
                {
                    break 'step1;
                }
                if new_count >= cap {
                    cap *= 2i32;
                    let grown: *mut XBrowserItem =
                        (realloc((new_items) as *mut c_void, 1112u64 * (cap as u64)))
                            as *mut XBrowserItem;
                    if (grown).is_null() {
                        break 'repeat1;
                    }
                    new_items = grown;
                }
                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                    (*(new_items).offset(
                        ({
                            let place = std::ptr::addr_of_mut!(new_count);
                            let prev = *place;
                            *place = prev + 1i32;
                            prev
                        }) as isize
                    ))
                ));
                memset((it) as *mut c_void, 0i32, 1112u64 as usize);
                join_path(
                    std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(norm_folder) as *mut u16,
                    std::ptr::addr_of_mut!(fd.cFileName) as *mut u16,
                );
                wcscpy_s(
                    std::ptr::addr_of_mut!((*it).file_name) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(fd.cFileName) as *mut u16,
                );
                (*it).is_folder = is_dir;
                (*it).modified = fd.ftLastWriteTime;
                let mut li: _LARGE_INTEGER = unsafe { std::mem::zeroed::<_LARGE_INTEGER>() };
                li.inner0.HighPart = (fd.nFileSizeHigh) as i32;
                li.inner0.LowPart = fd.nFileSizeLow;
                (*it).file_size = li.QuadPart;
                if !is_dir {
                    xdb_get_meta(
                        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                        (std::ptr::addr_of_mut!((*it).is_tagged)),
                        (std::ptr::addr_of_mut!((*it).rating)),
                        (std::ptr::addr_of_mut!((*it).custom_order)),
                    );
                }
            }
            if !(FindNextFileW(h, std::ptr::addr_of_mut!(fd)) != 0) {
                break;
            }
        }
        FindClose(h);
    }
    let target_bw: i32 = if g_settings.thumb_size < 64i32 {
        64i32
    } else {
        g_settings.thumb_size
    };
    let mut target_bh: i32 = target_bw - 14i32;
    if target_bh < 48i32 {
        target_bh = 48i32;
    }
    let mut old_items: *mut XBrowserItem = std::ptr::null_mut::<XBrowserItem>();
    let mut old_count: i32 = 0i32;
    if g_app.thumb_cs_ready {
        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    g_app.thumb_gen += 1;
    old_items = g_app.all_items;
    old_count = g_app.all_count;
    let mut preserved_bytes: u64 = 0u64;
    if (((!folder_changed) && (!(old_items).is_null())) && (old_count > 0i32)) && (new_count > 0i32)
    {
        let mut ht_cap: i32 = 64i32;
        while ht_cap < ((old_count * 2i32) + 16i32) {
            ht_cap <<= 1i32;
        }
        let ht: *mut i32 = (malloc(4u64 * (ht_cap as u64))) as *mut i32;
        if !(ht).is_null() {
            {
                let mut i: i32 = 0i32;
                while i < ht_cap {
                    {
                        (*(ht).offset((i) as isize)) = -1i32;
                    }
                    i += 1;
                }
            }
            let mask: u32 = (ht_cap - 1i32) as u32;
            {
                let mut i: i32 = 0i32;
                while i < old_count {
                    {
                        if ((!(*(old_items).offset((i) as isize)).is_folder)
                            && (!((*(old_items).offset((i) as isize)).thumb).is_null()))
                            && ((*(old_items).offset((i) as isize)).thumb_state == THUMB_READY)
                        {
                            let mut slot: u32 = hash_wstr_ci(std::ptr::addr_of_mut!(
                                (*(old_items).offset((i) as isize)).file_name
                            )
                                as *mut u16)
                                & mask;
                            while (*(ht).offset((slot) as isize)) != (-1i32) {
                                slot = (slot + 1u32) & mask;
                            }
                            (*(ht).offset((slot) as isize)) = i;
                        }
                    }
                    i += 1;
                }
            }
            {
                let mut i: i32 = 0i32;
                while i < new_count {
                    'step4: {
                        let ni: *mut XBrowserItem =
                            (std::ptr::addr_of_mut!((*(new_items).offset((i) as isize))));
                        if (*ni).is_folder {
                            break 'step4;
                        }
                        let mut slot: u32 =
                            hash_wstr_ci(std::ptr::addr_of_mut!((*ni).file_name) as *mut u16)
                                & mask;
                        {
                            let mut step: i32 = 0i32;
                            'repeat5: while step < ht_cap {
                                {
                                    let oi: i32 = *(ht).offset((slot) as isize);
                                    if oi < 0i32 {
                                        break 'repeat5;
                                    }
                                    let old: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                        (*(old_items).offset((oi) as isize))
                                    ));
                                    if ((((_wcsicmp(
                                        std::ptr::addr_of_mut!((*old).file_name) as *mut u16,
                                        std::ptr::addr_of_mut!((*ni).file_name) as *mut u16,
                                    ) == 0i32)
                                        && ((*old).file_size == (*ni).file_size))
                                        && (CompareFileTime(
                                            (std::ptr::addr_of_mut!((*old).modified)),
                                            (std::ptr::addr_of_mut!((*ni).modified)),
                                        ) == 0i32))
                                        && ((*old).thumb_target_w == target_bw))
                                        && ((*old).thumb_target_h == target_bh)
                                    {
                                        (*ni).thumb = (*old).thumb;
                                        (*old).thumb = std::ptr::null_mut::<XImage>();
                                        (*ni).width = (*old).width;
                                        (*ni).height = (*old).height;
                                        (*ni).thumb_target_w = (*old).thumb_target_w;
                                        (*ni).thumb_target_h = (*old).thumb_target_h;
                                        (*ni).thumb_state = THUMB_READY;
                                        (*ni).thumb_loaded = true;
                                        if !((*ni).thumb).is_null() {
                                            preserved_bytes += (((*(*ni).thumb).stride) as u64)
                                                * (((*(*ni).thumb).height) as u64);
                                        }
                                        break 'repeat5;
                                    }
                                    slot = (slot + 1u32) & mask;
                                }
                                step += 1;
                            }
                        }
                    }
                    i += 1;
                }
            }
            free((ht) as *mut c_void);
        }
    }
    g_app.all_items = new_items;
    g_app.all_count = new_count;
    g_app.thumb_mem_bytes = preserved_bytes;
    g_app.vis_count = 0i32;
    if g_app.thumb_cs_ready {
        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
    }
    {
        let mut i: i32 = 0i32;
        while i < old_count {
            {
                ximg_free((*(old_items).offset((i) as isize)).thumb);
            }
            i += 1;
        }
    }
    free((old_items) as *mut c_void);
    thumb_drain_retired_ui();
    apply_filter_and_sort();
    let mut sel_norm: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if sel_copy[0] != 0 {
        normalize_folder_path(
            std::ptr::addr_of_mut!(sel_copy) as *mut u16,
            std::ptr::addr_of_mut!(sel_norm) as *mut u16,
            260u64,
        );
    }
    let sel_name: *mut u16 = if ((sel_norm[0]) as i32) != 0 {
        PathFindFileNameW(std::ptr::addr_of_mut!(sel_norm) as *mut u16)
    } else {
        std::ptr::null_mut::<u16>()
    };
    let mut target_vis: i32 = -1i32;
    {
        let mut i: i32 = 0i32;
        'repeat7: while i < g_app.vis_count {
            {
                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                    (*(g_app.all_items)
                        .offset((*(g_app.vis_indices).offset((i) as isize)) as isize))
                ));
                if (((sel_norm[0]) as i32) != 0)
                    && ((_wcsicmp(
                        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                        std::ptr::addr_of_mut!(sel_norm) as *mut u16,
                    ) == 0i32)
                        || ((((!(sel_name).is_null())
                            && (((*(sel_name).offset((0i32) as isize)) as i32) != 0))
                            && (!(*it).is_folder))
                            && (_wcsicmp(
                                std::ptr::addr_of_mut!((*it).file_name) as *mut u16,
                                sel_name,
                            ) == 0i32)))
                {
                    target_vis = i;
                    break 'repeat7;
                }
                if ((!(sel_norm[0] != 0)) && (!(*it).is_folder)) && (target_vis < 0i32) {
                    target_vis = i;
                }
            }
            i += 1;
        }
    }
    if target_vis >= 0i32 {
        g_app.selected_vis = target_vis;
        (*(g_app.selected_flags).offset((target_vis) as isize)) = true;
        ensure_vis_item_visible(target_vis);
        let mut pri_lo: i32 = target_vis - 24i32;
        let mut pri_hi: i32 = target_vis + 40i32;
        if pri_lo < 0i32 {
            pri_lo = 0i32;
        }
        if pri_hi >= g_app.vis_count {
            pri_hi = g_app.vis_count - 1i32;
        }
        if g_app.thumb_cs_ready {
            EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
            thumb_update_viewport_hints_locked(pri_lo, pri_hi);
            LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
        }
        if load_preview {
            load_preview_for_vis_index(target_vis, 0i32);
        }
    } else {
        xsession_free(std::ptr::addr_of_mut!(g_app.session));
        refresh_preview_session();
    }
    thumb_wake_workers();
    if !g_app.tree_user_nav {
        tree_sync_to_folder(std::ptr::addr_of_mut!(norm_folder) as *mut u16);
    }
    InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 1i32);
}

pub unsafe extern "C" fn navigate_to_folder(folder: *mut u16, select_file: *mut u16) {
    navigate_to_folder_ex(folder, select_file, true);
}

pub unsafe extern "C" fn query_network_drive_remote(letter: u16, out: *mut u16, cap: u64) -> bool {
    if ((out).is_null()) || (cap == 0u64) {
        return false;
    }
    (*(out).offset((0i32) as isize)) = 0u16;
    let mut reg_path: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(reg_path) as *mut u16,
        32u64,
        (-1i32) as u64,
        (windows_sys::w!("Network\\%c") as *mut u16),
        letter as i32,
    );
    let mut hKey: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    if RegOpenKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(reg_path) as *mut u16,
        0u32,
        ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
        std::ptr::addr_of_mut!(hKey),
    ) == 0i32
    {
        let mut type_: u32 = 0u32;
        let mut cb: u32 = (cap * 2u64) as u32;
        let rc: i32 = RegQueryValueExW(
            hKey,
            (windows_sys::w!("RemotePath") as *mut u16),
            std::ptr::null_mut::<u32>(),
            std::ptr::addr_of_mut!(type_),
            (out) as *mut u8,
            std::ptr::addr_of_mut!(cb),
        );
        RegCloseKey(hKey);
        if ((rc == 0i32) && ((type_ == 1u32) || (type_ == 2u32)))
            && (((*(out).offset((0i32) as isize)) as i32) != 0)
        {
            (*(out).offset(((cap).wrapping_sub(1u64)) as isize)) = 0u16;
            return true;
        }
        (*(out).offset((0i32) as isize)) = 0u16;
    }
    static mut pWNetGetConnectionW: *mut c_void = std::ptr::null_mut::<c_void>();
    static mut mpr_tried: bool = false;
    if !mpr_tried {
        mpr_tried = true;
        let hmpr: *mut HINSTANCE__ = LoadLibraryW((windows_sys::w!("mpr.dll") as *mut u16));
        if !(hmpr).is_null() {
            pWNetGetConnectionW =
                GetProcAddress(hmpr, b"WNetGetConnectionW\x00".as_ptr() as *mut i8);
        }
    }
    if !(pWNetGetConnectionW).is_null() {
        let mut local: [u16; 4] = [letter, 58u16, 0u16, 0];
        let mut len: u32 = cap as u32;
        let rc: u32 = (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut u16, *mut u16, *mut u32) -> u32,
        >(pWNetGetConnectionW))(
            std::ptr::addr_of_mut!(local) as *mut u16,
            out,
            std::ptr::addr_of_mut!(len),
        );
        if ((rc == 0u32) || (rc == 1201u32)) && (((*(out).offset((0i32) as isize)) as i32) != 0) {
            (*(out).offset(((cap).wrapping_sub(1u64)) as isize)) = 0u16;
            return true;
        }
        (*(out).offset((0i32) as isize)) = 0u16;
    }
    return false;
}

pub unsafe extern "C" fn tree_format_drive_label(root: *mut u16, out: *mut u16, cap: u64) {
    if (((root).is_null()) || ((out).is_null())) || (cap == 0u64) {
        return;
    }
    let dt: u32 = GetDriveTypeW(root);
    if dt == 4u32 {
        let mut remote: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if query_network_drive_remote(
            *(root).offset((0i32) as isize),
            std::ptr::addr_of_mut!(remote) as *mut u16,
            260u64,
        ) {
            _snwprintf_s(
                out,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%s (%s)") as *mut u16),
                root,
                std::ptr::addr_of_mut!(remote) as *mut u16,
            );
            return;
        }
        wcscpy_s(out, cap, root);
        return;
    }
    if ((dt == 3u32) || (dt == 2u32)) || (dt == 6u32) {
        let mut old_err: u32 = 0u32;
        SetThreadErrorMode(1u32, std::ptr::addr_of_mut!(old_err));
        let mut vol: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
        let ok: i32 = GetVolumeInformationW(
            root,
            std::ptr::addr_of_mut!(vol) as *mut u16,
            128u32,
            std::ptr::null_mut::<u32>(),
            std::ptr::null_mut::<u32>(),
            std::ptr::null_mut::<u32>(),
            std::ptr::null_mut::<u16>(),
            0u32,
        );
        SetThreadErrorMode(old_err, std::ptr::null_mut::<u32>());
        if (ok != 0) && (((vol[0]) as i32) != 0) {
            _snwprintf_s(
                out,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%s (%s)") as *mut u16),
                root,
                std::ptr::addr_of_mut!(vol) as *mut u16,
            );
            return;
        }
        if dt == 3u32 {
            _snwprintf_s(
                out,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%s (Local Disk)") as *mut u16),
                root,
            );
            return;
        }
    }
    wcscpy_s(out, cap, root);
}

pub unsafe extern "C" fn tree_add_dir(
    tree: *mut HWND__,
    parent: *mut _TREEITEM,
    label: *mut u16,
    path: *mut u16,
) -> *mut _TREEITEM {
    let mut tvis: tagTVINSERTSTRUCTW = unsafe { std::mem::zeroed::<tagTVINSERTSTRUCTW>() };
    memset(
        (std::ptr::addr_of_mut!(tvis)) as *mut c_void,
        0i32,
        96u64 as usize,
    );
    tvis.hParent = parent;
    tvis.hInsertAfter = ((-65534i32) as u64) as *mut _TREEITEM;
    tvis.inner2.item.mask = ((1i32 | 4i32) | 64i32) as u32;
    tvis.inner2.item.pszText = label;
    tvis.inner2.item.lParam = (_wcsdup(path)) as i64;
    tvis.inner2.item.cChildren = 1i32;
    return (SendMessageW(
        tree,
        (4352i32 + 50i32) as u32,
        0u64,
        (std::ptr::addr_of_mut!(tvis)) as i64,
    )) as *mut _TREEITEM;
}

pub unsafe extern "C" fn tree_get_item_path(tree: *mut HWND__, item: *mut _TREEITEM) -> *mut u16 {
    if ((tree).is_null()) || ((item).is_null()) {
        return std::ptr::null_mut::<u16>();
    }
    let mut ti: tagTVITEMW = unsafe { std::mem::zeroed::<tagTVITEMW>() };
    memset(
        (std::ptr::addr_of_mut!(ti)) as *mut c_void,
        0i32,
        56u64 as usize,
    );
    ti.mask = 4u32;
    ti.hItem = item;
    if !(((SendMessageW(
        tree,
        (4352i32 + 62i32) as u32,
        0u64,
        (std::ptr::addr_of_mut!(ti)) as i64,
    )) as i32)
        != 0)
    {
        return std::ptr::null_mut::<u16>();
    }
    return (ti.lParam) as *mut u16;
}

pub unsafe extern "C" fn tree_free_params(tree: *mut HWND__, mut item: *mut _TREEITEM) {
    while !(item).is_null() {
        let child: *mut _TREEITEM =
            (SendMessageW(tree, (4352i32 + 10i32) as u32, 4u64, item as i64)) as *mut _TREEITEM;
        if !(child).is_null() {
            tree_free_params(tree, child);
        }
        let mut ti: tagTVITEMW = unsafe { std::mem::zeroed::<tagTVITEMW>() };
        memset(
            (std::ptr::addr_of_mut!(ti)) as *mut c_void,
            0i32,
            56u64 as usize,
        );
        ti.mask = 4u32;
        ti.hItem = item;
        if (((SendMessageW(
            tree,
            (4352i32 + 62i32) as u32,
            0u64,
            (std::ptr::addr_of_mut!(ti)) as i64,
        )) as i32)
            != 0)
            && (ti.lParam != 0)
        {
            free((ti.lParam) as *mut c_void);
        }
        item = (SendMessageW(tree, (4352i32 + 10i32) as u32, 1u64, item as i64)) as *mut _TREEITEM;
    }
}

pub unsafe extern "C" fn cmp_wstr_ptr_ci(a: *mut c_void, b: *mut c_void) -> i32 {
    let sa: *mut u16 = *((a) as *mut *mut u16);
    let sb: *mut u16 = *((b) as *mut *mut u16);
    return _wcsicmp(sa, sb);
}

pub unsafe extern "C" fn tree_populate_children(tree: *mut HWND__, item: *mut _TREEITEM) -> bool {
    if ((tree).is_null()) || ((item).is_null()) {
        return false;
    }
    if !((SendMessageW(tree, (4352i32 + 10i32) as u32, 4u64, item as i64)) as *mut _TREEITEM)
        .is_null()
    {
        return true;
    }
    let p: *mut u16 = tree_get_item_path(tree, item);
    if ((p).is_null()) || (!((*(p).offset((0i32) as isize)) != 0)) {
        return false;
    }
    let mut pat: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    join_path(
        std::ptr::addr_of_mut!(pat) as *mut u16,
        260u64,
        p,
        (windows_sys::w!("*") as *mut u16),
    );
    let mut cap: i32 = 32i32;
    let mut count: i32 = 0i32;
    let mut names: *mut *mut u16 = (malloc(8u64 * (cap as u64))) as *mut *mut u16;
    if (names).is_null() {
        return false;
    }
    let mut fd: _WIN32_FIND_DATAW = unsafe { std::mem::zeroed::<_WIN32_FIND_DATAW>() };
    let fh: *mut c_void = FindFirstFileExW(
        std::ptr::addr_of_mut!(pat) as *mut u16,
        FindExInfoBasic,
        (std::ptr::addr_of_mut!(fd)) as *mut c_void,
        FindExSearchNameMatch,
        std::ptr::null_mut::<c_void>(),
        2u32,
    );
    if fh != (((-1i32) as i64) as *mut c_void) {
        'repeat1: loop {
            {
                if (((fd.dwFileAttributes & 16u32) != 0)
                    && (!((((fd.cFileName[0]) as i32) == 46i32)
                        && ((((fd.cFileName[1]) as i32) == 0i32)
                            || ((((fd.cFileName[1]) as i32) == 46i32)
                                && (((fd.cFileName[2]) as i32) == 0i32))))))
                    && ((((g_settings.show_hidden) as i32) != 0)
                        || (!((fd.dwFileAttributes & 2u32) != 0)))
                {
                    if count >= cap {
                        cap *= 2i32;
                        let grown: *mut *mut u16 =
                            (realloc((names) as *mut c_void, 8u64 * (cap as u64))) as *mut *mut u16;
                        if (grown).is_null() {
                            break 'repeat1;
                        }
                        names = grown;
                    }
                    let dup: *mut u16 = _wcsdup(std::ptr::addr_of_mut!(fd.cFileName) as *mut u16);
                    if !(dup).is_null() {
                        (*(names).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(count);
                                let prev = *place;
                                *place = prev + 1i32;
                                prev
                            }) as isize,
                        )) = dup;
                    }
                }
            }
            if !(FindNextFileW(fh, std::ptr::addr_of_mut!(fd)) != 0) {
                break;
            }
        }
        FindClose(fh);
    }
    if count > 1i32 {
        qsort(
            (names) as *mut c_void,
            count as u64,
            8u64,
            (cmp_wstr_ptr_ci) as *mut c_void,
        );
    }
    {
        let mut i: i32 = 0i32;
        while i < count {
            {
                let mut sub: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                join_path(
                    std::ptr::addr_of_mut!(sub) as *mut u16,
                    260u64,
                    p,
                    *(names).offset((i) as isize),
                );
                tree_add_dir(
                    tree,
                    item,
                    *(names).offset((i) as isize),
                    std::ptr::addr_of_mut!(sub) as *mut u16,
                );
                free((*(names).offset((i) as isize)) as *mut c_void);
            }
            i += 1;
        }
    }
    free((names) as *mut c_void);
    if count == 0i32 {
        let mut ci: tagTVITEMW = unsafe { std::mem::zeroed::<tagTVITEMW>() };
        memset(
            (std::ptr::addr_of_mut!(ci)) as *mut c_void,
            0i32,
            56u64 as usize,
        );
        ci.mask = 64u32;
        ci.hItem = item;
        ci.cChildren = 0i32;
        ((SendMessageW(
            tree,
            (4352i32 + 63i32) as u32,
            0u64,
            (std::ptr::addr_of_mut!(ci)) as i64,
        )) as i32);
        return false;
    }
    return true;
}

pub unsafe extern "C" fn tree_find_child_by_path(
    tree: *mut HWND__,
    parent: *mut _TREEITEM,
    target_path: *mut u16,
) -> *mut _TREEITEM {
    let mut h: *mut _TREEITEM = if !(parent).is_null() {
        (SendMessageW(tree, (4352i32 + 10i32) as u32, 4u64, parent as i64)) as *mut _TREEITEM
    } else {
        (SendMessageW(
            tree,
            (4352i32 + 10i32) as u32,
            0u64,
            (std::ptr::null_mut::<_TREEITEM>()) as i64,
        )) as *mut _TREEITEM
    };
    while !(h).is_null() {
        let p: *mut u16 = tree_get_item_path(tree, h);
        if (!(p).is_null()) && (_wcsicmp(p, target_path) == 0i32) {
            return h;
        }
        h = (SendMessageW(tree, (4352i32 + 10i32) as u32, 1u64, h as i64)) as *mut _TREEITEM;
    }
    return std::ptr::null_mut::<_TREEITEM>();
}

pub unsafe extern "C" fn tree_ensure_sel_visible() {
    if (g_app.tree).is_null() {
        return;
    }
    let sel: *mut _TREEITEM = (SendMessageW(
        g_app.tree,
        (4352i32 + 10i32) as u32,
        9u64,
        (std::ptr::null_mut::<_TREEITEM>()) as i64,
    )) as *mut _TREEITEM;
    if (sel).is_null() {
        return;
    }
    ((SendMessageW(g_app.tree, (4352i32 + 20i32) as u32, 0u64, sel as i64)) as i32);
    SendMessageW(g_app.tree, 276u32, 6u64, 0i64);
    let mut irc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    let mut crc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    if (({
        ({
            let value = sel;
            (*((std::ptr::addr_of_mut!(irc)) as *mut *mut _TREEITEM)) = value;
            value
        });
        (SendMessageW(
            g_app.tree,
            (4352i32 + 4i32) as u32,
            1u64,
            (std::ptr::addr_of_mut!(irc)) as i64,
        )) as i32
    }) != 0)
        && (GetClientRect(g_app.tree, std::ptr::addr_of_mut!(crc)) != 0)
    {
        if irc.right > crc.right {
            ((SendMessageW(g_app.tree, (4352i32 + 20i32) as u32, 0u64, sel as i64)) as i32);
        }
    }
}

pub unsafe extern "C" fn tree_sync_to_folder(folder: *mut u16) {
    if (((g_app.tree).is_null()) || ((folder).is_null()))
        || (!((*(folder).offset((0i32) as isize)) != 0))
    {
        return;
    }
    let mut norm: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if !normalize_folder_path(folder, std::ptr::addr_of_mut!(norm) as *mut u16, 260u64) {
        return;
    }
    let mut cur: *mut _TREEITEM = std::ptr::null_mut::<_TREEITEM>();
    let mut cur_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if g_app.tree_root[0] != 0 {
        let rlen: u64 = wcslen(std::ptr::addr_of_mut!(g_app.tree_root) as *mut u16);
        let under: bool = (_wcsnicmp(
            std::ptr::addr_of_mut!(norm) as *mut u16,
            std::ptr::addr_of_mut!(g_app.tree_root) as *mut u16,
            rlen,
        ) == 0i32)
            && (((((norm[rlen as usize]) as i32) == 0i32)
                || (((norm[rlen as usize]) as i32) == 92i32))
                || (((g_app.tree_root[((rlen).wrapping_sub(1u64)) as usize]) as i32) == 92i32));
        if !under {
            return;
        }
        cur = (SendMessageW(
            g_app.tree,
            (4352i32 + 10i32) as u32,
            0u64,
            (std::ptr::null_mut::<_TREEITEM>()) as i64,
        )) as *mut _TREEITEM;
        if (cur).is_null() {
            return;
        }
        wcscpy_s(
            std::ptr::addr_of_mut!(cur_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(g_app.tree_root) as *mut u16,
        );
    } else {
        if (((norm[0]) as i32) != 0) && (((norm[1]) as i32) == 58i32) {
            let drv: u16 = (if (((norm[0]) as i32) >= 97i32) && (((norm[0]) as i32) <= 122i32) {
                (((((norm[0]) as i32) - 97i32) + 65i32) as u16) as i32
            } else {
                (norm[0]) as i32
            }) as u16;
            let mut root: [u16; 8] = [drv, 58u16, 92u16, 0u16, 0, 0, 0, 0];
            cur = tree_find_child_by_path(
                g_app.tree,
                std::ptr::null_mut::<_TREEITEM>(),
                std::ptr::addr_of_mut!(root) as *mut u16,
            );
            if (cur).is_null() {
                let mut label: [u16; 292] = unsafe { std::mem::zeroed::<[u16; 292]>() };
                tree_format_drive_label(
                    std::ptr::addr_of_mut!(root) as *mut u16,
                    std::ptr::addr_of_mut!(label) as *mut u16,
                    (260i32 + 32i32) as u64,
                );
                cur = tree_add_dir(
                    g_app.tree,
                    ((-65536i32) as u64) as *mut _TREEITEM,
                    std::ptr::addr_of_mut!(label) as *mut u16,
                    std::ptr::addr_of_mut!(root) as *mut u16,
                );
            }
            if (cur).is_null() {
                return;
            }
            wcscpy_s(
                std::ptr::addr_of_mut!(cur_path) as *mut u16,
                260u64,
                std::ptr::addr_of_mut!(root) as *mut u16,
            );
        } else {
            if (((norm[0]) as i32) == 92i32) && (((norm[1]) as i32) == 92i32) {
                let s1: *mut u16 = wcschr(
                    (std::ptr::addr_of_mut!(norm) as *mut u16).wrapping_offset((2i32) as isize),
                    92u16,
                );
                if ((s1).is_null()) || (!((*(s1).offset((1i32) as isize)) != 0)) {
                    return;
                }
                let s2: *mut u16 = wcschr((s1).wrapping_offset((1i32) as isize), 92u16);
                let mut rlen: u64 = if !(s2).is_null() {
                    ((s2).offset_from(std::ptr::addr_of_mut!(norm) as *mut u16) as i64) as u64
                } else {
                    wcslen(std::ptr::addr_of_mut!(norm) as *mut u16)
                };
                if rlen >= 260u64 {
                    rlen = (260i32 - 1i32) as u64;
                }
                wcsncpy_s(
                    std::ptr::addr_of_mut!(cur_path) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(norm) as *mut u16,
                    rlen,
                );
                cur_path[rlen as usize] = 0u16;
                cur = tree_find_child_by_path(
                    g_app.tree,
                    std::ptr::null_mut::<_TREEITEM>(),
                    std::ptr::addr_of_mut!(cur_path) as *mut u16,
                );
                if (cur).is_null() {
                    cur = tree_add_dir(
                        g_app.tree,
                        ((-65536i32) as u64) as *mut _TREEITEM,
                        std::ptr::addr_of_mut!(cur_path) as *mut u16,
                        std::ptr::addr_of_mut!(cur_path) as *mut u16,
                    );
                }
                if (cur).is_null() {
                    return;
                }
            } else {
                return;
            }
        }
    }
    g_app.tree_syncing = true;
    SendMessageW(g_app.tree, 11u32, 0u64, 0i64);
    let mut rem: *mut u16 = (std::ptr::addr_of_mut!(norm) as *mut u16)
        .wrapping_offset((wcslen(std::ptr::addr_of_mut!(cur_path) as *mut u16)) as isize);
    while ((*rem) as i32) == 92i32 {
        ({
            let place = std::ptr::addr_of_mut!(rem);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    while (*rem) != 0 {
        let slash: *mut u16 = wcschr(rem, 92u16);
        let mut seg: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if !(slash).is_null() {
            let mut slen: u64 = ((slash).offset_from(rem) as i64) as u64;
            if slen >= 260u64 {
                slen = (260i32 - 1i32) as u64;
            }
            wcsncpy_s(std::ptr::addr_of_mut!(seg) as *mut u16, 260u64, rem, slen);
            seg[slen as usize] = 0u16;
            rem = (slash).wrapping_offset((1i32) as isize);
            while ((*rem) as i32) == 92i32 {
                ({
                    let place = std::ptr::addr_of_mut!(rem);
                    let prev = *place;
                    *place = prev.wrapping_offset(1);
                    prev
                });
            }
        } else {
            wcscpy_s(std::ptr::addr_of_mut!(seg) as *mut u16, 260u64, rem);
            ({
                let place = std::ptr::addr_of_mut!(rem);
                *place = (*place).wrapping_offset((wcslen(rem)) as isize);
                *place
            });
        }
        if !(seg[0] != 0) {
            continue;
        }
        let mut next_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        join_path(
            std::ptr::addr_of_mut!(next_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(cur_path) as *mut u16,
            std::ptr::addr_of_mut!(seg) as *mut u16,
        );
        tree_populate_children(g_app.tree, cur);
        let mut next_item: *mut _TREEITEM = tree_find_child_by_path(
            g_app.tree,
            cur,
            std::ptr::addr_of_mut!(next_path) as *mut u16,
        );
        if (next_item).is_null() {
            let a: u32 = GetFileAttributesW(std::ptr::addr_of_mut!(next_path) as *mut u16);
            if (a != ((-1i32) as u32)) && ((a & 16u32) != 0) {
                let mut pi: tagTVITEMW = unsafe { std::mem::zeroed::<tagTVITEMW>() };
                memset(
                    (std::ptr::addr_of_mut!(pi)) as *mut c_void,
                    0i32,
                    56u64 as usize,
                );
                pi.mask = 64u32;
                pi.hItem = cur;
                pi.cChildren = 1i32;
                ((SendMessageW(
                    g_app.tree,
                    (4352i32 + 63i32) as u32,
                    0u64,
                    (std::ptr::addr_of_mut!(pi)) as i64,
                )) as i32);
                next_item = tree_add_dir(
                    g_app.tree,
                    cur,
                    std::ptr::addr_of_mut!(seg) as *mut u16,
                    std::ptr::addr_of_mut!(next_path) as *mut u16,
                );
            } else {
                break;
            }
        }
        if (next_item).is_null() {
            break;
        }
        ((SendMessageW(g_app.tree, (4352i32 + 2i32) as u32, 2u64, cur as i64)) as i32);
        cur = next_item;
        wcscpy_s(
            std::ptr::addr_of_mut!(cur_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(next_path) as *mut u16,
        );
    }
    let changed: bool = ((SendMessageW(
        g_app.tree,
        (4352i32 + 10i32) as u32,
        9u64,
        (std::ptr::null_mut::<_TREEITEM>()) as i64,
    )) as *mut _TREEITEM)
        != cur;
    if changed {
        ((SendMessageW(g_app.tree, (4352i32 + 11i32) as u32, 9u64, cur as i64)) as i32);
    }
    SendMessageW(g_app.tree, 11u32, 1u64, 0i64);
    tree_ensure_sel_visible();
    if changed {
        InvalidateRect(g_app.tree, std::ptr::null_mut::<tagRECT>(), 1i32);
    }
    g_app.tree_syncing = false;
}

pub unsafe extern "C" fn rebuild_folder_tree(custom_root: *mut u16) {
    g_app.tree_syncing = true;
    tree_free_params(
        g_app.tree,
        (SendMessageW(
            g_app.tree,
            (4352i32 + 10i32) as u32,
            0u64,
            (std::ptr::null_mut::<_TREEITEM>()) as i64,
        )) as *mut _TREEITEM,
    );
    ((SendMessageW(
        g_app.tree,
        (4352i32 + 1i32) as u32,
        0u64,
        (((-65536i32) as u64) as *mut _TREEITEM) as i64,
    )) as i32);
    if (!(custom_root).is_null()) && (((*(custom_root).offset((0i32) as isize)) as i32) != 0) {
        let mut norm_root: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if !normalize_folder_path(
            custom_root,
            std::ptr::addr_of_mut!(norm_root) as *mut u16,
            260u64,
        ) {
            wcscpy_s(
                std::ptr::addr_of_mut!(norm_root) as *mut u16,
                260u64,
                custom_root,
            );
        }
        wcscpy_s(
            std::ptr::addr_of_mut!(g_app.tree_root) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(norm_root) as *mut u16,
        );
        tree_add_dir(
            g_app.tree,
            ((-65536i32) as u64) as *mut _TREEITEM,
            std::ptr::addr_of_mut!(norm_root) as *mut u16,
            std::ptr::addr_of_mut!(norm_root) as *mut u16,
        );
        g_app.tree_syncing = false;
        return;
    }
    g_app.tree_root[0] = 0u16;
    let csidls: [i32; 3] = [39i32, 0i32, 5i32];
    let labels: [*mut u16; 3] = [
        (windows_sys::w!("Pictures") as *mut u16),
        (windows_sys::w!("Desktop") as *mut u16),
        (windows_sys::w!("Documents") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 3i32 {
            {
                let mut p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut norm: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                if SHGetFolderPathW(
                    std::ptr::null_mut::<HWND__>(),
                    csidls[i as usize],
                    std::ptr::null_mut::<c_void>(),
                    0u32,
                    std::ptr::addr_of_mut!(p) as *mut u16,
                ) >= 0i32
                {
                    if !normalize_folder_path(
                        std::ptr::addr_of_mut!(p) as *mut u16,
                        std::ptr::addr_of_mut!(norm) as *mut u16,
                        260u64,
                    ) {
                        wcscpy_s(
                            std::ptr::addr_of_mut!(norm) as *mut u16,
                            260u64,
                            std::ptr::addr_of_mut!(p) as *mut u16,
                        );
                    }
                    tree_add_dir(
                        g_app.tree,
                        ((-65536i32) as u64) as *mut _TREEITEM,
                        labels[i as usize],
                        std::ptr::addr_of_mut!(norm) as *mut u16,
                    );
                }
            }
            i += 1;
        }
    }
    let drives: u32 = GetLogicalDrives();
    {
        let mut i: i32 = 0i32;
        while i < 26i32 {
            {
                if (drives & (1u32 << i)) != 0 {
                    let mut root: [u16; 8] = [((65i32 + i) as u16), 58u16, 92u16, 0u16, 0, 0, 0, 0];
                    if GetDriveTypeW(std::ptr::addr_of_mut!(root) as *mut u16) != 1u32 {
                        let mut label: [u16; 292] = unsafe { std::mem::zeroed::<[u16; 292]>() };
                        tree_format_drive_label(
                            std::ptr::addr_of_mut!(root) as *mut u16,
                            std::ptr::addr_of_mut!(label) as *mut u16,
                            (260i32 + 32i32) as u64,
                        );
                        tree_add_dir(
                            g_app.tree,
                            ((-65536i32) as u64) as *mut _TREEITEM,
                            std::ptr::addr_of_mut!(label) as *mut u16,
                            std::ptr::addr_of_mut!(root) as *mut u16,
                        );
                    }
                }
            }
            i += 1;
        }
    }
    g_app.tree_syncing = false;
}

pub unsafe extern "C" fn thumb_grid_metrics(
    hwnd: *mut HWND__,
    out_cols: *mut i32,
    out_cell_w: *mut i32,
    out_cell_h: *mut i32,
) {
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let cw: i32 = g_settings.thumb_size + 24i32;
    let ch: i32 = g_settings.thumb_size + 44i32;
    let mut cols: i32 = (rc.right - 16i32) / cw;
    if cols < 1i32 {
        cols = 1i32;
    }
    (*out_cols) = cols;
    (*out_cell_w) = cw;
    (*out_cell_h) = ch;
}

pub unsafe extern "C" fn thumb_hit_test(
    hwnd: *mut HWND__,
    mx: i32,
    my: i32,
    hit_tag_box: *mut bool,
) -> i32 {
    let mut cols: i32 = 0;
    let mut cw: i32 = 0;
    let mut ch: i32 = 0;
    thumb_grid_metrics(
        hwnd,
        std::ptr::addr_of_mut!(cols),
        std::ptr::addr_of_mut!(cw),
        std::ptr::addr_of_mut!(ch),
    );
    let y: i32 = (my + g_app.scroll_y) - 8i32;
    let x: i32 = mx - 8i32;
    if (x < 0i32) || (y < 0i32) {
        return -1i32;
    }
    let col: i32 = x / cw;
    let row: i32 = y / ch;
    if col >= cols {
        return -1i32;
    }
    let idx: i32 = (row * cols) + col;
    if (idx < 0i32) || (idx >= g_app.vis_count) {
        return -1i32;
    }
    if !(hit_tag_box).is_null() {
        let lx: i32 = x % cw;
        let ly: i32 = y % ch;
        (*hit_tag_box) = (((lx >= 10i32) && (lx <= 28i32)) && (ly >= 10i32)) && (ly <= 28i32);
    }
    return idx;
}

pub unsafe extern "C" fn thumb_grid_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    static mut drag_idx: i32 = -1i32;
    'switch1: {
        match msg {
            20 => {
                return 1i64;
            }
            522 => {
                let delta: i32 = ((((wp >> 16i32) & 65535u64) as u16) as i16) as i32;
                g_app.scroll_y -= delta / 2i32;
                if g_app.scroll_y < 0i32 {
                    g_app.scroll_y = 0i32;
                }
                sync_scroll_viewport_hints(hwnd);
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                return 0i64;
            }
            277 => {
                let mut si: tagSCROLLINFO = unsafe { std::mem::zeroed::<tagSCROLLINFO>() };
                memset(
                    (std::ptr::addr_of_mut!(si)) as *mut c_void,
                    0i32,
                    28u64 as usize,
                );
                si.cbSize = 28u32;
                si.fMask = (((1i32 | 2i32) | 4i32) | 16i32) as u32;
                GetScrollInfo(hwnd, 1i32, std::ptr::addr_of_mut!(si));
                let mut y: i32 = si.nPos;
                'switch2: {
                    match ((wp & 65535u64) as u16) as i32 {
                        0 => {
                            y -= 40i32;
                            break 'switch2;
                        }
                        1 => {
                            y += 40i32;
                            break 'switch2;
                        }
                        2 => {
                            y -= (si.nPage) as i32;
                            break 'switch2;
                        }
                        3 => {
                            y += (si.nPage) as i32;
                            break 'switch2;
                        }
                        5 => {
                            y = si.nTrackPos;
                            break 'switch2;
                        }
                        _ => {}
                    }
                }
                if y < 0i32 {
                    y = 0i32;
                }
                g_app.scroll_y = y;
                sync_scroll_viewport_hints(hwnd);
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                return 0i64;
            }
            513 => {
                SetFocus(hwnd);
                let mut hit_tag: bool = false;
                let idx: i32 = thumb_hit_test(
                    hwnd,
                    ((((lp as u64) & 65535u64) as u16) as i16) as i32,
                    (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
                    std::ptr::addr_of_mut!(hit_tag),
                );
                if idx < 0i32 {
                    return 0i64;
                }
                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                    (*(g_app.all_items)
                        .offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
                ));
                if ((hit_tag as i32) != 0) && (!(*it).is_folder) {
                    if xdb_update(
                        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                        !(*it).is_tagged,
                        0i32,
                        0i32,
                        XDB_TAG,
                    ) {
                        (*it).is_tagged = !(*it).is_tagged;
                    } else {
                        xui_msgbox(
                            hwnd,
                            (windows_sys::w!("Could not save the tag.") as *mut u16),
                            (windows_sys::w!("xImage") as *mut u16),
                            (0i32 | 48i32) as u32,
                        );
                    }
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    return 0i64;
                }
                if !allow_selection(idx) {
                    return 0i64;
                }
                let ctrl: bool = (((GetKeyState(17i32)) as i32) & 32768i32) != 0i32;
                let shift: bool = (((GetKeyState(16i32)) as i32) & 32768i32) != 0i32;
                if (((ctrl as i32) != 0)
                    && (((*(g_app.selected_flags).offset((idx) as isize)) as i32) != 0))
                    && (!xui_confirm_edits(g_app.hwnd, std::ptr::addr_of_mut!(g_app.session)))
                {
                    return 0i64;
                }
                if (!ctrl) && (!shift) {
                    memset(
                        (g_app.selected_flags) as *mut c_void,
                        0i32,
                        ((g_app.vis_count) as u64) as usize,
                    );
                    (*(g_app.selected_flags).offset((idx) as isize)) = true;
                } else {
                    if ctrl {
                        (*(g_app.selected_flags).offset((idx) as isize)) =
                            !(*(g_app.selected_flags).offset((idx) as isize));
                    } else {
                        if ((shift as i32) != 0) && (g_app.selected_vis >= 0i32) {
                            let lo: i32 = if g_app.selected_vis < idx {
                                g_app.selected_vis
                            } else {
                                idx
                            };
                            let hi: i32 = if g_app.selected_vis > idx {
                                g_app.selected_vis
                            } else {
                                idx
                            };
                            {
                                let mut k: i32 = lo;
                                while k <= hi {
                                    {
                                        (*(g_app.selected_flags).offset((k) as isize)) = true;
                                    }
                                    k += 1;
                                }
                            }
                        }
                    }
                }
                if ((shift as i32) != 0) && (!ctrl) {
                    (*(g_app.selected_flags).offset((idx) as isize)) = true;
                }
                g_app.selected_vis = idx;
                drag_idx = idx;
                if !(*(g_app.selected_flags).offset((idx) as isize)) {
                    drag_idx = -1i32;
                    clear_preview();
                    g_app.selected_vis = -1i32;
                    {
                        let mut i: i32 = 0i32;
                        'repeat4: while i < g_app.vis_count {
                            {
                                if *(g_app.selected_flags).offset((i) as isize) {
                                    g_app.selected_vis = i;
                                    load_preview_for_vis_index(i, 0i32);
                                    break 'repeat4;
                                }
                            }
                            i += 1;
                        }
                    }
                } else {
                    if (!(*it).is_folder)
                        && (_wcsicmp(
                            std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                            std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                        ) != 0)
                    {
                        load_preview_for_vis_index(idx, 0i32);
                    }
                }
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                update_status_bar();
                return 0i64;
            }
            514 => {
                if drag_idx >= 0i32 {
                    let drop_idx: i32 = thumb_hit_test(
                        hwnd,
                        ((((lp as u64) & 65535u64) as u16) as i16) as i32,
                        (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
                        std::ptr::null_mut::<bool>(),
                    );
                    if ((drop_idx >= 0i32) && (drop_idx != drag_idx))
                        && (drop_idx < g_app.vis_count)
                    {
                        if ((((drag_idx >= g_app.vis_count) || (drag_idx != g_app.selected_vis))
                            || ((((*(g_app.all_items).offset(
                                (*(g_app.vis_indices).offset((drag_idx) as isize)) as isize,
                            ))
                            .is_folder) as i32)
                                != 0))
                            || ((((*(g_app.all_items).offset(
                                (*(g_app.vis_indices).offset((drop_idx) as isize)) as isize,
                            ))
                            .is_folder) as i32)
                                != 0))
                            || (!xdb_begin())
                        {
                            drag_idx = -1i32;
                            return 0i64;
                        }
                        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                        g_app.selected_vis = xbrowser_reorder(
                            g_app.vis_indices,
                            g_app.selected_flags,
                            g_app.vis_count,
                            g_app.selected_vis,
                            drag_idx,
                            drop_idx,
                        );
                        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                        let mut ord: i32 = 1i32;
                        {
                            let mut i: i32 = 0i32;
                            while i < g_app.vis_count {
                                {
                                    let bi: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                        (*(g_app.all_items).offset(
                                            (*(g_app.vis_indices).offset((i) as isize)) as isize
                                        ))
                                    ));
                                    if !(*bi).is_folder {
                                        (*bi).custom_order = {
                                            let place = std::ptr::addr_of_mut!(ord);
                                            let prev = *place;
                                            *place = prev + 1i32;
                                            prev
                                        };
                                        xdb_update(
                                            std::ptr::addr_of_mut!((*bi).file_path) as *mut u16,
                                            false,
                                            0i32,
                                            (*bi).custom_order,
                                            XDB_ORDER,
                                        );
                                    }
                                }
                                i += 1;
                            }
                        }
                        if !xdb_end() {
                            xui_msgbox(
                                g_app.hwnd,
                                (windows_sys::w!("Could not save the new order.") as *mut u16),
                                (windows_sys::w!("xImage") as *mut u16),
                                (0i32 | 48i32) as u32,
                            );
                        }
                        g_settings.sort_field = SORT_CUSTOM;
                        SendMessageW(g_app.cmb_sort, 334u32, SORT_CUSTOM as u64, 0i64);
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    }
                    drag_idx = -1i32;
                }
                return 0i64;
            }
            515 => {
                let idx: i32 = thumb_hit_test(
                    hwnd,
                    ((((lp as u64) & 65535u64) as u16) as i16) as i32,
                    (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
                    std::ptr::null_mut::<bool>(),
                );
                if idx < 0i32 {
                    return 0i64;
                }
                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                    (*(g_app.all_items)
                        .offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
                ));
                if (*it).is_folder {
                    navigate_to_folder(
                        std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                        std::ptr::null_mut::<u16>(),
                    );
                } else {
                    SendMessageW(g_app.hwnd, 273u32, 1401u64, 0i64);
                }
                return 0i64;
            }
            519 => {
                SendMessageW(g_app.hwnd, 273u32, 1401u64, 0i64);
                return 0i64;
            }
            517 => {
                let idx: i32 = thumb_hit_test(
                    hwnd,
                    ((((lp as u64) & 65535u64) as u16) as i16) as i32,
                    (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
                    std::ptr::null_mut::<bool>(),
                );
                if ((idx < 0i32)
                    || ((((*(g_app.all_items)
                        .offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
                    .is_folder) as i32)
                        != 0))
                    || (!allow_selection(idx))
                {
                    return 0i64;
                }
                if !(*(g_app.selected_flags).offset((idx) as isize)) {
                    memset(
                        (g_app.selected_flags) as *mut c_void,
                        0i32,
                        ((g_app.vis_count) as u64) as usize,
                    );
                    (*(g_app.selected_flags).offset((idx) as isize)) = true;
                }
                g_app.selected_vis = idx;
                if _wcsicmp(
                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                    std::ptr::addr_of_mut!(
                        (*(g_app.all_items)
                            .offset((*(g_app.vis_indices).offset((idx) as isize)) as isize))
                        .file_path
                    ) as *mut u16,
                ) != 0
                {
                    load_preview_for_vis_index(idx, 0i32);
                }
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                let pop: *mut HMENU__ = CreatePopupMenu();
                AppendMenuW(
                    pop,
                    0u32,
                    1401u64,
                    (windows_sys::w!("Open in Full Screen (Enter)") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1501u64,
                    (windows_sys::w!("Compare Selected (up to 4)...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1502u64,
                    (windows_sys::w!("Start Slideshow...") as *mut u16),
                );
                AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
                AppendMenuW(
                    pop,
                    0u32,
                    1117u64,
                    (windows_sys::w!("Copy Image\tCtrl+C") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1118u64,
                    (windows_sys::w!("Copy File\tCtrl+Shift+C") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1119u64,
                    (windows_sys::w!("Copy File Path") as *mut u16),
                );
                AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
                AppendMenuW(
                    pop,
                    0u32,
                    1413u64,
                    (windows_sys::w!("Tag / Untag Selected (\\)") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1425u64,
                    (windows_sys::w!("Rate 5 Stars") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1420u64,
                    (windows_sys::w!("Clear Rating") as *mut u16),
                );
                AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
                AppendMenuW(
                    pop,
                    0u32,
                    1106u64,
                    (windows_sys::w!("Rotate Left 90") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1107u64,
                    (windows_sys::w!("Rotate Right 90") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1104u64,
                    (windows_sys::w!("Crop Board...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1105u64,
                    (windows_sys::w!("Draw Board...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1503u64,
                    (windows_sys::w!("Batch Convert / Rename...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1116u64,
                    (windows_sys::w!("Edit with External Program (E)") as *mut u16),
                );
                AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
                AppendMenuW(
                    pop,
                    0u32,
                    1005u64,
                    (windows_sys::w!("Copy to Folder...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1006u64,
                    (windows_sys::w!("Move to Folder...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1007u64,
                    (windows_sys::w!("Rename...") as *mut u16),
                );
                AppendMenuW(pop, 0u32, 1008u64, (windows_sys::w!("Delete") as *mut u16));
                AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
                AppendMenuW(
                    pop,
                    0u32,
                    1601u64,
                    (windows_sys::w!("Contact Sheet...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1602u64,
                    (windows_sys::w!("Photo Montage (Wallpaper Anywhere)...") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1603u64,
                    (windows_sys::w!("Set as Desktop Wallpaper") as *mut u16),
                );
                AppendMenuW(
                    pop,
                    0u32,
                    1012u64,
                    (windows_sys::w!("Open in Explorer (W)") as *mut u16),
                );
                let mut pt: tagPOINT = unsafe { std::mem::zeroed::<tagPOINT>() };
                GetCursorPos(std::ptr::addr_of_mut!(pt));
                TrackPopupMenu(
                    pop,
                    2u32,
                    pt.x,
                    pt.y,
                    0i32,
                    g_app.hwnd,
                    std::ptr::null_mut::<tagRECT>(),
                );
                DestroyMenu(pop);
                return 0i64;
            }
            15 => {
                let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
                let hdc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
                let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
                let w: i32 = rc.right;
                let h: i32 = rc.bottom;
                if (w <= 0i32) || (h <= 0i32) {
                    EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
                    return 0i64;
                }
                if ((((g_app.thumb_buf_dc).is_null()) || ((g_app.thumb_buf_bm).is_null()))
                    || (g_app.thumb_buf_w < w))
                    || (g_app.thumb_buf_h < h)
                {
                    if (!(g_app.thumb_buf_dc).is_null()) && (!(g_app.thumb_buf_old).is_null()) {
                        SelectObject(g_app.thumb_buf_dc, g_app.thumb_buf_old);
                    }
                    if !(g_app.thumb_buf_bm).is_null() {
                        DeleteObject((g_app.thumb_buf_bm) as *mut c_void);
                        g_app.thumb_buf_bm = std::ptr::null_mut::<HBITMAP__>();
                    }
                    if (g_app.thumb_buf_dc).is_null() {
                        g_app.thumb_buf_dc = CreateCompatibleDC(hdc);
                    }
                    let nw: i32 = w + 160i32;
                    let nh: i32 = h + 160i32;
                    g_app.thumb_buf_bm = CreateCompatibleBitmap(hdc, nw, nh);
                    g_app.thumb_buf_old =
                        SelectObject(g_app.thumb_buf_dc, (g_app.thumb_buf_bm) as *mut c_void);
                    g_app.thumb_buf_w = nw;
                    g_app.thumb_buf_h = nh;
                }
                let mem: *mut HDC__ = g_app.thumb_buf_dc;
                FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_surface_bg);
                let mut cols: i32 = 0;
                let mut cw: i32 = 0;
                let mut ch: i32 = 0;
                thumb_grid_metrics(
                    hwnd,
                    std::ptr::addr_of_mut!(cols),
                    std::ptr::addr_of_mut!(cw),
                    std::ptr::addr_of_mut!(ch),
                );
                let total_rows: i32 = ((g_app.vis_count + cols) - 1i32) / cols;
                let content_h: i32 = (total_rows * ch) + 16i32;
                let sb_max: i32 = if content_h > h { content_h } else { h };
                if g_app.scroll_y > (sb_max - h) {
                    g_app.scroll_y = sb_max - h;
                }
                if g_app.scroll_y < 0i32 {
                    g_app.scroll_y = 0i32;
                }
                if ((sb_max != g_app.last_sb_max) || (h != g_app.last_sb_page))
                    || (g_app.scroll_y != g_app.last_sb_pos)
                {
                    let mut si: tagSCROLLINFO = unsafe { std::mem::zeroed::<tagSCROLLINFO>() };
                    memset(
                        (std::ptr::addr_of_mut!(si)) as *mut c_void,
                        0i32,
                        28u64 as usize,
                    );
                    si.cbSize = 28u32;
                    si.fMask = ((1i32 | 2i32) | 4i32) as u32;
                    si.nMin = 0i32;
                    si.nMax = sb_max;
                    si.nPage = h as u32;
                    si.nPos = g_app.scroll_y;
                    SetScrollInfo(hwnd, 1i32, std::ptr::addr_of_mut!(si), 1i32);
                    g_app.last_sb_max = sb_max;
                    g_app.last_sb_page = h;
                    g_app.last_sb_pos = g_app.scroll_y;
                }
                let mut first_row: i32 = g_app.scroll_y / ch;
                let last_row: i32 = ((g_app.scroll_y + h) / ch) + 1i32;
                if first_row < 0i32 {
                    first_row = 0i32;
                }
                let mut need_worker: bool = false;
                let live_resizing: bool = InterlockedCompareExchange(
                    std::ptr::addr_of_mut!(g_app.in_live_resize),
                    0i32,
                    0i32,
                ) != 0i32;
                if (g_app.grid_pen_sel).is_null() {
                    thumb_refresh_grid_gdi();
                }
                let hollow: *mut c_void = GetStockObject(5i32);
                if g_app.thumb_mem_bytes > ((256u64 * 1024u64) * 1024u64) {
                    thumb_evict_distant_ui();
                }
                let mut max_vis: i32 = ((last_row - first_row) + 1i32) * cols;
                if max_vis < 1i32 {
                    max_vis = 1i32;
                }
                let mut stack_snaps: [ThumbPaintSnap; 128] =
                    unsafe { std::mem::zeroed::<[ThumbPaintSnap; 128]>() };
                let snaps: *mut ThumbPaintSnap = if max_vis <= 128i32 {
                    std::ptr::addr_of_mut!(stack_snaps) as *mut ThumbPaintSnap
                } else {
                    (malloc(48u64 * (max_vis as u64))) as *mut ThumbPaintSnap
                };
                let mut snap_count: i32 = 0i32;
                if g_app.thumb_cs_ready {
                    EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                }
                thumb_update_viewport_hints_locked(
                    first_row * cols,
                    ((last_row + 1i32) * cols) - 1i32,
                );
                if (((!(snaps).is_null()) && (g_app.vis_count > 0i32))
                    && (!(g_app.vis_indices).is_null()))
                    && (!(g_app.all_items).is_null())
                {
                    {
                        let mut r: i32 = first_row;
                        while r <= last_row {
                            {
                                {
                                    let mut c: i32 = 0i32;
                                    while c < cols {
                                        'step7: {
                                            let vi: i32 = (r * cols) + c;
                                            if (vi < 0i32) || (vi >= g_app.vis_count) {
                                                break 'step7;
                                            }
                                            let ai: i32 =
                                                *(g_app.vis_indices).offset((vi) as isize);
                                            if (ai < 0i32) || (ai >= g_app.all_count) {
                                                break 'step7;
                                            }
                                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset((ai) as isize))
                                            ));
                                            let s: *mut ThumbPaintSnap = (std::ptr::addr_of_mut!(
                                                (*(snaps).offset(
                                                    ({
                                                        let place =
                                                            std::ptr::addr_of_mut!(snap_count);
                                                        let prev = *place;
                                                        *place = prev + 1i32;
                                                        prev
                                                    })
                                                        as isize
                                                ))
                                            ));
                                            (*s).vi = vi;
                                            (*s).row = r;
                                            (*s).col = c;
                                            (*s).it = it;
                                            (*s).thumb = (*it).thumb;
                                            (*s).thumb_state = (*it).thumb_state;
                                            (*s).width = (*it).width;
                                            (*s).height = (*it).height;
                                            if (!(*it).is_folder)
                                                && ((*s).thumb_state != THUMB_READY)
                                            {
                                                need_worker = true;
                                            }
                                        }
                                        c += 1;
                                    }
                                }
                            }
                            r += 1;
                        }
                    }
                }
                if g_app.thumb_cs_ready {
                    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                }
                SetBkMode(mem, 1i32);
                if g_app.vis_count == 0i32 {
                    let empty_msg: *mut u16 = if g_app.all_count > 0i32 {
                        (windows_sys::w!("No images match the current filter.") as *mut u16)
                    } else {
                        (windows_sys::w!("No supported images in this folder.") as *mut u16)
                    };
                    SelectObject(mem, (g_theme.font_ui) as *mut c_void);
                    SetTextColor(mem, g_theme.text_secondary);
                    DrawTextW(
                        mem,
                        empty_msg,
                        -1i32,
                        std::ptr::addr_of_mut!(rc),
                        ((1i32 | 4i32) | 32i32) as u32,
                    );
                }
                {
                    let mut si: i32 = 0i32;
                    while si < snap_count {
                        {
                            let s: *mut ThumbPaintSnap =
                                (std::ptr::addr_of_mut!((*(snaps).offset((si) as isize))));
                            let it: *mut XBrowserItem = (*s).it;
                            let vi: i32 = (*s).vi;
                            let cx: i32 = 8i32 + ((*s).col * cw);
                            let cy: i32 = (8i32 + ((*s).row * ch)) - g_app.scroll_y;
                            let mut card: tagRECT = tagRECT {
                                left: (cx + 4i32),
                                top: (cy + 4i32),
                                right: ((cx + cw) - 4i32),
                                bottom: ((cy + ch) - 4i32),
                            };
                            let sel: bool = *(g_app.selected_flags).offset((vi) as isize);
                            FillRect(
                                mem,
                                std::ptr::addr_of_mut!(card),
                                if (sel as i32) != 0 {
                                    g_theme.br_selection_bg
                                } else {
                                    g_theme.br_panel_bg
                                },
                            );
                            let op: *mut c_void = SelectObject(
                                mem,
                                (if (sel as i32) != 0 {
                                    g_app.grid_pen_sel
                                } else {
                                    g_app.grid_pen_norm
                                }) as *mut c_void,
                            );
                            let ob2: *mut c_void = SelectObject(mem, hollow);
                            Rectangle(mem, card.left, card.top, card.right, card.bottom);
                            SelectObject(mem, ob2);
                            SelectObject(mem, op);
                            let img_box: i32 = g_settings.thumb_size;
                            let mut ibox: tagRECT = tagRECT {
                                left: (card.left + 6i32),
                                top: (card.top + 6i32),
                                right: (card.right - 6i32),
                                bottom: (((card.top + 6i32) + img_box) - 10i32),
                            };
                            FillRect(mem, std::ptr::addr_of_mut!(ibox), g_app.grid_br_cbg);
                            if (*it).is_folder {
                                let fw: i32 = ((ibox.right - ibox.left) * 64i32) / 100i32;
                                let fh: i32 = ((ibox.bottom - ibox.top) * 52i32) / 100i32;
                                let fx: i32 = ibox.left + (((ibox.right - ibox.left) - fw) / 2i32);
                                let fy: i32 =
                                    (ibox.top + (((ibox.bottom - ibox.top) - fh) / 2i32)) + 4i32;
                                let mut tab_r: tagRECT = tagRECT {
                                    left: fx,
                                    top: (fy - 11i32),
                                    right: (fx + ((fw * 42i32) / 100i32)),
                                    bottom: (fy + 2i32),
                                };
                                let mut body_r: tagRECT = tagRECT {
                                    left: fx,
                                    top: fy,
                                    right: (fx + fw),
                                    bottom: (fy + fh),
                                };
                                let mut hi_r: tagRECT = tagRECT {
                                    left: (fx + 2i32),
                                    top: (fy + 3i32),
                                    right: ((fx + fw) - 2i32),
                                    bottom: (fy + 7i32),
                                };
                                FillRect(mem, std::ptr::addr_of_mut!(tab_r), g_app.grid_br_ftab);
                                FillRect(mem, std::ptr::addr_of_mut!(body_r), g_app.grid_br_fbod);
                                FillRect(mem, std::ptr::addr_of_mut!(hi_r), g_app.grid_br_fhi);
                            } else {
                                if !((*s).thumb).is_null() {
                                    let bw: i32 = (ibox.right - ibox.left) - 4i32;
                                    let bh: i32 = (ibox.bottom - ibox.top) - 4i32;
                                    let mut dw: i32 = (*(*s).thumb).width;
                                    let mut dh: i32 = (*(*s).thumb).height;
                                    if ((dw > bw) || (dh > bh))
                                        || ((dw < (bw - 2i32)) && (dh < (bh - 2i32)))
                                    {
                                        let mut sc: f64 =
                                            (bw as f64) / (((*(*s).thumb).width) as f64);
                                        if ((bh as f64) / (((*(*s).thumb).height) as f64)) < sc {
                                            sc = (bh as f64) / (((*(*s).thumb).height) as f64);
                                        }
                                        dw =
                                            (((((*(*s).thumb).width) as f64) * sc) + 0.5f64) as i32;
                                        dh = (((((*(*s).thumb).height) as f64) * sc) + 0.5f64)
                                            as i32;
                                        if dw < 1i32 {
                                            dw = 1i32;
                                        }
                                        if dh < 1i32 {
                                            dh = 1i32;
                                        }
                                        if dw > bw {
                                            dw = bw;
                                        }
                                        if dh > bh {
                                            dh = bh;
                                        }
                                    }
                                    ximg_draw_to_hdc(
                                        mem,
                                        (*s).thumb,
                                        (ibox.left + 2i32) + ((bw - dw) / 2i32),
                                        (ibox.top + 2i32) + ((bh - dh) / 2i32),
                                        dw,
                                        dh,
                                        !live_resizing,
                                    );
                                } else {
                                    if (*s).thumb_state != THUMB_READY {
                                        SelectObject(mem, (g_theme.font_small) as *mut c_void);
                                        SetTextColor(mem, g_theme.text_secondary);
                                        DrawTextW(
                                            mem,
                                            (windows_sys::w!("...") as *mut u16),
                                            -1i32,
                                            std::ptr::addr_of_mut!(ibox),
                                            ((1i32 | 4i32) | 32i32) as u32,
                                        );
                                    } else {
                                        let ext: *mut u16 = PathFindExtensionW(
                                            std::ptr::addr_of_mut!((*it).file_name) as *mut u16,
                                        );
                                        SelectObject(mem, (g_theme.font_bold) as *mut c_void);
                                        SetTextColor(mem, g_theme.text_secondary);
                                        DrawTextW(
                                            mem,
                                            if (!(ext).is_null())
                                                && (((*(ext).offset((0i32) as isize)) as i32) != 0)
                                            {
                                                (ext).wrapping_offset((1i32) as isize)
                                            } else {
                                                (windows_sys::w!("IMG") as *mut u16)
                                            },
                                            -1i32,
                                            std::ptr::addr_of_mut!(ibox),
                                            ((1i32 | 4i32) | 32i32) as u32,
                                        );
                                    }
                                }
                                let mut tag_rc: tagRECT = tagRECT {
                                    left: (card.left + 8i32),
                                    top: (card.top + 8i32),
                                    right: (card.left + 22i32),
                                    bottom: (card.top + 22i32),
                                };
                                FillRect(
                                    mem,
                                    std::ptr::addr_of_mut!(tag_rc),
                                    if (((*it).is_tagged) as i32) != 0 {
                                        g_app.grid_br_tag1
                                    } else {
                                        g_app.grid_br_tag0
                                    },
                                );
                                if (*it).is_tagged {
                                    SelectObject(mem, (g_theme.font_small) as *mut c_void);
                                    SetTextColor(
                                        mem,
                                        ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32),
                                    );
                                    TextOutW(
                                        mem,
                                        tag_rc.left + 3i32,
                                        tag_rc.top - 1i32,
                                        (windows_sys::w!("T") as *mut u16),
                                        1i32,
                                    );
                                }
                                if (*it).rating > 0i32 {
                                    let mut stars: [u16; 8] =
                                        unsafe { std::mem::zeroed::<[u16; 8]>() };
                                    {
                                        let mut st_i: i32 = 0i32;
                                        while (st_i < (*it).rating) && (st_i < 5i32) {
                                            {
                                                stars[st_i as usize] = 42u16;
                                            }
                                            st_i += 1;
                                        }
                                    }
                                    let mut sr: tagRECT = tagRECT {
                                        left: (ibox.right - 44i32),
                                        top: (ibox.bottom - 16i32),
                                        right: (ibox.right - 2i32),
                                        bottom: (ibox.bottom - 2i32),
                                    };
                                    FillRect(mem, std::ptr::addr_of_mut!(sr), g_app.grid_br_star);
                                    SelectObject(mem, (g_theme.font_bold) as *mut c_void);
                                    SetTextColor(
                                        mem,
                                        ((251i32 | (191i32 << 8i32)) as u32) | (36u32 << 16i32),
                                    );
                                    DrawTextW(
                                        mem,
                                        std::ptr::addr_of_mut!(stars) as *mut u16,
                                        -1i32,
                                        std::ptr::addr_of_mut!(sr),
                                        ((1i32 | 4i32) | 32i32) as u32,
                                    );
                                }
                            }
                            SelectObject(mem, (g_theme.font_small) as *mut c_void);
                            SetTextColor(mem, g_theme.text_primary);
                            let mut fnr: tagRECT = tagRECT {
                                left: (card.left + 4i32),
                                top: (ibox.bottom + 3i32),
                                right: (card.right - 4i32),
                                bottom: (ibox.bottom + 19i32),
                            };
                            DrawTextW(
                                mem,
                                std::ptr::addr_of_mut!((*it).file_name) as *mut u16,
                                -1i32,
                                std::ptr::addr_of_mut!(fnr),
                                ((1i32 | 32i32) | 32768i32) as u32,
                            );
                            if !(*it).is_folder {
                                let mut sub: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
                                let mut sz: [u16; 24] = unsafe { std::mem::zeroed::<[u16; 24]>() };
                                format_size(
                                    (*it).file_size,
                                    std::ptr::addr_of_mut!(sz) as *mut u16,
                                    24u64,
                                );
                                if (*s).width > 0i32 {
                                    _snwprintf_s(
                                        std::ptr::addr_of_mut!(sub) as *mut u16,
                                        64u64,
                                        (-1i32) as u64,
                                        (windows_sys::w!("%dx%d | %s") as *mut u16),
                                        (*s).width,
                                        (*s).height,
                                        std::ptr::addr_of_mut!(sz) as *mut u16,
                                    );
                                } else {
                                    wcscpy_s(
                                        std::ptr::addr_of_mut!(sub) as *mut u16,
                                        64u64,
                                        std::ptr::addr_of_mut!(sz) as *mut u16,
                                    );
                                }
                                SetTextColor(mem, g_theme.text_secondary);
                                let mut dr: tagRECT = tagRECT {
                                    left: (card.left + 4i32),
                                    top: (ibox.bottom + 18i32),
                                    right: (card.right - 4i32),
                                    bottom: (card.bottom - 2i32),
                                };
                                DrawTextW(
                                    mem,
                                    std::ptr::addr_of_mut!(sub) as *mut u16,
                                    -1i32,
                                    std::ptr::addr_of_mut!(dr),
                                    ((1i32 | 32i32) | 32768i32) as u32,
                                );
                            }
                        }
                        si += 1;
                    }
                }
                if (!(snaps).is_null())
                    && (snaps != (std::ptr::addr_of_mut!(stack_snaps) as *mut ThumbPaintSnap))
                {
                    free((snaps) as *mut c_void);
                }
                thumb_drain_retired_ui();
                if ((need_worker as i32) != 0) && (!live_resizing) {
                    thumb_wake_workers();
                }
                BitBlt(hdc, 0i32, 0i32, w, h, mem, 0i32, 0i32, 13369376u32);
                EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
                return 0i64;
            }
            32784 => {
                InterlockedExchange(std::ptr::addr_of_mut!(g_app.thumb_repaint_pending), 0i32);
                if !g_app.thumb_repaint_timer_active {
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    g_app.thumb_repaint_timer_active = true;
                    g_app.thumb_repaint_dirty = false;
                    SetTimer(hwnd, 88u64, 16u32, std::ptr::null_mut::<c_void>());
                } else {
                    g_app.thumb_repaint_dirty = true;
                }
                return 0i64;
            }
            275 => {
                if wp == 88u64 {
                    if g_app.thumb_repaint_dirty {
                        g_app.thumb_repaint_dirty = false;
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    } else {
                        KillTimer(hwnd, 88u64);
                        g_app.thumb_repaint_timer_active = false;
                    }
                    return 0i64;
                }
                break 'switch1;
            }
            _ => {}
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn collect_selected_files(
    out_list: *mut *mut *mut u16,
    fallback_all: bool,
) -> i32 {
    let cap: i32 = if g_app.vis_count > 0i32 {
        g_app.vis_count
    } else {
        1i32
    };
    let arr: *mut *mut u16 = (calloc(cap as u64, 8u64)) as *mut *mut u16;
    let mut n: i32 = 0i32;
    {
        let mut i: i32 = 0i32;
        while i < g_app.vis_count {
            {
                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                    (*(g_app.all_items)
                        .offset((*(g_app.vis_indices).offset((i) as isize)) as isize))
                ));
                if (!(*it).is_folder)
                    && (((*(g_app.selected_flags).offset((i) as isize)) as i32) != 0)
                {
                    (*(arr).offset(
                        ({
                            let place = std::ptr::addr_of_mut!(n);
                            let prev = *place;
                            *place = prev + 1i32;
                            prev
                        }) as isize,
                    )) = std::ptr::addr_of_mut!((*it).file_path) as *mut u16;
                }
            }
            i += 1;
        }
    }
    if (n == 0i32) && ((fallback_all as i32) != 0) {
        {
            let mut i: i32 = 0i32;
            while i < g_app.vis_count {
                {
                    let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                        (*(g_app.all_items)
                            .offset((*(g_app.vis_indices).offset((i) as isize)) as isize))
                    ));
                    if !(*it).is_folder {
                        (*(arr).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(n);
                                let prev = *place;
                                *place = prev + 1i32;
                                prev
                            }) as isize,
                        )) = std::ptr::addr_of_mut!((*it).file_path) as *mut u16;
                    }
                }
                i += 1;
            }
        }
    }
    (*out_list) = arr;
    return n;
}

pub unsafe extern "C" fn open_url_utf8(url: *mut i8) {
    if ((url).is_null()) || (!((*(url).offset((0i32) as isize)) != 0)) {
        return;
    }
    let mut wurl: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
    MultiByteToWideChar(
        65001u32,
        0u32,
        url,
        -1i32,
        std::ptr::addr_of_mut!(wurl) as *mut u16,
        512i32,
    );
    if wurl[0] != 0 {
        ShellExecuteW(
            std::ptr::null_mut::<HWND__>(),
            (windows_sys::w!("open") as *mut u16),
            std::ptr::addr_of_mut!(wurl) as *mut u16,
            std::ptr::null_mut::<u16>(),
            std::ptr::null_mut::<u16>(),
            1i32,
        );
    }
}

pub unsafe extern "C" fn update_check_thread(param: *mut c_void) -> u32 {
    let req: *mut UpdateCheckReq = (param) as *mut UpdateCheckReq;
    if (req).is_null() {
        return 0u32;
    }
    let rel: *mut XUpdateRelease = (calloc(1u64, 5280u64)) as *mut XUpdateRelease;
    let ok: bool = (!(rel).is_null())
        && (((xupdate_check_github(
            std::ptr::addr_of_mut!((*req).owner) as *mut u16,
            std::ptr::addr_of_mut!((*req).repo) as *mut u16,
            rel,
        )) as i32)
            != 0);
    if ok {
        if (!(IsWindow((*req).target) != 0))
            || (!(PostMessageW((*req).target, (32768i32 + 10i32) as u32, 1u64, rel as i64) != 0))
        {
            free((rel) as *mut c_void);
        }
    } else {
        free((rel) as *mut c_void);
        if IsWindow((*req).target) != 0 {
            PostMessageW((*req).target, (32768i32 + 10i32) as u32, 0u64, 0i64);
        }
    }
    free((req) as *mut c_void);
    return 0u32;
}

pub unsafe extern "C" fn maybe_start_auto_update_check(hwnd: *mut HWND__, is_startup: bool) {
    if ((hwnd).is_null()) || (!(IsWindow(hwnd) != 0)) {
        return;
    }
    if (((g_app.update_check_inflight) as i32) != 0) || (((g_app.update_prompt_open) as i32) != 0) {
        return;
    }
    if !xupdate_should_check(
        g_settings.auto_update_enabled,
        g_settings.update_check_interval_hours,
        g_settings.last_update_check_unix,
        _time64(std::ptr::null_mut::<i64>()),
        is_startup,
    ) {
        return;
    }
    let req: *mut UpdateCheckReq = (calloc(1u64, 264u64)) as *mut UpdateCheckReq;
    if (req).is_null() {
        return;
    }
    (*req).target = hwnd;
    wcscpy_s(
        std::ptr::addr_of_mut!((*req).owner) as *mut u16,
        64u64,
        std::ptr::addr_of_mut!(g_settings.github_owner) as *mut u16,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!((*req).repo) as *mut u16,
        64u64,
        std::ptr::addr_of_mut!(g_settings.github_repo) as *mut u16,
    );
    g_app.update_check_inflight = true;
    let th: *mut c_void = CreateThread(
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        0u64,
        (update_check_thread) as *mut c_void,
        (req) as *mut c_void,
        0u32,
        std::ptr::null_mut::<u32>(),
    );
    if !(th).is_null() {
        CloseHandle(th);
    } else {
        g_app.update_check_inflight = false;
        free((req) as *mut c_void);
    }
}

pub unsafe extern "C" fn pick_update_prompt_owner() -> *mut HWND__ {
    let fs: *mut HWND__ = xui_fullscreen_get_active();
    if (!(fs).is_null()) && (IsWindowVisible(fs) != 0) {
        return fs;
    }
    if (!(g_app.hwnd).is_null()) && (IsWindowVisible(g_app.hwnd) != 0) {
        return g_app.hwnd;
    }
    return std::ptr::null_mut::<HWND__>();
}

pub unsafe extern "C" fn handle_update_prompt(
    owner: *mut HWND__,
    rel: *mut XUpdateRelease,
    show_uptodate_msg: bool,
) {
    if (rel).is_null() {
        return;
    }
    g_settings.last_update_check_unix = _time64(std::ptr::null_mut::<i64>());
    xsettings_save(
        std::ptr::addr_of_mut!(g_settings),
        std::ptr::null_mut::<u16>(),
    );
    if (*rel).update_available {
        g_app.pending_update = *rel;
        g_app.has_pending_update = true;
        update_status_bar();
        g_app.update_prompt_open = true;
        let act: i32 = xui_dlg_update_available(owner, rel);
        g_app.update_prompt_open = false;
        if (act == XUPD_ACT_DOWNLOAD) && ((((*rel).asset_url[0]) as i32) != 0) {
            if (!xui_confirm_edits(owner, std::ptr::addr_of_mut!(g_app.session)))
                || (!xui_fullscreen_confirm_edits())
            {
                return;
            }
            let mut local_asset: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            if (((xupdate_download_asset(
                rel,
                std::ptr::addr_of_mut!(local_asset) as *mut u16,
                260u64,
            )) as i32)
                != 0)
                && (((xupdate_launch_installer(
                    std::ptr::addr_of_mut!(local_asset) as *mut u16,
                    rel,
                )) as i32)
                    != 0)
            {
                let active_fs: *mut HWND__ = xui_fullscreen_get_active();
                if !(active_fs).is_null() {
                    PostQuitMessage(0i32);
                    DestroyWindow(active_fs);
                } else {
                    if (!(g_app.hwnd).is_null()) && (IsWindow(g_app.hwnd) != 0) {
                        if IsWindowVisible(g_app.hwnd) != 0 {
                            save_window_placement(g_app.hwnd);
                        }
                        DestroyWindow(g_app.hwnd);
                    }
                }
            } else {
                xui_msgbox(
                    owner,
                    (windows_sys::w!("Download failed. Opening GitHub release page instead.")
                        as *mut u16),
                    (windows_sys::w!("Auto-Update") as *mut u16),
                    (0i32 | 48i32) as u32,
                );
                open_url_utf8(std::ptr::addr_of_mut!((*rel).html_url) as *mut i8);
            }
        } else {
            if ((act == XUPD_ACT_VIEW_PAGE) || (act == XUPD_ACT_DOWNLOAD))
                && ((((*rel).html_url[0]) as i32) != 0)
            {
                open_url_utf8(std::ptr::addr_of_mut!((*rel).html_url) as *mut i8);
            }
        }
    } else {
        if show_uptodate_msg {
            let mut msg: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
            _snwprintf_s(
                std::ptr::addr_of_mut!(msg) as *mut u16,
                256u64,
                (-1i32) as u64,
                (windows_sys::w!("xImage v%s is up to date!") as *mut u16),
                APP_VERSION.cast_mut(),
            );
            xui_msgbox(
                owner,
                std::ptr::addr_of_mut!(msg) as *mut u16,
                (windows_sys::w!("Check for Updates") as *mut u16),
                (0i32 | 64i32) as u32,
            );
        }
    }
}

pub unsafe extern "C" fn layout_main_window() {
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(g_app.hwnd, std::ptr::addr_of_mut!(rc));
    let w: i32 = rc.right;
    let h: i32 = rc.bottom;
    let top_h: i32 = 68i32;
    let status_h: i32 = 24i32;
    let mut body_h: i32 = (h - top_h) - status_h;
    if body_h < 100i32 {
        body_h = 100i32;
    }
    let left_w: i32 = 320i32;
    let tree_h: i32 = (body_h * 45i32) / 100i32;
    let hist_h: i32 = 135i32;
    let mut prev_h: i32 = ((body_h - tree_h) - hist_h) - 8i32;
    if prev_h < 80i32 {
        prev_h = 80i32;
    }
    let goBtn: *mut HWND__ = GetDlgItem(g_app.hwnd, IDC_ADDR_GO);
    let mut dwp: *mut c_void = BeginDeferWindowPos(7i32);
    if !(dwp).is_null() {
        let fl: u32 = (4i32 | 16i32) as u32;
        dwp = DeferWindowPos(
            dwp,
            g_app.addr_edit,
            std::ptr::null_mut::<HWND__>(),
            774i32,
            5i32,
            if (w - 828i32) > 100i32 {
                w - 828i32
            } else {
                100i32
            },
            24i32,
            fl,
        );
        if !(goBtn).is_null() {
            dwp = DeferWindowPos(
                dwp,
                goBtn,
                std::ptr::null_mut::<HWND__>(),
                w - 48i32,
                5i32,
                42i32,
                24i32,
                fl,
            );
        }
        dwp = DeferWindowPos(
            dwp,
            g_app.tree,
            std::ptr::null_mut::<HWND__>(),
            4i32,
            top_h,
            left_w - 6i32,
            tree_h,
            fl,
        );
        dwp = DeferWindowPos(
            dwp,
            g_app.preview_canvas,
            std::ptr::null_mut::<HWND__>(),
            4i32,
            (top_h + tree_h) + 4i32,
            left_w - 6i32,
            prev_h,
            fl,
        );
        dwp = DeferWindowPos(
            dwp,
            g_app.histogram,
            std::ptr::null_mut::<HWND__>(),
            4i32,
            ((top_h + tree_h) + prev_h) + 8i32,
            left_w - 6i32,
            hist_h,
            fl,
        );
        dwp = DeferWindowPos(
            dwp,
            g_app.thumb_grid,
            std::ptr::null_mut::<HWND__>(),
            left_w + 4i32,
            top_h,
            (w - left_w) - 8i32,
            body_h,
            fl,
        );
        dwp = DeferWindowPos(
            dwp,
            g_app.statusbar,
            std::ptr::null_mut::<HWND__>(),
            0i32,
            h - status_h,
            w,
            status_h,
            fl,
        );
        EndDeferWindowPos(dwp);
    }
    InvalidateRect(g_app.statusbar, std::ptr::null_mut::<tagRECT>(), 0i32);
}

pub unsafe extern "C" fn enum_secondary_mon(
    hMon: *mut HMONITOR__,
    dc: *mut HDC__,
    r: *mut tagRECT,
    data: i64,
) -> i32 {
    {
        let _ = dc;
    };
    let mut mi: tagMONITORINFO = unsafe { std::mem::zeroed::<tagMONITORINFO>() };
    mi.cbSize = 40u32;
    if (GetMonitorInfoW(hMon, std::ptr::addr_of_mut!(mi)) != 0) && (!((mi.dwFlags & 1u32) != 0)) {
        (*((data) as *mut tagRECT)) = *r;
        return 0i32;
    }
    return 1i32;
}

pub unsafe extern "C" fn save_captured_and_select(cap: *mut XImage) {
    if (cap).is_null() {
        return;
    }
    let mut st: _SYSTEMTIME = unsafe { std::mem::zeroed::<_SYSTEMTIME>() };
    GetLocalTime(std::ptr::addr_of_mut!(st));
    let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(out) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Capture_%04d%02d%02d_%02d%02d%02d.png") as *mut u16),
        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
        (st.wYear) as i32,
        (st.wMonth) as i32,
        (st.wDay) as i32,
        (st.wHour) as i32,
        (st.wMinute) as i32,
        (st.wSecond) as i32,
    );
    ximg_save(cap, std::ptr::addr_of_mut!(out) as *mut u16, 95i32);
    ximg_free(cap);
    navigate_to_folder(
        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
        std::ptr::addr_of_mut!(out) as *mut u16,
    );
}

pub unsafe extern "C" fn save_window_placement(hwnd: *mut HWND__) {
    if ((hwnd).is_null()) || (!(IsWindow(hwnd) != 0)) {
        return;
    }
    let mut wp: tagWINDOWPLACEMENT = unsafe { std::mem::zeroed::<tagWINDOWPLACEMENT>() };
    memset(
        (std::ptr::addr_of_mut!(wp)) as *mut c_void,
        0i32,
        44u64 as usize,
    );
    wp.length = 44u32;
    if !(GetWindowPlacement(hwnd, std::ptr::addr_of_mut!(wp)) != 0) {
        return;
    }
    let w: i32 = wp.rcNormalPosition.right - wp.rcNormalPosition.left;
    let h: i32 = wp.rcNormalPosition.bottom - wp.rcNormalPosition.top;
    if (w < 480i32) || (h < 360i32) {
        return;
    }
    g_settings.has_win_placement = true;
    g_settings.win_x = wp.rcNormalPosition.left;
    g_settings.win_y = wp.rcNormalPosition.top;
    g_settings.win_w = w;
    g_settings.win_h = h;
    g_settings.win_maximized = wp.showCmd == 3u32;
    xsettings_save(
        std::ptr::addr_of_mut!(g_settings),
        std::ptr::null_mut::<u16>(),
    );
}

pub unsafe extern "C" fn main_wndproc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let mut mb_res: i64 = 0i64;
    if xtheme_handle_menubar_msg(hwnd, msg, wp, lp, std::ptr::addr_of_mut!(mb_res)) {
        return mb_res;
    }
    'switch1: {
        match msg {
            43 => {
                xtheme_draw_button((lp) as *mut tagDRAWITEMSTRUCT);
                return 1i64;
            }
            1 => {
                g_app.hwnd = hwnd;
                let hi: *mut HINSTANCE__ = g_app.hInst;
                let tbtns: [Layout149498; 14] = [
                    Layout149498 {
                        t: (windows_sys::w!("Up") as *mut u16),
                        id: IDC_BTN_UP,
                        w: 36i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Refr") as *mut u16),
                        id: IDC_BTN_REFRESH,
                        w: 42i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Full Screen") as *mut u16),
                        id: IDC_BTN_FS,
                        w: 74i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Compare") as *mut u16),
                        id: IDC_BTN_COMPARE,
                        w: 64i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Slideshow") as *mut u16),
                        id: IDC_BTN_SLIDE,
                        w: 68i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("RotL") as *mut u16),
                        id: IDC_BTN_ROTL,
                        w: 42i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("RotR") as *mut u16),
                        id: IDC_BTN_ROTR,
                        w: 42i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Crop") as *mut u16),
                        id: IDC_BTN_CROP,
                        w: 46i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Draw") as *mut u16),
                        id: IDC_BTN_DRAW,
                        w: 46i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Batch") as *mut u16),
                        id: IDC_BTN_BATCH,
                        w: 48i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Capture") as *mut u16),
                        id: IDC_BTN_CAPTURE,
                        w: 58i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Print") as *mut u16),
                        id: IDC_BTN_PRINT,
                        w: 44i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("System") as *mut u16),
                        id: IDC_BTN_THEME,
                        w: 56i32,
                    },
                    Layout149498 {
                        t: (windows_sys::w!("Settings") as *mut u16),
                        id: IDC_BTN_SETTINGS,
                        w: 58i32,
                    },
                ];
                let mut bx: i32 = 6i32;
                {
                    let mut i: i32 = 0i32;
                    while i < 14i32 {
                        {
                            let b: *mut HWND__ = CreateWindowExW(
                                0u32,
                                (windows_sys::w!("BUTTON") as *mut u16),
                                tbtns[i as usize].t,
                                ((1073741824i32 | 268435456i32) | 11i32) as u32,
                                bx,
                                5i32,
                                tbtns[i as usize].w,
                                24i32,
                                hwnd,
                                ((tbtns[i as usize].id) as i64) as *mut HMENU__,
                                hi,
                                std::ptr::null_mut::<c_void>(),
                            );
                            SendMessageW(b, 48u32, (g_theme.font_small) as u64, 1i64);
                            if tbtns[i as usize].id == IDC_BTN_THEME {
                                g_app.btn_theme = b;
                            }
                            bx += tbtns[i as usize].w + 3i32;
                        }
                        i += 1;
                    }
                }
                g_app.addr_edit = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("EDIT") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    (((1073741824i32 | 268435456i32) | 8388608i32) | 128i32) as u32,
                    770i32,
                    5i32,
                    420i32,
                    24i32,
                    hwnd,
                    (IDC_ADDR_EDIT) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.addr_edit, 48u32, (g_theme.font_ui) as u64, 1i64);
                let gob: *mut HWND__ = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("BUTTON") as *mut u16),
                    (windows_sys::w!("Go") as *mut u16),
                    ((1073741824i32 | 268435456i32) | 11i32) as u32,
                    1200i32,
                    5i32,
                    42i32,
                    24i32,
                    hwnd,
                    (IDC_ADDR_GO) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(gob, 48u32, (g_theme.font_small) as u64, 1i64);
                let flbl: *mut HWND__ = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("STATIC") as *mut u16),
                    (windows_sys::w!("Filter:") as *mut u16),
                    (1073741824i32 | 268435456i32) as u32,
                    8i32,
                    39i32,
                    38i32,
                    20i32,
                    hwnd,
                    std::ptr::null_mut::<HMENU__>(),
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(flbl, 48u32, (g_theme.font_small) as u64, 1i64);
                g_app.filter_edit = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("EDIT") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    (((1073741824i32 | 268435456i32) | 8388608i32) | 128i32) as u32,
                    48i32,
                    36i32,
                    150i32,
                    22i32,
                    hwnd,
                    (IDC_FILTER_EDIT) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.filter_edit, 48u32, (g_theme.font_small) as u64, 1i64);
                g_app.chk_tagged = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("BUTTON") as *mut u16),
                    (windows_sys::w!("Tagged Only") as *mut u16),
                    ((1073741824i32 | 268435456i32) | 11i32) as u32,
                    208i32,
                    36i32,
                    98i32,
                    22i32,
                    hwnd,
                    (IDC_CHK_TAGGED) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SetWindowLongPtrW(g_app.chk_tagged, -21i32, 1i64);
                SendMessageW(g_app.chk_tagged, 48u32, (g_theme.font_small) as u64, 1i64);
                g_app.cmb_rating = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("COMBOBOX") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    ((1073741824i32 | 268435456i32) | 3i32) as u32,
                    312i32,
                    36i32,
                    75i32,
                    160i32,
                    hwnd,
                    (IDC_CMB_RATING) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.cmb_rating, 48u32, (g_theme.font_small) as u64, 1i64);
                let rnames: [*mut u16; 6] = [
                    (windows_sys::w!("All *") as *mut u16),
                    (windows_sys::w!("1*+") as *mut u16),
                    (windows_sys::w!("2*+") as *mut u16),
                    (windows_sys::w!("3*+") as *mut u16),
                    (windows_sys::w!("4*+") as *mut u16),
                    (windows_sys::w!("5*") as *mut u16),
                ];
                {
                    let mut i: i32 = 0i32;
                    while i < 6i32 {
                        {
                            SendMessageW(
                                g_app.cmb_rating,
                                323u32,
                                0u64,
                                (rnames[i as usize]) as i64,
                            );
                        }
                        i += 1;
                    }
                }
                SendMessageW(g_app.cmb_rating, 334u32, 0u64, 0i64);
                g_app.cmb_sort = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("COMBOBOX") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    ((1073741824i32 | 268435456i32) | 3i32) as u32,
                    394i32,
                    36i32,
                    122i32,
                    180i32,
                    hwnd,
                    (IDC_CMB_SORT) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.cmb_sort, 48u32, (g_theme.font_small) as u64, 1i64);
                let snames: [*mut u16; 6] = [
                    (windows_sys::w!("Sort: Name") as *mut u16),
                    (windows_sys::w!("Sort: Modified") as *mut u16),
                    (windows_sys::w!("Sort: Size") as *mut u16),
                    (windows_sys::w!("Sort: Type") as *mut u16),
                    (windows_sys::w!("Sort: Rating") as *mut u16),
                    (windows_sys::w!("Sort: Custom") as *mut u16),
                ];
                {
                    let mut i: i32 = 0i32;
                    while i < 6i32 {
                        {
                            SendMessageW(g_app.cmb_sort, 323u32, 0u64, (snames[i as usize]) as i64);
                        }
                        i += 1;
                    }
                }
                SendMessageW(g_app.cmb_sort, 334u32, (g_settings.sort_field) as u64, 0i64);
                g_app.btn_sortdir = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("BUTTON") as *mut u16),
                    if ((g_settings.sort_desc) as i32) != 0 {
                        (windows_sys::w!("Desc") as *mut u16)
                    } else {
                        (windows_sys::w!("Asc") as *mut u16)
                    },
                    ((1073741824i32 | 268435456i32) | 11i32) as u32,
                    522i32,
                    36i32,
                    48i32,
                    22i32,
                    hwnd,
                    (IDC_BTN_SORTDIR) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.btn_sortdir, 48u32, (g_theme.font_small) as u64, 1i64);
                let tlbl: *mut HWND__ = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("STATIC") as *mut u16),
                    (windows_sys::w!("Thumb:") as *mut u16),
                    (1073741824i32 | 268435456i32) as u32,
                    584i32,
                    39i32,
                    46i32,
                    20i32,
                    hwnd,
                    std::ptr::null_mut::<HMENU__>(),
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(tlbl, 48u32, (g_theme.font_small) as u64, 1i64);
                g_app.thumb_slider = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("msctls_trackbar32") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    (((1073741824i32 | 268435456i32) | 0i32) | 16i32) as u32,
                    632i32,
                    36i32,
                    120i32,
                    22i32,
                    hwnd,
                    (IDC_THUMB_SLIDER) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(
                    g_app.thumb_slider,
                    (1024i32 + 6i32) as u32,
                    1u64,
                    (((((96u64 & 65535u64) as u16) as u32)
                        | ((((280u64 & 65535u64) as u16) as u32) << 16i32))
                        as i32) as i64,
                );
                SendMessageW(
                    g_app.thumb_slider,
                    (1024i32 + 5i32) as u32,
                    1u64,
                    (g_settings.thumb_size) as i64,
                );
                g_app.tree = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("SysTreeView32") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    ((((((1073741824i32 | 268435456i32) | 8388608i32) | 2i32) | 4i32) | 1i32)
                        | 32i32) as u32,
                    0i32,
                    0i32,
                    100i32,
                    100i32,
                    hwnd,
                    (IDC_TREE) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                SendMessageW(g_app.tree, 48u32, (g_theme.font_ui) as u64, 1i64);
                ((SendMessageW(g_app.tree, (4352i32 + 7i32) as u32, 14u64, 0i64)) as i32);
                g_app.preview_canvas = xui_canvas_create(hwnd, hi, IDC_PREVIEW_CANVAS);
                g_app.histogram = xui_hist_create(hwnd, hi, IDC_HISTOGRAM);
                g_app.thumb_grid = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("xImageThumbGridClass") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    ((((1073741824i32 | 268435456i32) | 8388608i32) | 2097152i32) | 65536i32)
                        as u32,
                    0i32,
                    0i32,
                    100i32,
                    100i32,
                    hwnd,
                    (IDC_THUMB_GRID) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                g_app.statusbar = CreateWindowExW(
                    0u32,
                    (windows_sys::w!("xImageStatusBarClass") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                    (1073741824i32 | 268435456i32) as u32,
                    0i32,
                    0i32,
                    100i32,
                    24i32,
                    hwnd,
                    (IDC_STATUSBAR) as *mut HMENU__,
                    hi,
                    std::ptr::null_mut::<c_void>(),
                );
                DragAcceptFiles(hwnd, 1i32);
                g_app.selected_vis = -1i32;
                g_app.ring_down = 0i32;
                g_app.ring_up = -1i32;
                InitializeCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                InitializeConditionVariable(std::ptr::addr_of_mut!(g_app.thumb_cv));
                g_app.thumb_cs_ready = true;
                {
                    let mut si: _SYSTEM_INFO = unsafe { std::mem::zeroed::<_SYSTEM_INFO>() };
                    GetSystemInfo(std::ptr::addr_of_mut!(si));
                    let mut nw: i32 = ((si.dwNumberOfProcessors) as i32) / 2i32;
                    if nw < 2i32 {
                        nw = 2i32;
                    }
                    if nw > 12i32 {
                        nw = 12i32;
                    }
                    g_app.thumb_worker_count = nw;
                    {
                        let mut i: i32 = 0i32;
                        while i < nw {
                            {
                                let th: *mut c_void = CreateThread(
                                    std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
                                    0u64,
                                    (thumb_worker_thread) as *mut c_void,
                                    std::ptr::null_mut::<c_void>(),
                                    0u32,
                                    std::ptr::null_mut::<u32>(),
                                );
                                if !(th).is_null() {
                                    SetThreadPriority(th, (-2i32) + 1i32);
                                }
                                g_app.thumb_threads[i as usize] = th;
                            }
                            i += 1;
                        }
                    }
                }
                InitializeCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                InitializeConditionVariable(std::ptr::addr_of_mut!(g_app.prev_cv));
                g_app.prev_cs_ready = true;
                g_app.prev_thread = CreateThread(
                    std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
                    0u64,
                    (preview_worker_thread) as *mut c_void,
                    std::ptr::null_mut::<c_void>(),
                    0u32,
                    std::ptr::null_mut::<u32>(),
                );
                rebuild_folder_tree(std::ptr::null_mut::<u16>());
                refresh_favorites_menu();
                sync_theme_ui();
                layout_main_window();
                SetTimer(
                    hwnd,
                    89u64,
                    (5u32 * 60u32) * 1000u32,
                    std::ptr::null_mut::<c_void>(),
                );
                return 0i64;
            }
            5 => {
                layout_main_window();
                if (IsWindowVisible(hwnd) != 0)
                    && ((wp == 2u64)
                        || ((wp == 0u64) && (((g_app.last_was_maximized) as i32) != 0)))
                {
                    g_app.last_was_maximized = wp == 2u64;
                    save_window_placement(hwnd);
                } else {
                    if wp == 2u64 {
                        g_app.last_was_maximized = true;
                    }
                }
                return 0i64;
            }
            561 => {
                InterlockedExchange(std::ptr::addr_of_mut!(g_app.in_live_resize), 1i32);
                return 0i64;
            }
            562 => {
                InterlockedExchange(std::ptr::addr_of_mut!(g_app.in_live_resize), 0i32);
                save_window_placement(hwnd);
                thumb_wake_workers();
                if !(g_app.thumb_grid).is_null() {
                    InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 0i32);
                }
                return 0i64;
            }
            16 => {
                if !xui_confirm_edits(hwnd, std::ptr::addr_of_mut!(g_app.session)) {
                    return 0i64;
                }
                save_window_placement(hwnd);
                DestroyWindow(hwnd);
                return 0i64;
            }
            26 => {
                if (lp != 0)
                    && (_wcsicmp(
                        (lp) as *mut u16,
                        (windows_sys::w!("ImmersiveColorSet") as *mut u16),
                    ) == 0i32)
                {
                    xtheme_refresh_system();
                    sync_theme_ui();
                }
                return 0i64;
            }
            312 | 309 => {
                let dc: *mut HDC__ = (wp) as *mut HDC__;
                SetTextColor(dc, g_theme.text_primary);
                SetBkColor(dc, g_theme.win_bg);
                return (g_theme.br_win_bg) as i64;
            }
            307 | 308 => {
                let dc: *mut HDC__ = (wp) as *mut HDC__;
                SetTextColor(dc, g_theme.text_primary);
                SetBkColor(dc, g_theme.input_bg);
                return (g_theme.br_input_bg) as i64;
            }
            20 => {
                let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
                FillRect(
                    (wp) as *mut HDC__,
                    std::ptr::addr_of_mut!(rc),
                    g_theme.br_win_bg,
                );
                return 1i64;
            }
            276 => {
                if ((lp) as *mut HWND__) == g_app.thumb_slider {
                    let sz: i32 = (SendMessageW(g_app.thumb_slider, 1024u32, 0u64, 0i64)) as i32;
                    if sz != g_settings.thumb_size {
                        g_settings.thumb_size = sz;
                        InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 0i32);
                    }
                    if ((((wp & 65535u64) as u16) as i32) == 8i32)
                        || ((((wp & 65535u64) as u16) as i32) == 8i32)
                    {
                        xsettings_save(
                            std::ptr::addr_of_mut!(g_settings),
                            std::ptr::null_mut::<u16>(),
                        );
                        let bw: i32 = if g_settings.thumb_size < 64i32 {
                            64i32
                        } else {
                            g_settings.thumb_size
                        };
                        let mut bh: i32 = bw - 14i32;
                        if bh < 48i32 {
                            bh = 48i32;
                        }
                        if g_app.thumb_cs_ready {
                            EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                            {
                                let mut i: i32 = 0i32;
                                while i < g_app.all_count {
                                    {
                                        let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                            (*(g_app.all_items).offset((i) as isize))
                                        ));
                                        if (!(*it).is_folder)
                                            && (((*it).thumb_target_w != bw)
                                                || ((*it).thumb_target_h != bh))
                                        {
                                            (*it).thumb_state = THUMB_NONE;
                                        }
                                    }
                                    i += 1;
                                }
                            }
                            g_app.ring_down = g_app.vis_last_hint + 1i32;
                            g_app.ring_up = g_app.vis_first_hint - 1i32;
                            LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                            thumb_wake_workers();
                        }
                    }
                }
                return 0i64;
            }
            563 => {
                let drop: *mut HDROP__ = (wp) as *mut HDROP__;
                let mut file: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                if DragQueryFileW(drop, 0u32, std::ptr::addr_of_mut!(file) as *mut u16, 260u32) != 0
                {
                    let attr: u32 = GetFileAttributesW(std::ptr::addr_of_mut!(file) as *mut u16);
                    if attr != ((-1i32) as u32) {
                        if (attr & 16u32) != 0 {
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(file) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                            );
                        } else {
                            let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            wcscpy_s(
                                std::ptr::addr_of_mut!(dir) as *mut u16,
                                260u64,
                                std::ptr::addr_of_mut!(file) as *mut u16,
                            );
                            PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(dir) as *mut u16,
                                std::ptr::addr_of_mut!(file) as *mut u16,
                            );
                        }
                    }
                }
                DragFinish(drop);
                return 0i64;
            }
            275 => {
                if wp == 89u64 {
                    maybe_start_auto_update_check(hwnd, false);
                    return 0i64;
                }
                if wp == 90u64 {
                    if !g_app.has_deferred_update {
                        KillTimer(hwnd, 90u64);
                        return 0i64;
                    }
                    let owner: *mut HWND__ = pick_update_prompt_owner();
                    if ((!g_app.update_prompt_open) && (!(owner).is_null()))
                        && (IsWindowEnabled(owner) != 0)
                    {
                        let mut rel: XUpdateRelease = g_app.deferred_update;
                        g_app.has_deferred_update = false;
                        KillTimer(hwnd, 90u64);
                        handle_update_prompt(owner, std::ptr::addr_of_mut!(rel), false);
                    }
                    return 0i64;
                }
                break 'switch1;
            }
            32778 => {
                g_app.update_check_inflight = false;
                let rel: *mut XUpdateRelease = (lp) as *mut XUpdateRelease;
                if (wp == 1u64) && (!(rel).is_null()) {
                    if !(*rel).update_available {
                        g_settings.last_update_check_unix = _time64(std::ptr::null_mut::<i64>());
                        xsettings_save(
                            std::ptr::addr_of_mut!(g_settings),
                            std::ptr::null_mut::<u16>(),
                        );
                    } else {
                        let owner: *mut HWND__ = pick_update_prompt_owner();
                        if ((((g_app.update_prompt_open) as i32) != 0) || ((owner).is_null()))
                            || (!(IsWindowEnabled(owner) != 0))
                        {
                            g_settings.last_update_check_unix =
                                _time64(std::ptr::null_mut::<i64>());
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            g_app.pending_update = *rel;
                            g_app.has_pending_update = true;
                            g_app.deferred_update = *rel;
                            g_app.has_deferred_update = true;
                            update_status_bar();
                            SetTimer(hwnd, 90u64, 500u32, std::ptr::null_mut::<c_void>());
                        } else {
                            handle_update_prompt(owner, rel, false);
                        }
                    }
                }
                free((rel) as *mut c_void);
                return 0i64;
            }
            32786 => {
                let pending = PENDING_PREVIEW.lock().unwrap().take();
                if let Some(mut res) = pending {
                    let mut valid: bool = false;
                    if g_app.prev_cs_ready {
                        EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                        valid = res.gen_ == g_app.prev_gen;
                        LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                    }
                    if (((valid && (!g_app.session.is_dirty)) && (g_app.selected_vis >= 0i32))
                        && (g_app.selected_vis < g_app.vis_count))
                        && (!(_wcsicmp(
                            std::ptr::addr_of_mut!(
                                (*(g_app.all_items).offset(
                                    (*(g_app.vis_indices).offset((g_app.selected_vis) as isize))
                                        as isize
                                ))
                                .file_path
                            ) as *mut u16,
                            std::ptr::addr_of_mut!(res.path) as *mut u16,
                        ) != 0))
                    {
                        g_app.frame_idx = res.frame_idx;
                        g_app.frame_cnt = res.frame_cnt;
                        if (res.vis_idx >= 0i32) && (res.vis_idx < g_app.vis_count) {
                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                (*(g_app.all_items).offset(
                                    (*(g_app.vis_indices).offset((res.vis_idx) as isize)) as isize
                                ))
                            ));
                            if _wcsicmp(
                                std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                                std::ptr::addr_of_mut!(res.path) as *mut u16,
                            ) == 0i32
                            {
                                (*it).width = res.img.width;
                                (*it).height = res.img.height;
                            }
                        }
                        xsession_free(std::ptr::addr_of_mut!(g_app.session));
                        xsession_init_take(
                            std::ptr::addr_of_mut!(g_app.session),
                            Box::into_raw(res.img),
                            std::ptr::addr_of_mut!(res.path) as *mut u16,
                        );

                        xui_canvas_set_shared(g_app.preview_canvas, shared_app_image(), true);
                        xui_hist_set_data(g_app.histogram, (std::ptr::addr_of_mut!(res.hist)));
                        update_status_bar();
                        xui_canvas_set_animation(g_app.preview_canvas, res.anim);
                        if (!(g_app.mirror_fs).is_null()) && (IsWindow(g_app.mirror_fs) != 0) {
                            xui_fullscreen_mirror_show(
                                g_app.mirror_fs,
                                std::ptr::addr_of_mut!(res.path) as *mut u16,
                            );
                        }
                    }
                }
                return 0i64;
            }
            32779 => {
                select_next_image(1i32);
                return 0i64;
            }
            32780 => {
                select_next_image(-1i32);
                return 0i64;
            }
            32787 => {
                if (app_image()).is_null() {
                    return 0i64;
                }
                let has_path: bool = ((g_app.session.source_path[0]) as i32) != 0i32;
                let mut tagged: bool = false;
                let mut rating: i32 = 0i32;
                let mut ord: i32 = 0i32;
                if has_path {
                    xdb_get_meta(
                        std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                        std::ptr::addr_of_mut!(tagged),
                        std::ptr::addr_of_mut!(rating),
                        std::ptr::addr_of_mut!(ord),
                    );
                }
                let pop: *mut HMENU__ = xui_build_image_context_menu(
                    false,
                    has_path,
                    g_app.session.undo_count > 0i32,
                    g_app.session.redo_count > 0i32,
                    tagged,
                    rating,
                );
                if !(pop).is_null() {
                    TrackPopupMenu(
                        pop,
                        2u32,
                        ((((lp as u64) & 65535u64) as u16) as i16) as i32,
                        (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
                        0i32,
                        hwnd,
                        std::ptr::null_mut::<tagRECT>(),
                    );
                    DestroyMenu(pop);
                }
                return 0i64;
            }
            32781 => {
                let s: *mut XRetouchStroke = (lp) as *mut XRetouchStroke;
                if (!(app_image()).is_null()) && (!(s).is_null()) {
                    let ed: *mut XImage = xedit_clone_or_heal(app_image(), s);
                    if !(ed).is_null() {
                        xsession_commit(std::ptr::addr_of_mut!(g_app.session), ed);
                        refresh_preview_session();
                    }
                }
                free((s) as *mut c_void);
                return 0i64;
            }
            32782 => {
                let rr: *mut tagRECT = (lp) as *mut tagRECT;
                if (!(app_image()).is_null()) && (!(rr).is_null()) {
                    let ed: *mut XImage = xedit_redeye_removal(
                        app_image(),
                        (*rr).left,
                        (*rr).top,
                        (*rr).right - (*rr).left,
                        (*rr).bottom - (*rr).top,
                    );
                    if !(ed).is_null() {
                        xsession_commit(std::ptr::addr_of_mut!(g_app.session), ed);
                        refresh_preview_session();
                    }
                }
                free((rr) as *mut c_void);
                return 0i64;
            }
            78 => {
                let nm: *mut tagNMHDR = (lp) as *mut tagNMHDR;
                if ((*nm).idFrom == (IDC_THUMB_SLIDER as u64))
                    && ((*nm).code == ((0u32).wrapping_sub(0u32)).wrapping_sub(12u32))
                {
                    let cd: *mut tagNMCUSTOMDRAWINFO = (lp) as *mut tagNMCUSTOMDRAWINFO;
                    if (*cd).dwDrawStage == 1u32 {
                        return 32i64;
                    }
                    if (*cd).dwDrawStage == ((65536i32 | 1i32) as u32) {
                        if (*cd).dwItemSpec == 3u64 {
                            let cb: *mut HBRUSH__ = CreateSolidBrush(g_theme.border);
                            let mut cr: tagRECT = (*cd).rc;
                            cr.top = ((cr.top + cr.bottom) / 2i32) - 2i32;
                            cr.bottom = cr.top + 4i32;
                            FillRect((*cd).hdc, std::ptr::addr_of_mut!(cr), cb);
                            DeleteObject((cb) as *mut c_void);
                            return 4i64;
                        }
                        if (*cd).dwItemSpec == 2u64 {
                            let tb: *mut HBRUSH__ = CreateSolidBrush(g_theme.accent);
                            let tp: *mut HPEN__ = CreatePen(0i32, 1i32, g_theme.accent);
                            let ob: *mut c_void = SelectObject((*cd).hdc, (tb) as *mut c_void);
                            let op: *mut c_void = SelectObject((*cd).hdc, (tp) as *mut c_void);
                            RoundRect(
                                (*cd).hdc,
                                (*cd).rc.left + 1i32,
                                (*cd).rc.top + 2i32,
                                (*cd).rc.right - 1i32,
                                (*cd).rc.bottom - 2i32,
                                6i32,
                                6i32,
                            );
                            SelectObject((*cd).hdc, op);
                            SelectObject((*cd).hdc, ob);
                            DeleteObject((tb) as *mut c_void);
                            DeleteObject((tp) as *mut c_void);
                            return 4i64;
                        }
                    }
                    return 0i64;
                }
                if (*nm).idFrom == (IDC_TREE as u64) {
                    if (*nm).code == ((0u32).wrapping_sub(400u32)).wrapping_sub(54u32) {
                        let tv: *mut tagNMTREEVIEWW = (lp) as *mut tagNMTREEVIEWW;
                        if (((*tv).action & 2u32) != 0)
                            && (((SendMessageW(
                                g_app.tree,
                                (4352i32 + 10i32) as u32,
                                4u64,
                                ((*tv).itemNew.hItem) as i64,
                            )) as *mut _TREEITEM)
                                .is_null())
                        {
                            tree_populate_children(g_app.tree, (*tv).itemNew.hItem);
                        }
                    } else {
                        if (*nm).code == ((0u32).wrapping_sub(400u32)).wrapping_sub(51u32) {
                            if !g_app.tree_syncing {
                                let tv: *mut tagNMTREEVIEWW = (lp) as *mut tagNMTREEVIEWW;
                                let p: *mut u16 = ((*tv).itemNew.lParam) as *mut u16;
                                if (!(p).is_null())
                                    && (_wcsicmp(
                                        p,
                                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                    ) != 0i32)
                                {
                                    g_app.tree_user_nav = true;
                                    navigate_to_folder(p, std::ptr::null_mut::<u16>());
                                    g_app.tree_user_nav = false;
                                }
                            }
                        } else {
                            if (*nm).code == ((0u32).wrapping_sub(0u32)).wrapping_sub(5u32) {
                                let pop: *mut HMENU__ = CreatePopupMenu();
                                AppendMenuW(
                                    pop,
                                    0u32,
                                    1901u64,
                                    (windows_sys::w!("Set Root Here") as *mut u16),
                                );
                                AppendMenuW(
                                    pop,
                                    0u32,
                                    1902u64,
                                    (windows_sys::w!("Reset Root to Computer") as *mut u16),
                                );
                                AppendMenuW(
                                    pop,
                                    0u32,
                                    1701u64,
                                    (windows_sys::w!("Add to Favorites") as *mut u16),
                                );
                                AppendMenuW(
                                    pop,
                                    0u32,
                                    1012u64,
                                    (windows_sys::w!("Open in Explorer") as *mut u16),
                                );
                                let mut pt: tagPOINT = unsafe { std::mem::zeroed::<tagPOINT>() };
                                GetCursorPos(std::ptr::addr_of_mut!(pt));
                                TrackPopupMenu(
                                    pop,
                                    2u32,
                                    pt.x,
                                    pt.y,
                                    0i32,
                                    hwnd,
                                    std::ptr::null_mut::<tagRECT>(),
                                );
                                DestroyMenu(pop);
                            }
                        }
                    }
                }
                return 0i64;
            }
            74 => {
                let cds: *mut tagCOPYDATASTRUCT = (lp) as *mut tagCOPYDATASTRUCT;
                if (((!(cds).is_null()) && ((*cds).dwData == 1481198919u64))
                    && (!((*cds).lpData).is_null()))
                    && ((((*cds).cbData) as u64) >= 2u64)
                {
                    let mut incoming: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                    let mut max_chars: u64 = (((*cds).cbData) as u64) / 2u64;
                    if max_chars >= 260u64 {
                        max_chars = (260i32 - 1i32) as u64;
                    }
                    wcsncpy_s(
                        std::ptr::addr_of_mut!(incoming) as *mut u16,
                        260u64,
                        ((*cds).lpData) as *mut u16,
                        max_chars,
                    );
                    let mut norm: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                    if normalize_folder_path(
                        std::ptr::addr_of_mut!(incoming) as *mut u16,
                        std::ptr::addr_of_mut!(norm) as *mut u16,
                        260u64,
                    ) {
                        let fs: *mut HWND__ = xui_fullscreen_get_active();
                        if (!(fs).is_null()) && (!(IsWindowEnabled(fs) != 0)) {
                            return 0i64;
                        }
                        if ((fs).is_null()) && (!(IsWindowEnabled(hwnd) != 0)) {
                            return 0i64;
                        }
                        xui_fullscreen_close_active();
                        if !(xui_fullscreen_get_active()).is_null() {
                            return 0i64;
                        }
                        wcscpy_s(
                            std::ptr::addr_of_mut!(g_app.pending_open_path) as *mut u16,
                            260u64,
                            std::ptr::addr_of_mut!(norm) as *mut u16,
                        );
                        PostMessageW(hwnd, (32768i32 + 17i32) as u32, 0u64, 0i64);
                    }
                    return 1i64;
                }
                break 'switch1;
            }
            32785 => {
                while g_app.pending_open_path[0] != 0 {
                    let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                    wcscpy_s(
                        std::ptr::addr_of_mut!(path) as *mut u16,
                        260u64,
                        std::ptr::addr_of_mut!(g_app.pending_open_path) as *mut u16,
                    );
                    g_app.pending_open_path[0] = 0u16;
                    if !xui_confirm_edits(hwnd, std::ptr::addr_of_mut!(g_app.session)) {
                        break;
                    }
                    let a: u32 = GetFileAttributesW(std::ptr::addr_of_mut!(path) as *mut u16);
                    if a == ((-1i32) as u32) {
                        if !(IsWindowVisible(hwnd) != 0) {
                            ShowWindow(
                                hwnd,
                                if g_app.pending_show_cmd != 0 {
                                    g_app.pending_show_cmd
                                } else {
                                    1i32
                                },
                            );
                            UpdateWindow(hwnd);
                        }
                        break;
                    }
                    clear_preview();
                    if (a & 16u32) != 0 {
                        navigate_to_folder(
                            std::ptr::addr_of_mut!(path) as *mut u16,
                            std::ptr::null_mut::<u16>(),
                        );
                        if !(IsWindowVisible(hwnd) != 0) {
                            ShowWindow(
                                hwnd,
                                if g_app.pending_show_cmd != 0 {
                                    g_app.pending_show_cmd
                                } else {
                                    1i32
                                },
                            );
                            UpdateWindow(hwnd);
                        } else {
                            if IsIconic(hwnd) != 0 {
                                ShowWindow(hwnd, 9i32);
                            }
                        }
                        SetForegroundWindow(hwnd);
                    } else {
                        let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                        xsettings_get_parent_dir(
                            std::ptr::addr_of_mut!(path) as *mut u16,
                            std::ptr::addr_of_mut!(dir) as *mut u16,
                            260u64,
                        );
                        if (!(g_app.filter_edit).is_null())
                            && (GetWindowTextLengthW(g_app.filter_edit) > 0i32)
                        {
                            SetWindowTextW(g_app.filter_edit, (windows_sys::w!("") as *mut u16));
                        }
                        if (!(g_app.chk_tagged).is_null())
                            && (GetWindowLongPtrW(g_app.chk_tagged, -21i32) != 1i64)
                        {
                            SetWindowLongPtrW(g_app.chk_tagged, -21i32, 1i64);
                            InvalidateRect(g_app.chk_tagged, std::ptr::null_mut::<tagRECT>(), 0i32);
                        }
                        if (!(g_app.cmb_rating).is_null())
                            && (SendMessageW(g_app.cmb_rating, 327u32, 0u64, 0i64) != 0i64)
                        {
                            SendMessageW(g_app.cmb_rating, 334u32, 0u64, 0i64);
                        }
                        if dir[0] != 0 {
                            navigate_to_folder_ex(
                                std::ptr::addr_of_mut!(dir) as *mut u16,
                                std::ptr::addr_of_mut!(path) as *mut u16,
                                false,
                            );
                        }
                        let all: *mut *mut u16 =
                            (calloc((g_app.vis_count + 2i32) as u64, 8u64)) as *mut *mut u16;
                        let target_name: *mut u16 =
                            PathFindFileNameW(std::ptr::addr_of_mut!(path) as *mut u16);
                        let mut n: i32 = 0i32;
                        let mut start: i32 = -1i32;
                        {
                            let mut i: i32 = 0i32;
                            while i < g_app.vis_count {
                                {
                                    let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                        (*(g_app.all_items).offset(
                                            (*(g_app.vis_indices).offset((i) as isize)) as isize
                                        ))
                                    ));
                                    if !(*it).is_folder {
                                        if (start < 0i32)
                                            && ((_wcsicmp(
                                                std::ptr::addr_of_mut!((*it).file_path) as *mut u16,
                                                std::ptr::addr_of_mut!(path) as *mut u16,
                                            ) == 0i32)
                                                || (((!(target_name).is_null())
                                                    && (((*(target_name).offset((0i32) as isize))
                                                        as i32)
                                                        != 0))
                                                    && (_wcsicmp(
                                                        std::ptr::addr_of_mut!((*it).file_name)
                                                            as *mut u16,
                                                        target_name,
                                                    ) == 0i32)))
                                        {
                                            start = n;
                                        }
                                        (*(all).offset(
                                            ({
                                                let place = std::ptr::addr_of_mut!(n);
                                                let prev = *place;
                                                *place = prev + 1i32;
                                                prev
                                            }) as isize,
                                        )) = std::ptr::addr_of_mut!((*it).file_path) as *mut u16;
                                    }
                                }
                                i += 1;
                            }
                        }
                        if start < 0i32 {
                            start = n;
                            (*(all).offset(
                                ({
                                    let place = std::ptr::addr_of_mut!(n);
                                    let prev = *place;
                                    *place = prev + 1i32;
                                    prev
                                }) as isize,
                            )) = std::ptr::addr_of_mut!(path) as *mut u16;
                        }
                        xui_fullscreen_open(
                            hwnd,
                            all,
                            n,
                            start,
                            if ((g_app.current_folder[0]) as i32) != 0 {
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16
                            } else {
                                std::ptr::addr_of_mut!(dir) as *mut u16
                            },
                            std::ptr::null_mut::<tagRECT>(),
                        );
                        free((all) as *mut c_void);
                        let mut qm: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
                        if PeekMessageW(
                            std::ptr::addr_of_mut!(qm),
                            std::ptr::null_mut::<HWND__>(),
                            18u32,
                            18u32,
                            0u32,
                        ) != 0
                        {
                            let mut dummy: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            ximg_free(xui_fullscreen_take_last_image(
                                std::ptr::addr_of_mut!(dummy) as *mut u16,
                                260u64,
                            ));
                            g_app.pending_open_path[0] = 0u16;
                            if IsWindowVisible(hwnd) != 0 {
                                save_window_placement(hwnd);
                            }
                            DestroyWindow(hwnd);
                            return 0i64;
                        }
                        if !(g_app.pending_open_path[0] != 0) {
                            let mut last_viewed: [u16; 260] =
                                unsafe { std::mem::zeroed::<[u16; 260]>() };
                            xui_fullscreen_get_last_path(
                                std::ptr::addr_of_mut!(last_viewed) as *mut u16,
                                260u64,
                            );
                            let sel_target: *mut u16 = if ((last_viewed[0]) as i32) != 0 {
                                std::ptr::addr_of_mut!(last_viewed) as *mut u16
                            } else {
                                std::ptr::addr_of_mut!(path) as *mut u16
                            };
                            let target_dir: *mut u16 = if ((g_app.current_folder[0]) as i32) != 0 {
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16
                            } else {
                                std::ptr::addr_of_mut!(dir) as *mut u16
                            };
                            let fs_modified: bool = xui_fullscreen_was_modified();
                            let mut handoff_path: [u16; 260] =
                                unsafe { std::mem::zeroed::<[u16; 260]>() };
                            let mut handoff_img: *mut XImage = xui_fullscreen_take_last_image(
                                std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                260u64,
                            );
                            if (((fs_modified as i32) != 0)
                                || (_wcsicmp(
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                    target_dir,
                                ) != 0i32))
                                || (g_app.vis_count == 0i32)
                            {
                                if (*(target_dir).offset((0i32) as isize)) != 0 {
                                    navigate_to_folder_ex(
                                        target_dir,
                                        sel_target,
                                        handoff_img == std::ptr::null_mut::<XImage>(),
                                    );
                                }
                            } else {
                                let mut sel_norm: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                normalize_folder_path(
                                    sel_target,
                                    std::ptr::addr_of_mut!(sel_norm) as *mut u16,
                                    260u64,
                                );
                                let sel_fn: *mut u16 = if ((sel_norm[0]) as i32) != 0 {
                                    PathFindFileNameW(std::ptr::addr_of_mut!(sel_norm) as *mut u16)
                                } else {
                                    std::ptr::null_mut::<u16>()
                                };
                                let mut target_vis: i32 = g_app.selected_vis;
                                {
                                    let mut i: i32 = 0i32;
                                    'repeat8: while i < g_app.vis_count {
                                        {
                                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset(
                                                    (*(g_app.vis_indices).offset((i) as isize))
                                                        as isize
                                                ))
                                            ));
                                            if (!(*it).is_folder)
                                                && ((_wcsicmp(
                                                    std::ptr::addr_of_mut!((*it).file_path)
                                                        as *mut u16,
                                                    std::ptr::addr_of_mut!(sel_norm) as *mut u16,
                                                ) == 0i32)
                                                    || (((!(sel_fn).is_null())
                                                        && (((*(sel_fn).offset((0i32) as isize))
                                                            as i32)
                                                            != 0))
                                                        && (_wcsicmp(
                                                            std::ptr::addr_of_mut!((*it).file_name)
                                                                as *mut u16,
                                                            sel_fn,
                                                        ) == 0i32)))
                                            {
                                                target_vis = i;
                                                break 'repeat8;
                                            }
                                        }
                                        i += 1;
                                    }
                                }
                                if (target_vis >= 0i32) && (target_vis < g_app.vis_count) {
                                    memset(
                                        (g_app.selected_flags) as *mut c_void,
                                        0i32,
                                        ((g_app.vis_count) as u64) as usize,
                                    );
                                    (*(g_app.selected_flags).offset((target_vis) as isize)) = true;
                                    g_app.selected_vis = target_vis;
                                }
                            }
                            if !(IsWindowVisible(hwnd) != 0) {
                                ShowWindow(
                                    hwnd,
                                    if g_app.pending_show_cmd != 0 {
                                        g_app.pending_show_cmd
                                    } else {
                                        1i32
                                    },
                                );
                            } else {
                                if IsIconic(hwnd) != 0 {
                                    ShowWindow(hwnd, 9i32);
                                }
                            }
                            tree_ensure_sel_visible();
                            if (g_app.selected_vis >= 0i32)
                                && (g_app.selected_vis < g_app.vis_count)
                            {
                                ensure_vis_item_visible(g_app.selected_vis);
                                let sel_it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                    (*(g_app.all_items).offset(
                                        (*(g_app.vis_indices).offset((g_app.selected_vis) as isize))
                                            as isize
                                    ))
                                ));
                                if (!(handoff_img).is_null())
                                    && (_wcsicmp(
                                        std::ptr::addr_of_mut!((*sel_it).file_path) as *mut u16,
                                        std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                    ) == 0i32)
                                {
                                    install_handoff_preview(
                                        handoff_img,
                                        std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                        g_app.selected_vis,
                                    );
                                    handoff_img = std::ptr::null_mut::<XImage>();
                                } else {
                                    load_preview_for_vis_index(g_app.selected_vis, 0i32);
                                }
                                InvalidateRect(
                                    g_app.thumb_grid,
                                    std::ptr::null_mut::<tagRECT>(),
                                    0i32,
                                );
                            }
                            UpdateWindow(hwnd);
                            ximg_free(handoff_img);
                            SetForegroundWindow(hwnd);
                            if !(g_app.thumb_grid).is_null() {
                                SetFocus(g_app.thumb_grid);
                            }
                        } else {
                            let mut dummy: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            ximg_free(xui_fullscreen_take_last_image(
                                std::ptr::addr_of_mut!(dummy) as *mut u16,
                                260u64,
                            ));
                        }
                    }
                }
                return 0i64;
            }
            273 => {
                let id: i32 = ((wp & 65535u64) as u16) as i32;
                let code: i32 = (((wp >> 16i32) & 65535u64) as u16) as i32;
                if ((((((((id >= IDC_BTN_ROTL) && (id <= IDC_BTN_DRAW)) || (id == 1003i32))
                    || (id == 1004i32))
                    || (id == 1007i32))
                    || (id == 1012i32))
                    || ((id >= 1101i32) && (id <= 1307i32)))
                    || ((id >= 1603i32) && (id <= 1605i32)))
                    && (!ensure_selected_image())
                {
                    return 0i64;
                }
                if ((((((((id == 1006i32) || (id == 1008i32)) || (id == 1007i32))
                    || (id == 1501i32))
                    || (id == IDC_BTN_COMPARE))
                    || (id == 1503i32))
                    || (id == IDC_BTN_BATCH))
                    || (id == 1401i32))
                    || (id == IDC_BTN_FS)
                {
                    if g_app.session.is_dirty {
                        if !xui_confirm_edits(hwnd, std::ptr::addr_of_mut!(g_app.session)) {
                            return 0i64;
                        }
                        if g_app.session.is_dirty {
                            clear_preview();
                            load_preview_for_vis_index(g_app.selected_vis, 0i32);
                            if (id == 1007i32) && (!ensure_selected_image()) {
                                return 0i64;
                            }
                        }
                    }
                }
                if (id == IDC_FILTER_EDIT) && (code == 768i32) {
                    apply_filter_and_sort();
                    return 0i64;
                }
                if id == IDC_CHK_TAGGED {
                    let cur: i64 = GetWindowLongPtrW(g_app.chk_tagged, -21i32);
                    SetWindowLongPtrW(
                        g_app.chk_tagged,
                        -21i32,
                        (if cur == 2i64 { 1i32 } else { 2i32 }) as i64,
                    );
                    InvalidateRect(g_app.chk_tagged, std::ptr::null_mut::<tagRECT>(), 0i32);
                    apply_filter_and_sort();
                    return 0i64;
                }
                if (id == IDC_CMB_RATING) && (code == 1i32) {
                    apply_filter_and_sort();
                    return 0i64;
                }
                if (id == IDC_CMB_SORT) && (code == 1i32) {
                    g_settings.sort_field =
                        (SendMessageW(g_app.cmb_sort, 327u32, 0u64, 0i64)) as i32;
                    xsettings_save(
                        std::ptr::addr_of_mut!(g_settings),
                        std::ptr::null_mut::<u16>(),
                    );
                    apply_filter_and_sort();
                    return 0i64;
                }
                if id == IDC_BTN_SORTDIR {
                    g_settings.sort_desc = !g_settings.sort_desc;
                    SetWindowTextW(
                        g_app.btn_sortdir,
                        if ((g_settings.sort_desc) as i32) != 0 {
                            (windows_sys::w!("Desc") as *mut u16)
                        } else {
                            (windows_sys::w!("Asc") as *mut u16)
                        },
                    );
                    xsettings_save(
                        std::ptr::addr_of_mut!(g_settings),
                        std::ptr::null_mut::<u16>(),
                    );
                    apply_filter_and_sort();
                    return 0i64;
                }
                if (id >= 1710i32) && (id < (1710i32 + 16i32)) {
                    let fi: i32 = id - 1710i32;
                    if fi < g_settings.fav_count {
                        navigate_to_folder(
                            std::ptr::addr_of_mut!(g_settings.favorites[fi as usize]) as *mut u16,
                            std::ptr::null_mut::<u16>(),
                        );
                    }
                    return 0i64;
                }
                'switch9: {
                    match id {
                        2001 => {
                            let mut parent: [u16; 260] =
                                unsafe { std::mem::zeroed::<[u16; 260]>() };
                            wcscpy_s(
                                std::ptr::addr_of_mut!(parent) as *mut u16,
                                260u64,
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                            );
                            if (PathRemoveFileSpecW(std::ptr::addr_of_mut!(parent) as *mut u16)
                                != 0)
                                && (((parent[0]) as i32) != 0)
                            {
                                navigate_to_folder(
                                    std::ptr::addr_of_mut!(parent) as *mut u16,
                                    std::ptr::null_mut::<u16>(),
                                );
                            }
                            break 'switch9;
                        }
                        2016 => {
                            let mut p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            let mut norm: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            GetWindowTextW(
                                g_app.addr_edit,
                                std::ptr::addr_of_mut!(p) as *mut u16,
                                260i32,
                            );
                            if (((normalize_folder_path(
                                std::ptr::addr_of_mut!(p) as *mut u16,
                                std::ptr::addr_of_mut!(norm) as *mut u16,
                                260u64,
                            )) as i32)
                                != 0)
                                && (GetFileAttributesW(std::ptr::addr_of_mut!(norm) as *mut u16)
                                    != ((-1i32) as u32))
                            {
                                navigate_to_folder(
                                    std::ptr::addr_of_mut!(norm) as *mut u16,
                                    std::ptr::null_mut::<u16>(),
                                );
                            }
                            break 'switch9;
                        }
                        2002 | 1412 => {
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                if ((g_app.session.source_path[0]) as i32) != 0 {
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16
                                } else {
                                    std::ptr::null_mut::<u16>()
                                },
                            );
                            break 'switch9;
                        }
                        1901 => {
                            rebuild_folder_tree(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16
                            );
                            tree_sync_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16
                            );
                            break 'switch9;
                        }
                        1902 => {
                            rebuild_folder_tree(std::ptr::null_mut::<u16>());
                            tree_sync_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16
                            );
                            break 'switch9;
                        }
                        1001 => {
                            let mut buf: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            let mut ofn: tagOFNW = unsafe { std::mem::zeroed::<tagOFNW>() };
                            memset(
                                (std::ptr::addr_of_mut!(ofn)) as *mut c_void,
                                0i32,
                                152u64 as usize,
                            );
                            ofn.lStructSize = 152u32;
                            ofn.hwndOwner = hwnd;
                            ofn.lpstrFilter = (windows_sys::w!("Images\0*.jpg;*.jpeg;*.png;*.bmp;*.gif;*.tif;*.tiff;*.webp;*.heic;*.ico;*.tga;*.pcx;*.psd;*.psb;*.cr2;*.nef;*.arw;*.dng\0Photoshop (*.psd;*.psb)\0*.psd;*.psb\0All Files\0*.*\0") as *mut u16);
                            ofn.lpstrFile = std::ptr::addr_of_mut!(buf) as *mut u16;
                            ofn.nMaxFile = 260u32;
                            ofn.Flags = 4096u32;
                            if GetOpenFileNameW(std::ptr::addr_of_mut!(ofn)) != 0 {
                                let mut dir: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                wcscpy_s(
                                    std::ptr::addr_of_mut!(dir) as *mut u16,
                                    260u64,
                                    std::ptr::addr_of_mut!(buf) as *mut u16,
                                );
                                PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
                                navigate_to_folder(
                                    std::ptr::addr_of_mut!(dir) as *mut u16,
                                    std::ptr::addr_of_mut!(buf) as *mut u16,
                                );
                            }
                            break 'switch9;
                        }
                        1002 => {
                            let mut exe: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            let mut arg: [u16; 264] = unsafe { std::mem::zeroed::<[u16; 264]>() };
                            GetModuleFileNameW(
                                std::ptr::null_mut::<HINSTANCE__>(),
                                std::ptr::addr_of_mut!(exe) as *mut u16,
                                260u32,
                            );
                            _snwprintf_s(
                                std::ptr::addr_of_mut!(arg) as *mut u16,
                                (260i32 + 4i32) as u64,
                                (-1i32) as u64,
                                (windows_sys::w!("\"%s\"") as *mut u16),
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                            );
                            ShellExecuteW(
                                std::ptr::null_mut::<HWND__>(),
                                (windows_sys::w!("open") as *mut u16),
                                std::ptr::addr_of_mut!(exe) as *mut u16,
                                std::ptr::addr_of_mut!(arg) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                                1i32,
                            );
                            break 'switch9;
                        }
                        1003 => {
                            if (!(app_image()).is_null())
                                && (((g_app.session.source_path[0]) as i32) != 0)
                            {
                                if ximg_save(
                                    app_image(),
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                    g_settings.default_jpeg_quality,
                                ) {
                                    xsession_mark_saved(std::ptr::addr_of_mut!(g_app.session));
                                    navigate_to_folder(
                                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                        std::ptr::addr_of_mut!(g_app.session.source_path)
                                            as *mut u16,
                                    );
                                } else {
                                    SendMessageW(hwnd, 273u32, 1004u64, 0i64);
                                }
                            }
                            break 'switch9;
                        }
                        1004 => {
                            if !(app_image()).is_null() {
                                let mut saved: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                if (((xui_dlg_save_as_compare(
                                    hwnd,
                                    app_image(),
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                    std::ptr::addr_of_mut!(saved) as *mut u16,
                                )) as i32)
                                    != 0)
                                    && (((saved[0]) as i32) != 0)
                                {
                                    xsession_mark_saved(std::ptr::addr_of_mut!(g_app.session));
                                    let mut dir: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    wcscpy_s(
                                        std::ptr::addr_of_mut!(dir) as *mut u16,
                                        260u64,
                                        std::ptr::addr_of_mut!(saved) as *mut u16,
                                    );
                                    PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
                                    navigate_to_folder(
                                        std::ptr::addr_of_mut!(dir) as *mut u16,
                                        std::ptr::addr_of_mut!(saved) as *mut u16,
                                    );
                                }
                            }
                            break 'switch9;
                        }
                        1005 | 1006 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            let mut dest: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                            if (cnt > 0i32)
                                && (((browse_folder_dialog(
                                    hwnd,
                                    if id == 1005i32 {
                                        (windows_sys::w!("Copy To Folder") as *mut u16)
                                    } else {
                                        (windows_sys::w!("Move To Folder") as *mut u16)
                                    },
                                    std::ptr::addr_of_mut!(dest) as *mut u16,
                                )) as i32)
                                    != 0)
                            {
                                {
                                    let mut i: i32 = 0i32;
                                    while i < cnt {
                                        'step10: {
                                            let mut tgt: [u16; 260] =
                                                unsafe { std::mem::zeroed::<[u16; 260]>() };
                                            if _snwprintf_s(
                                                std::ptr::addr_of_mut!(tgt) as *mut u16,
                                                260u64,
                                                (-1i32) as u64,
                                                (windows_sys::w!("%s\\%s") as *mut u16),
                                                std::ptr::addr_of_mut!(dest) as *mut u16,
                                                PathFindFileNameW(*(files).offset((i) as isize)),
                                            ) < 0i32
                                            {
                                                break 'step10;
                                            }
                                            xui_transfer_file(
                                                hwnd,
                                                *(files).offset((i) as isize),
                                                std::ptr::addr_of_mut!(tgt) as *mut u16,
                                                id == 1006i32,
                                            );
                                        }
                                        i += 1;
                                    }
                                }
                                if id == 1006i32 {
                                    navigate_to_folder(
                                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                        std::ptr::null_mut::<u16>(),
                                    );
                                }
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        1007 => {
                            if g_app.session.source_path[0] != 0 {
                                let mut name: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                wcscpy_s(
                                    std::ptr::addr_of_mut!(name) as *mut u16,
                                    260u64,
                                    PathFindFileNameW(std::ptr::addr_of_mut!(
                                        g_app.session.source_path
                                    )
                                        as *mut u16),
                                );
                                if xui_dlg_input_text(
                                    hwnd,
                                    (windows_sys::w!("Rename Image") as *mut u16),
                                    (windows_sys::w!("New filename:") as *mut u16),
                                    std::ptr::addr_of_mut!(name) as *mut u16,
                                    260u64,
                                ) {
                                    let mut np: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    _snwprintf_s(
                                        std::ptr::addr_of_mut!(np) as *mut u16,
                                        260u64,
                                        (-1i32) as u64,
                                        (windows_sys::w!("%s\\%s") as *mut u16),
                                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                        std::ptr::addr_of_mut!(name) as *mut u16,
                                    );
                                    if MoveFileW(
                                        std::ptr::addr_of_mut!(g_app.session.source_path)
                                            as *mut u16,
                                        std::ptr::addr_of_mut!(np) as *mut u16,
                                    ) != 0
                                    {
                                        xdb_rename_entry(
                                            std::ptr::addr_of_mut!(g_app.session.source_path)
                                                as *mut u16,
                                            std::ptr::addr_of_mut!(np) as *mut u16,
                                        );
                                        navigate_to_folder(
                                            std::ptr::addr_of_mut!(g_app.current_folder)
                                                as *mut u16,
                                            std::ptr::addr_of_mut!(np) as *mut u16,
                                        );
                                    }
                                }
                            }
                            break 'switch9;
                        }
                        1008 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            if (cnt > 0i32)
                                && (xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Delete selected image(s)?") as *mut u16),
                                    (windows_sys::w!("Confirm Delete") as *mut u16),
                                    (4i32 | 48i32) as u32,
                                ) == 6i32)
                            {
                                let mut failed: i32 = 0i32;
                                {
                                    let mut i: i32 = 0i32;
                                    while i < cnt {
                                        {
                                            if DeleteFileW(*(files).offset((i) as isize)) != 0 {
                                                xdb_remove(*(files).offset((i) as isize));
                                            } else {
                                                failed += 1;
                                            }
                                        }
                                        i += 1;
                                    }
                                }
                                if failed != 0 {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Some files could not be deleted.")
                                            as *mut u16),
                                        (windows_sys::w!("xImage") as *mut u16),
                                        (0i32 | 48i32) as u32,
                                    );
                                }
                                navigate_to_folder(
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                    std::ptr::null_mut::<u16>(),
                                );
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        1009 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            if cnt > 0i32 {
                                xui_dlg_email(hwnd, files, cnt);
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        2012 | 1010 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            if cnt > 0i32 {
                                xui_dlg_print(hwnd, files, cnt);
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        1011 => {
                            xui_dlg_scanner(
                                hwnd,
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                            );
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                            );
                            break 'switch9;
                        }
                        1012 => {
                            let mut arg: [u16; 276] = unsafe { std::mem::zeroed::<[u16; 276]>() };
                            if g_app.session.source_path[0] != 0 {
                                _snwprintf_s(
                                    std::ptr::addr_of_mut!(arg) as *mut u16,
                                    (260i32 + 16i32) as u64,
                                    (-1i32) as u64,
                                    (windows_sys::w!("/select,\"%s\"") as *mut u16),
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                );
                            } else {
                                _snwprintf_s(
                                    std::ptr::addr_of_mut!(arg) as *mut u16,
                                    (260i32 + 16i32) as u64,
                                    (-1i32) as u64,
                                    (windows_sys::w!("\"%s\"") as *mut u16),
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                );
                            }
                            ShellExecuteW(
                                std::ptr::null_mut::<HWND__>(),
                                (windows_sys::w!("open") as *mut u16),
                                (windows_sys::w!("explorer.exe") as *mut u16),
                                std::ptr::addr_of_mut!(arg) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                                1i32,
                            );
                            break 'switch9;
                        }
                        1013 => {
                            PostMessageW(hwnd, 16u32, 0u64, 0i64);
                            break 'switch9;
                        }
                        1101 => {
                            if xsession_undo(std::ptr::addr_of_mut!(g_app.session)) {
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1102 => {
                            if xsession_redo(std::ptr::addr_of_mut!(g_app.session)) {
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1117 => {
                            let mut sel_path: *mut u16 = std::ptr::null_mut::<u16>();
                            if (g_app.selected_vis >= 0i32)
                                && (g_app.selected_vis < g_app.vis_count)
                            {
                                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                    (*(g_app.all_items).offset(
                                        (*(g_app.vis_indices).offset((g_app.selected_vis) as isize))
                                            as isize
                                    ))
                                ));
                                if !(*it).is_folder {
                                    sel_path = std::ptr::addr_of_mut!((*it).file_path) as *mut u16;
                                }
                            }
                            if (!(app_image()).is_null())
                                && (((((g_app.session.is_dirty) as i32) != 0)
                                    || ((sel_path).is_null()))
                                    || (_wcsicmp(
                                        std::ptr::addr_of_mut!(g_app.session.source_path)
                                            as *mut u16,
                                        sel_path,
                                    ) == 0i32))
                            {
                                ximg_copy_to_clipboard(hwnd, app_image());
                            } else {
                                if !(sel_path).is_null() {
                                    let tmp: *mut XImage =
                                        ximg_load(sel_path, 0i32, g_settings.auto_rotate_exif);
                                    if !(tmp).is_null() {
                                        ximg_copy_to_clipboard(hwnd, tmp);
                                        ximg_free(tmp);
                                    }
                                }
                            }
                            break 'switch9;
                        }
                        1118 | 1119 => {
                            let mut p: *mut u16 = if ((g_app.session.source_path[0]) as i32) != 0 {
                                std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16
                            } else {
                                std::ptr::null_mut::<u16>()
                            };
                            if (g_app.selected_vis >= 0i32)
                                && (g_app.selected_vis < g_app.vis_count)
                            {
                                let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                    (*(g_app.all_items).offset(
                                        (*(g_app.vis_indices).offset((g_app.selected_vis) as isize))
                                            as isize
                                    ))
                                ));
                                if !(*it).is_folder {
                                    p = std::ptr::addr_of_mut!((*it).file_path) as *mut u16;
                                }
                            }
                            if !(p).is_null() {
                                if id == 1118i32 {
                                    ximg_copy_file_to_clipboard(hwnd, p);
                                } else {
                                    ximg_copy_text_to_clipboard(hwnd, p);
                                }
                            }
                            break 'switch9;
                        }
                        1103 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_resize(hwnd, app_image());
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        2008 | 1104 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_crop(hwnd, app_image());
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        2009 | 1105 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_draw(hwnd, app_image());
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        2006 | 1106 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_rotate90(app_image(), 3i32),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        2007 | 1107 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_rotate90(app_image(), 1i32),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1108 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_rotate90(app_image(), 2i32),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1109 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_flip_h(app_image()),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1110 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_flip_v(app_image()),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1111 => {
                            xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_CLONE);
                            break 'switch9;
                        }
                        1112 => {
                            xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_HEAL);
                            break 'switch9;
                        }
                        1113 => {
                            xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_REDEYE);
                            break 'switch9;
                        }
                        1114 => {
                            xui_canvas_set_tool(g_app.preview_canvas, CANVAS_TOOL_VIEW);
                            break 'switch9;
                        }
                        1115 => {
                            if g_app.session.source_path[0] != 0 {
                                xui_dlg_exif_comment(
                                    hwnd,
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                );
                            }
                            break 'switch9;
                        }
                        1116 => {
                            if (g_settings.editor_count > 0i32)
                                && (((g_app.session.source_path[0]) as i32) != 0)
                            {
                                xexternal_launch(
                                    std::ptr::addr_of_mut!(g_settings.editors[0]),
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                );
                            }
                            break 'switch9;
                        }
                        1201 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    0i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1202 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    1i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1203 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    2i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1204 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    3i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1301 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    4i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1302 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1303 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_FRAMING,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1304 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_BUMPMAP,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1305 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_SKETCH,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1306 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_OILPAINT,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1307 => {
                            if !(app_image()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    app_image(),
                                    5i32,
                                    SPECIAL_FX_LENS,
                                );
                                if !(r).is_null() {
                                    xsession_commit(std::ptr::addr_of_mut!(g_app.session), r);
                                    refresh_preview_session();
                                }
                            }
                            break 'switch9;
                        }
                        1205 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_color_effect(app_image(), COLOR_FX_GRAYSCALE),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1206 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_color_effect(app_image(), COLOR_FX_SEPIA),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1207 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_color_effect(app_image(), COLOR_FX_NEGATIVE),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1208 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_color_effect(app_image(), COLOR_FX_AUTO_COLOR),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        1209 => {
                            if !(app_image()).is_null() {
                                xsession_commit(
                                    std::ptr::addr_of_mut!(g_app.session),
                                    xedit_color_effect(app_image(), COLOR_FX_AUTO_CONTRAST),
                                );
                                refresh_preview_session();
                            }
                            break 'switch9;
                        }
                        2003 | 1401 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            if cnt > 0i32 {
                                free((files) as *mut c_void);
                                let all: *mut *mut u16 =
                                    (calloc((g_app.vis_count + 1i32) as u64, 8u64))
                                        as *mut *mut u16;
                                let mut n: i32 = 0i32;
                                let mut start: i32 = 0i32;
                                {
                                    let mut i: i32 = 0i32;
                                    while i < g_app.vis_count {
                                        {
                                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset(
                                                    (*(g_app.vis_indices).offset((i) as isize))
                                                        as isize
                                                ))
                                            ));
                                            if !(*it).is_folder {
                                                if i == g_app.selected_vis {
                                                    start = n;
                                                }
                                                (*(all).offset(
                                                    ({
                                                        let place = std::ptr::addr_of_mut!(n);
                                                        let prev = *place;
                                                        *place = prev + 1i32;
                                                        prev
                                                    })
                                                        as isize,
                                                )) = std::ptr::addr_of_mut!((*it).file_path)
                                                    as *mut u16;
                                            }
                                        }
                                        i += 1;
                                    }
                                }
                                if n > 0i32 {
                                    xui_fullscreen_open(
                                        hwnd,
                                        all,
                                        n,
                                        start,
                                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                        std::ptr::null_mut::<tagRECT>(),
                                    );
                                }
                                free((all) as *mut c_void);
                                let mut qm: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
                                let quit_req: bool = PeekMessageW(
                                    std::ptr::addr_of_mut!(qm),
                                    std::ptr::null_mut::<HWND__>(),
                                    18u32,
                                    18u32,
                                    0u32,
                                ) != 0i32;
                                if (!quit_req) && (!(g_app.pending_open_path[0] != 0)) {
                                    let mut last_viewed: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    xui_fullscreen_get_last_path(
                                        std::ptr::addr_of_mut!(last_viewed) as *mut u16,
                                        260u64,
                                    );
                                    let mut handoff_path: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    let mut handoff_img: *mut XImage =
                                        xui_fullscreen_take_last_image(
                                            std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                            260u64,
                                        );
                                    if xui_fullscreen_was_modified() {
                                        navigate_to_folder_ex(
                                            std::ptr::addr_of_mut!(g_app.current_folder)
                                                as *mut u16,
                                            if ((last_viewed[0]) as i32) != 0 {
                                                std::ptr::addr_of_mut!(last_viewed) as *mut u16
                                            } else {
                                                std::ptr::null_mut::<u16>()
                                            },
                                            handoff_img == std::ptr::null_mut::<XImage>(),
                                        );
                                    } else {
                                        if last_viewed[0] != 0 {
                                            {
                                                let mut i: i32 = 0i32;
                                                'repeat13: while i < g_app.vis_count {
                                                    {
                                                        let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                            (*(g_app.all_items).offset(
                                                                (*(g_app.vis_indices)
                                                                    .offset((i) as isize))
                                                                    as isize
                                                            ))
                                                        ));
                                                        if (!(*it).is_folder)
                                                            && (_wcsicmp(
                                                                std::ptr::addr_of_mut!(
                                                                    (*it).file_path
                                                                )
                                                                    as *mut u16,
                                                                std::ptr::addr_of_mut!(last_viewed)
                                                                    as *mut u16,
                                                            ) == 0i32)
                                                        {
                                                            memset(
                                                                (g_app.selected_flags)
                                                                    as *mut c_void,
                                                                0i32,
                                                                ((g_app.vis_count) as u64) as usize,
                                                            );
                                                            (*(g_app.selected_flags)
                                                                .offset((i) as isize)) = true;
                                                            g_app.selected_vis = i;
                                                            ensure_vis_item_visible(i);
                                                            InvalidateRect(
                                                                g_app.thumb_grid,
                                                                std::ptr::null_mut::<tagRECT>(),
                                                                0i32,
                                                            );
                                                            break 'repeat13;
                                                        }
                                                    }
                                                    i += 1;
                                                }
                                            }
                                        }
                                    }
                                    if (((!(handoff_img).is_null())
                                        && (g_app.selected_vis >= 0i32))
                                        && (g_app.selected_vis < g_app.vis_count))
                                        && (_wcsicmp(
                                            std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset(
                                                    (*(g_app.vis_indices)
                                                        .offset((g_app.selected_vis) as isize))
                                                        as isize
                                                ))
                                                .file_path
                                            )
                                                as *mut u16,
                                            std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                        ) == 0i32)
                                    {
                                        install_handoff_preview(
                                            handoff_img,
                                            std::ptr::addr_of_mut!(handoff_path) as *mut u16,
                                            g_app.selected_vis,
                                        );
                                        handoff_img = std::ptr::null_mut::<XImage>();
                                    } else {
                                        if g_app.selected_vis >= 0i32 {
                                            load_preview_for_vis_index(g_app.selected_vis, 0i32);
                                        }
                                    }
                                    ximg_free(handoff_img);
                                    update_status_bar();
                                } else {
                                    let mut dummy: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    ximg_free(xui_fullscreen_take_last_image(
                                        std::ptr::addr_of_mut!(dummy) as *mut u16,
                                        260u64,
                                    ));
                                    if quit_req {
                                        if IsWindowVisible(hwnd) != 0 {
                                            save_window_placement(hwnd);
                                        }
                                        DestroyWindow(hwnd);
                                        return 0i64;
                                    }
                                }
                            } else {
                                free((files) as *mut c_void);
                            }
                            break 'switch9;
                        }
                        1402 => {
                            xui_canvas_toggle_fit_actual(g_app.preview_canvas);
                            break 'switch9;
                        }
                        1414 => {
                            xui_canvas_actual_size(g_app.preview_canvas);
                            break 'switch9;
                        }
                        1415 => {
                            xui_canvas_fit(g_app.preview_canvas);
                            break 'switch9;
                        }
                        1416 => {
                            select_next_image(1i32);
                            break 'switch9;
                        }
                        1417 => {
                            select_next_image(-1i32);
                            break 'switch9;
                        }
                        1403 => {
                            xui_canvas_zoom_step(g_app.preview_canvas, 1.25f64);
                            break 'switch9;
                        }
                        1404 => {
                            xui_canvas_zoom_step(g_app.preview_canvas, 0.8f64);
                            break 'switch9;
                        }
                        1405 => {
                            if (g_app.selected_vis >= 0i32) && (g_app.frame_cnt > 1i32) {
                                load_preview_for_vis_index(
                                    g_app.selected_vis,
                                    g_app.frame_idx - 1i32,
                                );
                            }
                            break 'switch9;
                        }
                        1406 => {
                            if (g_app.selected_vis >= 0i32) && (g_app.frame_cnt > 1i32) {
                                load_preview_for_vis_index(
                                    g_app.selected_vis,
                                    g_app.frame_idx + 1i32,
                                );
                            }
                            break 'switch9;
                        }
                        1407 => {
                            g_settings.show_folders = !g_settings.show_folders;
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            sync_theme_ui();
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                            );
                            break 'switch9;
                        }
                        1408 => {
                            g_settings.dual_monitor_preview = !g_settings.dual_monitor_preview;
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            if g_settings.dual_monitor_preview {
                                let mut sec: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                                EnumDisplayMonitors(
                                    std::ptr::null_mut::<HDC__>(),
                                    std::ptr::null_mut::<tagRECT>(),
                                    (enum_secondary_mon) as *mut c_void,
                                    (std::ptr::addr_of_mut!(sec)) as i64,
                                );
                                if sec.right > sec.left {
                                    g_app.mirror_fs = xui_fullscreen_open_mirror(
                                        hwnd,
                                        std::ptr::addr_of_mut!(sec),
                                    );
                                    if g_app.session.source_path[0] != 0 {
                                        xui_fullscreen_mirror_show(
                                            g_app.mirror_fs,
                                            std::ptr::addr_of_mut!(g_app.session.source_path)
                                                as *mut u16,
                                        );
                                    }
                                } else {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Only one monitor detected.") as *mut u16),
                                        (windows_sys::w!("Dual Monitor") as *mut u16),
                                        (0i32 | 64i32) as u32,
                                    );
                                    g_settings.dual_monitor_preview = false;
                                }
                            } else {
                                if !(g_app.mirror_fs).is_null() {
                                    DestroyWindow(g_app.mirror_fs);
                                    g_app.mirror_fs = std::ptr::null_mut::<HWND__>();
                                }
                            }
                            sync_theme_ui();
                            break 'switch9;
                        }
                        1409 => {
                            xtheme_set_mode(THEME_SYSTEM);
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            sync_theme_ui();
                            break 'switch9;
                        }
                        1410 => {
                            xtheme_set_mode(THEME_LIGHT);
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            sync_theme_ui();
                            break 'switch9;
                        }
                        1411 => {
                            xtheme_set_mode(THEME_DARK);
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            sync_theme_ui();
                            break 'switch9;
                        }
                        2013 => {
                            let next: i32 = if g_settings.theme_mode == THEME_SYSTEM {
                                THEME_LIGHT
                            } else {
                                if g_settings.theme_mode == THEME_LIGHT {
                                    THEME_DARK
                                } else {
                                    THEME_SYSTEM
                                }
                            };
                            xtheme_set_mode(next);
                            xsettings_save(
                                std::ptr::addr_of_mut!(g_settings),
                                std::ptr::null_mut::<u16>(),
                            );
                            sync_theme_ui();
                            break 'switch9;
                        }
                        1413 => {
                            if !xdb_begin() {
                                xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Could not save tags or ratings.")
                                        as *mut u16),
                                    (windows_sys::w!("xImage") as *mut u16),
                                    (0i32 | 48i32) as u32,
                                );
                                break 'switch9;
                            }
                            {
                                let mut i: i32 = 0i32;
                                while i < g_app.vis_count {
                                    {
                                        if *(g_app.selected_flags).offset((i) as isize) {
                                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset(
                                                    (*(g_app.vis_indices).offset((i) as isize))
                                                        as isize
                                                ))
                                            ));
                                            if !(*it).is_folder {
                                                (*it).is_tagged = !(*it).is_tagged;
                                                xdb_update(
                                                    std::ptr::addr_of_mut!((*it).file_path)
                                                        as *mut u16,
                                                    (*it).is_tagged,
                                                    0i32,
                                                    0i32,
                                                    XDB_TAG,
                                                );
                                            }
                                        }
                                    }
                                    i += 1;
                                }
                            }
                            if !xdb_end() {
                                xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Could not save tags or ratings.")
                                        as *mut u16),
                                    (windows_sys::w!("xImage") as *mut u16),
                                    (0i32 | 48i32) as u32,
                                );
                            }
                            InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 0i32);
                            break 'switch9;
                        }
                        1420 | 1421 | 1422 | 1423 | 1424 | 1425 => {
                            let rating: i32 = id - 1420i32;
                            if !xdb_begin() {
                                xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Could not save tags or ratings.")
                                        as *mut u16),
                                    (windows_sys::w!("xImage") as *mut u16),
                                    (0i32 | 48i32) as u32,
                                );
                                break 'switch9;
                            }
                            {
                                let mut i: i32 = 0i32;
                                while i < g_app.vis_count {
                                    {
                                        if *(g_app.selected_flags).offset((i) as isize) {
                                            let it: *mut XBrowserItem = (std::ptr::addr_of_mut!(
                                                (*(g_app.all_items).offset(
                                                    (*(g_app.vis_indices).offset((i) as isize))
                                                        as isize
                                                ))
                                            ));
                                            if !(*it).is_folder {
                                                (*it).rating = rating;
                                                xdb_update(
                                                    std::ptr::addr_of_mut!((*it).file_path)
                                                        as *mut u16,
                                                    false,
                                                    rating,
                                                    0i32,
                                                    XDB_RATING,
                                                );
                                            }
                                        }
                                    }
                                    i += 1;
                                }
                            }
                            if !xdb_end() {
                                xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Could not save tags or ratings.")
                                        as *mut u16),
                                    (windows_sys::w!("xImage") as *mut u16),
                                    (0i32 | 48i32) as u32,
                                );
                            }
                            InvalidateRect(g_app.thumb_grid, std::ptr::null_mut::<tagRECT>(), 0i32);
                            break 'switch9;
                        }
                        2004 | 1501 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let mut cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            if cnt < 2i32 {
                                free((files) as *mut c_void);
                                cnt = collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            }
                            if cnt >= 2i32 {
                                xui_dlg_compare(hwnd, files, if cnt > 4i32 { 4i32 } else { cnt });
                            } else {
                                xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Select 2 to 4 images to compare.")
                                        as *mut u16),
                                    (windows_sys::w!("Compare") as *mut u16),
                                    (0i32 | 64i32) as u32,
                                );
                            }
                            free((files) as *mut c_void);
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                            );
                            break 'switch9;
                        }
                        2005 | 1502 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let mut cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), false);
                            if cnt < 2i32 {
                                free((files) as *mut c_void);
                                cnt = collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            }
                            if cnt > 0i32 {
                                xui_dlg_slideshow(hwnd, files, cnt);
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        2010 | 1503 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            xui_dlg_batch(
                                hwnd,
                                files,
                                cnt,
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                            );
                            free((files) as *mut c_void);
                            navigate_to_folder(
                                std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                std::ptr::null_mut::<u16>(),
                            );
                            break 'switch9;
                        }
                        1504 => {
                            ShowWindow(hwnd, 6i32);
                            Sleep(300u32);
                            {
                                let c: *mut XImage = xcapture_primary_screen();
                                ShowWindow(hwnd, 9i32);
                                save_captured_and_select(c);
                            }
                            break 'switch9;
                        }
                        1505 => {
                            ShowWindow(hwnd, 6i32);
                            Sleep(300u32);
                            {
                                let c: *mut XImage = xcapture_all_monitors();
                                ShowWindow(hwnd, 9i32);
                                save_captured_and_select(c);
                            }
                            break 'switch9;
                        }
                        1506 => {
                            ShowWindow(hwnd, 6i32);
                            Sleep(3000u32);
                            {
                                let c: *mut XImage = xcapture_active_window();
                                ShowWindow(hwnd, 9i32);
                                save_captured_and_select(c);
                            }
                            break 'switch9;
                        }
                        2011 | 1507 | 1508 => {
                            ShowWindow(hwnd, 6i32);
                            Sleep(300u32);
                            let full: *mut XImage = xcapture_all_monitors();
                            let cropped: *mut XImage =
                                xui_dlg_capture_overlay(hwnd, full, id == 1508i32);
                            ximg_free(full);
                            ShowWindow(hwnd, 9i32);
                            save_captured_and_select(cropped);
                            break 'switch9;
                        }
                        1601 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            if cnt > 0i32 {
                                xui_dlg_contact_sheet(
                                    hwnd,
                                    files,
                                    cnt,
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                );
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        1602 => {
                            let mut files: *mut *mut u16 = std::ptr::null_mut::<*mut u16>();
                            let cnt: i32 =
                                collect_selected_files(std::ptr::addr_of_mut!(files), true);
                            if cnt > 0i32 {
                                xui_dlg_montage(
                                    hwnd,
                                    files,
                                    cnt,
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                );
                            }
                            free((files) as *mut c_void);
                            break 'switch9;
                        }
                        1603 => {
                            if g_app.session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                    0i32,
                                );
                            }
                            break 'switch9;
                        }
                        1604 => {
                            if g_app.session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                    1i32,
                                );
                            }
                            break 'switch9;
                        }
                        1605 => {
                            if g_app.session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!(g_app.session.source_path) as *mut u16,
                                    2i32,
                                );
                            }
                            break 'switch9;
                        }
                        1701 => {
                            if g_settings.fav_count < 16i32 {
                                wcscpy_s(
                                    std::ptr::addr_of_mut!(
                                        g_settings.favorites[({
                                            let place =
                                                std::ptr::addr_of_mut!(g_settings.fav_count);
                                            let prev = *place;
                                            *place = prev + 1i32;
                                            prev
                                        })
                                            as usize]
                                    ) as *mut u16,
                                    260u64,
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                );
                                xsettings_save(
                                    std::ptr::addr_of_mut!(g_settings),
                                    std::ptr::null_mut::<u16>(),
                                );
                                refresh_favorites_menu();
                            }
                            break 'switch9;
                        }
                        2014 | 1801 => {
                            if xui_dlg_settings(hwnd) {
                                sync_theme_ui();
                                navigate_to_folder(
                                    std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                                    std::ptr::null_mut::<u16>(),
                                );
                                maybe_start_auto_update_check(hwnd, false);
                            }
                            break 'switch9;
                        }
                        1802 => {
                            let mut rel: XUpdateRelease =
                                unsafe { std::mem::zeroed::<XUpdateRelease>() };
                            if xupdate_check_github(
                                std::ptr::addr_of_mut!(g_settings.github_owner) as *mut u16,
                                std::ptr::addr_of_mut!(g_settings.github_repo) as *mut u16,
                                std::ptr::addr_of_mut!(rel),
                            ) {
                                g_app.has_deferred_update = false;
                                KillTimer(hwnd, 90u64);
                                handle_update_prompt(hwnd, std::ptr::addr_of_mut!(rel), true);
                            } else {
                                xui_msgbox(hwnd,(windows_sys::w!("No published GitHub releases found yet (or repository is private without XIMAGE_GITHUB_TOKEN).") as *mut u16),(windows_sys::w!("Check for Updates") as *mut u16),((0i32 | 64i32)) as u32);
                            }
                            break 'switch9;
                        }
                        1803 => {
                            xdb_clear_thumb_cache();
                            xui_msgbox(
                                hwnd,
                                (windows_sys::w!("Thumbnail cache cleared.") as *mut u16),
                                (windows_sys::w!("xImage") as *mut u16),
                                (0i32 | 64i32) as u32,
                            );
                            break 'switch9;
                        }
                        1804 => {
                            let about = format!("xImage v{}\n\nImage browser, full-screen viewer, editor, batch converter and slideshow studio for Windows. Written in Rust and inspired by FastStone Image Viewer.\n\n- Light, Dark and Follow System themes\n- GitHub release updates\n- Native x64 and ARM64 support\0",env!("CARGO_PKG_VERSION"));
                            let mut text: Vec<u16> = about.encode_utf16().collect();
                            xui_msgbox(
                                hwnd,
                                text.as_mut_ptr(),
                                windows_sys::w!("About xImage") as *mut u16,
                                64,
                            );
                            break 'switch9;
                        }
                        _ => {}
                    }
                }
                return 0i64;
            }
            2 => {
                KillTimer(hwnd, 89u64);
                KillTimer(hwnd, 90u64);
                g_app.has_deferred_update = false;
                InterlockedExchange(std::ptr::addr_of_mut!(g_app.thumb_stop), 1i32);
                if g_app.thumb_cs_ready {
                    EnterCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                    g_app.thumb_gen += 1;
                    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                    WakeAllConditionVariable(std::ptr::addr_of_mut!(g_app.thumb_cv));
                }
                {
                    let mut i: i32 = 0i32;
                    while i < g_app.thumb_worker_count {
                        {
                            if !(g_app.thumb_threads[i as usize]).is_null() {
                                WaitForSingleObject(g_app.thumb_threads[i as usize], 4294967295u32);
                                CloseHandle(g_app.thumb_threads[i as usize]);
                                g_app.thumb_threads[i as usize] = std::ptr::null_mut::<c_void>();
                            }
                        }
                        i += 1;
                    }
                }
                g_app.thumb_worker_count = 0i32;
                thumb_drain_retired_ui();
                if g_app.thumb_cs_ready {
                    DeleteCriticalSection(std::ptr::addr_of_mut!(g_app.thumb_cs));
                    g_app.thumb_cs_ready = false;
                }
                if g_app.prev_cs_ready {
                    EnterCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                    g_app.prev_stop = true;
                    g_app.prev_gen += 1;
                    LeaveCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                    WakeAllConditionVariable(std::ptr::addr_of_mut!(g_app.prev_cv));
                    if !(g_app.prev_thread).is_null() {
                        WaitForSingleObject(g_app.prev_thread, 4294967295u32);
                        CloseHandle(g_app.prev_thread);
                        g_app.prev_thread = std::ptr::null_mut::<c_void>();
                    }
                    PENDING_PREVIEW.lock().unwrap().take();
                    DeleteCriticalSection(std::ptr::addr_of_mut!(g_app.prev_cs));
                    g_app.prev_cs_ready = false;
                }
                if (!(g_app.thumb_grid).is_null())
                    && (((g_app.thumb_repaint_timer_active) as i32) != 0)
                {
                    KillTimer(g_app.thumb_grid, 88u64);
                    g_app.thumb_repaint_timer_active = false;
                }
                thumb_destroy_grid_gdi();
                if (!(g_app.thumb_buf_dc).is_null()) && (!(g_app.thumb_buf_old).is_null()) {
                    SelectObject(g_app.thumb_buf_dc, g_app.thumb_buf_old);
                }
                if !(g_app.thumb_buf_bm).is_null() {
                    DeleteObject((g_app.thumb_buf_bm) as *mut c_void);
                    g_app.thumb_buf_bm = std::ptr::null_mut::<HBITMAP__>();
                }
                if !(g_app.thumb_buf_dc).is_null() {
                    DeleteDC(g_app.thumb_buf_dc);
                    g_app.thumb_buf_dc = std::ptr::null_mut::<HDC__>();
                }
                if !(g_app.mirror_fs).is_null() {
                    DestroyWindow(g_app.mirror_fs);
                }
                tree_free_params(
                    g_app.tree,
                    (SendMessageW(
                        g_app.tree,
                        (4352i32 + 10i32) as u32,
                        0u64,
                        (std::ptr::null_mut::<_TREEITEM>()) as i64,
                    )) as *mut _TREEITEM,
                );
                xsession_free(std::ptr::addr_of_mut!(g_app.session));

                {
                    let mut i: i32 = 0i32;
                    while i < g_app.all_count {
                        {
                            ximg_free((*(g_app.all_items).offset((i) as isize)).thumb);
                        }
                        i += 1;
                    }
                }
                free((g_app.all_items) as *mut c_void);
                free((g_app.vis_indices) as *mut c_void);
                free((g_app.selected_flags) as *mut c_void);
                PostQuitMessage(0i32);
                return 0i64;
            }
            _ => {}
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn handle_global_keydown(hwnd: *mut HWND__, vk: u64, lp: i64) -> bool {
    let foc: *mut HWND__ = GetFocus();
    let is_repeat: bool = (lp & ((1i32 << 30i32) as i64)) != 0i64;
    let ctrl: bool = (((GetKeyState(17i32)) as i32) & 32768i32) != 0i32;
    let shift: bool = (((GetKeyState(16i32)) as i32) & 32768i32) != 0i32;
    let alt: bool = (((GetKeyState(18i32)) as i32) & 32768i32) != 0i32;
    if (foc == g_app.addr_edit) || (foc == g_app.filter_edit) {
        if (foc == g_app.addr_edit) && (vk == 13u64) {
            SendMessageW(hwnd, 273u32, IDC_ADDR_GO as u64, 0i64);
            return true;
        }
        if (((vk == 27u64) && (!ctrl)) && (!shift)) && (!alt) {
            if is_repeat {
                return true;
            }
            if foc == g_app.addr_edit {
                let mut cur_txt: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                GetWindowTextW(
                    g_app.addr_edit,
                    std::ptr::addr_of_mut!(cur_txt) as *mut u16,
                    260i32,
                );
                if (((g_app.current_folder[0]) as i32) != 0)
                    && (_wcsicmp(
                        std::ptr::addr_of_mut!(cur_txt) as *mut u16,
                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                    ) != 0i32)
                {
                    SetWindowTextW(
                        g_app.addr_edit,
                        std::ptr::addr_of_mut!(g_app.current_folder) as *mut u16,
                    );
                    if !(g_app.thumb_grid).is_null() {
                        SetFocus(g_app.thumb_grid);
                    }
                    return true;
                }
            } else {
                if (foc == g_app.filter_edit) && (GetWindowTextLengthW(g_app.filter_edit) > 0i32) {
                    SetWindowTextW(g_app.filter_edit, (windows_sys::w!("") as *mut u16));
                    if !(g_app.thumb_grid).is_null() {
                        SetFocus(g_app.thumb_grid);
                    }
                    return true;
                }
            }
            if g_settings.esc_to_exit {
                PostMessageW(hwnd, 16u32, 0u64, 0i64);
                return true;
            }
        }
        return false;
    }
    if ((ctrl as i32) != 0) && (vk == 90u64) {
        SendMessageW(hwnd, 273u32, 1101u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 89u64) {
        SendMessageW(hwnd, 273u32, 1102u64, 0i64);
        return true;
    }
    if (((ctrl as i32) != 0) && ((shift as i32) != 0)) && (vk == 67u64) {
        SendMessageW(hwnd, 273u32, 1118u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 67u64) {
        SendMessageW(hwnd, 273u32, 1117u64, 0i64);
        return true;
    }
    if (((ctrl as i32) != 0) && ((shift as i32) != 0)) && (vk == 83u64) {
        SendMessageW(hwnd, 273u32, 1004u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 83u64) {
        SendMessageW(hwnd, 273u32, 1003u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 79u64) {
        SendMessageW(hwnd, 273u32, 1001u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 82u64) {
        SendMessageW(hwnd, 273u32, 1103u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 68u64) {
        SendMessageW(hwnd, 273u32, 1105u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 80u64) {
        SendMessageW(hwnd, 273u32, 1010u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 33u64) {
        SendMessageW(hwnd, 273u32, 1405u64, 0i64);
        return true;
    }
    if ((ctrl as i32) != 0) && (vk == 34u64) {
        SendMessageW(hwnd, 273u32, 1406u64, 0i64);
        return true;
    }
    if ctrl {
        return false;
    }
    let in_nav_ctrl: bool = (((foc == g_app.tree) || (foc == g_app.cmb_rating))
        || (foc == g_app.cmb_sort))
        || (foc == g_app.thumb_slider);
    if !in_nav_ctrl {
        if (((((((vk == 39u64) || (vk == 37u64)) || (vk == 38u64)) || (vk == 40u64))
            || (vk == 33u64))
            || (vk == 34u64))
            || (vk == 36u64))
            || (vk == 35u64)
        {
            if g_app.vis_count > 0i32 {
                if (foc == g_app.thumb_grid)
                    && ((((vk == 38u64) || (vk == 40u64)) || (vk == 33u64)) || (vk == 34u64))
                {
                    let mut cols: i32 = 1i32;
                    let mut cw: i32 = 1i32;
                    let mut ch: i32 = 1i32;
                    thumb_grid_metrics(
                        g_app.thumb_grid,
                        std::ptr::addr_of_mut!(cols),
                        std::ptr::addr_of_mut!(cw),
                        std::ptr::addr_of_mut!(ch),
                    );
                    let cur: i32 = if g_app.selected_vis >= 0i32 {
                        g_app.selected_vis
                    } else {
                        0i32
                    };
                    let delta: i32 = if vk == 40u64 {
                        cols
                    } else {
                        if vk == 38u64 {
                            -cols
                        } else {
                            if vk == 34u64 {
                                cols * 2i32
                            } else {
                                (-cols) * 2i32
                            }
                        }
                    };
                    let mut tgt: i32 = cur + delta;
                    if tgt < 0i32 {
                        tgt = if (vk == 38u64) && (cur > 0i32) {
                            cur - 1i32
                        } else {
                            0i32
                        };
                    }
                    if tgt >= g_app.vis_count {
                        tgt = if (vk == 40u64) && ((cur + 1i32) < g_app.vis_count) {
                            cur + 1i32
                        } else {
                            g_app.vis_count - 1i32
                        };
                    }
                    select_vis_index(tgt);
                } else {
                    if ((vk == 39u64) || (vk == 40u64)) || (vk == 34u64) {
                        if foc == g_app.thumb_grid {
                            select_vis_index(
                                (if g_app.selected_vis >= 0i32 {
                                    g_app.selected_vis
                                } else {
                                    -1i32
                                }) + 1i32,
                            );
                        } else {
                            select_next_image(1i32);
                        }
                    } else {
                        if ((vk == 37u64) || (vk == 38u64)) || (vk == 33u64) {
                            if foc == g_app.thumb_grid {
                                select_vis_index(
                                    (if g_app.selected_vis >= 0i32 {
                                        g_app.selected_vis
                                    } else {
                                        1i32
                                    }) - 1i32,
                                );
                            } else {
                                select_next_image(-1i32);
                            }
                        } else {
                            if vk == 36u64 {
                                select_vis_index(0i32);
                            } else {
                                if vk == 35u64 {
                                    select_vis_index(g_app.vis_count - 1i32);
                                }
                            }
                        }
                    }
                }
            }
            return true;
        }
    }
    {
        match vk {
            27 => {
                if (((!shift) && (!alt)) && (!is_repeat))
                    && (((g_settings.esc_to_exit) as i32) != 0)
                {
                    if ((foc == g_app.cmb_rating) || (foc == g_app.cmb_sort))
                        && (SendMessageW(foc, 343u32, 0u64, 0i64) != 0)
                    {
                        return false;
                    }
                    PostMessageW(hwnd, 16u32, 0u64, 0i64);
                    return true;
                }
                return false;
            }
            13 | 122 => {
                if !is_repeat {
                    SendMessageW(hwnd, 273u32, 1401u64, 0i64);
                }
                return true;
            }
            113 => {
                SendMessageW(hwnd, 273u32, 1007u64, 0i64);
                return true;
            }
            114 => {
                SendMessageW(hwnd, 273u32, 1503u64, 0i64);
                return true;
            }
            116 => {
                SendMessageW(hwnd, 273u32, 1412u64, 0i64);
                return true;
            }
            123 => {
                SendMessageW(hwnd, 273u32, 1801u64, 0i64);
                return true;
            }
            46 => {
                SendMessageW(hwnd, 273u32, 1008u64, 0i64);
                return true;
            }
            76 => {
                SendMessageW(hwnd, 273u32, 1106u64, 0i64);
                return true;
            }
            82 => {
                SendMessageW(hwnd, 273u32, 1107u64, 0i64);
                return true;
            }
            72 => {
                SendMessageW(hwnd, 273u32, 1109u64, 0i64);
                return true;
            }
            86 => {
                SendMessageW(hwnd, 273u32, 1110u64, 0i64);
                return true;
            }
            88 => {
                SendMessageW(hwnd, 273u32, 1104u64, 0i64);
                return true;
            }
            68 => {
                SendMessageW(hwnd, 273u32, 1115u64, 0i64);
                return true;
            }
            69 => {
                SendMessageW(hwnd, 273u32, 1116u64, 0i64);
                return true;
            }
            87 => {
                SendMessageW(hwnd, 273u32, 1012u64, 0i64);
                return true;
            }
            80 => {
                SendMessageW(hwnd, 273u32, 1501u64, 0i64);
                return true;
            }
            83 => {
                SendMessageW(hwnd, 273u32, 1502u64, 0i64);
                return true;
            }
            67 => {
                SendMessageW(hwnd, 273u32, 1005u64, 0i64);
                return true;
            }
            77 => {
                SendMessageW(hwnd, 273u32, 1006u64, 0i64);
                return true;
            }
            220 => {
                SendMessageW(hwnd, 273u32, 1413u64, 0i64);
                return true;
            }
            48 | 49 | 50 | 51 | 52 | 53 => {
                SendMessageW(hwnd, 273u32, 1420u64 + (vk).wrapping_sub(48u64), 0i64);
                return true;
            }
            _ => {}
        }
    }
    return false;
}

pub unsafe extern "C" fn wWinMain(
    hInst: *mut HINSTANCE__,
    hPrev: *mut HINSTANCE__,
    lpCmdLine: *mut u16,
    nCmdShow: i32,
) -> i32 {
    {
        let _ = hPrev;
    };
    CoInitializeEx(
        std::ptr::null_mut::<c_void>(),
        COINIT_APARTMENTTHREADED as u32,
    );
    let mut icc: tagINITCOMMONCONTROLSEX = tagINITCOMMONCONTROLSEX {
        dwSize: 8u32,
        dwICC: (((255i32 | 4i32) | 2i32) as u32),
    };
    InitCommonControlsEx(std::ptr::addr_of_mut!(icc));
    // g_app is initialized once, before the UI thread starts.
    g_app.hInst = hInst;
    g_app.selected_vis = -1i32;
    g_app.ring_up = -1i32;
    xsettings_load(
        std::ptr::addr_of_mut!(g_settings),
        std::ptr::null_mut::<u16>(),
    );
    if !g_settings.portable_mode {
        xsettings_installed_copy(true);
    }
    xtheme_init(g_settings.theme_mode);
    let mut cli_arg: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    {
        let mut argc: i32 = 0i32;
        let argv: *mut *mut u16 =
            CommandLineToArgvW(GetCommandLineW(), std::ptr::addr_of_mut!(argc));
        if !(argv).is_null() {
            if ((argc > 1i32) && (!(*(argv).offset((1i32) as isize)).is_null()))
                && (((*(*(argv).offset((1i32) as isize)).offset((0i32) as isize)) as i32) != 0)
            {
                normalize_folder_path(
                    *(argv).offset((1i32) as isize),
                    std::ptr::addr_of_mut!(cli_arg) as *mut u16,
                    260u64,
                );
            }
            LocalFree((argv) as *mut c_void);
        } else {
            if (!(lpCmdLine).is_null()) && (((*(lpCmdLine).offset((0i32) as isize)) as i32) != 0) {
                normalize_folder_path(
                    lpCmdLine,
                    std::ptr::addr_of_mut!(cli_arg) as *mut u16,
                    260u64,
                );
            }
        }
    }
    let mut single_mutex: *mut c_void = std::ptr::null_mut::<c_void>();
    if !g_settings.allow_dual_instances {
        single_mutex = CreateMutexW(
            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
            1i32,
            (windows_sys::w!("xImage_SingleInstance") as *mut u16),
        );
        if GetLastError() == 183u32 {
            let existing: *mut HWND__ = FindWindowW(
                (windows_sys::w!("xImageMainClass") as *mut u16),
                std::ptr::null_mut::<u16>(),
            );
            if !(existing).is_null() {
                let mut pid: u32 = 0u32;
                GetWindowThreadProcessId(existing, std::ptr::addr_of_mut!(pid));
                if pid != 0 {
                    AllowSetForegroundWindow(pid);
                }
                if cli_arg[0] != 0 {
                    let mut cds: tagCOPYDATASTRUCT =
                        unsafe { std::mem::zeroed::<tagCOPYDATASTRUCT>() };
                    cds.dwData = 1481198919u64;
                    cds.cbData = ((wcslen(std::ptr::addr_of_mut!(cli_arg) as *mut u16) + 1u64)
                        * 2u64) as u32;
                    cds.lpData = (std::ptr::addr_of_mut!(cli_arg) as *mut u16) as *mut c_void;
                    SendMessageW(existing, 74u32, 0u64, (std::ptr::addr_of_mut!(cds)) as i64);
                } else {
                    if !(IsWindowVisible(existing) != 0) {
                        ShowWindow(existing, 1i32);
                    } else {
                        if IsIconic(existing) != 0 {
                            ShowWindow(existing, 9i32);
                        }
                    }
                    SetForegroundWindow(existing);
                }
            } else {
                xui_msgbox(
                    std::ptr::null_mut::<HWND__>(),
                    (windows_sys::w!("xImage is already running.") as *mut u16),
                    (windows_sys::w!("xImage") as *mut u16),
                    (0i32 | 64i32) as u32,
                );
            }
            if !(single_mutex).is_null() {
                CloseHandle(single_mutex);
            }
            xtheme_cleanup();
            CoUninitialize();
            return 0i32;
        }
    }
    let mut data_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    xsettings_get_data_dir(
        std::ptr::addr_of_mut!(data_dir) as *mut u16,
        260u64,
        std::ptr::null_mut::<u16>(),
    );
    xdb_init(std::ptr::addr_of_mut!(data_dir) as *mut u16);
    xui_canvas_register(hInst);
    xui_hist_register(hInst);
    let mut twc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(twc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    twc.cbSize = 80u32;
    twc.style = ((2i32 | 1i32) | 8i32) as u32;
    twc.lpfnWndProc = (thumb_grid_proc) as *mut c_void;
    twc.hInstance = hInst;
    twc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    twc.lpszClassName = (windows_sys::w!("xImageThumbGridClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(twc));
    let mut swc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(swc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    swc.cbSize = 80u32;
    swc.style = (2i32 | 1i32) as u32;
    swc.lpfnWndProc = (status_bar_proc) as *mut c_void;
    swc.hInstance = hInst;
    swc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    swc.lpszClassName = (windows_sys::w!("xImageStatusBarClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(swc));
    let hIconBig: *mut HICON__ = (LoadImageW(
        hInst,
        (101u64) as *mut u16,
        1u32,
        GetSystemMetrics(11i32),
        GetSystemMetrics(12i32),
        0u32,
    )) as *mut HICON__;
    let hIconSm: *mut HICON__ = (LoadImageW(
        hInst,
        (101u64) as *mut u16,
        1u32,
        GetSystemMetrics(49i32),
        GetSystemMetrics(50i32),
        0u32,
    )) as *mut HICON__;
    let mut mwc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(mwc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    mwc.cbSize = 80u32;
    mwc.style = 0u32;
    mwc.lpfnWndProc = (main_wndproc) as *mut c_void;
    mwc.hInstance = hInst;
    mwc.hIcon = hIconBig;
    mwc.hIconSm = hIconSm;
    mwc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    mwc.lpszMenuName = (100u64) as *mut u16;
    mwc.lpszClassName = (windows_sys::w!("xImageMainClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(mwc));
    let mut wx: i32 = 2147483648u32 as i32;
    let mut wy: i32 = 2147483648u32 as i32;
    let mut ww: i32 = 1340i32;
    let mut wh: i32 = 840i32;
    let mut show_cmd: i32 = nCmdShow;
    if ((((g_settings.has_win_placement) as i32) != 0) && (g_settings.win_w >= 480i32))
        && (g_settings.win_h >= 360i32)
    {
        ww = g_settings.win_w;
        wh = g_settings.win_h;
        let mut saved_rc: tagRECT = tagRECT {
            left: g_settings.win_x,
            top: g_settings.win_y,
            right: (g_settings.win_x + ww),
            bottom: (g_settings.win_y + wh),
        };
        if MonitorFromRect(std::ptr::addr_of_mut!(saved_rc), 0u32)
            != std::ptr::null_mut::<HMONITOR__>()
        {
            wx = g_settings.win_x;
            wy = g_settings.win_y;
        }
        if g_settings.win_maximized {
            show_cmd = 3i32;
        }
    }
    let hwnd: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("xImageMainClass") as *mut u16),
        (windows_sys::w!("xImage") as *mut u16),
        ((((((0i32 | 12582912i32) | 524288i32) | 262144i32) | 131072i32) | 65536i32) | 33554432i32)
            as u32,
        wx,
        wy,
        ww,
        wh,
        std::ptr::null_mut::<HWND__>(),
        std::ptr::null_mut::<HMENU__>(),
        hInst,
        std::ptr::null_mut::<c_void>(),
    );
    g_app.pending_show_cmd = show_cmd;
    let mut start_folder: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut start_file: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    normalize_folder_path(
        std::ptr::addr_of_mut!(g_settings.last_folder) as *mut u16,
        std::ptr::addr_of_mut!(start_folder) as *mut u16,
        260u64,
    );
    if cli_arg[0] != 0 {
        let a: u32 = GetFileAttributesW(std::ptr::addr_of_mut!(cli_arg) as *mut u16);
        if a != ((-1i32) as u32) {
            if (a & 16u32) != 0 {
                wcscpy_s(
                    std::ptr::addr_of_mut!(start_folder) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(cli_arg) as *mut u16,
                );
            } else {
                wcscpy_s(
                    std::ptr::addr_of_mut!(start_file) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(cli_arg) as *mut u16,
                );
                xsettings_get_parent_dir(
                    std::ptr::addr_of_mut!(cli_arg) as *mut u16,
                    std::ptr::addr_of_mut!(start_folder) as *mut u16,
                    260u64,
                );
            }
        }
    }
    if (!(start_folder[0] != 0))
        || (GetFileAttributesW(std::ptr::addr_of_mut!(start_folder) as *mut u16)
            == ((-1i32) as u32))
    {
        if (SHGetFolderPathW(
            std::ptr::null_mut::<HWND__>(),
            39i32,
            std::ptr::null_mut::<c_void>(),
            0u32,
            std::ptr::addr_of_mut!(start_folder) as *mut u16,
        ) < 0i32)
            || (GetFileAttributesW(std::ptr::addr_of_mut!(start_folder) as *mut u16)
                == ((-1i32) as u32))
        {
            if SHGetFolderPathW(
                std::ptr::null_mut::<HWND__>(),
                40i32,
                std::ptr::null_mut::<c_void>(),
                0u32,
                std::ptr::addr_of_mut!(start_folder) as *mut u16,
            ) < 0i32
            {
                wcscpy_s(
                    std::ptr::addr_of_mut!(start_folder) as *mut u16,
                    260u64,
                    (windows_sys::w!("C:\\") as *mut u16),
                );
            }
        }
    }
    if start_file[0] != 0 {
        wcscpy_s(
            std::ptr::addr_of_mut!(g_app.pending_open_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(start_file) as *mut u16,
        );
        PostMessageW(hwnd, (32768i32 + 17i32) as u32, 0u64, 0i64);
    } else {
        ShowWindow(hwnd, show_cmd);
        UpdateWindow(hwnd);
        navigate_to_folder(
            std::ptr::addr_of_mut!(start_folder) as *mut u16,
            std::ptr::null_mut::<u16>(),
        );
    }
    maybe_start_auto_update_check(hwnd, true);
    let mut msg: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
    while GetMessageW(
        std::ptr::addr_of_mut!(msg),
        std::ptr::null_mut::<HWND__>(),
        0u32,
        0u32,
    ) != 0
    {
        if (msg.message == 256u32) && ((msg.hwnd == hwnd) || (IsChild(hwnd, msg.hwnd) != 0)) {
            if handle_global_keydown(hwnd, msg.wParam, msg.lParam) {
                continue;
            }
        }
        TranslateMessage(std::ptr::addr_of_mut!(msg));
        DispatchMessageW(std::ptr::addr_of_mut!(msg));
    }
    if IsWindow(hwnd) != 0 {
        DestroyWindow(hwnd);
    }
    xtheme_cleanup();
    xdb_shutdown();
    if !(single_mutex).is_null() {
        CloseHandle(single_mutex);
    }
    CoUninitialize();
    return (msg.wParam) as i32;
}

// Only the UI thread may inspect the active session.
unsafe fn app_image() -> *mut XImage {
    (&*std::ptr::addr_of!(g_app.session)).current_ptr()
}
