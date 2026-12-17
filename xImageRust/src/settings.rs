use super::*;
pub static mut g_settings: XSettings = unsafe { std::mem::zeroed::<XSettings>() };

pub static mut global_db: *mut sqlite3 = std::ptr::null_mut();

pub static mut global_get_meta: *mut sqlite3_stmt = std::ptr::null_mut();

pub static mut global_put_meta: *mut sqlite3_stmt = std::ptr::null_mut();

pub static mut global_db_failed: bool = false;

pub static mut g_thumb_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };

pub unsafe extern "C" fn get_exe_dir(out_dir: *mut u16, cap: u64) {
    GetModuleFileNameW(std::ptr::null_mut::<HINSTANCE__>(), out_dir, cap as u32);
    PathRemoveFileSpecW(out_dir);
}

pub unsafe extern "C" fn xsettings_normalize_path(in_: *mut u16, out: *mut u16, cap: u64) -> bool {
    if (((in_).is_null()) || ((out).is_null())) || (cap == 0u64) {
        return false;
    }
    let mut s: *mut u16 = in_;
    while ((((((*s) as i32) == 32i32) || (((*s) as i32) == 9i32)) || (((*s) as i32) == 13i32))
        || (((*s) as i32) == 10i32))
        || (((*s) as i32) == 34i32)
    {
        ({
            let place = std::ptr::addr_of_mut!(s);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    wcsncpy_s(
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        260u64,
        s,
        (-1i32) as u64,
    );
    let mut len: u64 = wcslen(std::ptr::addr_of_mut!(tmp) as *mut u16);
    while (len > 0u64)
        && (((((((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 32i32)
            || (((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 9i32))
            || (((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 13i32))
            || (((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 10i32))
            || (((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 34i32))
    {
        tmp[({
            let place = std::ptr::addr_of_mut!(len);
            let prev = *place;
            *place = (prev).wrapping_sub(1u64);
            *place
        }) as usize] = 0u16;
    }
    if len == 0u64 {
        (*(out).offset((0i32) as isize)) = 0u16;
        return false;
    }
    {
        let mut i: u64 = 0u64;
        while i < len {
            {
                if ((tmp[i as usize]) as i32) == 47i32 {
                    tmp[i as usize] = 92u16;
                }
            }
            i += 1;
        }
    }
    let mut full: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let n: u32 = GetFullPathNameW(
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        260u32,
        std::ptr::addr_of_mut!(full) as *mut u16,
        std::ptr::null_mut::<*mut u16>(),
    );
    if (n > 0u32) && (n < 260u32) {
        wcsncpy_s(
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(full) as *mut u16,
            (-1i32) as u64,
        );
        len = wcslen(std::ptr::addr_of_mut!(tmp) as *mut u16);
    }
    let mut longp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let ln: u32 = GetLongPathNameW(
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        std::ptr::addr_of_mut!(longp) as *mut u16,
        260u32,
    );
    if (ln > 0u32) && (ln < 260u32) {
        wcsncpy_s(
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(longp) as *mut u16,
            (-1i32) as u64,
        );
        len = wcslen(std::ptr::addr_of_mut!(tmp) as *mut u16);
    }
    while (len > 3u64) && (((tmp[((len).wrapping_sub(1u64)) as usize]) as i32) == 92i32) {
        tmp[({
            let place = std::ptr::addr_of_mut!(len);
            let prev = *place;
            *place = (prev).wrapping_sub(1u64);
            *place
        }) as usize] = 0u16;
    }
    if (len == 2u64) && (((tmp[1]) as i32) == 58i32) {
        tmp[2] = 92u16;
        tmp[3] = 0u16;
    }
    wcsncpy_s(
        out,
        cap,
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        (-1i32) as u64,
    );
    return ((*(out).offset((0i32) as isize)) as i32) != 0i32;
}

pub unsafe extern "C" fn xsettings_get_parent_dir(
    file_path: *mut u16,
    out_dir: *mut u16,
    cap: u64,
) -> bool {
    if ((out_dir).is_null()) || (cap == 0u64) {
        return false;
    }
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if !xsettings_normalize_path(file_path, std::ptr::addr_of_mut!(tmp) as *mut u16, 260u64) {
        (*(out_dir).offset((0i32) as isize)) = 0u16;
        return false;
    }
    if (!(PathRemoveFileSpecW(std::ptr::addr_of_mut!(tmp) as *mut u16) != 0)) || (!(tmp[0] != 0)) {
        (*(out_dir).offset((0i32) as isize)) = 0u16;
        return false;
    }
    return xsettings_normalize_path(std::ptr::addr_of_mut!(tmp) as *mut u16, out_dir, cap);
}

pub unsafe extern "C" fn xsettings_init_defaults(s: *mut XSettings) {
    memset((s) as *mut c_void, 0i32, 16448u64 as usize);
    (*s).theme_mode = THEME_SYSTEM;
    (*s).auto_update_enabled = true;
    wcscpy_s(
        std::ptr::addr_of_mut!((*s).github_owner) as *mut u16,
        64u64,
        (windows_sys::w!("bommerts") as *mut u16),
    );
    wcscpy_s(
        std::ptr::addr_of_mut!((*s).github_repo) as *mut u16,
        64u64,
        (windows_sys::w!("xImageRust") as *mut u16),
    );
    (*s).update_check_interval_hours = 24i32;
    (*s).last_update_check_unix = 0i64;
    (*s).thumb_size = 160i32;
    (*s).show_folders = true;
    (*s).show_hidden = false;
    (*s).sort_field = SORT_NAME;
    (*s).sort_desc = false;
    if SHGetFolderPathW(
        std::ptr::null_mut::<HWND__>(),
        39i32,
        std::ptr::null_mut::<c_void>(),
        0u32,
        std::ptr::addr_of_mut!((*s).last_folder) as *mut u16,
    ) < 0i32
    {
        wcscpy_s(
            std::ptr::addr_of_mut!((*s).last_folder) as *mut u16,
            260u64,
            (windows_sys::w!("C:\\") as *mut u16),
        );
    }
    (*s).wheel_action = WHEEL_ZOOM;
    (*s).single_click_actual_size = true;
    (*s).auto_rotate_exif = true;
    (*s).smooth_scaling = true;
    (*s).fs_show_filename = true;
    (*s).wrap_navigation = true;
    (*s).magnifier_enabled = true;
    (*s).magnifier_size = 320i32;
    (*s).magnifier_zoom = 2.5f64;
    (*s).magnifier_shape = MAG_SQUARE;
    (*s).dual_monitor_preview = false;
    (*s).allow_dual_instances = true;
    (*s).esc_to_exit = true;
    (*s).default_jpeg_quality = 90i32;
    (*s).preserve_exif = true;
    (*s).default_resample = RESAMPLE_LANCZOS3;
    (*s).portable_mode = false;
    (*s).editor_count = 1i32;
    wcscpy_s(
        std::ptr::addr_of_mut!((*s).editors[0].name) as *mut u16,
        64u64,
        (windows_sys::w!("Microsoft Paint") as *mut u16),
    );
    wcscpy_s(
        std::ptr::addr_of_mut!((*s).editors[0].exe_path) as *mut u16,
        260u64,
        (windows_sys::w!("mspaint.exe") as *mut u16),
    );
    wcscpy_s(
        std::ptr::addr_of_mut!((*s).editors[0].args) as *mut u16,
        128u64,
        (windows_sys::w!("\"{file}\"") as *mut u16),
    );
    (*s).has_win_placement = false;
    (*s).win_x = 2147483648u32 as i32;
    (*s).win_y = 2147483648u32 as i32;
    (*s).win_w = 1340i32;
    (*s).win_h = 840i32;
    (*s).win_maximized = false;
}

pub unsafe extern "C" fn xsettings_detect_portable(app_dir: *mut u16) -> bool {
    let mut p1: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut p2: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(p1) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\portable.txt") as *mut u16),
        app_dir,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(p2) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust.portable") as *mut u16),
        app_dir,
    );
    return (GetFileAttributesW(std::ptr::addr_of_mut!(p1) as *mut u16) != ((-1i32) as u32))
        || (GetFileAttributesW(std::ptr::addr_of_mut!(p2) as *mut u16) != ((-1i32) as u32));
}

pub unsafe extern "C" fn xsettings_get_data_dir(
    out_dir: *mut u16,
    cap: u64,
    override_app_dir: *mut u16,
) {
    let mut base: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if (!(override_app_dir).is_null())
        && (((*(override_app_dir).offset((0i32) as isize)) as i32) != 0)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(base) as *mut u16,
            260u64,
            override_app_dir,
        );
    } else {
        get_exe_dir(std::ptr::addr_of_mut!(base) as *mut u16, 260u64);
    }
    if xsettings_detect_portable(std::ptr::addr_of_mut!(base) as *mut u16) {
        _snwprintf_s(
            out_dir,
            cap,
            (-1i32) as u64,
            (windows_sys::w!("%s\\PortableData") as *mut u16),
            std::ptr::addr_of_mut!(base) as *mut u16,
        );
    } else {
        let mut appdata: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if SHGetFolderPathW(
            std::ptr::null_mut::<HWND__>(),
            26i32,
            std::ptr::null_mut::<c_void>(),
            0u32,
            std::ptr::addr_of_mut!(appdata) as *mut u16,
        ) >= 0i32
        {
            _snwprintf_s(
                out_dir,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%s\\xImageRust") as *mut u16),
                std::ptr::addr_of_mut!(appdata) as *mut u16,
            );
        } else {
            _snwprintf_s(
                out_dir,
                cap,
                (-1i32) as u64,
                (windows_sys::w!("%s\\Data") as *mut u16),
                std::ptr::addr_of_mut!(base) as *mut u16,
            );
        }
    }
    CreateDirectoryW(out_dir, std::ptr::null_mut::<_SECURITY_ATTRIBUTES>());
}

pub unsafe extern "C" fn get_ini_path(out_path: *mut u16, cap: u64, override_data_dir: *mut u16) {
    let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if (!(override_data_dir).is_null())
        && (((*(override_data_dir).offset((0i32) as isize)) as i32) != 0)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(dir) as *mut u16,
            260u64,
            override_data_dir,
        );
        CreateDirectoryW(
            std::ptr::addr_of_mut!(dir) as *mut u16,
            std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        );
    } else {
        xsettings_get_data_dir(
            std::ptr::addr_of_mut!(dir) as *mut u16,
            260u64,
            std::ptr::null_mut::<u16>(),
        );
    }
    _snwprintf_s(
        out_path,
        cap,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust.ini") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
}

pub unsafe extern "C" fn xsettings_load(s: *mut XSettings, override_data_dir: *mut u16) {
    xsettings_init_defaults(s);
    let mut exe_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    get_exe_dir(std::ptr::addr_of_mut!(exe_dir) as *mut u16, 260u64);
    (*s).portable_mode = xsettings_detect_portable(std::ptr::addr_of_mut!(exe_dir) as *mut u16);
    let mut ini: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    get_ini_path(
        std::ptr::addr_of_mut!(ini) as *mut u16,
        260u64,
        override_data_dir,
    );
    if GetFileAttributesW(std::ptr::addr_of_mut!(ini) as *mut u16) == ((-1i32) as u32) {
        return;
    }
    (*s).theme_mode = (GetPrivateProfileIntW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("ThemeMode") as *mut u16),
        THEME_SYSTEM,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).auto_update_enabled = GetPrivateProfileIntW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("AutoUpdateEnabled") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    GetPrivateProfileStringW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("GitHubOwner") as *mut u16),
        (windows_sys::w!("bommerts") as *mut u16),
        std::ptr::addr_of_mut!((*s).github_owner) as *mut u16,
        64u32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    GetPrivateProfileStringW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("GitHubRepo") as *mut u16),
        (windows_sys::w!("xImageRust") as *mut u16),
        std::ptr::addr_of_mut!((*s).github_repo) as *mut u16,
        64u32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    (*s).update_check_interval_hours = (GetPrivateProfileIntW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("UpdateIntervalHours") as *mut u16),
        24i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    if (*s).update_check_interval_hours < 0i32 {
        (*s).update_check_interval_hours = 24i32;
    }
    if (*s).update_check_interval_hours > 8760i32 {
        (*s).update_check_interval_hours = 8760i32;
    }
    let mut buf: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    GetPrivateProfileStringW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("LastUpdateCheck") as *mut u16),
        (windows_sys::w!("0") as *mut u16),
        std::ptr::addr_of_mut!(buf) as *mut u16,
        64u32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    (*s).last_update_check_unix = _wcstoi64(
        std::ptr::addr_of_mut!(buf) as *mut u16,
        std::ptr::null_mut::<*mut u16>(),
        10i32,
    );
    (*s).thumb_size = (GetPrivateProfileIntW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("ThumbSize") as *mut u16),
        160i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    if (*s).thumb_size < 96i32 {
        (*s).thumb_size = 96i32;
    }
    if (*s).thumb_size > 300i32 {
        (*s).thumb_size = 300i32;
    }
    (*s).show_folders = GetPrivateProfileIntW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("ShowFolders") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).show_hidden = GetPrivateProfileIntW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("ShowHidden") as *mut u16),
        0i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).sort_field = (GetPrivateProfileIntW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("SortField") as *mut u16),
        SORT_NAME,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).sort_desc = GetPrivateProfileIntW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("SortDesc") as *mut u16),
        0i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    GetPrivateProfileStringW(
        (windows_sys::w!("Browser") as *mut u16),
        (windows_sys::w!("LastFolder") as *mut u16),
        std::ptr::addr_of_mut!((*s).last_folder) as *mut u16,
        std::ptr::addr_of_mut!((*s).last_folder) as *mut u16,
        260u32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    (*s).wheel_action = (GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("WheelAction") as *mut u16),
        WHEEL_ZOOM,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).single_click_actual_size = GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("SingleClickActual") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).auto_rotate_exif = GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("AutoRotateExif") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).smooth_scaling = GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("SmoothScaling") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).fs_show_filename = GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("FsShowFilename") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).wrap_navigation = GetPrivateProfileIntW(
        (windows_sys::w!("Viewer") as *mut u16),
        (windows_sys::w!("WrapNav") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).magnifier_enabled = GetPrivateProfileIntW(
        (windows_sys::w!("Magnifier") as *mut u16),
        (windows_sys::w!("Enabled") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).magnifier_size = (GetPrivateProfileIntW(
        (windows_sys::w!("Magnifier") as *mut u16),
        (windows_sys::w!("Size") as *mut u16),
        320i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    GetPrivateProfileStringW(
        (windows_sys::w!("Magnifier") as *mut u16),
        (windows_sys::w!("Zoom") as *mut u16),
        (windows_sys::w!("2.5") as *mut u16),
        std::ptr::addr_of_mut!(buf) as *mut u16,
        64u32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    (*s).magnifier_zoom = wcstod(
        std::ptr::addr_of_mut!(buf) as *mut u16,
        std::ptr::null_mut::<*mut u16>(),
    );
    if ((*s).magnifier_zoom < 1.5f64) || ((*s).magnifier_zoom > 8.0f64) {
        (*s).magnifier_zoom = 2.5f64;
    }
    (*s).magnifier_shape = (GetPrivateProfileIntW(
        (windows_sys::w!("Magnifier") as *mut u16),
        (windows_sys::w!("Shape") as *mut u16),
        MAG_SQUARE,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).dual_monitor_preview = GetPrivateProfileIntW(
        (windows_sys::w!("Advanced") as *mut u16),
        (windows_sys::w!("DualMonitor") as *mut u16),
        0i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).allow_dual_instances = GetPrivateProfileIntW(
        (windows_sys::w!("Advanced") as *mut u16),
        (windows_sys::w!("DualInstances") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).esc_to_exit = GetPrivateProfileIntW(
        (windows_sys::w!("General") as *mut u16),
        (windows_sys::w!("EscToExit") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).default_jpeg_quality = (GetPrivateProfileIntW(
        (windows_sys::w!("Advanced") as *mut u16),
        (windows_sys::w!("JpegQuality") as *mut u16),
        90i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).preserve_exif = GetPrivateProfileIntW(
        (windows_sys::w!("Advanced") as *mut u16),
        (windows_sys::w!("PreserveExif") as *mut u16),
        1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    (*s).default_resample = (GetPrivateProfileIntW(
        (windows_sys::w!("Advanced") as *mut u16),
        (windows_sys::w!("DefaultResample") as *mut u16),
        RESAMPLE_LANCZOS3,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    (*s).fav_count = (GetPrivateProfileIntW(
        (windows_sys::w!("Favorites") as *mut u16),
        (windows_sys::w!("Count") as *mut u16),
        0i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    if (*s).fav_count > 16i32 {
        (*s).fav_count = 16i32;
    }
    {
        let mut i: i32 = 0i32;
        while i < (*s).fav_count {
            {
                let mut key: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                _snwprintf_s(
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    32u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Fav%d") as *mut u16),
                    i,
                );
                GetPrivateProfileStringW(
                    (windows_sys::w!("Favorites") as *mut u16),
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    (windows_sys::w!("") as *mut u16),
                    std::ptr::addr_of_mut!((*s).favorites[i as usize]) as *mut u16,
                    260u32,
                    std::ptr::addr_of_mut!(ini) as *mut u16,
                );
            }
            i += 1;
        }
    }
    let mut ec: i32 = (GetPrivateProfileIntW(
        (windows_sys::w!("Editors") as *mut u16),
        (windows_sys::w!("Count") as *mut u16),
        -1i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    )) as i32;
    if ec >= 0i32 {
        if ec > 8i32 {
            ec = 8i32;
        }
        (*s).editor_count = ec;
        {
            let mut i: i32 = 0i32;
            while i < ec {
                {
                    let mut k1: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                    let mut k2: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                    let mut k3: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(k1) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("Name%d") as *mut u16),
                        i,
                    );
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(k2) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("Exe%d") as *mut u16),
                        i,
                    );
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(k3) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("Args%d") as *mut u16),
                        i,
                    );
                    GetPrivateProfileStringW(
                        (windows_sys::w!("Editors") as *mut u16),
                        std::ptr::addr_of_mut!(k1) as *mut u16,
                        (windows_sys::w!("") as *mut u16),
                        std::ptr::addr_of_mut!((*s).editors[i as usize].name) as *mut u16,
                        64u32,
                        std::ptr::addr_of_mut!(ini) as *mut u16,
                    );
                    GetPrivateProfileStringW(
                        (windows_sys::w!("Editors") as *mut u16),
                        std::ptr::addr_of_mut!(k2) as *mut u16,
                        (windows_sys::w!("") as *mut u16),
                        std::ptr::addr_of_mut!((*s).editors[i as usize].exe_path) as *mut u16,
                        260u32,
                        std::ptr::addr_of_mut!(ini) as *mut u16,
                    );
                    GetPrivateProfileStringW(
                        (windows_sys::w!("Editors") as *mut u16),
                        std::ptr::addr_of_mut!(k3) as *mut u16,
                        (windows_sys::w!("\"{file}\"") as *mut u16),
                        std::ptr::addr_of_mut!((*s).editors[i as usize].args) as *mut u16,
                        128u32,
                        std::ptr::addr_of_mut!(ini) as *mut u16,
                    );
                }
                i += 1;
            }
        }
    }
    (*s).has_win_placement = GetPrivateProfileIntW(
        (windows_sys::w!("Window") as *mut u16),
        (windows_sys::w!("HasPlacement") as *mut u16),
        0i32,
        std::ptr::addr_of_mut!(ini) as *mut u16,
    ) != 0u32;
    if (*s).has_win_placement {
        (*s).win_x = (GetPrivateProfileIntW(
            (windows_sys::w!("Window") as *mut u16),
            (windows_sys::w!("X") as *mut u16),
            2147483648u32 as i32,
            std::ptr::addr_of_mut!(ini) as *mut u16,
        )) as i32;
        (*s).win_y = (GetPrivateProfileIntW(
            (windows_sys::w!("Window") as *mut u16),
            (windows_sys::w!("Y") as *mut u16),
            2147483648u32 as i32,
            std::ptr::addr_of_mut!(ini) as *mut u16,
        )) as i32;
        (*s).win_w = (GetPrivateProfileIntW(
            (windows_sys::w!("Window") as *mut u16),
            (windows_sys::w!("Width") as *mut u16),
            1340i32,
            std::ptr::addr_of_mut!(ini) as *mut u16,
        )) as i32;
        (*s).win_h = (GetPrivateProfileIntW(
            (windows_sys::w!("Window") as *mut u16),
            (windows_sys::w!("Height") as *mut u16),
            840i32,
            std::ptr::addr_of_mut!(ini) as *mut u16,
        )) as i32;
        (*s).win_maximized = GetPrivateProfileIntW(
            (windows_sys::w!("Window") as *mut u16),
            (windows_sys::w!("Maximized") as *mut u16),
            0i32,
            std::ptr::addr_of_mut!(ini) as *mut u16,
        ) != 0u32;
        if (*s).win_w < 640i32 {
            (*s).win_w = 640i32;
        }
        if (*s).win_h < 420i32 {
            (*s).win_h = 420i32;
        }
    }
}

pub unsafe extern "C" fn wbuf_append(b: *mut WBuf, s: *mut u16) {
    if ((b).is_null()) || ((s).is_null()) {
        return;
    }
    let slen: u64 = wcslen(s);
    if (((*b).len + slen) + 1u64) > (*b).cap {
        let mut ncap: u64 = if (*b).cap != 0 {
            (*b).cap * 2u64
        } else {
            4096u64
        };
        while ncap < (((*b).len + slen) + 1u64) {
            ncap *= 2u64;
        }
        let nd: *mut u16 = (realloc(((*b).data) as *mut c_void, ncap * 2u64)) as *mut u16;
        if (nd).is_null() {
            return;
        }
        (*b).data = nd;
        (*b).cap = ncap;
    }
    memcpy(
        (((*b).data).wrapping_offset(((*b).len) as isize)) as *mut c_void,
        (s) as *mut c_void,
        (slen * 2u64) as usize,
    );
    (*b).len += slen;
    (*((*b).data).offset(((*b).len) as isize)) = 0u16;
}

pub unsafe extern "C" fn wbuf_kv_str(b: *mut WBuf, k: *mut u16, v: *mut u16) {
    wbuf_append(b, k);
    wbuf_append(b, (windows_sys::w!("=") as *mut u16));
    wbuf_append(
        b,
        if !(v).is_null() {
            v
        } else {
            (windows_sys::w!("") as *mut u16)
        },
    );
    wbuf_append(b, (windows_sys::w!("\r\n") as *mut u16));
}

pub unsafe extern "C" fn wbuf_kv_int(b: *mut WBuf, k: *mut u16, val: i32) {
    let mut tmp: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        64u64,
        (-1i32) as u64,
        (windows_sys::w!("%s=%d\r\n") as *mut u16),
        k,
        val,
    );
    wbuf_append(b, std::ptr::addr_of_mut!(tmp) as *mut u16);
}

pub unsafe extern "C" fn xsettings_save(s: *mut XSettings, override_data_dir: *mut u16) {
    let mut ini: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    get_ini_path(
        std::ptr::addr_of_mut!(ini) as *mut u16,
        260u64,
        override_data_dir,
    );
    let mut wb: WBuf = unsafe { std::mem::zeroed::<WBuf>() };
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("[General]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("ThemeMode") as *mut u16),
        (*s).theme_mode,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("AutoUpdateEnabled") as *mut u16),
        if (((*s).auto_update_enabled) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("EscToExit") as *mut u16),
        if (((*s).esc_to_exit) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_str(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("GitHubOwner") as *mut u16),
        std::ptr::addr_of_mut!((*s).github_owner) as *mut u16,
    );
    wbuf_kv_str(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("GitHubRepo") as *mut u16),
        std::ptr::addr_of_mut!((*s).github_repo) as *mut u16,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("UpdateIntervalHours") as *mut u16),
        (*s).update_check_interval_hours,
    );
    {
        let mut buf: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(buf) as *mut u16,
            64u64,
            (-1i32) as u64,
            (windows_sys::w!("%lld") as *mut u16),
            (*s).last_update_check_unix,
        );
        wbuf_kv_str(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("LastUpdateCheck") as *mut u16),
            std::ptr::addr_of_mut!(buf) as *mut u16,
        );
    }
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Browser]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("ThumbSize") as *mut u16),
        (*s).thumb_size,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("ShowFolders") as *mut u16),
        if (((*s).show_folders) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("ShowHidden") as *mut u16),
        if (((*s).show_hidden) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("SortField") as *mut u16),
        (*s).sort_field,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("SortDesc") as *mut u16),
        if (((*s).sort_desc) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_str(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("LastFolder") as *mut u16),
        std::ptr::addr_of_mut!((*s).last_folder) as *mut u16,
    );
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Viewer]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("WheelAction") as *mut u16),
        (*s).wheel_action,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("SingleClickActual") as *mut u16),
        if (((*s).single_click_actual_size) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("AutoRotateExif") as *mut u16),
        if (((*s).auto_rotate_exif) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("SmoothScaling") as *mut u16),
        if (((*s).smooth_scaling) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("FsShowFilename") as *mut u16),
        if (((*s).fs_show_filename) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("WrapNav") as *mut u16),
        if (((*s).wrap_navigation) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Magnifier]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("Enabled") as *mut u16),
        if (((*s).magnifier_enabled) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("Size") as *mut u16),
        (*s).magnifier_size,
    );
    {
        let mut buf: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(buf) as *mut u16,
            64u64,
            (-1i32) as u64,
            (windows_sys::w!("%.2f") as *mut u16),
            (*s).magnifier_zoom,
        );
        wbuf_kv_str(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("Zoom") as *mut u16),
            std::ptr::addr_of_mut!(buf) as *mut u16,
        );
    }
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("Shape") as *mut u16),
        (*s).magnifier_shape,
    );
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Advanced]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("DualMonitor") as *mut u16),
        if (((*s).dual_monitor_preview) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("DualInstances") as *mut u16),
        if (((*s).allow_dual_instances) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("JpegQuality") as *mut u16),
        (*s).default_jpeg_quality,
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("PreserveExif") as *mut u16),
        if (((*s).preserve_exif) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("DefaultResample") as *mut u16),
        (*s).default_resample,
    );
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Favorites]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("Count") as *mut u16),
        (*s).fav_count,
    );
    {
        let mut i: i32 = 0i32;
        while i < (*s).fav_count {
            {
                let mut key: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                _snwprintf_s(
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    32u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Fav%d") as *mut u16),
                    i,
                );
                wbuf_kv_str(
                    std::ptr::addr_of_mut!(wb),
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    std::ptr::addr_of_mut!((*s).favorites[i as usize]) as *mut u16,
                );
            }
            i += 1;
        }
    }
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Editors]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("Count") as *mut u16),
        (*s).editor_count,
    );
    {
        let mut i: i32 = 0i32;
        while i < (*s).editor_count {
            {
                let mut k1: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                let mut k2: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                let mut k3: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                _snwprintf_s(
                    std::ptr::addr_of_mut!(k1) as *mut u16,
                    32u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Name%d") as *mut u16),
                    i,
                );
                _snwprintf_s(
                    std::ptr::addr_of_mut!(k2) as *mut u16,
                    32u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Exe%d") as *mut u16),
                    i,
                );
                _snwprintf_s(
                    std::ptr::addr_of_mut!(k3) as *mut u16,
                    32u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Args%d") as *mut u16),
                    i,
                );
                wbuf_kv_str(
                    std::ptr::addr_of_mut!(wb),
                    std::ptr::addr_of_mut!(k1) as *mut u16,
                    std::ptr::addr_of_mut!((*s).editors[i as usize].name) as *mut u16,
                );
                wbuf_kv_str(
                    std::ptr::addr_of_mut!(wb),
                    std::ptr::addr_of_mut!(k2) as *mut u16,
                    std::ptr::addr_of_mut!((*s).editors[i as usize].exe_path) as *mut u16,
                );
                wbuf_kv_str(
                    std::ptr::addr_of_mut!(wb),
                    std::ptr::addr_of_mut!(k3) as *mut u16,
                    std::ptr::addr_of_mut!((*s).editors[i as usize].args) as *mut u16,
                );
            }
            i += 1;
        }
    }
    wbuf_append(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("\r\n[Window]\r\n") as *mut u16),
    );
    wbuf_kv_int(
        std::ptr::addr_of_mut!(wb),
        (windows_sys::w!("HasPlacement") as *mut u16),
        if (((*s).has_win_placement) as i32) != 0 {
            1i32
        } else {
            0i32
        },
    );
    if (*s).has_win_placement {
        wbuf_kv_int(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("X") as *mut u16),
            (*s).win_x,
        );
        wbuf_kv_int(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("Y") as *mut u16),
            (*s).win_y,
        );
        wbuf_kv_int(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("Width") as *mut u16),
            (*s).win_w,
        );
        wbuf_kv_int(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("Height") as *mut u16),
            (*s).win_h,
        );
        wbuf_kv_int(
            std::ptr::addr_of_mut!(wb),
            (windows_sys::w!("Maximized") as *mut u16),
            if (((*s).win_maximized) as i32) != 0 {
                1i32
            } else {
                0i32
            },
        );
    }
    WritePrivateProfileStringW(
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    let hf: *mut c_void = CreateFileW(
        std::ptr::addr_of_mut!(ini) as *mut u16,
        1073741824u32,
        0u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        2u32,
        128u32,
        std::ptr::null_mut::<c_void>(),
    );
    if hf != (((-1i32) as i64) as *mut c_void) {
        let mut bom: u16 = 65279u16;
        let mut wr: u32 = 0u32;
        WriteFile(
            hf,
            (std::ptr::addr_of_mut!(bom)) as *mut c_void,
            2u32,
            std::ptr::addr_of_mut!(wr),
            std::ptr::null_mut::<_OVERLAPPED>(),
        );
        if (!(wb.data).is_null()) && (wb.len > 0u64) {
            WriteFile(
                hf,
                (wb.data) as *mut c_void,
                (wb.len * 2u64) as u32,
                std::ptr::addr_of_mut!(wr),
                std::ptr::null_mut::<_OVERLAPPED>(),
            );
        }
        CloseHandle(hf);
    }
    WritePrivateProfileStringW(
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::addr_of_mut!(ini) as *mut u16,
    );
    free((wb.data) as *mut c_void);
}

