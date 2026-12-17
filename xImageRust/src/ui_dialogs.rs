use super::*;
pub unsafe extern "C" fn run_modal(owner: *mut HWND__, dlg: *mut HWND__) {
    xtheme_apply_window(dlg);
    ShowWindow(dlg, 5i32);
    SetForegroundWindow(dlg);
    UpdateWindow(dlg);
    if !(owner).is_null() {
        EnableWindow(owner, 0i32);
    }
    let mut msg: tagMSG = unsafe { std::mem::zeroed::<tagMSG>() };
    while (IsWindow(dlg) != 0)
        && (GetMessageW(
            std::ptr::addr_of_mut!(msg),
            std::ptr::null_mut::<HWND__>(),
            0u32,
            0u32,
        ) != 0)
    {
        if !(IsDialogMessageW(dlg, std::ptr::addr_of_mut!(msg)) != 0) {
            TranslateMessage(std::ptr::addr_of_mut!(msg));
            DispatchMessageW(std::ptr::addr_of_mut!(msg));
        }
    }
    if !(owner).is_null() {
        EnableWindow(owner, 1i32);
        if IsWindowVisible(owner) != 0 {
            SetForegroundWindow(owner);
        }
    }
}

pub unsafe extern "C" fn dlg_chk_is_checked(h: *mut HWND__) -> bool {
    return GetWindowLongPtrW(h, -21i32) == 2i64;
}

pub unsafe extern "C" fn handle_common_theme_msg(
    msg: u32,
    wp: u64,
    lp: i64,
    out: *mut i64,
) -> bool {
    if msg == 43u32 {
        xtheme_draw_button((lp) as *mut tagDRAWITEMSTRUCT);
        (*out) = 1i64;
        return true;
    }
    if ((msg == 273u32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 0i32)) && (lp != 0i64) {
        let ctrl: *mut HWND__ = (lp) as *mut HWND__;
        let tag: i64 = GetWindowLongPtrW(ctrl, -21i32);
        if (tag == 1i64) || (tag == 2i64) {
            SetWindowLongPtrW(ctrl, -21i32, (if tag == 2i64 { 1i32 } else { 2i32 }) as i64);
            InvalidateRect(ctrl, std::ptr::null_mut::<tagRECT>(), 0i32);
        }
        return false;
    }
    if (msg == 78u32) && (lp != 0i64) {
        let nm: *mut tagNMHDR = (lp) as *mut tagNMHDR;
        if ((*nm).code == ((0u32).wrapping_sub(0u32)).wrapping_sub(12u32))
            && (!((*nm).hwndFrom).is_null())
        {
            let mut cls: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            GetClassNameW(
                (*nm).hwndFrom,
                std::ptr::addr_of_mut!(cls) as *mut u16,
                32i32,
            );
            if _wcsicmp(
                std::ptr::addr_of_mut!(cls) as *mut u16,
                (windows_sys::w!("msctls_trackbar32") as *mut u16),
            ) == 0i32
            {
                let cd: *mut tagNMCUSTOMDRAWINFO = (lp) as *mut tagNMCUSTOMDRAWINFO;
                if (*cd).dwDrawStage == 1u32 {
                    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                    GetClientRect((*nm).hwndFrom, std::ptr::addr_of_mut!(rc));
                    FillRect((*cd).hdc, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
                    (*out) = 32i64;
                    return true;
                }
                if (*cd).dwDrawStage == ((65536i32 | 1i32) as u32) {
                    if (*cd).dwItemSpec == 3u64 {
                        let tr: tagRECT = (*cd).rc;
                        let cy: i32 = (tr.top + tr.bottom) / 2i32;
                        let mut bar: tagRECT = tagRECT {
                            left: tr.left,
                            top: (cy - 2i32),
                            right: tr.right,
                            bottom: (cy + 2i32),
                        };
                        let fb: *mut HBRUSH__ = CreateSolidBrush(g_theme.border);
                        FillRect((*cd).hdc, std::ptr::addr_of_mut!(bar), fb);
                        DeleteObject((fb) as *mut c_void);
                        (*out) = 4i64;
                        return true;
                    }
                    if (*cd).dwItemSpec == 2u64 {
                        let fb: *mut HBRUSH__ = CreateSolidBrush(g_theme.accent);
                        let bp: *mut HPEN__ = CreatePen(0i32, 1i32, g_theme.accent);
                        let ob: *mut c_void = SelectObject((*cd).hdc, (fb) as *mut c_void);
                        let op: *mut c_void = SelectObject((*cd).hdc, (bp) as *mut c_void);
                        RoundRect(
                            (*cd).hdc,
                            (*cd).rc.left + 1i32,
                            (*cd).rc.top + 1i32,
                            (*cd).rc.right - 1i32,
                            (*cd).rc.bottom - 1i32,
                            5i32,
                            5i32,
                        );
                        SelectObject((*cd).hdc, op);
                        SelectObject((*cd).hdc, ob);
                        DeleteObject((fb) as *mut c_void);
                        DeleteObject((bp) as *mut c_void);
                        (*out) = 4i64;
                        return true;
                    }
                }
            }
        }
    }
    if ((msg == 312u32) || (msg == 309u32)) || (msg == 310u32) {
        SetTextColor((wp) as *mut HDC__, g_theme.text_primary);
        SetBkColor((wp) as *mut HDC__, g_theme.win_bg);
        (*out) = (g_theme.br_win_bg) as i64;
        return true;
    }
    if (msg == 307u32) || (msg == 308u32) {
        SetTextColor((wp) as *mut HDC__, g_theme.text_primary);
        SetBkColor((wp) as *mut HDC__, g_theme.input_bg);
        (*out) = (g_theme.br_input_bg) as i64;
        return true;
    }
    return false;
}

pub unsafe extern "C" fn add_lbl(
    p: *mut HWND__,
    t: *mut u16,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("STATIC") as *mut u16),
        t,
        (1073741824i32 | 268435456i32) as u32,
        x,
        y,
        w,
        h,
        p,
        std::ptr::null_mut::<HMENU__>(),
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(c, 48u32, (g_theme.font_ui) as u64, 1i64);
    return c;
}

pub unsafe extern "C" fn add_edit(
    p: *mut HWND__,
    t: *mut u16,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
    extra: u32,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("EDIT") as *mut u16),
        t,
        (((((1073741824i32 | 268435456i32) | 8388608i32) | 65536i32) | 128i32) as u32) | extra,
        x,
        y,
        w,
        h,
        p,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(c, 48u32, (g_theme.font_ui) as u64, 1i64);
    xtheme_style_control(c, 0i32);
    return c;
}

pub unsafe extern "C" fn add_btn(
    p: *mut HWND__,
    t: *mut u16,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("BUTTON") as *mut u16),
        t,
        (((1073741824i32 | 268435456i32) | 65536i32) | 11i32) as u32,
        x,
        y,
        w,
        h,
        p,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(c, 48u32, (g_theme.font_ui) as u64, 1i64);
    return c;
}

pub unsafe extern "C" fn add_chk(
    p: *mut HWND__,
    t: *mut u16,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
    chk: bool,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("BUTTON") as *mut u16),
        t,
        (((1073741824i32 | 268435456i32) | 65536i32) | 11i32) as u32,
        x,
        y,
        w,
        h,
        p,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(c, 48u32, (g_theme.font_ui) as u64, 1i64);
    SetWindowLongPtrW(
        c,
        -21i32,
        (if (chk as i32) != 0 { 2i32 } else { 1i32 }) as i64,
    );
    return c;
}

pub unsafe extern "C" fn add_cmb(
    p: *mut HWND__,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("COMBOBOX") as *mut u16),
        (windows_sys::w!("") as *mut u16),
        ((((1073741824i32 | 268435456i32) | 65536i32) | 3i32) | 2097152i32) as u32,
        x,
        y,
        w,
        h,
        p,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(c, 48u32, (g_theme.font_ui) as u64, 1i64);
    xtheme_style_control(c, 1i32);
    return c;
}

pub unsafe extern "C" fn add_slider(
    p: *mut HWND__,
    id: i32,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
    mn: i32,
    mx: i32,
    val: i32,
) -> *mut HWND__ {
    let c: *mut HWND__ = CreateWindowExW(
        0u32,
        (windows_sys::w!("msctls_trackbar32") as *mut u16),
        (windows_sys::w!("") as *mut u16),
        (((1073741824i32 | 268435456i32) | 0i32) | 16i32) as u32,
        x,
        y,
        w,
        h,
        p,
        (id as i64) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    SendMessageW(
        c,
        (1024i32 + 6i32) as u32,
        1u64,
        ((((((mn as u64) & 65535u64) as u16) as u32)
            | (((((mx as u64) & 65535u64) as u16) as u32) << 16i32)) as i32) as i64,
    );
    SendMessageW(c, (1024i32 + 5i32) as u32, 1u64, val as i64);
    xtheme_style_control(c, 0i32);
    return c;
}

pub unsafe extern "C" fn register_dlg_class(cls: *mut u16, proc: *mut c_void) {
    let hInst: *mut HINSTANCE__ = GetModuleHandleW(std::ptr::null_mut::<u16>());
    let mut wc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(wc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    wc.cbSize = 80u32;
    wc.style = (2i32 | 1i32) as u32;
    wc.lpfnWndProc = proc;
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
    wc.lpszClassName = cls;
    RegisterClassExW(std::ptr::addr_of_mut!(wc));
}

pub unsafe extern "C" fn dlg_get_dpi(ref_wnd: *mut HWND__) -> u32 {
    let hUser: *mut HINSTANCE__ = GetModuleHandleW((windows_sys::w!("user32.dll") as *mut u16));
    if ((!(hUser).is_null()) && (!(ref_wnd).is_null())) && (IsWindow(ref_wnd) != 0) {
        let fn_: *mut c_void = GetProcAddress(hUser, b"GetDpiForWindow\x00".as_ptr() as *mut i8);
        if !(fn_).is_null() {
            let dpi: u32 = (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut HWND__) -> u32,
            >(fn_))(ref_wnd);
            if dpi >= 96u32 {
                return dpi;
            }
        }
    }
    let dc: *mut HDC__ = GetDC(std::ptr::null_mut::<HWND__>());
    let dpi: u32 = if !(dc).is_null() {
        (GetDeviceCaps(dc, 90i32)) as u32
    } else {
        96u32
    };
    if !(dc).is_null() {
        ReleaseDC(std::ptr::null_mut::<HWND__>(), dc);
    }
    return if dpi >= 96u32 { dpi } else { 96u32 };
}

pub unsafe extern "C" fn dlg_adjust_window_rect(
    rc: *mut tagRECT,
    style: u32,
    ex_style: u32,
    dpi: u32,
) {
    let hUser: *mut HINSTANCE__ = GetModuleHandleW((windows_sys::w!("user32.dll") as *mut u16));
    if !(hUser).is_null() {
        let fn_: *mut c_void =
            GetProcAddress(hUser, b"AdjustWindowRectExForDpi\x00".as_ptr() as *mut i8);
        if (!(fn_).is_null())
            && ((std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut tagRECT, u32, i32, u32, u32) -> i32,
            >(fn_))(rc, style, 0i32, ex_style, dpi)
                != 0)
        {
            return;
        }
    }
    AdjustWindowRectEx(rc, style, 0i32, ex_style);
}

pub unsafe extern "C" fn get_work_area(owner: *mut HWND__, out_work: *mut tagRECT) {
    let origin: tagPOINT = tagPOINT { x: 0i32, y: 0i32 };
    let mon: *mut HMONITOR__ = if (!(owner).is_null()) && (IsWindow(owner) != 0) {
        MonitorFromWindow(owner, 2u32)
    } else {
        MonitorFromPoint(origin, 1u32)
    };
    let mut mi: tagMONITORINFO = unsafe { std::mem::zeroed::<tagMONITORINFO>() };
    memset(
        (std::ptr::addr_of_mut!(mi)) as *mut c_void,
        0i32,
        40u64 as usize,
    );
    mi.cbSize = 40u32;
    if (!(mon).is_null()) && (GetMonitorInfoW(mon, std::ptr::addr_of_mut!(mi)) != 0) {
        (*out_work) = mi.rcWork;
        return;
    }
    (*out_work).left = 0i32;
    (*out_work).top = 0i32;
    (*out_work).right = GetSystemMetrics(0i32);
    (*out_work).bottom = GetSystemMetrics(1i32);
}

pub unsafe extern "C" fn center_rect(
    owner: *mut HWND__,
    w: i32,
    h: i32,
    ox: *mut i32,
    oy: *mut i32,
) {
    let mut work: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    get_work_area(owner, std::ptr::addr_of_mut!(work));
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    let mut x: i32 = 0;
    let mut y: i32 = 0;
    if ((((!(owner).is_null()) && (IsWindow(owner) != 0)) && (IsWindowVisible(owner) != 0))
        && (!(IsIconic(owner) != 0)))
        && (GetWindowRect(owner, std::ptr::addr_of_mut!(rc)) != 0)
    {
        x = rc.left + (((rc.right - rc.left) - w) / 2i32);
        y = rc.top + (((rc.bottom - rc.top) - h) / 2i32);
    } else {
        x = work.left + (((work.right - work.left) - w) / 2i32);
        y = work.top + (((work.bottom - work.top) - h) / 2i32);
    }
    if (x + w) > work.right {
        x = work.right - w;
    }
    if (y + h) > work.bottom {
        y = work.bottom - h;
    }
    if x < work.left {
        x = work.left;
    }
    if y < work.top {
        y = work.top;
    }
    (*ox) = x;
    (*oy) = y;
}

