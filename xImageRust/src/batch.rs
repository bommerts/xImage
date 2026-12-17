use super::*;
pub unsafe extern "C" fn get_stem(path: *mut u16, out: *mut u16, cap: u64) {
    let fn_: *mut u16 = PathFindFileNameW(path);
    wcscpy_s(
        out,
        cap,
        if !(fn_).is_null() {
            fn_
        } else {
            (windows_sys::w!("image") as *mut u16)
        },
    );
    PathRemoveExtensionW(out);
}

pub unsafe extern "C" fn xbatch_expand_template(
    tmpl: *mut u16,
    file_path: *mut u16,
    seq: i32,
    out_stem: *mut u16,
    cap: u64,
) {
    let mut orig: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    get_stem(file_path, std::ptr::addr_of_mut!(orig) as *mut u16, 260u64);
    let mut st: _SYSTEMTIME = unsafe { std::mem::zeroed::<_SYSTEMTIME>() };
    let mut fad: _WIN32_FILE_ATTRIBUTE_DATA =
        unsafe { std::mem::zeroed::<_WIN32_FILE_ATTRIBUTE_DATA>() };
    if GetFileAttributesExW(
        file_path,
        GetFileExInfoStandard,
        (std::ptr::addr_of_mut!(fad)) as *mut c_void,
    ) != 0
    {
        let mut lft: _FILETIME = unsafe { std::mem::zeroed::<_FILETIME>() };
        FileTimeToLocalFileTime(
            std::ptr::addr_of_mut!(fad.ftLastWriteTime),
            std::ptr::addr_of_mut!(lft),
        );
        FileTimeToSystemTime(std::ptr::addr_of_mut!(lft), std::ptr::addr_of_mut!(st));
    } else {
        GetLocalTime(std::ptr::addr_of_mut!(st));
    }
    let mut pos: u64 = 0u64;
    {
        let mut i: u64 = 0u64;
        while (((*(tmpl).offset((i) as isize)) as i32) != 0) && ((pos + 1u64) < cap) {
            {
                if (((*(tmpl).offset((i) as isize)) as i32) == 36i32)
                    && (((*(tmpl).offset((i + 1u64) as isize)) as i32) != 0)
                {
                    let c: u16 = towupper(*(tmpl).offset((i + 1u64) as isize));
                    let mut tok: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                    if (c as i32) == 78i32 {
                        wcscpy_s(
                            std::ptr::addr_of_mut!(tok) as *mut u16,
                            260u64,
                            std::ptr::addr_of_mut!(orig) as *mut u16,
                        );
                    } else {
                        if (c as i32) == 89i32 {
                            _snwprintf_s(
                                std::ptr::addr_of_mut!(tok) as *mut u16,
                                260u64,
                                (-1i32) as u64,
                                (windows_sys::w!("%04d") as *mut u16),
                                (st.wYear) as i32,
                            );
                        } else {
                            if (c as i32) == 77i32 {
                                _snwprintf_s(
                                    std::ptr::addr_of_mut!(tok) as *mut u16,
                                    260u64,
                                    (-1i32) as u64,
                                    (windows_sys::w!("%02d") as *mut u16),
                                    (st.wMonth) as i32,
                                );
                            } else {
                                if (c as i32) == 68i32 {
                                    _snwprintf_s(
                                        std::ptr::addr_of_mut!(tok) as *mut u16,
                                        260u64,
                                        (-1i32) as u64,
                                        (windows_sys::w!("%02d") as *mut u16),
                                        (st.wDay) as i32,
                                    );
                                } else {
                                    tok[0] = *(tmpl).offset((i) as isize);
                                    tok[1] = *(tmpl).offset((i + 1u64) as isize);
                                    tok[2] = 0u16;
                                }
                            }
                        }
                    }
                    {
                        let mut k: u64 = 0u64;
                        while (((tok[k as usize]) as i32) != 0) && ((pos + 1u64) < cap) {
                            {
                                (*(out_stem).offset(
                                    ({
                                        let place = std::ptr::addr_of_mut!(pos);
                                        let prev = *place;
                                        *place = prev + 1u64;
                                        prev
                                    }) as isize,
                                )) = tok[k as usize];
                            }
                            k += 1;
                        }
                    }
                    i += 2u64;
                } else {
                    if ((*(tmpl).offset((i) as isize)) as i32) == 35i32 {
                        let mut hashes: i32 = 0i32;
                        while ((*(tmpl).offset((i) as isize)) as i32) == 35i32 {
                            hashes += 1;
                            i += 1;
                        }
                        let mut num: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                        _snwprintf_s(
                            std::ptr::addr_of_mut!(num) as *mut u16,
                            32u64,
                            (-1i32) as u64,
                            (windows_sys::w!("%0*d") as *mut u16),
                            hashes,
                            seq,
                        );
                        {
                            let mut k: u64 = 0u64;
                            while (((num[k as usize]) as i32) != 0) && ((pos + 1u64) < cap) {
                                {
                                    (*(out_stem).offset(
                                        ({
                                            let place = std::ptr::addr_of_mut!(pos);
                                            let prev = *place;
                                            *place = prev + 1u64;
                                            prev
                                        }) as isize,
                                    )) = num[k as usize];
                                }
                                k += 1;
                            }
                        }
                    } else {
                        (*(out_stem).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = *(tmpl).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(i);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        );
                    }
                }
            }
        }
    }
    (*(out_stem).offset((pos) as isize)) = 0u16;
}