pub unsafe extern "C" fn xsettings_set_portable(
    s: *mut XSettings,
    enabled: bool,
    override_app_dir: *mut u16,
) {
    let mut base: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if (!(override_app_dir).is_null())
        && (((*(override_app_dir).offset((0i32) as isize)) as i32) != 0)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(base) as *mut u16,
            260u64,
            override_app_dir,
        );
    } else {
        get_exe_dir(std::ptr::addr_of_mut!(base) as *mut u16, 260u64);
    }
    let mut marker: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(marker) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\portable.txt") as *mut u16),
        std::ptr::addr_of_mut!(base) as *mut u16,
    );
    if enabled {
        let f: *mut _iobuf = _wfopen(
            std::ptr::addr_of_mut!(marker) as *mut u16,
            (windows_sys::w!("wb") as *mut u16),
        );
        if !(f).is_null() {
            fputs(
                b"xImageRust Portable Mode Enabled\x0d\x0a\x00".as_ptr() as *mut i8,
                f,
            );
            fclose(f);
        }
    } else {
        DeleteFileW(std::ptr::addr_of_mut!(marker) as *mut u16);
    }
    (*s).portable_mode = enabled;
    let mut data_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    xsettings_get_data_dir(
        std::ptr::addr_of_mut!(data_dir) as *mut u16,
        260u64,
        std::ptr::addr_of_mut!(base) as *mut u16,
    );
    xsettings_save(s, std::ptr::addr_of_mut!(data_dir) as *mut u16);
}

