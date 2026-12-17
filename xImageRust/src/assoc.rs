use super::*;
pub unsafe extern "C" fn create_shortcut_lnk(
    lnk_path: *mut u16,
    target_exe: *mut u16,
    work_dir: *mut u16,
    desc: *mut u16,
    args: *mut u16,
) -> bool {
    let mut psl: *mut IShellLinkW = std::ptr::null_mut::<IShellLinkW>();
    if (CoCreateInstance(
        std::ptr::addr_of_mut!(CLSID_ShellLink),
        std::ptr::null_mut::<IUnknown>(),
        CLSCTX_INPROC_SERVER as u32,
        std::ptr::addr_of_mut!(IID_IShellLinkW),
        (std::ptr::addr_of_mut!(psl)) as *mut *mut c_void,
    ) < 0i32)
        || ((psl).is_null())
    {
        return false;
    }
    if ((std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IShellLinkW, *mut u16) -> i32>(
        (*(*psl).lpVtbl).SetPath,
    ))(psl, target_exe)
        < 0i32)
        || ((!(args).is_null())
            && ((std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IShellLinkW, *mut u16) -> i32,
            >((*(*psl).lpVtbl).SetArguments))(psl, args)
                < 0i32))
    {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IShellLinkW) -> u32>(
            (*(*psl).lpVtbl).Release,
        ))(psl);
        return false;
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IShellLinkW, *mut u16) -> i32>(
        (*(*psl).lpVtbl).SetWorkingDirectory,
    ))(psl, work_dir);
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IShellLinkW, *mut u16) -> i32>(
        (*(*psl).lpVtbl).SetDescription,
    ))(psl, desc);
    let mut ppf: *mut IPersistFile = std::ptr::null_mut::<IPersistFile>();
    let mut ok: bool = false;
    if ((std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IShellLinkW, *mut _GUID, *mut *mut c_void) -> i32,
    >((*(*psl).lpVtbl).QueryInterface))(
        psl,
        std::ptr::addr_of_mut!(IID_IPersistFile),
        (std::ptr::addr_of_mut!(ppf)) as *mut *mut c_void,
    ) >= 0i32)
        && (!(ppf).is_null())
    {
        ok = (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IPersistFile, *mut u16, i32) -> i32,
        >((*(*ppf).lpVtbl).Save))(ppf, lnk_path, 1i32)
            >= 0i32;
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IPersistFile) -> u32>(
            (*(*ppf).lpVtbl).Release,
        ))(ppf);
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IShellLinkW) -> u32>(
        (*(*psl).lpVtbl).Release,
    ))(psl);
    return ok;
}

pub static mut g_ximage_assoc_exts: [*mut u16; 48] = [
    (windows_sys::w!(".jpg") as *mut u16),
    (windows_sys::w!(".jpeg") as *mut u16),
    (windows_sys::w!(".jpe") as *mut u16),
    (windows_sys::w!(".jfif") as *mut u16),
    (windows_sys::w!(".png") as *mut u16),
    (windows_sys::w!(".bmp") as *mut u16),
    (windows_sys::w!(".dib") as *mut u16),
    (windows_sys::w!(".gif") as *mut u16),
    (windows_sys::w!(".webp") as *mut u16),
    (windows_sys::w!(".tif") as *mut u16),
    (windows_sys::w!(".tiff") as *mut u16),
    (windows_sys::w!(".heic") as *mut u16),
    (windows_sys::w!(".heif") as *mut u16),
    (windows_sys::w!(".avif") as *mut u16),
    (windows_sys::w!(".jxl") as *mut u16),
    (windows_sys::w!(".ico") as *mut u16),
    (windows_sys::w!(".cur") as *mut u16),
    (windows_sys::w!(".tga") as *mut u16),
    (windows_sys::w!(".pcx") as *mut u16),
    (windows_sys::w!(".psd") as *mut u16),
    (windows_sys::w!(".psb") as *mut u16),
    (windows_sys::w!(".jp2") as *mut u16),
    (windows_sys::w!(".wdp") as *mut u16),
    (windows_sys::w!(".jxr") as *mut u16),
    (windows_sys::w!(".dds") as *mut u16),
    (windows_sys::w!(".ppm") as *mut u16),
    (windows_sys::w!(".pgm") as *mut u16),
    (windows_sys::w!(".wmf") as *mut u16),
    (windows_sys::w!(".emf") as *mut u16),
    (windows_sys::w!(".svg") as *mut u16),
    (windows_sys::w!(".cr2") as *mut u16),
    (windows_sys::w!(".cr3") as *mut u16),
    (windows_sys::w!(".crw") as *mut u16),
    (windows_sys::w!(".nef") as *mut u16),
    (windows_sys::w!(".nrw") as *mut u16),
    (windows_sys::w!(".pef") as *mut u16),
    (windows_sys::w!(".raf") as *mut u16),
    (windows_sys::w!(".rwl") as *mut u16),
    (windows_sys::w!(".mrw") as *mut u16),
    (windows_sys::w!(".orf") as *mut u16),
    (windows_sys::w!(".srw") as *mut u16),
    (windows_sys::w!(".x3f") as *mut u16),
    (windows_sys::w!(".arw") as *mut u16),
    (windows_sys::w!(".sr2") as *mut u16),
    (windows_sys::w!(".srf") as *mut u16),
    (windows_sys::w!(".rw2") as *mut u16),
    (windows_sys::w!(".dng") as *mut u16),
    std::ptr::null_mut::<u16>(),
];