pub unsafe extern "C" fn xbatch_convert(
    files: *mut *mut u16,
    count: i32,
    opts: *mut XBatchConvertOpts,
    out_failed: *mut i32,
) -> i32 {
    let mut ok: i32 = 0i32;
    let mut fail: i32 = 0i32;
    if (((files).is_null()) || (count <= 0i32)) || ((opts).is_null()) {
        if !(out_failed).is_null() {
            (*out_failed) = 0i32;
        }
        return 0i32;
    }
    CreateDirectoryW(
        std::ptr::addr_of_mut!((*opts).out_dir) as *mut u16,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
    );
    {
        let mut i: i32 = 0i32;
        while i < count {
            'step1: {
                let mut img: *mut XImage = ximg_load(
                    *(files).offset((i) as isize),
                    0i32,
                    g_settings.auto_rotate_exif,
                );
                if (img).is_null() {
                    fail += 1;
                    break 'step1;
                }
                if ((*opts).rotate_deg % 360i32) != 0i32 {
                    let r: *mut XImage = xedit_rotate90(img, ((*opts).rotate_deg / 90i32) % 4i32);
                    if !(r).is_null() {
                        ximg_free(img);
                        img = r;
                    }
                }
                if (((((*opts).enable_resize) as i32) != 0) && ((*opts).resize_w > 0i32))
                    && ((*opts).resize_h > 0i32)
                {
                    let mut dw: i32 = (*opts).resize_w;
                    let mut dh: i32 = (*opts).resize_h;
                    if (*opts).keep_aspect {
                        let mut sc: f64 = (dw as f64) / (((*img).width) as f64);
                        let sc2: f64 = (dh as f64) / (((*img).height) as f64);
                        if sc2 < sc {
                            sc = sc2;
                        }
                        dw = ((((*img).width) as f64) * sc) as i32;
                        if dw < 1i32 {
                            dw = 1i32;
                        }
                        dh = ((((*img).height) as f64) * sc) as i32;
                        if dh < 1i32 {
                            dh = 1i32;
                        }
                    }
                    let r: *mut XImage = xedit_resize(img, dw, dh, (*opts).resample_alg);
                    if !(r).is_null() {
                        ximg_free(img);
                        img = r;
                    }
                }
                if (*opts).grayscale {
                    let r: *mut XImage = xedit_color_effect(img, COLOR_FX_GRAYSCALE);
                    if !(r).is_null() {
                        ximg_free(img);
                        img = r;
                    }
                } else {
                    if (*opts).sepia {
                        let r: *mut XImage = xedit_color_effect(img, COLOR_FX_SEPIA);
                        if !(r).is_null() {
                            ximg_free(img);
                            img = r;
                        }
                    }
                }
                if ((((*opts).enable_watermark) as i32) != 0)
                    && ((((*opts).watermark_text[0]) as i32) != 0)
                {
                    let mut wm: XAnnotation = unsafe { std::mem::zeroed::<XAnnotation>() };
                    memset(
                        (std::ptr::addr_of_mut!(wm)) as *mut c_void,
                        0i32,
                        304u64 as usize,
                    );
                    wm.tool = ANNOT_TEXT;
                    wm.x1 = ((*img).width / 25i32) + 8i32;
                    wm.y1 = (*img).height - (((*img).height / 12i32) + 24i32);
                    if wm.y1 < 8i32 {
                        wm.y1 = 8i32;
                    }
                    wm.color = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
                    wm.shadow = true;
                    wcscpy_s(
                        std::ptr::addr_of_mut!(wm.text) as *mut u16,
                        128u64,
                        std::ptr::addr_of_mut!((*opts).watermark_text) as *mut u16,
                    );
                    let r: *mut XImage =
                        xedit_render_annotations(img, std::ptr::addr_of_mut!(wm), 1i32);
                    if !(r).is_null() {
                        ximg_free(img);
                        img = r;
                    }
                }
                let mut stem: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut out_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                get_stem(
                    *(files).offset((i) as isize),
                    std::ptr::addr_of_mut!(stem) as *mut u16,
                    260u64,
                );
                let fmt: *mut u16 = if (((*opts).format[0]) as i32) == 46i32 {
                    (std::ptr::addr_of_mut!((*opts).format) as *mut u16)
                        .wrapping_offset((1i32) as isize)
                } else {
                    std::ptr::addr_of_mut!((*opts).format) as *mut u16
                };
                let n: i32 = _snwprintf_s(
                    std::ptr::addr_of_mut!(out_path) as *mut u16,
                    260u64,
                    (-1i32) as u64,
                    (windows_sys::w!("%s\\%s.%s") as *mut u16),
                    std::ptr::addr_of_mut!((*opts).out_dir) as *mut u16,
                    std::ptr::addr_of_mut!(stem) as *mut u16,
                    fmt,
                );
                if ((n > 0i32)
                    && (_wcsicmp(
                        *(files).offset((i) as isize),
                        std::ptr::addr_of_mut!(out_path) as *mut u16,
                    ) != 0i32))
                    && (((ximg_save_ex(
                        img,
                        std::ptr::addr_of_mut!(out_path) as *mut u16,
                        (*opts).quality,
                        (*opts).overwrite,
                    )) as i32)
                        != 0)
                {
                    ok += 1;
                } else {
                    fail += 1;
                }
                ximg_free(img);
            }
            i += 1;
        }
    }
    if !(out_failed).is_null() {
        (*out_failed) = fail;
    }
    return ok;
}