pub unsafe extern "C" fn path_compare(
    unused: *mut c_void,
    n: i32,
    a: *mut c_void,
    m: i32,
    b: *mut c_void,
) -> i32 {
    {
        let _ = unused;
    };
    return CompareStringOrdinal((a) as *mut u16, n / 2i32, (b) as *mut u16, m / 2i32, 1i32) - 2i32;
}

pub unsafe extern "C" fn db_exec(sql: *mut i8) -> bool {
    return (!(global_db).is_null())
        && (sqlite3_exec(
            global_db,
            sql,
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<*mut i8>(),
        ) == 0i32);
}

pub unsafe extern "C" fn xdb_begin() -> bool {
    if !db_exec(b"BEGIN IMMEDIATE\x00".as_ptr() as *mut i8) {
        return false;
    }
    global_db_failed = false;
    return true;
}

pub unsafe extern "C" fn xdb_cancel() {
    db_exec(b"ROLLBACK\x00".as_ptr() as *mut i8);
}

pub unsafe extern "C" fn xdb_end() -> bool {
    if (!global_db_failed) && (((db_exec(b"COMMIT\x00".as_ptr() as *mut i8)) as i32) != 0) {
        return true;
    }
    xdb_cancel();
    return false;
}

pub unsafe extern "C" fn db_bind(st: *mut sqlite3_stmt, i: i32, path: *mut u16) -> bool {
    return (!(path).is_null())
        && (sqlite3_bind_text16(st, i, (path) as *mut c_void, -1i32, (-1i32) as *mut c_void)
            == 0i32);
}

