use super::*;
pub unsafe extern "C" fn canvas_recalc_fit(hwnd: *mut HWND__, st: *mut CanvasState) {
    let Some(image) = (*st).img.as_deref() else {
        return;
    };
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let cw: i32 = rc.right - rc.left;
    let ch: i32 = rc.bottom - rc.top;
    if (cw <= 4i32) || (ch <= 4i32) {
        return;
    }
    let sx: f64 = (cw as f64) / ((image.width) as f64);
    let sy: f64 = (ch as f64) / ((image.height) as f64);
    (*st).zoom = if sx < sy { sx } else { sy };
    if (*st).zoom <= 0.01f64 {
        (*st).zoom = 0.01f64;
    }
    (*st).offset_x = 0.0f64;
    (*st).offset_y = 0.0f64;
    (*st).fit_mode = true;
}

pub unsafe extern "C" fn canvas_notify_sync(hwnd: *mut HWND__, st: *mut CanvasState) {
    if (*st).suppress_sync {
        return;
    }
    let parent: *mut HWND__ = GetParent(hwnd);
    if !(parent).is_null() {
        SendMessageW(parent, (32768i32 + 15i32) as u32, hwnd as u64, 0i64);
    }
}

pub unsafe extern "C" fn view_to_img(
    hwnd: *mut HWND__,
    st: *mut CanvasState,
    vp: tagPOINT,
) -> tagPOINT {
    let mut out: tagPOINT = tagPOINT { x: 0i32, y: 0i32 };
    let Some(image) = (*st).img.as_deref() else {
        return out;
    };
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let cx: f64 = (((rc.right - rc.left) as f64) * 0.5f64) + (*st).offset_x;
    let cy: f64 = (((rc.bottom - rc.top) as f64) * 0.5f64) + (*st).offset_y;
    let mut ix: i32 =
        (((((vp.x) as f64) - cx) / (*st).zoom) + (((image.width) as f64) * 0.5f64)) as i32;
    let mut iy: i32 =
        (((((vp.y) as f64) - cy) / (*st).zoom) + (((image.height) as f64) * 0.5f64)) as i32;
    if ix < 0i32 {
        ix = 0i32;
    }
    if ix >= image.width {
        ix = image.width - 1i32;
    }
    if iy < 0i32 {
        iy = 0i32;
    }
    if iy >= image.height {
        iy = image.height - 1i32;
    }
    out.x = ix;
    out.y = iy;
    return out;
}

pub unsafe extern "C" fn canvas_ensure_backbuf(
    st: *mut CanvasState,
    hdc: *mut HDC__,
    w: i32,
    h: i32,
) {
    if (((!((*st).buf_dc).is_null()) && (!((*st).buf_bm).is_null())) && ((*st).buf_w >= w))
        && ((*st).buf_h >= h)
    {
        return;
    }
    if (!((*st).buf_dc).is_null()) && (!((*st).buf_old).is_null()) {
        SelectObject((*st).buf_dc, (*st).buf_old);
    }
    if !((*st).buf_bm).is_null() {
        DeleteObject(((*st).buf_bm) as *mut c_void);
        (*st).buf_bm = std::ptr::null_mut::<HBITMAP__>();
    }
    if ((*st).buf_dc).is_null() {
        (*st).buf_dc = CreateCompatibleDC(hdc);
    }
    let nw: i32 = w + 128i32;
    let nh: i32 = h + 128i32;
    (*st).buf_bm = CreateCompatibleBitmap(hdc, nw, nh);
    (*st).buf_old = SelectObject((*st).buf_dc, ((*st).buf_bm) as *mut c_void);
    (*st).buf_w = nw;
    (*st).buf_h = nh;
}

pub unsafe fn canvas_rebuild_mip(st: *mut CanvasState) {
    let Some(st) = st.as_mut() else { return };
    st.fast_mip = None;
    let Some(src) = st.img.as_deref() else { return };
    let side = src.width.max(src.height);
    if side > 960 {
        let scale = 960. / side as f64;
        let w = ((src.width as f64 * scale) as i32).max(1);
        let h = ((src.height as f64 * scale) as i32).max(1);
        st.fast_mip = src.downscale(w, h).map(Box::new);
    }
}

