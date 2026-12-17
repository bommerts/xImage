use super::*;
pub static mut g_active_fs: *mut HWND__ = std::ptr::null_mut::<HWND__>();

pub static mut g_last_fs_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };

pub static mut g_fs_folder_modified: bool = false;

thread_local! {static LAST_IMAGE:std::cell::RefCell<Option<Arc<XImage>>>=const{std::cell::RefCell::new(None)};}

pub static mut g_last_fs_img_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };

pub unsafe extern "C" fn fs_confirm(hwnd: *mut HWND__, st: *mut FsState) -> bool {
    if ((st).is_null()) || (!(*st).session.is_dirty) {
        return true;
    }
    if !xui_confirm_edits(hwnd, (std::ptr::addr_of_mut!((*st).session))) {
        return false;
    }
    if !(*st).session.is_dirty {
        g_fs_folder_modified = true;
    }
    return true;
}

pub unsafe extern "C" fn xui_fullscreen_confirm_edits() -> bool {
    let hwnd: *mut HWND__ = xui_fullscreen_get_active();
    return ((hwnd).is_null())
        || (((fs_confirm(hwnd, (GetWindowLongPtrW(hwnd, -21i32)) as *mut FsState)) as i32) != 0);
}

pub unsafe extern "C" fn xui_fullscreen_close_active() {
    if (!(g_active_fs).is_null()) && (IsWindow(g_active_fs) != 0) {
        SendMessageW(g_active_fs, 16u32, 0u64, 0i64);
    }
}

pub unsafe extern "C" fn xui_fullscreen_get_active() -> *mut HWND__ {
    return if (!(g_active_fs).is_null()) && (IsWindow(g_active_fs) != 0) {
        g_active_fs
    } else {
        std::ptr::null_mut::<HWND__>()
    };
}

pub unsafe extern "C" fn xui_fullscreen_get_last_path(out: *mut u16, cap: u64) {
    if ((out).is_null()) || (cap == 0u64) {
        return;
    }
    wcscpy_s(out, cap, std::ptr::addr_of_mut!(g_last_fs_path) as *mut u16);
}

pub unsafe extern "C" fn xui_fullscreen_was_modified() -> bool {
    return g_fs_folder_modified;
}

pub unsafe extern "C" fn xui_fullscreen_take_last_image(
    out_path: *mut u16,
    cap: u64,
) -> *mut XImage {
    let im = image_handle(
        LAST_IMAGE
            .take()
            .and_then(|image| match Arc::try_unwrap(image) {
                Ok(owned) => Some(owned),
                Err(shared) => shared.duplicate(),
            }),
    );
    if (!(out_path).is_null()) && (cap > 0u64) {
        wcscpy_s(
            out_path,
            cap,
            if !(im).is_null() {
                std::ptr::addr_of_mut!(g_last_fs_img_path) as *mut u16
            } else {
                (windows_sys::w!("") as *mut u16)
            },
        );
    }
    g_last_fs_img_path[0] = 0u16;
    return im;
}

pub unsafe extern "C" fn fs_is_multiframe_ext(path: *mut u16) -> bool {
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

pub unsafe extern "C" fn fs_wrap_index(count: i32, idx: i32) -> i32 {
    if count <= 0i32 {
        return -1i32;
    }
    if idx < 0i32 {
        return if ((g_settings.wrap_navigation) as i32) != 0 {
            count - 1i32
        } else {
            -1i32
        };
    }
    if idx >= count {
        return if ((g_settings.wrap_navigation) as i32) != 0 {
            0i32
        } else {
            -1i32
        };
    }
    return idx;
}

pub unsafe extern "C" fn fs_prefetch_invalidate(st: *mut FsState) {
    if ((st).is_null()) || (!(*st).pf_ready) {
        return;
    }
    EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
    (*st).pf_gen += 1;
    {
        let mut i: i32 = 0i32;
        while i < 2i32 {
            {
                (*st).pf_slots[i as usize].img = None;
                (*st).pf_slots[i as usize].idx = -1i32;
            }
            i += 1;
        }
    }
    LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
}

pub unsafe extern "C" fn fs_prefetch_take(st: *mut FsState, idx: i32) -> *mut XImage {
    if ((st).is_null()) || (!(*st).pf_ready) {
        return std::ptr::null_mut::<XImage>();
    }
    let mut found: *mut XImage = std::ptr::null_mut::<XImage>();
    EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
    {
        let mut i: i32 = 0i32;
        'repeat1: while i < 2i32 {
            {
                if ((*st).pf_slots[i as usize].idx == idx)
                    && ((*st).pf_slots[i as usize].img.is_some())
                {
                    found = (*st).pf_slots[i as usize]
                        .img
                        .take()
                        .map_or(std::ptr::null_mut(), Box::into_raw);
                    (*st).pf_slots[i as usize].idx = -1i32;
                    break 'repeat1;
                }
            }
            i += 1;
        }
    }
    LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
    return found;
}

pub unsafe extern "C" fn fs_prefetch_thread_fn(param: *mut c_void) -> u32 {
    let st: *mut FsState = (param) as *mut FsState;
    CoInitializeEx(std::ptr::null_mut::<c_void>(), COINIT_MULTITHREADED as u32);
    {
        'repeat1: loop {
            {
                let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut target: i32 = -1i32;
                let mut gen_: i32 = 0i32;
                let mut auto_rot: bool = true;
                EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                while !(*st).pf_stop {
                    if ((*st).count <= 1i32) || (((*st).paths).is_null()) {
                        SleepConditionVariableCS(
                            (std::ptr::addr_of_mut!((*st).pf_cv)),
                            (std::ptr::addr_of_mut!((*st).pf_cs)),
                            4294967295u32,
                        );
                        continue;
                    }
                    let mut want: [i32; 2] = unsafe { std::mem::zeroed::<[i32; 2]>() };
                    let dir: i32 = if (*st).pf_dir >= 0i32 { 1i32 } else { -1i32 };
                    want[0] = fs_wrap_index((*st).count, (*st).pf_center_idx + dir);
                    want[1] = fs_wrap_index((*st).count, (*st).pf_center_idx - dir);
                    {
                        let mut s: i32 = 0i32;
                        while s < 2i32 {
                            {
                                if (((*st).pf_slots[s as usize].idx >= 0i32)
                                    && ((*st).pf_slots[s as usize].idx != want[0]))
                                    && ((*st).pf_slots[s as usize].idx != want[1])
                                {
                                    (*st).pf_slots[s as usize].img = None;
                                    (*st).pf_slots[s as usize].idx = -1i32;
                                }
                            }
                            s += 1;
                        }
                    }
                    target = -1i32;
                    {
                        let mut k: i32 = 0i32;
                        'repeat3: while k < 2i32 {
                            'step3: {
                                let cand: i32 = want[k as usize];
                                if ((cand < 0i32) || (cand == (*st).pf_center_idx))
                                    || (cand >= (*st).count)
                                {
                                    break 'step3;
                                }
                                let mut have: bool = false;
                                {
                                    let mut s: i32 = 0i32;
                                    'repeat4: while s < 2i32 {
                                        {
                                            if (*st).pf_slots[s as usize].idx == cand {
                                                have = true;
                                                break 'repeat4;
                                            }
                                        }
                                        s += 1;
                                    }
                                }
                                if !have {
                                    target = cand;
                                    break 'repeat3;
                                }
                            }
                            k += 1;
                        }
                    }
                    if target >= 0i32 {
                        wcscpy_s(
                            std::ptr::addr_of_mut!(path) as *mut u16,
                            260u64,
                            *((*st).paths).offset((target) as isize),
                        );
                        gen_ = (*st).pf_gen;
                        auto_rot = g_settings.auto_rotate_exif;
                        break;
                    }
                    SleepConditionVariableCS(
                        (std::ptr::addr_of_mut!((*st).pf_cv)),
                        (std::ptr::addr_of_mut!((*st).pf_cs)),
                        4294967295u32,
                    );
                }
                let stopping: bool = (*st).pf_stop;
                LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                if stopping {
                    break 'repeat1;
                }
                if (target >= 0i32) && (((path[0]) as i32) != 0) {
                    let im: *mut XImage =
                        ximg_load(std::ptr::addr_of_mut!(path) as *mut u16, 0i32, auto_rot);
                    let mut stored: bool = false;
                    EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                    if (!(*st).pf_stop) && (gen_ == (*st).pf_gen) {
                        let mut slot: i32 = -1i32;
                        {
                            let mut s: i32 = 0i32;
                            'repeat5: while s < 2i32 {
                                {
                                    if (*st).pf_slots[s as usize].idx < 0i32 {
                                        slot = s;
                                        break 'repeat5;
                                    }
                                }
                                s += 1;
                            }
                        }
                        if slot < 0i32 {
                            slot = 1i32;
                        }
                        (*st).pf_slots[slot as usize].idx = target;
                        (*st).pf_slots[slot as usize].img =
                            (!im.is_null()).then(|| Box::from_raw(im));
                        stored = true;
                    }
                    LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                    if !stored {
                        ximg_free(im);
                    }
                }
            }
        }
    }
    CoUninitialize();
    return 0u32;
}