pub unsafe extern "C" fn xassoc_reg_set_sz(
    key: *mut HKEY__,
    name: *mut u16,
    val: *mut u16,
) -> bool {
    let bytes: u32 = ((wcslen(val) + 1u64) * 2u64) as u32;
    return RegSetValueExW(key, name, 0u32, 1u32, (val) as *mut u8, bytes) == 0i32;
}

pub unsafe extern "C" fn xassoc_write_sz_path(
    subkey: *mut u16,
    name: *mut u16,
    val: *mut u16,
) -> bool {
    let mut hk: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    if RegCreateKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        subkey,
        0u32,
        std::ptr::null_mut::<u16>(),
        0u32,
        (((131072i32 | 2i32) | 4i32) & (!1048576i32)) as u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        std::ptr::addr_of_mut!(hk),
        std::ptr::null_mut::<u32>(),
    ) != 0i32
    {
        return false;
    }
    let ok: bool = xassoc_reg_set_sz(hk, name, val);
    RegCloseKey(hk);
    return ok;
}

pub unsafe extern "C" fn xassoc_register_ex(
    exe_path: *mut u16,
    software_root: *mut u16,
    notify_shell: bool,
) -> bool {
    if ((((exe_path).is_null()) || (!((*(exe_path).offset((0i32) as isize)) != 0)))
        || ((software_root).is_null()))
        || (!((*(software_root).offset((0i32) as isize)) != 0))
    {
        return false;
    }
    let mut full_exe: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let n: u32 = GetFullPathNameW(
        exe_path,
        260u32,
        std::ptr::addr_of_mut!(full_exe) as *mut u16,
        std::ptr::null_mut::<*mut u16>(),
    );
    if (n == 0u32) || (n >= 260u32) {
        wcscpy_s(
            std::ptr::addr_of_mut!(full_exe) as *mut u16,
            260u64,
            exe_path,
        );
    }
    let mut exe_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    wcscpy_s(
        std::ptr::addr_of_mut!(exe_dir) as *mut u16,
        260u64,
        std::ptr::addr_of_mut!(full_exe) as *mut u16,
    );
    PathRemoveFileSpecW(std::ptr::addr_of_mut!(exe_dir) as *mut u16);
    let mut icon_val: [u16; 276] = unsafe { std::mem::zeroed::<[u16; 276]>() };
    let mut open_cmd: [u16; 292] = unsafe { std::mem::zeroed::<[u16; 292]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(icon_val) as *mut u16,
        (260i32 + 16i32) as u64,
        (-1i32) as u64,
        (windows_sys::w!("\"%s\",0") as *mut u16),
        std::ptr::addr_of_mut!(full_exe) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(open_cmd) as *mut u16,
        (260i32 + 32i32) as u64,
        (-1i32) as u64,
        (windows_sys::w!("\"%s\" \"%%1\"") as *mut u16),
        std::ptr::addr_of_mut!(full_exe) as *mut u16,
    );
    let mut key: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
    let mut ok: bool = true;
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.Image") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                std::ptr::null_mut::<u16>(),
                (windows_sys::w!("xImageRust Image") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("FriendlyTypeName") as *mut u16),
                (windows_sys::w!("xImageRust Image") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\%s\\DefaultIcon") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.Image") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                std::ptr::null_mut::<u16>(),
                std::ptr::addr_of_mut!(icon_val) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\%s\\shell\\open") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.Image") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("FriendlyAppName") as *mut u16),
                (windows_sys::w!("xImageRust") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("Icon") as *mut u16),
                std::ptr::addr_of_mut!(icon_val) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\%s\\shell\\open\\command") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.Image") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                std::ptr::null_mut::<u16>(),
                std::ptr::addr_of_mut!(open_cmd) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("FriendlyAppName") as *mut u16),
                (windows_sys::w!("xImageRust") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s\\DefaultIcon") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                std::ptr::null_mut::<u16>(),
                std::ptr::addr_of_mut!(icon_val) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s\\shell\\open") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("FriendlyAppName") as *mut u16),
                (windows_sys::w!("xImageRust") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("Icon") as *mut u16),
                std::ptr::addr_of_mut!(icon_val) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s\\shell\\open\\command") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                std::ptr::null_mut::<u16>(),
                std::ptr::addr_of_mut!(open_cmd) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    let mut hSup: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s\\SupportedTypes") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    if RegCreateKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
        0u32,
        std::ptr::null_mut::<u16>(),
        0u32,
        (((131072i32 | 2i32) | 4i32) & (!1048576i32)) as u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        std::ptr::addr_of_mut!(hSup),
        std::ptr::null_mut::<u32>(),
    ) == 0i32
    {
        {
            let mut i: i32 = 0i32;
            while !(g_ximage_assoc_exts[i as usize]).is_null() {
                {
                    xassoc_reg_set_sz(
                        hSup,
                        g_ximage_assoc_exts[i as usize],
                        (windows_sys::w!("") as *mut u16),
                    );
                }
                i += 1;
            }
        }
        RegCloseKey(hSup);
    } else {
        ok = false;
    }
    {
        let mut i: i32 = 0i32;
        while !(g_ximage_assoc_exts[i as usize]).is_null() {
            {
                let mut hOwp: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
                _snwprintf_s(
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    512u64,
                    (-1i32) as u64,
                    (windows_sys::w!("%s\\Classes\\%s\\OpenWithProgids") as *mut u16),
                    software_root,
                    g_ximage_assoc_exts[i as usize],
                );
                if RegCreateKeyExW(
                    ((2147483649u32 as i32) as u64) as *mut HKEY__,
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    0u32,
                    std::ptr::null_mut::<u16>(),
                    0u32,
                    (((131072i32 | 2i32) | 4i32) & (!1048576i32)) as u32,
                    std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
                    std::ptr::addr_of_mut!(hOwp),
                    std::ptr::null_mut::<u32>(),
                ) == 0i32
                {
                    RegSetValueExW(
                        hOwp,
                        (windows_sys::w!("xImageRust.Image") as *mut u16),
                        0u32,
                        0u32,
                        std::ptr::null_mut::<u8>(),
                        0u32,
                    );
                    RegCloseKey(hOwp);
                } else {
                    ok = false;
                }
            }
            i += 1;
        }
    }
    let mut cap_path: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(cap_path) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust\\Capabilities") as *mut u16),
        software_root,
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(cap_path) as *mut u16,
                (windows_sys::w!("ApplicationName") as *mut u16),
                (windows_sys::w!("xImageRust") as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(cap_path) as *mut u16,
                (windows_sys::w!("ApplicationDescription") as *mut u16),
                (windows_sys::w!(
                    "Lightning-fast native Windows image viewer, editor, and batch converter."
                ) as *mut u16),
            )) as i32)
                != 0);
        *place
    });
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(cap_path) as *mut u16,
                (windows_sys::w!("ApplicationIcon") as *mut u16),
                std::ptr::addr_of_mut!(icon_val) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    let mut hFA: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\FileAssociations") as *mut u16),
        std::ptr::addr_of_mut!(cap_path) as *mut u16,
    );
    if RegCreateKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
        0u32,
        std::ptr::null_mut::<u16>(),
        0u32,
        (((131072i32 | 2i32) | 4i32) & (!1048576i32)) as u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        std::ptr::addr_of_mut!(hFA),
        std::ptr::null_mut::<u32>(),
    ) == 0i32
    {
        {
            let mut i: i32 = 0i32;
            while !(g_ximage_assoc_exts[i as usize]).is_null() {
                {
                    xassoc_reg_set_sz(
                        hFA,
                        g_ximage_assoc_exts[i as usize],
                        (windows_sys::w!("xImageRust.Image") as *mut u16),
                    );
                }
                i += 1;
            }
        }
        RegCloseKey(hFA);
    } else {
        ok = false;
    }
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\RegisteredApplications") as *mut u16),
        software_root,
    );
    ({
        let place = std::ptr::addr_of_mut!(ok);
        *place = *place
            & (((xassoc_write_sz_path(
                std::ptr::addr_of_mut!(key) as *mut u16,
                (windows_sys::w!("xImageRust") as *mut u16),
                std::ptr::addr_of_mut!(cap_path) as *mut u16,
            )) as i32)
                != 0);
        *place
    });
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Microsoft\\Windows\\CurrentVersion\\App Paths\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    xassoc_write_sz_path(
        std::ptr::addr_of_mut!(key) as *mut u16,
        std::ptr::null_mut::<u16>(),
        std::ptr::addr_of_mut!(full_exe) as *mut u16,
    );
    if exe_dir[0] != 0 {
        xassoc_write_sz_path(
            std::ptr::addr_of_mut!(key) as *mut u16,
            (windows_sys::w!("Path") as *mut u16),
            std::ptr::addr_of_mut!(exe_dir) as *mut u16,
        );
    }
    if notify_shell {
        SHChangeNotify(
            134217728i32,
            0u32,
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<c_void>(),
        );
    }
    return ok;
}