pub unsafe extern "C" fn xdb_update(
    path: *mut u16,
    tagged: bool,
    mut rating: i32,
    order: i32,
    fields: i32,
) -> bool {
    if (global_put_meta).is_null() {
        return false;
    }
    if rating < 0i32 {
        rating = 0i32;
    }
    if rating > 5i32 {
        rating = 5i32;
    }
    let ok: bool = (((((((db_bind(global_put_meta, 1i32, path)) as i32) != 0)
        && (sqlite3_bind_int(global_put_meta, 2i32, tagged as i32) == 0i32))
        && (sqlite3_bind_int(global_put_meta, 3i32, rating) == 0i32))
        && (sqlite3_bind_int(global_put_meta, 4i32, order) == 0i32))
        && (sqlite3_bind_int(global_put_meta, 5i32, fields) == 0i32))
        && (sqlite3_step(global_put_meta) == 101i32);
    sqlite3_reset(global_put_meta);
    if !ok {
        global_db_failed = true;
    }
    return ok;
}

pub unsafe extern "C" fn xdb_set_meta(path: *mut u16, tagged: bool, rating: i32, order: i32) {
    xdb_update(path, tagged, rating, order, XDB_ALL);
}

pub unsafe extern "C" fn import_legacy(dir: *mut u16) -> bool {
    let mut st: *mut sqlite3_stmt = std::ptr::null_mut::<sqlite3_stmt>();
    if sqlite3_prepare_v2(
        global_db,
        b"PRAGMA user_version\x00".as_ptr() as *mut i8,
        -1i32,
        std::ptr::addr_of_mut!(st),
        std::ptr::null_mut::<*mut i8>(),
    ) != 0i32
    {
        return false;
    }
    let version: i32 = if sqlite3_step(st) == 100i32 {
        sqlite3_column_int(st, 0i32)
    } else {
        -1i32
    };
    sqlite3_finalize(st);
    if version != 0i32 {
        return version == 1i32;
    }
    let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if _snwprintf_s(
        std::ptr::addr_of_mut!(path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust_meta.db") as *mut u16),
        dir,
    ) < 0i32
    {
        return false;
    }
    let f: *mut _iobuf = _wfopen(
        std::ptr::addr_of_mut!(path) as *mut u16,
        (windows_sys::w!("rb") as *mut u16),
    );
    if (f).is_null() {
        return (*_errno()) == 2i32;
    }
    let mut header: [u32; 3] = unsafe { std::mem::zeroed::<[u32; 3]>() };
    let mut ok: bool = (((fread(
        (std::ptr::addr_of_mut!(header) as *mut u32) as *mut c_void,
        12u64,
        1u64,
        f,
    ) == 1u64)
        && (header[0] == 1481458754u32))
        && (header[1] == 1u32))
        && (header[2] <= 500000u32);
    let mut item: XFileMeta = unsafe { std::mem::zeroed::<XFileMeta>() };
    {
        let mut i: u32 = 0u32;
        while ((ok as i32) != 0) && (i < header[2]) {
            {
                ok = ((fread(
                    (std::ptr::addr_of_mut!(item)) as *mut c_void,
                    532u64,
                    1u64,
                    f,
                ) == 1u64)
                    && (!(wmemchr(
                        std::ptr::addr_of_mut!(item.file_path) as *mut u16,
                        0u16,
                        260u64,
                    ))
                    .is_null()))
                    && (((xdb_update(
                        std::ptr::addr_of_mut!(item.file_path) as *mut u16,
                        item.is_tagged,
                        item.rating,
                        item.custom_order,
                        XDB_ALL,
                    )) as i32)
                        != 0);
            }
            i += 1;
        }
    }
    fclose(f);
    return ok;
}

pub unsafe extern "C" fn xdb_init(data_dir: *mut u16) {
    'cleanup: {
        xdb_shutdown();
        CreateDirectoryW(data_dir, std::ptr::null_mut::<_SECURITY_ATTRIBUTES>());
        _snwprintf_s(
            std::ptr::addr_of_mut!(g_thumb_dir) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\thumbcache") as *mut u16),
            data_dir,
        );
        xthumb_cache_init(std::ptr::addr_of_mut!(g_thumb_dir) as *mut u16);
        let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if (_snwprintf_s(
            std::ptr::addr_of_mut!(path) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\xImageRust_meta.sqlite") as *mut u16),
            data_dir,
        ) < 0i32)
            || (sqlite3_open16(
                (std::ptr::addr_of_mut!(path) as *mut u16) as *mut c_void,
                std::ptr::addr_of_mut!(global_db),
            ) != 0i32)
        {
            break 'cleanup;
        }
        sqlite3_busy_timeout(global_db, 5000i32);
        if ((((((((sqlite3_create_collation16(global_db,((windows_sys::w!("winpath") as *mut u16)) as *mut c_void,4i32,std::ptr::null_mut::<c_void>(),(path_compare) as *mut c_void) != 0i32) || (!db_exec(b"PRAGMA page_size=4096; PRAGMA max_page_count=131072; PRAGMA auto_vacuum=FULL;PRAGMA journal_mode=DELETE; PRAGMA journal_size_limit=0;\x00".as_ptr() as *mut i8))) || (!xdb_begin())) || (!db_exec(b"CREATE TABLE IF NOT EXISTS meta(path TEXT PRIMARY KEY COLLATE winpath,tag INTEGER, rating INTEGER, position INTEGER) WITHOUT ROWID;CREATE TRIGGER IF NOT EXISTS prune_update AFTER UPDATE ON meta WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;CREATE TRIGGER IF NOT EXISTS prune_insert AFTER INSERT ON meta WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;\x00".as_ptr() as *mut i8))) || (sqlite3_prepare_v2(global_db,b"SELECT tag,rating,position FROM meta WHERE path=?1\x00".as_ptr() as *mut i8,-1i32,std::ptr::addr_of_mut!(global_get_meta),std::ptr::null_mut::<*mut i8>()) != 0i32)) || (sqlite3_prepare_v2(global_db,b"INSERT INTO meta VALUES(?1,?2,?3,?4) ON CONFLICT(path) DO UPDATE SET tag=CASE WHEN ?5&1 THEN ?2 ELSE tag END,rating=CASE WHEN ?5&2 THEN ?3 ELSE rating END,position=CASE WHEN ?5&4 THEN ?4 ELSE position END\x00".as_ptr() as *mut i8,-1i32,std::ptr::addr_of_mut!(global_put_meta),std::ptr::null_mut::<*mut i8>()) != 0i32)) || (!import_legacy(data_dir))) || (!db_exec(b"PRAGMA user_version=1\x00".as_ptr() as *mut i8))) || (!xdb_end()) {
break 'cleanup;
}
        return;
    }
    xdb_shutdown();
}