pub unsafe extern "C" fn fs_sync_right_panel(st: *mut FsState) {
    if (((st).is_null()) || ((((*st).is_mirror) as i32) != 0)) || (!(*st).right_vis) {
        return;
    }
    if (!(*st).right_dirty) && ((*st).right_loaded_idx == (*st).idx) {
        return;
    }
    (*st).right_loaded_idx = (*st).idx;
    (*st).right_dirty = false;
    if (!((*st).right_hist).is_null()) && (!((*st).session.current_ptr()).is_null()) {
        let mut hist: XHistogram = unsafe { std::mem::zeroed::<XHistogram>() };
        xedit_compute_histogram((*st).session.current_ptr(), std::ptr::addr_of_mut!(hist));
        xui_hist_set_data((*st).right_hist, std::ptr::addr_of_mut!(hist));
    }
    if ((!((*st).right_exif).is_null()) && ((*st).idx >= 0i32)) && ((*st).idx < (*st).count) {
        let path: *mut u16 = *((*st).paths).offset(((*st).idx) as isize);
        let mut m: XMetadata = unsafe { std::mem::zeroed::<XMetadata>() };
        xmeta_read(path, std::ptr::addr_of_mut!(m));
        if !((*st).session.current_ptr()).is_null() {
            m.width = (*(*st).session.current_ptr()).width;
            m.height = (*(*st).session.current_ptr()).height;
        }
        let mut tagged: bool = false;
        let mut rating: i32 = 0i32;
        xdb_get_meta(
            path,
            std::ptr::addr_of_mut!(tagged),
            std::ptr::addr_of_mut!(rating),
            std::ptr::null_mut::<i32>(),
        );
        let mut info: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
        _snwprintf_s(std::ptr::addr_of_mut!(info) as *mut u16,1024u64,((-1i32)) as u64,(windows_sys::w!("File: %s\r\nSize: %dx%d (%s)\r\nBytes: %lld\r\nCamera: %s %s\r\nDate: %s\r\nExp: %s  %s  ISO %s\r\nTag: %s  Rating: %d/5") as *mut u16),PathFindFileNameW(path),m.width,m.height,std::ptr::addr_of_mut!(m.format) as *mut u16,m.file_size,std::ptr::addr_of_mut!(m.camera_make) as *mut u16,std::ptr::addr_of_mut!(m.camera_model) as *mut u16,std::ptr::addr_of_mut!(m.date_taken) as *mut u16,std::ptr::addr_of_mut!(m.exposure) as *mut u16,std::ptr::addr_of_mut!(m.fnumber) as *mut u16,std::ptr::addr_of_mut!(m.iso) as *mut u16,if (tagged as i32) != 0 { (windows_sys::w!("Yes") as *mut u16) } else { (windows_sys::w!("No") as *mut u16) },rating);
        SetWindowTextW((*st).right_exif, std::ptr::addr_of_mut!(info) as *mut u16);
        if !((*st).right_comment).is_null() {
            let mut wcom: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
            MultiByteToWideChar(
                65001u32,
                0u32,
                std::ptr::addr_of_mut!(m.jpeg_comment) as *mut i8,
                -1i32,
                std::ptr::addr_of_mut!(wcom) as *mut u16,
                1024i32,
            );
            SetWindowTextW(
                (*st).right_comment,
                std::ptr::addr_of_mut!(wcom) as *mut u16,
            );
            EnableWindow((*st).right_comment, (xmeta_is_jpeg(path)) as i32);
        }
    }
}

pub unsafe extern "C" fn fs_ensure_top_list(st: *mut FsState) {
    if (((st).is_null()) || (((*st).top_list).is_null()))
        || ((((*st).top_list_populated) as i32) != 0)
    {
        return;
    }
    (*st).top_list_populated = true;
    SendMessageW((*st).top_list, 11u32, 0u64, 0i64);
    SendMessageW(
        (*st).top_list,
        424u32,
        ((*st).count) as u64,
        ((*st).count * 64i32) as i64,
    );
    {
        let mut i: i32 = 0i32;
        while i < (*st).count {
            {
                SendMessageW(
                    (*st).top_list,
                    384u32,
                    0u64,
                    (PathFindFileNameW(*((*st).paths).offset((i) as isize))) as i64,
                );
            }
            i += 1;
        }
    }
    SendMessageW((*st).top_list, 390u32, ((*st).idx) as u64, 0i64);
    SendMessageW((*st).top_list, 11u32, 1u64, 0i64);
}

pub unsafe extern "C" fn fs_refresh_view(hwnd: *mut HWND__, st: *mut FsState) {
    {
        let _ = hwnd;
    };
    if ((*st).session.current_ptr()).is_null() {
        return;
    }
    xui_canvas_set_shared((*st).canvas, (*st).session.current.clone(), true);
    (*st).right_dirty = true;
    if (*st).right_vis {
        fs_sync_right_panel(st);
    }
    if (!((*st).hud_label).is_null()) && (((g_settings.fs_show_filename) as i32) != 0) {
        let mut buf: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
        let fn_: *mut u16 =
            PathFindFileNameW(std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16);
        let key_hint: *mut u16 = if ((g_settings.esc_to_exit) as i32) != 0 {
            (windows_sys::w!("Enter: Browser  |  Esc: Exit App") as *mut u16)
        } else {
            (windows_sys::w!("Enter/Esc: Browser") as *mut u16)
        };
        _snwprintf_s(std::ptr::addr_of_mut!(buf) as *mut u16,512u64,((-1i32)) as u64,(windows_sys::w!("[%d/%d] %s%s  (%dx%d)  |  Arrows: Prev/Next  |  Screen edges: Fly-Out Panels  |  %s") as *mut u16),(*st).idx + 1i32,if (*st).count > 0i32 { (*st).count } else { 1i32 },fn_,if (((*st).session.is_dirty) as i32) != 0 { (windows_sys::w!("*") as *mut u16) } else { (windows_sys::w!("") as *mut u16) },(*(*st).session.current_ptr()).width,(*(*st).session.current_ptr()).height,key_hint);
        SetWindowTextW((*st).hud_label, std::ptr::addr_of_mut!(buf) as *mut u16);
    }
    if !((*st).canvas).is_null() {
        UpdateWindow((*st).canvas);
    }
}

pub unsafe extern "C" fn fs_load_index(
    hwnd: *mut HWND__,
    st: *mut FsState,
    mut index: i32,
    mut frame: i32,
) {
    if (*st).count <= 0i32 {
        return;
    }
    if !fs_confirm(hwnd, st) {
        if (*st).top_list_populated {
            SendMessageW((*st).top_list, 390u32, ((*st).idx) as u64, 0i64);
        }
        return;
    }
    let prev_idx: i32 = (*st).idx;
    if index < 0i32 {
        index = if ((g_settings.wrap_navigation) as i32) != 0 {
            (*st).count - 1i32
        } else {
            0i32
        };
    }
    if index >= (*st).count {
        index = if ((g_settings.wrap_navigation) as i32) != 0 {
            0i32
        } else {
            (*st).count - 1i32
        };
    }
    (*st).nav_dir =
        if (index < prev_idx) && (!((prev_idx == ((*st).count - 1i32)) && (index == 0i32))) {
            -1i32
        } else {
            1i32
        };
    (*st).idx = index;
    let path: *mut u16 = *((*st).paths).offset(((*st).idx) as isize);
    if ((!(*st).is_mirror) && (!(path).is_null()))
        && (((*(path).offset((0i32) as isize)) as i32) != 0)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(g_last_fs_path) as *mut u16,
            260u64,
            path,
        );
    }
    (*st).frame_cnt = if ((fs_is_multiframe_ext(path)) as i32) != 0 {
        ximg_get_frame_count(path)
    } else {
        1i32
    };
    if frame < 0i32 {
        frame = (*st).frame_cnt - 1i32;
    }
    if frame >= (*st).frame_cnt {
        frame = 0i32;
    }
    (*st).frame_idx = frame;
    let mut loaded: *mut XImage = if (*st).frame_idx == 0i32 {
        fs_prefetch_take(st, (*st).idx)
    } else {
        std::ptr::null_mut::<XImage>()
    };
    if (loaded).is_null() {
        loaded = ximg_load(path, (*st).frame_idx, g_settings.auto_rotate_exif);
    }
    xsession_free((std::ptr::addr_of_mut!((*st).session)));
    if (loaded).is_null() {
        xui_canvas_set_image((*st).canvas, std::ptr::null_mut::<XImage>(), true);
        SetWindowTextW(
            (*st).hud_label,
            (windows_sys::w!("Could not open this image") as *mut u16),
        );
        (*st).right_dirty = true;
    }
    if !(loaded).is_null() {
        xsession_init_take((std::ptr::addr_of_mut!((*st).session)), loaded, path);
        xui_canvas_set_tool((*st).canvas, CANVAS_TOOL_VIEW);
        fs_refresh_view(hwnd, st);
        if ((*st).frame_idx == 0i32) && ((*st).frame_cnt > 1i32) {
            xui_canvas_set_animation((*st).canvas, ximg_load_animation(path));
        }
    }
    if ((((*st).pf_ready) as i32) != 0) && ((*st).count > 1i32) {
        EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
        (*st).pf_center_idx = (*st).idx;
        (*st).pf_dir = (*st).nav_dir;
        LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
        WakeConditionVariable((std::ptr::addr_of_mut!((*st).pf_cv)));
    }
    if (!((*st).top_list).is_null()) && ((((*st).top_list_populated) as i32) != 0) {
        SendMessageW((*st).top_list, 390u32, ((*st).idx) as u64, 0i64);
    }
}