pub unsafe extern "C" fn paint_canvas(hwnd: *mut HWND__, st: *mut CanvasState) {
    let mut ps: tagPAINTSTRUCT = unsafe { std::mem::zeroed::<tagPAINTSTRUCT>() };
    let hdc: *mut HDC__ = BeginPaint(hwnd, std::ptr::addr_of_mut!(ps));
    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
    let cw: i32 = rc.right - rc.left;
    let ch: i32 = rc.bottom - rc.top;
    if (cw <= 0i32) || (ch <= 0i32) {
        EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
        return;
    }
    canvas_ensure_backbuf(st, hdc, cw, ch);
    let mem: *mut HDC__ = (*st).buf_dc;
    let bg: *mut HBRUSH__ = CreateSolidBrush(g_theme.canvas_bg);
    FillRect(mem, std::ptr::addr_of_mut!(rc), bg);
    DeleteObject((bg) as *mut c_void);
    if let Some(image) = (*st).img.as_deref() {
        if (*st).fit_mode {
            canvas_recalc_fit(hwnd, st);
        }
        let mut dw: i32 = (((image.width) as f64) * (*st).zoom) as i32;
        let mut dh: i32 = (((image.height) as f64) * (*st).zoom) as i32;
        if dw < 1i32 {
            dw = 1i32;
        }
        if dh < 1i32 {
            dh = 1i32;
        }
        let dx: i32 = ((((cw - dw) as f64) * 0.5f64) + (*st).offset_x) as i32;
        let dy: i32 = ((((ch - dh) as f64) * 0.5f64) + (*st).offset_y) as i32;
        let draw = (*st)
            .fast_mip
            .as_deref()
            .filter(|m| dw <= m.width && dh <= m.height)
            .unwrap_or(image);
        let draw_src = std::ptr::from_ref(draw).cast_mut();
        ximg_draw_to_hdc(mem, draw_src, dx, dy, dw, dh, g_settings.smooth_scaling);
        if ((((*st).magnifying) as i32) != 0) && (((g_settings.magnifier_enabled) as i32) != 0) {
            let mut msz: i32 = g_settings.magnifier_size;
            if msz < 140i32 {
                msz = 140i32;
            }
            if msz > 650i32 {
                msz = 650i32;
            }
            let mut mzoom: f64 = g_settings.magnifier_zoom;
            if mzoom < 1.5f64 {
                mzoom = 1.5f64;
            }
            let mut lx: i32 = (*st).cur_pt.x - (msz / 2i32);
            let mut ly: i32 = (*st).cur_pt.y - (msz / 2i32);
            if lx < 4i32 {
                lx = 4i32;
            }
            if ly < 4i32 {
                ly = 4i32;
            }
            if (lx + msz) > (cw - 4i32) {
                lx = (cw - msz) - 4i32;
            }
            if (ly + msz) > (ch - 4i32) {
                ly = (ch - msz) - 4i32;
            }
            let ip: tagPOINT = view_to_img(hwnd, st, (*st).cur_pt);
            let mut src_w: i32 = ((msz as f64) / mzoom) as i32;
            let mut src_h: i32 = ((msz as f64) / mzoom) as i32;
            if src_w < 8i32 {
                src_w = 8i32;
            }
            if src_h < 8i32 {
                src_h = 8i32;
            }
            let sx: i32 = ip.x - (src_w / 2i32);
            let sy: i32 = ip.y - (src_h / 2i32);
            let save: i32 = SaveDC(mem);
            let clip: *mut HRGN__ = if g_settings.magnifier_shape == MAG_CIRCLE {
                CreateEllipticRgn(lx, ly, lx + msz, ly + msz)
            } else {
                CreateRectRgn(lx, ly, lx + msz, ly + msz)
            };
            SelectClipRgn(mem, clip);
            let darkbg: *mut HBRUSH__ =
                CreateSolidBrush(((14i32 | (16i32 << 8i32)) as u32) | (20u32 << 16i32));
            let mut mrc: tagRECT = tagRECT {
                left: lx,
                top: ly,
                right: (lx + msz),
                bottom: (ly + msz),
            };
            FillRect(mem, std::ptr::addr_of_mut!(mrc), darkbg);
            DeleteObject((darkbg) as *mut c_void);
            ximg_draw_subrect_to_hdc(
                mem,
                std::ptr::from_ref(image).cast_mut(),
                lx,
                ly,
                msz,
                msz,
                sx,
                sy,
                src_w,
                src_h,
                false,
                true,
            );
            let cp: *mut HPEN__ = CreatePen(
                0i32,
                1i32,
                ((220i32 | (220i32 << 8i32)) as u32) | (220u32 << 16i32),
            );
            let op: *mut c_void = SelectObject(mem, (cp) as *mut c_void);
            MoveToEx(
                mem,
                (lx + (msz / 2i32)) - 10i32,
                ly + (msz / 2i32),
                std::ptr::null_mut::<tagPOINT>(),
            );
            LineTo(mem, (lx + (msz / 2i32)) + 10i32, ly + (msz / 2i32));
            MoveToEx(
                mem,
                lx + (msz / 2i32),
                (ly + (msz / 2i32)) - 10i32,
                std::ptr::null_mut::<tagPOINT>(),
            );
            LineTo(mem, lx + (msz / 2i32), (ly + (msz / 2i32)) + 10i32);
            SelectObject(mem, op);
            DeleteObject((cp) as *mut c_void);
            let mut badge: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
            _snwprintf_s(
                std::ptr::addr_of_mut!(badge) as *mut u16,
                32u64,
                (-1i32) as u64,
                (windows_sys::w!("%.1fx") as *mut u16),
                mzoom,
            );
            SetBkColor(mem, ((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32));
            SetBkMode(mem, 2i32);
            SetTextColor(
                mem,
                ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32),
            );
            SelectObject(mem, (g_theme.font_small) as *mut c_void);
            TextOutW(
                mem,
                (lx + msz) - 38i32,
                (ly + msz) - 18i32,
                std::ptr::addr_of_mut!(badge) as *mut u16,
                (wcslen(std::ptr::addr_of_mut!(badge) as *mut u16)) as i32,
            );
            RestoreDC(mem, save);
            DeleteObject((clip) as *mut c_void);
            let border: *mut HPEN__ = CreatePen(0i32, 2i32, g_theme.accent);
            let ob: *mut c_void = SelectObject(mem, GetStockObject(5i32));
            let op2: *mut c_void = SelectObject(mem, (border) as *mut c_void);
            if g_settings.magnifier_shape == MAG_CIRCLE {
                Ellipse(mem, lx, ly, lx + msz, ly + msz);
            } else {
                Rectangle(mem, lx, ly, lx + msz, ly + msz);
            }
            SelectObject(mem, op2);
            SelectObject(mem, ob);
            DeleteObject((border) as *mut c_void);
        }
        if (*st).selecting_redeye {
            let rp: *mut HPEN__ = CreatePen(
                1i32,
                2i32,
                ((239i32 | (68i32 << 8i32)) as u32) | (68u32 << 16i32),
            );
            let op: *mut c_void = SelectObject(mem, (rp) as *mut c_void);
            let ob: *mut c_void = SelectObject(mem, GetStockObject(5i32));
            Rectangle(
                mem,
                (*st).redeye_start.x,
                (*st).redeye_start.y,
                (*st).cur_pt.x,
                (*st).cur_pt.y,
            );
            SelectObject(mem, ob);
            SelectObject(mem, op);
            DeleteObject((rp) as *mut c_void);
        }
    } else {
        SetBkMode(mem, 1i32);
        SetTextColor(mem, g_theme.text_secondary);
        SelectObject(mem, (g_theme.font_ui) as *mut c_void);
        DrawTextW(
            mem,
            (windows_sys::w!("No image selected") as *mut u16),
            -1i32,
            std::ptr::addr_of_mut!(rc),
            ((1i32 | 4i32) | 32i32) as u32,
        );
    }
    BitBlt(hdc, 0i32, 0i32, cw, ch, mem, 0i32, 0i32, 13369376u32);
    EndPaint(hwnd, std::ptr::addr_of_mut!(ps));
}

