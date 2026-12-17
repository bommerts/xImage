use super::*;

fn clamp_i(value: i32, low: i32, high: i32) -> i32 {
    value.max(low).min(high)
}

// The legacy UI hands over an owned image only at initialization or commit.
// The canvas shares the immutable image. Save calls only borrow it.
impl XEditSession {
    pub fn current_ptr(&self) -> *mut XImage {
        self.current
            .as_deref()
            .map_or(std::ptr::null_mut(), |v| std::ptr::from_ref(v).cast_mut())
    }
    fn commit(&mut self, new_image: Arc<XImage>) {
        if self.saved_depth > self.undo_count {
            self.saved_depth = -1;
        }
        if let Some(previous) = self.current.replace(new_image) {
            if self.undo_count as usize == self.undo_stack.len() {
                self.undo_stack.rotate_left(1);
                self.undo_count -= 1;
                if self.saved_depth >= 0 {
                    self.saved_depth -= 1;
                }
            }
            self.undo_stack[self.undo_count as usize] = Some(previous);
            self.undo_count += 1;
        }
        self.redo_stack = std::array::from_fn(|_| None);
        self.redo_count = 0;
        self.is_dirty = true;
    }
    fn move_history(&mut self, undo: bool) -> bool {
        let (from, available, to, used) = if undo {
            (
                &mut self.undo_stack,
                &mut self.undo_count,
                &mut self.redo_stack,
                &mut self.redo_count,
            )
        } else {
            (
                &mut self.redo_stack,
                &mut self.redo_count,
                &mut self.undo_stack,
                &mut self.undo_count,
            )
        };
        if !(1..=from.len() as i32).contains(available) || !(0..to.len() as i32).contains(used) {
            return false;
        }
        let Some(next) = from[*available as usize - 1].take() else {
            return false;
        };
        to[*used as usize] = self.current.replace(next);
        *used += 1;
        *available -= 1;
        self.is_dirty = self.undo_count != self.saved_depth;
        true
    }
}
impl Default for XEditSession {
    fn default() -> Self {
        Self {
            current: None,
            undo_stack: std::array::from_fn(|_| None),
            redo_stack: std::array::from_fn(|_| None),
            undo_count: 0,
            redo_count: 0,
            source_path: [0; 260],
            is_dirty: false,
            saved_copy: false,
            saved_depth: 0,
        }
    }
}
pub unsafe fn xsession_init(s: *mut XEditSession, initial: *mut XImage, path: *mut u16) {
    xsession_init_take(s, ximg_clone(initial), path)
}
pub unsafe fn xsession_init_take(s: *mut XEditSession, owned: *mut XImage, path: *mut u16) {
    let Some(s) = s.as_mut() else {
        ximg_free(owned);
        return;
    };
    let mut next = XEditSession::default();
    if !path.is_null() {
        wcscpy_s(
            next.source_path.as_mut_ptr(),
            next.source_path.len() as u64,
            path,
        );
    }
    if !owned.is_null() {
        next.current = if s.current_ptr() == owned {
            s.current.take()
        } else {
            Some(Arc::new(*Box::from_raw(owned)))
        };
    }
    *s = next;
}
pub unsafe fn xsession_mark_saved(s: *mut XEditSession) {
    if let Some(s) = s.as_mut() {
        s.saved_depth = s.undo_count;
        s.saved_copy = false;
        s.is_dirty = false;
    }
}
pub unsafe fn xsession_commit(s: *mut XEditSession, image: *mut XImage) {
    if image.is_null() {
        return;
    }
    let Some(s) = s.as_mut() else {
        ximg_free(image);
        return;
    };
    if s.current_ptr() != image {
        s.commit(Arc::new(*Box::from_raw(image)));
    }
}
pub unsafe fn xsession_undo(s: *mut XEditSession) -> bool {
    s.as_mut().is_some_and(|s| s.move_history(true))
}
pub unsafe fn xsession_redo(s: *mut XEditSession) -> bool {
    s.as_mut().is_some_and(|s| s.move_history(false))
}
pub unsafe fn xsession_free(s: *mut XEditSession) {
    if let Some(s) = s.as_mut() {
        *s = XEditSession::default();
    }
}
pub unsafe fn xbrowser_reorder(
    indices: *mut i32,
    selected: *mut bool,
    count: i32,
    active: i32,
    from: i32,
    to: i32,
) -> i32 {
    if indices.is_null()
        || selected.is_null()
        || !(0..count).contains(&from)
        || !(0..count).contains(&to)
        || from == to
    {
        return active;
    }
    let range = from.min(to) as usize..=from.max(to) as usize;
    let items = &mut std::slice::from_raw_parts_mut(indices, count as usize)[range.clone()];
    let flags = &mut std::slice::from_raw_parts_mut(selected, count as usize)[range.clone()];
    if from < to {
        items.rotate_left(1);
        flags.rotate_left(1);
    } else {
        items.rotate_right(1);
        flags.rotate_right(1);
    }
    if active == from {
        to
    } else if range.contains(&(active as usize)) {
        active - (to - from).signum()
    } else {
        active
    }
}