pub unsafe extern "C" fn fs_update_flyouts(hwnd: *mut HWND__, st: *mut FsState, mx: i32, my: i32) {
    if (*st).is_mirror {
        return;
    }
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let w: i32 = rc.right;
    let h: i32 = rc.bottom;
    let show_top: bool = (my <= 24i32) || (((((*st).top_vis) as i32) != 0) && (my <= 116i32));
    let show_left: bool =
        (!show_top) && ((mx <= 22i32) || (((((*st).left_vis) as i32) != 0) && (mx <= 190i32)));
    let show_right: bool = (!show_top)
        && ((mx >= (w - 22i32)) || (((((*st).right_vis) as i32) != 0) && (mx >= (w - 290i32))));
    let show_bot: bool =
        (my >= (h - 24i32)) || (((((*st).bottom_vis) as i32) != 0) && (my >= (h - 56i32)));
    if (show_top as i32) != (((*st).top_vis) as i32) {
        (*st).top_vis = show_top;
        if show_top {
            fs_ensure_top_list(st);
        }
        ShowWindow(
            (*st).top_panel,
            if (show_top as i32) != 0 { 5i32 } else { 0i32 },
        );
    }
    if (show_left as i32) != (((*st).left_vis) as i32) {
        (*st).left_vis = show_left;
        ShowWindow(
            (*st).left_panel,
            if (show_left as i32) != 0 { 5i32 } else { 0i32 },
        );
    }
    if (show_right as i32) != (((*st).right_vis) as i32) {
        (*st).right_vis = show_right;
        if show_right {
            fs_sync_right_panel(st);
        }
        ShowWindow(
            (*st).right_panel,
            if (show_right as i32) != 0 { 5i32 } else { 0i32 },
        );
    }
    if (show_bot as i32) != (((*st).bottom_vis) as i32) {
        (*st).bottom_vis = show_bot;
        ShowWindow(
            (*st).bottom_panel,
            if (show_bot as i32) != 0 { 5i32 } else { 0i32 },
        );
    }
}

pub unsafe extern "C" fn mk_btn(
    parent: *mut HWND__,
    txt: *mut u16,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
) -> *mut HWND__ {
    let b: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("BUTTON") as *mut u16),
        txt,
        ((1073741824i32 | 268435456i32) | 11i32) as u32,
        x,
        y,
        w,
        h,
        parent,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(b, 48u32, (g_theme.font_small) as u64, 1i64);
    return b;
}