pub unsafe extern "C" fn canvas_wndproc(hwnd: *mut HWND__, msg: u32, wp: u64, lp: i64) -> i64 {
    let mut st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    'switch1: {
        match msg {
            1 => {
                st = Box::into_raw(Box::<CanvasState>::default());
                (*st).zoom = 1.0f64;
                (*st).fit_mode = true;
                SetWindowLongPtrW(hwnd, -21i32, st as i64);
                return 0i64;
            }
            2 => {
                if !(st).is_null() {
                    KillTimer(hwnd, 77u64);
                    if (!((*st).buf_dc).is_null()) && (!((*st).buf_old).is_null()) {
                        SelectObject((*st).buf_dc, (*st).buf_old);
                    }
                    if !((*st).buf_bm).is_null() {
                        DeleteObject(((*st).buf_bm) as *mut c_void);
                    }
                    if !((*st).buf_dc).is_null() {
                        DeleteDC((*st).buf_dc);
                    }
                    SetWindowLongPtrW(hwnd, -21, 0);
                    drop(Box::from_raw(st));
                }
                return 0i64;
            }
            20 => {
                return 1i64;
            }
            15 => {
                if !(st).is_null() {
                    paint_canvas(hwnd, st);
                }
                return 0i64;
            }
            5 => {
                if (!(st).is_null()) && ((((*st).fit_mode) as i32) != 0) {
                    canvas_recalc_fit(hwnd, st);
                }
                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                return 0i64;
            }
            275 => {
                if wp == 77 && !st.is_null() && (*st).anim_frames.len() > 1 {
                    let canvas = &mut *st;
                    canvas.anim_idx = (canvas.anim_idx + 1) % canvas.anim_frames.len();
                    let frame = &canvas.anim_frames[canvas.anim_idx];
                    let delay = frame.delay_ms;
                    canvas.img = Some(Arc::clone(&frame.image));
                    canvas.fast_mip = None;
                    SetTimer(hwnd, 77, delay as u32, std::ptr::null_mut());
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                }
                return 0i64;
            }
            256 => {
                let parent: *mut HWND__ = GetParent(hwnd);
                if !(parent).is_null() {
                    return SendMessageW(parent, msg, wp, lp);
                }
                break 'switch1;
            }
            522 => {
                if ((st).is_null()) || ((*st).img.is_none()) {
                    return 0i64;
                }
                let delta: i32 = ((((wp >> 16i32) & 65535u64) as u16) as i16) as i32;
                let mut act: i32 = g_settings.wheel_action;
                if (((GetKeyState(17i32)) as i32) & 32768i32) != 0 {
                    act = WHEEL_ZOOM;
                }
                if act == WHEEL_NEXT_PREV {
                    let p: *mut HWND__ = GetParent(hwnd);
                    if !(p).is_null() {
                        PostMessageW(
                            p,
                            (if delta > 0i32 {
                                32768i32 + 12i32
                            } else {
                                32768i32 + 11i32
                            }) as u32,
                            0u64,
                            0i64,
                        );
                    }
                } else {
                    if act == WHEEL_SCROLL {
                        (*st).offset_y += (delta as f64) * 0.5f64;
                        (*st).fit_mode = false;
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                        canvas_notify_sync(hwnd, st);
                    } else {
                        let f: f64 = if delta > 0i32 {
                            1.18f64
                        } else {
                            1.0f64 / 1.18f64
                        };
                        (*st).zoom *= f;
                        if (*st).zoom < 0.05f64 {
                            (*st).zoom = 0.05f64;
                        }
                        if (*st).zoom > 16.0f64 {
                            (*st).zoom = 16.0f64;
                        }
                        (*st).fit_mode = false;
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                        canvas_notify_sync(hwnd, st);
                    }
                }
                return 0i64;
            }
            513 => {
                if ((st).is_null()) || ((*st).img.is_none()) {
                    return 0i64;
                }
                SetFocus(hwnd);
                SetCapture(hwnd);
                (*st).down_pt.x = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
                (*st).down_pt.y = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
                (*st).cur_pt = (*st).down_pt;
                (*st).did_move = false;
                if (*st).tool == CANVAS_TOOL_REDEYE {
                    (*st).selecting_redeye = true;
                    (*st).redeye_start = (*st).down_pt;
                    return 0i64;
                }
                if ((*st).tool == CANVAS_TOOL_CLONE) || ((*st).tool == CANVAS_TOOL_HEAL) {
                    let ip: tagPOINT = view_to_img(hwnd, st, (*st).down_pt);
                    if (((GetKeyState(18i32)) as i32) & 32768i32) != 0 {
                        (*st).clone_src_img = ip;
                        (*st).has_clone_src = true;
                    } else {
                        if (*st).has_clone_src {
                            let stroke: *mut XRetouchStroke =
                                (calloc(1u64, 48u64)) as *mut XRetouchStroke;
                            (*stroke).src_x = (*st).clone_src_img.x;
                            (*stroke).src_y = (*st).clone_src_img.y;
                            (*stroke).dst_x = ip.x;
                            (*stroke).dst_y = ip.y;
                            (*stroke).radius = 24i32;
                            (*stroke).hardness = 0.5f64;
                            (*stroke).opacity = 1.0f64;
                            (*stroke).is_healing = (*st).tool == CANVAS_TOOL_HEAL;
                            SendMessageW(
                                GetParent(hwnd),
                                (32768i32 + 13i32) as u32,
                                0u64,
                                stroke as i64,
                            );
                        }
                    }
                    return 0i64;
                }
                (*st).clicked_view = true;
                let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                GetClientRect(hwnd, std::ptr::addr_of_mut!(rc));
                let Some(image) = (*st).img.as_deref() else {
                    return 0;
                };
                let overflow: bool = (!(*st).fit_mode)
                    && (((((image.width) as f64) * (*st).zoom) > ((rc.right - rc.left) as f64))
                        || ((((image.height) as f64) * (*st).zoom)
                            > ((rc.bottom - rc.top) as f64)));
                if overflow {
                    (*st).panning = true;
                    (*st).start_ox = (*st).offset_x;
                    (*st).start_oy = (*st).offset_y;
                } else {
                    if g_settings.magnifier_enabled {
                        (*st).magnifying = true;
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    }
                }
                return 0i64;
            }
            512 => {
                if (st).is_null() {
                    return 0i64;
                }
                (*st).cur_pt.x = ((((lp as u64) & 65535u64) as u16) as i16) as i32;
                (*st).cur_pt.y = (((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32;
                if (*st).selecting_redeye {
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    return 0i64;
                }
                if (*st).panning {
                    let dx: i32 = (*st).cur_pt.x - (*st).down_pt.x;
                    let dy: i32 = (*st).cur_pt.y - (*st).down_pt.y;
                    if (abs(dx) > 4i32) || (abs(dy) > 4i32) {
                        (*st).did_move = true;
                    }
                    (*st).offset_x = (*st).start_ox + (dx as f64);
                    (*st).offset_y = (*st).start_oy + (dy as f64);
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    canvas_notify_sync(hwnd, st);
                } else {
                    if (*st).magnifying {
                        if (abs((*st).cur_pt.x - (*st).down_pt.x) > 4i32)
                            || (abs((*st).cur_pt.y - (*st).down_pt.y) > 4i32)
                        {
                            (*st).did_move = true;
                        }
                        InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    }
                }
                return 0i64;
            }
            514 => {
                if (st).is_null() {
                    return 0i64;
                }
                ReleaseCapture();
                if (*st).selecting_redeye {
                    (*st).selecting_redeye = false;
                    let p1: tagPOINT = view_to_img(hwnd, st, (*st).redeye_start);
                    let p2: tagPOINT = view_to_img(hwnd, st, (*st).cur_pt);
                    let rr: *mut tagRECT = (malloc(16u64)) as *mut tagRECT;
                    (*rr).left = if p1.x < p2.x { p1.x } else { p2.x };
                    (*rr).top = if p1.y < p2.y { p1.y } else { p2.y };
                    (*rr).right = if p1.x > p2.x { p1.x } else { p2.x };
                    (*rr).bottom = if p1.y > p2.y { p1.y } else { p2.y };
                    if (((*rr).right - (*rr).left) >= 4i32) && (((*rr).bottom - (*rr).top) >= 4i32)
                    {
                        SendMessageW(GetParent(hwnd), (32768i32 + 14i32) as u32, 0u64, rr as i64);
                    } else {
                        free((rr) as *mut c_void);
                    }
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                    return 0i64;
                }
                let was_view: bool = (((((*st).panning) as i32) != 0)
                    || ((((*st).magnifying) as i32) != 0))
                    || ((((*st).clicked_view) as i32) != 0);
                (*st).panning = false;
                (*st).magnifying = false;
                (*st).clicked_view = false;
                if ((((was_view as i32) != 0) && (!(*st).did_move))
                    && ((*st).tool == CANVAS_TOOL_VIEW))
                    && (((g_settings.single_click_actual_size) as i32) != 0)
                {
                    xui_canvas_toggle_fit_actual(hwnd);
                } else {
                    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                }
                return 0i64;
            }
            517 => {
                if ((st).is_null()) || ((*st).img.is_none()) {
                    return 0i64;
                }
                SetFocus(hwnd);
                let mut pt: tagPOINT = unsafe { std::mem::zeroed::<tagPOINT>() };
                GetCursorPos(std::ptr::addr_of_mut!(pt));
                let parent: *mut HWND__ = GetParent(hwnd);
                if !(parent).is_null() {
                    SendMessageW(
                        parent,
                        (32768i32 + 19i32) as u32,
                        hwnd as u64,
                        ((((((((pt.x) as u64) & 65535u64) as u16) as u32)
                            | ((((((pt.y) as u64) & 65535u64) as u16) as u32) << 16i32))
                            as i32) as u32) as i64,
                    );
                }
                return 0i64;
            }
            123 => {
                if ((st).is_null()) || ((*st).img.is_none()) {
                    return 0i64;
                }
                if ((((((lp as u64) & 65535u64) as u16) as i16) as i32) == (-1i32))
                    && (((((((lp as u64) >> 16i32) & 65535u64) as u16) as i16) as i32) == (-1i32))
                {
                    let mut rc: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                    GetWindowRect(hwnd, std::ptr::addr_of_mut!(rc));
                    let pt: tagPOINT = tagPOINT {
                        x: ((rc.left + rc.right) / 2i32),
                        y: ((rc.top + rc.bottom) / 2i32),
                    };
                    let parent: *mut HWND__ = GetParent(hwnd);
                    if !(parent).is_null() {
                        SendMessageW(
                            parent,
                            (32768i32 + 19i32) as u32,
                            hwnd as u64,
                            ((((((((pt.x) as u64) & 65535u64) as u16) as u32)
                                | ((((((pt.y) as u64) & 65535u64) as u16) as u32) << 16i32))
                                as i32) as u32) as i64,
                        );
                    }
                }
                return 0i64;
            }
            281 => {
                let mut gi: tagGESTUREINFO = unsafe { std::mem::zeroed::<tagGESTUREINFO>() };
                memset(
                    (std::ptr::addr_of_mut!(gi)) as *mut c_void,
                    0i32,
                    56u64 as usize,
                );
                gi.cbSize = 56u32;
                if (!(st).is_null())
                    && (GetGestureInfo((lp) as *mut HGESTUREINFO__, std::ptr::addr_of_mut!(gi))
                        != 0)
                {
                    if gi.dwID == 3u32 {
                        if (gi.dwFlags & 1u32) != 0 {
                            (*st).last_gesture_dist = gi.ullArguments;
                        } else {
                            if ((*st).last_gesture_dist > 0u64) && (gi.ullArguments > 0u64) {
                                let ratio: f64 =
                                    ((gi.ullArguments) as f64) / (((*st).last_gesture_dist) as f64);
                                (*st).zoom *= ratio;
                                if (*st).zoom < 0.05f64 {
                                    (*st).zoom = 0.05f64;
                                }
                                if (*st).zoom > 16.0f64 {
                                    (*st).zoom = 16.0f64;
                                }
                                (*st).fit_mode = false;
                                (*st).last_gesture_dist = gi.ullArguments;
                                InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
                            }
                        }
                        CloseGestureInfoHandle((lp) as *mut HGESTUREINFO__);
                        return 0i64;
                    } else {
                        if gi.dwID == 4u32 {
                            if (gi.dwFlags & 1u32) != 0 {
                                (*st).gesture_pan_x = (gi.ptsLocation.x) as i32;
                            } else {
                                if (gi.dwFlags & 4u32) != 0 {
                                    let dx: i32 = ((gi.ptsLocation.x) as i32) - (*st).gesture_pan_x;
                                    if ((((*st).fit_mode) as i32) != 0) && (abs(dx) > 80i32) {
                                        PostMessageW(
                                            GetParent(hwnd),
                                            (if dx < 0i32 {
                                                32768i32 + 11i32
                                            } else {
                                                32768i32 + 12i32
                                            }) as u32,
                                            0u64,
                                            0i64,
                                        );
                                    }
                                }
                            }
                            CloseGestureInfoHandle((lp) as *mut HGESTUREINFO__);
                            return 0i64;
                        }
                    }
                    CloseGestureInfoHandle((lp) as *mut HGESTUREINFO__);
                }
                break 'switch1;
            }
            _ => {}
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

pub unsafe extern "C" fn xui_canvas_register(hInst: *mut HINSTANCE__) {
    let mut wc: tagWNDCLASSEXW = unsafe { std::mem::zeroed::<tagWNDCLASSEXW>() };
    memset(
        (std::ptr::addr_of_mut!(wc)) as *mut c_void,
        0i32,
        80u64 as usize,
    );
    wc.cbSize = 80u32;
    wc.style = ((2i32 | 1i32) | 8i32) as u32;
    wc.lpfnWndProc = (canvas_wndproc) as *mut c_void;
    wc.hInstance = hInst;
    wc.hCursor = LoadCursorW(std::ptr::null_mut::<HINSTANCE__>(), (32512u64) as *mut u16);
    wc.lpszClassName = (windows_sys::w!("xImageRustCanvasClass") as *mut u16);
    RegisterClassExW(std::ptr::addr_of_mut!(wc));
}

pub unsafe extern "C" fn xui_canvas_create(
    parent: *mut HWND__,
    hInst: *mut HINSTANCE__,
    id: i32,
) -> *mut HWND__ {
    return CreateWindowExW(
        0u32,
        (windows_sys::w!("xImageRustCanvasClass") as *mut u16),
        (windows_sys::w!("") as *mut u16),
        ((1073741824i32 | 268435456i32) | 65536i32) as u32,
        0i32,
        0i32,
        100i32,
        100i32,
        parent,
        (id as i64) as *mut HMENU__,
        hInst,
        std::ptr::null_mut::<c_void>(),
    );
}

pub unsafe extern "C" fn xui_canvas_set_image(hwnd: *mut HWND__, img: *mut XImage, fit: bool) {
    // Transient caller-owned previews need a private snapshot.
    xui_canvas_set_shared(
        hwnd,
        img.as_ref().and_then(XImage::duplicate).map(Arc::new),
        fit,
    );
}

pub unsafe fn xui_canvas_set_shared(hwnd: *mut HWND__, image: Option<Arc<XImage>>, fit: bool) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    KillTimer(hwnd, 77u64);

    (*st).anim_frames = Vec::new();
    (*st).anim_idx = 0;
    (*st).img = image;
    canvas_rebuild_mip(st);
    if fit {
        canvas_recalc_fit(hwnd, st);
    }
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
}

pub unsafe fn xui_canvas_set_animation(hwnd: *mut HWND__, frames: Vec<XAnimFrame>) {
    if frames.len() < 2 {
        return;
    }
    let st = GetWindowLongPtrW(hwnd, -21) as *mut CanvasState;
    if st.is_null() {
        return;
    }
    KillTimer(hwnd, 77);
    let delay = frames[0].delay_ms;
    (*st).anim_frames = frames;
    (*st).anim_idx = 0;
    SetTimer(hwnd, 77, delay as u32, std::ptr::null_mut());
}

pub unsafe extern "C" fn xui_canvas_fit(hwnd: *mut HWND__) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    canvas_recalc_fit(hwnd, st);
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
    canvas_notify_sync(hwnd, st);
}

pub unsafe extern "C" fn xui_canvas_actual_size(hwnd: *mut HWND__) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    (*st).zoom = 1.0f64;
    (*st).offset_x = 0i32 as f64;
    (*st).offset_y = 0i32 as f64;
    (*st).fit_mode = false;
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
    canvas_notify_sync(hwnd, st);
}

pub unsafe extern "C" fn xui_canvas_toggle_fit_actual(hwnd: *mut HWND__) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    if ((((*st).fit_mode) as i32) != 0) || (fabs((*st).zoom - 1.0f64) > 0.05f64) {
        xui_canvas_actual_size(hwnd);
    } else {
        xui_canvas_fit(hwnd);
    }
}

pub unsafe extern "C" fn xui_canvas_zoom_step(hwnd: *mut HWND__, factor: f64) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    (*st).zoom *= factor;
    if (*st).zoom < 0.05f64 {
        (*st).zoom = 0.05f64;
    }
    if (*st).zoom > 16.0f64 {
        (*st).zoom = 16.0f64;
    }
    (*st).fit_mode = false;
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
    canvas_notify_sync(hwnd, st);
}

