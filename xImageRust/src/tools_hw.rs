use super::*;
pub unsafe extern "C" fn xcapture_rect(x: i32, y: i32, w: i32, h: i32) -> *mut XImage {
    if (w <= 0i32) || (h <= 0i32) {
        return std::ptr::null_mut::<XImage>();
    }
    let screen: *mut HDC__ = GetDC(std::ptr::null_mut::<HWND__>());
    let memdc: *mut HDC__ = CreateCompatibleDC(screen);
    let mut bmi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
    memset(
        (std::ptr::addr_of_mut!(bmi)) as *mut c_void,
        0i32,
        44u64 as usize,
    );
    bmi.bmiHeader.biSize = 40u32;
    bmi.bmiHeader.biWidth = w;
    bmi.bmiHeader.biHeight = -h;
    bmi.bmiHeader.biPlanes = 1u16;
    bmi.bmiHeader.biBitCount = 32u16;
    bmi.bmiHeader.biCompression = 0u32;
    let mut bits: *mut c_void = std::ptr::null_mut::<c_void>();
    let hbm: *mut HBITMAP__ = CreateDIBSection(
        memdc,
        std::ptr::addr_of_mut!(bmi),
        0u32,
        std::ptr::addr_of_mut!(bits),
        std::ptr::null_mut::<c_void>(),
        0u32,
    );
    let mut img: *mut XImage = std::ptr::null_mut::<XImage>();
    if (!(hbm).is_null()) && (!(bits).is_null()) {
        let old: *mut c_void = SelectObject(memdc, (hbm) as *mut c_void);
        BitBlt(
            memdc,
            0i32,
            0i32,
            w,
            h,
            screen,
            x,
            y,
            13369376u32 | 1073741824u32,
        );
        GdiFlush();
        img = ximg_create(w, h);
        if !(img).is_null() {
            memcpy(
                ((*img).bytes_mut().as_mut_ptr()) as *mut c_void,
                bits,
                ((((*img).stride) as u64) * (h as u64)) as usize,
            );
            for p in (*img).pixels_mut() {
                p[3] = 255;
            }
        }
        SelectObject(memdc, old);
        DeleteObject((hbm) as *mut c_void);
    }
    DeleteDC(memdc);
    ReleaseDC(std::ptr::null_mut::<HWND__>(), screen);
    return img;
}

pub unsafe extern "C" fn xcapture_primary_screen() -> *mut XImage {
    return xcapture_rect(0i32, 0i32, GetSystemMetrics(0i32), GetSystemMetrics(1i32));
}

pub unsafe extern "C" fn xcapture_all_monitors() -> *mut XImage {
    return xcapture_rect(
        GetSystemMetrics(76i32),
        GetSystemMetrics(77i32),
        GetSystemMetrics(78i32),
        GetSystemMetrics(79i32),
    );
}

pub unsafe extern "C" fn xcapture_active_window() -> *mut XImage {
    let fg: *mut HWND__ = GetForegroundWindow();
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    if (((!(fg).is_null()) && (GetWindowRect(fg, std::ptr::addr_of_mut!(rc)) != 0))
        && (rc.right > rc.left))
        && (rc.bottom > rc.top)
    {
        return xcapture_rect(rc.left, rc.top, rc.right - rc.left, rc.bottom - rc.top);
    }
    return xcapture_primary_screen();
}