pub unsafe extern "C" fn xdb_shutdown() {
    xthumb_cache_shutdown();
    sqlite3_finalize(global_get_meta);
    sqlite3_finalize(global_put_meta);
    global_get_meta = {
        let value = std::ptr::null_mut::<sqlite3_stmt>();
        global_put_meta = value;
        value
    };
    sqlite3_close(global_db);
    global_db = std::ptr::null_mut::<sqlite3>();
}

pub unsafe extern "C" fn xdb_get_meta(
    file_path: *mut u16,
    tagged: *mut bool,
    rating: *mut i32,
    order: *mut i32,
) {
    let found: bool = ((!(global_get_meta).is_null())
        && (((db_bind(global_get_meta, 1i32, file_path)) as i32) != 0))
        && (sqlite3_step(global_get_meta) == 100i32);
    if !(tagged).is_null() {
        (*tagged) = ((found as i32) != 0) && (sqlite3_column_int(global_get_meta, 0i32) != 0);
    }
    if !(rating).is_null() {
        (*rating) = if (found as i32) != 0 {
            sqlite3_column_int(global_get_meta, 1i32)
        } else {
            0i32
        };
    }
    if !(order).is_null() {
        (*order) = if (found as i32) != 0 {
            sqlite3_column_int(global_get_meta, 2i32)
        } else {
            0i32
        };
    }
    if !(global_get_meta).is_null() {
        sqlite3_reset(global_get_meta);
    }
}