pub unsafe extern "C" fn xassoc_unregister_ex(software_root: *mut u16, notify_shell: bool) {
    if ((software_root).is_null()) || (!((*(software_root).offset((0i32) as isize)) != 0)) {
        return;
    }
    let mut key: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
    let mut hk: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\RegisteredApplications") as *mut u16),
        software_root,
    );
    if RegOpenKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
        0u32,
        2u32,
        std::ptr::addr_of_mut!(hk),
    ) == 0i32
    {
        RegDeleteValueW(hk, (windows_sys::w!("xImageRust") as *mut u16));
        RegCloseKey(hk);
    }
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust\\Capabilities") as *mut u16),
        software_root,
    );
    RegDeleteTreeW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust") as *mut u16),
        software_root,
    );
    RegDeleteKeyW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.Image") as *mut u16),
    );
    RegDeleteTreeW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Classes\\Applications\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    RegDeleteTreeW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
    );
    {
        let mut i: i32 = 0i32;
        while !(g_ximage_assoc_exts[i as usize]).is_null() {
            {
                _snwprintf_s(
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    512u64,
                    (-1i32) as u64,
                    (windows_sys::w!("%s\\Classes\\%s\\OpenWithProgids") as *mut u16),
                    software_root,
                    g_ximage_assoc_exts[i as usize],
                );
                if RegOpenKeyExW(
                    ((2147483649u32 as i32) as u64) as *mut HKEY__,
                    std::ptr::addr_of_mut!(key) as *mut u16,
                    0u32,
                    2u32,
                    std::ptr::addr_of_mut!(hk),
                ) == 0i32
                {
                    RegDeleteValueW(hk, (windows_sys::w!("xImageRust.Image") as *mut u16));
                    RegCloseKey(hk);
                }
            }
            i += 1;
        }
    }
    _snwprintf_s(
        std::ptr::addr_of_mut!(key) as *mut u16,
        512u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Microsoft\\Windows\\CurrentVersion\\App Paths\\%s") as *mut u16),
        software_root,
        (windows_sys::w!("xImageRust.exe") as *mut u16),
    );
    RegDeleteTreeW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        std::ptr::addr_of_mut!(key) as *mut u16,
    );
    if notify_shell {
        SHChangeNotify(
            134217728i32,
            0u32,
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<c_void>(),
        );
    }
}

pub unsafe extern "C" fn xassoc_register(exe_path: *mut u16) -> bool {
    return xassoc_register_ex(exe_path, (windows_sys::w!("Software") as *mut u16), true);
}

pub unsafe extern "C" fn xassoc_unregister() {
    xassoc_unregister_ex((windows_sys::w!("Software") as *mut u16), true);
}

pub unsafe extern "C" fn xassoc_open_default_apps_ui() -> bool {
    let mut r: *mut HINSTANCE__ = ShellExecuteW(
        std::ptr::null_mut::<HWND__>(),
        (windows_sys::w!("open") as *mut u16),
        (windows_sys::w!("ms-settings:defaultapps?registeredAppUser=xImageRust") as *mut u16),
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        1i32,
    );
    if (r as i64) <= 32i64 {
        r = ShellExecuteW(
            std::ptr::null_mut::<HWND__>(),
            (windows_sys::w!("open") as *mut u16),
            (windows_sys::w!("ms-settings:defaultapps") as *mut u16),
            std::ptr::null_mut::<u16>(),
            std::ptr::null_mut::<u16>(),
            1i32,
        );
    }
    return (r as i64) > 32i64;
}