pub unsafe extern "C" fn replace_substr_inplace(
    str: *mut u16,
    cap: u64,
    find: *mut u16,
    repl: *mut u16,
) {
    if ((find).is_null()) || (!((*(find).offset((0i32) as isize)) != 0)) {
        return;
    }
    let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let flen: u64 = wcslen(find);
    let rlen: u64 = if !(repl).is_null() {
        wcslen(repl)
    } else {
        0u64
    };
    let mut opos: u64 = 0u64;
    {
        let mut i: u64 = 0u64;
        while (((*(str).offset((i) as isize)) as i32) != 0) && ((opos + 1u64) < cap) {
            {
                if _wcsnicmp((str).wrapping_offset((i) as isize), find, flen) == 0i32 {
                    {
                        let mut k: u64 = 0u64;
                        while (k < rlen) && ((opos + 1u64) < cap) {
                            {
                                out[({
                                    let place = std::ptr::addr_of_mut!(opos);
                                    let prev = *place;
                                    *place = prev + 1u64;
                                    prev
                                }) as usize] = *(repl).offset((k) as isize);
                            }
                            k += 1;
                        }
                    }
                    i += flen;
                } else {
                    out[({
                        let place = std::ptr::addr_of_mut!(opos);
                        let prev = *place;
                        *place = prev + 1u64;
                        prev
                    }) as usize] = *(str).offset(
                        ({
                            let place = std::ptr::addr_of_mut!(i);
                            let prev = *place;
                            *place = prev + 1u64;
                            prev
                        }) as isize,
                    );
                }
            }
        }
    }
    out[opos as usize] = 0u16;
    wcscpy_s(str, cap, std::ptr::addr_of_mut!(out) as *mut u16);
}