pub unsafe extern "C" fn xcapture_freehand_polygon(
    screen_img: *mut XImage,
    pts: *mut tagPOINT,
    count: i32,
) -> *mut XImage {
    if (((screen_img).is_null()) || ((pts).is_null())) || (count < 3i32) {
        return ximg_clone(screen_img);
    }

    let image = &*screen_img;
    let points = std::slice::from_raw_parts(pts, count as usize);
    let min_x = points.iter().map(|p| p.x).min().unwrap().max(0);
    let min_y = points.iter().map(|p| p.y).min().unwrap().max(0);
    let max_x = points
        .iter()
        .map(|p| p.x)
        .max()
        .unwrap()
        .min(image.width - 1);
    let max_y = points
        .iter()
        .map(|p| p.y)
        .max()
        .unwrap()
        .min(image.height - 1);
    if min_x >= max_x || min_y >= max_y {
        return ximg_clone(screen_img);
    }
    let (w, h) = (max_x - min_x + 1, max_y - min_y + 1);
    let mut shifted = Vec::new();
    if shifted.try_reserve_exact(points.len()).is_err() {
        return std::ptr::null_mut();
    }
    shifted.extend(points.iter().map(|p| tagPOINT {
        x: p.x.saturating_sub(min_x),
        y: p.y.saturating_sub(min_y),
    }));
    let rgn = CreatePolygonRgn(shifted.as_mut_ptr(), count, 1);
    if rgn.is_null() {
        return std::ptr::null_mut();
    }
    let mut result = XImage::new(w, h);
    if let Some(dst) = result.as_mut() {
        for y in 0..h {
            let src = &image.row((min_y + y) as usize)[min_x as usize..];
            for (x, (p, q)) in dst.row_mut(y as usize).iter_mut().zip(src).enumerate() {
                if PtInRegion(rgn, x as i32, y) != 0 {
                    *p = *q
                }
            }
        }
    }
    DeleteObject(rgn.cast());
    image_handle(result)
}
pub unsafe extern "C" fn xscanner_acquire_page(owner: *mut HWND__) -> *mut XImage {
    {
        let _ = owner;
    };
    let mut clsid: _GUID = unsafe { std::mem::zeroed::<_GUID>() };
    if CLSIDFromProgID(
        (windows_sys::w!("WIA.CommonDialog") as *mut u16),
        std::ptr::addr_of_mut!(clsid),
    ) < 0i32
    {
        return std::ptr::null_mut::<XImage>();
    }
    let mut dlg: *mut IDispatch = std::ptr::null_mut::<IDispatch>();
    if (CoCreateInstance(
        std::ptr::addr_of_mut!(clsid),
        std::ptr::null_mut::<IUnknown>(),
        CLSCTX_INPROC_SERVER as u32,
        std::ptr::addr_of_mut!(IID_IDispatch),
        (std::ptr::addr_of_mut!(dlg)) as *mut *mut c_void,
    ) < 0i32)
        || ((dlg).is_null())
    {
        return std::ptr::null_mut::<XImage>();
    }
    let mut dispid: i32 = 0i32;
    let mut method: *mut u16 = (windows_sys::w!("ShowAcquireImage") as *mut u16);
    let mut result: *mut XImage = std::ptr::null_mut::<XImage>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IDispatch, *mut _GUID, *mut *mut u16, u32, u32, *mut i32) -> i32,
    >((*(*dlg).lpVtbl).GetIDsOfNames))(
        dlg,
        std::ptr::addr_of_mut!(GUID_NULL),
        std::ptr::addr_of_mut!(method),
        1u32,
        (0u32 << 16i32) | ((((1i32 << 10i32) | 0i32) as u16) as u32),
        std::ptr::addr_of_mut!(dispid),
    ) >= 0i32
    {
        let mut args: [tagVARIANT; 7] = unsafe { std::mem::zeroed::<[tagVARIANT; 7]>() };
        {
            let mut i: i32 = 0i32;
            while i < 7i32 {
                {
                    VariantInit((std::ptr::addr_of_mut!(args[i as usize])));
                }
                i += 1;
            }
        }
        args[6].inner0.inner0.vt = VT_I4 as u16;
        args[6].inner0.inner0.inner4.lVal = 1i32;
        args[5].inner0.inner0.vt = VT_I4 as u16;
        args[5].inner0.inner0.inner4.lVal = 1i32;
        args[4].inner0.inner0.vt = VT_I4 as u16;
        args[4].inner0.inner0.inner4.lVal = 131072i32;
        args[3].inner0.inner0.vt = VT_BSTR as u16;
        args[3].inner0.inner0.inner4.bstrVal =
            SysAllocString((windows_sys::w!("{B96B3CAF-0728-11D3-9D7B-0000F81EF32E}") as *mut u16));
        args[2].inner0.inner0.vt = VT_BOOL as u16;
        args[2].inner0.inner0.inner4.boolVal = 0i16;
        args[1].inner0.inner0.vt = VT_BOOL as u16;
        args[1].inner0.inner0.inner4.boolVal = (-1i32) as i16;
        args[0].inner0.inner0.vt = VT_BOOL as u16;
        args[0].inner0.inner0.inner4.boolVal = 0i16;
        let mut dp: tagDISPPARAMS = tagDISPPARAMS {
            rgvarg: (std::ptr::addr_of_mut!(args) as *mut tagVARIANT),
            rgdispidNamedArgs: std::ptr::null_mut::<i32>(),
            cArgs: 7u32,
            cNamedArgs: 0u32,
        };
        let mut ret: tagVARIANT = unsafe { std::mem::zeroed::<tagVARIANT>() };
        VariantInit(std::ptr::addr_of_mut!(ret));
        if (((std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IDispatch,
                i32,
                *mut _GUID,
                u32,
                u16,
                *mut tagDISPPARAMS,
                *mut tagVARIANT,
                *mut tagEXCEPINFO,
                *mut u32,
            ) -> i32,
        >((*(*dlg).lpVtbl).Invoke))(
            dlg,
            dispid,
            std::ptr::addr_of_mut!(GUID_NULL),
            (0u32 << 16i32) | ((((1i32 << 10i32) | 0i32) as u16) as u32),
            1u16,
            std::ptr::addr_of_mut!(dp),
            std::ptr::addr_of_mut!(ret),
            std::ptr::null_mut::<tagEXCEPINFO>(),
            std::ptr::null_mut::<u32>(),
        ) >= 0i32)
            && (((ret.inner0.inner0.vt) as i32) == VT_DISPATCH))
            && (!(ret.inner0.inner0.inner4.pdispVal).is_null())
        {
            let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            let mut scan_file: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
            _snwprintf_s(
                std::ptr::addr_of_mut!(scan_file) as *mut u16,
                260u64,
                (-1i32) as u64,
                (windows_sys::w!("%sxImageRust_scan_%u.png") as *mut u16),
                std::ptr::addr_of_mut!(tmp) as *mut u16,
                GetTickCount(),
            );
            DeleteFileW(std::ptr::addr_of_mut!(scan_file) as *mut u16);
            let mut save_id: i32 = 0i32;
            let mut save_name: *mut u16 = (windows_sys::w!("SaveFile") as *mut u16);
            if (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(
                    *mut IDispatch,
                    *mut _GUID,
                    *mut *mut u16,
                    u32,
                    u32,
                    *mut i32,
                ) -> i32,
            >((*(*ret.inner0.inner0.inner4.pdispVal).lpVtbl).GetIDsOfNames))(
                ret.inner0.inner0.inner4.pdispVal,
                std::ptr::addr_of_mut!(GUID_NULL),
                std::ptr::addr_of_mut!(save_name),
                1u32,
                (0u32 << 16i32) | ((((1i32 << 10i32) | 0i32) as u16) as u32),
                std::ptr::addr_of_mut!(save_id),
            ) >= 0i32
            {
                let mut sarg: tagVARIANT = unsafe { std::mem::zeroed::<tagVARIANT>() };
                VariantInit(std::ptr::addr_of_mut!(sarg));
                sarg.inner0.inner0.vt = VT_BSTR as u16;
                sarg.inner0.inner0.inner4.bstrVal =
                    SysAllocString(std::ptr::addr_of_mut!(scan_file) as *mut u16);
                let mut sdp: tagDISPPARAMS = tagDISPPARAMS {
                    rgvarg: std::ptr::addr_of_mut!(sarg),
                    rgdispidNamedArgs: std::ptr::null_mut::<i32>(),
                    cArgs: 1u32,
                    cNamedArgs: 0u32,
                };
                if (std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IDispatch,
                        i32,
                        *mut _GUID,
                        u32,
                        u16,
                        *mut tagDISPPARAMS,
                        *mut tagVARIANT,
                        *mut tagEXCEPINFO,
                        *mut u32,
                    ) -> i32,
                >((*(*ret.inner0.inner0.inner4.pdispVal).lpVtbl).Invoke))(
                    ret.inner0.inner0.inner4.pdispVal,
                    save_id,
                    std::ptr::addr_of_mut!(GUID_NULL),
                    (0u32 << 16i32) | ((((1i32 << 10i32) | 0i32) as u16) as u32),
                    1u16,
                    std::ptr::addr_of_mut!(sdp),
                    std::ptr::null_mut::<tagVARIANT>(),
                    std::ptr::null_mut::<tagEXCEPINFO>(),
                    std::ptr::null_mut::<u32>(),
                ) >= 0i32
                {
                    result = ximg_load(std::ptr::addr_of_mut!(scan_file) as *mut u16, 0i32, false);
                }
                VariantClear(std::ptr::addr_of_mut!(sarg));
                DeleteFileW(std::ptr::addr_of_mut!(scan_file) as *mut u16);
            }
            VariantClear(std::ptr::addr_of_mut!(ret));
        }
        VariantClear(std::ptr::addr_of_mut!(args[3]));
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IDispatch) -> u32>(
        (*(*dlg).lpVtbl).Release,
    ))(dlg);
    return result;
}