pub fn xedit_resample_name(alg: i32) -> *mut u16 {
    let names: [*mut u16; 11] = [
        (windows_sys::w!("Lanczos3 (Sharpest)") as *mut u16),
        (windows_sys::w!("Lanczos2") as *mut u16),
        (windows_sys::w!("Mitchell-Netravali") as *mut u16),
        (windows_sys::w!("Catmull-Rom") as *mut u16),
        (windows_sys::w!("Bicubic") as *mut u16),
        (windows_sys::w!("B-Spline (Smooth)") as *mut u16),
        (windows_sys::w!("Bilinear (Triangle)") as *mut u16),
        (windows_sys::w!("Hermite") as *mut u16),
        (windows_sys::w!("Bell (Quadratic)") as *mut u16),
        (windows_sys::w!("Box (Area)") as *mut u16),
        (windows_sys::w!("Nearest Neighbor") as *mut u16),
    ];
    if (alg < 0i32) || (alg >= RESAMPLE_COUNT) {
        return names[0];
    }
    return names[alg as usize];
}

// All incoming image and option pointers are borrowed for this call only.
// Every non-null result is a new image owned by the caller.
pub unsafe fn xedit_resize(src: *mut XImage, w: i32, h: i32, alg: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.resize(w, h, alg)))
}
pub unsafe fn xedit_rotate90(src: *mut XImage, steps: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.rotate90(steps)))
}
pub unsafe fn xedit_rotate_arbitrary(src: *mut XImage, degrees: f64, bg: u32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.rotate(degrees, bg)))
}
pub unsafe fn xedit_flip_h(src: *mut XImage) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.flip_h()))
}
pub unsafe fn xedit_flip_v(src: *mut XImage) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.flip_v()))
}
pub unsafe fn xedit_crop(src: *mut XImage, x: i32, y: i32, w: i32, h: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.crop(x, y, w, h)))
}
pub unsafe fn xedit_blur(src: *mut XImage, radius: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.blur(radius)))
}
pub unsafe fn xedit_sharpen(src: *mut XImage, amount: f64) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.sharpen(amount)))
}
pub unsafe fn xedit_color_effect(src: *mut XImage, fx: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| image::color_effect(i, fx)))
}
pub unsafe fn xedit_redeye_removal(
    src: *mut XImage,
    x: i32,
    y: i32,
    w: i32,
    h: i32,
) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.redeye(x, y, w, h)))
}
pub unsafe fn xedit_lighting(src: *mut XImage, opts: *mut XLightingOpts) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.lighting(o)),
    )
}
pub unsafe fn xedit_levels(src: *mut XImage, opts: *mut XLevelsOpts) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.levels(o)),
    )
}
pub unsafe fn xedit_colors(src: *mut XImage, opts: *mut XColorOpts) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.colors(o)),
    )
}
pub unsafe fn xedit_curves(src: *mut XImage, opts: *mut XCurvesOpts) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.curves(o)),
    )
}
pub unsafe fn xedit_special_effect(src: *mut XImage, opts: *mut XSpecialFxOpts) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.effect(o)),
    )
}
pub unsafe fn xedit_clone_or_heal(src: *mut XImage, opts: *mut XRetouchStroke) -> *mut XImage {
    image_handle(
        src.as_ref()
            .zip(opts.as_ref())
            .and_then(|(i, o)| i.retouch(o)),
    )
}