pub unsafe extern "C" fn create_modal_window(
    owner: *mut HWND__,
    cls: *mut u16,
    title: *mut u16,
    style: u32,
    mut ex_style: u32,
    client_w: i32,
    client_h: i32,
    min_client_w: i32,
    min_client_h: i32,
    clamp_to_work: bool,
) -> *mut HWND__ {
    if ((!(owner).is_null()) && (IsWindow(owner) != 0))
        && ((GetWindowLongPtrW(owner, -20i32) & 8i64) != 0)
    {
        ex_style |= 8u32;
    }
    let dpi: u32 = dlg_get_dpi(owner);
    let mut wr: tagRECT = tagRECT {
        left: 0i32,
        top: 0i32,
        right: client_w,
        bottom: client_h,
    };
    dlg_adjust_window_rect(std::ptr::addr_of_mut!(wr), style, ex_style, dpi);
    let nc_w: i32 = (wr.right - wr.left) - client_w;
    let nc_h: i32 = (wr.bottom - wr.top) - client_h;
    let mut target_cw: i32 = client_w;
    let mut target_ch: i32 = client_h;
    if clamp_to_work {
        let mut work: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        get_work_area(owner, std::ptr::addr_of_mut!(work));
        let max_cw: i32 = ((work.right - work.left) - nc_w) - 24i32;
        let max_ch: i32 = ((work.bottom - work.top) - nc_h) - 24i32;
        if (max_cw > 0i32) && (target_cw > max_cw) {
            target_cw = max_cw;
        }
        if (max_ch > 0i32) && (target_ch > max_ch) {
            target_ch = max_ch;
        }
        if (min_client_w > 0i32) && (target_cw < min_client_w) {
            target_cw = min_client_w;
        }
        if (min_client_h > 0i32) && (target_ch < min_client_h) {
            target_ch = min_client_h;
        }
    }
    let win_w: i32 = target_cw + nc_w;
    let win_h: i32 = target_ch + nc_h;
    let mut x: i32 = 0;
    let mut y: i32 = 0;
    center_rect(
        owner,
        win_w,
        win_h,
        std::ptr::addr_of_mut!(x),
        std::ptr::addr_of_mut!(y),
    );
    let dlg: *mut HWND__ = CreateWindowExW(
        ex_style,
        cls,
        title,
        style,
        x,
        y,
        win_w,
        win_h,
        owner,
        std::ptr::null_mut::<HMENU__>(),
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    if (dlg).is_null() {
        return std::ptr::null_mut::<HWND__>();
    }
    let mut cr: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    let mut actual_wr: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    if (GetClientRect(dlg, std::ptr::addr_of_mut!(cr)) != 0)
        && (GetWindowRect(dlg, std::ptr::addr_of_mut!(actual_wr)) != 0)
    {
        let dw: i32 = target_cw - cr.right;
        let dh: i32 = target_ch - cr.bottom;
        if (dw != 0i32) || (dh != 0i32) {
            let new_w: i32 = (actual_wr.right - actual_wr.left) + dw;
            let new_h: i32 = (actual_wr.bottom - actual_wr.top) + dh;
            center_rect(
                owner,
                new_w,
                new_h,
                std::ptr::addr_of_mut!(x),
                std::ptr::addr_of_mut!(y),
            );
            SetWindowPos(
                dlg,
                std::ptr::null_mut::<HWND__>(),
                x,
                y,
                new_w,
                new_h,
                (4i32 | 16i32) as u32,
            );
        }
    }
    return dlg;
}

pub unsafe extern "C" fn input_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut InputState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut InputState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if msg == 273u32 {
        if ((((wp & 65535u64) as u16) as i32) == 1i32) && (!(st).is_null()) {
            GetWindowTextW((*st).edit, (*st).buf, ((*st).cap) as i32);
            (*st).ok = true;
            DestroyWindow(hwnd);
            return 0i64;
        }
        if (((wp & 65535u64) as u16) as i32) == 2i32 {
            DestroyWindow(hwnd);
            return 0i64;
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_input_text(
    owner: *mut HWND__,
    title: *mut u16,
    prompt: *mut u16,
    buf: *mut u16,
    cap: u64,
) -> bool {
    register_dlg_class(
        (windows_sys::w!("xImgInputDlg") as *mut u16),
        (input_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgInputDlg") as *mut u16),
        title,
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        408i32,
        124i32,
        0i32,
        0i32,
        false,
    );
    let mut st: InputState = InputState {
        buf: buf,
        cap: cap,
        ok: false,
        edit: std::ptr::null_mut::<HWND__>(),
    };
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    add_lbl(dlg, prompt, 14i32, 14i32, 380i32, 20i32);
    st.edit = add_edit(dlg, buf, 101i32, 14i32, 38i32, 380i32, 26i32, 0u32);
    add_btn(
        dlg,
        (windows_sys::w!("OK") as *mut u16),
        1i32,
        224i32,
        80i32,
        80i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        314i32,
        80i32,
        80i32,
        28i32,
    );
    SetFocus(st.edit);
    run_modal(owner, dlg);
    return st.ok;
}

pub unsafe extern "C" fn msgbox_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut MsgBoxState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut MsgBoxState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(dc, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let mut foot: tagRECT = tagRECT {
            left: 0i32,
            top: (*st).footer_y,
            right: rc.right,
            bottom: rc.bottom,
        };
        FillRect(dc, std::ptr::addr_of_mut!(foot), g_theme.br_toolbar_bg);
        let sep: *mut HPEN__ = CreatePen(0i32, 1i32, g_theme.border);
        let osep: *mut c_void = SelectObject(dc, (sep) as *mut c_void);
        MoveToEx(dc, 0i32, (*st).footer_y, std::ptr::null_mut::<tagPOINT>());
        LineTo(dc, rc.right, (*st).footer_y);
        SelectObject(dc, osep);
        DeleteObject((sep) as *mut c_void);
        let ic_flag: u32 = (*st).flags & 240u32;
        let mut badge_col: u32 = g_theme.accent;
        let mut glyph: *mut u16 = (windows_sys::w!("i") as *mut u16);
        if ic_flag == 16u32 {
            badge_col = g_theme.danger;
            glyph = (windows_sys::w!("!") as *mut u16);
        } else {
            if ic_flag == 48u32 {
                badge_col = g_theme.tag_badge;
                glyph = (windows_sys::w!("!") as *mut u16);
            } else {
                if ic_flag == 32u32 {
                    badge_col = g_theme.accent;
                    glyph = (windows_sys::w!("?") as *mut u16);
                }
            }
        }
        let bbr: *mut HBRUSH__ = CreateSolidBrush(badge_col);
        let bpn: *mut HPEN__ = CreatePen(0i32, 1i32, badge_col);
        let ob: *mut c_void = SelectObject(dc, (bbr) as *mut c_void);
        let op: *mut c_void = SelectObject(dc, (bpn) as *mut c_void);
        Ellipse(dc, 20i32, 22i32, 54i32, 56i32);
        SelectObject(dc, op);
        SelectObject(dc, ob);
        DeleteObject((bbr) as *mut c_void);
        DeleteObject((bpn) as *mut c_void);
        SetBkMode(dc, 1i32);
        SetTextColor(dc, ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32));
        let f_glyph: *mut HFONT__ = CreateFontW(
            -20i32,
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
            (0i32 | 32i32) as u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
        let ofg: *mut c_void = SelectObject(dc, (f_glyph) as *mut c_void);
        let mut grc: tagRECT = tagRECT {
            left: 20i32,
            top: 22i32,
            right: 54i32,
            bottom: 56i32,
        };
        DrawTextW(
            dc,
            glyph,
            -1i32,
            std::ptr::addr_of_mut!(grc),
            ((1i32 | 4i32) | 32i32) as u32,
        );
        SelectObject(dc, ofg);
        DeleteObject((f_glyph) as *mut c_void);
        SetTextColor(dc, g_theme.text_primary);
        let of: *mut c_void = SelectObject(dc, (g_theme.font_ui) as *mut c_void);
        let mut tr: tagRECT = (*st).text_rc;
        DrawTextW(
            dc,
            if !((*st).text).is_null() {
                (*st).text
            } else {
                (windows_sys::w!("") as *mut u16)
            },
            -1i32,
            std::ptr::addr_of_mut!(tr),
            ((0i32 | 16i32) | 2048i32) as u32,
        );
        SelectObject(dc, of);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 256u32) && (!(st).is_null()) {
        if (wp == 13u64) || (wp == 32u64) {
            (*st).result = (*st).default_result;
            DestroyWindow(hwnd);
            return 0i64;
        }
        if wp == 27u64 {
            (*st).result = (*st).cancel_result;
            DestroyWindow(hwnd);
            return 0i64;
        }
        if ((*st).flags & 15u32) == 4u32 {
            if wp == 89u64 {
                (*st).result = 6i32;
                DestroyWindow(hwnd);
                return 0i64;
            }
            if wp == 78u64 {
                (*st).result = 7i32;
                DestroyWindow(hwnd);
                return 0i64;
            }
        }
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if (((id == 1i32) || (id == 2i32)) || (id == 6i32)) || (id == 7i32) {
            (*st).result = id;
            DestroyWindow(hwnd);
            return 0i64;
        }
    }
    if (msg == 16u32) && (!(st).is_null()) {
        (*st).result = (*st).cancel_result;
        DestroyWindow(hwnd);
        return 0i64;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_msgbox(
    owner: *mut HWND__,
    text: *mut u16,
    title: *mut u16,
    flags: u32,
) -> i32 {
    register_dlg_class(
        (windows_sys::w!("xImgMsgBoxDlg") as *mut u16),
        (msgbox_proc) as *mut c_void,
    );
    let btn_type: u32 = flags & 15u32;
    let text_w: i32 = 360i32;
    let sdc: *mut HDC__ = GetDC(std::ptr::null_mut::<HWND__>());
    let of: *mut c_void = SelectObject(sdc, (g_theme.font_ui) as *mut c_void);
    let mut calc: tagRECT = tagRECT {
        left: 0i32,
        top: 0i32,
        right: text_w,
        bottom: 0i32,
    };
    DrawTextW(
        sdc,
        if !(text).is_null() {
            text
        } else {
            (windows_sys::w!("") as *mut u16)
        },
        -1i32,
        std::ptr::addr_of_mut!(calc),
        ((1024i32 | 16i32) | 2048i32) as u32,
    );
    SelectObject(sdc, of);
    ReleaseDC(std::ptr::null_mut::<HWND__>(), sdc);
    let mut body_h: i32 = calc.bottom - calc.top;
    if body_h < 40i32 {
        body_h = 40i32;
    }
    if body_h > 360i32 {
        body_h = 360i32;
    }
    let mut client_w: i32 = (((20i32 + 34i32) + 16i32) + text_w) + 24i32;
    if client_w < 380i32 {
        client_w = 380i32;
    }
    let footer_y: i32 = (22i32 + body_h) + 22i32;
    let client_h: i32 = footer_y + 52i32;
    let style: u32 = (2147483648u32 | 12582912u32) | 524288u32;
    let ex_style: u32 = 1u32;
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgMsgBoxDlg") as *mut u16),
        if !(title).is_null() {
            title
        } else {
            (windows_sys::w!("xImageRust") as *mut u16)
        },
        style,
        ex_style,
        client_w,
        client_h,
        0i32,
        0i32,
        false,
    );
    let mut st: MsgBoxState = unsafe { std::mem::zeroed::<MsgBoxState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        48u64 as usize,
    );
    st.text = text;
    st.flags = flags;
    st.footer_y = footer_y;
    st.text_rc.left = 70i32;
    st.text_rc.top = 22i32;
    st.text_rc.right = client_w - 22i32;
    st.text_rc.bottom = footer_y - 12i32;
    if btn_type == 3u32 {
        st.default_result = 6i32;
        st.cancel_result = {
            let value = 2i32;
            st.result = value;
            value
        };
        let save: *mut HWND__ = add_btn(
            dlg,
            (windows_sys::w!("Save") as *mut u16),
            6i32,
            client_w - 278i32,
            footer_y + 11i32,
            82i32,
            30i32,
        );
        add_btn(
            dlg,
            (windows_sys::w!("Discard") as *mut u16),
            7i32,
            client_w - 188i32,
            footer_y + 11i32,
            82i32,
            30i32,
        );
        add_btn(
            dlg,
            (windows_sys::w!("Cancel") as *mut u16),
            2i32,
            client_w - 98i32,
            footer_y + 11i32,
            82i32,
            30i32,
        );
        SetFocus(save);
    } else {
        if btn_type == 4u32 {
            st.default_result = 6i32;
            st.cancel_result = 7i32;
            st.result = 7i32;
            let b_yes: *mut HWND__ = add_btn(
                dlg,
                (windows_sys::w!("Yes") as *mut u16),
                6i32,
                client_w - 188i32,
                footer_y + 11i32,
                82i32,
                30i32,
            );
            add_btn(
                dlg,
                (windows_sys::w!("No") as *mut u16),
                7i32,
                client_w - 98i32,
                footer_y + 11i32,
                82i32,
                30i32,
            );
            SetFocus(b_yes);
        } else {
            if btn_type == 1u32 {
                st.default_result = 1i32;
                st.cancel_result = 2i32;
                st.result = 2i32;
                let b_ok: *mut HWND__ = add_btn(
                    dlg,
                    (windows_sys::w!("OK") as *mut u16),
                    1i32,
                    client_w - 188i32,
                    footer_y + 11i32,
                    82i32,
                    30i32,
                );
                add_btn(
                    dlg,
                    (windows_sys::w!("Cancel") as *mut u16),
                    2i32,
                    client_w - 98i32,
                    footer_y + 11i32,
                    82i32,
                    30i32,
                );
                SetFocus(b_ok);
            } else {
                st.default_result = 1i32;
                st.cancel_result = 1i32;
                st.result = 1i32;
                let b_ok: *mut HWND__ = add_btn(
                    dlg,
                    (windows_sys::w!("OK") as *mut u16),
                    1i32,
                    client_w - 98i32,
                    footer_y + 11i32,
                    82i32,
                    30i32,
                );
                SetFocus(b_ok);
            }
        }
    }
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    run_modal(owner, dlg);
    return st.result;
}

pub unsafe extern "C" fn xui_confirm_edits(owner: *mut HWND__, s: *mut XEditSession) -> bool {
    if !(*s).is_dirty {
        return true;
    }
    let mut msg: [u16; 340] = unsafe { std::mem::zeroed::<[u16; 340]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(msg) as *mut u16,
        680u64 / 2u64,
        (-1i32) as u64,
        (windows_sys::w!("Save changes to %s before continuing?") as *mut u16),
        PathFindFileNameW(std::ptr::addr_of_mut!((*s).source_path) as *mut u16),
    );
    let answer: i32 = xui_msgbox(
        owner,
        std::ptr::addr_of_mut!(msg) as *mut u16,
        (windows_sys::w!("Unsaved changes") as *mut u16),
        (3i32 | 48i32) as u32,
    );
    if answer == 7i32 {
        return true;
    }
    if answer != 6i32 {
        return false;
    }
    let mut saved: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    if !ximg_save(
        (*s).current_ptr(),
        std::ptr::addr_of_mut!((*s).source_path) as *mut u16,
        g_settings.default_jpeg_quality,
    ) {
        if !xui_dlg_save_as_compare(
            owner,
            (*s).current_ptr(),
            std::ptr::addr_of_mut!((*s).source_path) as *mut u16,
            std::ptr::addr_of_mut!(saved) as *mut u16,
        ) {
            return false;
        }
    }
    xsession_mark_saved(s);
    (*s).saved_copy = (((saved[0]) as i32) != 0)
        && (_wcsicmp(
            std::ptr::addr_of_mut!(saved) as *mut u16,
            std::ptr::addr_of_mut!((*s).source_path) as *mut u16,
        ) != 0);
    return true;
}

pub unsafe extern "C" fn xui_transfer_file(
    owner: *mut HWND__,
    source: *mut u16,
    target: *mut u16,
    move_: bool,
) -> bool {
    if _wcsicmp(source, target) == 0i32 {
        return false;
    }
    let replace: bool = GetFileAttributesW(target) != ((-1i32) as u32);
    if replace {
        let mut msg: [u16; 324] = unsafe { std::mem::zeroed::<[u16; 324]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(msg) as *mut u16,
            648u64 / 2u64,
            (-1i32) as u64,
            (windows_sys::w!("Replace this existing file?\n\n%s") as *mut u16),
            target,
        );
        if xui_msgbox(
            owner,
            std::ptr::addr_of_mut!(msg) as *mut u16,
            (windows_sys::w!("File already exists") as *mut u16),
            (4i32 | 48i32) as u32,
        ) != 6i32
        {
            return false;
        }
    }
    if move_ {
        let flags: u32 = (2i32 | (if (replace as i32) != 0 { 1i32 } else { 0i32 })) as u32;
        if MoveFileExW(source, target, flags) != 0 {
            xdb_rename_entry(source, target);
            return true;
        }
    } else {
        if CopyFileW(source, target, (!replace) as i32) != 0 {
            return true;
        }
    }
    xui_msgbox(
        owner,
        (windows_sys::w!("Could not transfer the file. Check the destination and permissions.")
            as *mut u16),
        (windows_sys::w!("xImageRust") as *mut u16),
        (0i32 | 48i32) as u32,
    );
    return false;
}

pub unsafe extern "C" fn resize_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut ResizeState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut ResizeState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        let code: i32 = (((wp >> 16i32) & 65535u64) as u16) as i32;
        if (((!(*st).updating) && (code == 768i32)) && ((id == 101i32) || (id == 102i32)))
            && (((dlg_chk_is_checked((*st).chkAsp)) as i32) != 0)
        {
            let mut b: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            GetWindowTextW(
                if id == 101i32 { (*st).edW } else { (*st).edH },
                std::ptr::addr_of_mut!(b) as *mut u16,
                32i32,
            );
            let val: i32 = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
            if val > 0i32 {
                (*st).updating = true;
                if id == 101i32 {
                    let nh: i32 = ((((val as f64) * (((*(*st).src).height) as f64))
                        / (((*(*st).src).width) as f64))
                        + 0.5f64) as i32;
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(b) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("%d") as *mut u16),
                        if nh > 0i32 { nh } else { 1i32 },
                    );
                    SetWindowTextW((*st).edH, std::ptr::addr_of_mut!(b) as *mut u16);
                } else {
                    let nw: i32 = ((((val as f64) * (((*(*st).src).width) as f64))
                        / (((*(*st).src).height) as f64))
                        + 0.5f64) as i32;
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(b) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("%d") as *mut u16),
                        if nw > 0i32 { nw } else { 1i32 },
                    );
                    SetWindowTextW((*st).edW, std::ptr::addr_of_mut!(b) as *mut u16);
                }
                (*st).updating = false;
            }
        }
        if id == 1i32 {
            let mut bw: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            let mut bh: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            GetWindowTextW((*st).edW, std::ptr::addr_of_mut!(bw) as *mut u16, 32i32);
            GetWindowTextW((*st).edH, std::ptr::addr_of_mut!(bh) as *mut u16, 32i32);
            let nw: i32 = _wtoi(std::ptr::addr_of_mut!(bw) as *mut u16);
            let nh: i32 = _wtoi(std::ptr::addr_of_mut!(bh) as *mut u16);
            let alg: i32 = (SendMessageW((*st).cmbAlg, 327u32, 0u64, 0i64)) as i32;
            if (nw > 0i32) && (nh > 0i32) {
                (*st).result = xedit_resize((*st).src, nw, nh, alg);
            }
            DestroyWindow(hwnd);
            return 0i64;
        }
        if id == 2i32 {
            DestroyWindow(hwnd);
            return 0i64;
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_resize(owner: *mut HWND__, src: *mut XImage) -> *mut XImage {
    register_dlg_class(
        (windows_sys::w!("xImgResizeDlg") as *mut u16),
        (resize_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgResizeDlg") as *mut u16),
        (windows_sys::w!("Resize / Resample (11 Algorithms)") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        412i32,
        228i32,
        0i32,
        0i32,
        false,
    );
    let mut st: ResizeState = unsafe { std::mem::zeroed::<ResizeState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        56u64 as usize,
    );
    st.src = src;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut info: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    let mut sw: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
    let mut sh: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(info) as *mut u16,
        64u64,
        (-1i32) as u64,
        (windows_sys::w!("Original Dimensions: %d x %d px") as *mut u16),
        (*src).width,
        (*src).height,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(sw) as *mut u16,
        32u64,
        (-1i32) as u64,
        (windows_sys::w!("%d") as *mut u16),
        (*src).width,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(sh) as *mut u16,
        32u64,
        (-1i32) as u64,
        (windows_sys::w!("%d") as *mut u16),
        (*src).height,
    );
    add_lbl(
        dlg,
        std::ptr::addr_of_mut!(info) as *mut u16,
        16i32,
        14i32,
        380i32,
        20i32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Width:") as *mut u16),
        16i32,
        48i32,
        50i32,
        20i32,
    );
    st.edW = add_edit(
        dlg,
        std::ptr::addr_of_mut!(sw) as *mut u16,
        101i32,
        70i32,
        45i32,
        95i32,
        24i32,
        8192u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Height:") as *mut u16),
        185i32,
        48i32,
        50i32,
        20i32,
    );
    st.edH = add_edit(
        dlg,
        std::ptr::addr_of_mut!(sh) as *mut u16,
        102i32,
        240i32,
        45i32,
        95i32,
        24i32,
        8192u32,
    );
    st.chkAsp = add_chk(
        dlg,
        (windows_sys::w!("Preserve aspect ratio") as *mut u16),
        103i32,
        16i32,
        82i32,
        220i32,
        22i32,
        true,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Resampling Algorithm (11 options):") as *mut u16),
        16i32,
        114i32,
        300i32,
        20i32,
    );
    st.cmbAlg = add_cmb(dlg, 104i32, 16i32, 138i32, 380i32, 240i32);
    {
        let mut i: i32 = 0i32;
        while i < RESAMPLE_COUNT {
            {
                SendMessageW(st.cmbAlg, 323u32, 0u64, (xedit_resample_name(i)) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(
        st.cmbAlg,
        334u32,
        (g_settings.default_resample) as u64,
        0i64,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Apply Resize") as *mut u16),
        1i32,
        200i32,
        182i32,
        105i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        316i32,
        182i32,
        80i32,
        28i32,
    );
    run_modal(owner, dlg);
    return st.result;
}

pub unsafe extern "C" fn crop_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut CropState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CropState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let mut area: tagRECT = tagRECT {
            left: 10i32,
            top: 10i32,
            right: (rc.right - 10i32),
            bottom: (rc.bottom - 52i32),
        };
        let cbg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
        FillRect(mem, std::ptr::addr_of_mut!(area), cbg);
        DeleteObject((cbg) as *mut c_void);
        let aw: i32 = area.right - area.left;
        let ah: i32 = area.bottom - area.top;
        let mut sc: f64 = (aw as f64) / (((*(*st).src).width) as f64);
        if ((ah as f64) / (((*(*st).src).height) as f64)) < sc {
            sc = (ah as f64) / (((*(*st).src).height) as f64);
        }
        let dw: i32 = ((((*(*st).src).width) as f64) * sc) as i32;
        let dh: i32 = ((((*(*st).src).height) as f64) * sc) as i32;
        (*st).img_rect.left = area.left + ((aw - dw) / 2i32);
        (*st).img_rect.top = area.top + ((ah - dh) / 2i32);
        (*st).img_rect.right = (*st).img_rect.left + dw;
        (*st).img_rect.bottom = (*st).img_rect.top + dh;
        ximg_draw_to_hdc(
            mem,
            (*st).src,
            (*st).img_rect.left,
            (*st).img_rect.top,
            dw,
            dh,
            true,
        );
        if (abs((*st).p2.x - (*st).p1.x) > 2i32) && (abs((*st).p2.y - (*st).p1.y) > 2i32) {
            let pen: *mut HPEN__ = CreatePen(
                0i32,
                2i32,
                ((56i32 | (189i32 << 8i32)) as u32) | (248u32 << 16i32),
            );
            let op: *mut c_void = SelectObject(mem, (pen) as *mut c_void);
            let ob2: *mut c_void = SelectObject(mem, GetStockObject(5i32));
            Rectangle(mem, (*st).p1.x, (*st).p1.y, (*st).p2.x, (*st).p2.y);
            SelectObject(mem, ob2);
            SelectObject(mem, op);
            DeleteObject((pen) as *mut c_void);
        }
        BitBlt(
            dc,
            0i32,
            0i32,
            rc.right,
            rc.bottom,
            mem,
            0i32,
            0i32,
            13369376u32,
        );
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 513u32) && (!(st).is_null()) {
        (*st).drag = true;
        SetCapture(hwnd);
        (*st).p1.x = {
            let value = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
            (*st).p2.x = value;
            value
        };
        (*st).p1.y = {
            let value = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
            (*st).p2.y = value;
            value
        };
        return 0i64;
    }
    if ((msg == 512u32) && (!(st).is_null())) && ((((*st).drag) as i32) != 0) {
        let mx: i32 = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
        let mut my: i32 = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
        if (*st).aspect > 0.0f64 {
            let dx: i32 = mx - (*st).p1.x;
            let dy: i32 = ((((abs(dx)) as f64) / (*st).aspect) as i32)
                * (if my >= (*st).p1.y { 1i32 } else { -1i32 });
            my = (*st).p1.y + dy;
        }
        (*st).p2.x = mx;
        (*st).p2.y = my;
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if ((msg == 514u32) && (!(st).is_null())) && ((((*st).drag) as i32) != 0) {
        (*st).drag = false;
        ReleaseCapture();
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if (id == 201i32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32) {
            static mut ratios: [f64; 8] = [
                0.0f64,
                1.0f64,
                (4.0f64 / 3.0f64),
                1.5f64,
                (16.0f64 / 9.0f64),
                1.25f64,
                0.7071f64,
                (8.5f64 / 11.0f64),
            ];
            let sel: i32 = (SendMessageW((*st).cmb_ratio, 327u32, 0u64, 0i64)) as i32;
            (*st).aspect = if (sel >= 0i32) && (sel < 8i32) {
                ratios[sel as usize]
            } else {
                0.0f64
            };
        } else {
            if id == 1i32 {
                let dw: i32 = (*st).img_rect.right - (*st).img_rect.left;
                let dh: i32 = (*st).img_rect.bottom - (*st).img_rect.top;
                if (((dw > 0i32) && (dh > 0i32)) && (abs((*st).p2.x - (*st).p1.x) > 4i32))
                    && (abs((*st).p2.y - (*st).p1.y) > 4i32)
                {
                    let lx: i32 = if (*st).p1.x < (*st).p2.x {
                        (*st).p1.x
                    } else {
                        (*st).p2.x
                    };
                    let ty: i32 = if (*st).p1.y < (*st).p2.y {
                        (*st).p1.y
                    } else {
                        (*st).p2.y
                    };
                    let rx: i32 = if (*st).p1.x > (*st).p2.x {
                        (*st).p1.x
                    } else {
                        (*st).p2.x
                    };
                    let by: i32 = if (*st).p1.y > (*st).p2.y {
                        (*st).p1.y
                    } else {
                        (*st).p2.y
                    };
                    let ix: i32 = ((((lx - (*st).img_rect.left) as f64)
                        * (((*(*st).src).width) as f64))
                        / (dw as f64)) as i32;
                    let iy: i32 = ((((ty - (*st).img_rect.top) as f64)
                        * (((*(*st).src).height) as f64))
                        / (dh as f64)) as i32;
                    let iw: i32 =
                        ((((rx - lx) as f64) * (((*(*st).src).width) as f64)) / (dw as f64)) as i32;
                    let ih: i32 = ((((by - ty) as f64) * (((*(*st).src).height) as f64))
                        / (dh as f64)) as i32;
                    (*st).result = xedit_crop((*st).src, ix, iy, iw, ih);
                }
                DestroyWindow(hwnd);
            } else {
                if id == 2i32 {
                    DestroyWindow(hwnd);
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_crop(owner: *mut HWND__, src: *mut XImage) -> *mut XImage {
    register_dlg_class(
        (windows_sys::w!("xImgCropDlg") as *mut u16),
        (crop_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgCropDlg") as *mut u16),
        (windows_sys::w!("Crop Board (Drag to select region)") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        900i32,
        620i32,
        480i32,
        320i32,
        true,
    );
    let mut st: CropState = unsafe { std::mem::zeroed::<CropState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    st.src = src;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(dlg, std::ptr::addr_of_mut!(rc));
    add_lbl(
        dlg,
        (windows_sys::w!("Aspect Ratio:") as *mut u16),
        12i32,
        rc.bottom - 36i32,
        85i32,
        22i32,
    );
    st.cmb_ratio = add_cmb(dlg, 201i32, 100i32, rc.bottom - 38i32, 170i32, 200i32);
    let rn: [*mut u16; 8] = [
        (windows_sys::w!("Freeform") as *mut u16),
        (windows_sys::w!("1:1 Square") as *mut u16),
        (windows_sys::w!("4:3") as *mut u16),
        (windows_sys::w!("3:2 Photo") as *mut u16),
        (windows_sys::w!("16:9 Wide") as *mut u16),
        (windows_sys::w!("5:4") as *mut u16),
        (windows_sys::w!("Paper A4") as *mut u16),
        (windows_sys::w!("Paper Letter") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 8i32 {
            {
                SendMessageW(st.cmb_ratio, 323u32, 0u64, (rn[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_ratio, 334u32, 0u64, 0i64);
    add_btn(
        dlg,
        (windows_sys::w!("Apply Crop") as *mut u16),
        1i32,
        rc.right - 205i32,
        rc.bottom - 40i32,
        100i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        rc.right - 95i32,
        rc.bottom - 40i32,
        82i32,
        28i32,
    );
    run_modal(owner, dlg);
    return st.result;
}

pub unsafe extern "C" fn draw_pick_color(idx: i32) -> u32 {
    static mut cols: [u32; 6] = [
        (((255i32 | (45i32 << 8i32)) as u32) | (45u32 << 16i32)),
        (((250i32 | (204i32 << 8i32)) as u32) | (21u32 << 16i32)),
        (((59i32 | (130i32 << 8i32)) as u32) | (246u32 << 16i32)),
        (((34i32 | (197i32 << 8i32)) as u32) | (94u32 << 16i32)),
        (((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32)),
        (((17i32 | (17i32 << 8i32)) as u32) | (17u32 << 16i32)),
    ];
    return if (idx >= 0i32) && (idx < 6i32) {
        cols[idx as usize]
    } else {
        cols[0]
    };
}

pub unsafe extern "C" fn draw_rebuild_preview(st: *mut DrawBoardState) {
    ximg_free((*st).preview);
    let mut tmp: [XAnnotation; 257] = unsafe { std::mem::zeroed::<[XAnnotation; 257]>() };
    memcpy(
        (std::ptr::addr_of_mut!(tmp) as *mut XAnnotation) as *mut c_void,
        (std::ptr::addr_of_mut!((*st).annots) as *mut XAnnotation) as *mut c_void,
        (304u64 * (((*st).count) as u64)) as usize,
    );
    let mut tot: i32 = (*st).count;
    if (*st).drawing {
        tmp[({
            let place = std::ptr::addr_of_mut!(tot);
            let prev = *place;
            *place = prev + 1i32;
            prev
        }) as usize] = (*st).draft;
    }
    (*st).preview = xedit_render_annotations(
        (*st).src,
        std::ptr::addr_of_mut!(tmp) as *mut XAnnotation,
        tot,
    );
}

pub unsafe extern "C" fn draw_to_img(st: *mut DrawBoardState, mx: i32, my: i32) -> tagPOINT {
    let dw: i32 = (*st).img_rect.right - (*st).img_rect.left;
    let dh: i32 = (*st).img_rect.bottom - (*st).img_rect.top;
    let mut p: tagPOINT = tagPOINT { x: 0i32, y: 0i32 };
    if (dw <= 0i32) || (dh <= 0i32) {
        return p;
    }
    p.x = ((((mx - (*st).img_rect.left) as f64) * (((*(*st).src).width) as f64)) / (dw as f64))
        as i32;
    p.y = ((((my - (*st).img_rect.top) as f64) * (((*(*st).src).height) as f64)) / (dh as f64))
        as i32;
    return p;
}

pub unsafe extern "C" fn draw_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut DrawBoardState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut DrawBoardState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let mut area: tagRECT = tagRECT {
            left: 10i32,
            top: 44i32,
            right: (rc.right - 10i32),
            bottom: (rc.bottom - 50i32),
        };
        let cbg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
        FillRect(mem, std::ptr::addr_of_mut!(area), cbg);
        DeleteObject((cbg) as *mut c_void);
        let show: *mut XImage = if !((*st).preview).is_null() {
            (*st).preview
        } else {
            (*st).src
        };
        let aw: i32 = area.right - area.left;
        let ah: i32 = area.bottom - area.top;
        let mut sc: f64 = (aw as f64) / (((*show).width) as f64);
        if ((ah as f64) / (((*show).height) as f64)) < sc {
            sc = (ah as f64) / (((*show).height) as f64);
        }
        let dw: i32 = ((((*show).width) as f64) * sc) as i32;
        let dh: i32 = ((((*show).height) as f64) * sc) as i32;
        (*st).img_rect.left = area.left + ((aw - dw) / 2i32);
        (*st).img_rect.top = area.top + ((ah - dh) / 2i32);
        (*st).img_rect.right = (*st).img_rect.left + dw;
        (*st).img_rect.bottom = (*st).img_rect.top + dh;
        ximg_draw_to_hdc(
            mem,
            show,
            (*st).img_rect.left,
            (*st).img_rect.top,
            dw,
            dh,
            true,
        );
        BitBlt(
            dc,
            0i32,
            0i32,
            rc.right,
            rc.bottom,
            mem,
            0i32,
            0i32,
            13369376u32,
        );
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 513u32) && (!(st).is_null()) {
        let mx: i32 = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
        let my: i32 = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
        if my < 44i32 {
            return 0i64;
        }
        let ip: tagPOINT = draw_to_img(st, mx, my);
        memset(
            (std::ptr::addr_of_mut!((*st).draft)) as *mut c_void,
            0i32,
            304u64 as usize,
        );
        (*st).draft.tool = (SendMessageW((*st).cmb_tool, 327u32, 0u64, 0i64)) as i32;
        (*st).draft.color =
            draw_pick_color((SendMessageW((*st).cmb_col, 327u32, 0u64, 0i64)) as i32);
        (*st).draft.stroke_width = ((*(*st).src).width / 250i32) + 3i32;
        (*st).draft.shadow = dlg_chk_is_checked((*st).chk_shadow);
        GetWindowTextW(
            (*st).ed_text,
            std::ptr::addr_of_mut!((*st).draft.text) as *mut u16,
            128i32,
        );
        (*st).draft.x1 = {
            let value = ip.x;
            (*st).draft.x2 = value;
            value
        };
        (*st).draft.y1 = {
            let value = ip.y;
            (*st).draft.y2 = value;
            value
        };
        if (*st).draft.tool == ANNOT_TEXT {
            if (*st).count < 256i32 {
                (*st).annots[({
                    let place = std::ptr::addr_of_mut!((*st).count);
                    let prev = *place;
                    *place = prev + 1i32;
                    prev
                }) as usize] = (*st).draft;
            }
            draw_rebuild_preview(st);
            InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
            return 0i64;
        }
        (*st).drawing = true;
        SetCapture(hwnd);
        return 0i64;
    }
    if ((msg == 512u32) && (!(st).is_null())) && ((((*st).drawing) as i32) != 0) {
        let ip: tagPOINT = draw_to_img(
            st,
            ((((lp as u64) & 65535u64) as u16) as i16) as i32,
            (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32,
        );
        (*st).draft.x2 = ip.x;
        (*st).draft.y2 = ip.y;
        if (*st).draft.tool == ANNOT_FREEHAND {
            (*st).draft.pts = (realloc(
                ((*st).draft.pts) as *mut c_void,
                8u64 * (((*st).draft.pt_count + 1i32) as u64),
            )) as *mut tagPOINT;
            (*((*st).draft.pts).offset(
                ({
                    let place = std::ptr::addr_of_mut!((*st).draft.pt_count);
                    let prev = *place;
                    *place = prev + 1i32;
                    prev
                }) as isize,
            )) = ip;
        }
        draw_rebuild_preview(st);
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if ((msg == 514u32) && (!(st).is_null())) && ((((*st).drawing) as i32) != 0) {
        (*st).drawing = false;
        ReleaseCapture();
        if (*st).count < 256i32 {
            (*st).annots[({
                let place = std::ptr::addr_of_mut!((*st).count);
                let prev = *place;
                *place = prev + 1i32;
                prev
            }) as usize] = (*st).draft;
        } else {
            free(((*st).draft.pts) as *mut c_void);
        }
        draw_rebuild_preview(st);
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if (id == 301i32) && ((*st).count > 0i32) {
            free(
                ((*st).annots[({
                    let place = std::ptr::addr_of_mut!((*st).count);
                    let prev = *place;
                    *place = prev - 1i32;
                    *place
                }) as usize]
                    .pts) as *mut c_void,
            );
            draw_rebuild_preview(st);
            InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        } else {
            if id == 302i32 {
                {
                    let mut i: i32 = 0i32;
                    while i < (*st).count {
                        {
                            free(((*st).annots[i as usize].pts) as *mut c_void);
                        }
                        i += 1;
                    }
                }
                (*st).count = 0i32;
                draw_rebuild_preview(st);
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
            } else {
                if id == 1i32 {
                    (*st).result = xedit_render_annotations(
                        (*st).src,
                        std::ptr::addr_of_mut!((*st).annots) as *mut XAnnotation,
                        (*st).count,
                    );
                    DestroyWindow(hwnd);
                } else {
                    if id == 2i32 {
                        DestroyWindow(hwnd);
                    }
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_draw(owner: *mut HWND__, src: *mut XImage) -> *mut XImage {
    register_dlg_class(
        (windows_sys::w!("xImgDrawDlg") as *mut u16),
        (draw_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgDrawDlg") as *mut u16),
        (windows_sys::w!("Draw Board - Annotate Image") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        960i32,
        640i32,
        710i32,
        360i32,
        true,
    );
    let mut st: DrawBoardState = unsafe { std::mem::zeroed::<DrawBoardState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        78216u64 as usize,
    );
    st.src = src;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(dlg, std::ptr::addr_of_mut!(rc));
    st.cmb_tool = add_cmb(dlg, 201i32, 10i32, 8i32, 120i32, 200i32);
    let tn: [*mut u16; 8] = [
        (windows_sys::w!("Arrow") as *mut u16),
        (windows_sys::w!("Line") as *mut u16),
        (windows_sys::w!("Rectangle") as *mut u16),
        (windows_sys::w!("Oval") as *mut u16),
        (windows_sys::w!("Highlight") as *mut u16),
        (windows_sys::w!("Text") as *mut u16),
        (windows_sys::w!("Callout") as *mut u16),
        (windows_sys::w!("Freehand") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 8i32 {
            {
                SendMessageW(st.cmb_tool, 323u32, 0u64, (tn[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_tool, 334u32, 0u64, 0i64);
    st.cmb_col = add_cmb(dlg, 202i32, 138i32, 8i32, 95i32, 180i32);
    let cn: [*mut u16; 6] = [
        (windows_sys::w!("Red") as *mut u16),
        (windows_sys::w!("Yellow") as *mut u16),
        (windows_sys::w!("Blue") as *mut u16),
        (windows_sys::w!("Green") as *mut u16),
        (windows_sys::w!("White") as *mut u16),
        (windows_sys::w!("Black") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                SendMessageW(st.cmb_col, 323u32, 0u64, (cn[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_col, 334u32, 0u64, 0i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Text:") as *mut u16),
        244i32,
        11i32,
        36i32,
        20i32,
    );
    st.ed_text = add_edit(
        dlg,
        (windows_sys::w!("Annotation") as *mut u16),
        203i32,
        282i32,
        8i32,
        170i32,
        24i32,
        0u32,
    );
    st.chk_shadow = add_chk(
        dlg,
        (windows_sys::w!("Shadow") as *mut u16),
        204i32,
        464i32,
        9i32,
        82i32,
        22i32,
        true,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Undo") as *mut u16),
        301i32,
        554i32,
        7i32,
        65i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Clear") as *mut u16),
        302i32,
        626i32,
        7i32,
        65i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Apply Annotations") as *mut u16),
        1i32,
        rc.right - 230i32,
        rc.bottom - 40i32,
        130i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        rc.right - 92i32,
        rc.bottom - 40i32,
        80i32,
        28i32,
    );
    run_modal(owner, dlg);
    {
        let mut i: i32 = 0i32;
        while i < st.count {
            {
                free((st.annots[i as usize].pts) as *mut c_void);
            }
            i += 1;
        }
    }
    ximg_free(st.preview);
    return st.result;
}

pub unsafe extern "C" fn adjust_apply_to(st: *mut AdjustState, in_: *mut XImage) -> *mut XImage {
    let mut v: [i32; 6] = unsafe { std::mem::zeroed::<[i32; 6]>() };
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                v[i as usize] = (SendMessageW((*st).sl[i as usize], 1024u32, 0u64, 0i64)) as i32;
            }
            i += 1;
        }
    }
    {
        match (*st).mode {
            0 => {
                let mut o: XLightingOpts = XLightingOpts {
                    shadows: (((v[0]) as f64) - 100.0f64),
                    highlights: (((v[1]) as f64) - 100.0f64),
                    contrast: (((v[2]) as f64) - 100.0f64),
                    saturation: (((v[3]) as f64) - 100.0f64),
                };
                return xedit_lighting(in_, std::ptr::addr_of_mut!(o));
            }
            1 => {
                let mut o: XColorOpts = unsafe { std::mem::zeroed::<XColorOpts>() };
                memset(
                    (std::ptr::addr_of_mut!(o)) as *mut c_void,
                    0i32,
                    72u64 as usize,
                );
                o.brightness = ((v[0]) as f64) - 100.0f64;
                o.contrast = ((v[1]) as f64) - 100.0f64;
                o.gamma = 0.2f64 + ((((v[2]) as f64) / 100.0f64) * 1.6f64);
                o.red = ((v[3]) as f64) - 100.0f64;
                o.green = ((v[4]) as f64) - 100.0f64;
                o.blue = ((v[5]) as f64) - 100.0f64;
                return xedit_colors(in_, std::ptr::addr_of_mut!(o));
            }
            2 => {
                let mut o: XLevelsOpts = XLevelsOpts {
                    in_black: v[0],
                    mid_gamma: (0.2f64 + ((((v[1]) as f64) / 100.0f64) * 1.6f64)),
                    in_white: (if v[2] < (v[0] + 5i32) {
                        v[0] + 5i32
                    } else {
                        v[2]
                    }),
                    out_black: v[3],
                    out_white: v[4],
                    channel: 0i32,
                };
                return xedit_levels(in_, std::ptr::addr_of_mut!(o));
            }
            3 => {
                let mut o: XCurvesOpts = unsafe { std::mem::zeroed::<XCurvesOpts>() };
                o.y[0] = (v[0]) as f64;
                o.y[1] = (v[1]) as f64;
                o.y[2] = (v[2]) as f64;
                o.y[3] = (v[3]) as f64;
                o.y[4] = (v[4]) as f64;
                return xedit_curves(in_, std::ptr::addr_of_mut!(o));
            }
            4 => {
                return if v[1] > 100i32 {
                    xedit_blur(in_, ((v[1] - 100i32) / 10i32) + 1i32)
                } else {
                    xedit_sharpen(in_, ((v[0]) as f64) / 40.0f64)
                };
            }
            _ => {
                let mut o: XSpecialFxOpts = XSpecialFxOpts {
                    type_: (*st).fx,
                    param1: ((v[0] / 8i32) + 2i32),
                    param2: (v[1] - 100i32),
                    bg_color: (((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32)),
                    fg_color: (((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32)),
                };
                return xedit_special_effect(in_, std::ptr::addr_of_mut!(o));
            }
        }
    }
}

pub unsafe extern "C" fn adjust_reset_sliders(st: *mut AdjustState) {
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                SendMessageW(
                    (*st).sl[i as usize],
                    (1024i32 + 6i32) as u32,
                    1u64,
                    (((((0u64 & 65535u64) as u16) as u32)
                        | ((((200u64 & 65535u64) as u16) as u32) << 16i32))
                        as i32) as i64,
                );
            }
            i += 1;
        }
    }
    if (*st).mode == 2i32 {
        SendMessageW(
            (*st).sl[0],
            (1024i32 + 6i32) as u32,
            1u64,
            (((((0u64 & 65535u64) as u16) as u32)
                | ((((240u64 & 65535u64) as u16) as u32) << 16i32)) as i32) as i64,
        );
        SendMessageW((*st).sl[0], (1024i32 + 5i32) as u32, 1u64, 0i64);
        SendMessageW((*st).sl[1], (1024i32 + 5i32) as u32, 1u64, 50i64);
        SendMessageW(
            (*st).sl[2],
            (1024i32 + 6i32) as u32,
            1u64,
            (((((15u64 & 65535u64) as u16) as u32)
                | ((((255u64 & 65535u64) as u16) as u32) << 16i32)) as i32) as i64,
        );
        SendMessageW((*st).sl[2], (1024i32 + 5i32) as u32, 1u64, 255i64);
        SendMessageW(
            (*st).sl[3],
            (1024i32 + 6i32) as u32,
            1u64,
            (((((0u64 & 65535u64) as u16) as u32)
                | ((((255u64 & 65535u64) as u16) as u32) << 16i32)) as i32) as i64,
        );
        SendMessageW((*st).sl[3], (1024i32 + 5i32) as u32, 1u64, 0i64);
        SendMessageW(
            (*st).sl[4],
            (1024i32 + 6i32) as u32,
            1u64,
            (((((0u64 & 65535u64) as u16) as u32)
                | ((((255u64 & 65535u64) as u16) as u32) << 16i32)) as i32) as i64,
        );
        SendMessageW((*st).sl[4], (1024i32 + 5i32) as u32, 1u64, 255i64);
        SendMessageW((*st).sl[5], (1024i32 + 5i32) as u32, 1u64, 100i64);
    } else {
        if (*st).mode == 3i32 {
            let defs: [i32; 5] = [0i32, 64i32, 128i32, 192i32, 255i32];
            {
                let mut i: i32 = 0i32;
                while i < 5i32 {
                    {
                        SendMessageW(
                            (*st).sl[i as usize],
                            (1024i32 + 6i32) as u32,
                            1u64,
                            (((((0u64 & 65535u64) as u16) as u32)
                                | ((((255u64 & 65535u64) as u16) as u32) << 16i32))
                                as i32) as i64,
                        );
                        SendMessageW(
                            (*st).sl[i as usize],
                            (1024i32 + 5i32) as u32,
                            1u64,
                            (defs[i as usize]) as i64,
                        );
                    }
                    i += 1;
                }
            }
        } else {
            if (*st).mode == 1i32 {
                {
                    let mut i: i32 = 0i32;
                    while i < 6i32 {
                        {
                            SendMessageW(
                                (*st).sl[i as usize],
                                (1024i32 + 5i32) as u32,
                                1u64,
                                (if i == 2i32 { 50i32 } else { 100i32 }) as i64,
                            );
                        }
                        i += 1;
                    }
                }
            } else {
                if (*st).mode == 5i32 {
                    SendMessageW((*st).sl[0], (1024i32 + 5i32) as u32, 1u64, 64i64);
                    SendMessageW((*st).sl[1], (1024i32 + 5i32) as u32, 1u64, 140i64);
                } else {
                    {
                        let mut i: i32 = 0i32;
                        while i < 6i32 {
                            {
                                SendMessageW(
                                    (*st).sl[i as usize],
                                    (1024i32 + 5i32) as u32,
                                    1u64,
                                    100i64,
                                );
                            }
                            i += 1;
                        }
                    }
                }
            }
        }
    }
}

pub unsafe extern "C" fn adjust_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut AdjustState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut AdjustState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let px: i32 = 312i32;
        let mut pw: i32 = (rc.right - 332i32) / 2i32;
        let mut ph: i32 = rc.bottom - 76i32;
        if pw < 40i32 {
            pw = 40i32;
        }
        if ph < 40i32 {
            ph = 40i32;
        }
        let imgs: [*mut XImage; 2] = [
            (*st).prev_src,
            (if !((*st).prev_out).is_null() {
                (*st).prev_out
            } else {
                (*st).prev_src
            }),
        ];
        let titles: [*mut u16; 2] = [
            (windows_sys::w!("Original") as *mut u16),
            (windows_sys::w!("Live Preview") as *mut u16),
        ];
        {
            let mut k: i32 = 0i32;
            while k < 2i32 {
                {
                    let mut box_: tagRECT = tagRECT {
                        left: (px + (k * (pw + 8i32))),
                        top: 28i32,
                        right: ((px + (k * (pw + 8i32))) + pw),
                        bottom: (28i32 + ph),
                    };
                    let cbg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
                    FillRect(mem, std::ptr::addr_of_mut!(box_), cbg);
                    DeleteObject((cbg) as *mut c_void);
                    SetBkMode(mem, 1i32);
                    SetTextColor(mem, g_theme.text_primary);
                    SelectObject(mem, (g_theme.font_bold) as *mut c_void);
                    TextOutW(
                        mem,
                        box_.left + 6i32,
                        8i32,
                        titles[k as usize],
                        (wcslen(titles[k as usize])) as i32,
                    );
                    let mut sc: f64 = (pw as f64) / (((*imgs[k as usize]).width) as f64);
                    if ((ph as f64) / (((*imgs[k as usize]).height) as f64)) < sc {
                        sc = (ph as f64) / (((*imgs[k as usize]).height) as f64);
                    }
                    let dw: i32 = ((((*imgs[k as usize]).width) as f64) * sc) as i32;
                    let dh: i32 = ((((*imgs[k as usize]).height) as f64) * sc) as i32;
                    ximg_draw_to_hdc(
                        mem,
                        imgs[k as usize],
                        box_.left + ((pw - dw) / 2i32),
                        box_.top + ((ph - dh) / 2i32),
                        dw,
                        dh,
                        true,
                    );
                }
                k += 1;
            }
        }
        BitBlt(
            dc,
            0i32,
            0i32,
            rc.right,
            rc.bottom,
            mem,
            0i32,
            0i32,
            13369376u32,
        );
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 276u32) && (!(st).is_null()) {
        ximg_free((*st).prev_out);
        (*st).prev_out = adjust_apply_to(st, (*st).prev_src);
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if (id == 201i32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32) {
            (*st).mode = (SendMessageW((*st).cmb_mode, 327u32, 0u64, 0i64)) as i32;
            adjust_reset_sliders(st);
            ximg_free((*st).prev_out);
            (*st).prev_out = adjust_apply_to(st, (*st).prev_src);
            InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        } else {
            if (id == 202i32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32) {
                (*st).fx = (SendMessageW((*st).cmb_fx, 327u32, 0u64, 0i64)) as i32;
                ximg_free((*st).prev_out);
                (*st).prev_out = adjust_apply_to(st, (*st).prev_src);
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
            } else {
                if id == 301i32 {
                    adjust_reset_sliders(st);
                    ximg_free((*st).prev_out);
                    (*st).prev_out = adjust_apply_to(st, (*st).prev_src);
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                } else {
                    if id == 1i32 {
                        (*st).result = adjust_apply_to(st, (*st).full_src);
                        DestroyWindow(hwnd);
                    } else {
                        if id == 2i32 {
                            DestroyWindow(hwnd);
                        }
                    }
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_adjust_effects(
    owner: *mut HWND__,
    src: *mut XImage,
    initial_tab: i32,
    initial_fx: i32,
) -> *mut XImage {
    register_dlg_class(
        (windows_sys::w!("xImgAdjustDlg") as *mut u16),
        (adjust_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgAdjustDlg") as *mut u16),
        (windows_sys::w!("Adjustments & Special Effects") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        1040i32,
        580i32,
        640i32,
        544i32,
        true,
    );
    let mut st: AdjustState = unsafe { std::mem::zeroed::<AdjustState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        104u64 as usize,
    );
    st.full_src = src;
    st.mode = initial_tab;
    st.fx = initial_fx;
    st.prev_src = if ((*src).width > 480i32) || ((*src).height > 480i32) {
        xedit_resize(
            src,
            if (*src).width > (*src).height {
                480i32
            } else {
                ((480.0f64 * (((*src).width) as f64)) / (((*src).height) as f64)) as i32
            },
            if (*src).height >= (*src).width {
                480i32
            } else {
                ((480.0f64 * (((*src).height) as f64)) / (((*src).width) as f64)) as i32
            },
            RESAMPLE_BILINEAR,
        )
    } else {
        ximg_clone(src)
    };
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Adjustment Mode:") as *mut u16),
        12i32,
        10i32,
        286i32,
        20i32,
    );
    st.cmb_mode = add_cmb(dlg, 201i32, 12i32, 32i32, 286i32, 200i32);
    let mn: [*mut u16; 6] = [
        (windows_sys::w!("Lighting (Shadows/Highlights)") as *mut u16),
        (windows_sys::w!("Colors (Bright/Contrast/Gamma/RGB)") as *mut u16),
        (windows_sys::w!("Levels (Black/Mid/White)") as *mut u16),
        (windows_sys::w!("Curves (5-Point Tone)") as *mut u16),
        (windows_sys::w!("Sharpen / Gaussian Blur") as *mut u16),
        (windows_sys::w!("Special Effects (6 Effects)") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                SendMessageW(st.cmb_mode, 323u32, 0u64, (mn[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_mode, 334u32, initial_tab as u64, 0i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Special Effect:") as *mut u16),
        12i32,
        66i32,
        286i32,
        20i32,
    );
    st.cmb_fx = add_cmb(dlg, 202i32, 12i32, 88i32, 286i32, 200i32);
    let fn_: [*mut u16; 6] = [
        (windows_sys::w!("Drop Shadow") as *mut u16),
        (windows_sys::w!("Framing / Mat Border") as *mut u16),
        (windows_sys::w!("Bump Map (Relief)") as *mut u16),
        (windows_sys::w!("Pencil Sketch") as *mut u16),
        (windows_sys::w!("Oil Painting") as *mut u16),
        (windows_sys::w!("Lens / Spherize") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                SendMessageW(st.cmb_fx, 323u32, 0u64, (fn_[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_fx, 334u32, initial_fx as u64, 0i64);
    let sl_lbls: [*mut u16; 6] = [
        (windows_sys::w!("Param 1 (Shadows / Bright / Black / Radius):") as *mut u16),
        (windows_sys::w!("Param 2 (Highlights / Contrast / Gamma / Blur):") as *mut u16),
        (windows_sys::w!("Param 3 (Contrast / Gamma / White / Mid):") as *mut u16),
        (windows_sys::w!("Param 4 (Saturation / Red / OutBlk / Hi):") as *mut u16),
        (windows_sys::w!("Param 5 (Green / OutWht / Whites):") as *mut u16),
        (windows_sys::w!("Param 6 (Blue Channel):") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 6i32 {
            {
                add_lbl(
                    dlg,
                    sl_lbls[i as usize],
                    12i32,
                    128i32 + (i * 62i32),
                    290i32,
                    20i32,
                );
                st.sl[i as usize] = add_slider(
                    dlg,
                    400i32 + i,
                    12i32,
                    148i32 + (i * 62i32),
                    286i32,
                    28i32,
                    0i32,
                    200i32,
                    100i32,
                );
            }
            i += 1;
        }
    }
    adjust_reset_sliders(std::ptr::addr_of_mut!(st));
    st.prev_out = adjust_apply_to(std::ptr::addr_of_mut!(st), st.prev_src);
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(dlg, std::ptr::addr_of_mut!(rc));
    add_btn(
        dlg,
        (windows_sys::w!("Reset") as *mut u16),
        301i32,
        12i32,
        rc.bottom - 40i32,
        80i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Apply Changes") as *mut u16),
        1i32,
        rc.right - 220i32,
        rc.bottom - 40i32,
        120i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        rc.right - 92i32,
        rc.bottom - 40i32,
        80i32,
        28i32,
    );
    run_modal(owner, dlg);
    ximg_free(st.prev_src);
    ximg_free(st.prev_out);
    return st.result;
}

pub unsafe extern "C" fn saveas_recompute(st: *mut SaveAsState) {
    free(((*st).encoded) as *mut c_void);
    (*st).encoded = std::ptr::null_mut::<u8>();
    (*st).encoded_sz = 0u64;
    ximg_free((*st).comp_prev);
    (*st).comp_prev = std::ptr::null_mut::<XImage>();
    let exts: [*mut u16; 7] = [
        (windows_sys::w!(".jpg") as *mut u16),
        (windows_sys::w!(".png") as *mut u16),
        (windows_sys::w!(".bmp") as *mut u16),
        (windows_sys::w!(".tif") as *mut u16),
        (windows_sys::w!(".gif") as *mut u16),
        (windows_sys::w!(".tga") as *mut u16),
        (windows_sys::w!(".pdf") as *mut u16),
    ];
    let mut fi: i32 = (SendMessageW((*st).cmb_fmt, 327u32, 0u64, 0i64)) as i32;
    if (fi < 0i32) || (fi >= 7i32) {
        fi = 0i32;
    }
    let q: i32 = (SendMessageW((*st).sl_qual, 1024u32, 0u64, 0i64)) as i32;
    (*st).encoded = ximg_encode_memory(
        (*st).src,
        exts[fi as usize],
        q,
        (std::ptr::addr_of_mut!((*st).encoded_sz)),
    );
    let mut buf: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(buf) as *mut u16,
        128u64,
        (-1i32) as u64,
        (windows_sys::w!("Quality: %d%%   |   Estimated Output Size: %.1f KB (%zu bytes)")
            as *mut u16),
        q,
        (((*st).encoded_sz) as f64) / 1024.0f64,
        (*st).encoded_sz,
    );
    if (fi == 5i32) || (fi == 6i32) {
        wcscpy_s(
            std::ptr::addr_of_mut!(buf) as *mut u16,
            128u64,
            (windows_sys::w!("Size estimate unavailable for this format") as *mut u16),
        );
    }
    SetWindowTextW((*st).lbl_size, std::ptr::addr_of_mut!(buf) as *mut u16);
    if ((!((*st).encoded).is_null()) && ((*st).encoded_sz > 0u64)) && (fi != 6i32) {
        let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut tf: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
        if !(GetTempFileNameW(
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            (windows_sys::w!("xqp") as *mut u16),
            0u32,
            std::ptr::addr_of_mut!(tf) as *mut u16,
        ) != 0)
        {
            return;
        }
        let f: *mut _iobuf = _wfopen(
            std::ptr::addr_of_mut!(tf) as *mut u16,
            (windows_sys::w!("wb") as *mut u16),
        );
        if !(f).is_null() {
            fwrite(((*st).encoded) as *mut c_void, 1u64, (*st).encoded_sz, f);
            fclose(f);
            (*st).comp_prev = ximg_load(std::ptr::addr_of_mut!(tf) as *mut u16, 0i32, false);
        }
        DeleteFileW(std::ptr::addr_of_mut!(tf) as *mut u16);
    }
}

pub unsafe extern "C" fn saveas_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut SaveAsState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut SaveAsState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let pw: i32 = (rc.right - 36i32) / 2i32;
        let ph: i32 = rc.bottom - 110i32;
        let imgs: [*mut XImage; 2] = [
            (*st).src,
            (if !((*st).comp_prev).is_null() {
                (*st).comp_prev
            } else {
                (*st).src
            }),
        ];
        {
            let mut k: i32 = 0i32;
            while k < 2i32 {
                {
                    let mut box_: tagRECT = tagRECT {
                        left: (12i32 + (k * (pw + 12i32))),
                        top: 52i32,
                        right: ((12i32 + (k * (pw + 12i32))) + pw),
                        bottom: (52i32 + ph),
                    };
                    let cbg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
                    FillRect(mem, std::ptr::addr_of_mut!(box_), cbg);
                    DeleteObject((cbg) as *mut c_void);
                    let mut sc: f64 = (pw as f64) / (((*imgs[k as usize]).width) as f64);
                    if ((ph as f64) / (((*imgs[k as usize]).height) as f64)) < sc {
                        sc = (ph as f64) / (((*imgs[k as usize]).height) as f64);
                    }
                    let dw: i32 = ((((*imgs[k as usize]).width) as f64) * sc) as i32;
                    let dh: i32 = ((((*imgs[k as usize]).height) as f64) * sc) as i32;
                    ximg_draw_to_hdc(
                        mem,
                        imgs[k as usize],
                        box_.left + ((pw - dw) / 2i32),
                        box_.top + ((ph - dh) / 2i32),
                        dw,
                        dh,
                        true,
                    );
                }
                k += 1;
            }
        }
        BitBlt(
            dc,
            0i32,
            0i32,
            rc.right,
            rc.bottom,
            mem,
            0i32,
            0i32,
            13369376u32,
        );
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 276u32) && (!(st).is_null()) {
        saveas_recompute(st);
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if (id == 201i32) && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32) {
            saveas_recompute(st);
            InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        } else {
            if id == 1i32 {
                let exts: [*mut u16; 7] = [
                    (windows_sys::w!("jpg") as *mut u16),
                    (windows_sys::w!("png") as *mut u16),
                    (windows_sys::w!("bmp") as *mut u16),
                    (windows_sys::w!("tif") as *mut u16),
                    (windows_sys::w!("gif") as *mut u16),
                    (windows_sys::w!("tga") as *mut u16),
                    (windows_sys::w!("pdf") as *mut u16),
                ];
                let fi: i32 = (SendMessageW((*st).cmb_fmt, 327u32, 0u64, 0i64)) as i32;
                let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                if (!((*st).src_path).is_null())
                    && (((*((*st).src_path).offset((0i32) as isize)) as i32) != 0)
                {
                    wcscpy_s(
                        std::ptr::addr_of_mut!(out) as *mut u16,
                        260u64,
                        PathFindFileNameW((*st).src_path),
                    );
                    PathRemoveExtensionW(std::ptr::addr_of_mut!(out) as *mut u16);
                } else {
                    wcscpy_s(
                        std::ptr::addr_of_mut!(out) as *mut u16,
                        260u64,
                        (windows_sys::w!("image") as *mut u16),
                    );
                }
                wcscat_s(
                    std::ptr::addr_of_mut!(out) as *mut u16,
                    260u64,
                    (windows_sys::w!(".") as *mut u16),
                );
                wcscat_s(
                    std::ptr::addr_of_mut!(out) as *mut u16,
                    260u64,
                    exts[(if (fi >= 0i32) && (fi < 7i32) {
                        fi
                    } else {
                        0i32
                    }) as usize],
                );
                let mut ofn: tagOFNW = unsafe { std::mem::zeroed::<tagOFNW>() };
                memset(
                    (std::ptr::addr_of_mut!(ofn)) as *mut c_void,
                    0i32,
                    152u64 as usize,
                );
                ofn.lStructSize = 152u32;
                ofn.hwndOwner = hwnd;
                ofn.lpstrFilter = (windows_sys::w!("All Supported\0*.*\0") as *mut u16);
                ofn.lpstrFile = std::ptr::addr_of_mut!(out) as *mut u16;
                ofn.nMaxFile = 260u32;
                ofn.lpstrDefExt = exts[(if (fi >= 0i32) && (fi < 7i32) {
                    fi
                } else {
                    0i32
                }) as usize];
                ofn.Flags = (2i32 | 2048i32) as u32;
                if GetSaveFileNameW(std::ptr::addr_of_mut!(ofn)) != 0 {
                    let q: i32 = (SendMessageW((*st).sl_qual, 1024u32, 0u64, 0i64)) as i32;
                    if ximg_save((*st).src, std::ptr::addr_of_mut!(out) as *mut u16, q) {
                        if !((*st).out_saved).is_null() {
                            wcscpy_s(
                                (*st).out_saved,
                                260u64,
                                std::ptr::addr_of_mut!(out) as *mut u16,
                            );
                        }
                        (*st).ok = true;
                        DestroyWindow(hwnd);
                    } else {
                        xui_msgbox(hwnd,(windows_sys::w!("Could not save this file. Choose a new name and a supported format. Multi-page originals are protected.") as *mut u16),(windows_sys::w!("Save As") as *mut u16),((0i32 | 48i32)) as u32);
                    }
                }
            } else {
                if id == 2i32 {
                    DestroyWindow(hwnd);
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_save_as_compare(
    owner: *mut HWND__,
    src: *mut XImage,
    src_path: *mut u16,
    out_saved_path: *mut u16,
) -> bool {
    register_dlg_class(
        (windows_sys::w!("xImgSaveAsDlg") as *mut u16),
        (saveas_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgSaveAsDlg") as *mut u16),
        (windows_sys::w!("Save As - Quality & File Size Compare") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        944i32,
        580i32,
        640i32,
        360i32,
        true,
    );
    let mut st: SaveAsState = unsafe { std::mem::zeroed::<SaveAsState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    st.src = src;
    st.src_path = src_path;
    st.out_saved = out_saved_path;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(dlg, std::ptr::addr_of_mut!(rc));
    add_lbl(
        dlg,
        (windows_sys::w!("Format:") as *mut u16),
        12i32,
        14i32,
        52i32,
        20i32,
    );
    st.cmb_fmt = add_cmb(dlg, 201i32, 68i32, 11i32, 80i32, 200i32);
    let fmts: [*mut u16; 7] = [
        (windows_sys::w!("JPG") as *mut u16),
        (windows_sys::w!("PNG") as *mut u16),
        (windows_sys::w!("BMP") as *mut u16),
        (windows_sys::w!("TIFF") as *mut u16),
        (windows_sys::w!("GIF") as *mut u16),
        (windows_sys::w!("TGA") as *mut u16),
        (windows_sys::w!("PDF") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 7i32 {
            {
                SendMessageW(st.cmb_fmt, 323u32, 0u64, (fmts[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_fmt, 334u32, 0u64, 0i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Quality:") as *mut u16),
        162i32,
        14i32,
        52i32,
        20i32,
    );
    st.sl_qual = add_slider(
        dlg,
        202i32,
        218i32,
        11i32,
        160i32,
        26i32,
        5i32,
        100i32,
        g_settings.default_jpeg_quality,
    );
    let mut sz_w: i32 = rc.right - 402i32;
    if sz_w < 180i32 {
        sz_w = 180i32;
    }
    st.lbl_size = add_lbl(
        dlg,
        (windows_sys::w!("Calculating...") as *mut u16),
        390i32,
        14i32,
        sz_w,
        20i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Save File...") as *mut u16),
        1i32,
        rc.right - 205i32,
        rc.bottom - 40i32,
        105i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        rc.right - 92i32,
        rc.bottom - 40i32,
        80i32,
        28i32,
    );
    saveas_recompute(std::ptr::addr_of_mut!(st));
    run_modal(owner, dlg);
    free((st.encoded) as *mut c_void);
    ximg_free(st.comp_prev);
    return st.ok;
}

pub unsafe extern "C" fn compare_layout(hwnd: *mut HWND__, st: *mut CompareState) {
    if ((st).is_null()) || ((*st).count <= 0i32) {
        return;
    }
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let cols: i32 = if (*st).count <= 1i32 { 1i32 } else { 2i32 };
    let rows: i32 = if (*st).count <= 2i32 { 1i32 } else { 2i32 };
    let mut cw: i32 = (rc.right - 16i32) / cols;
    let mut ch: i32 = (rc.bottom - 52i32) / rows;
    if cw < 120i32 {
        cw = 120i32;
    }
    if ch < 80i32 {
        ch = 80i32;
    }
    {
        let mut i: i32 = 0i32;
        while i < (*st).count {
            {
                let c: i32 = i % cols;
                let r: i32 = i / cols;
                let px: i32 = 8i32 + (c * cw);
                let py: i32 = 44i32 + (r * ch);
                let mut lw: i32 = cw - 88i32;
                if lw < 20i32 {
                    lw = 20i32;
                }
                if !((*st).labels[i as usize]).is_null() {
                    MoveWindow((*st).labels[i as usize], px + 4i32, py, lw, 20i32, 1i32);
                }
                if !((*st).del_btns[i as usize]).is_null() {
                    MoveWindow(
                        (*st).del_btns[i as usize],
                        (px + cw) - 76i32,
                        py - 2i32,
                        68i32,
                        22i32,
                        1i32,
                    );
                }
                if !((*st).canvases[i as usize]).is_null() {
                    MoveWindow(
                        (*st).canvases[i as usize],
                        px + 4i32,
                        py + 24i32,
                        cw - 12i32,
                        ch - 32i32,
                        1i32,
                    );
                }
            }
            i += 1;
        }
    }
}

pub unsafe extern "C" fn compare_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut CompareState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CompareState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if (msg == 5u32) && (!(st).is_null()) {
        compare_layout(hwnd, st);
        return 0i64;
    }
    if (((msg == ((32768i32 + 15i32) as u32)) && (!(st).is_null())) && (!(*st).syncing))
        && (((dlg_chk_is_checked((*st).chk_sync)) as i32) != 0)
    {
        (*st).syncing = true;
        let mut z: f64 = 0.0;
        let mut ox: f64 = 0.0;
        let mut oy: f64 = 0.0;
        xui_canvas_get_view(
            (wp) as *mut HWND__,
            std::ptr::addr_of_mut!(z),
            std::ptr::addr_of_mut!(ox),
            std::ptr::addr_of_mut!(oy),
        );
        {
            let mut i: i32 = 0i32;
            while i < (*st).count {
                {
                    if (*st).canvases[i as usize] != ((wp) as *mut HWND__) {
                        xui_canvas_sync_view((*st).canvases[i as usize], z, ox, oy);
                    }
                }
                i += 1;
            }
        }
        (*st).syncing = false;
        return 0i64;
    }
    if (msg == 256u32) && (wp == 27u64) {
        DestroyWindow(hwnd);
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if id == 301i32 {
            {
                let mut i: i32 = 0i32;
                while i < (*st).count {
                    {
                        xui_canvas_fit((*st).canvases[i as usize]);
                    }
                    i += 1;
                }
            }
        } else {
            if id == 302i32 {
                {
                    let mut i: i32 = 0i32;
                    while i < (*st).count {
                        {
                            xui_canvas_actual_size((*st).canvases[i as usize]);
                        }
                        i += 1;
                    }
                }
            } else {
                if id == 303i32 {
                    {
                        let mut i: i32 = 0i32;
                        while i < (*st).count {
                            {
                                xui_canvas_zoom_step((*st).canvases[i as usize], 1.25f64);
                            }
                            i += 1;
                        }
                    }
                } else {
                    if id == 304i32 {
                        {
                            let mut i: i32 = 0i32;
                            while i < (*st).count {
                                {
                                    xui_canvas_zoom_step((*st).canvases[i as usize], 0.8f64);
                                }
                                i += 1;
                            }
                        }
                    } else {
                        if (id >= 500i32) && (id < 504i32) {
                            let k: i32 = id - 500i32;
                            if (k < (*st).count)
                                && (xui_msgbox(
                                    hwnd,
                                    (windows_sys::w!("Delete this image?") as *mut u16),
                                    (windows_sys::w!("Cull Image") as *mut u16),
                                    (4i32 | 48i32) as u32,
                                ) == 6i32)
                            {
                                if !(DeleteFileW((*st).paths[k as usize]) != 0) {
                                    xui_msgbox(
                                        hwnd,
                                        (windows_sys::w!("Could not delete this image.")
                                            as *mut u16),
                                        (windows_sys::w!("xImageRust") as *mut u16),
                                        (0i32 | 48i32) as u32,
                                    );
                                    return 0i64;
                                }
                                xdb_remove((*st).paths[k as usize]);
                                xui_canvas_set_image(
                                    (*st).canvases[k as usize],
                                    std::ptr::null_mut::<XImage>(),
                                    true,
                                );
                            }
                        }
                    }
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_compare(owner: *mut HWND__, paths: *mut *mut u16, mut count: i32) {
    if count > 4i32 {
        count = 4i32;
    }
    register_dlg_class(
        (windows_sys::w!("xImgCompareDlg") as *mut u16),
        (compare_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgCompareDlg") as *mut u16),
        (windows_sys::w!("Compare Images Side-by-Side (Synchronized Zoom & Pan)") as *mut u16),
        (((((0i32 | 12582912i32) | 524288i32) | 262144i32) | 131072i32) | 65536i32) as u32,
        0u32,
        1220i32,
        720i32,
        520i32,
        360i32,
        true,
    );
    let mut st: CompareState = unsafe { std::mem::zeroed::<CompareState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        152u64 as usize,
    );
    st.count = count;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    st.chk_sync = add_chk(
        dlg,
        (windows_sys::w!("Synchronize Zoom && Pan") as *mut u16),
        300i32,
        12i32,
        8i32,
        180i32,
        24i32,
        true,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Fit All") as *mut u16),
        301i32,
        200i32,
        7i32,
        65i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("100% All") as *mut u16),
        302i32,
        272i32,
        7i32,
        72i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Zoom +") as *mut u16),
        303i32,
        352i32,
        7i32,
        65i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Zoom -") as *mut u16),
        304i32,
        424i32,
        7i32,
        65i32,
        26i32,
    );
    let hi: *mut HINSTANCE__ = GetModuleHandleW(std::ptr::null_mut::<u16>());
    {
        let mut i: i32 = 0i32;
        while i < count {
            {
                st.paths[i as usize] = *(paths).offset((i) as isize);
                st.labels[i as usize] = add_lbl(
                    dlg,
                    PathFindFileNameW(*(paths).offset((i) as isize)),
                    0i32,
                    0i32,
                    100i32,
                    20i32,
                );
                st.del_btns[i as usize] = add_btn(
                    dlg,
                    (windows_sys::w!("Delete") as *mut u16),
                    500i32 + i,
                    0i32,
                    0i32,
                    68i32,
                    22i32,
                );
                st.canvases[i as usize] = xui_canvas_create(dlg, hi, 600i32 + i);
            }
            i += 1;
        }
    }
    compare_layout(dlg, std::ptr::addr_of_mut!(st));
    {
        let mut i: i32 = 0i32;
        while i < count {
            {
                let im: *mut XImage = ximg_load(
                    *(paths).offset((i) as isize),
                    0i32,
                    g_settings.auto_rotate_exif,
                );
                if !(im).is_null() {
                    xui_canvas_set_image(st.canvases[i as usize], im, true);
                    ximg_free(im);
                }
            }
            i += 1;
        }
    }
    run_modal(owner, dlg);
}

pub unsafe extern "C" fn slide_stop_music() {
    mciSendStringW(
        (windows_sys::w!("close ximg_bgm") as *mut u16),
        std::ptr::null_mut::<u16>(),
        0u32,
        std::ptr::null_mut::<HWND__>(),
    );
}

pub unsafe extern "C" fn slide_start_music(path: *mut u16) {
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return;
    }
    slide_stop_music();
    let mut cmd: [u16; 324] = unsafe { std::mem::zeroed::<[u16; 324]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(cmd) as *mut u16,
        (260i32 + 64i32) as u64,
        (-1i32) as u64,
        (windows_sys::w!("open \"%s\" alias ximg_bgm") as *mut u16),
        path,
    );
    if mciSendStringW(
        std::ptr::addr_of_mut!(cmd) as *mut u16,
        std::ptr::null_mut::<u16>(),
        0u32,
        std::ptr::null_mut::<HWND__>(),
    ) == 0u32
    {
        mciSendStringW(
            (windows_sys::w!("play ximg_bgm repeat") as *mut u16),
            std::ptr::null_mut::<u16>(),
            0u32,
            std::ptr::null_mut::<HWND__>(),
        );
    }
}

pub unsafe extern "C" fn slide_free_frames(st: *mut SlideState) {
    {
        let mut i: i32 = 0i32;
        while i < 3i32 {
            {
                if !((*st).frames[i as usize]).is_null() {
                    DeleteObject(((*st).frames[i as usize]) as *mut c_void);
                }
                (*st).frames[i as usize] = std::ptr::null_mut::<HBITMAP__>();
                (*st).pixels[i as usize] = std::ptr::null_mut::<u32>();
            }
            i += 1;
        }
    }
}

pub unsafe extern "C" fn slide_draw_fit(dc: *mut HDC__, img: *mut XImage, w: i32, h: i32) {
    if (img).is_null() {
        return;
    }
    let scale: f64 = fmin(
        (w as f64) / (((*img).width) as f64),
        (h as f64) / (((*img).height) as f64),
    );
    let dw: i32 = (fmax(1i32 as f64, (((*img).width) as f64) * scale)) as i32;
    let dh: i32 = (fmax(1i32 as f64, (((*img).height) as f64) * scale)) as i32;
    ximg_draw_to_hdc(dc, img, (w - dw) / 2i32, (h - dh) / 2i32, dw, dh, true);
}

pub unsafe extern "C" fn slide_prepare_frames(
    st: *mut SlideState,
    dc: *mut HDC__,
    w: i32,
    h: i32,
) -> bool {
    if ((!((*st).frames[2]).is_null()) && ((*st).frame_w == w)) && ((*st).frame_h == h) {
        return true;
    }
    slide_free_frames(st);
    let mut bi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
    bi.bmiHeader.biSize = 40u32;
    bi.bmiHeader.biWidth = w;
    bi.bmiHeader.biHeight = -h;
    bi.bmiHeader.biPlanes = 1u16;
    bi.bmiHeader.biBitCount = 32u16;
    {
        let mut i: i32 = 0i32;
        while i < 3i32 {
            {
                (*st).frames[i as usize] = CreateDIBSection(
                    dc,
                    std::ptr::addr_of_mut!(bi),
                    0u32,
                    (std::ptr::addr_of_mut!((*st).pixels[i as usize])) as *mut *mut c_void,
                    std::ptr::null_mut::<c_void>(),
                    0u32,
                );
                if ((*st).frames[i as usize]).is_null() {
                    slide_free_frames(st);
                    return false;
                }
                if i < 2i32 {
                    let prev: *mut c_void =
                        SelectObject(dc, ((*st).frames[i as usize]) as *mut c_void);
                    PatBlt(dc, 0i32, 0i32, w, h, 66u32);
                    slide_draw_fit(
                        dc,
                        if i != 0 {
                            (*st).cur_img
                        } else {
                            (*st).prev_img
                        },
                        w,
                        h,
                    );
                    SelectObject(dc, prev);
                }
            }
            i += 1;
        }
    }
    GdiFlush();
    (*st).frame_w = w;
    (*st).frame_h = h;
    return true;
}

pub unsafe extern "C" fn slide_advance(hwnd: *mut HWND__, st: *mut SlideState, delta: i32) {
    if (*st).count <= 0i32 {
        return;
    }
    (*st).idx = (((*st).idx + delta) + (*st).count) % (*st).count;
    slide_free_frames(st);
    ximg_free((*st).prev_img);
    (*st).prev_img = (*st).cur_img;
    (*st).cur_img = ximg_load(
        *((*st).paths).offset(((*st).idx) as isize),
        0i32,
        g_settings.auto_rotate_exif,
    );
    (*st).trans_id = if (((*st).random_trans) as i32) != 0 {
        rand() % xslide_get_transition_count()
    } else {
        (*st).trans_id
    };
    (*st).progress = 0.0f64;
    (*st).transition_start = GetTickCount64();
    SetTimer(hwnd, 2u64, 25u32, std::ptr::null_mut::<c_void>());
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
}

pub unsafe extern "C" fn slide_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut SlideState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut SlideState;
    let mut cc: i64 = 0i64;
    if (((st).is_null()) || (!(*st).playing))
        && (((handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc))) as i32) != 0)
    {
        return cc;
    }
    if ((msg == 15u32) && (!(st).is_null())) && ((((*st).playing) as i32) != 0) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let w: i32 = rc.right;
        let h: i32 = rc.bottom;
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, w, h);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        FillRect(
            mem,
            std::ptr::addr_of_mut!(rc),
            (GetStockObject(4i32)) as *mut HBRUSH__,
        );
        if !((*st).cur_img).is_null() {
            let tr: *mut XSlideshowTransition = xslide_get_transition((*st).trans_id);
            if ((*st).progress < 1.0f64) && (((slide_prepare_frames(st, mem, w, h)) as i32) != 0) {
                xslide_render(
                    tr,
                    (*st).pixels[0],
                    (*st).pixels[1],
                    (*st).pixels[2],
                    w,
                    h,
                    (*st).progress,
                );
                SelectObject(mem, ((*st).frames[2]) as *mut c_void);
            } else {
                slide_draw_fit(mem, (*st).cur_img, w, h);
            }
            let mut cap: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
            _snwprintf_s(
                std::ptr::addr_of_mut!(cap) as *mut u16,
                256u64,
                (-1i32) as u64,
                (windows_sys::w!("[%d/%d] %s  -  #%d %s  (Space: Pause, Esc: Stop)") as *mut u16),
                (*st).idx + 1i32,
                (*st).count,
                PathFindFileNameW(*((*st).paths).offset(((*st).idx) as isize)),
                (*tr).id,
                (*tr).name,
            );
            SetBkColor(mem, ((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32));
            SetBkMode(mem, 2i32);
            SetTextColor(
                mem,
                ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32),
            );
            SelectObject(mem, (g_theme.font_ui) as *mut c_void);
            TextOutW(
                mem,
                20i32,
                h - 34i32,
                std::ptr::addr_of_mut!(cap) as *mut u16,
                (wcslen(std::ptr::addr_of_mut!(cap) as *mut u16)) as i32,
            );
        }
        BitBlt(dc, 0i32, 0i32, w, h, mem, 0i32, 0i32, 13369376u32);
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        if !((*st).frames[2]).is_null() {
            GdiFlush();
        }
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if msg == 20u32 {
        if ((st).is_null()) || (!(*st).playing) {
            let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
            GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
            FillRect(
                (wp) as *mut HDC__,
                std::ptr::addr_of_mut!(rc),
                g_theme.br_win_bg,
            );
        }
        return 1i64;
    }
    if ((msg == 275u32) && (!(st).is_null())) && ((((*st).playing) as i32) != 0) {
        if (wp == 1u64) && (!(*st).paused) {
            slide_advance(hwnd, st, 1i32);
        } else {
            if wp == 2u64 {
                (*st).progress =
                    (((GetTickCount64()).wrapping_sub((*st).transition_start)) as f64) / 425.0f64;
                if (*st).progress >= 1.0f64 {
                    (*st).progress = 1.0f64;
                    KillTimer(hwnd, 2u64);
                    slide_free_frames(st);
                    ximg_free((*st).prev_img);
                    (*st).prev_img = std::ptr::null_mut::<XImage>();
                }
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
            }
        }
        return 0i64;
    }
    if ((msg == 256u32) && (!(st).is_null())) && ((((*st).playing) as i32) != 0) {
        if wp == 27u64 {
            DestroyWindow(hwnd);
            return 0i64;
        }
        if wp == 32u64 {
            (*st).paused = !(*st).paused;
            return 0i64;
        }
        if wp == 39u64 {
            slide_advance(hwnd, st, 1i32);
            return 0i64;
        }
        if wp == 37u64 {
            slide_advance(hwnd, st, -1i32);
            return 0i64;
        }
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if id == 301i32 {
            let mut mf: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
            let mut ofn: tagOFNW = unsafe { std::mem::zeroed::<tagOFNW>() };
            memset(
                (std::ptr::addr_of_mut!(ofn)) as *mut c_void,
                0i32,
                152u64 as usize,
            );
            ofn.lStructSize = 152u32;
            ofn.hwndOwner = hwnd;
            ofn.lpstrFilter =
                (windows_sys::w!("Audio (MP3, WAV, WMA)\0*.mp3;*.wav;*.wma\0All Files\0*.*\0")
                    as *mut u16);
            ofn.lpstrFile = std::ptr::addr_of_mut!(mf) as *mut u16;
            ofn.nMaxFile = 260u32;
            ofn.Flags = 4096u32;
            if GetOpenFileNameW(std::ptr::addr_of_mut!(ofn)) != 0 {
                wcscpy_s(
                    std::ptr::addr_of_mut!((*st).music_path) as *mut u16,
                    260u64,
                    std::ptr::addr_of_mut!(mf) as *mut u16,
                );
                SetWindowTextW((*st).ed_music, std::ptr::addr_of_mut!(mf) as *mut u16);
            }
        } else {
            if id == 1i32 {
                (*st).trans_id = (SendMessageW((*st).cmb_trans, 327u32, 0u64, 0i64)) as i32;
                (*st).random_trans = dlg_chk_is_checked((*st).chk_rand);
                let mut sb: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                GetWindowTextW((*st).ed_sec, std::ptr::addr_of_mut!(sb) as *mut u16, 32i32);
                let mut sec: i32 = _wtoi(std::ptr::addr_of_mut!(sb) as *mut u16);
                if sec < 1i32 {
                    sec = 4i32;
                }
                let mut child: *mut HWND__ = GetWindow(hwnd, 5u32);
                while !(child).is_null() {
                    ShowWindow(child, 0i32);
                    child = GetWindow(child, 2u32);
                }
                SetWindowLongW(hwnd, -16i32, (2147483648u32 | 268435456u32) as i32);
                SetWindowPos(
                    hwnd,
                    (-1i32) as *mut HWND__,
                    0i32,
                    0i32,
                    GetSystemMetrics(0i32),
                    GetSystemMetrics(1i32),
                    32u32,
                );
                (*st).playing = true;
                (*st).idx = -1i32;
                if (*st).music_path[0] != 0 {
                    slide_start_music(std::ptr::addr_of_mut!((*st).music_path) as *mut u16);
                }
                slide_advance(hwnd, st, 1i32);
                SetTimer(
                    hwnd,
                    1u64,
                    (sec * 1000i32) as u32,
                    std::ptr::null_mut::<c_void>(),
                );
                SetFocus(hwnd);
            } else {
                if id == 2i32 {
                    DestroyWindow(hwnd);
                }
            }
        }
    }
    if (msg == 2u32) && (!(st).is_null()) {
        KillTimer(hwnd, 1u64);
        KillTimer(hwnd, 2u64);
        slide_stop_music();
        slide_free_frames(st);
        ximg_free((*st).prev_img);
        ximg_free((*st).cur_img);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_slideshow(owner: *mut HWND__, paths: *mut *mut u16, count: i32) {
    register_dlg_class(
        (windows_sys::w!("xImgSlideDlg") as *mut u16),
        (slide_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgSlideDlg") as *mut u16),
        (windows_sys::w!("Musical Slideshow (156 Transition Effects)") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        542i32,
        240i32,
        0i32,
        0i32,
        false,
    );
    let mut st: SlideState = unsafe { std::mem::zeroed::<SlideState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        672u64 as usize,
    );
    st.paths = paths;
    st.count = count;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Transition Effect (156 available):") as *mut u16),
        16i32,
        16i32,
        260i32,
        20i32,
    );
    st.cmb_trans = add_cmb(dlg, 201i32, 16i32, 38i32, 510i32, 260i32);
    let tcnt: i32 = xslide_get_transition_count();
    {
        let mut i: i32 = 0i32;
        while i < tcnt {
            {
                let t: *mut XSlideshowTransition = xslide_get_transition(i);
                let mut label: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
                _snwprintf_s(
                    std::ptr::addr_of_mut!(label) as *mut u16,
                    128u64,
                    (-1i32) as u64,
                    (windows_sys::w!("#%03d [%s] %s") as *mut u16),
                    (*t).id,
                    (*t).category,
                    (*t).name,
                );
                SendMessageW(
                    st.cmb_trans,
                    323u32,
                    0u64,
                    (std::ptr::addr_of_mut!(label) as *mut u16) as i64,
                );
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_trans, 334u32, 0u64, 0i64);
    st.chk_rand = add_chk(
        dlg,
        (windows_sys::w!("Randomize across all 156 transitions") as *mut u16),
        202i32,
        16i32,
        74i32,
        280i32,
        22i32,
        true,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Interval (sec):") as *mut u16),
        320i32,
        76i32,
        95i32,
        20i32,
    );
    st.ed_sec = add_edit(
        dlg,
        (windows_sys::w!("4") as *mut u16),
        203i32,
        420i32,
        73i32,
        55i32,
        24i32,
        8192u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Background Music (MP3 / WMA / WAV):") as *mut u16),
        16i32,
        114i32,
        280i32,
        20i32,
    );
    st.ed_music = add_edit(
        dlg,
        (windows_sys::w!("") as *mut u16),
        204i32,
        16i32,
        138i32,
        415i32,
        24i32,
        0u32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Browse...") as *mut u16),
        301i32,
        440i32,
        137i32,
        86i32,
        26i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Start Slideshow") as *mut u16),
        1i32,
        310i32,
        192i32,
        125i32,
        30i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        444i32,
        192i32,
        82i32,
        30i32,
    );
    run_modal(owner, dlg);
}

pub unsafe extern "C" fn batch_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut BatchDlgState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut BatchDlgState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if id == 301i32 {
            let mut o: XBatchConvertOpts = unsafe { std::mem::zeroed::<XBatchConvertOpts>() };
            memset(
                (std::ptr::addr_of_mut!(o)) as *mut c_void,
                0i32,
                840u64 as usize,
            );
            GetWindowTextW(
                (*st).ed_out,
                std::ptr::addr_of_mut!(o.out_dir) as *mut u16,
                260i32,
            );
            let fmts: [*mut u16; 7] = [
                (windows_sys::w!("jpg") as *mut u16),
                (windows_sys::w!("png") as *mut u16),
                (windows_sys::w!("bmp") as *mut u16),
                (windows_sys::w!("tif") as *mut u16),
                (windows_sys::w!("gif") as *mut u16),
                (windows_sys::w!("tga") as *mut u16),
                (windows_sys::w!("pdf") as *mut u16),
            ];
            let fi: i32 = (SendMessageW((*st).cmb_fmt, 327u32, 0u64, 0i64)) as i32;
            wcscpy_s(
                std::ptr::addr_of_mut!(o.format) as *mut u16,
                16u64,
                fmts[(if (fi >= 0i32) && (fi < 7i32) {
                    fi
                } else {
                    0i32
                }) as usize],
            );
            let mut b: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            GetWindowTextW((*st).ed_q, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
            o.quality = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
            if o.quality < 10i32 {
                o.quality = 90i32;
            }
            o.overwrite = false;
            o.enable_resize = dlg_chk_is_checked((*st).chk_res);
            GetWindowTextW((*st).ed_w, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
            o.resize_w = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
            GetWindowTextW((*st).ed_h, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
            o.resize_h = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
            o.keep_aspect = true;
            o.resample_alg = (SendMessageW((*st).cmb_alg, 327u32, 0u64, 0i64)) as i32;
            o.grayscale = dlg_chk_is_checked((*st).chk_gray);
            GetWindowTextW(
                (*st).ed_wm,
                std::ptr::addr_of_mut!(o.watermark_text) as *mut u16,
                128i32,
            );
            o.enable_watermark = ((o.watermark_text[0]) as i32) != 0i32;
            let mut failed: i32 = 0i32;
            let ok: i32 = xbatch_convert(
                (*st).files,
                (*st).count,
                std::ptr::addr_of_mut!(o),
                std::ptr::addr_of_mut!(failed),
            );
            let mut msgb: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
            _snwprintf_s(
                std::ptr::addr_of_mut!(msgb) as *mut u16,
                128u64,
                (-1i32) as u64,
                (windows_sys::w!(
                    "Batch Convert complete!\nSucceeded: %d\nSkipped existing files or failed: %d"
                ) as *mut u16),
                ok,
                failed,
            );
            xui_msgbox(
                hwnd,
                std::ptr::addr_of_mut!(msgb) as *mut u16,
                (windows_sys::w!("Batch Convert") as *mut u16),
                (0i32 | 64i32) as u32,
            );
        } else {
            if id == 302i32 {
                let mut o: XBatchRenameOpts = unsafe { std::mem::zeroed::<XBatchRenameOpts>() };
                memset(
                    (std::ptr::addr_of_mut!(o)) as *mut c_void,
                    0i32,
                    524u64 as usize,
                );
                GetWindowTextW(
                    (*st).ed_tmpl,
                    std::ptr::addr_of_mut!(o.tmpl) as *mut u16,
                    128i32,
                );
                let mut b: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                GetWindowTextW((*st).ed_start, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
                o.start_num = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
                o.step = 1i32;
                GetWindowTextW(
                    (*st).ed_srch,
                    std::ptr::addr_of_mut!(o.search) as *mut u16,
                    64i32,
                );
                GetWindowTextW(
                    (*st).ed_repl,
                    std::ptr::addr_of_mut!(o.replace) as *mut u16,
                    64i32,
                );
                o.case_mode = (SendMessageW((*st).cmb_case, 327u32, 0u64, 0i64)) as i32;
                let mut failed: i32 = 0i32;
                let ok: i32 = xbatch_rename(
                    (*st).files,
                    (*st).count,
                    std::ptr::addr_of_mut!(o),
                    std::ptr::addr_of_mut!(failed),
                );
                let mut msgb: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
                _snwprintf_s(
                    std::ptr::addr_of_mut!(msgb) as *mut u16,
                    128u64,
                    (-1i32) as u64,
                    (windows_sys::w!("Batch Rename complete!\nRenamed: %d\nFailed: %d")
                        as *mut u16),
                    ok,
                    failed,
                );
                xui_msgbox(
                    hwnd,
                    std::ptr::addr_of_mut!(msgb) as *mut u16,
                    (windows_sys::w!("Batch Rename") as *mut u16),
                    (0i32 | 64i32) as u32,
                );
                DestroyWindow(hwnd);
            } else {
                if id == 2i32 {
                    DestroyWindow(hwnd);
                }
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_batch(
    owner: *mut HWND__,
    paths: *mut *mut u16,
    count: i32,
    default_dir: *mut u16,
) {
    register_dlg_class(
        (windows_sys::w!("xImgBatchDlg") as *mut u16),
        (batch_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgBatchDlg") as *mut u16),
        (windows_sys::w!("Batch Convert & Batch Rename") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        604i32,
        398i32,
        0i32,
        0i32,
        false,
    );
    let mut st: BatchDlgState = unsafe { std::mem::zeroed::<BatchDlgState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        128u64 as usize,
    );
    st.files = paths;
    st.count = count;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut hdr: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    let mut outd: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(hdr) as *mut u16,
        128u64,
        (-1i32) as u64,
        (windows_sys::w!("BATCH CONVERT (%d file(s) queued)") as *mut u16),
        count,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(outd) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\Converted") as *mut u16),
        default_dir,
    );
    add_lbl(
        dlg,
        std::ptr::addr_of_mut!(hdr) as *mut u16,
        16i32,
        12i32,
        400i32,
        20i32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Output Dir:") as *mut u16),
        16i32,
        38i32,
        72i32,
        20i32,
    );
    st.ed_out = add_edit(
        dlg,
        std::ptr::addr_of_mut!(outd) as *mut u16,
        201i32,
        92i32,
        35i32,
        495i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Format:") as *mut u16),
        16i32,
        70i32,
        55i32,
        20i32,
    );
    st.cmb_fmt = add_cmb(dlg, 202i32, 74i32, 67i32, 82i32, 200i32);
    let fmts: [*mut u16; 7] = [
        (windows_sys::w!("JPG") as *mut u16),
        (windows_sys::w!("PNG") as *mut u16),
        (windows_sys::w!("BMP") as *mut u16),
        (windows_sys::w!("TIFF") as *mut u16),
        (windows_sys::w!("GIF") as *mut u16),
        (windows_sys::w!("TGA") as *mut u16),
        (windows_sys::w!("PDF") as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 7i32 {
            {
                SendMessageW(st.cmb_fmt, 323u32, 0u64, (fmts[i as usize]) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_fmt, 334u32, 0u64, 0i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Quality:") as *mut u16),
        172i32,
        70i32,
        52i32,
        20i32,
    );
    st.ed_q = add_edit(
        dlg,
        (windows_sys::w!("90") as *mut u16),
        203i32,
        226i32,
        67i32,
        50i32,
        24i32,
        8192u32,
    );
    st.chk_gray = add_chk(
        dlg,
        (windows_sys::w!("Grayscale") as *mut u16),
        204i32,
        294i32,
        68i32,
        95i32,
        22i32,
        false,
    );
    st.chk_res = add_chk(
        dlg,
        (windows_sys::w!("Resize W/H:") as *mut u16),
        205i32,
        16i32,
        102i32,
        104i32,
        22i32,
        false,
    );
    st.ed_w = add_edit(
        dlg,
        (windows_sys::w!("1920") as *mut u16),
        206i32,
        124i32,
        100i32,
        62i32,
        24i32,
        8192u32,
    );
    st.ed_h = add_edit(
        dlg,
        (windows_sys::w!("1080") as *mut u16),
        207i32,
        194i32,
        100i32,
        62i32,
        24i32,
        8192u32,
    );
    st.cmb_alg = add_cmb(dlg, 208i32, 266i32, 100i32, 195i32, 220i32);
    {
        let mut i: i32 = 0i32;
        while i < RESAMPLE_COUNT {
            {
                SendMessageW(st.cmb_alg, 323u32, 0u64, (xedit_resample_name(i)) as i64);
            }
            i += 1;
        }
    }
    SendMessageW(st.cmb_alg, 334u32, 0u64, 0i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Watermark:") as *mut u16),
        16i32,
        136i32,
        72i32,
        20i32,
    );
    st.ed_wm = add_edit(
        dlg,
        (windows_sys::w!("") as *mut u16),
        209i32,
        92i32,
        133i32,
        300i32,
        24i32,
        0u32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Convert All") as *mut u16),
        301i32,
        465i32,
        132i32,
        122i32,
        28i32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("BATCH RENAME (Tokens: #### sequence, $N orig name, $Y $M $D date)")
            as *mut u16),
        16i32,
        188i32,
        560i32,
        20i32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Template:") as *mut u16),
        16i32,
        218i32,
        70i32,
        20i32,
    );
    st.ed_tmpl = add_edit(
        dlg,
        (windows_sys::w!("Photo_$Y$M$D_####") as *mut u16),
        210i32,
        92i32,
        215i32,
        240i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Start #:") as *mut u16),
        348i32,
        218i32,
        52i32,
        20i32,
    );
    st.ed_start = add_edit(
        dlg,
        (windows_sys::w!("1") as *mut u16),
        211i32,
        404i32,
        215i32,
        55i32,
        24i32,
        8192u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Search:") as *mut u16),
        16i32,
        252i32,
        70i32,
        20i32,
    );
    st.ed_srch = add_edit(
        dlg,
        (windows_sys::w!("") as *mut u16),
        212i32,
        92i32,
        249i32,
        170i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Replace:") as *mut u16),
        278i32,
        252i32,
        60i32,
        20i32,
    );
    st.ed_repl = add_edit(
        dlg,
        (windows_sys::w!("") as *mut u16),
        213i32,
        342i32,
        249i32,
        170i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Case:") as *mut u16),
        16i32,
        286i32,
        70i32,
        20i32,
    );
    st.cmb_case = add_cmb(dlg, 214i32, 92i32, 283i32, 150i32, 120i32);
    SendMessageW(
        st.cmb_case,
        323u32,
        0u64,
        (windows_sys::w!("Keep Original") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_case,
        323u32,
        0u64,
        (windows_sys::w!("lowercase") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_case,
        323u32,
        0u64,
        (windows_sys::w!("UPPERCASE") as *mut u16) as i64,
    );
    SendMessageW(st.cmb_case, 334u32, 0u64, 0i64);
    add_btn(
        dlg,
        (windows_sys::w!("Rename All") as *mut u16),
        302i32,
        465i32,
        282i32,
        122i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Close") as *mut u16),
        2i32,
        505i32,
        352i32,
        82i32,
        28i32,
    );
    run_modal(owner, dlg);
}

pub unsafe extern "C" fn xui_dlg_contact_sheet(
    owner: *mut HWND__,
    paths: *mut *mut u16,
    count: i32,
    default_dir: *mut u16,
) {
    let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(out) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\ContactSheet.png") as *mut u16),
        default_dir,
    );
    let mut ofn: tagOFNW = unsafe { std::mem::zeroed::<tagOFNW>() };
    memset(
        (std::ptr::addr_of_mut!(ofn)) as *mut c_void,
        0i32,
        152u64 as usize,
    );
    ofn.lStructSize = 152u32;
    ofn.hwndOwner = owner;
    ofn.lpstrFilter =
        (windows_sys::w!("PNG Image\0*.png\0JPEG Image\0*.jpg\0Multi-Page PDF\0*.pdf\0")
            as *mut u16);
    ofn.lpstrFile = std::ptr::addr_of_mut!(out) as *mut u16;
    ofn.nMaxFile = 260u32;
    ofn.Flags = 2u32;
    if !(GetSaveFileNameW(std::ptr::addr_of_mut!(ofn)) != 0) {
        return;
    }
    let mut o: XContactSheetOpts = unsafe { std::mem::zeroed::<XContactSheetOpts>() };
    memset(
        (std::ptr::addr_of_mut!(o)) as *mut c_void,
        0i32,
        548u64 as usize,
    );
    o.cols = 4i32;
    o.rows = 5i32;
    o.page_w = 1800i32;
    o.page_h = 2540i32;
    o.margin = 60i32;
    o.spacing = 28i32;
    o.bg_color = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
    o.text_color = ((30i32 | (30i32 << 8i32)) as u32) | (30u32 << 16i32);
    wcscpy_s(
        std::ptr::addr_of_mut!(o.header) as *mut u16,
        128u64,
        (windows_sys::w!("xImageRust Contact Sheet") as *mut u16),
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(o.footer) as *mut u16,
        128u64,
        (windows_sys::w!("Created with xImageRust") as *mut u16),
    );
    o.show_names = true;
    o.show_dims = true;
    o.drop_shadow = true;
    if xcreate_save_contact_sheet(
        paths,
        count,
        std::ptr::addr_of_mut!(o),
        std::ptr::addr_of_mut!(out) as *mut u16,
    ) {
        xui_msgbox(
            owner,
            (windows_sys::w!("Contact sheet created successfully!") as *mut u16),
            (windows_sys::w!("Contact Sheet") as *mut u16),
            (0i32 | 64i32) as u32,
        );
    } else {
        xui_msgbox(
            owner,
            (windows_sys::w!("Could not save every page. Check the output names and permissions.")
                as *mut u16),
            (windows_sys::w!("Contact Sheet") as *mut u16),
            (0i32 | 48i32) as u32,
        );
    }
}

pub unsafe extern "C" fn xui_dlg_montage(
    owner: *mut HWND__,
    paths: *mut *mut u16,
    count: i32,
    default_dir: *mut u16,
) {
    let mut o: XMontageOpts = unsafe { std::mem::zeroed::<XMontageOpts>() };
    memset(
        (std::ptr::addr_of_mut!(o)) as *mut c_void,
        0i32,
        28u64 as usize,
    );
    o.canvas_w = GetSystemMetrics(0i32);
    o.canvas_h = GetSystemMetrics(1i32);
    o.bg_color = ((27i32 | (30i32 << 8i32)) as u32) | (38u32 << 16i32);
    o.frame_color = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
    o.frame_width = 14i32;
    o.random_tilt = true;
    o.drop_shadow = true;
    o.seed = GetTickCount();
    let montage: *mut XImage = xcreate_montage(paths, count, std::ptr::addr_of_mut!(o));
    if (montage).is_null() {
        return;
    }
    let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(out) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImageRust_Montage.png") as *mut u16),
        default_dir,
    );
    let ok: bool = ximg_save_ex(
        montage,
        std::ptr::addr_of_mut!(out) as *mut u16,
        95i32,
        false,
    );
    ximg_free(montage);
    if !ok {
        xui_msgbox(
            owner,
            (windows_sys::w!(
                "Could not save the montage. Check whether xImageRust_Montage.png already exists."
            ) as *mut u16),
            (windows_sys::w!("Photo Montage") as *mut u16),
            (0i32 | 48i32) as u32,
        );
        return;
    }
    if xui_msgbox(owner,(windows_sys::w!("Artistic photo montage saved to xImageRust_Montage.png!\n\nSet it as your Desktop Wallpaper now?") as *mut u16),(windows_sys::w!("Wallpaper Anywhere") as *mut u16),((4i32 | 32i32)) as u32) == 6i32 {
xcreate_set_wallpaper(std::ptr::addr_of_mut!(out) as *mut u16,0i32);
}
}

pub unsafe extern "C" fn xui_dlg_print(owner: *mut HWND__, paths: *mut *mut u16, count: i32) {
    let mut o: XPrintOpts = unsafe { std::mem::zeroed::<XPrintOpts>() };
    memset(
        (std::ptr::addr_of_mut!(o)) as *mut c_void,
        0i32,
        544u64 as usize,
    );
    o.cols = 1i32;
    o.rows = 1i32;
    o.margin_in = 0.5f64;
    o.fit_to_cell = true;
    o.print_filename = true;
    xprint_images(owner, paths, count, std::ptr::addr_of_mut!(o));
}

pub unsafe extern "C" fn xui_dlg_scanner(owner: *mut HWND__, default_dir: *mut u16) {
    let mut pages: [*mut XImage; 32] = unsafe { std::mem::zeroed::<[*mut XImage; 32]>() };
    let mut cnt: i32 = 0i32;
    while cnt < 32i32 {
        let pg: *mut XImage = xscanner_acquire_page(owner);
        if (pg).is_null() {
            if cnt == 0i32 {
                xui_msgbox(
                    owner,
                    (windows_sys::w!("No scanner acquired or scan cancelled.") as *mut u16),
                    (windows_sys::w!("Scanner (WIA)") as *mut u16),
                    (0i32 | 64i32) as u32,
                );
            }
            break;
        }
        pages[({
            let place = std::ptr::addr_of_mut!(cnt);
            let prev = *place;
            *place = prev + 1i32;
            prev
        }) as usize] = pg;
        if xui_msgbox(
            owner,
            (windows_sys::w!("Page scanned! Scan another page into this batch?") as *mut u16),
            (windows_sys::w!("Batch Scan") as *mut u16),
            (4i32 | 32i32) as u32,
        ) != 6i32
        {
            break;
        }
    }
    if cnt > 0i32 {
        let mut out: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(out) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\ScannedBatch.pdf") as *mut u16),
            default_dir,
        );
        let mut ofn: tagOFNW = unsafe { std::mem::zeroed::<tagOFNW>() };
        memset(
            (std::ptr::addr_of_mut!(ofn)) as *mut c_void,
            0i32,
            152u64 as usize,
        );
        ofn.lStructSize = 152u32;
        ofn.hwndOwner = owner;
        ofn.lpstrFilter = if cnt > 1i32 {
            (windows_sys::w!("PDF Document\0*.pdf\0") as *mut u16)
        } else {
            (windows_sys::w!(
                "PDF Document\0*.pdf\0PNG Image\0*.png\0JPEG Image\0*.jpg\0TIFF\0*.tif\0"
            ) as *mut u16)
        };
        ofn.lpstrFile = std::ptr::addr_of_mut!(out) as *mut u16;
        ofn.nMaxFile = 260u32;
        ofn.Flags = 2u32;
        ofn.lpstrDefExt = (windows_sys::w!("pdf") as *mut u16);
        while GetSaveFileNameW(std::ptr::addr_of_mut!(ofn)) != 0 {
            let pdf: bool = !(_wcsicmp(
                PathFindExtensionW(std::ptr::addr_of_mut!(out) as *mut u16),
                (windows_sys::w!(".pdf") as *mut u16),
            ) != 0);
            if (cnt > 1i32) && (!pdf) {
                xui_msgbox(
                    owner,
                    (windows_sys::w!("Choose a PDF filename to save all pages.") as *mut u16),
                    (windows_sys::w!("Batch Scan") as *mut u16),
                    (0i32 | 48i32) as u32,
                );
                continue;
            }
            if (if (pdf as i32) != 0 {
                (ximg_save_pdf_pages(
                    std::ptr::addr_of_mut!(pages) as *mut *mut XImage,
                    cnt,
                    std::ptr::addr_of_mut!(out) as *mut u16,
                    90i32,
                )) as i32
            } else {
                (ximg_save(pages[0], std::ptr::addr_of_mut!(out) as *mut u16, 90i32)) as i32
            }) != 0
            {
                break;
            }
            xui_msgbox(
                owner,
                (windows_sys::w!("Save failed. Choose another destination.") as *mut u16),
                (windows_sys::w!("Batch Scan") as *mut u16),
                (0i32 | 48i32) as u32,
            );
        }
        {
            let mut i: i32 = 0i32;
            while i < cnt {
                {
                    ximg_free(pages[i as usize]);
                }
                i += 1;
            }
        }
    }
}

pub unsafe extern "C" fn xui_dlg_email(owner: *mut HWND__, paths: *mut *mut u16, count: i32) {
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut out_dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut first: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
    _snwprintf_s(
        std::ptr::addr_of_mut!(out_dir) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%sxImageRust_Email_%u") as *mut u16),
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        GetTickCount(),
    );
    let n: i32 = xcreate_export_email(
        paths,
        count,
        1600i32,
        82i32,
        std::ptr::addr_of_mut!(out_dir) as *mut u16,
        std::ptr::addr_of_mut!(first) as *mut u16,
    );
    if n > 0i32 {
        ShellExecuteW(
            std::ptr::null_mut::<HWND__>(),
            (windows_sys::w!("open") as *mut u16),
            (windows_sys::w!("mailto:?subject=Shared%20Photos") as *mut u16),
            std::ptr::null_mut::<u16>(),
            std::ptr::null_mut::<u16>(),
            1i32,
        );
        let mut arg: [u16; 276] = unsafe { std::mem::zeroed::<[u16; 276]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(arg) as *mut u16,
            (260i32 + 16i32) as u64,
            (-1i32) as u64,
            (windows_sys::w!("/select,\"%s\"") as *mut u16),
            std::ptr::addr_of_mut!(first) as *mut u16,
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
}

pub unsafe extern "C" fn exif_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut ExifDlgState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut ExifDlgState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        if (((wp & 65535u64) as u16) as i32) == 1i32 {
            let mut wcom: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
            let mut u8: [i8; 1024] = unsafe { std::mem::zeroed::<[i8; 1024]>() };
            GetWindowTextW(
                (*st).ed_com,
                std::ptr::addr_of_mut!(wcom) as *mut u16,
                1024i32,
            );
            WideCharToMultiByte(
                65001u32,
                0u32,
                std::ptr::addr_of_mut!(wcom) as *mut u16,
                -1i32,
                std::ptr::addr_of_mut!(u8) as *mut i8,
                1024i32,
                std::ptr::null_mut::<i8>(),
                std::ptr::null_mut::<i32>(),
            );
            if xmeta_write_jpeg_comment_lossless((*st).path, std::ptr::addr_of_mut!(u8) as *mut i8)
            {
                xui_msgbox(
                    hwnd,
                    (windows_sys::w!("JPEG comment saved losslessly (zero recompression).")
                        as *mut u16),
                    (windows_sys::w!("EXIF & Comment") as *mut u16),
                    (0i32 | 64i32) as u32,
                );
            }
            DestroyWindow(hwnd);
        } else {
            if (((wp & 65535u64) as u16) as i32) == 2i32 {
                DestroyWindow(hwnd);
            }
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_exif_comment(owner: *mut HWND__, file_path: *mut u16) {
    register_dlg_class(
        (windows_sys::w!("xImgExifDlg") as *mut u16),
        (exif_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgExifDlg") as *mut u16),
        (windows_sys::w!("EXIF Metadata & Lossless JPEG Comment") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        508i32,
        352i32,
        0i32,
        0i32,
        false,
    );
    let mut st: ExifDlgState = ExifDlgState {
        path: file_path,
        ed_com: std::ptr::null_mut::<HWND__>(),
    };
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    let mut m: XMetadata = unsafe { std::mem::zeroed::<XMetadata>() };
    xmeta_read(file_path, std::ptr::addr_of_mut!(m));
    let mut info: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
    _snwprintf_s(std::ptr::addr_of_mut!(info) as *mut u16,1024u64,((-1i32)) as u64,(windows_sys::w!("File: %s\r\nFormat: %s  |  Dimensions: %d x %d  |  File Size: %lld bytes\r\nCamera: %s %s\r\nDate Taken: %s\r\nExposure: %s   Aperture: %s   ISO: %s   Focal: %s") as *mut u16),PathFindFileNameW(file_path),std::ptr::addr_of_mut!(m.format) as *mut u16,m.width,m.height,m.file_size,std::ptr::addr_of_mut!(m.camera_make) as *mut u16,std::ptr::addr_of_mut!(m.camera_model) as *mut u16,std::ptr::addr_of_mut!(m.date_taken) as *mut u16,std::ptr::addr_of_mut!(m.exposure) as *mut u16,std::ptr::addr_of_mut!(m.fnumber) as *mut u16,std::ptr::addr_of_mut!(m.iso) as *mut u16,std::ptr::addr_of_mut!(m.focal_length) as *mut u16);
    add_lbl(
        dlg,
        std::ptr::addr_of_mut!(info) as *mut u16,
        16i32,
        14i32,
        476i32,
        130i32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("JPEG Comment (Lossless COM marker):") as *mut u16),
        16i32,
        154i32,
        360i32,
        20i32,
    );
    let mut wcom: [u16; 1024] = unsafe { std::mem::zeroed::<[u16; 1024]>() };
    MultiByteToWideChar(
        65001u32,
        0u32,
        std::ptr::addr_of_mut!(m.jpeg_comment) as *mut i8,
        -1i32,
        std::ptr::addr_of_mut!(wcom) as *mut u16,
        1024i32,
    );
    st.ed_com = add_edit(
        dlg,
        std::ptr::addr_of_mut!(wcom) as *mut u16,
        101i32,
        16i32,
        178i32,
        476i32,
        110i32,
        ((4i32 | 64i32) | 4096i32) as u32,
    );
    EnableWindow(st.ed_com, (xmeta_is_jpeg(file_path)) as i32);
    let okb: *mut HWND__ = add_btn(
        dlg,
        (windows_sys::w!("Save Comment") as *mut u16),
        1i32,
        290i32,
        306i32,
        110i32,
        28i32,
    );
    EnableWindow(okb, (xmeta_is_jpeg(file_path)) as i32);
    add_btn(
        dlg,
        (windows_sys::w!("Close") as *mut u16),
        2i32,
        410i32,
        306i32,
        82i32,
        28i32,
    );
    run_modal(owner, dlg);
}

pub static mut global_k_upd_freq_hours: [i32; 7] = [0i32, 1i32, 6i32, 12i32, 24i32, 168i32, 720i32];

pub static mut global_k_upd_freq_labels: [*mut u16; 7] = [
    (windows_sys::w!("Every Launch") as *mut u16),
    (windows_sys::w!("Every Hour") as *mut u16),
    (windows_sys::w!("Every 6 Hours") as *mut u16),
    (windows_sys::w!("Every 12 Hours") as *mut u16),
    (windows_sys::w!("Daily (Default)") as *mut u16),
    (windows_sys::w!("Weekly") as *mut u16),
    (windows_sys::w!("Monthly") as *mut u16),
];

pub unsafe extern "C" fn settings_retheme_dlg(hwnd: *mut HWND__, st: *mut SetDlgState) {
    xtheme_apply_window(hwnd);
    xtheme_style_control((*st).cmb_theme, 1i32);
    xtheme_style_control((*st).cmb_upd_freq, 1i32);
    xtheme_style_control((*st).cmb_wheel, 1i32);
    xtheme_style_control((*st).cmb_mshp, 1i32);
    xtheme_style_control((*st).ed_owner, 0i32);
    xtheme_style_control((*st).ed_repo, 0i32);
    xtheme_style_control((*st).ed_msz, 0i32);
    xtheme_style_control((*st).ed_mzm, 0i32);
    xtheme_style_control((*st).ed_ext_exe, 0i32);
    RedrawWindow(
        hwnd,
        std::ptr::null_mut::<tagRECT>(),
        std::ptr::null_mut::<HRGN__>(),
        (((1i32 | 128i32) | 4i32) | 256i32) as u32,
    );
}

pub unsafe extern "C" fn settings_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut SetDlgState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut SetDlgState;
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(
            (wp) as *mut HDC__,
            std::ptr::addr_of_mut!(rc),
            g_theme.br_win_bg,
        );
        return 1i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        if ((((wp & 65535u64) as u16) as i32) == 101i32)
            && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 1i32)
        {
            let preview_mode: i32 = (SendMessageW((*st).cmb_theme, 327u32, 0u64, 0i64)) as i32;
            xtheme_set_mode(preview_mode);
            settings_retheme_dlg(hwnd, st);
            return 0i64;
        }
        if ((((wp & 65535u64) as u16) as i32) == 102i32)
            && (((((wp >> 16i32) & 65535u64) as u16) as i32) == 0i32)
        {
            EnableWindow(
                (*st).cmb_upd_freq,
                (dlg_chk_is_checked((*st).chk_upd)) as i32,
            );
            return 0i64;
        }
        if (((wp & 65535u64) as u16) as i32) == 116i32 {
            let reg_ok: bool = xsettings_register_file_assocs(
                std::ptr::null_mut::<u16>(),
                std::ptr::null_mut::<u16>(),
            );
            if !reg_ok {
                xui_msgbox(
                    hwnd,
                    (windows_sys::w!("Could not register Windows file associations for xImageRust.")
                        as *mut u16),
                    (windows_sys::w!("Default App") as *mut u16),
                    (0i32 | 16i32) as u32,
                );
            } else {
                if !xsettings_open_default_apps() {
                    xui_msgbox(hwnd,(windows_sys::w!("xImageRust has been registered for image file types!\n\nYou can now choose xImageRust under Explorer 'Open with' or Windows Settings -> Apps -> Default apps.") as *mut u16),(windows_sys::w!("Default App") as *mut u16),((0i32 | 64i32)) as u32);
                }
            }
            return 0i64;
        }
        if (((wp & 65535u64) as u16) as i32) == 1i32 {
            g_settings.theme_mode = (SendMessageW((*st).cmb_theme, 327u32, 0u64, 0i64)) as i32;
            g_settings.auto_update_enabled = dlg_chk_is_checked((*st).chk_upd);
            let fsel: i32 = (SendMessageW((*st).cmb_upd_freq, 327u32, 0u64, 0i64)) as i32;
            if (fsel >= 0i32) && (fsel < ((28u64 / 4u64) as i32)) {
                g_settings.update_check_interval_hours = global_k_upd_freq_hours[fsel as usize];
            } else {
                if ((((*st).has_custom_upd_hours) as i32) != 0) && (fsel == ((28u64 / 4u64) as i32))
                {
                    g_settings.update_check_interval_hours = (*st).custom_upd_hours;
                }
            }
            GetWindowTextW(
                (*st).ed_owner,
                std::ptr::addr_of_mut!(g_settings.github_owner) as *mut u16,
                64i32,
            );
            GetWindowTextW(
                (*st).ed_repo,
                std::ptr::addr_of_mut!(g_settings.github_repo) as *mut u16,
                64i32,
            );
            g_settings.allow_dual_instances = dlg_chk_is_checked((*st).chk_dual);
            g_settings.esc_to_exit = dlg_chk_is_checked((*st).chk_esc_exit);
            g_settings.wheel_action = (SendMessageW((*st).cmb_wheel, 327u32, 0u64, 0i64)) as i32;
            g_settings.single_click_actual_size = dlg_chk_is_checked((*st).chk_click);
            g_settings.auto_rotate_exif = dlg_chk_is_checked((*st).chk_rot);
            g_settings.smooth_scaling = dlg_chk_is_checked((*st).chk_smooth);
            g_settings.magnifier_enabled = dlg_chk_is_checked((*st).chk_mag);
            let mut b: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            GetWindowTextW((*st).ed_msz, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
            g_settings.magnifier_size = _wtoi(std::ptr::addr_of_mut!(b) as *mut u16);
            GetWindowTextW((*st).ed_mzm, std::ptr::addr_of_mut!(b) as *mut u16, 32i32);
            g_settings.magnifier_zoom = wcstod(
                std::ptr::addr_of_mut!(b) as *mut u16,
                std::ptr::null_mut::<*mut u16>(),
            );
            g_settings.magnifier_shape = (SendMessageW((*st).cmb_mshp, 327u32, 0u64, 0i64)) as i32;
            GetWindowTextW(
                (*st).ed_ext_exe,
                std::ptr::addr_of_mut!(g_settings.editors[0].exe_path) as *mut u16,
                260i32,
            );
            if g_settings.editor_count == 0i32 {
                g_settings.editor_count = 1i32;
            }
            let want_port: bool = dlg_chk_is_checked((*st).chk_port);
            if (want_port as i32) != ((g_settings.portable_mode) as i32) {
                xsettings_set_portable(
                    std::ptr::addr_of_mut!(g_settings),
                    want_port,
                    std::ptr::null_mut::<u16>(),
                );
            } else {
                xsettings_save(
                    std::ptr::addr_of_mut!(g_settings),
                    std::ptr::null_mut::<u16>(),
                );
            }
            xtheme_set_mode(g_settings.theme_mode);
            (*st).saved = true;
            DestroyWindow(hwnd);
        } else {
            if (((wp & 65535u64) as u16) as i32) == 2i32 {
                xtheme_set_mode((*st).prev_theme);
                DestroyWindow(hwnd);
            }
        }
    }
    if ((msg == 16u32) && (!(st).is_null())) && (!(*st).saved) {
        xtheme_set_mode((*st).prev_theme);
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_settings(owner: *mut HWND__) -> bool {
    register_dlg_class(
        (windows_sys::w!("xImgSetDlg") as *mut u16),
        (settings_proc) as *mut c_void,
    );
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgSetDlg") as *mut u16),
        (windows_sys::w!("xImageRust Settings") as *mut u16),
        (2147483648u32 | 12582912u32) | 524288u32,
        1u32,
        542i32,
        586i32,
        0i32,
        0i32,
        false,
    );
    let mut st: SetDlgState = unsafe { std::mem::zeroed::<SetDlgState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        152u64 as usize,
    );
    st.prev_theme = g_settings.theme_mode;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    add_lbl(
        dlg,
        (windows_sys::w!("Theme Mode:") as *mut u16),
        16i32,
        16i32,
        120i32,
        20i32,
    );
    st.cmb_theme = add_cmb(dlg, 101i32, 145i32, 13i32, 240i32, 120i32);
    SendMessageW(
        st.cmb_theme,
        323u32,
        0u64,
        (windows_sys::w!("Follow System (Default)") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_theme,
        323u32,
        0u64,
        (windows_sys::w!("Light Mode") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_theme,
        323u32,
        0u64,
        (windows_sys::w!("Dark Mode") as *mut u16) as i64,
    );
    SendMessageW(st.cmb_theme, 334u32, (g_settings.theme_mode) as u64, 0i64);
    st.chk_upd = add_chk(
        dlg,
        (windows_sys::w!("Enable Auto-Update from GitHub Releases") as *mut u16),
        102i32,
        16i32,
        50i32,
        350i32,
        22i32,
        g_settings.auto_update_enabled,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Check Frequency:") as *mut u16),
        16i32,
        80i32,
        120i32,
        20i32,
    );
    st.cmb_upd_freq = add_cmb(dlg, 118i32, 145i32, 77i32, 240i32, 220i32);
    let mut matched_idx: i32 = -1i32;
    {
        let mut i: i32 = 0i32;
        while i < ((28u64 / 4u64) as i32) {
            {
                SendMessageW(
                    st.cmb_upd_freq,
                    323u32,
                    0u64,
                    (global_k_upd_freq_labels[i as usize]) as i64,
                );
                if global_k_upd_freq_hours[i as usize] == g_settings.update_check_interval_hours {
                    matched_idx = i;
                }
            }
            i += 1;
        }
    }
    if (matched_idx < 0i32) && (g_settings.update_check_interval_hours > 0i32) {
        let mut custom_lbl: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(custom_lbl) as *mut u16,
            64u64,
            (-1i32) as u64,
            (windows_sys::w!("Every %d Hours (Custom)") as *mut u16),
            g_settings.update_check_interval_hours,
        );
        SendMessageW(
            st.cmb_upd_freq,
            323u32,
            0u64,
            (std::ptr::addr_of_mut!(custom_lbl) as *mut u16) as i64,
        );
        st.has_custom_upd_hours = true;
        st.custom_upd_hours = g_settings.update_check_interval_hours;
        matched_idx = (28u64 / 4u64) as i32;
    }
    if matched_idx < 0i32 {
        matched_idx = 4i32;
    }
    SendMessageW(st.cmb_upd_freq, 334u32, matched_idx as u64, 0i64);
    EnableWindow(st.cmb_upd_freq, (g_settings.auto_update_enabled) as i32);
    add_lbl(
        dlg,
        (windows_sys::w!("GitHub Owner:") as *mut u16),
        16i32,
        112i32,
        95i32,
        20i32,
    );
    st.ed_owner = add_edit(
        dlg,
        std::ptr::addr_of_mut!(g_settings.github_owner) as *mut u16,
        103i32,
        115i32,
        109i32,
        140i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Repo:") as *mut u16),
        270i32,
        112i32,
        45i32,
        20i32,
    );
    st.ed_repo = add_edit(
        dlg,
        std::ptr::addr_of_mut!(g_settings.github_repo) as *mut u16,
        104i32,
        320i32,
        109i32,
        150i32,
        24i32,
        0u32,
    );
    st.chk_port = add_chk(
        dlg,
        (windows_sys::w!("Portable Mode (store settings && DB in app folder for USB)") as *mut u16),
        105i32,
        16i32,
        144i32,
        460i32,
        22i32,
        g_settings.portable_mode,
    );
    st.chk_dual = add_chk(
        dlg,
        (windows_sys::w!("Allow Dual / Multiple Instances") as *mut u16),
        106i32,
        16i32,
        170i32,
        300i32,
        22i32,
        g_settings.allow_dual_instances,
    );
    st.chk_esc_exit = add_chk(
        dlg,
        (windows_sys::w!("Press Esc key to exit xImageRust") as *mut u16),
        117i32,
        16i32,
        196i32,
        300i32,
        22i32,
        g_settings.esc_to_exit,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Mouse Wheel Action:") as *mut u16),
        16i32,
        232i32,
        130i32,
        20i32,
    );
    st.cmb_wheel = add_cmb(dlg, 107i32, 155i32, 229i32, 210i32, 120i32);
    SendMessageW(
        st.cmb_wheel,
        323u32,
        0u64,
        (windows_sys::w!("Zoom In / Out") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_wheel,
        323u32,
        0u64,
        (windows_sys::w!("Next / Previous Image") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_wheel,
        323u32,
        0u64,
        (windows_sys::w!("Scroll Vertically") as *mut u16) as i64,
    );
    SendMessageW(st.cmb_wheel, 334u32, (g_settings.wheel_action) as u64, 0i64);
    st.chk_click = add_chk(
        dlg,
        (windows_sys::w!("Single-click toggles Best Fit / Actual Size (100%)") as *mut u16),
        108i32,
        16i32,
        262i32,
        380i32,
        22i32,
        g_settings.single_click_actual_size,
    );
    st.chk_rot = add_chk(
        dlg,
        (windows_sys::w!("Auto-rotate images by EXIF orientation") as *mut u16),
        109i32,
        16i32,
        286i32,
        320i32,
        22i32,
        g_settings.auto_rotate_exif,
    );
    st.chk_smooth = add_chk(
        dlg,
        (windows_sys::w!("Smooth high-quality scaling") as *mut u16),
        110i32,
        16i32,
        310i32,
        260i32,
        22i32,
        g_settings.smooth_scaling,
    );
    st.chk_mag = add_chk(
        dlg,
        (windows_sys::w!("Enable One-Click Magnifier (hold Left click)") as *mut u16),
        111i32,
        16i32,
        344i32,
        360i32,
        22i32,
        g_settings.magnifier_enabled,
    );
    let mut ms: [u16; 16] = unsafe { std::mem::zeroed::<[u16; 16]>() };
    let mut mz: [u16; 16] = unsafe { std::mem::zeroed::<[u16; 16]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(ms) as *mut u16,
        16u64,
        (-1i32) as u64,
        (windows_sys::w!("%d") as *mut u16),
        g_settings.magnifier_size,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(mz) as *mut u16,
        16u64,
        (-1i32) as u64,
        (windows_sys::w!("%.1f") as *mut u16),
        g_settings.magnifier_zoom,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Mag Size:") as *mut u16),
        16i32,
        376i32,
        65i32,
        20i32,
    );
    st.ed_msz = add_edit(
        dlg,
        std::ptr::addr_of_mut!(ms) as *mut u16,
        112i32,
        84i32,
        373i32,
        60i32,
        24i32,
        8192u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Zoom:") as *mut u16),
        158i32,
        376i32,
        45i32,
        20i32,
    );
    st.ed_mzm = add_edit(
        dlg,
        std::ptr::addr_of_mut!(mz) as *mut u16,
        113i32,
        208i32,
        373i32,
        55i32,
        24i32,
        0u32,
    );
    st.cmb_mshp = add_cmb(dlg, 114i32, 280i32, 373i32, 110i32, 100i32);
    SendMessageW(
        st.cmb_mshp,
        323u32,
        0u64,
        (windows_sys::w!("Square") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_mshp,
        323u32,
        0u64,
        (windows_sys::w!("Circle") as *mut u16) as i64,
    );
    SendMessageW(
        st.cmb_mshp,
        334u32,
        (g_settings.magnifier_shape) as u64,
        0i64,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Primary External Editor (Hotkey E):") as *mut u16),
        16i32,
        416i32,
        250i32,
        20i32,
    );
    st.ed_ext_exe = add_edit(
        dlg,
        std::ptr::addr_of_mut!(g_settings.editors[0].exe_path) as *mut u16,
        115i32,
        16i32,
        438i32,
        510i32,
        24i32,
        0u32,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Windows File Associations:") as *mut u16),
        16i32,
        472i32,
        190i32,
        20i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Register && Set as Default App...") as *mut u16),
        116i32,
        16i32,
        494i32,
        235i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Save Settings") as *mut u16),
        1i32,
        320i32,
        540i32,
        115i32,
        28i32,
    );
    add_btn(
        dlg,
        (windows_sys::w!("Cancel") as *mut u16),
        2i32,
        444i32,
        540i32,
        82i32,
        28i32,
    );
    run_modal(owner, dlg);
    return st.saved;
}

pub unsafe extern "C" fn normalize_notes_crlf(utf8: *mut i8, out: *mut u16, cap: u64) {
    if ((out).is_null()) || (cap == 0u64) {
        return;
    }
    (*(out).offset((0i32) as isize)) = 0u16;
    if ((utf8).is_null()) || (!((*(utf8).offset((0i32) as isize)) != 0)) {
        wcscpy_s(
            out,
            cap,
            (windows_sys::w!(
                "A new version of xImageRust is ready to download from GitHub Releases."
            ) as *mut u16),
        );
        return;
    }
    let raw: *mut u16 = (calloc(4096u64, 2u64)) as *mut u16;
    if (raw).is_null() {
        wcscpy_s(
            out,
            cap,
            (windows_sys::w!(
                "A new version of xImageRust is ready to download from GitHub Releases."
            ) as *mut u16),
        );
        return;
    }
    MultiByteToWideChar(65001u32, 0u32, utf8, -1i32, raw, 4096i32);
    let mut pos: u64 = 0u64;
    {
        let mut i: u64 = 0u64;
        while (((*(raw).offset((i) as isize)) as i32) != 0) && ((pos + 2u64) < cap) {
            {
                if ((*(raw).offset((i) as isize)) as i32) == 13i32 {
                    (*(out).offset(
                        ({
                            let place = std::ptr::addr_of_mut!(pos);
                            let prev = *place;
                            *place = prev + 1u64;
                            prev
                        }) as isize,
                    )) = 13u16;
                    if ((*(raw).offset((i + 1u64) as isize)) as i32) == 10i32 {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = 10u16;
                        i += 1;
                    } else {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = 10u16;
                    }
                } else {
                    if ((*(raw).offset((i) as isize)) as i32) == 10i32 {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = 13u16;
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = 10u16;
                    } else {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = *(raw).offset((i) as isize);
                    }
                }
            }
            i += 1;
        }
    }
    (*(out).offset((pos) as isize)) = 0u16;
    free((raw) as *mut c_void);
    if !((*(out).offset((0i32) as isize)) != 0) {
        wcscpy_s(
            out,
            cap,
            (windows_sys::w!(
                "A new version of xImageRust is ready to download from GitHub Releases."
            ) as *mut u16),
        );
    }
}

pub unsafe extern "C" fn update_dlg_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut UpdateDlgState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut UpdateDlgState;
    if (((msg == 312u32) && (!(st).is_null())) && (!((*st).ed_notes).is_null()))
        && (((lp) as *mut HWND__) == (*st).ed_notes)
    {
        SetTextColor((wp) as *mut HDC__, g_theme.text_primary);
        SetBkColor((wp) as *mut HDC__, g_theme.input_bg);
        return (g_theme.br_input_bg) as i64;
    }
    let mut cc: i64 = 0i64;
    if handle_common_theme_msg(msg, wp, lp, std::ptr::addr_of_mut!(cc)) {
        return cc;
    }
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        FillRect(dc, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let mut foot: tagRECT = tagRECT {
            left: 0i32,
            top: (*st).footer_y,
            right: rc.right,
            bottom: rc.bottom,
        };
        FillRect(dc, std::ptr::addr_of_mut!(foot), g_theme.br_toolbar_bg);
        let sep: *mut HPEN__ = CreatePen(0i32, 1i32, g_theme.border);
        let osep: *mut c_void = SelectObject(dc, (sep) as *mut c_void);
        MoveToEx(dc, 0i32, (*st).footer_y, std::ptr::null_mut::<tagPOINT>());
        LineTo(dc, rc.right, (*st).footer_y);
        SelectObject(dc, osep);
        DeleteObject((sep) as *mut c_void);
        let bbr: *mut HBRUSH__ = CreateSolidBrush(g_theme.accent);
        let bpn: *mut HPEN__ = CreatePen(0i32, 1i32, g_theme.accent);
        let ob: *mut c_void = SelectObject(dc, (bbr) as *mut c_void);
        let op: *mut c_void = SelectObject(dc, (bpn) as *mut c_void);
        Ellipse(dc, 16i32, 18i32, 50i32, 52i32);
        SelectObject(dc, op);
        SelectObject(dc, ob);
        DeleteObject((bbr) as *mut c_void);
        DeleteObject((bpn) as *mut c_void);
        let ap: *mut HPEN__ = CreatePen(
            0i32,
            2i32,
            ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32),
        );
        let oap: *mut c_void = SelectObject(dc, (ap) as *mut c_void);
        MoveToEx(dc, 33i32, 42i32, std::ptr::null_mut::<tagPOINT>());
        LineTo(dc, 33i32, 27i32);
        MoveToEx(dc, 27i32, 33i32, std::ptr::null_mut::<tagPOINT>());
        LineTo(dc, 33i32, 27i32);
        LineTo(dc, 39i32, 33i32);
        SelectObject(dc, oap);
        DeleteObject((ap) as *mut c_void);
        SetBkMode(dc, 1i32);
        SetTextColor(dc, g_theme.text_primary);
        let of: *mut c_void = SelectObject(dc, (g_theme.font_bold) as *mut c_void);
        let mut hrc: tagRECT = tagRECT {
            left: 62i32,
            top: 17i32,
            right: (rc.right - 16i32),
            bottom: 36i32,
        };
        DrawTextW(
            dc,
            std::ptr::addr_of_mut!((*st).heading) as *mut u16,
            -1i32,
            std::ptr::addr_of_mut!(hrc),
            ((((0i32 | 4i32) | 32i32) | 32768i32) | 2048i32) as u32,
        );
        SetTextColor(dc, g_theme.text_secondary);
        SelectObject(dc, (g_theme.font_small) as *mut c_void);
        let mut src_rc: tagRECT = tagRECT {
            left: 62i32,
            top: 36i32,
            right: (rc.right - 16i32),
            bottom: 54i32,
        };
        DrawTextW(
            dc,
            std::ptr::addr_of_mut!((*st).subline) as *mut u16,
            -1i32,
            std::ptr::addr_of_mut!(src_rc),
            ((((0i32 | 4i32) | 32i32) | 32768i32) | 2048i32) as u32,
        );
        SelectObject(dc, of);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 273u32) && (!(st).is_null()) {
        let id: i32 = ((wp & 65535u64) as u16) as i32;
        if id == 1i32 {
            (*st).action = (*st).default_action;
            DestroyWindow(hwnd);
            return 0i64;
        }
        if id == 102i32 {
            (*st).action = XUPD_ACT_VIEW_PAGE;
            DestroyWindow(hwnd);
            return 0i64;
        }
        if id == 2i32 {
            (*st).action = XUPD_ACT_LATER;
            DestroyWindow(hwnd);
            return 0i64;
        }
    }
    if (msg == 16u32) && (!(st).is_null()) {
        (*st).action = XUPD_ACT_LATER;
        DestroyWindow(hwnd);
        return 0i64;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_update_available(
    owner: *mut HWND__,
    rel: *mut XUpdateRelease,
) -> i32 {
    if (rel).is_null() {
        return XUPD_ACT_LATER;
    }
    register_dlg_class(
        (windows_sys::w!("xImgUpdateDlg") as *mut u16),
        (update_dlg_proc) as *mut c_void,
    );
    let style: u32 = (2147483648u32 | 12582912u32) | 524288u32;
    let ex_style: u32 = 1u32;
    let client_w: i32 = 500i32;
    let footer_y: i32 = 290i32;
    let client_h: i32 = footer_y + 52i32;
    let dlg: *mut HWND__ = create_modal_window(
        owner,
        (windows_sys::w!("xImgUpdateDlg") as *mut u16),
        (windows_sys::w!("xImageRust Update Available") as *mut u16),
        style,
        ex_style,
        client_w,
        client_h,
        0i32,
        0i32,
        false,
    );
    if (dlg).is_null() {
        return XUPD_ACT_LATER;
    }
    let mut st: UpdateDlgState = unsafe { std::mem::zeroed::<UpdateDlgState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        664u64 as usize,
    );
    st.footer_y = footer_y;
    st.action = XUPD_ACT_LATER;
    let mut wtag: [u16; 64] = unsafe { std::mem::zeroed::<[u16; 64]>() };
    MultiByteToWideChar(
        65001u32,
        0u32,
        if (((*rel).tag_name[0]) as i32) != 0 {
            std::ptr::addr_of_mut!((*rel).tag_name) as *mut i8
        } else {
            b"new\x00".as_ptr() as *mut i8
        },
        -1i32,
        std::ptr::addr_of_mut!(wtag) as *mut u16,
        64i32,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(st.heading) as *mut u16,
        160u64,
        (-1i32) as u64,
        (windows_sys::w!("A new version of xImageRust (%s) is available!") as *mut u16),
        std::ptr::addr_of_mut!(wtag) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(st.subline) as *mut u16,
        160u64,
        (-1i32) as u64,
        (windows_sys::w!("Installed: v%s   |   Latest: %s") as *mut u16),
        (windows_sys::w!("1.5.0") as *mut u16),
        std::ptr::addr_of_mut!(wtag) as *mut u16,
    );
    add_lbl(
        dlg,
        (windows_sys::w!("Release Notes:") as *mut u16),
        16i32,
        68i32,
        160i32,
        20i32,
    );
    let wnotes: *mut u16 = (calloc(8192u64, 2u64)) as *mut u16;
    if !(wnotes).is_null() {
        normalize_notes_crlf(
            std::ptr::addr_of_mut!((*rel).notes) as *mut i8,
            wnotes,
            8192u64,
        );
    }
    st.ed_notes = CreateWindowExW(
        0u32,
        (windows_sys::w!("EDIT") as *mut u16),
        if !(wnotes).is_null() {
            wnotes
        } else {
            (windows_sys::w!("") as *mut u16)
        },
        (((((((1073741824i32 | 268435456i32) | 8388608i32) | 2097152i32) | 65536i32) | 4i32)
            | 2048i32)
            | 64i32) as u32,
        16i32,
        90i32,
        client_w - 32i32,
        184i32,
        dlg,
        (101i32) as *mut HMENU__,
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    free((wnotes) as *mut c_void);
    SendMessageW(st.ed_notes, 48u32, (g_theme.font_ui) as u64, 1i64);
    xtheme_style_control(st.ed_notes, 0i32);
    let has_asset: bool = (((*rel).asset_url[0]) as i32) != 0i32;
    let has_page: bool = (((*rel).html_url[0]) as i32) != 0i32;
    let mut focus_btn: *mut HWND__ = std::ptr::null_mut::<HWND__>();
    if has_asset {
        st.default_action = XUPD_ACT_DOWNLOAD;
        if has_page {
            add_btn(
                dlg,
                (windows_sys::w!("View on GitHub") as *mut u16),
                102i32,
                16i32,
                footer_y + 11i32,
                118i32,
                30i32,
            );
        }
        focus_btn = add_btn(
            dlg,
            (windows_sys::w!("Download && Update") as *mut u16),
            1i32,
            client_w - 248i32,
            footer_y + 11i32,
            142i32,
            30i32,
        );
        add_btn(
            dlg,
            (windows_sys::w!("Later") as *mut u16),
            2i32,
            client_w - 98i32,
            footer_y + 11i32,
            82i32,
            30i32,
        );
    } else {
        if has_page {
            st.default_action = XUPD_ACT_VIEW_PAGE;
            focus_btn = add_btn(
                dlg,
                (windows_sys::w!("Open Release Page") as *mut u16),
                102i32,
                client_w - 248i32,
                footer_y + 11i32,
                142i32,
                30i32,
            );
            add_btn(
                dlg,
                (windows_sys::w!("Later") as *mut u16),
                2i32,
                client_w - 98i32,
                footer_y + 11i32,
                82i32,
                30i32,
            );
        } else {
            st.default_action = XUPD_ACT_LATER;
            focus_btn = add_btn(
                dlg,
                (windows_sys::w!("OK") as *mut u16),
                2i32,
                client_w - 98i32,
                footer_y + 11i32,
                82i32,
                30i32,
            );
        }
    }
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    if !(focus_btn).is_null() {
        SetFocus(focus_btn);
    }
    run_modal(owner, dlg);
    return st.action;
}

pub unsafe extern "C" fn cap_proc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let st: *mut CapState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CapState;
    if msg == 20u32 {
        return 1i64;
    }
    if (msg == 256u32) && (wp == 27u64) {
        DestroyWindow(hwnd);
        return 0i64;
    }
    if (msg == 15u32) && (!(st).is_null()) {
        let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
        let dc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
        let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
        GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
        let mem: *mut HDC__ = CreateCompatibleDC(dc);
        let bm: *mut HBITMAP__ = CreateCompatibleBitmap(dc, rc.right, rc.bottom);
        let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
        ximg_draw_to_hdc(mem, (*st).full, 0i32, 0i32, rc.right, rc.bottom, false);
        if (*st).drag {
            let pen: *mut HPEN__ = CreatePen(
                0i32,
                2i32,
                if (((*st).freehand) as i32) != 0 {
                    ((255i32 | (80i32 << 8i32)) as u32) | (40u32 << 16i32)
                } else {
                    ((56i32 | (189i32 << 8i32)) as u32) | (248u32 << 16i32)
                },
            );
            let op: *mut c_void = SelectObject(mem, (pen) as *mut c_void);
            let ob2: *mut c_void = SelectObject(mem, GetStockObject(5i32));
            if ((((*st).freehand) as i32) != 0) && ((*st).pt_cnt >= 2i32) {
                Polyline(mem, (*st).pts, (*st).pt_cnt);
            } else {
                Rectangle(mem, (*st).p1.x, (*st).p1.y, (*st).p2.x, (*st).p2.y);
            }
            SelectObject(mem, ob2);
            SelectObject(mem, op);
            DeleteObject((pen) as *mut c_void);
        }
        BitBlt(
            dc,
            0i32,
            0i32,
            rc.right,
            rc.bottom,
            mem,
            0i32,
            0i32,
            13369376u32,
        );
        SelectObject(mem, ob);
        DeleteObject((bm) as *mut c_void);
        DeleteDC(mem);
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return 0i64;
    }
    if (msg == 513u32) && (!(st).is_null()) {
        (*st).drag = true;
        SetCapture(hwnd);
        (*st).p1.x = {
            let value = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
            (*st).p2.x = value;
            value
        };
        (*st).p1.y = {
            let value = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
            (*st).p2.y = value;
            value
        };
        if (*st).freehand {
            (*st).pt_cnt = 1i32;
            (*st).pts = (realloc(((*st).pts) as *mut c_void, 8u64)) as *mut tagPOINT;
            (*((*st).pts).offset((0i32) as isize)) = (*st).p1;
        }
        return 0i64;
    }
    if ((msg == 512u32) && (!(st).is_null())) && ((((*st).drag) as i32) != 0) {
        (*st).p2.x = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
        (*st).p2.y = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
        if (*st).freehand {
            (*st).pts = (realloc(
                ((*st).pts) as *mut c_void,
                8u64 * (((*st).pt_cnt + 1i32) as u64),
            )) as *mut tagPOINT;
            (*((*st).pts).offset(
                ({
                    let place = std::ptr::addr_of_mut!((*st).pt_cnt);
                    let prev = *place;
                    *place = prev + 1i32;
                    prev
                }) as isize,
            )) = (*st).p2;
        }
        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
        return 0i64;
    }
    if ((msg == 514u32) && (!(st).is_null())) && ((((*st).drag) as i32) != 0) {
        (*st).drag = false;
        ReleaseCapture();
        if ((((*st).freehand) as i32) != 0) && ((*st).pt_cnt >= 3i32) {
            (*st).result = xcapture_freehand_polygon((*st).full, (*st).pts, (*st).pt_cnt);
        } else {
            if ((!(*st).freehand) && (abs((*st).p2.x - (*st).p1.x) > 4i32))
                && (abs((*st).p2.y - (*st).p1.y) > 4i32)
            {
                let lx: i32 = if (*st).p1.x < (*st).p2.x {
                    (*st).p1.x
                } else {
                    (*st).p2.x
                };
                let ty: i32 = if (*st).p1.y < (*st).p2.y {
                    (*st).p1.y
                } else {
                    (*st).p2.y
                };
                (*st).result = xedit_crop(
                    (*st).full,
                    lx,
                    ty,
                    abs((*st).p2.x - (*st).p1.x),
                    abs((*st).p2.y - (*st).p1.y),
                );
            }
        }
        DestroyWindow(hwnd);
        return 0i64;
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_dlg_capture_overlay(
    owner: *mut HWND__,
    full_screen: *mut XImage,
    freehand: bool,
) -> *mut XImage {
    if (full_screen).is_null() {
        return std::ptr::null_mut::<XImage>();
    }
    register_dlg_class(
        (windows_sys::w!("xImgCapOverlay") as *mut u16),
        (cap_proc) as *mut c_void,
    );
    let vx: i32 = GetSystemMetrics(76i32);
    let vy: i32 = GetSystemMetrics(77i32);
    let vw: i32 = GetSystemMetrics(78i32);
    let vh: i32 = GetSystemMetrics(79i32);
    let dlg: *mut HWND__ = CreateWindowExW(
        8u32,
        (windows_sys::w!("xImgCapOverlay") as *mut u16),
        (windows_sys::w!("Capture") as *mut u16),
        2147483648u32 | 268435456u32,
        vx,
        vy,
        vw,
        vh,
        owner,
        std::ptr::null_mut::<HMENU__>(),
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::null_mut::<c_void>(),
    );
    let mut st: CapState = unsafe { std::mem::zeroed::<CapState>() };
    memset(
        (std::ptr::addr_of_mut!(st)) as *mut c_void,
        0i32,
        64u64 as usize,
    );
    st.full = full_screen;
    st.freehand = freehand;
    SetWindowLongPtrW(dlg, -21i32, (std::ptr::addr_of_mut!(st)) as i64);
    SetCursor(LoadCursorW(
        std::ptr::null_mut::<HINSTANCE__>(),
        (32515u64) as *mut u16,
    ));
    run_modal(owner, dlg);
    free((st.pts) as *mut c_void);
    return st.result;
}