pub unsafe extern "C" fn xbatch_rename(
    files: *mut *mut u16,
    count: i32,
    opts: *mut XBatchRenameOpts,
    out_failed: *mut i32,
) -> i32 {
    let mut ok: i32 = 0i32;
    let mut fail: i32 = 0i32;
    if (((files).is_null()) || (count <= 0i32)) || ((opts).is_null()) {
        if !(out_failed).is_null() {
            (*out_failed) = 0i32;
        }
        return 0i32;
    }
    let plans: *mut RenPlan = (calloc(count as u64, 1562u64)) as *mut RenPlan;
    if (plans).is_null() {
        if !(out_failed).is_null() {
            (*out_failed) = count;
        }
        return 0i32;
    }
    let step: i32 = if (*opts).step < 1i32 {
        1i32
    } else {
        (*opts).step
    };
    if !xdb_begin() {
        free((plans) as *mut c_void);
        if !(out_failed).is_null() {
            (*out_failed) = count;
        }
        return 0i32;
    }
    {
        let mut i: i32 = 0i32;
        'repeat1: while i < count {
            'step1: {
                wcscpy_s(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).orig) as *mut u16,
                    260u64,
                    *(files).offset((i) as isize),
                );
                let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                wcscpy_s(
                    std::ptr::addr_of_mut!(dir) as *mut u16,
                    260u64,
                    *(files).offset((i) as isize),
                );
                PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
                let ext: *mut u16 = PathFindExtensionW(*(files).offset((i) as isize));
                let mut stem: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                xbatch_expand_template(
                    std::ptr::addr_of_mut!((*opts).tmpl) as *mut u16,
                    *(files).offset((i) as isize),
                    (*opts).start_num + (i * step),
                    std::ptr::addr_of_mut!(stem) as *mut u16,
                    260u64,
                );
                if (*opts).search[0] != 0 {
                    replace_substr_inplace(
                        std::ptr::addr_of_mut!(stem) as *mut u16,
                        260u64,
                        std::ptr::addr_of_mut!((*opts).search) as *mut u16,
                        std::ptr::addr_of_mut!((*opts).replace) as *mut u16,
                    );
                }
                if (*opts).case_mode == 1i32 {
                    _wcslwr_s(std::ptr::addr_of_mut!(stem) as *mut u16, 260u64);
                } else {
                    if (*opts).case_mode == 2i32 {
                        _wcsupr_s(std::ptr::addr_of_mut!(stem) as *mut u16, 260u64);
                    }
                }
                if (((!(stem[0] != 0))
                    || (!(wcspbrk(
                        std::ptr::addr_of_mut!(stem) as *mut u16,
                        (windows_sys::w!("\\/:*?\"<>|") as *mut u16),
                    ))
                    .is_null()))
                    || (_snwprintf_s(
                        std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).dest) as *mut u16,
                        260u64,
                        (-1i32) as u64,
                        (windows_sys::w!("%s\\%s%s") as *mut u16),
                        std::ptr::addr_of_mut!(dir) as *mut u16,
                        std::ptr::addr_of_mut!(stem) as *mut u16,
                        if !(ext).is_null() {
                            ext
                        } else {
                            (windows_sys::w!("") as *mut u16)
                        },
                    ) < 0i32))
                    || (_snwprintf_s(
                        std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp) as *mut u16,
                        260u64,
                        (-1i32) as u64,
                        (windows_sys::w!("%s\\.ximg_ren_%u_%d%s") as *mut u16),
                        std::ptr::addr_of_mut!(dir) as *mut u16,
                        GetTickCount(),
                        i,
                        if !(ext).is_null() {
                            ext
                        } else {
                            (windows_sys::w!("") as *mut u16)
                        },
                    ) < 0i32)
                {
                    fail += 1;
                    break 'repeat1;
                }
                if !(wcscmp(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).orig) as *mut u16,
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).dest) as *mut u16,
                ) != 0)
                {
                    break 'step1;
                }
                if !(MoveFileW(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).orig) as *mut u16,
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp) as *mut u16,
                ) != 0)
                {
                    fail += 1;
                    break 'repeat1;
                }
                (*(plans).offset((i) as isize)).moved = true;
                xdb_rename_entry(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).orig) as *mut u16,
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp) as *mut u16,
                );
            }
            i += 1;
        }
    }
    {
        let mut i: i32 = 0i32;
        'repeat2: while (!(fail != 0)) && (i < count) {
            'step2: {
                if !(*(plans).offset((i) as isize)).moved {
                    break 'step2;
                }
                if !(MoveFileW(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp) as *mut u16,
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).dest) as *mut u16,
                ) != 0)
                {
                    fail += 1;
                    break 'repeat2;
                }
                (*(plans).offset((i) as isize)).placed = true;
                xdb_rename_entry(
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp) as *mut u16,
                    std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).dest) as *mut u16,
                );
                ok += 1;
            }
            i += 1;
        }
    }
    if fail != 0 {
        xdb_cancel();
    }
    if (fail != 0) || (!xdb_end()) {
        {
            let mut i: i32 = 0i32;
            while i < count {
                {
                    if (*(plans).offset((i) as isize)).placed {
                        MoveFileW(
                            std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).dest)
                                as *mut u16,
                            std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp)
                                as *mut u16,
                        );
                    }
                }
                i += 1;
            }
        }
        {
            let mut i: i32 = 0i32;
            while i < count {
                {
                    if (*(plans).offset((i) as isize)).moved {
                        MoveFileW(
                            std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).temp)
                                as *mut u16,
                            std::ptr::addr_of_mut!((*(plans).offset((i) as isize)).orig)
                                as *mut u16,
                        );
                    }
                }
                i += 1;
            }
        }
        fail = count;
        ok = 0i32;
    }
    free((plans) as *mut c_void);
    if !(out_failed).is_null() {
        (*out_failed) = fail;
    }
    return ok;
}