pub unsafe fn xedit_compute_histogram(img: *mut XImage, h: *mut XHistogram) {
    let Some(out) = h.as_mut() else { return };
    if let Some(image) = img.as_ref() {
        image.histogram(out)
    } else {
        *out = std::mem::zeroed();
    }
}
pub unsafe extern "C" fn xedit_render_annotations(
    src: *mut XImage,
    annots: *mut XAnnotation,
    count: i32,
) -> *mut XImage {
    if (src).is_null() {
        return std::ptr::null_mut::<XImage>();
    }
    let dst: *mut XImage = ximg_clone(src);
    if (((dst).is_null()) || ((annots).is_null())) || (count <= 0i32) {
        return dst;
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
    bmi.bmiHeader.biWidth = (*dst).width;
    bmi.bmiHeader.biHeight = -(*dst).height;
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
    if (!(hbm).is_null()) && (!(bits).is_null()) {
        memcpy(
            bits,
            (*dst).bytes().as_ptr() as *mut c_void,
            ((((*dst).stride) as u64) * (((*dst).height) as u64)) as usize,
        );
        let oldbm: *mut c_void = SelectObject(memdc, (hbm) as *mut c_void);
        SetBkMode(memdc, 1i32);
        // The caller supplies count annotations, alive until drawing completes.
        for a in std::slice::from_raw_parts_mut(annots, count as usize) {
            let sw: i32 = if a.stroke_width < 1i32 {
                2i32
            } else {
                a.stroke_width
            };
            let pen: *mut HPEN__ = CreatePen(0i32, sw, a.color);
            let oldp: *mut c_void = SelectObject(memdc, (pen) as *mut c_void);
            let oldb: *mut c_void = SelectObject(memdc, GetStockObject(5i32));
            let x1: i32 = if a.x1 < a.x2 { a.x1 } else { a.x2 };
            let y1: i32 = if a.y1 < a.y2 { a.y1 } else { a.y2 };
            let x2: i32 = if a.x1 > a.x2 { a.x1 } else { a.x2 };
            let y2: i32 = if a.y1 > a.y2 { a.y1 } else { a.y2 };
            'switch2: {
                match a.tool {
                    1 => {
                        MoveToEx(memdc, a.x1, a.y1, std::ptr::null_mut::<tagPOINT>());
                        LineTo(memdc, a.x2, a.y2);
                        break 'switch2;
                    }
                    0 => {
                        MoveToEx(memdc, a.x1, a.y1, std::ptr::null_mut::<tagPOINT>());
                        LineTo(memdc, a.x2, a.y2);
                        let ang: f64 = atan2((a.y2 - a.y1) as f64, (a.x2 - a.x1) as f64);
                        let len: f64 = ((sw as f64) * 4.0f64) + 10.0f64;
                        let mut tri: [tagPOINT; 3] = unsafe { std::mem::zeroed::<[tagPOINT; 3]>() };
                        tri[0].x = a.x2;
                        tri[0].y = a.y2;
                        tri[1].x = (((a.x2) as f64) - (len * cos(ang - 0.45f64))) as i32;
                        tri[1].y = (((a.y2) as f64) - (len * sin(ang - 0.45f64))) as i32;
                        tri[2].x = (((a.x2) as f64) - (len * cos(ang + 0.45f64))) as i32;
                        tri[2].y = (((a.y2) as f64) - (len * sin(ang + 0.45f64))) as i32;
                        let fb: *mut HBRUSH__ = CreateSolidBrush(a.color);
                        SelectObject(memdc, (fb) as *mut c_void);
                        Polygon(memdc, std::ptr::addr_of_mut!(tri) as *mut tagPOINT, 3i32);
                        SelectObject(memdc, GetStockObject(5i32));
                        DeleteObject((fb) as *mut c_void);
                        break 'switch2;
                    }
                    2 => {
                        Rectangle(memdc, x1, y1, x2, y2);
                        break 'switch2;
                    }
                    3 => {
                        Ellipse(memdc, x1, y1, x2, y2);
                        break 'switch2;
                    }
                    4 => {
                        let cx1: i32 = clamp_i(x1, 0i32, (*dst).width - 1i32);
                        let cy1: i32 = clamp_i(y1, 0i32, (*dst).height - 1i32);
                        let cx2: i32 = clamp_i(x2, 0i32, (*dst).width - 1i32);
                        let cy2: i32 = clamp_i(y2, 0i32, (*dst).height - 1i32);
                        let hr: u8 = (((a.color) as u64) & 255u64) as u8;
                        let hg: u8 =
                            ((((((a.color) as u16) as i32) >> 8i32) as u64) & 255u64) as u8;
                        let hb: u8 = (((a.color >> 16i32) as u64) & 255u64) as u8;
                        GdiFlush();

                        // SAFETY: CreateDIBSection succeeded for the image dimensions. GdiFlush
                        // completed pending drawing and this borrow ends before the next GDI call.
                        let surface = std::slice::from_raw_parts_mut(
                            bits.cast::<[u8; 4]>(),
                            (*dst).pixels().len(),
                        );
                        if cx1 <= cx2 {
                            for row in surface
                                .chunks_exact_mut((*dst).width as usize)
                                .take(cy2 as usize + 1)
                                .skip(cy1 as usize)
                            {
                                for p in &mut row[cx1 as usize..=cx2 as usize] {
                                    for (v, tint) in p.iter_mut().zip([hb, hg, hr]) {
                                        *v = (*v as f64 * 0.6 + tint as f64 * 0.4) as u8;
                                    }
                                }
                            }
                        }
                        break 'switch2;
                    }
                    5 => {
                        let fsz: i32 = clamp_i((*dst).width / 26i32, 16i32, 72i32);
                        let fnt: *mut HFONT__ = CreateFontW(
                            -fsz,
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
                        let of: *mut c_void = SelectObject(memdc, (fnt) as *mut c_void);
                        if a.shadow {
                            SetTextColor(memdc, ((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32));
                            TextOutW(
                                memdc,
                                a.x1 + 2i32,
                                a.y1 + 2i32,
                                std::ptr::addr_of_mut!(a.text) as *mut u16,
                                (wcslen(std::ptr::addr_of_mut!(a.text) as *mut u16)) as i32,
                            );
                        }
                        SetTextColor(memdc, a.color);
                        TextOutW(
                            memdc,
                            a.x1,
                            a.y1,
                            std::ptr::addr_of_mut!(a.text) as *mut u16,
                            (wcslen(std::ptr::addr_of_mut!(a.text) as *mut u16)) as i32,
                        );
                        SelectObject(memdc, of);
                        DeleteObject((fnt) as *mut c_void);
                        break 'switch2;
                    }
                    6 => {
                        let fill: *mut HBRUSH__ = CreateSolidBrush(
                            ((255i32 | (253i32 << 8i32)) as u32) | (232u32 << 16i32),
                        );
                        SelectObject(memdc, (fill) as *mut c_void);
                        RoundRect(memdc, x1, y1, x2, y2, 16i32, 16i32);
                        let mut tail: [tagPOINT; 3] = [
                            tagPOINT {
                                x: (x1 + 20i32),
                                y: (y2 - 2i32),
                            },
                            tagPOINT {
                                x: (x1 - 12i32),
                                y: (y2 + 22i32),
                            },
                            tagPOINT {
                                x: (x1 + 42i32),
                                y: (y2 - 2i32),
                            },
                        ];
                        Polygon(memdc, std::ptr::addr_of_mut!(tail) as *mut tagPOINT, 3i32);
                        SelectObject(memdc, GetStockObject(5i32));
                        DeleteObject((fill) as *mut c_void);
                        let fsz: i32 = clamp_i((*dst).width / 34i32, 14i32, 48i32);
                        let fnt: *mut HFONT__ = CreateFontW(
                            -fsz,
                            0i32,
                            0i32,
                            0i32,
                            600i32,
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
                        let of: *mut c_void = SelectObject(memdc, (fnt) as *mut c_void);
                        SetTextColor(memdc, a.color);
                        let mut tr: tagRECT = tagRECT {
                            left: (x1 + 10i32),
                            top: (y1 + 8i32),
                            right: (x2 - 10i32),
                            bottom: (y2 - 8i32),
                        };
                        DrawTextW(
                            memdc,
                            std::ptr::addr_of_mut!(a.text) as *mut u16,
                            -1i32,
                            std::ptr::addr_of_mut!(tr),
                            (0i32 | 16i32) as u32,
                        );
                        SelectObject(memdc, of);
                        DeleteObject((fnt) as *mut c_void);
                        break 'switch2;
                    }
                    7 => {
                        if (!(a.pts).is_null()) && (a.pt_count >= 2i32) {
                            Polyline(memdc, a.pts, a.pt_count);
                        }
                        break 'switch2;
                    }
                    _ => {}
                }
            }
            SelectObject(memdc, oldb);
            SelectObject(memdc, oldp);
            DeleteObject((pen) as *mut c_void);
        }
        GdiFlush();
        memcpy(
            (*dst).bytes_mut().as_mut_ptr() as *mut c_void,
            bits,
            ((((*dst).stride) as u64) * (((*dst).height) as u64)) as usize,
        );
        SelectObject(memdc, oldbm);
        DeleteObject((hbm) as *mut c_void);
    }
    DeleteDC(memdc);
    ReleaseDC(std::ptr::null_mut::<HWND__>(), screen);
    return dst;
}

#[cfg(test)]
#[test]
fn history_evicts_old_edits_and_discards_redo() {
    let make = |id: u8| {
        let mut img = XImage::new(1, 1).unwrap();
        img.pixels_mut()[0][0] = id;
        Arc::new(img)
    };
    let mut s = XEditSession {
        current: Some(make(0)),
        ..Default::default()
    };
    let displayed = Arc::clone(s.current.as_ref().unwrap());
    for id in 1..=45 {
        s.commit(make(id));
    }
    assert_eq!(displayed.pixels()[0][0], 0);
    assert_eq!(Arc::strong_count(&displayed), 1);
    assert_eq!(s.undo_count, 30);
    assert_eq!(s.saved_depth, -1);
    for id in (15..45).rev() {
        assert!(s.move_history(true));
        assert_eq!(s.current.as_ref().unwrap().pixels()[0][0], id);
    }
    assert!(!s.move_history(true));
    assert!(s.move_history(false));
    s.commit(make(99));
    assert!(!s.move_history(false));
    assert!(s.redo_stack.iter().all(Option::is_none));
}