pub unsafe extern "C" fn change_path(path: *mut u16, new_path: *mut u16) {
    let mut st: *mut sqlite3_stmt = std::ptr::null_mut::<sqlite3_stmt>();
    let sql: *mut i8 = if !(new_path).is_null() {
        b"UPDATE OR REPLACE meta SET path=?2 WHERE path=?1\x00".as_ptr() as *mut i8
    } else {
        b"DELETE FROM meta WHERE path=?1\x00".as_ptr() as *mut i8
    };
    if (((((global_db).is_null())
        || (sqlite3_prepare_v2(
            global_db,
            sql,
            -1i32,
            std::ptr::addr_of_mut!(st),
            std::ptr::null_mut::<*mut i8>(),
        ) != 0i32))
        || (!db_bind(st, 1i32, path)))
        || ((!(new_path).is_null()) && (!db_bind(st, 2i32, new_path))))
        || (sqlite3_step(st) != 101i32)
    {
        global_db_failed = true;
    }
    sqlite3_finalize(st);
}

pub unsafe extern "C" fn xdb_rename_entry(old_path: *mut u16, new_path: *mut u16) {
    change_path(old_path, new_path);
}

pub unsafe extern "C" fn xdb_remove(path: *mut u16) {
    change_path(path, std::ptr::null_mut::<u16>());
}