pub unsafe extern "C" fn xcreate_contact_sheet_page(
    files: *mut *mut u16,
    count: i32,
    page_idx: i32,
    opts: *mut XContactSheetOpts,
) -> *mut XImage {
    if (((opts).is_null()) || ((*opts).page_w <= 0i32)) || ((*opts).page_h <= 0i32) {
        return std::ptr::null_mut::<XImage>();
    }
    let cols: i32 = if (*opts).cols < 1i32 {
        4i32
    } else {
        (*opts).cols
    };
    let rows: i32 = if (*opts).rows < 1i32 {
        5i32
    } else {
        (*opts).rows
    };
    let per_page: i32 = cols * rows;
    let screen: *mut HDC__ = GetDC(std::ptr::null_mut::<HWND__>());
    let dc: *mut HDC__ = CreateCompatibleDC(screen);
    let mut bmi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
    memset(
        (std::ptr::addr_of_mut!(bmi)) as *mut c_void,
        0i32,
        44u64 as usize,
    );
    bmi.bmiHeader.biSize = 40u32;
    bmi.bmiHeader.biWidth = (*opts).page_w;
    bmi.bmiHeader.biHeight = -(*opts).page_h;
    bmi.bmiHeader.biPlanes = 1u16;
    bmi.bmiHeader.biBitCount = 32u16;
    bmi.bmiHeader.biCompression = 0u32;
    let mut bits: *mut c_void = std::ptr::null_mut::<c_void>();
    let hbm: *mut HBITMAP__ = CreateDIBSection(
        dc,
        std::ptr::addr_of_mut!(bmi),
        0u32,
        std::ptr::addr_of_mut!(bits),
        std::ptr::null_mut::<c_void>(),
        0u32,
    );
    if ((hbm).is_null()) || ((bits).is_null()) {
        DeleteDC(dc);
        ReleaseDC(std::ptr::null_mut::<HWND__>(), screen);
        return std::ptr::null_mut::<XImage>();
    }
    let oldbm: *mut c_void = SelectObject(dc, (hbm) as *mut c_void);
    let bg: *mut HBRUSH__ = CreateSolidBrush((*opts).bg_color);
    let mut full: tagRECT = tagRECT {
        left: 0i32,
        top: 0i32,
        right: (*opts).page_w,
        bottom: (*opts).page_h,
    };
    FillRect(dc, std::ptr::addr_of_mut!(full), bg);
    DeleteObject((bg) as *mut c_void);
    SetBkMode(dc, 1i32);
    SetTextColor(dc, (*opts).text_color);
    let hdr_h: i32 = if (((*opts).header[0]) as i32) != 0 {
        ((*opts).page_h / 28i32) + 16i32
    } else {
        0i32
    };
    let ftr_h: i32 = if (((*opts).footer[0]) as i32) != 0 {
        ((*opts).page_h / 36i32) + 12i32
    } else {
        0i32
    };
    if (*opts).header[0] != 0 {
        let hf: *mut HFONT__ = CreateFontW(
            -((*opts).page_w / 46i32),
            0i32,
            0i32,
            0i32,
            700i32,
            0u32,
            0u32,
            0u32,
            1u32,
            0u32,
            0u32,
            5u32,
            0u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
        let of: *mut c_void = SelectObject(dc, (hf) as *mut c_void);
        TextOutW(
            dc,
            (*opts).margin,
            (*opts).margin / 2i32,
            std::ptr::addr_of_mut!((*opts).header) as *mut u16,
            (wcslen(std::ptr::addr_of_mut!((*opts).header) as *mut u16)) as i32,
        );
        SelectObject(dc, of);
        DeleteObject((hf) as *mut c_void);
    }
    let cf: *mut HFONT__ = CreateFontW(
        -(if ((*opts).page_w / 85i32) > 11i32 {
            (*opts).page_w / 85i32
        } else {
            11i32
        }),
        0i32,
        0i32,
        0i32,
        400i32,
        0u32,
        0u32,
        0u32,
        1u32,
        0u32,
        0u32,
        5u32,
        0u32,
        (windows_sys::w!("Segoe UI") as *mut u16),
    );
    let oldcf: *mut c_void = SelectObject(dc, (cf) as *mut c_void);
    let gx: i32 = (*opts).margin;
    let gy: i32 = (*opts).margin + hdr_h;
    let gw: i32 = (*opts).page_w - ((*opts).margin * 2i32);
    let gh: i32 = (((*opts).page_h - ((*opts).margin * 2i32)) - hdr_h) - ftr_h;
    let cell_w: i32 = (gw - ((*opts).spacing * (cols - 1i32))) / cols;
    let cell_h: i32 = (gh - ((*opts).spacing * (rows - 1i32))) / rows;
    let cap_h: i32 = if ((((*opts).show_names) as i32) != 0) || ((((*opts).show_dims) as i32) != 0)
    {
        32i32
    } else {
        0i32
    };
    let start: i32 = page_idx * per_page;
    let mut end: i32 = start + per_page;
    if end > count {
        end = count;
    }
    {
        let mut idx: i32 = start;
        while idx < end {
            {
                let slot: i32 = idx - start;
                let col: i32 = slot % cols;
                let row: i32 = slot / cols;
                let cx: i32 = gx + (col * (cell_w + (*opts).spacing));
                let cy: i32 = gy + (row * (cell_h + (*opts).spacing));
                let mut box_h: i32 = cell_h - cap_h;
                if box_h < 20i32 {
                    box_h = 20i32;
                }
                let im: *mut XImage = ximg_load(
                    *(files).offset((idx) as isize),
                    0i32,
                    g_settings.auto_rotate_exif,
                );
                if !(im).is_null() {
                    let mut sc: f64 = (cell_w as f64) / (((*im).width) as f64);
                    let sc2: f64 = (box_h as f64) / (((*im).height) as f64);
                    if sc2 < sc {
                        sc = sc2;
                    }
                    let dw: i32 = ((((*im).width) as f64) * sc) as i32;
                    let dh: i32 = ((((*im).height) as f64) * sc) as i32;
                    let dx: i32 = cx + ((cell_w - dw) / 2i32);
                    let dy: i32 = cy + ((box_h - dh) / 2i32);
                    if (*opts).drop_shadow {
                        let sh: *mut HBRUSH__ = CreateSolidBrush(
                            ((170i32 | (175i32 << 8i32)) as u32) | (185u32 << 16i32),
                        );
                        let mut sr: tagRECT = tagRECT {
                            left: (dx + 4i32),
                            top: (dy + 5i32),
                            right: ((dx + dw) + 4i32),
                            bottom: ((dy + dh) + 5i32),
                        };
                        FillRect(dc, std::ptr::addr_of_mut!(sr), sh);
                        DeleteObject((sh) as *mut c_void);
                    }
                    ximg_draw_to_hdc_ex(dc, im, dx, dy, dw, dh, true, false);
                    if ((((*opts).show_names) as i32) != 0) || ((((*opts).show_dims) as i32) != 0) {
                        let mut cap: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
                        let fn_: *mut u16 = PathFindFileNameW(*(files).offset((idx) as isize));
                        if ((((*opts).show_names) as i32) != 0)
                            && ((((*opts).show_dims) as i32) != 0)
                        {
                            _snwprintf_s(
                                std::ptr::addr_of_mut!(cap) as *mut u16,
                                256u64,
                                (-1i32) as u64,
                                (windows_sys::w!("%s\n%dx%d") as *mut u16),
                                fn_,
                                (*im).width,
                                (*im).height,
                            );
                        } else {
                            if (*opts).show_names {
                                wcscpy_s(std::ptr::addr_of_mut!(cap) as *mut u16, 256u64, fn_);
                            } else {
                                _snwprintf_s(
                                    std::ptr::addr_of_mut!(cap) as *mut u16,
                                    256u64,
                                    (-1i32) as u64,
                                    (windows_sys::w!("%dx%d") as *mut u16),
                                    (*im).width,
                                    (*im).height,
                                );
                            }
                        }
                        let mut tr: tagRECT = tagRECT {
                            left: cx,
                            top: ((cy + box_h) + 2i32),
                            right: (cx + cell_w),
                            bottom: (cy + cell_h),
                        };
                        DrawTextW(
                            dc,
                            std::ptr::addr_of_mut!(cap) as *mut u16,
                            -1i32,
                            std::ptr::addr_of_mut!(tr),
                            ((1i32 | 16i32) | 32768i32) as u32,
                        );
                    }
                    ximg_free(im);
                }
            }
            idx += 1;
        }
    }
    if (*opts).footer[0] != 0 {
        TextOutW(
            dc,
            (*opts).margin,
            ((*opts).page_h - ((*opts).margin / 2i32)) - 14i32,
            std::ptr::addr_of_mut!((*opts).footer) as *mut u16,
            (wcslen(std::ptr::addr_of_mut!((*opts).footer) as *mut u16)) as i32,
        );
    }
    SelectObject(dc, oldcf);
    DeleteObject((cf) as *mut c_void);
    GdiFlush();
    let res: *mut XImage = ximg_create((*opts).page_w, (*opts).page_h);
    if !(res).is_null() {
        memcpy(
            ((*res).bytes_mut().as_mut_ptr()) as *mut c_void,
            bits,
            ((((*res).stride) as u64) * (((*res).height) as u64)) as usize,
        );
    }
    SelectObject(dc, oldbm);
    DeleteObject((hbm) as *mut c_void);
    DeleteDC(dc);
    ReleaseDC(std::ptr::null_mut::<HWND__>(), screen);
    return res;
}

pub unsafe extern "C" fn xcreate_save_contact_sheet(
    files: *mut *mut u16,
    count: i32,
    opts: *mut XContactSheetOpts,
    out_path: *mut u16,
) -> bool {
    let per_page: i32 = (if (*opts).cols < 1i32 {
        4i32
    } else {
        (*opts).cols
    }) * (if (*opts).rows < 1i32 {
        5i32
    } else {
        (*opts).rows
    });
    let mut pages_cnt: i32 = ((count + per_page) - 1i32) / per_page;
    if pages_cnt < 1i32 {
        pages_cnt = 1i32;
    }
    let pages: *mut *mut XImage = (calloc(pages_cnt as u64, 8u64)) as *mut *mut XImage;
    if (pages).is_null() {
        return false;
    }
    {
        let mut p: i32 = 0i32;
        while p < pages_cnt {
            {
                (*(pages).offset((p) as isize)) = xcreate_contact_sheet_page(files, count, p, opts);
            }
            p += 1;
        }
    }
    let ext: *mut u16 = PathFindExtensionW(out_path);
    let mut ok: bool = false;
    if (!(ext).is_null()) && (_wcsicmp(ext, (windows_sys::w!(".pdf") as *mut u16)) == 0i32) {
        ok = ximg_save_pdf_pages(pages, pages_cnt, out_path, 92i32);
    } else {
        if pages_cnt == 1i32 {
            ok = ximg_save(*(pages).offset((0i32) as isize), out_path, 92i32);
        } else {
            let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            let mut stem: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            wcscpy_s(std::ptr::addr_of_mut!(dir) as *mut u16, 260u64, out_path);
            PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
            get_stem(out_path, std::ptr::addr_of_mut!(stem) as *mut u16, 260u64);
            ok = true;
            {
                let mut p: i32 = 0i32;
                while p < pages_cnt {
                    {
                        let mut pp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                        _snwprintf_s(
                            std::ptr::addr_of_mut!(pp) as *mut u16,
                            260u64,
                            (-1i32) as u64,
                            (windows_sys::w!("%s\\%s_page%d%s") as *mut u16),
                            std::ptr::addr_of_mut!(dir) as *mut u16,
                            std::ptr::addr_of_mut!(stem) as *mut u16,
                            p + 1i32,
                            if !(ext).is_null() {
                                ext
                            } else {
                                (windows_sys::w!(".png") as *mut u16)
                            },
                        );
                        if !ximg_save_ex(
                            *(pages).offset((p) as isize),
                            std::ptr::addr_of_mut!(pp) as *mut u16,
                            92i32,
                            false,
                        ) {
                            ok = false;
                        }
                    }
                    p += 1;
                }
            }
        }
    }
    {
        let mut p: i32 = 0i32;
        while p < pages_cnt {
            {
                ximg_free(*(pages).offset((p) as isize));
            }
            p += 1;
        }
    }
    free((pages) as *mut c_void);
    return ok;
}

pub unsafe fn xcreate_montage(
    files: *mut *mut u16,
    count: i32,
    opts: *mut XMontageOpts,
) -> *mut XImage {
    let Some(o) = opts.as_ref() else {
        return std::ptr::null_mut();
    };
    let paths = if count <= 0 {
        &[][..]
    } else if files.is_null() {
        return std::ptr::null_mut();
    } else {
        std::slice::from_raw_parts(files, count.min(24) as usize)
    };
    image_handle(image::montage(o, paths.len(), |i| {
        if paths[i].is_null() {
            return None;
        }
        let src = ximg_load(paths[i], 0, g_settings.auto_rotate_exif);
        // The decoder returns a unique owner. Drop it after resizing.
        (!src.is_null()).then(|| Box::from_raw(src))
    }))
}
pub unsafe extern "C" fn xcreate_set_wallpaper(image_path: *mut u16, style_mode: i32) -> bool {
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut wall: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
    _snwprintf_s(
        std::ptr::addr_of_mut!(wall) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%sxImageRust_wallpaper.bmp") as *mut u16),
        std::ptr::addr_of_mut!(tmp) as *mut u16,
    );
    let img: *mut XImage = ximg_load(image_path, 0i32, true);
    if (img).is_null() {
        return false;
    }
    let saved: bool = ximg_save(img, std::ptr::addr_of_mut!(wall) as *mut u16, 95i32);
    ximg_free(img);
    if !saved {
        return false;
    }
    let mut hKey: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    if RegOpenKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        (windows_sys::w!("Control Panel\\Desktop") as *mut u16),
        0u32,
        2u32,
        std::ptr::addr_of_mut!(hKey),
    ) == 0i32
    {
        let style: *mut u16 = if style_mode == 1i32 {
            (windows_sys::w!("6") as *mut u16)
        } else {
            if style_mode == 2i32 {
                (windows_sys::w!("0") as *mut u16)
            } else {
                (windows_sys::w!("10") as *mut u16)
            }
        };
        RegSetValueExW(
            hKey,
            (windows_sys::w!("WallpaperStyle") as *mut u16),
            0u32,
            1u32,
            (style) as *mut u8,
            ((wcslen(style) + 1u64) * 2u64) as u32,
        );
        RegSetValueExW(
            hKey,
            (windows_sys::w!("TileWallpaper") as *mut u16),
            0u32,
            1u32,
            (windows_sys::w!("0") as *mut u16) as *mut u8,
            4u32,
        );
        RegCloseKey(hKey);
    }
    return SystemParametersInfoW(
        20u32,
        0u32,
        (std::ptr::addr_of_mut!(wall) as *mut u16) as *mut c_void,
        (1i32 | 2i32) as u32,
    ) != 0i32;
}