pub unsafe extern "C" fn xprint_images(
    owner: *mut HWND__,
    files: *mut *mut u16,
    count: i32,
    opts: *mut XPrintOpts,
) -> bool {
    if (((files).is_null()) || (count <= 0i32)) || ((opts).is_null()) {
        return false;
    }
    let mut pd: tagPDW = unsafe { std::mem::zeroed::<tagPDW>() };
    memset(
        (std::ptr::addr_of_mut!(pd)) as *mut c_void,
        0i32,
        120u64 as usize,
    );
    pd.lStructSize = 120u32;
    pd.hwndOwner = owner;
    pd.Flags = ((256i32 | 262144i32) | 8i32) as u32;
    pd.nCopies = 1u16;
    if (!(PrintDlgW(std::ptr::addr_of_mut!(pd)) != 0)) || ((pd.hDC).is_null()) {
        return false;
    }
    let hdc: *mut HDC__ = pd.hDC;
    let dpiX: i32 = GetDeviceCaps(hdc, 88i32);
    let dpiY: i32 = GetDeviceCaps(hdc, 90i32);
    let pageW: i32 = GetDeviceCaps(hdc, 8i32);
    let pageH: i32 = GetDeviceCaps(hdc, 10i32);
    let mx: i32 = ((*opts).margin_in * (dpiX as f64)) as i32;
    let my: i32 = ((*opts).margin_in * (dpiY as f64)) as i32;
    let mut di: _DOCINFOW = unsafe { std::mem::zeroed::<_DOCINFOW>() };
    memset(
        (std::ptr::addr_of_mut!(di)) as *mut c_void,
        0i32,
        40u64 as usize,
    );
    di.cbSize = 40i32;
    di.lpszDocName = (windows_sys::w!("xImageRust Print Job") as *mut u16);
    let mut ok: bool = false;
    if StartDocW(hdc, std::ptr::addr_of_mut!(di)) > 0i32 {
        let cols: i32 = if (*opts).cols < 1i32 {
            1i32
        } else {
            (*opts).cols
        };
        let rows: i32 = if (*opts).rows < 1i32 {
            1i32
        } else {
            (*opts).rows
        };
        let per_page: i32 = cols * rows;
        let mut idx: i32 = 0i32;
        let fnt: *mut HFONT__ = CreateFontW(
            -(dpiY / 7i32),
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
            0u32,
            0u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
        while idx < count {
            if StartPage(hdc) <= 0i32 {
                break;
            }
            let oldf: *mut c_void = SelectObject(hdc, (fnt) as *mut c_void);
            SetBkMode(hdc, 1i32);
            SetTextColor(hdc, ((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32));
            let top_pad: i32 = if (((*opts).header[0]) as i32) != 0 {
                dpiY / 3i32
            } else {
                0i32
            };
            let bot_pad: i32 = if (((*opts).footer[0]) as i32) != 0 {
                dpiY / 3i32
            } else {
                0i32
            };
            if (*opts).header[0] != 0 {
                TextOutW(
                    hdc,
                    mx,
                    my,
                    std::ptr::addr_of_mut!((*opts).header) as *mut u16,
                    (wcslen(std::ptr::addr_of_mut!((*opts).header) as *mut u16)) as i32,
                );
            }
            if (*opts).footer[0] != 0 {
                TextOutW(
                    hdc,
                    mx,
                    (pageH - my) - (dpiY / 5i32),
                    std::ptr::addr_of_mut!((*opts).footer) as *mut u16,
                    (wcslen(std::ptr::addr_of_mut!((*opts).footer) as *mut u16)) as i32,
                );
            }
            let availW: i32 = pageW - (mx * 2i32);
            let availH: i32 = ((pageH - (my * 2i32)) - top_pad) - bot_pad;
            let cellW: i32 = availW / cols;
            let cellH: i32 = availH / rows;
            {
                let mut slot: i32 = 0i32;
                while (slot < per_page) && (idx < count) {
                    {
                        let c: i32 = slot % cols;
                        let r: i32 = slot / cols;
                        let cx: i32 = (mx + (c * cellW)) + 10i32;
                        let cy: i32 = ((my + top_pad) + (r * cellH)) + 10i32;
                        let cw: i32 = cellW - 20i32;
                        let ch: i32 = (cellH - 20i32)
                            - (if (((*opts).print_filename) as i32) != 0 {
                                dpiY / 4i32
                            } else {
                                0i32
                            });
                        let im: *mut XImage = ximg_load(
                            *(files).offset((idx) as isize),
                            0i32,
                            g_settings.auto_rotate_exif,
                        );
                        if !(im).is_null() {
                            let sx: f64 = (cw as f64) / (((*im).width) as f64);
                            let sy: f64 = (ch as f64) / (((*im).height) as f64);
                            let sc: f64 = if (((*opts).fit_to_cell) as i32) != 0 {
                                if sx < sy {
                                    sx
                                } else {
                                    sy
                                }
                            } else {
                                if sx > sy {
                                    sx
                                } else {
                                    sy
                                }
                            };
                            let dw: i32 = ((((*im).width) as f64) * sc) as i32;
                            let dh: i32 = ((((*im).height) as f64) * sc) as i32;
                            let dx: i32 = cx + ((cw - dw) / 2i32);
                            let dy: i32 = cy + ((ch - dh) / 2i32);
                            ximg_draw_to_hdc_ex(hdc, im, dx, dy, dw, dh, true, false);
                            if (*opts).print_filename {
                                let fn_: *mut u16 =
                                    PathFindFileNameW(*(files).offset((idx) as isize));
                                TextOutW(hdc, cx, (cy + ch) + 4i32, fn_, (wcslen(fn_)) as i32);
                            }
                            ximg_free(im);
                        }
                    }
                    ({
                        ({
                            let place = std::ptr::addr_of_mut!(slot);
                            let prev = *place;
                            *place = prev + 1i32;
                            prev
                        });
                        {
                            let place = std::ptr::addr_of_mut!(idx);
                            let prev = *place;
                            *place = prev + 1i32;
                            prev
                        }
                    });
                }
            }
            SelectObject(hdc, oldf);
            EndPage(hdc);
        }
        DeleteObject((fnt) as *mut c_void);
        EndDoc(hdc);
        ok = true;
    }
    DeleteDC(hdc);
    if !(pd.hDevMode).is_null() {
        GlobalFree(pd.hDevMode);
    }
    if !(pd.hDevNames).is_null() {
        GlobalFree(pd.hDevNames);
    }
    return ok;
}

pub unsafe extern "C" fn xexternal_launch(ed: *mut XExternalEditor, file_path: *mut u16) -> bool {
    if ((((ed).is_null()) || (!((*ed).exe_path[0] != 0))) || ((file_path).is_null()))
        || (!((*(file_path).offset((0i32) as isize)) != 0))
    {
        return false;
    }
    let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    wcscpy_s(std::ptr::addr_of_mut!(dir) as *mut u16, 260u64, file_path);
    PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16);
    let mut args: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
    let tmpl: *mut u16 = if (((*ed).args[0]) as i32) != 0 {
        std::ptr::addr_of_mut!((*ed).args) as *mut u16
    } else {
        (windows_sys::w!("\"{file}\"") as *mut u16)
    };
    let mut pos: u64 = 0u64;
    {
        let mut i: u64 = 0u64;
        while (((*(tmpl).offset((i) as isize)) as i32) != 0) && ((pos + 1u64) < 1024u64) {
            {
                if _wcsnicmp(
                    (tmpl).wrapping_offset((i) as isize),
                    (windows_sys::w!("{file}") as *mut u16),
                    6u64,
                ) == 0i32
                {
                    {
                        let mut k: u64 = 0u64;
                        while (((*(file_path).offset((k) as isize)) as i32) != 0)
                            && ((pos + 1u64) < 1024u64)
                        {
                            {
                                args[({
                                    let place = std::ptr::addr_of_mut!(pos);
                                    let prev = *place;
                                    *place = prev + 1u64;
                                    prev
                                }) as usize] = *(file_path).offset((k) as isize);
                            }
                            k += 1;
                        }
                    }
                    i += 6u64;
                } else {
                    if _wcsnicmp(
                        (tmpl).wrapping_offset((i) as isize),
                        (windows_sys::w!("{dir}") as *mut u16),
                        5u64,
                    ) == 0i32
                    {
                        {
                            let mut k: u64 = 0u64;
                            while (((dir[k as usize]) as i32) != 0) && ((pos + 1u64) < 1024u64) {
                                {
                                    args[({
                                        let place = std::ptr::addr_of_mut!(pos);
                                        let prev = *place;
                                        *place = prev + 1u64;
                                        prev
                                    }) as usize] = dir[k as usize];
                                }
                                k += 1;
                            }
                        }
                        i += 5u64;
                    } else {
                        args[({
                            let place = std::ptr::addr_of_mut!(pos);
                            let prev = *place;
                            *place = prev + 1u64;
                            prev
                        }) as usize] = *(tmpl).offset(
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
    args[pos as usize] = 0u16;
    let res: *mut HINSTANCE__ = ShellExecuteW(
        std::ptr::null_mut::<HWND__>(),
        (windows_sys::w!("open") as *mut u16),
        std::ptr::addr_of_mut!((*ed).exe_path) as *mut u16,
        std::ptr::addr_of_mut!(args) as *mut u16,
        std::ptr::null_mut::<u16>(),
        1i32,
    );
    return (res as i64) > 32i64;
}