pub unsafe extern "C" fn xui_canvas_set_tool(hwnd: *mut HWND__, tool: i32) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if !(st).is_null() {
        (*st).tool = tool;
    }
}

pub unsafe extern "C" fn xui_canvas_sync_view(hwnd: *mut HWND__, zoom: f64, ox: f64, oy: f64) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    (*st).suppress_sync = true;
    (*st).zoom = zoom;
    (*st).offset_x = ox;
    (*st).offset_y = oy;
    (*st).fit_mode = false;
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 0i32);
    (*st).suppress_sync = false;
}

pub unsafe extern "C" fn xui_canvas_get_view(
    hwnd: *mut HWND__,
    zoom: *mut f64,
    ox: *mut f64,
    oy: *mut f64,
) {
    let st: *mut CanvasState = (GetWindowLongPtrW(hwnd, -21i32)) as *mut CanvasState;
    if (st).is_null() {
        return;
    }
    if !(zoom).is_null() {
        (*zoom) = (*st).zoom;
    }
    if !(ox).is_null() {
        (*ox) = (*st).offset_x;
    }
    if !(oy).is_null() {
        (*oy) = (*st).offset_y;
    }
}

pub unsafe extern "C" fn xui_browse_folder(
    owner: *mut HWND__,
    title: *mut u16,
    out_path: *mut u16,
) -> bool {
    let mut bi: _browseinfoW = unsafe { std::mem::zeroed::<_browseinfoW>() };
    memset(
        (std::ptr::addr_of_mut!(bi)) as *mut c_void,
        0i32,
        64u64 as usize,
    );
    bi.hwndOwner = owner;
    bi.lpszTitle = title;
    bi.ulFlags = (1i32 | 64i32) as u32;
    let pidl: *mut _ITEMIDLIST = SHBrowseForFolderW(std::ptr::addr_of_mut!(bi));
    if (pidl).is_null() {
        return false;
    }
    let ok: bool = SHGetPathFromIDListW(pidl, out_path) != 0i32;
    CoTaskMemFree((pidl) as *mut c_void);
    return ok;
}

