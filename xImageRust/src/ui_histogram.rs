use super::*;
pub unsafe extern "C" fn draw_curve(
    dc: *mut HDC__,
    bins: *mut i32,
    max_cnt: i32,
    x0: i32,
    y0: i32,
    w: i32,
    h: i32,
    col: u32,
) {
    let pen: *mut HPEN__ = CreatePen(0i32, 1i32, col);
    let op: *mut c_void = SelectObject(dc, (pen) as *mut c_void);
    {
        let mut i: i32 = 0i32;
        while i < 256i32 {
            {
                let px: i32 = x0 + ((i * (w - 1i32)) / 255i32);
                let py: i32 = ((y0 + h) - 1i32)
                    - (((((*(bins).offset((i) as isize)) as f64)
                        / ((if max_cnt > 0i32 { max_cnt } else { 1i32 }) as f64))
                        * ((h - 2i32) as f64)) as i32);
                if i == 0i32 {
                    MoveToEx(dc, px, py, std::ptr::null_mut::<tagPOINT>());
                } else {
                    LineTo(dc, px, py);
                }
            }
            i += 1;
        }
    }
    SelectObject(dc, op);
    DeleteObject((pen) as *mut c_void);
}

pub unsafe extern "C" fn hist_wndproc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let mut st: *mut HistState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut HistState;
    {
        match msg {
            1 => {
                st = (calloc(1u64, 4128u64)) as *mut HistState;
                SetWindowLongPtrW(hwnd, -21i32, st as i64);
                return 0i64;
            }
            2 => {
                free((st) as *mut c_void);
                return 0i64;
            }
            20 => {
                return 1i64;
            }
            15 => {
                let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
                let hdc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
                let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
                let w: i32 = rc.right - rc.left;
                let h: i32 = rc.bottom - rc.top;
                let mem: *mut HDC__ = CreateCompatibleDC(hdc);
                let bm: *mut HBITMAP__ = CreateCompatibleBitmap(
                    hdc,
                    if w > 0i32 { w } else { 1i32 },
                    if h > 0i32 { h } else { 1i32 },
                );
                let ob: *mut c_void = SelectObject(mem, (bm) as *mut c_void);
                FillRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_surface_bg);
                FrameRect(mem, std::ptr::addr_of_mut!(rc), g_theme.br_border);
                SetBkMode(mem, 1i32);
                SelectObject(mem, (g_theme.font_bold) as *mut c_void);
                SetTextColor(mem, g_theme.text_primary);
                TextOutW(
                    mem,
                    8i32,
                    5i32,
                    (windows_sys::w!("Histogram (RGB + L)") as *mut u16),
                    19i32,
                );
                let mut plot: tagRECT = tagRECT {
                    left: 8i32,
                    top: 24i32,
                    right: (w - 8i32),
                    bottom: (h - 22i32),
                };
                if (plot.right > (plot.left + 8i32)) && (plot.bottom > (plot.top + 8i32)) {
                    let cbg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
                    FillRect(mem, std::ptr::addr_of_mut!(plot), cbg);
                    DeleteObject((cbg) as *mut c_void);
                    if (!(st).is_null()) && ((((*st).has_data) as i32) != 0) {
                        let pw: i32 = plot.right - plot.left;
                        let ph: i32 = plot.bottom - plot.top;
                        draw_curve(
                            mem,
                            std::ptr::addr_of_mut!((*st).data.lum) as *mut i32,
                            (*st).data.max_count,
                            plot.left,
                            plot.top,
                            pw,
                            ph,
                            ((170i32 | (175i32 << 8i32)) as u32) | (185u32 << 16i32),
                        );
                        draw_curve(
                            mem,
                            std::ptr::addr_of_mut!((*st).data.red) as *mut i32,
                            (*st).data.max_count,
                            plot.left,
                            plot.top,
                            pw,
                            ph,
                            ((239i32 | (68i32 << 8i32)) as u32) | (68u32 << 16i32),
                        );
                        draw_curve(
                            mem,
                            std::ptr::addr_of_mut!((*st).data.green) as *mut i32,
                            (*st).data.max_count,
                            plot.left,
                            plot.top,
                            pw,
                            ph,
                            ((34i32 | (197i32 << 8i32)) as u32) | (94u32 << 16i32),
                        );
                        draw_curve(
                            mem,
                            std::ptr::addr_of_mut!((*st).data.blue) as *mut i32,
                            (*st).data.max_count,
                            plot.left,
                            plot.top,
                            pw,
                            ph,
                            ((59i32 | (130i32 << 8i32)) as u32) | (246u32 << 16i32),
                        );
                    }
                }
                SelectObject(mem, (g_theme.font_small) as *mut c_void);
                SetTextColor(mem, g_theme.text_secondary);
                let mut footer: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
                if (!(st).is_null()) && ((((*st).has_data) as i32) != 0) {
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(footer) as *mut u16,
                        128u64,
                        (-1i32) as u64,
                        (windows_sys::w!("Unique Colors: %d  |  Mean L: %.1f") as *mut u16),
                        (*st).data.unique_colors,
                        (*st).data.mean_lum,
                    );
                } else {
                    wcscpy_s(
                        std::ptr::addr_of_mut!(footer) as *mut u16,
                        128u64,
                        (windows_sys::w!("Unique Colors: -") as *mut u16),
                    );
                }
                TextOutW(
                    mem,
                    8i32,
                    h - 18i32,
                    std::ptr::addr_of_mut!(footer) as *mut u16,
                    (wcslen(std::ptr::addr_of_mut!(footer) as *mut u16)) as i32,
                );
                BitBlt(hdc, 0i32, 0i32, w, h, mem, 0i32, 0i32, 13369376u32);
                SelectObject(mem, ob);
                DeleteObject((bm) as *mut c_void);
                DeleteDC(mem);
                EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
                return 0i64;
            }
            _ => {}
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_hist_register(hInst: *mut HINSTANCE__) {
    let mut wc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(wc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    wc.cbSize = 80u32;
    wc.style = (2i32 | 1i32) as u32;
    wc.lpfnWndProc = (hist_wndproc) as *mut c_void;
    wc.hInstance = hInst;
    wc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    wc.lpszClassName = (windows_sys::w!("xImageRustHistogramClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(wc));
}

pub unsafe extern "C" fn xui_hist_create(
    parent: *mut HWND__,
    hInst: *mut HINSTANCE__,
    id: i32,
) -> *mut HWND__ {
    return CreateWindowExW(
        0u32,
        (windows_sys::w!("xImageRustHistogramClass") as *mut u16),
        (windows_sys::w!("") as *mut u16),
        (1073741824i32 | 268435456i32) as u32,
        0i32,
        0i32,
        200i32,
        140i32,
        parent,
        (id as i64) as *mut HMENU__,
        hInst,
        std::ptr::null_mut::<c_void>(),
    );
}

pub unsafe extern "C" fn xui_hist_set_data(hwnd: *mut HWND__, hist: *mut XHistogram) {
    let st: *mut HistState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut HistState;
    if (st).is_null() {
        return;
    }
    if !(hist).is_null() {
        (*st).data = *hist;
        (*st).has_data = true;
    } else {
        (*st).has_data = false;
    }
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
}