pub unsafe extern "C" fn xdb_clear_thumb_cache() {
    xthumb_cache_clear();
}

pub unsafe extern "C" fn xsettings_installed_copy(repair: bool) -> bool {
    let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut exe: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut bytes: u32 = 520u32;
    if ((((RegGetValueW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        (windows_sys::w!("Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImageRust")
            as *mut u16),
        (windows_sys::w!("InstallLocation") as *mut u16),
        2u32,
        std::ptr::null_mut::<u32>(),
        (std::ptr::addr_of_mut!(dir) as *mut u16) as *mut c_void,
        std::ptr::addr_of_mut!(bytes),
    ) != 0i32)
        || (!(dir[0] != 0)))
        || (!(GetModuleFileNameW(
            std::ptr::null_mut::<HINSTANCE__>(),
            std::ptr::addr_of_mut!(exe) as *mut u16,
            260u32,
        ) != 0)))
        || (!(PathRemoveFileSpecW(std::ptr::addr_of_mut!(exe) as *mut u16) != 0)))
        || (_wcsicmp(
            std::ptr::addr_of_mut!(exe) as *mut u16,
            std::ptr::addr_of_mut!(dir) as *mut u16,
        ) != 0)
    {
        return false;
    }
    if !repair {
        return true;
    }
    let mut ver: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    bytes = 128u32;
    RegGetValueW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        (windows_sys::w!("Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImageRust")
            as *mut u16),
        (windows_sys::w!("DisplayVersion") as *mut u16),
        2u32,
        std::ptr::null_mut::<u32>(),
        (std::ptr::addr_of_mut!(ver) as *mut u16) as *mut c_void,
        std::ptr::addr_of_mut!(bytes),
    );
    if _wcsicmp(
        std::ptr::addr_of_mut!(ver) as *mut u16,
        (windows_sys::w!("1.5.0") as *mut u16),
    ) != 0
    {
        let mut progs: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut link: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut target: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        if ((((SHGetFolderPathW(
            std::ptr::null_mut::<HWND__>(),
            2i32,
            std::ptr::null_mut::<c_void>(),
            0u32,
            std::ptr::addr_of_mut!(progs) as *mut u16,
        ) >= 0i32)
            && (_snwprintf_s(
                std::ptr::addr_of_mut!(link) as *mut u16,
                260u64,
                (-1i32) as u64,
                (windows_sys::w!("%s\\xImageRust\\Uninstall xImageRust.lnk") as *mut u16),
                std::ptr::addr_of_mut!(progs) as *mut u16,
            ) > 0i32))
            && (_snwprintf_s(
                std::ptr::addr_of_mut!(target) as *mut u16,
                260u64,
                (-1i32) as u64,
                (windows_sys::w!("%s\\xImageRust-Uninstall.exe") as *mut u16),
                std::ptr::addr_of_mut!(dir) as *mut u16,
            ) > 0i32))
            && (PathFileExistsW(std::ptr::addr_of_mut!(link) as *mut u16) != 0))
            && (PathFileExistsW(std::ptr::addr_of_mut!(target) as *mut u16) != 0)
        {
            create_shortcut_lnk(
                std::ptr::addr_of_mut!(link) as *mut u16,
                std::ptr::addr_of_mut!(target) as *mut u16,
                std::ptr::addr_of_mut!(dir) as *mut u16,
                (windows_sys::w!("Uninstall xImageRust") as *mut u16),
                (windows_sys::w!("--uninstall") as *mut u16),
            );
        }
        RegSetKeyValueW(
            ((2147483649u32 as i32) as u64) as *mut HKEY__,
            (windows_sys::w!("Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImageRust")
                as *mut u16),
            (windows_sys::w!("DisplayVersion") as *mut u16),
            1u32,
            (windows_sys::w!("1.5.0") as *mut u16) as *mut c_void,
            12u32,
        );
    }
    return true;
}