pub unsafe extern "C" fn xui_build_image_context_menu(
    is_fullscreen: bool,
    has_path: bool,
    can_undo: bool,
    can_redo: bool,
    is_tagged: bool,
    rating: i32,
) -> *mut HMENU__ {
    let pop: *mut HMENU__ = CreatePopupMenu();
    if (pop).is_null() {
        return std::ptr::null_mut::<HMENU__>();
    }
    let f_path: u32 = (if (has_path as i32) != 0 {
        0i32
    } else {
        0i32 | 1i32
    }) as u32;
    let f_undo: u32 = (if (can_undo as i32) != 0 {
        0i32
    } else {
        0i32 | 1i32
    }) as u32;
    let f_redo: u32 = (if (can_redo as i32) != 0 {
        0i32
    } else {
        0i32 | 1i32
    }) as u32;
    AppendMenuW(
        pop,
        0u32,
        1401u64,
        if (is_fullscreen as i32) != 0 {
            (windows_sys::w!("Switch to Browser\tEnter") as *mut u16)
        } else {
            (windows_sys::w!("Open in Full Screen\tEnter") as *mut u16)
        },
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
        f_path,
        1118u64,
        (windows_sys::w!("Copy File\tCtrl+Shift+C") as *mut u16),
    );
    AppendMenuW(
        pop,
        f_path,
        1119u64,
        (windows_sys::w!("Copy File Path") as *mut u16),
    );
    AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        pop,
        f_path,
        1003u64,
        (windows_sys::w!("Save\tCtrl+S") as *mut u16),
    );
    AppendMenuW(
        pop,
        0u32,
        1004u64,
        (windows_sys::w!("Save As...\tCtrl+Shift+S") as *mut u16),
    );
    let m_file: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_file,
        f_path,
        1005u64,
        (windows_sys::w!("Copy to Folder...\tC") as *mut u16),
    );
    AppendMenuW(
        m_file,
        f_path,
        1006u64,
        (windows_sys::w!("Move to Folder...\tM") as *mut u16),
    );
    AppendMenuW(
        m_file,
        f_path,
        1007u64,
        (windows_sys::w!("Rename...\tF2") as *mut u16),
    );
    AppendMenuW(
        m_file,
        f_path,
        1008u64,
        (windows_sys::w!("Delete\tDel") as *mut u16),
    );
    AppendMenuW(m_file, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_file,
        f_path,
        1010u64,
        (windows_sys::w!("Print...\tCtrl+P") as *mut u16),
    );
    AppendMenuW(
        m_file,
        f_path,
        1009u64,
        (windows_sys::w!("Email...") as *mut u16),
    );
    AppendMenuW(
        m_file,
        f_path,
        1012u64,
        (windows_sys::w!("Open in Explorer\tW") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_file as u64,
        (windows_sys::w!("File") as *mut u16),
    );
    AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    let m_edit: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_edit,
        f_undo,
        1101u64,
        (windows_sys::w!("Undo\tCtrl+Z") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        f_redo,
        1102u64,
        (windows_sys::w!("Redo\tCtrl+Y") as *mut u16),
    );
    AppendMenuW(m_edit, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_edit,
        0u32,
        1106u64,
        (windows_sys::w!("Rotate Left 90\tL") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1107u64,
        (windows_sys::w!("Rotate Right 90\tR") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1108u64,
        (windows_sys::w!("Rotate 180") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1109u64,
        (windows_sys::w!("Flip Horizontal\tH") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1110u64,
        (windows_sys::w!("Flip Vertical\tV") as *mut u16),
    );
    AppendMenuW(m_edit, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_edit,
        0u32,
        1103u64,
        (windows_sys::w!("Resize / Resample...\tCtrl+R") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1104u64,
        (windows_sys::w!("Crop Board...\tX") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1105u64,
        (windows_sys::w!("Draw Board...\tCtrl+D") as *mut u16),
    );
    AppendMenuW(m_edit, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_edit,
        0u32,
        1111u64,
        (windows_sys::w!("Clone Stamp Tool") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1112u64,
        (windows_sys::w!("Healing Brush Tool") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1113u64,
        (windows_sys::w!("Red-Eye Removal") as *mut u16),
    );
    AppendMenuW(
        m_edit,
        0u32,
        1114u64,
        (windows_sys::w!("Pointer / Magnifier") as *mut u16),
    );
    AppendMenuW(m_edit, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_edit,
        f_path,
        1116u64,
        (windows_sys::w!("Edit with External Program\tE") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_edit as u64,
        (windows_sys::w!("Edit") as *mut u16),
    );
    let m_col: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_col,
        0u32,
        1201u64,
        (windows_sys::w!("Adjust Lighting...") as *mut u16),
    );
    AppendMenuW(
        m_col,
        0u32,
        1202u64,
        (windows_sys::w!("Adjust Colors...") as *mut u16),
    );
    AppendMenuW(
        m_col,
        0u32,
        1203u64,
        (windows_sys::w!("Adjust Levels...") as *mut u16),
    );
    AppendMenuW(
        m_col,
        0u32,
        1204u64,
        (windows_sys::w!("Adjust Curves...") as *mut u16),
    );
    AppendMenuW(m_col, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_col,
        0u32,
        1205u64,
        (windows_sys::w!("Grayscale") as *mut u16),
    );
    AppendMenuW(m_col, 0u32, 1206u64, (windows_sys::w!("Sepia") as *mut u16));
    AppendMenuW(
        m_col,
        0u32,
        1207u64,
        (windows_sys::w!("Negative") as *mut u16),
    );
    AppendMenuW(
        m_col,
        0u32,
        1208u64,
        (windows_sys::w!("Auto Color Level") as *mut u16),
    );
    AppendMenuW(
        m_col,
        0u32,
        1209u64,
        (windows_sys::w!("Auto Contrast") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_col as u64,
        (windows_sys::w!("Colors") as *mut u16),
    );
    let m_fx: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_fx,
        0u32,
        1301u64,
        (windows_sys::w!("Sharpen / Blur...") as *mut u16),
    );
    AppendMenuW(m_fx, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_fx,
        0u32,
        1302u64,
        (windows_sys::w!("Drop Shadow...") as *mut u16),
    );
    AppendMenuW(
        m_fx,
        0u32,
        1303u64,
        (windows_sys::w!("Framing / Mat Border...") as *mut u16),
    );
    AppendMenuW(
        m_fx,
        0u32,
        1304u64,
        (windows_sys::w!("Bump Map (Relief)...") as *mut u16),
    );
    AppendMenuW(
        m_fx,
        0u32,
        1305u64,
        (windows_sys::w!("Pencil Sketch...") as *mut u16),
    );
    AppendMenuW(
        m_fx,
        0u32,
        1306u64,
        (windows_sys::w!("Oil Painting...") as *mut u16),
    );
    AppendMenuW(
        m_fx,
        0u32,
        1307u64,
        (windows_sys::w!("Lens / Spherize...") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_fx as u64,
        (windows_sys::w!("Effects") as *mut u16),
    );
    AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    let m_view: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_view,
        0u32,
        1414u64,
        (windows_sys::w!("Actual Size (100%)") as *mut u16),
    );
    AppendMenuW(
        m_view,
        0u32,
        1415u64,
        (windows_sys::w!("Best Fit") as *mut u16),
    );
    AppendMenuW(
        m_view,
        0u32,
        1403u64,
        (windows_sys::w!("Zoom In\t+") as *mut u16),
    );
    AppendMenuW(
        m_view,
        0u32,
        1404u64,
        (windows_sys::w!("Zoom Out\t-") as *mut u16),
    );
    AppendMenuW(m_view, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_view,
        0u32,
        1417u64,
        (windows_sys::w!("Previous Image\tLeft") as *mut u16),
    );
    AppendMenuW(
        m_view,
        0u32,
        1416u64,
        (windows_sys::w!("Next Image\tRight") as *mut u16),
    );
    AppendMenuW(m_view, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        m_view,
        0u32,
        1502u64,
        (windows_sys::w!("Slideshow...\tS") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_view as u64,
        (windows_sys::w!("View") as *mut u16),
    );
    let m_wall: *mut HMENU__ = CreatePopupMenu();
    AppendMenuW(
        m_wall,
        f_path,
        1603u64,
        (windows_sys::w!("Fill") as *mut u16),
    );
    AppendMenuW(
        m_wall,
        f_path,
        1604u64,
        (windows_sys::w!("Fit") as *mut u16),
    );
    AppendMenuW(
        m_wall,
        f_path,
        1605u64,
        (windows_sys::w!("Center") as *mut u16),
    );
    AppendMenuW(
        pop,
        16u32,
        m_wall as u64,
        (windows_sys::w!("Wallpaper") as *mut u16),
    );
    let f_tag: u32 = f_path | ((if (is_tagged as i32) != 0 { 8i32 } else { 0i32 }) as u32);
    AppendMenuW(
        pop,
        f_tag,
        1413u64,
        (windows_sys::w!("Tag / Untag\t\\") as *mut u16),
    );
    let m_rate: *mut HMENU__ = CreatePopupMenu();
    {
        let mut r: i32 = 0i32;
        while r <= 5i32 {
            {
                let mut lbl: [u16; 32] = unsafe { std::mem::zeroed::<[u16; 32]>() };
                if r == 0i32 {
                    wcscpy_s(
                        std::ptr::addr_of_mut!(lbl) as *mut u16,
                        32u64,
                        (windows_sys::w!("Clear (0)") as *mut u16),
                    );
                } else {
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(lbl) as *mut u16,
                        32u64,
                        (-1i32) as u64,
                        (windows_sys::w!("%d %s") as *mut u16),
                        r,
                        if r == 1i32 {
                            (windows_sys::w!("Star") as *mut u16)
                        } else {
                            (windows_sys::w!("Stars") as *mut u16)
                        },
                    );
                }
                let fr: u32 = f_path | ((if rating == r { 8i32 } else { 0i32 }) as u32);
                AppendMenuW(
                    m_rate,
                    fr,
                    (1420i32 + r) as u64,
                    std::ptr::addr_of_mut!(lbl) as *mut u16,
                );
            }
            r += 1;
        }
    }
    AppendMenuW(
        pop,
        16u32,
        m_rate as u64,
        (windows_sys::w!("Rating") as *mut u16),
    );
    AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
    AppendMenuW(
        pop,
        f_path,
        1115u64,
        (windows_sys::w!("File Properties / EXIF...\tD") as *mut u16),
    );
    if is_fullscreen {
        AppendMenuW(pop, 2048u32, 0u64, std::ptr::null_mut::<u16>());
        AppendMenuW(
            pop,
            0u32,
            1013u64,
            (windows_sys::w!("Exit xImageRust\tEsc") as *mut u16),
        );
    }
    return pop;
}