pub unsafe extern "C" fn xcreate_export_email(
    files: *mut *mut u16,
    count: i32,
    max_dim: i32,
    quality: i32,
    out_dir: *mut u16,
    first_out_file: *mut u16,
) -> i32 {
    CreateDirectoryW(out_dir, std::ptr::null_mut::<_SECURITY_ATTRIBUTES>());
    let mut produced: i32 = 0i32;
    if !(first_out_file).is_null() {
        (*(first_out_file).offset((0i32) as isize)) = 0u16;
    }
    {
        let mut i: i32 = 0i32;
        while i < count {
            'step1: {
                let mut im: *mut XImage = ximg_load(
                    *(files).offset((i) as isize),
                    0i32,
                    g_settings.auto_rotate_exif,
                );
                if (im).is_null() {
                    break 'step1;
                }
                if (max_dim > 0i32) && (((*im).width > max_dim) || ((*im).height > max_dim)) {
                    let sc: f64 = (max_dim as f64)
                        / ((if (*im).width > (*im).height {
                            (*im).width
                        } else {
                            (*im).height
                        }) as f64);
                    let r: *mut XImage = xedit_resize(
                        im,
                        ((((*im).width) as f64) * sc) as i32,
                        ((((*im).height) as f64) * sc) as i32,
                        RESAMPLE_LANCZOS3,
                    );
                    if !(r).is_null() {
                        ximg_free(im);
                        im = r;
                    }
                }
                let mut stem: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                let mut dest: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                get_stem(
                    *(files).offset((i) as isize),
                    std::ptr::addr_of_mut!(stem) as *mut u16,
                    260u64,
                );
                _snwprintf_s(
                    std::ptr::addr_of_mut!(dest) as *mut u16,
                    260u64,
                    (-1i32) as u64,
                    (windows_sys::w!("%s\\%s_email.jpg") as *mut u16),
                    out_dir,
                    std::ptr::addr_of_mut!(stem) as *mut u16,
                );
                if ximg_save(im, std::ptr::addr_of_mut!(dest) as *mut u16, quality) {
                    if (produced == 0i32) && (!(first_out_file).is_null()) {
                        wcscpy_s(
                            first_out_file,
                            260u64,
                            std::ptr::addr_of_mut!(dest) as *mut u16,
                        );
                    }
                    produced += 1;
                }
                ximg_free(im);
            }
            i += 1;
        }
    }
    return produced;
}