pub unsafe extern "C" fn fs_panel_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    if msg == 43u32 {
        xtheme_draw_button((lp) as *mut tagDRAWITEMSTRUCT);
        return 1i64;
    }
    if msg == 273u32 {
        return SendMessageW(GetParent(hwnd), msg, wp, lp);
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_panel_bg,
        );
        return 1i64;
    }
    if (msg == 312u32) || (msg == 309u32) {
        let dc: *mut HDC__ = (wp) as *mut HDC__;
        SetTextColor(dc, g_theme.text_primary);
        SetBkColor(dc, g_theme.panel_bg);
        return (g_theme.br_panel_bg) as i64;
    }
    if (msg == 307u32) || (msg == 308u32) {
        let dc: *mut HDC__ = (wp) as *mut HDC__;
        SetTextColor(dc, g_theme.text_primary);
        SetBkColor(dc, g_theme.input_bg);
        return (g_theme.br_input_bg) as i64;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn fs_wndproc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let mut st: *mut FsState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut FsState;
    'switch1: {
        match msg {
            1 => {
                let cs: *mut tagCREATESTRUCTW = (lp) as *mut tagCREATESTRUCTW;
                // WM_CREATE runs synchronously. Transfer ownership only when Windows
                // creates the window, leaving the caller to drop it on failure.
                let Some(owner) = ((*cs).lpCreateParams as *mut Option<Box<FsState>>).as_mut()
                else {
                    return -1;
                };
                let Some(state) = owner.take() else { return -1 };
                st = Box::into_raw(state);
                SetWindowLongPtrW(hwnd, -21i32, st as i64);
                let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
                let w: i32 = rc.right;
                let h: i32 = rc.bottom;
                (*st).canvas = xui_canvas_create(hwnd, (*cs).hInstance, 4001i32);
                MoveWindow((*st).canvas, 0i32, 0i32, w, h, 0i32);
                if !(*st).is_mirror {
                    (*st).hud_label = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("STATIC") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32
                            | (if ((g_settings.fs_show_filename) as i32) != 0 {
                                268435456i32
                            } else {
                                0i32
                            })) as u32,
                        12i32,
                        8i32,
                        w - 24i32,
                        22i32,
                        hwnd,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    SendMessageW((*st).hud_label, 48u32, (g_theme.font_bold) as u64, 1i64);
                    let mut pwc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
                    memset(
                        (std::ptr::addr_of_mut!(pwc)) as *mut c_void,
                        0i32,
                        80u64 as usize,
                    );
                    pwc.cbSize = 80u32;
                    pwc.lpfnWndProc = (fs_panel_proc) as *mut c_void;
                    pwc.hInstance = (*cs).hInstance;
                    pwc.hbrBackground = std::ptr::null_mut::<HBRUSH__>();
                    pwc.lpszClassName = (windows_sys::w!("xImageRustFsFlyout") as *mut u16);
                    RegisterClassExW(std::ptr::addr_of_mut!(pwc));
                    (*st).top_panel = CreateWindowExW(
                        8u32,
                        (windows_sys::w!("xImageRustFsFlyout") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32 | 8388608i32) as u32,
                        0i32,
                        0i32,
                        w,
                        108i32,
                        hwnd,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    (*st).top_list = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("LISTBOX") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        ((((1073741824i32 | 268435456i32) | 512i32) | 1i32) | 1048576i32) as u32,
                        8i32,
                        8i32,
                        w - 16i32,
                        92i32,
                        (*st).top_panel,
                        (4201i32) as *mut HMENU__,
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    SendMessageW((*st).top_list, 48u32, (g_theme.font_small) as u64, 1i64);
                    xtheme_style_control((*st).top_list, 0i32);
                    SendMessageW((*st).top_list, 405u32, 160u64, 0i64);
                    (*st).right_loaded_idx = -1i32;
                    (*st).nav_dir = 1i32;
                    if (*st).count > 1i32 {
                        InitializeCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                        InitializeConditionVariable((std::ptr::addr_of_mut!((*st).pf_cv)));
                        (*st).pf_ready = true;
                        (*st).pf_slots[0].idx = -1i32;
                        (*st).pf_slots[1].idx = -1i32;
                        (*st).pf_center_idx = (*st).idx;
                        (*st).pf_dir = 1i32;
                        (*st).pf_thread = CreateThread(
                            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
                            0u64,
                            (fs_prefetch_thread_fn) as *mut c_void,
                            (st) as *mut c_void,
                            0u32,
                            std::ptr::null_mut::<u32>(),
                        );
                        if !((*st).pf_thread).is_null() {
                            SetThreadPriority((*st).pf_thread, (-2i32) + 1i32);
                        }
                    }
                    let left_h: i32 = 494i32;
                    let mut left_y: i32 = 112i32;
                    if (left_y + left_h) > (h - 54i32) {
                        left_y = (h - 54i32) - left_h;
                    }
                    if left_y < 8i32 {
                        left_y = 8i32;
                    }
                    (*st).left_panel = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("xImageRustFsFlyout") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32 | 8388608i32) as u32,
                        0i32,
                        left_y,
                        184i32,
                        left_h,
                        hwnd,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    let lbtns: [Layout145133; 16] = [
                        Layout145133 {
                            t: (windows_sys::w!("Save Edits (Ctrl+S)") as *mut u16),
                            id: FS_BTN_SAVE,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Save As (Quality)...") as *mut u16),
                            id: FS_BTN_SAVEAS,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Undo (Ctrl+Z)") as *mut u16),
                            id: FS_BTN_UNDO,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Resize (11 Filters)...") as *mut u16),
                            id: FS_BTN_RESIZE,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Crop Board (X)") as *mut u16),
                            id: FS_BTN_CROP,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Draw Board (Ctrl+D)") as *mut u16),
                            id: FS_BTN_DRAW,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Rotate Left 90 (L)") as *mut u16),
                            id: FS_BTN_ROTL,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Rotate Right 90 (R)") as *mut u16),
                            id: FS_BTN_ROTR,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Flip Horizontal (H)") as *mut u16),
                            id: FS_BTN_FLIPH,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Flip Vertical (V)") as *mut u16),
                            id: FS_BTN_FLIPV,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Adjust Colors/Levels") as *mut u16),
                            id: FS_BTN_ADJUST,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Special Effects...") as *mut u16),
                            id: FS_BTN_FX,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Red-Eye Removal") as *mut u16),
                            id: FS_BTN_REDEYE,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Clone Stamp Tool") as *mut u16),
                            id: FS_BTN_CLONE,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("Healing Brush Tool") as *mut u16),
                            id: FS_BTN_HEAL,
                        },
                        Layout145133 {
                            t: (windows_sys::w!("External Editor (E)") as *mut u16),
                            id: FS_BTN_EXT,
                        },
                    ];
                    {
                        let mut i: i32 = 0i32;
                        while i < 16i32 {
                            {
                                mk_btn(
                                    (*st).left_panel,
                                    lbtns[i as usize].t,
                                    lbtns[i as usize].id,
                                    8i32,
                                    8i32 + (i * 30i32),
                                    166i32,
                                    26i32,
                                );
                            }
                            i += 1;
                        }
                    }
                    let right_h: i32 = 468i32;
                    let mut right_y: i32 = 112i32;
                    if (right_y + right_h) > (h - 54i32) {
                        right_y = (h - 54i32) - right_h;
                    }
                    if right_y < 8i32 {
                        right_y = 8i32;
                    }
                    (*st).right_panel = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("xImageRustFsFlyout") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32 | 8388608i32) as u32,
                        w - 287i32,
                        right_y,
                        287i32,
                        right_h,
                        hwnd,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    (*st).right_exif = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("STATIC") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32 | 268435456i32) as u32,
                        10i32,
                        8i32,
                        265i32,
                        155i32,
                        (*st).right_panel,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    SendMessageW((*st).right_exif, 48u32, (g_theme.font_small) as u64, 1i64);
                    (*st).right_hist = xui_hist_create((*st).right_panel, (*cs).hInstance, 4202i32);
                    MoveWindow((*st).right_hist, 10i32, 168i32, 265i32, 150i32, 0i32);
                    (*st).right_comment = CreateWindowExW(
                        512u32,
                        (windows_sys::w!("EDIT") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (((1073741824i32 | 268435456i32) | 4i32) | 64i32) as u32,
                        10i32,
                        326i32,
                        265i32,
                        96i32,
                        (*st).right_panel,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    SendMessageW(
                        (*st).right_comment,
                        48u32,
                        (g_theme.font_small) as u64,
                        1i64,
                    );
                    xtheme_style_control((*st).right_comment, 0i32);
                    mk_btn(
                        (*st).right_panel,
                        (windows_sys::w!("Save JPEG Comment (Lossless)") as *mut u16),
                        FS_BTN_SAVECOM,
                        10i32,
                        428i32,
                        265i32,
                        28i32,
                    );
                    let quit_lbl: *mut u16 = if ((g_settings.esc_to_exit) as i32) != 0 {
                        (windows_sys::w!("Quit App (Esc)") as *mut u16)
                    } else {
                        (windows_sys::w!("Quit App") as *mut u16)
                    };
                    let bbtns: [Layout145161; 13] = [
                        Layout145161 {
                            t: (windows_sys::w!("|<") as *mut u16),
                            id: FS_BTN_FIRST,
                            w: 36i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("< Prev") as *mut u16),
                            id: FS_BTN_PREV,
                            w: 60i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Next >") as *mut u16),
                            id: FS_BTN_NEXT,
                            w: 60i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!(">|") as *mut u16),
                            id: FS_BTN_LAST,
                            w: 36i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Fit") as *mut u16),
                            id: FS_BTN_FIT,
                            w: 42i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("100%") as *mut u16),
                            id: FS_BTN_100,
                            w: 48i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("-") as *mut u16),
                            id: FS_BTN_ZOUT,
                            w: 32i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("+") as *mut u16),
                            id: FS_BTN_ZIN,
                            w: 32i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Tag") as *mut u16),
                            id: FS_BTN_TAG,
                            w: 48i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Slideshow") as *mut u16),
                            id: FS_BTN_SLIDE,
                            w: 76i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Delete") as *mut u16),
                            id: FS_BTN_DEL,
                            w: 60i32,
                        },
                        Layout145161 {
                            t: (windows_sys::w!("Exit Full Screen (Enter)") as *mut u16),
                            id: FS_BTN_EXIT,
                            w: 154i32,
                        },
                        Layout145161 {
                            t: quit_lbl,
                            id: FS_BTN_QUIT,
                            w: 102i32,
                        },
                    ];
                    let mut bot_w: i32 = 18i32;
                    {
                        let mut i: i32 = 0i32;
                        while i < 13i32 {
                            {
                                bot_w += bbtns[i as usize].w + (if i > 0i32 { 5i32 } else { 0i32 });
                            }
                            i += 1;
                        }
                    }
                    let mut bot_x: i32 = (w - bot_w) / 2i32;
                    if bot_x < 0i32 {
                        bot_x = 0i32;
                    }
                    (*st).bottom_panel = CreateWindowExW(
                        0u32,
                        (windows_sys::w!("xImageRustFsFlyout") as *mut u16),
                        (windows_sys::w!("") as *mut u16),
                        (1073741824i32 | 8388608i32) as u32,
                        bot_x,
                        h - 50i32,
                        bot_w,
                        44i32,
                        hwnd,
                        std::ptr::null_mut::<HMENU__>(),
                        (*cs).hInstance,
                        std::ptr::null_mut::<c_void>(),
                    );
                    let mut bx: i32 = 8i32;
                    {
                        let mut i: i32 = 0i32;
                        while i < 13i32 {
                            {
                                mk_btn(
                                    (*st).bottom_panel,
                                    bbtns[i as usize].t,
                                    bbtns[i as usize].id,
                                    bx,
                                    7i32,
                                    bbtns[i as usize].w,
                                    28i32,
                                );
                                bx += bbtns[i as usize].w + 5i32;
                            }
                            i += 1;
                        }
                    }
                    SetTimer(hwnd, 99u64, 60u32, std::ptr::null_mut::<c_void>());
                }
                if (*st).count > 0i32 {
                    fs_load_index(hwnd, st, (*st).idx, 0i32);
                }
                return 0i64;
            }
            275 => {
                if ((wp == 99u64) && (!(st).is_null())) && (!(*st).menu_open) {
                    let mut pt: tagPOINT = unsafe { std::mem::zeroed::<tagPOINT>() };
                    GetCursorPos(std::ptr::addr_of_mut!(pt));
                    ScreenToClient(hwnd, std::ptr::addr_of_mut!(pt));
                    fs_update_flyouts(hwnd, st, pt.x, pt.y);
                }
                return 0i64;
            }
            312 => {
                let dc: *mut HDC__ = (wp) as *mut HDC__;
                SetTextColor(dc, g_theme.text_primary);
                SetBkColor(dc, g_theme.win_bg);
                return (g_theme.br_win_bg) as i64;
            }
            32779 => {
                if !(st).is_null() {
                    fs_load_index(hwnd, st, (*st).idx + 1i32, 0i32);
                }
                return 0i64;
            }
            32780 => {
                if !(st).is_null() {
                    fs_load_index(hwnd, st, (*st).idx - 1i32, 0i32);
                }
                return 0i64;
            }
            32787 => {
                if (((st).is_null()) || ((((*st).is_mirror) as i32) != 0))
                    || (((*st).session.current_ptr()).is_null())
                {
                    return 0i64;
                }
                let has_path: bool = (((*st).session.source_path[0]) as i32) != 0i32;
                let mut tagged: bool = false;
                let mut rating: i32 = 0i32;
                let mut ord: i32 = 0i32;
                if has_path {
                    xdb_get_meta(
                        std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                        std::ptr::addr_of_mut!(tagged),
                        std::ptr::addr_of_mut!(rating),
                        std::ptr::addr_of_mut!(ord),
                    );
                }
                let pop: *mut HMENU__ = xui_build_image_context_menu(
                    true,
                    has_path,
                    (*st).session.undo_count > 0i32,
                    (*st).session.redo_count > 0i32,
                    tagged,
                    rating,
                );
                if !(pop).is_null() {
                    let sx: i32 = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
                    let sy: i32 = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
                    (*st).menu_open = true;
                    TrackPopupMenu(
                        pop,
                        2u32,
                        sx,
                        sy,
                        0i32,
                        hwnd,
                        std::ptr::null_mut::<tagRECT>(),
                    );
                    (*st).menu_open = false;
                    DestroyMenu(pop);
                }
                return 0i64;
            }
            32781 => {
                let s: *mut XRetouchStroke = (lp) as *mut XRetouchStroke;
                if ((!(st).is_null()) && (!((*st).session.current_ptr()).is_null()))
                    && (!(s).is_null())
                {
                    let ed: *mut XImage = xedit_clone_or_heal((*st).session.current_ptr(), s);
                    if !(ed).is_null() {
                        xsession_commit((std::ptr::addr_of_mut!((*st).session)), ed);
                        fs_refresh_view(hwnd, st);
                    }
                }
                free((s) as *mut c_void);
                return 0i64;
            }
            32782 => {
                let rr: *mut tagRECT = (lp) as *mut tagRECT;
                if ((!(st).is_null()) && (!((*st).session.current_ptr()).is_null()))
                    && (!(rr).is_null())
                {
                    let ed: *mut XImage = xedit_redeye_removal(
                        (*st).session.current_ptr(),
                        (*rr).left,
                        (*rr).top,
                        (*rr).right - (*rr).left,
                        (*rr).bottom - (*rr).top,
                    );
                    if !(ed).is_null() {
                        xsession_commit((std::ptr::addr_of_mut!((*st).session)), ed);
                        fs_refresh_view(hwnd, st);
                    }
                }
                free((rr) as *mut c_void);
                return 0i64;
            }
            16 => {
                if fs_confirm(hwnd, st) {
                    DestroyWindow(hwnd);
                }
                return 0i64;
            }
            256 => {
                if (st).is_null() {
                    break 'switch1;
                }
                if wp == 27u64 {
                    let ctrl: bool = (((GetKeyState(17i32)) as i32) & 32768i32) != 0i32;
                    let shift: bool = (((GetKeyState(16i32)) as i32) & 32768i32) != 0i32;
                    let alt: bool = (((GetKeyState(18i32)) as i32) & 32768i32) != 0i32;
                    let is_repeat: bool = (lp & ((1i32 << 30i32) as i64)) != 0i64;
                    if ((((ctrl as i32) != 0) || ((shift as i32) != 0)) || ((alt as i32) != 0))
                        || ((is_repeat as i32) != 0)
                    {
                        return 0i64;
                    }
                    if !fs_confirm(hwnd, st) {
                        return 0i64;
                    }
                    if g_settings.esc_to_exit {
                        PostQuitMessage(0i32);
                    }
                    DestroyWindow(hwnd);
                    return 0i64;
                }
                if (wp == 13u64) || (wp == 122u64) {
                    if (lp & ((1i32 << 30i32) as i64)) != 0i64 {
                        return 0i64;
                    }
                    SendMessageW(hwnd, 16u32, 0u64, 0i64);
                    return 0i64;
                }
                if (((wp == 39u64) || (wp == 40u64)) || (wp == 32u64)) || (wp == 34u64) {
                    if ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) && ((*st).frame_cnt > 1i32)
                    {
                        fs_load_index(hwnd, st, (*st).idx, (*st).frame_idx + 1i32);
                    } else {
                        fs_load_index(hwnd, st, (*st).idx + 1i32, 0i32);
                    }
                    return 0i64;
                }
                if (((wp == 37u64) || (wp == 38u64)) || (wp == 8u64)) || (wp == 33u64) {
                    if ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) && ((*st).frame_cnt > 1i32)
                    {
                        fs_load_index(hwnd, st, (*st).idx, (*st).frame_idx - 1i32);
                    } else {
                        fs_load_index(hwnd, st, (*st).idx - 1i32, 0i32);
                    }
                    return 0i64;
                }
                if wp == 36u64 {
                    fs_load_index(hwnd, st, 0i32, 0i32);
                    return 0i64;
                }
                if wp == 35u64 {
                    fs_load_index(hwnd, st, (*st).count - 1i32, 0i32);
                    return 0i64;
                }
                if (wp == 187u64) || (wp == 107u64) {
                    xui_canvas_zoom_step((*st).canvas, 1.25f64);
                    return 0i64;
                }
                if (wp == 189u64) || (wp == 109u64) {
                    xui_canvas_zoom_step((*st).canvas, 0.8f64);
                    return 0i64;
                }
                if wp == 76u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_ROTL as u64, 0i64);
                    return 0i64;
                }
                if (wp == 82u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    SendMessageW(hwnd, 273u32, FS_BTN_RESIZE as u64, 0i64);
                    return 0i64;
                }
                if wp == 82u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_ROTR as u64, 0i64);
                    return 0i64;
                }
                if wp == 72u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_FLIPH as u64, 0i64);
                    return 0i64;
                }
                if wp == 86u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_FLIPV as u64, 0i64);
                    return 0i64;
                }
                if wp == 88u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_CROP as u64, 0i64);
                    return 0i64;
                }
                if wp == 69u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_EXT as u64, 0i64);
                    return 0i64;
                }
                if wp == 87u64 {
                    SendMessageW(hwnd, 273u32, 1012u64, 0i64);
                    return 0i64;
                }
                if wp == 113u64 {
                    SendMessageW(hwnd, 273u32, 1007u64, 0i64);
                    return 0i64;
                }
                if (wp == 67u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    let sh: bool = (((GetKeyState(16i32)) as i32) & 32768i32) != 0i32;
                    SendMessageW(
                        hwnd,
                        273u32,
                        (if (sh as i32) != 0 { 1118i32 } else { 1117i32 }) as u64,
                        0i64,
                    );
                    return 0i64;
                }
                if wp == 67u64 {
                    SendMessageW(hwnd, 273u32, 1005u64, 0i64);
                    return 0i64;
                }
                if wp == 77u64 {
                    SendMessageW(hwnd, 273u32, 1006u64, 0i64);
                    return 0i64;
                }
                if (wp == 80u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    SendMessageW(hwnd, 273u32, 1010u64, 0i64);
                    return 0i64;
                }
                if (wp == 83u64) && (!((((GetKeyState(17i32)) as i32) & 32768i32) != 0)) {
                    SendMessageW(hwnd, 273u32, FS_BTN_SLIDE as u64, 0i64);
                    return 0i64;
                }
                if (wp == 83u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    let sh: bool = (((GetKeyState(16i32)) as i32) & 32768i32) != 0i32;
                    SendMessageW(
                        hwnd,
                        273u32,
                        (if (sh as i32) != 0 {
                            FS_BTN_SAVEAS
                        } else {
                            FS_BTN_SAVE
                        }) as u64,
                        0i64,
                    );
                    return 0i64;
                }
                if (wp == 90u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    SendMessageW(hwnd, 273u32, FS_BTN_UNDO as u64, 0i64);
                    return 0i64;
                }
                if (wp == 89u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    SendMessageW(hwnd, 273u32, 1102u64, 0i64);
                    return 0i64;
                }
                if (wp == 68u64) && ((((GetKeyState(17i32)) as i32) & 32768i32) != 0) {
                    SendMessageW(hwnd, 273u32, FS_BTN_DRAW as u64, 0i64);
                    return 0i64;
                }
                if wp == 68u64 {
                    SendMessageW(hwnd, 273u32, 1115u64, 0i64);
                    return 0i64;
                }
                if wp == 220u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_TAG as u64, 0i64);
                    return 0i64;
                }
                if ((wp >= 48u64) && (wp <= 53u64))
                    && (!((((GetKeyState(17i32)) as i32) & 32768i32) != 0))
                {
                    SendMessageW(hwnd, 273u32, 1420u64 + (wp).wrapping_sub(48u64), 0i64);
                    return 0i64;
                }
                if wp == 46u64 {
                    SendMessageW(hwnd, 273u32, FS_BTN_DEL as u64, 0i64);
                    return 0i64;
                }
                break 'switch1;
            }
            273 => {
                if (st).is_null() {
                    break 'switch1;
                }
                let id: i32 = ((wp & 65535u64) as u16) as i32;
                if (id == 4201i32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32) {
                    let sel: i32 = (SendMessageW((*st).top_list, 392u32, 0u64, 0i64)) as i32;
                    if ((sel >= 0i32) && (sel < (*st).count)) && (sel != (*st).idx) {
                        fs_load_index(hwnd, st, sel, 0i32);
                    }
                    return 0i64;
                }
                'switch5: {
                    match id {
                        4117 => {
                            fs_load_index(hwnd, st, 0i32, 0i32);
                            break 'switch5;
                        }
                        1417 | 4118 => {
                            fs_load_index(hwnd, st, (*st).idx - 1i32, 0i32);
                            break 'switch5;
                        }
                        1416 | 4119 => {
                            fs_load_index(hwnd, st, (*st).idx + 1i32, 0i32);
                            break 'switch5;
                        }
                        4120 => {
                            fs_load_index(hwnd, st, (*st).count - 1i32, 0i32);
                            break 'switch5;
                        }
                        1415 | 4121 => {
                            xui_canvas_fit((*st).canvas);
                            break 'switch5;
                        }
                        1414 | 4122 => {
                            xui_canvas_actual_size((*st).canvas);
                            break 'switch5;
                        }
                        1402 => {
                            xui_canvas_toggle_fit_actual((*st).canvas);
                            break 'switch5;
                        }
                        1403 | 4123 => {
                            xui_canvas_zoom_step((*st).canvas, 1.25f64);
                            break 'switch5;
                        }
                        1404 | 4124 => {
                            xui_canvas_zoom_step((*st).canvas, 0.8f64);
                            break 'switch5;
                        }
                        1401 | 4128 => {
                            SendMessageW(hwnd, 16u32, 0u64, 0i64);
                            return 0i64;
                        }
                        1013 | 4129 => {
                            if fs_confirm(hwnd, st) {
                                PostQuitMessage(0i32);
                                DestroyWindow(hwnd);
                            }
                            return 0i64;
                        }
                        1101 | 4103 => {
                            if xsession_undo((std::ptr::addr_of_mut!((*st).session))) {
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1102 => {
                            if xsession_redo((std::ptr::addr_of_mut!((*st).session))) {
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1117 => {
                            if !((*st).session.current_ptr()).is_null() {
                                ximg_copy_to_clipboard(hwnd, (*st).session.current_ptr());
                            }
                            break 'switch5;
                        }
                        1118 => {
                            if (*st).session.source_path[0] != 0 {
                                ximg_copy_file_to_clipboard(
                                    hwnd,
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                );
                            }
                            break 'switch5;
                        }
                        1119 => {
                            if (*st).session.source_path[0] != 0 {
                                ximg_copy_text_to_clipboard(
                                    hwnd,
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                );
                            }
                            break 'switch5;
                        }
                        1003 | 4101 => {
                            if (!((*st).session.current_ptr()).is_null())
                                && ((((*st).session.source_path[0]) as i32) != 0)
                            {
                                if ximg_save(
                                    (*st).session.current_ptr(),
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    g_settings.default_jpeg_quality,
                                ) {
                                    xsession_mark_saved((std::ptr::addr_of_mut!((*st).session)));
                                    g_fs_folder_modified = true;
                                    fs_prefetch_invalidate(st);
                                    fs_refresh_view(hwnd, st);
                                } else {
                                    SendMessageW(hwnd, 273u32, FS_BTN_SAVEAS as u64, 0i64);
                                }
                            }
                            break 'switch5;
                        }
                        1004 | 4102 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let mut saved: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                if (((xui_dlg_save_as_compare(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    std::ptr::addr_of_mut!(saved) as *mut u16,
                                )) as i32)
                                    != 0)
                                    && (((saved[0]) as i32) != 0)
                                {
                                    xsession_mark_saved((std::ptr::addr_of_mut!((*st).session)));
                                    (*st).session.saved_copy = _wcsicmp(
                                        std::ptr::addr_of_mut!(saved) as *mut u16,
                                        std::ptr::addr_of_mut!((*st).session.source_path)
                                            as *mut u16,
                                    ) != 0i32;
                                    fs_prefetch_invalidate(st);
                                    g_fs_folder_modified = true;
                                }
                            }
                            break 'switch5;
                        }
                        1005 | 1006 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut dest: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                if xui_browse_folder(
                                    hwnd,
                                    if id == 1005i32 {
                                        (windows_sys::w!("Copy To Folder") as *mut u16)
                                    } else {
                                        (windows_sys::w!("Move To Folder") as *mut u16)
                                    },
                                    std::ptr::addr_of_mut!(dest) as *mut u16,
                                ) {
                                    let mut tgt: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    if _snwprintf_s(
                                        std::ptr::addr_of_mut!(tgt) as *mut u16,
                                        260u64,
                                        (-1i32) as u64,
                                        (windows_sys::w!("%s\\%s") as *mut u16),
                                        std::ptr::addr_of_mut!(dest) as *mut u16,
                                        PathFindFileNameW(std::ptr::addr_of_mut!(
                                            (*st).session.source_path
                                        )
                                            as *mut u16),
                                    ) < 0i32
                                    {
                                        break 'switch5;
                                    }
                                    let move_: bool = id == 1006i32;
                                    if ((move_ as i32) != 0) && (!fs_confirm(hwnd, st)) {
                                        break 'switch5;
                                    }
                                    if (((xui_transfer_file(
                                        hwnd,
                                        std::ptr::addr_of_mut!((*st).session.source_path)
                                            as *mut u16,
                                        std::ptr::addr_of_mut!(tgt) as *mut u16,
                                        move_,
                                    )) as i32)
                                        != 0)
                                        && ((move_ as i32) != 0)
                                    {
                                        xsession_free((std::ptr::addr_of_mut!((*st).session)));
                                        g_fs_folder_modified = true;
                                        if (!((*st).top_list).is_null())
                                            && ((((*st).top_list_populated) as i32) != 0)
                                        {
                                            SendMessageW(
                                                (*st).top_list,
                                                386u32,
                                                ((*st).idx) as u64,
                                                0i64,
                                            );
                                        }
                                        if (*st).pf_ready {
                                            EnterCriticalSection(
                                                (std::ptr::addr_of_mut!((*st).pf_cs)),
                                            );
                                        }
                                        fs_prefetch_invalidate(st);
                                        free(
                                            (*((*st).paths).offset(((*st).idx) as isize))
                                                as *mut c_void,
                                        );
                                        memmove(
                                            (std::ptr::addr_of_mut!(
                                                (*((*st).paths).offset(((*st).idx) as isize))
                                            ))
                                                as *mut c_void,
                                            (std::ptr::addr_of_mut!(
                                                (*((*st).paths)
                                                    .offset(((*st).idx + 1i32) as isize))
                                            ))
                                                as *mut c_void,
                                            (8u64 * ((((*st).count - (*st).idx) - 1i32) as u64))
                                                as usize,
                                        );
                                        (*st).count -= 1;
                                        if (*st).pf_ready {
                                            LeaveCriticalSection(
                                                (std::ptr::addr_of_mut!((*st).pf_cs)),
                                            );
                                        }
                                        if (*st).count <= 0i32 {
                                            DestroyWindow(hwnd);
                                        } else {
                                            fs_load_index(
                                                hwnd,
                                                st,
                                                if (*st).idx < (*st).count {
                                                    (*st).idx
                                                } else {
                                                    (*st).count - 1i32
                                                },
                                                0i32,
                                            );
                                        }
                                    }
                                }
                            }
                            break 'switch5;
                        }
                        1007 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut name: [u16; 260] =
                                    unsafe { std::mem::zeroed::<[u16; 260]>() };
                                wcscpy_s(
                                    std::ptr::addr_of_mut!(name) as *mut u16,
                                    260u64,
                                    PathFindFileNameW(std::ptr::addr_of_mut!(
                                        (*st).session.source_path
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
                                    let mut dir: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    let mut np: [u16; 260] =
                                        unsafe { std::mem::zeroed::<[u16; 260]>() };
                                    wcscpy_s(
                                        std::ptr::addr_of_mut!(dir) as *mut u16,
                                        260u64,
                                        std::ptr::addr_of_mut!((*st).session.source_path)
                                            as *mut u16,
                                    );
                                    PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
                                    _snwprintf_s(
                                        std::ptr::addr_of_mut!(np) as *mut u16,
                                        260u64,
                                        (-1i32) as u64,
                                        (windows_sys::w!("%s\\%s") as *mut u16),
                                        std::ptr::addr_of_mut!(dir) as *mut u16,
                                        std::ptr::addr_of_mut!(name) as *mut u16,
                                    );
                                    if MoveFileW(
                                        std::ptr::addr_of_mut!((*st).session.source_path)
                                            as *mut u16,
                                        std::ptr::addr_of_mut!(np) as *mut u16,
                                    ) != 0
                                    {
                                        xdb_rename_entry(
                                            std::ptr::addr_of_mut!((*st).session.source_path)
                                                as *mut u16,
                                            std::ptr::addr_of_mut!(np) as *mut u16,
                                        );
                                        wcscpy_s(
                                            std::ptr::addr_of_mut!((*st).session.source_path)
                                                as *mut u16,
                                            260u64,
                                            std::ptr::addr_of_mut!(np) as *mut u16,
                                        );
                                        wcscpy_s(
                                            std::ptr::addr_of_mut!(g_last_fs_path) as *mut u16,
                                            260u64,
                                            std::ptr::addr_of_mut!(np) as *mut u16,
                                        );
                                        if ((*st).idx >= 0i32) && ((*st).idx < (*st).count) {
                                            if (*st).pf_ready {
                                                EnterCriticalSection(
                                                    (std::ptr::addr_of_mut!((*st).pf_cs)),
                                                );
                                            }
                                            free(
                                                (*((*st).paths).offset(((*st).idx) as isize))
                                                    as *mut c_void,
                                            );
                                            (*((*st).paths).offset(((*st).idx) as isize)) =
                                                _wcsdup(std::ptr::addr_of_mut!(np) as *mut u16);
                                            fs_prefetch_invalidate(st);
                                            if (*st).pf_ready {
                                                LeaveCriticalSection(
                                                    (std::ptr::addr_of_mut!((*st).pf_cs)),
                                                );
                                            }
                                            if (!((*st).top_list).is_null())
                                                && ((((*st).top_list_populated) as i32) != 0)
                                            {
                                                SendMessageW(
                                                    (*st).top_list,
                                                    386u32,
                                                    ((*st).idx) as u64,
                                                    0i64,
                                                );
                                                SendMessageW(
                                                    (*st).top_list,
                                                    385u32,
                                                    ((*st).idx) as u64,
                                                    (PathFindFileNameW(
                                                        std::ptr::addr_of_mut!(np) as *mut u16
                                                    ))
                                                        as i64,
                                                );
                                                SendMessageW(
                                                    (*st).top_list,
                                                    390u32,
                                                    ((*st).idx) as u64,
                                                    0i64,
                                                );
                                            }
                                        }
                                        g_fs_folder_modified = true;
                                        fs_refresh_view(hwnd, st);
                                    }
                                }
                            }
                            break 'switch5;
                        }
                        1010 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut one: [*mut u16; 1] =
                                    [(std::ptr::addr_of_mut!((*st).session.source_path)
                                        as *mut u16)];
                                xui_dlg_print(
                                    hwnd,
                                    std::ptr::addr_of_mut!(one) as *mut *mut u16,
                                    1i32,
                                );
                            }
                            break 'switch5;
                        }
                        1009 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut one: [*mut u16; 1] =
                                    [(std::ptr::addr_of_mut!((*st).session.source_path)
                                        as *mut u16)];
                                xui_dlg_email(
                                    hwnd,
                                    std::ptr::addr_of_mut!(one) as *mut *mut u16,
                                    1i32,
                                );
                            }
                            break 'switch5;
                        }
                        1012 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut arg: [u16; 276] =
                                    unsafe { std::mem::zeroed::<[u16; 276]>() };
                                _snwprintf_s(
                                    std::ptr::addr_of_mut!(arg) as *mut u16,
                                    (260i32 + 16i32) as u64,
                                    (-1i32) as u64,
                                    (windows_sys::w!("/select,\"%s\"") as *mut u16),
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                );
                                ShellExecuteW(
                                    std::ptr::null_mut::<HWND__>(),
                                    (windows_sys::w!("open") as *mut u16),
                                    (windows_sys::w!("explorer.exe") as *mut u16),
                                    std::ptr::addr_of_mut!(arg) as *mut u16,
                                    std::ptr::null_mut::<u16>(),
                                    1i32,
                                );
                            }
                            break 'switch5;
                        }
                        1106 | 4107 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_rotate90((*st).session.current_ptr(), 3i32),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1107 | 4108 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_rotate90((*st).session.current_ptr(), 1i32),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1108 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_rotate90((*st).session.current_ptr(), 2i32),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1109 | 4109 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_flip_h((*st).session.current_ptr()),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1110 | 4110 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_flip_v((*st).session.current_ptr()),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1103 | 4104 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage =
                                    xui_dlg_resize(hwnd, (*st).session.current_ptr());
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1104 | 4105 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage =
                                    xui_dlg_crop(hwnd, (*st).session.current_ptr());
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1105 | 4106 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage =
                                    xui_dlg_draw(hwnd, (*st).session.current_ptr());
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1201 | 4111 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    0i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1202 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    1i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1203 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    2i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1204 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    3i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1301 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    4i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1302 | 4112 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_DROPSHADOW,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1303 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_FRAMING,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1304 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_BUMPMAP,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1305 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_SKETCH,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1306 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_OILPAINT,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1307 => {
                            if !((*st).session.current_ptr()).is_null() {
                                let r: *mut XImage = xui_dlg_adjust_effects(
                                    hwnd,
                                    (*st).session.current_ptr(),
                                    5i32,
                                    SPECIAL_FX_LENS,
                                );
                                if !(r).is_null() {
                                    xsession_commit((std::ptr::addr_of_mut!((*st).session)), r);
                                    fs_refresh_view(hwnd, st);
                                }
                            }
                            break 'switch5;
                        }
                        1205 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_color_effect(
                                        (*st).session.current_ptr(),
                                        COLOR_FX_GRAYSCALE,
                                    ),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1206 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_color_effect((*st).session.current_ptr(), COLOR_FX_SEPIA),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1207 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_color_effect(
                                        (*st).session.current_ptr(),
                                        COLOR_FX_NEGATIVE,
                                    ),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1208 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_color_effect(
                                        (*st).session.current_ptr(),
                                        COLOR_FX_AUTO_COLOR,
                                    ),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1209 => {
                            if !((*st).session.current_ptr()).is_null() {
                                xsession_commit(
                                    (std::ptr::addr_of_mut!((*st).session)),
                                    xedit_color_effect(
                                        (*st).session.current_ptr(),
                                        COLOR_FX_AUTO_CONTRAST,
                                    ),
                                );
                                fs_refresh_view(hwnd, st);
                            }
                            break 'switch5;
                        }
                        1113 | 4113 => {
                            xui_canvas_set_tool((*st).canvas, CANVAS_TOOL_REDEYE);
                            break 'switch5;
                        }
                        1111 | 4114 => {
                            xui_canvas_set_tool((*st).canvas, CANVAS_TOOL_CLONE);
                            break 'switch5;
                        }
                        1112 | 4115 => {
                            xui_canvas_set_tool((*st).canvas, CANVAS_TOOL_HEAL);
                            break 'switch5;
                        }
                        1114 => {
                            xui_canvas_set_tool((*st).canvas, CANVAS_TOOL_VIEW);
                            break 'switch5;
                        }
                        1115 => {
                            if (*st).session.source_path[0] != 0 {
                                xui_dlg_exif_comment(
                                    hwnd,
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                );
                            }
                            break 'switch5;
                        }
                        1116 | 4116 => {
                            if (g_settings.editor_count > 0i32)
                                && ((((*st).session.source_path[0]) as i32) != 0)
                            {
                                xexternal_launch(
                                    std::ptr::addr_of_mut!(g_settings.editors[0]),
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                );
                            }
                            break 'switch5;
                        }
                        1603 => {
                            if (*st).session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    0i32,
                                );
                            }
                            break 'switch5;
                        }
                        1604 => {
                            if (*st).session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    1i32,
                                );
                            }
                            break 'switch5;
                        }
                        1605 => {
                            if (*st).session.source_path[0] != 0 {
                                xcreate_set_wallpaper(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    2i32,
                                );
                            }
                            break 'switch5;
                        }
                        1413 | 4125 => {
                            if (*st).session.source_path[0] != 0 {
                                let mut t: bool = false;
                                xdb_get_meta(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    std::ptr::addr_of_mut!(t),
                                    std::ptr::null_mut::<i32>(),
                                    std::ptr::null_mut::<i32>(),
                                );
                                if !xdb_update(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    !t,
                                    0i32,
                                    0i32,
                                    XDB_TAG,
                                ) {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Could not save the tag.") as *mut u16),
                                        (windows_sys::w!("xImageRust") as *mut u16),
                                        (0i32 | 48i32) as u32,
                                    );
                                    break 'switch5;
                                }
                                g_fs_folder_modified = true;
                                (*st).right_dirty = true;
                                if (*st).right_vis {
                                    fs_sync_right_panel(st);
                                }
                            }
                            break 'switch5;
                        }
                        1420 | 1421 | 1422 | 1423 | 1424 | 1425 => {
                            if (*st).session.source_path[0] != 0 {
                                if !xdb_update(
                                    std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                                    false,
                                    id - 1420i32,
                                    0i32,
                                    XDB_RATING,
                                ) {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Could not save the rating.") as *mut u16),
                                        (windows_sys::w!("xImageRust") as *mut u16),
                                        (0i32 | 48i32) as u32,
                                    );
                                    break 'switch5;
                                }
                                g_fs_folder_modified = true;
                                (*st).right_dirty = true;
                                if (*st).right_vis {
                                    fs_sync_right_panel(st);
                                }
                            }
                            break 'switch5;
                        }
                        1502 | 4126 => {
                            xui_dlg_slideshow(hwnd, (*st).paths, (*st).count);
                            break 'switch5;
                        }
                        1008 | 4127 => {
                            if (((*st).count > 0i32) && (!((*st).session.current_ptr()).is_null()))
                                && (xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Delete current image?") as *mut u16),
                                    (windows_sys::w!("xImageRust") as *mut u16),
                                    (4i32 | 48i32) as u32,
                                ) == 6i32)
                            {
                                if !fs_confirm(hwnd, st) {
                                    break 'switch5;
                                }
                                if !(DeleteFileW(*((*st).paths).offset(((*st).idx) as isize)) != 0)
                                {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Could not delete this image.")
                                            as *mut u16),
                                        (windows_sys::w!("xImageRust") as *mut u16),
                                        (0i32 | 48i32) as u32,
                                    );
                                    break 'switch5;
                                }
                                xdb_remove(*((*st).paths).offset(((*st).idx) as isize));
                                xsession_free((std::ptr::addr_of_mut!((*st).session)));
                                g_fs_folder_modified = true;
                                if (!((*st).top_list).is_null())
                                    && ((((*st).top_list_populated) as i32) != 0)
                                {
                                    SendMessageW((*st).top_list, 386u32, ((*st).idx) as u64, 0i64);
                                }
                                if (*st).pf_ready {
                                    EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                                }
                                if (*st).pf_ready {
                                    (*st).pf_gen += 1;
                                    {
                                        let mut i: i32 = 0i32;
                                        while i < 2i32 {
                                            {
                                                (*st).pf_slots[i as usize].img = None;
                                                (*st).pf_slots[i as usize].idx = -1i32;
                                            }
                                            i += 1;
                                        }
                                    }
                                }
                                free((*((*st).paths).offset(((*st).idx) as isize)) as *mut c_void);
                                memmove(
                                    (std::ptr::addr_of_mut!(
                                        (*((*st).paths).offset(((*st).idx) as isize))
                                    )) as *mut c_void,
                                    (std::ptr::addr_of_mut!(
                                        (*((*st).paths).offset(((*st).idx + 1i32) as isize))
                                    )) as *mut c_void,
                                    (8u64 * ((((*st).count - (*st).idx) - 1i32) as u64)) as usize,
                                );
                                (*st).count -= 1;
                                if (*st).pf_ready {
                                    LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                                }
                                if (*st).count <= 0i32 {
                                    DestroyWindow(hwnd);
                                } else {
                                    fs_load_index(
                                        hwnd,
                                        st,
                                        if (*st).idx < (*st).count {
                                            (*st).idx
                                        } else {
                                            (*st).count - 1i32
                                        },
                                        0i32,
                                    );
                                }
                            }
                            break 'switch5;
                        }
                        4130 => {
                            if (!((*st).right_comment).is_null())
                                && (((xmeta_is_jpeg(std::ptr::addr_of_mut!(
                                    (*st).session.source_path
                                ) as *mut u16)) as i32)
                                    != 0)
                            {
                                let mut wcom: [u16; 1024] =
                                    unsafe { std::mem::zeroed::<[u16; 1024]>() };
                                let mut u8: [i8; 4096] =
                                    unsafe { std::mem::zeroed::<[i8; 4096]>() };
                                GetWindowTextW(
                                    (*st).right_comment,
                                    std::ptr::addr_of_mut!(wcom) as *mut u16,
                                    1024i32,
                                );
                                let ok: bool = (WideCharToMultiByte(
                                    65001u32,
                                    0u32,
                                    std::ptr::addr_of_mut!(wcom) as *mut u16,
                                    -1i32,
                                    std::ptr::addr_of_mut!(u8) as *mut i8,
                                    4096i32,
                                    std::ptr::null_mut::<i8>(),
                                    std::ptr::null_mut::<i32>(),
                                ) > 0i32)
                                    && (((xmeta_write_jpeg_comment_lossless(
                                        std::ptr::addr_of_mut!((*st).session.source_path)
                                            as *mut u16,
                                        std::ptr::addr_of_mut!(u8) as *mut i8,
                                    )) as i32)
                                        != 0);
                                xui_msgbox(
                                    hwnd,
                                    if (ok as i32) != 0 {
                                        (windows_sys::w!("JPEG comment saved losslessly.")
                                            as *mut u16)
                                    } else {
                                        (windows_sys::w!("Could not save the comment.") as *mut u16)
                                    },
                                    (windows_sys::w!("xImageRust") as *mut u16),
                                    (0i32 | (if (ok as i32) != 0 { 64i32 } else { 48i32 })) as u32,
                                );
                            }
                            break 'switch5;
                        }
                        _ => {}
                    }
                }
                SetFocus(hwnd);
                return 0i64;
            }
            2 => {
                if g_active_fs == hwnd {
                    g_active_fs = std::ptr::null_mut::<HWND__>();
                }
                if !(st).is_null() {
                    KillTimer(hwnd, 99u64);
                    if (*st).pf_ready {
                        EnterCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                        (*st).pf_stop = true;
                        (*st).pf_gen += 1;
                        LeaveCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                        WakeAllConditionVariable((std::ptr::addr_of_mut!((*st).pf_cv)));
                        if !((*st).pf_thread).is_null() {
                            WaitForSingleObject((*st).pf_thread, 4294967295u32);
                            CloseHandle((*st).pf_thread);
                            (*st).pf_thread = std::ptr::null_mut::<c_void>();
                        }
                        {
                            let mut i: i32 = 0i32;
                            while i < 2i32 {
                                {
                                    (*st).pf_slots[i as usize].img = None;
                                }
                                i += 1;
                            }
                        }
                        DeleteCriticalSection((std::ptr::addr_of_mut!((*st).pf_cs)));
                        (*st).pf_ready = false;
                    }
                    if ((((!(*st).is_mirror) && (!((*st).session.current_ptr()).is_null()))
                        && (!(*st).session.is_dirty))
                        && (!(*st).session.saved_copy))
                        && ((((*st).session.source_path[0]) as i32) != 0)
                    {
                        LAST_IMAGE.set((*st).session.current.take());
                        wcscpy_s(
                            std::ptr::addr_of_mut!(g_last_fs_img_path) as *mut u16,
                            260u64,
                            std::ptr::addr_of_mut!((*st).session.source_path) as *mut u16,
                        );
                    }
                    SetWindowLongPtrW(hwnd, -21, 0);
                    drop(Box::from_raw(st));
                }
                return 0i64;
            }
            _ => {}
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn register_fs_class(hInst: *mut HINSTANCE__) {
    static mut done: bool = false;
    if done {
        return;
    }
    done = true;
    let mut wc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(wc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    wc.cbSize = 80u32;
    wc.lpfnWndProc = (fs_wndproc) as *mut c_void;
    wc.hInstance = hInst;
    wc.hIcon = (LoadImageW(
        hInst,
        (101u64) as *mut u16,
        1u32,
        GetSystemMetrics(11i32),
        GetSystemMetrics(12i32),
        0u32,
    )) as *mut HICON__;
    wc.hIconSm = (LoadImageW(
        hInst,
        (101u64) as *mut u16,
        1u32,
        GetSystemMetrics(49i32),
        GetSystemMetrics(50i32),
        0u32,
    )) as *mut HICON__;
    wc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    wc.hbrBackground = (GetStockObject(4i32)) as *mut HBRUSH__;
    wc.lpszClassName = (windows_sys::w!("xImageRustFullScreenClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(wc));
}

pub unsafe extern "C" fn xui_fullscreen_open(
    owner: *mut HWND__,
    paths: *mut *mut u16,
    count: i32,
    start_idx: i32,
    folder: *mut u16,
    monitor_rect: *mut tagRECT,
) {
    let hInst: *mut HINSTANCE__ = GetModuleHandleW(std::ptr::null_mut::<u16>());
    register_fs_class(hInst);
    let mut state = Some(Box::new(std::mem::zeroed::<FsState>()));
    let st = state.as_deref_mut().unwrap() as *mut FsState;
    (*st).count = count;
    (*st).idx = start_idx;
    if !(folder).is_null() {
        wcscpy_s(
            std::ptr::addr_of_mut!((*st).folder) as *mut u16,
            260u64,
            folder,
        );
    }
    if count > 0 {
        if paths.is_null() || !(0..count).contains(&start_idx) {
            return;
        }
        let source = std::slice::from_raw_parts(paths, count as usize);
        (*st).paths = calloc(count as u64, size_of::<*mut u16>() as u64).cast();
        if (*st).paths.is_null() {
            return;
        }
        for (i, &path) in source.iter().enumerate() {
            if path.is_null() {
                return;
            }
            let copy = _wcsdup(path);
            if copy.is_null() {
                return;
            }
            (*st).paths.add(i).write(copy);
        }
    }
    let mut x: i32 = 0i32;
    let mut y: i32 = 0i32;
    let mut w: i32 = GetSystemMetrics(0i32);
    let mut h: i32 = GetSystemMetrics(1i32);
    if !(monitor_rect).is_null() {
        x = (*monitor_rect).left;
        y = (*monitor_rect).top;
        w = (*monitor_rect).right - (*monitor_rect).left;
        h = (*monitor_rect).bottom - (*monitor_rect).top;
    }
    g_last_fs_path[0] = 0u16;
    g_fs_folder_modified = false;
    LAST_IMAGE.set(None);
    g_last_fs_img_path[0] = 0u16;
    if (((count > 0i32) && (start_idx >= 0i32)) && (start_idx < count))
        && (!(*(paths).offset((start_idx) as isize)).is_null())
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(g_last_fs_path) as *mut u16,
            260u64,
            *(paths).offset((start_idx) as isize),
        );
    }
    let owner_vis: bool = (!(owner).is_null()) && (IsWindowVisible(owner) != 0);
    let ex_style: u32 = (8i32
        | (if (owner_vis as i32) != 0 {
            0i32
        } else {
            262144i32
        })) as u32;
    let hwnd: *mut HWND__ = CreateWindowExW(
        ex_style,
        (windows_sys::w!("xImageRustFullScreenClass") as *mut u16),
        (windows_sys::w!("xImageRust Full Screen") as *mut u16),
        2147483648u32 | 268435456u32,
        x,
        y,
        w,
        h,
        owner,
        std::ptr::null_mut::<HMENU__>(),
        hInst,
        std::ptr::addr_of_mut!(state).cast(),
    );
    if hwnd.is_null() {
        return;
    }
    g_active_fs = hwnd;
    xtheme_apply_window(hwnd);
    BringWindowToTop(hwnd);
    SetActiveWindow(hwnd);
    SetForegroundWindow(hwnd);
    SetFocus(hwnd);
    if !(owner).is_null() {
        EnableWindow(owner, 0i32);
    }
    let mut msg: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
    while (IsWindow(hwnd) != 0)
        && (GetMessageW(
            std::ptr::addr_of_mut!(msg),
            std::ptr::null_mut::<HWND__>(),
            0u32,
            0u32,
        ) != 0)
    {
        if (msg.message == 256u32) && ((msg.hwnd == hwnd) || (IsChild(hwnd, msg.hwnd) != 0)) {
            let fst: *mut FsState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut FsState;
            let in_comment: bool = ((!(fst).is_null()) && (!((*fst).right_comment).is_null()))
                && (msg.hwnd == (*fst).right_comment);
            if (!in_comment) || (msg.wParam == 27u64) {
                SendMessageW(hwnd, 256u32, msg.wParam, msg.lParam);
                continue;
            }
        }
        TranslateMessage(std::ptr::addr_of_mut!(msg));
        DispatchMessageW(std::ptr::addr_of_mut!(msg));
    }
    if g_active_fs == hwnd {
        g_active_fs = std::ptr::null_mut::<HWND__>();
    }
    let mut qm: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
    let quitting: bool = PeekMessageW(
        std::ptr::addr_of_mut!(qm),
        std::ptr::null_mut::<HWND__>(),
        18u32,
        18u32,
        0u32,
    ) != 0i32;
    if !(owner).is_null() {
        EnableWindow(owner, 1i32);
        if (!quitting) && (IsWindowVisible(owner) != 0) {
            SetForegroundWindow(owner);
        }
    }
}

pub unsafe extern "C" fn xui_fullscreen_open_mirror(
    owner: *mut HWND__,
    monitor_rect: *mut tagRECT,
) -> *mut HWND__ {
    let hInst: *mut HINSTANCE__ = GetModuleHandleW(std::ptr::null_mut::<u16>());
    register_fs_class(hInst);
    let mut state = Some(Box::new(std::mem::zeroed::<FsState>()));
    let st = state.as_deref_mut().unwrap() as *mut FsState;
    (*st).is_mirror = true;
    let x: i32 = (*monitor_rect).left;
    let y: i32 = (*monitor_rect).top;
    let w: i32 = (*monitor_rect).right - (*monitor_rect).left;
    let h: i32 = (*monitor_rect).bottom - (*monitor_rect).top;
    let hwnd: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("xImageRustFullScreenClass") as *mut u16),
        (windows_sys::w!("xImageRust Secondary Monitor") as *mut u16),
        2147483648u32 | 268435456u32,
        x,
        y,
        w,
        h,
        owner,
        std::ptr::null_mut::<HMENU__>(),
        hInst,
        std::ptr::addr_of_mut!(state).cast(),
    );
    if hwnd.is_null() {
        return hwnd;
    }
    xtheme_apply_window(hwnd);
    return hwnd;
}

pub unsafe extern "C" fn xui_fullscreen_mirror_show(fs_hwnd: *mut HWND__, path: *mut u16) {
    if (((fs_hwnd).is_null()) || (!(IsWindow(fs_hwnd) != 0))) || ((path).is_null()) {
        return;
    }
    let st: *mut FsState = (GetWindowLongPtrW(fs_hwnd, -21i32)) as *mut FsState;
    if (st).is_null() {
        return;
    }
    let im: *mut XImage = ximg_load(path, 0i32, g_settings.auto_rotate_exif);
    if !(im).is_null() {
        xui_canvas_set_image((*st).canvas, im, true);
        ximg_free(im);
    }
}

// The path table is zero-initialized and may be only partly populated when
// setup fails. The editor owns the remaining strings after deletion or rename.
impl Drop for FsState {
    fn drop(&mut self) {
        if self.paths.is_null() {
            return;
        }
        unsafe {
            for &path in std::slice::from_raw_parts(self.paths, self.count.max(0) as usize) {
                free(path.cast());
            }
            free(self.paths.cast());
        }
    }
}