pub unsafe extern "C" fn xsettings_register_file_assocs(
    override_exe_path: *mut u16,
    override_software_root: *mut u16,
) -> bool {
    let mut exe: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if (!(override_exe_path).is_null())
        && (((*(override_exe_path).offset((0i32) as isize)) as i32) != 0)
    {
        wcscpy_s(
            std::ptr::addr_of_mut!(exe) as *mut u16,
            260u64,
            override_exe_path,
        );
    } else {
        GetModuleFileNameW(
            std::ptr::null_mut::<HINSTANCE__>(),
            std::ptr::addr_of_mut!(exe) as *mut u16,
            260u32,
        );
    }
    let is_prod: bool = ((override_software_root).is_null())
        || (!((*(override_software_root).offset((0i32) as isize)) != 0));
    let root: *mut u16 = if (is_prod as i32) != 0 {
        (windows_sys::w!("Software") as *mut u16)
    } else {
        override_software_root
    };
    return xassoc_register_ex(std::ptr::addr_of_mut!(exe) as *mut u16, root, is_prod);
}

pub unsafe extern "C" fn xsettings_unregister_file_assocs(override_software_root: *mut u16) {
    let is_prod: bool = ((override_software_root).is_null())
        || (!((*(override_software_root).offset((0i32) as isize)) != 0));
    let root: *mut u16 = if (is_prod as i32) != 0 {
        (windows_sys::w!("Software") as *mut u16)
    } else {
        override_software_root
    };
    xassoc_unregister_ex(root, is_prod);
}

pub unsafe extern "C" fn xsettings_open_default_apps() -> bool {
    return xassoc_open_default_apps_ui();
}
