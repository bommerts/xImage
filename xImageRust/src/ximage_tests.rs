use super::*;
macro_rules! check {
    ($expr:expr,$message:literal) => {{
        g_tests_run += 1;
        if !$expr {
            eprintln!("{}:{}: {}", file!(), line!(), $message);
            g_tests_failed += 1;
        }
    }};
}
pub static mut g_tests_run: i32 = 0i32;

pub static mut g_tests_failed: i32 = 0i32;

pub unsafe extern "C" fn make_pattern(w: i32, h: i32) -> *mut XImage {
    let img: *mut XImage = ximg_create(w, h);
    {
        let mut y: i32 = 0i32;
        while y < h {
            {
                {
                    let mut x: i32 = 0i32;
                    while x < w {
                        {
                            let p: *mut u8 = (((*img).bytes_mut().as_mut_ptr())
                                .wrapping_offset((y * (*img).stride) as isize))
                            .wrapping_offset((x * 4i32) as isize);
                            (*(p).offset((0i32) as isize)) = ((x * 2i32) % 256i32) as u8;
                            (*(p).offset((1i32) as isize)) = ((y * 2i32) % 256i32) as u8;
                            (*(p).offset((2i32) as isize)) = ((x + y) % 256i32) as u8;
                            (*(p).offset((3i32) as isize)) = 255u8;
                        }
                        x += 1;
                    }
                }
            }
            y += 1;
        }
    }
    return img;
}

pub unsafe extern "C" fn wr_be16(f: *mut _iobuf, v: u16) {
    let mut b: [u8; 2] = [(((v as i32) >> 8i32) as u8), (((v as i32) & 255i32) as u8)];
    fwrite(
        (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
        1u64,
        2u64,
        f,
    );
}

pub unsafe extern "C" fn wr_be32(f: *mut _iobuf, v: u32) {
    let mut b: [u8; 4] = [
        ((v >> 24i32) as u8),
        ((v >> 16i32) as u8),
        ((v >> 8i32) as u8),
        ((v & 255u32) as u8),
    ];
    fwrite(
        (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
        1u64,
        4u64,
        f,
    );
}

pub unsafe extern "C" fn wr_be64(f: *mut _iobuf, v: u64) {
    wr_be32(f, (v >> 32i32) as u32);
    wr_be32(f, (v & 4294967295u64) as u32);
}

pub unsafe extern "C" fn wr_psd_hdr(
    f: *mut _iobuf,
    ver: u16,
    ch: u16,
    w: u32,
    h: u32,
    depth: u16,
    mode: u16,
) {
    let mut resv: [u8; 6] = unsafe { std::mem::zeroed::<[u8; 6]>() };
    fwrite(
        (b"8BPS\x00".as_ptr() as *mut i8) as *mut c_void,
        1u64,
        4u64,
        f,
    );
    wr_be16(f, ver);
    fwrite(
        (std::ptr::addr_of_mut!(resv) as *mut u8) as *mut c_void,
        1u64,
        6u64,
        f,
    );
    wr_be16(f, ch);
    wr_be32(f, h);
    wr_be32(f, w);
    wr_be16(f, depth);
    wr_be16(f, mode);
}

pub unsafe extern "C" fn test_adler32(data: *mut u8, len: u64) -> u32 {
    let mut a: u32 = 1u32;
    let mut b: u32 = 0u32;
    {
        let mut i: u64 = 0u64;
        while i < len {
            {
                a = (a + ((*(data).offset((i) as isize)) as u32)) % 65521u32;
                b = (b + a) % 65521u32;
            }
            i += 1;
        }
    }
    return (b << 16i32) | a;
}

pub unsafe extern "C" fn wr_zlib_stored(f: *mut _iobuf, data: *mut u8, len: u64) {
    let mut hdr: [u8; 2] = [120u8, 1u8];
    fwrite(
        (std::ptr::addr_of_mut!(hdr) as *mut u8) as *mut c_void,
        1u64,
        2u64,
        f,
    );
    let mut pos: u64 = 0u64;
    loop {
        {
            let chunk: u64 = if (len).wrapping_sub(pos) > 65535u64 {
                65535u64
            } else {
                (len).wrapping_sub(pos)
            };
            let mut bfinal: u8 = (if (pos + chunk) >= len { 1i32 } else { 0i32 }) as u8;
            fwrite(
                (std::ptr::addr_of_mut!(bfinal)) as *mut c_void,
                1u64,
                1u64,
                f,
            );
            let l16: u16 = chunk as u16;
            let nl16: u16 = (!(l16 as i32)) as u16;
            let mut lb: [u8; 4] = [
                (((l16 as i32) & 255i32) as u8),
                (((l16 as i32) >> 8i32) as u8),
                (((nl16 as i32) & 255i32) as u8),
                (((nl16 as i32) >> 8i32) as u8),
            ];
            fwrite(
                (std::ptr::addr_of_mut!(lb) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            if chunk > 0u64 {
                fwrite(
                    ((data).wrapping_offset((pos) as isize)) as *mut c_void,
                    1u64,
                    chunk,
                    f,
                );
            }
            pos += chunk;
        }
        if !(pos < len) {
            break;
        }
    }
    wr_be32(f, test_adler32(data, len));
}

pub unsafe extern "C" fn test_slides() {
    let mut a: [u32; 4345] = unsafe { std::mem::zeroed::<[u32; 4345]>() };
    let mut b: [u32; 4345] = unsafe { std::mem::zeroed::<[u32; 4345]>() };
    let mut out: [u32; 4345] = unsafe { std::mem::zeroed::<[u32; 4345]>() };
    let mut hashes: [u32; 156] = unsafe { std::mem::zeroed::<[u32; 156]>() };
    {
        let mut i: i32 = 0i32;
        while i < N {
            {
                a[i as usize] = 4278190080u32 | (((i as u32) * 65539u32) & 16777215u32);
                b[i as usize] = a[i as usize] ^ 16777215u32;
            }
            i += 1;
        }
    }
    check!(
        (xslide_get_transition_count() == 156i32),
        "All 156 transitions are available"
    );
    {
        let mut i: i32 = 0i32;
        while i < 156i32 {
            {
                let tr: *mut XSlideshowTransition = xslide_get_transition(i);
                xslide_render(
                    tr,
                    std::ptr::addr_of_mut!(a) as *mut u32,
                    std::ptr::addr_of_mut!(b) as *mut u32,
                    std::ptr::addr_of_mut!(out) as *mut u32,
                    W,
                    H,
                    0i32 as f64,
                );
                check!(
                    (!(memcmp(
                        (std::ptr::addr_of_mut!(a) as *mut u32) as *mut c_void,
                        (std::ptr::addr_of_mut!(out) as *mut u32) as *mut c_void,
                        17380u64 as usize
                    ) != 0)),
                    "Transition starts on previous frame"
                );
                xslide_render(
                    tr,
                    std::ptr::addr_of_mut!(a) as *mut u32,
                    std::ptr::addr_of_mut!(b) as *mut u32,
                    std::ptr::addr_of_mut!(out) as *mut u32,
                    W,
                    H,
                    1i32 as f64,
                );
                check!(
                    (!(memcmp(
                        (std::ptr::addr_of_mut!(b) as *mut u32) as *mut c_void,
                        (std::ptr::addr_of_mut!(out) as *mut u32) as *mut c_void,
                        17380u64 as usize
                    ) != 0)),
                    "Transition ends on current frame"
                );
                hashes[i as usize] = 2166136261u32;
                {
                    let mut step: i32 = 1i32;
                    while step <= 3i32 {
                        {
                            xslide_render(
                                tr,
                                std::ptr::addr_of_mut!(a) as *mut u32,
                                std::ptr::addr_of_mut!(b) as *mut u32,
                                std::ptr::addr_of_mut!(out) as *mut u32,
                                W,
                                H,
                                (step as f64) * 0.23f64,
                            );
                            {
                                let mut k: i32 = 0i32;
                                while k < N {
                                    {
                                        hashes[i as usize] = (hashes[i as usize] ^ out[k as usize])
                                            .wrapping_mul(16777619u32);
                                    }
                                    k += 1;
                                }
                            }
                        }
                        step += 1;
                    }
                }
                let mut j: i32 = 0i32;
                while (j < i) && (hashes[j as usize] != hashes[i as usize]) {
                    j += 1;
                }
                if j < i {
                    fprintf(
                        __acrt_iob_func(2u32),
                        b"Duplicate effects %d and %d\x0a\x00".as_ptr() as *mut i8,
                        j + 1i32,
                        i + 1i32,
                    );
                }
                check!((j == i), "Transition draws distinct intermediate frames");
            }
            i += 1;
        }
    }
}

pub unsafe extern "C" fn test_save_guards(dir: *mut u16, img: *mut XImage) {
    let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\original.nef") as *mut u16),
        dir,
    );
    let mut f: *mut _iobuf = _wfopen(
        std::ptr::addr_of_mut!(path) as *mut u16,
        (windows_sys::w!("wb") as *mut u16),
    );
    if !(f).is_null() {
        fputs(b"original\x00".as_ptr() as *mut i8, f);
        fclose(f);
    }
    check!(
        (!ximg_save(img, std::ptr::addr_of_mut!(path) as *mut u16, 90i32)),
        "Unsupported RAW format cannot be overwritten"
    );
    f = xfile_stage(
        std::ptr::addr_of_mut!(path) as *mut u16,
        std::ptr::addr_of_mut!(tmp) as *mut u16,
    );
    if !(f).is_null() {
        fputs(b"partial\x00".as_ptr() as *mut i8, f);
    }
    check!(
        (((!(f).is_null())
            && (!xfile_finish(
                f,
                std::ptr::addr_of_mut!(tmp) as *mut u16,
                std::ptr::addr_of_mut!(path) as *mut u16,
                false,
                true
            )))
            && (GetFileAttributesW(std::ptr::addr_of_mut!(tmp) as *mut u16) == ((-1i32) as u32))),
        "Aborted writes discard their temporary output"
    );
    f = _wfopen(
        std::ptr::addr_of_mut!(path) as *mut u16,
        (windows_sys::w!("rb") as *mut u16),
    );
    let mut saved: [i8; 16] = unsafe { std::mem::zeroed::<[i8; 16]>() };
    check!(
        (((!(f).is_null())
            && (fread(
                (std::ptr::addr_of_mut!(saved) as *mut i8) as *mut c_void,
                1u64,
                16u64,
                f
            ) == 8u64))
            && (!(strcmp(
                std::ptr::addr_of_mut!(saved) as *mut i8,
                b"original\x00".as_ptr() as *mut i8
            ) != 0))),
        "Previous file stays intact"
    );
    if !(f).is_null() {
        fclose(f);
    }
    static mut gif: [u8; 50] = [
        71u8, 73u8, 70u8, 56u8, 57u8, 97u8, 1u8, 0u8, 1u8, 0u8, 128u8, 0u8, 0u8, 0u8, 0u8, 0u8,
        255u8, 255u8, 255u8, 44u8, 0u8, 0u8, 0u8, 0u8, 1u8, 0u8, 1u8, 0u8, 0u8, 2u8, 2u8, 68u8,
        1u8, 0u8, 44u8, 0u8, 0u8, 0u8, 0u8, 1u8, 0u8, 1u8, 0u8, 0u8, 2u8, 2u8, 76u8, 1u8, 0u8,
        59u8,
    ];
    _snwprintf_s(
        std::ptr::addr_of_mut!(path) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\two.gif") as *mut u16),
        dir,
    );
    f = _wfopen(
        std::ptr::addr_of_mut!(path) as *mut u16,
        (windows_sys::w!("wb") as *mut u16),
    );
    if !(f).is_null() {
        fwrite(
            (std::ptr::addr_of_mut!(gif) as *mut u8) as *mut c_void,
            1u64,
            50u64,
            f,
        );
        fclose(f);
    }
    check!(
        (((ximg_get_frame_count(std::ptr::addr_of_mut!(path) as *mut u16) == 2i32)
            && (!ximg_save(img, std::ptr::addr_of_mut!(path) as *mut u16, 90i32)))
            && (ximg_get_frame_count(std::ptr::addr_of_mut!(path) as *mut u16) == 2i32)),
        "Saving one frame cannot flatten an animated GIF"
    );
}

pub unsafe extern "C" fn rounded_channel(value: f64) -> u8 {
    return (if value >= 255.0f64 {
        255i32
    } else {
        ((value + 0.5f64) as u8) as i32
    }) as u8;
}

pub unsafe extern "C" fn test_pixel_edits() {
    let w: i32 = 2049i32;
    let h: i32 = 1025i32;
    let n: i32 = w * h;
    let src: *mut XImage = ximg_create(w, h);
    check!(
        (src != std::ptr::null_mut::<XImage>()),
        "Allocate parallel edit fixture"
    );
    if (src).is_null() {
        return;
    }
    let mut expected: XHistogram = unsafe { std::mem::zeroed::<XHistogram>() };
    let mut actual: XHistogram = unsafe { std::mem::zeroed::<XHistogram>() };
    let mut sum: i64 = 0i64;
    {
        let mut i: i32 = 0i32;
        while i < n {
            {
                let p: *mut u8 =
                    ((*src).bytes_mut().as_mut_ptr()).wrapping_offset((i * 4i32) as isize);
                (*(p).offset((0i32) as isize)) = (if i == 0i32 {
                    10i32
                } else {
                    20i32 + (i % 201i32)
                }) as u8;
                (*(p).offset((1i32) as isize)) = (if i == (n - 1i32) {
                    240i32
                } else {
                    30i32 + ((i / 201i32) % 161i32)
                }) as u8;
                (*(p).offset((2i32) as isize)) = 107u8;
                (*(p).offset((3i32) as isize)) = i as u8;
                let lum: i32 = ((((77i32 * ((*(p).offset((2i32) as isize)) as i32))
                    + (150i32 * ((*(p).offset((1i32) as isize)) as i32)))
                    + (29i32 * ((*(p).offset((0i32) as isize)) as i32)))
                    + 128i32)
                    / 256i32;
                expected.blue[(*(p).offset((0i32) as isize)) as usize] += 1;
                expected.green[(*(p).offset((1i32) as isize)) as usize] += 1;
                expected.red[(*(p).offset((2i32) as isize)) as usize] += 1;
                expected.lum[lum as usize] += 1;
                sum += lum as i64;
            }
            i += 1;
        }
    }
    xedit_compute_histogram(src, std::ptr::addr_of_mut!(actual));
    check!(
        ((((((((actual.total_pixels == (n as i64))
            && (actual.unique_colors == ((201i32 * 161i32) + 2i32)))
            && (actual.max_count == n))
            && (actual.mean_lum == ((sum as f64) / (n as f64))))
            && (!(memcmp(
                (std::ptr::addr_of_mut!(expected.blue) as *mut i32) as *mut c_void,
                (std::ptr::addr_of_mut!(actual.blue) as *mut i32) as *mut c_void,
                1024u64 as usize
            ) != 0)))
            && (!(memcmp(
                (std::ptr::addr_of_mut!(expected.green) as *mut i32) as *mut c_void,
                (std::ptr::addr_of_mut!(actual.green) as *mut i32) as *mut c_void,
                1024u64 as usize
            ) != 0)))
            && (!(memcmp(
                (std::ptr::addr_of_mut!(expected.red) as *mut i32) as *mut c_void,
                (std::ptr::addr_of_mut!(actual.red) as *mut i32) as *mut c_void,
                1024u64 as usize
            ) != 0)))
            && (!(memcmp(
                (std::ptr::addr_of_mut!(expected.lum) as *mut i32) as *mut c_void,
                (std::ptr::addr_of_mut!(actual.lum) as *mut i32) as *mut c_void,
                1024u64 as usize
            ) != 0))),
        "Exact histogram across pieces"
    );
    {
        let mut fx: i32 = COLOR_FX_GRAYSCALE;
        while fx <= COLOR_FX_AUTO_CONTRAST {
            {
                let dst: *mut XImage = xedit_color_effect(src, fx);
                let mut match_: bool =
                    ((!(dst).is_null()) && ((*dst).width == w)) && ((*dst).height == h);
                {
                    let mut i: i32 = 0i32;
                    while ((match_ as i32) != 0) && (i < n) {
                        {
                            let p: *mut u8 = ((*src).bytes_mut().as_mut_ptr())
                                .wrapping_offset((i * 4i32) as isize);
                            let mut pixel: [u8; 4] = [
                                (*(p).offset((0i32) as isize)),
                                (*(p).offset((1i32) as isize)),
                                (*(p).offset((2i32) as isize)),
                                (*(p).offset((3i32) as isize)),
                            ];
                            let b: f64 = (*(p).offset((0i32) as isize)) as f64;
                            let g: f64 = (*(p).offset((1i32) as isize)) as f64;
                            let r: f64 = (*(p).offset((2i32) as isize)) as f64;
                            if fx == COLOR_FX_GRAYSCALE {
                                pixel[0] = {
                                    let value = {
                                        let value = rounded_channel(
                                            ((0.299f64 * r) + (0.587f64 * g)) + (0.114f64 * b),
                                        );
                                        pixel[2] = value;
                                        value
                                    };
                                    pixel[1] = value;
                                    value
                                };
                            } else {
                                if fx == COLOR_FX_SEPIA {
                                    pixel[0] = rounded_channel(
                                        ((0.272f64 * r) + (0.534f64 * g)) + (0.131f64 * b),
                                    );
                                    pixel[1] = rounded_channel(
                                        ((0.349f64 * r) + (0.686f64 * g)) + (0.168f64 * b),
                                    );
                                    pixel[2] = rounded_channel(
                                        ((0.393f64 * r) + (0.769f64 * g)) + (0.189f64 * b),
                                    );
                                } else {
                                    if fx == COLOR_FX_NEGATIVE {
                                        {
                                            let mut c: i32 = 0i32;
                                            while c < 3i32 {
                                                {
                                                    pixel[c as usize] = (255i32
                                                        - ((*(p).offset((c) as isize)) as i32))
                                                        as u8;
                                                }
                                                c += 1;
                                            }
                                        }
                                    } else {
                                        if fx == COLOR_FX_AUTO_COLOR {
                                            pixel[0] = rounded_channel(
                                                ((b - (10i32 as f64)) * 255.0f64) / (210i32 as f64),
                                            );
                                            pixel[1] = rounded_channel(
                                                ((g - (30i32 as f64)) * 255.0f64) / (210i32 as f64),
                                            );
                                        } else {
                                            {
                                                let mut c: i32 = 0i32;
                                                while c < 3i32 {
                                                    {
                                                        pixel[c as usize] = rounded_channel(
                                                            (((((*(p).offset((c) as isize)) as i32)
                                                                - 10i32)
                                                                as f64)
                                                                * 255.0f64)
                                                                / (230i32 as f64),
                                                        );
                                                    }
                                                    c += 1;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            match_ = !(memcmp(
                                (std::ptr::addr_of_mut!(pixel) as *mut u8) as *mut c_void,
                                (((*dst).bytes_mut().as_mut_ptr())
                                    .wrapping_offset((4i32 * i) as isize))
                                    as *mut c_void,
                                4u64 as usize,
                            ) != 0);
                        }
                        i += 1;
                    }
                }
                check!(
                    match_,
                    "Color effect matches scalar calculation and preserves alpha"
                );
                ximg_free(dst);
            }
            fx += 1;
        }
    }
    {
        let mut turn: i32 = 0i32;
        while turn < 4i32 {
            {
                let dst: *mut XImage = if turn != 0 {
                    xedit_rotate90(src, turn)
                } else {
                    xedit_flip_h(src)
                };
                let mut match_: bool = ((!(dst).is_null())
                    && ((*dst).width == (if (turn % 2i32) != 0 { h } else { w })))
                    && ((*dst).height == (if (turn % 2i32) != 0 { w } else { h }));
                {
                    let mut y: i32 = 0i32;
                    while ((match_ as i32) != 0) && (y < h) {
                        {
                            {
                                let mut x: i32 = 0i32;
                                while ((match_ as i32) != 0) && (x < w) {
                                    {
                                        let dx: i32 = if turn == 1i32 {
                                            (h - 1i32) - y
                                        } else {
                                            if turn == 3i32 {
                                                y
                                            } else {
                                                (w - 1i32) - x
                                            }
                                        };
                                        let dy: i32 = if turn == 1i32 {
                                            x
                                        } else {
                                            if turn == 3i32 {
                                                (w - 1i32) - x
                                            } else {
                                                if turn == 2i32 {
                                                    (h - 1i32) - y
                                                } else {
                                                    y
                                                }
                                            }
                                        };
                                        match_ = !(memcmp(
                                            ((((*src).bytes_mut().as_mut_ptr())
                                                .wrapping_offset((y * (*src).stride) as isize))
                                            .wrapping_offset((4i32 * x) as isize))
                                                as *mut c_void,
                                            ((((*dst).bytes_mut().as_mut_ptr())
                                                .wrapping_offset((dy * (*dst).stride) as isize))
                                            .wrapping_offset((4i32 * dx) as isize))
                                                as *mut c_void,
                                            4u64 as usize,
                                        ) != 0);
                                    }
                                    x += 1;
                                }
                            }
                        }
                        y += 1;
                    }
                }
                check!(
                    match_,
                    "Flip and rotations preserve every pixel across uneven tile boundaries"
                );
                ximg_free(dst);
            }
            turn += 1;
        }
    }
    ximg_free(src);
    let samples: [u8; 16] = [
        0u8, 0u8, 0u8, 255u8, 255u8, 255u8, 255u8, 255u8, 200u8, 30u8, 60u8, 255u8, 0u8, 255u8,
        0u8, 0u8,
    ];
    let mut strip = XImage::new(4, 1).unwrap();
    strip.bytes_mut().copy_from_slice(&samples);
    let preview: *mut XImage = ximg_downscale_fast(std::ptr::addr_of_mut!(strip), 2i32, 1i32);
    let mut want: [u8; 8] = [128u8, 128u8, 128u8, 255u8, 200u8, 30u8, 60u8, 128u8];
    check!(
        ((!(preview).is_null())
            && (!(memcmp(
                ((*preview).bytes_mut().as_mut_ptr()) as *mut c_void,
                (std::ptr::addr_of_mut!(want) as *mut u8) as *mut c_void,
                8u64 as usize
            ) != 0))),
        "Opaque and transparent preview samples"
    );
    ximg_free(preview);
}

pub unsafe fn test_main(argc: i32, argv: *mut *mut i8, mut dir: [u16; 260]) -> i32 {
    CoInitializeEx(
        std::ptr::null_mut::<c_void>(),
        COINIT_APARTMENTTHREADED as u32,
    );
    test_pixel_edits();
    let mut s: XSettings = unsafe { std::mem::zeroed::<XSettings>() };
    xsettings_init_defaults(std::ptr::addr_of_mut!(s));
    check!(
        (s.theme_mode == THEME_SYSTEM),
        "Default theme must be Follow System"
    );
    check!(
        (((s.auto_update_enabled) as i32) == 1i32),
        "Auto-update should default to enabled"
    );
    check!(
        (s.update_check_interval_hours == 24i32),
        "Auto-update interval should default to 24 hours"
    );
    check!(
        (((s.esc_to_exit) as i32) == 1i32),
        "Esc key to exit should default to enabled"
    );
    check!(
        (wcscmp(
            std::ptr::addr_of_mut!(s.github_owner) as *mut u16,
            (windows_sys::w!("bommerts") as *mut u16)
        ) == 0i32),
        "GitHub owner is bommerts"
    );
    check!(
        (wcscmp(
            std::ptr::addr_of_mut!(s.github_repo) as *mut u16,
            (windows_sys::w!("xImage") as *mut u16)
        ) == 0i32),
        "GitHub repo is xImage"
    );
    check!(
        (xtheme_resolve(THEME_LIGHT) == EFF_THEME_LIGHT),
        "Light theme resolves to Light"
    );
    check!(
        (xtheme_resolve(THEME_DARK) == EFF_THEME_DARK),
        "Dark theme resolves to Dark"
    );
    xtheme_init(THEME_SYSTEM);
    xtheme_set_mode(THEME_DARK);
    check!(
        (g_effective_theme == EFF_THEME_DARK),
        "Switch to Dark updates effective theme"
    );
    xtheme_set_mode(THEME_LIGHT);
    check!(
        (g_effective_theme == EFF_THEME_LIGHT),
        "Switch to Light updates effective theme"
    );
    xtheme_cleanup();
    xsettings_set_portable(
        std::ptr::addr_of_mut!(s),
        true,
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    check!(
        xsettings_detect_portable(std::ptr::addr_of_mut!(dir) as *mut u16),
        "Portable marker created"
    );
    let mut pdata: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    xsettings_get_data_dir(
        std::ptr::addr_of_mut!(pdata) as *mut u16,
        260u64,
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    s.theme_mode = THEME_DARK;
    s.esc_to_exit = false;
    s.update_check_interval_hours = 0i32;
    s.last_update_check_unix = 1700000123i64;
    s.has_win_placement = true;
    s.win_x = 120i32;
    s.win_y = 80i32;
    s.win_w = 1520i32;
    s.win_h = 910i32;
    s.win_maximized = true;
    xsettings_save(
        std::ptr::addr_of_mut!(s),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    let mut reloaded: XSettings = unsafe { std::mem::zeroed::<XSettings>() };
    xsettings_load(
        std::ptr::addr_of_mut!(reloaded),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    check!(
        (reloaded.theme_mode == THEME_DARK),
        "Persisted theme reloaded cleanly"
    );
    check!(
        (((reloaded.esc_to_exit) as i32) == 0i32),
        "Persisted esc_to_exit=false reloaded cleanly"
    );
    check!(
        (reloaded.update_check_interval_hours == 0i32),
        "Persisted interval 0 (Every Launch) reloaded cleanly"
    );
    check!(
        (reloaded.last_update_check_unix == 1700000123i64),
        "Persisted last_update_check_unix reloaded cleanly"
    );
    s.update_check_interval_hours = 168i32;
    xsettings_save(
        std::ptr::addr_of_mut!(s),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    xsettings_load(
        std::ptr::addr_of_mut!(reloaded),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    check!(
        (reloaded.update_check_interval_hours == 168i32),
        "Persisted weekly interval (168h) reloaded cleanly"
    );
    s.update_check_interval_hours = -5i32;
    xsettings_save(
        std::ptr::addr_of_mut!(s),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    xsettings_load(
        std::ptr::addr_of_mut!(reloaded),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    check!(
        (reloaded.update_check_interval_hours == 24i32),
        "Negative update interval falls back to 24h default"
    );
    check!(
        ((((((((reloaded.has_win_placement) as i32) != 0) && (reloaded.win_x == 120i32))
            && (reloaded.win_y == 80i32))
            && (reloaded.win_w == 1520i32))
            && (reloaded.win_h == 910i32))
            && (((reloaded.win_maximized) as i32) != 0)),
        "Persisted window size, position, and maximized state reloaded cleanly"
    );
    let mut f1: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut f2: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(f1) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\a.jpg") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(f2) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\b.jpg") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    let mut dbpath: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(dbpath) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\xImage_meta.db") as *mut u16),
        std::ptr::addr_of_mut!(pdata) as *mut u16,
    );
    let legacy: *mut _iobuf = _wfopen(
        std::ptr::addr_of_mut!(dbpath) as *mut u16,
        (windows_sys::w!("wb") as *mut u16),
    );
    if !(legacy).is_null() {
        let mut header: [u32; 3] = [1481458754u32, 1u32, 1u32];
        let mut row: XFileMeta = unsafe { std::mem::zeroed::<XFileMeta>() };
        wcscpy_s(
            std::ptr::addr_of_mut!(row.file_path) as *mut u16,
            260u64,
            std::ptr::addr_of_mut!(f1) as *mut u16,
        );
        row.is_tagged = true;
        row.rating = 3i32;
        row.custom_order = 9i32;
        fwrite(
            (std::ptr::addr_of_mut!(header) as *mut u32) as *mut c_void,
            12u64,
            1u64,
            legacy,
        );
        fwrite(
            (std::ptr::addr_of_mut!(row)) as *mut c_void,
            532u64,
            1u64,
            legacy,
        );
        fclose(legacy);
    }
    xdb_init(std::ptr::addr_of_mut!(pdata) as *mut u16);
    let mut tg: bool = false;
    let mut rt: i32 = 0i32;
    let mut ord: i32 = 0i32;
    xdb_get_meta(
        std::ptr::addr_of_mut!(f1) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        ((((tg as i32) != 0) && (rt == 3i32)) && (ord == 9i32)),
        "Imports existing tags, ratings and custom order"
    );
    check!(
        (((((xdb_begin()) as i32) != 0)
            && (((xdb_update(
                std::ptr::addr_of_mut!(f1) as *mut u16,
                false,
                4i32,
                0i32,
                XDB_RATING
            )) as i32)
                != 0))
            && (((xdb_end()) as i32) != 0)),
        "Rating-only change commits"
    );
    xdb_get_meta(
        std::ptr::addr_of_mut!(f1) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        ((((tg as i32) != 0) && (rt == 4i32)) && (ord == 9i32)),
        "DB persists tag, rating, custom order"
    );
    xdb_rename_entry(
        std::ptr::addr_of_mut!(f1) as *mut u16,
        std::ptr::addr_of_mut!(f2) as *mut u16,
    );
    xdb_get_meta(
        std::ptr::addr_of_mut!(f2) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        ((((tg as i32) != 0) && (rt == 4i32)) && (ord == 9i32)),
        "DB tracks renamed file entry"
    );
    xdb_shutdown();
    xdb_init(std::ptr::addr_of_mut!(pdata) as *mut u16);
    xdb_get_meta(
        std::ptr::addr_of_mut!(f1) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        (((!tg) && (!(rt != 0))) && (!(ord != 0))),
        "Reopening does not reimport old metadata"
    );
    xdb_get_meta(
        std::ptr::addr_of_mut!(f2) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        ((((tg as i32) != 0) && (rt == 4i32)) && (ord == 9i32)),
        "New metadata survives reopening"
    );
    xdb_remove(std::ptr::addr_of_mut!(f2) as *mut u16);
    xdb_get_meta(
        std::ptr::addr_of_mut!(f2) as *mut u16,
        std::ptr::addr_of_mut!(tg),
        std::ptr::addr_of_mut!(rt),
        std::ptr::addr_of_mut!(ord),
    );
    check!(
        (((!tg) && (!(rt != 0))) && (!(ord != 0))),
        "Deleted image metadata is removed"
    );
    let mut one: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut two: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(one) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\1.jpg") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(two) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\2.jpg") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    let mut swap: [*mut u16; 2] = [
        (std::ptr::addr_of_mut!(two) as *mut u16),
        (std::ptr::addr_of_mut!(one) as *mut u16),
    ];
    {
        let mut i: i32 = 0i32;
        while i < 2i32 {
            {
                let f: *mut _iobuf = _wfopen(swap[i as usize], (windows_sys::w!("wb") as *mut u16));
                if !(f).is_null() {
                    fputc(97i32 + i, f);
                    fclose(f);
                }
                xdb_set_meta(swap[i as usize], false, 3i32 + i, 0i32);
            }
            i += 1;
        }
    }
    let mut ren: XBatchRenameOpts = unsafe { std::mem::zeroed::<XBatchRenameOpts>() };
    wcscpy_s(
        std::ptr::addr_of_mut!(ren.tmpl) as *mut u16,
        256u64 / 2u64,
        (windows_sys::w!("#") as *mut u16),
    );
    ren.start_num = 1i32;
    let mut failed: i32 = 0i32;
    check!(
        ((xbatch_rename(
            std::ptr::addr_of_mut!(swap) as *mut *mut u16,
            2i32,
            std::ptr::addr_of_mut!(ren),
            std::ptr::addr_of_mut!(failed)
        ) == 2i32)
            && (!(failed != 0))),
        "Batch renames can swap names"
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(ren.tmpl) as *mut u16,
        256u64 / 2u64,
        (windows_sys::w!("conflict") as *mut u16),
    );
    check!(
        ((!(xbatch_rename(
            std::ptr::addr_of_mut!(swap) as *mut *mut u16,
            2i32,
            std::ptr::addr_of_mut!(ren),
            std::ptr::addr_of_mut!(failed)
        ) != 0))
            && (failed == 2i32)),
        "Duplicate destinations cancel the batch"
    );
    {
        let mut i: i32 = 0i32;
        while i < 2i32 {
            {
                let f: *mut _iobuf = _wfopen(swap[i as usize], (windows_sys::w!("rb") as *mut u16));
                xdb_get_meta(
                    swap[i as usize],
                    std::ptr::null_mut::<bool>(),
                    std::ptr::addr_of_mut!(rt),
                    std::ptr::null_mut::<i32>(),
                );
                check!(
                    (((!(f).is_null()) && (fgetc(f) == (98i32 - i))) && (rt == (4i32 - i))),
                    "Both contents and ratings survive swap and rollback"
                );
                if !(f).is_null() {
                    fclose(f);
                }
            }
            i += 1;
        }
    }
    xdb_shutdown();
    let mut ids: [i32; 4] = [0i32, 1i32, 2i32, 3i32];
    let mut flags: [bool; 4] = [true, false, true, false];
    let mut active: i32 = xbrowser_reorder(
        std::ptr::addr_of_mut!(ids) as *mut i32,
        std::ptr::addr_of_mut!(flags) as *mut bool,
        4i32,
        0i32,
        0i32,
        3i32,
    );
    check!(
        ((((((active == 3i32) && (ids[active as usize] == 0i32)) && (((flags[1]) as i32) != 0))
            && (((flags[3]) as i32) != 0))
            && (!flags[0]))
            && (!flags[2])),
        "Dragging keeps selected flags with the files"
    );
    active = xbrowser_reorder(
        std::ptr::addr_of_mut!(ids) as *mut i32,
        std::ptr::addr_of_mut!(flags) as *mut bool,
        4i32,
        1i32,
        3i32,
        0i32,
    );
    check!(
        (((active == 2i32) && (ids[active as usize] == 2i32))
            && (((flags[active as usize]) as i32) != 0)),
        "Shifted active file stays selected"
    );
    let pat: *mut XImage = make_pattern(100i32, 80i32);
    check!(
        (RESAMPLE_COUNT == 11i32),
        "Must have 11 resampling algorithms"
    );
    {
        let mut i: i32 = 0i32;
        while i < RESAMPLE_COUNT {
            {
                let rs: *mut XImage = xedit_resize(pat, 48i32, 36i32, i);
                check!(
                    (((rs != std::ptr::null_mut::<XImage>()) && ((*rs).width == 48i32))
                        && ((*rs).height == 36i32)),
                    "Resample algorithm succeeds"
                );
                ximg_free(rs);
            }
            i += 1;
        }
    }
    let mut sess: XEditSession = unsafe { std::mem::zeroed::<XEditSession>() };
    xsession_init(
        std::ptr::addr_of_mut!(sess),
        pat,
        std::ptr::addr_of_mut!(f1) as *mut u16,
    );
    xsession_commit(
        std::ptr::addr_of_mut!(sess),
        xedit_rotate90(sess.current_ptr(), 1i32),
    );
    check!(
        (((*sess.current_ptr()).width == 80i32) && ((*sess.current_ptr()).height == 100i32)),
        "Rotate 90 swaps dimensions"
    );
    check!(
        ((((xsession_undo(std::ptr::addr_of_mut!(sess))) as i32) != 0)
            && ((*sess.current_ptr()).width == 100i32)),
        "Undo restores previous snapshot"
    );
    check!(
        ((((xsession_redo(std::ptr::addr_of_mut!(sess))) as i32) != 0)
            && ((*sess.current_ptr()).width == 80i32)),
        "Redo re-applies snapshot"
    );
    xsession_mark_saved(std::ptr::addr_of_mut!(sess));
    check!(
        (((!sess.is_dirty) && (((xsession_undo(std::ptr::addr_of_mut!(sess))) as i32) != 0))
            && (((sess.is_dirty) as i32) != 0)),
        "Undo after save has unsaved changes"
    );
    check!(
        ((((xsession_redo(std::ptr::addr_of_mut!(sess))) as i32) != 0) && (!sess.is_dirty)),
        "Redo to saved version is clean"
    );
    xsession_undo(std::ptr::addr_of_mut!(sess));
    xsession_commit(
        std::ptr::addr_of_mut!(sess),
        xedit_rotate90(sess.current_ptr(), 3i32),
    );
    check!(
        ((((sess.is_dirty) as i32) != 0) && (!xsession_redo(std::ptr::addr_of_mut!(sess)))),
        "A different edit at the saved depth stays dirty"
    );
    xsession_free(std::ptr::addr_of_mut!(sess));
    let cr: *mut XImage = xedit_crop(pat, 10i32, 10i32, 50i32, 40i32);
    check!(
        (((!(cr).is_null()) && ((*cr).width == 50i32)) && ((*cr).height == 40i32)),
        "Crop produces exact size"
    );
    ximg_free(cr);
    let mut lo: XLightingOpts = XLightingOpts {
        shadows: (25i32 as f64),
        highlights: ((-15i32) as f64),
        contrast: (10i32 as f64),
        saturation: (15i32 as f64),
    };
    let lit: *mut XImage = xedit_lighting(pat, std::ptr::addr_of_mut!(lo));
    check!(
        (lit != std::ptr::null_mut::<XImage>()),
        "Lighting adjustment works"
    );
    ximg_free(lit);
    let mut co: XColorOpts = XColorOpts {
        brightness: (10i32 as f64),
        contrast: (10i32 as f64),
        gamma: 1.2f64,
        hue: (15i32 as f64),
        saturation: (10i32 as f64),
        lightness: (5i32 as f64),
        red: (10i32 as f64),
        green: ((-5i32) as f64),
        blue: (5i32 as f64),
    };
    let col: *mut XImage = xedit_colors(pat, std::ptr::addr_of_mut!(co));
    check!(
        (col != std::ptr::null_mut::<XImage>()),
        "Color adjustment works"
    );
    ximg_free(col);
    let mut lv: XLevelsOpts = XLevelsOpts {
        in_black: 10i32,
        mid_gamma: 1.1f64,
        in_white: 240i32,
        out_black: 0i32,
        out_white: 255i32,
        channel: 0i32,
    };
    let lvl: *mut XImage = xedit_levels(pat, std::ptr::addr_of_mut!(lv));
    check!(
        (lvl != std::ptr::null_mut::<XImage>()),
        "Levels adjustment works"
    );
    ximg_free(lvl);
    let mut cv: XCurvesOpts = XCurvesOpts {
        y: [
            (0i32 as f64),
            (58i32 as f64),
            (138i32 as f64),
            (200i32 as f64),
            (255i32 as f64),
        ],
    };
    let crv: *mut XImage = xedit_curves(pat, std::ptr::addr_of_mut!(cv));
    check!(
        (crv != std::ptr::null_mut::<XImage>()),
        "Curves adjustment works"
    );
    ximg_free(crv);
    {
        let mut fx: i32 = 0i32;
        while fx < SPECIAL_FX_COUNT {
            {
                let mut fo: XSpecialFxOpts = XSpecialFxOpts {
                    type_: fx,
                    param1: 8i32,
                    param2: 30i32,
                    bg_color: (((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32)),
                    fg_color: (((0i32 | (0i32 << 8i32)) as u32) | (0u32 << 16i32)),
                };
                let fi: *mut XImage = xedit_special_effect(pat, std::ptr::addr_of_mut!(fo));
                check!(
                    ((fi != std::ptr::null_mut::<XImage>()) && ((*fi).width >= (*pat).width)),
                    "Special effect succeeds"
                );
                ximg_free(fi);
            }
            fx += 1;
        }
    }
    let mut st: XRetouchStroke = XRetouchStroke {
        src_x: 20i32,
        src_y: 20i32,
        dst_x: 60i32,
        dst_y: 45i32,
        radius: 10i32,
        hardness: 0.5f64,
        opacity: 1.0f64,
        is_healing: true,
    };
    let healed: *mut XImage = xedit_clone_or_heal(pat, std::ptr::addr_of_mut!(st));
    check!(
        (healed != std::ptr::null_mut::<XImage>()),
        "Healing brush succeeds"
    );
    ximg_free(healed);
    let red: *mut XImage = ximg_create(40i32, 40i32);
    {
        let mut i: i32 = 0i32;
        while i < (40i32 * 40i32) {
            {
                (*red).bytes_mut()[((i * 4i32) + 0i32) as usize] = 25u8;
                (*red).bytes_mut()[((i * 4i32) + 1i32) as usize] = 25u8;
                (*red).bytes_mut()[((i * 4i32) + 2i32) as usize] = 220u8;
                (*red).bytes_mut()[((i * 4i32) + 3i32) as usize] = 255u8;
            }
            i += 1;
        }
    }
    let fixed_eye: *mut XImage = xedit_redeye_removal(red, 5i32, 5i32, 30i32, 30i32);
    check!(
        (((*fixed_eye).bytes_mut()[((((20i32 * 40i32) + 20i32) * 4i32) + 2i32) as usize] as i32)
            < 140i32),
        "Red-eye removal suppresses red pupil"
    );
    ximg_free(red);
    ximg_free(fixed_eye);
    let solid: *mut XImage = ximg_create(20i32, 20i32);
    {
        let mut i: i32 = 0i32;
        while i < 400i32 {
            {
                (*solid).bytes_mut()[((i * 4i32) + 0i32) as usize] = 200u8;
                (*solid).bytes_mut()[((i * 4i32) + 1i32) as usize] = 100u8;
                (*solid).bytes_mut()[((i * 4i32) + 2i32) as usize] = 50u8;
                (*solid).bytes_mut()[((i * 4i32) + 3i32) as usize] = 255u8;
            }
            i += 1;
        }
    }
    let mut hist: XHistogram = unsafe { std::mem::zeroed::<XHistogram>() };
    xedit_compute_histogram(solid, std::ptr::addr_of_mut!(hist));
    check!(
        (((hist.unique_colors == 1i32) && (hist.total_pixels == 400i64))
            && (hist.red[50] == 400i32)),
        "Histogram & exact unique colors"
    );
    ximg_free(solid);
    let mut jpg_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut tga_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut pdf_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(jpg_p) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\test.jpg") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(tga_p) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\test.tga") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(pdf_p) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\test.pdf") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    check!(
        ximg_save(pat, std::ptr::addr_of_mut!(jpg_p) as *mut u16, 92i32),
        "Save JPEG via WIC"
    );
    check!(
        ximg_save(pat, std::ptr::addr_of_mut!(tga_p) as *mut u16, 100i32),
        "Save TGA native"
    );
    check!(
        ximg_save(pat, std::ptr::addr_of_mut!(pdf_p) as *mut u16, 90i32),
        "Save PDF native"
    );
    let re_tga: *mut XImage = ximg_load(std::ptr::addr_of_mut!(tga_p) as *mut u16, 0i32, false);
    check!(
        (((!(re_tga).is_null()) && ((*re_tga).width == 100i32)) && ((*re_tga).height == 80i32)),
        "Reload TGA native"
    );
    ximg_free(re_tga);
    check!(
        xmeta_write_jpeg_comment_lossless(
            std::ptr::addr_of_mut!(jpg_p) as *mut u16,
            b"Lossless JPEG comment!\x00".as_ptr() as *mut i8
        ),
        "Write lossless JPEG comment"
    );
    let mut com: [i8; 256] = unsafe { std::mem::zeroed::<[i8; 256]>() };
    check!(
        ((((xmeta_read_jpeg_comment(
            std::ptr::addr_of_mut!(jpg_p) as *mut u16,
            std::ptr::addr_of_mut!(com) as *mut i8,
            256u64
        )) as i32)
            != 0)
            && (strcmp(
                std::ptr::addr_of_mut!(com) as *mut i8,
                b"Lossless JPEG comment!\x00".as_ptr() as *mut i8
            ) == 0i32)),
        "Read lossless JPEG comment"
    );
    test_slides();
    test_save_guards(std::ptr::addr_of_mut!(dir) as *mut u16, pat);
    let mut blist: [*mut u16; 1] = [(std::ptr::addr_of_mut!(jpg_p) as *mut u16)];
    let mut bco: XBatchConvertOpts = unsafe { std::mem::zeroed::<XBatchConvertOpts>() };
    memset(
        (std::ptr::addr_of_mut!(bco)) as *mut c_void,
        0i32,
        840u64 as usize,
    );
    _snwprintf_s(
        std::ptr::addr_of_mut!(bco.out_dir) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\conv") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    wcscpy_s(
        std::ptr::addr_of_mut!(bco.format) as *mut u16,
        16u64,
        (windows_sys::w!("png") as *mut u16),
    );
    bco.quality = 90i32;
    bco.overwrite = true;
    bco.enable_resize = true;
    bco.resize_w = 50i32;
    bco.resize_h = 40i32;
    bco.resample_alg = RESAMPLE_MITCHELL;
    let mut bfail: i32 = 0i32;
    check!(
        ((xbatch_convert(
            std::ptr::addr_of_mut!(blist) as *mut *mut u16,
            1i32,
            std::ptr::addr_of_mut!(bco),
            std::ptr::addr_of_mut!(bfail)
        ) == 1i32)
            && (bfail == 0i32)),
        "Batch convert succeeds"
    );
    bco.overwrite = false;
    check!(
        ((xbatch_convert(
            std::ptr::addr_of_mut!(blist) as *mut *mut u16,
            1i32,
            std::ptr::addr_of_mut!(bco),
            std::ptr::addr_of_mut!(bfail)
        ) == 0i32)
            && (bfail == 1i32)),
        "Batch conversion skips existing output"
    );
    let mut cs_pdf: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(cs_pdf) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\sheet.pdf") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    let mut cso: XContactSheetOpts = unsafe { std::mem::zeroed::<XContactSheetOpts>() };
    memset(
        (std::ptr::addr_of_mut!(cso)) as *mut c_void,
        0i32,
        548u64 as usize,
    );
    cso.cols = 2i32;
    cso.rows = 2i32;
    cso.page_w = 600i32;
    cso.page_h = 800i32;
    cso.margin = 30i32;
    cso.spacing = 16i32;
    cso.bg_color = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
    cso.text_color = ((20i32 | (20i32 << 8i32)) as u32) | (20u32 << 16i32);
    cso.show_names = true;
    check!(
        xcreate_save_contact_sheet(
            std::ptr::addr_of_mut!(blist) as *mut *mut u16,
            1i32,
            std::ptr::addr_of_mut!(cso),
            std::ptr::addr_of_mut!(cs_pdf) as *mut u16
        ),
        "Contact sheet PDF export"
    );
    let mut mo: XMontageOpts = XMontageOpts {
        canvas_w: 640i32,
        canvas_h: 480i32,
        bg_color: (((20i32 | (24i32 << 8i32)) as u32) | (30u32 << 16i32)),
        frame_color: (((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32)),
        frame_width: 8i32,
        random_tilt: true,
        drop_shadow: true,
        seed: 42u32,
    };
    let mon: *mut XImage = xcreate_montage(
        std::ptr::addr_of_mut!(blist) as *mut *mut u16,
        1i32,
        std::ptr::addr_of_mut!(mo),
    );
    check!(
        (((!(mon).is_null()) && ((*mon).width == 640i32)) && ((*mon).height == 480i32)),
        "Artistic montage builds cleanly"
    );
    ximg_free(mon);
    let sample_json: *mut i8 = b"{\x22tag_name\x22:\x22v2.3.4\x22,\x22name\x22:\x22xImage 2.3.4\x22,\x22body\x22:\x22Windows release\x22,\x22html_url\x22:\x22https://github.com/bommerts/xImage/releases/tag/v2.3.4\x22,\x22assets\x22:[{\x22name\x22:\x22xImage-2.3.4-macos-universal.dmg\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-macos-universal.dmg\x22},{\x22name\x22:\x22xImage-2.3.4-x86_64.AppImage\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-x86_64.AppImage\x22},{\x22name\x22:\x22xImage-ARM64-2.3.4-win.zip\x22,\x22size\x22:3,\x22uploader\x22:{\x22login\x22:\x22test\x22},\x22digest\x22:\x22sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-ARM64-2.3.4-win.zip\x22},{\x22name\x22:\x22xImage-Portable-2.3.4-win-x64.zip\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Portable-2.3.4-win-x64.zip\x22},{\x22name\x22:\x22xImage-2.3.4-win-x64.zip\x22,\x22size\x22:3,\x22uploader\x22:{\x22login\x22:\x22test\x22},\x22digest\x22:\x22sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-win-x64.zip\x22},{\x22name\x22:\x22xImage-Setup-2.3.4-arm64.exe\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4-arm64.exe\x22},{\x22name\x22:\x22xImage-Setup-2.3.4.exe\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4.exe\x22},{\x22name\x22:\x22ximage-2.3.4-1.x86_64.rpm\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage-2.3.4-1.x86_64.rpm\x22},{\x22name\x22:\x22ximage_2.3.4_amd64.deb\x22,\x22browser_download_url\x22:\x22https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage_2.3.4_amd64.deb\x22}]}\x00".as_ptr() as *mut i8;
    let mut rel: XUpdateRelease = unsafe { std::mem::zeroed::<XUpdateRelease>() };
    check!(
        xupdate_parse_release_json(
            sample_json,
            1i32,
            0i32,
            0i32,
            std::ptr::addr_of_mut!(rel),
            false
        ),
        "Parse GitHub release JSON"
    );
    check!(
        ((((((rel.update_available) as i32) != 0) && (rel.major == 2i32)) && (rel.minor == 3i32))
            && (rel.patch == 4i32)),
        "Detect newer SemVer"
    );
    check!(
        (strcmp(
            std::ptr::addr_of_mut!(rel.asset_name) as *mut i8,
            if cfg!(target_arch = "aarch64") {
                c"xImage-ARM64-2.3.4-win.zip"
            } else {
                c"xImage-2.3.4-win-x64.zip"
            }
            .as_ptr()
            .cast_mut()
        ) == 0i32),
        "Updater prefers the native Windows ZIP over other packages"
    );
    let mut downloaded: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(downloaded) as *mut u16,
        260u64,
        (-1i32) as u64,
        (windows_sys::w!("%s\\download.zip") as *mut u16),
        std::ptr::addr_of_mut!(dir) as *mut u16,
    );
    let asset: *mut _iobuf = _wfopen(
        std::ptr::addr_of_mut!(downloaded) as *mut u16,
        (windows_sys::w!("wb") as *mut u16),
    );
    if !(asset).is_null() {
        fputs(b"abc\x00".as_ptr() as *mut i8, asset);
        fclose(asset);
    }
    check!(
        ((rel.asset_size == 3i64)
            && (((xupdate_verify_file(
                std::ptr::addr_of_mut!(downloaded) as *mut u16,
                std::ptr::addr_of_mut!(rel)
            )) as i32)
                != 0)),
        "Selected asset digest and length verify"
    );
    rel.asset_size += 1;
    check!(
        (!xupdate_verify_file(
            std::ptr::addr_of_mut!(downloaded) as *mut u16,
            std::ptr::addr_of_mut!(rel)
        )),
        "Truncated update is rejected"
    );
    rel.asset_size -= 1;
    rel.sha256[0] = 48i8;
    check!(
        (!xupdate_verify_file(
            std::ptr::addr_of_mut!(downloaded) as *mut u16,
            std::ptr::addr_of_mut!(rel)
        )),
        "Wrong update digest is rejected"
    );
    rel.sha256[0] = 0i8;
    check!(
        (!xupdate_verify_file(
            std::ptr::addr_of_mut!(downloaded) as *mut u16,
            std::ptr::addr_of_mut!(rel)
        )),
        "Missing update digest is rejected"
    );
    check!(
        xupdate_parse_release_json(
            sample_json,
            1i32,
            0i32,
            0i32,
            std::ptr::addr_of_mut!(rel),
            true
        ),
        "Installed updater parses release"
    );
    check!(
        (!(strcmp(
            std::ptr::addr_of_mut!(rel.asset_name) as *mut i8,
            if cfg!(target_arch = "aarch64") {
                c"xImage-Setup-2.3.4-arm64.exe"
            } else {
                c"xImage-Setup-2.3.4.exe"
            }
            .as_ptr()
            .cast_mut()
        ) != 0)),
        "Installed app selects the native installer"
    );
    check!(
        ((!(rel.sha256[0] != 0)) && (!(rel.asset_size != 0))),
        "Installer cannot inherit a different asset's digest or size"
    );
    {
        let mut pbuf: [u16; 260] = [
            34, 67, 58, 47, 85, 115, 101, 114, 115, 47, 84, 101, 115, 116, 85, 115, 101, 114, 47,
            79, 110, 101, 68, 114, 105, 118, 101, 32, 45, 32, 69, 120, 97, 109, 112, 108, 101, 32,
            67, 111, 109, 112, 97, 110, 121, 47, 80, 105, 99, 116, 117, 114, 101, 115, 47, 67, 97,
            109, 101, 114, 97, 32, 82, 111, 108, 108, 47, 50, 48, 50, 54, 47, 34, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0,
        ];
        check!(
            xsettings_normalize_path(
                std::ptr::addr_of_mut!(pbuf) as *mut u16,
                std::ptr::addr_of_mut!(pbuf) as *mut u16,
                260u64
            ),
            "In-place path normalization succeeds"
        );
        check!(
            (_wcsicmp(
                std::ptr::addr_of_mut!(pbuf) as *mut u16,
                (windows_sys::w!(
                    "C:\\Users\\TestUser\\OneDrive - Example Company\\Pictures\\Camera Roll\\2026"
                ) as *mut u16)
            ) == 0i32),
            "In-place normalized path preserves spaces, hyphens, and strips quotes/trailing slash"
        );
        let mut fbuf: [u16; 260] = [
            67, 58, 92, 85, 115, 101, 114, 115, 92, 84, 101, 115, 116, 85, 115, 101, 114, 92, 79,
            110, 101, 68, 114, 105, 118, 101, 32, 45, 32, 69, 120, 97, 109, 112, 108, 101, 32, 67,
            111, 109, 112, 97, 110, 121, 92, 80, 105, 99, 116, 117, 114, 101, 115, 92, 67, 97, 109,
            101, 114, 97, 32, 82, 111, 108, 108, 92, 50, 48, 50, 54, 92, 80, 88, 76, 95, 50, 48,
            50, 54, 49, 50, 48, 50, 95, 50, 49, 49, 57, 53, 51, 48, 53, 48, 46, 106, 112, 103, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
        ];
        let mut parent: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        check!(
            xsettings_get_parent_dir(
                std::ptr::addr_of_mut!(fbuf) as *mut u16,
                std::ptr::addr_of_mut!(parent) as *mut u16,
                260u64
            ),
            "Parent dir extraction succeeds for Explorer image path"
        );
        check!(
            (_wcsicmp(
                std::ptr::addr_of_mut!(parent) as *mut u16,
                (windows_sys::w!(
                    "C:\\Users\\TestUser\\OneDrive - Example Company\\Pictures\\Camera Roll\\2026"
                ) as *mut u16)
            ) == 0i32),
            "Parent dir matches containing folder of opened image"
        );
        check!(
            xsettings_get_parent_dir(
                std::ptr::addr_of_mut!(fbuf) as *mut u16,
                std::ptr::addr_of_mut!(fbuf) as *mut u16,
                260u64
            ),
            "In-place parent dir extraction succeeds"
        );
        check!(
            (_wcsicmp(
                std::ptr::addr_of_mut!(fbuf) as *mut u16,
                std::ptr::addr_of_mut!(parent) as *mut u16
            ) == 0i32),
            "In-place parent dir matches out-of-place result"
        );
        let mut root_file: [u16; 260] = [
            67, 58, 92, 112, 104, 111, 116, 111, 46, 106, 112, 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
            0, 0, 0, 0, 0, 0,
        ];
        check!(
            ((((xsettings_get_parent_dir(
                std::ptr::addr_of_mut!(root_file) as *mut u16,
                std::ptr::addr_of_mut!(root_file) as *mut u16,
                260u64
            )) as i32)
                != 0)
                && (_wcsicmp(
                    std::ptr::addr_of_mut!(root_file) as *mut u16,
                    (windows_sys::w!("C:\\") as *mut u16)
                ) == 0i32)),
            "Drive root file resolves to drive root folder"
        );
    }
    check!(
        (!xupdate_should_check(false, 24i32, 0i64, 1000000i64, true)),
        "Auto-update disabled skips check"
    );
    check!(
        xupdate_should_check(true, 0i32, 1000000i64, 1000001i64, true),
        "Every Launch checks on startup"
    );
    check!(
        (!xupdate_should_check(true, 0i32, 1000000i64, 1005000i64, false)),
        "Every Launch does not re-check on timer"
    );
    check!(
        xupdate_should_check(true, 24i32, 0i64, 1000000i64, false),
        "Never checked triggers immediately"
    );
    check!(
        (!xupdate_should_check(
            true,
            24i32,
            1000000i64,
            (1000000i32 + (23i32 * 3600i32)) as i64,
            true
        )),
        "Interval not elapsed skips check"
    );
    check!(
        xupdate_should_check(
            true,
            24i32,
            1000000i64,
            (1000000i32 + (24i32 * 3600i32)) as i64,
            false
        ),
        "Interval elapsed triggers check"
    );
    check!(
        xupdate_should_check(true, 168i32, 1000000i64, 999000i64, false),
        "Backward clock jump triggers check"
    );
    let mut script: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    check!(
        xupdate_create_apply_script(99999u32, std::ptr::addr_of_mut!(script) as *mut u16, 260u64),
        "Generate self-update apply script"
    );
    DeleteFileW(std::ptr::addr_of_mut!(script) as *mut u16);
    let mut reg_sandbox: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        128u64,
        (-1i32) as u64,
        (windows_sys::w!("Software\\xImage_TestSandbox_%u") as *mut u16),
        GetTickCount(),
    );
    check!(
        xsettings_register_file_assocs(
            (windows_sys::w!("C:\\Program Files\\xImage\\xImage.exe") as *mut u16),
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16
        ),
        "Register Windows file associations in sandbox"
    );
    {
        let mut kbuf: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
        let mut vbuf: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
        let mut vsz: u32 = 1024u32;
        let mut vtype: u32 = 0u32;
        let mut hk: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
        _snwprintf_s(
            std::ptr::addr_of_mut!(kbuf) as *mut u16,
            256u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\Classes\\.jpg\\OpenWithProgids") as *mut u16),
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        );
        check!(
            ((RegOpenKeyExW(
                ((2147483649u32 as i32) as u64) as *mut HKEY__,
                std::ptr::addr_of_mut!(kbuf) as *mut u16,
                0u32,
                ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
                std::ptr::addr_of_mut!(hk)
            ) == 0i32)
                && (RegQueryValueExW(
                    hk,
                    (windows_sys::w!("xImage.Image") as *mut u16),
                    std::ptr::null_mut::<u32>(),
                    std::ptr::addr_of_mut!(vtype),
                    std::ptr::null_mut::<u8>(),
                    std::ptr::null_mut::<u32>()
                ) == 0i32)),
            ".jpg OpenWithProgids contains xImage.Image"
        );
        if !(hk).is_null() {
            RegCloseKey(hk);
            hk = std::ptr::null_mut::<HKEY__>();
        }
        _snwprintf_s(
            std::ptr::addr_of_mut!(kbuf) as *mut u16,
            256u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\RegisteredApplications") as *mut u16),
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        );
        check!(
            (((RegOpenKeyExW(
                ((2147483649u32 as i32) as u64) as *mut HKEY__,
                std::ptr::addr_of_mut!(kbuf) as *mut u16,
                0u32,
                ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
                std::ptr::addr_of_mut!(hk)
            ) == 0i32)
                && (RegQueryValueExW(
                    hk,
                    (windows_sys::w!("xImage") as *mut u16),
                    std::ptr::null_mut::<u32>(),
                    std::ptr::addr_of_mut!(vtype),
                    (std::ptr::addr_of_mut!(vbuf) as *mut u16) as *mut u8,
                    std::ptr::addr_of_mut!(vsz)
                ) == 0i32))
                && (wcsstr(
                    std::ptr::addr_of_mut!(vbuf) as *mut u16,
                    (windows_sys::w!("xImage\\Capabilities") as *mut u16)
                ) != std::ptr::null_mut::<u16>())),
            "RegisteredApplications points to xImage Capabilities"
        );
        if !(hk).is_null() {
            RegCloseKey(hk);
            hk = std::ptr::null_mut::<HKEY__>();
        }
        _snwprintf_s(
            std::ptr::addr_of_mut!(kbuf) as *mut u16,
            256u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\Classes\\xImage.Image\\shell\\open\\command") as *mut u16),
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        );
        vsz = 1024u32;
        vbuf[0] = 0u16;
        check!(
            ((((RegOpenKeyExW(
                ((2147483649u32 as i32) as u64) as *mut HKEY__,
                std::ptr::addr_of_mut!(kbuf) as *mut u16,
                0u32,
                ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
                std::ptr::addr_of_mut!(hk)
            ) == 0i32)
                && (RegQueryValueExW(
                    hk,
                    std::ptr::null_mut::<u16>(),
                    std::ptr::null_mut::<u32>(),
                    std::ptr::addr_of_mut!(vtype),
                    (std::ptr::addr_of_mut!(vbuf) as *mut u16) as *mut u8,
                    std::ptr::addr_of_mut!(vsz)
                ) == 0i32))
                && (wcsstr(
                    std::ptr::addr_of_mut!(vbuf) as *mut u16,
                    (windows_sys::w!("xImage.exe") as *mut u16)
                ) != std::ptr::null_mut::<u16>()))
                && (wcsstr(
                    std::ptr::addr_of_mut!(vbuf) as *mut u16,
                    (windows_sys::w!("%1") as *mut u16)
                ) != std::ptr::null_mut::<u16>())),
            "ProgID open command includes exe path and %1"
        );
        if !(hk).is_null() {
            RegCloseKey(hk);
            hk = std::ptr::null_mut::<HKEY__>();
        }
        xsettings_unregister_file_assocs(std::ptr::addr_of_mut!(reg_sandbox) as *mut u16);
        _snwprintf_s(
            std::ptr::addr_of_mut!(kbuf) as *mut u16,
            256u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\Classes\\xImage.Image") as *mut u16),
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        );
        check!(
            (RegOpenKeyExW(
                ((2147483649u32 as i32) as u64) as *mut HKEY__,
                std::ptr::addr_of_mut!(kbuf) as *mut u16,
                0u32,
                ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
                std::ptr::addr_of_mut!(hk)
            ) != 0i32),
            "Unregister removes xImage.Image ProgID"
        );
        if !(hk).is_null() {
            RegCloseKey(hk);
            hk = std::ptr::null_mut::<HKEY__>();
        }
        RegDeleteTreeW(
            ((2147483649u32 as i32) as u64) as *mut HKEY__,
            std::ptr::addr_of_mut!(reg_sandbox) as *mut u16,
        );
    }
    {
        let mut png_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut bmp_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut port_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(png_p) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\dim_test.png") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        _snwprintf_s(
            std::ptr::addr_of_mut!(bmp_p) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\dim_test.bmp") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        _snwprintf_s(
            std::ptr::addr_of_mut!(port_p) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\portrait_test.jpg") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        let land: *mut XImage = make_pattern(320i32, 180i32);
        let port: *mut XImage = make_pattern(180i32, 320i32);
        check!(
            ximg_save(land, std::ptr::addr_of_mut!(png_p) as *mut u16, 90i32),
            "Save PNG for dimension & thumbnail tests"
        );
        check!(
            ximg_save(land, std::ptr::addr_of_mut!(bmp_p) as *mut u16, 90i32),
            "Save BMP for dimension tests"
        );
        check!(
            ximg_save(port, std::ptr::addr_of_mut!(port_p) as *mut u16, 90i32),
            "Save portrait JPEG for thumbnail tests"
        );
        let mut dw: i32 = 0i32;
        let mut dh: i32 = 0i32;
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(jpg_p) as *mut u16,
                std::ptr::addr_of_mut!(dw),
                std::ptr::addr_of_mut!(dh)
            )) as i32)
                != 0)
                && (dw == 100i32))
                && (dh == 80i32)),
            "Fast JPEG header dimensions"
        );
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(png_p) as *mut u16,
                std::ptr::addr_of_mut!(dw),
                std::ptr::addr_of_mut!(dh)
            )) as i32)
                != 0)
                && (dw == 320i32))
                && (dh == 180i32)),
            "Fast PNG header dimensions"
        );
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(bmp_p) as *mut u16,
                std::ptr::addr_of_mut!(dw),
                std::ptr::addr_of_mut!(dh)
            )) as i32)
                != 0)
                && (dw == 320i32))
                && (dh == 180i32)),
            "Fast BMP header dimensions"
        );
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(tga_p) as *mut u16,
                std::ptr::addr_of_mut!(dw),
                std::ptr::addr_of_mut!(dh)
            )) as i32)
                != 0)
                && (dw == 100i32))
                && (dh == 80i32)),
            "Fast TGA header dimensions"
        );
        let mut cdir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(cdir) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\tcache_test") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        xthumb_cache_set_limits((128u64 * 1024u64) * 1024u64, 16000i32);
        xthumb_cache_init(std::ptr::addr_of_mut!(cdir) as *mut u16);
        let mut ow: i32 = 0i32;
        let mut oh: i32 = 0i32;
        let th_land: *mut XImage = ximg_generate_thumbnail_ex(
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<u8>(),
            0u64,
            std::ptr::null_mut::<c_void>(),
            std::ptr::addr_of_mut!(png_p) as *mut u16,
            0i64,
            0u64,
            160i32,
            146i32,
            std::ptr::addr_of_mut!(ow),
            std::ptr::addr_of_mut!(oh),
        );
        check!(
            (((((th_land != std::ptr::null_mut::<XImage>()) && (ow == 320i32)) && (oh == 180i32))
                && ((*th_land).width == 160i32))
                && ((*th_land).height == 90i32)),
            "Landscape thumbnail fits 160x146 box with exact aspect ratio"
        );
        ximg_free(th_land);
        ow = 0i32;
        oh = 0i32;
        let th_port: *mut XImage = ximg_generate_thumbnail_ex(
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<u8>(),
            0u64,
            std::ptr::null_mut::<c_void>(),
            std::ptr::addr_of_mut!(port_p) as *mut u16,
            0i64,
            0u64,
            160i32,
            146i32,
            std::ptr::addr_of_mut!(ow),
            std::ptr::addr_of_mut!(oh),
        );
        check!(
            (((((th_port != std::ptr::null_mut::<XImage>()) && (ow == 180i32)) && (oh == 320i32))
                && ((*th_port).width <= 160i32))
                && ((*th_port).height == 146i32)),
            "Portrait thumbnail fits 160x146 box for 1:1 blit"
        );
        ximg_free(th_port);
        xthumb_cache_shutdown();
        xthumb_cache_init(std::ptr::addr_of_mut!(cdir) as *mut u16);
        let mut entries: i32 = 0i32;
        let mut cbytes: u64 = 0u64;
        xthumb_cache_stats(
            std::ptr::addr_of_mut!(entries),
            std::ptr::addr_of_mut!(cbytes),
        );
        check!(
            ((entries >= 2i32) && (cbytes > 0u64)),
            "Disk thumbnail cache persists entries across restart"
        );
        ow = 0i32;
        oh = 0i32;
        let th_cached: *mut XImage = ximg_generate_thumbnail_ex(
            std::ptr::null_mut::<c_void>(),
            std::ptr::null_mut::<u8>(),
            0u64,
            std::ptr::null_mut::<c_void>(),
            std::ptr::addr_of_mut!(port_p) as *mut u16,
            0i64,
            0u64,
            160i32,
            146i32,
            std::ptr::addr_of_mut!(ow),
            std::ptr::addr_of_mut!(oh),
        );
        check!(
            ((((th_cached != std::ptr::null_mut::<XImage>()) && (ow == 180i32)) && (oh == 320i32))
                && ((*th_cached).height == 146i32)),
            "Cached thumbnail reload returns exact dimensions and pixels"
        );
        ximg_free(th_cached);
        xthumb_cache_clear();
        xthumb_cache_set_limits(32768u64, 12i32);
        let mut dummy_blob: [u8; 4096] = unsafe { std::mem::zeroed::<[u8; 4096]>() };
        memset(
            (std::ptr::addr_of_mut!(dummy_blob) as *mut u8) as *mut c_void,
            90i32,
            4096u64 as usize,
        );
        {
            let mut i: i32 = 0i32;
            while i < 20i32 {
                {
                    let mut fake_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
                    _snwprintf_s(
                        std::ptr::addr_of_mut!(fake_path) as *mut u16,
                        260u64,
                        (-1i32) as u64,
                        (windows_sys::w!("C:\\photos\\img_%03d.jpg") as *mut u16),
                        i,
                    );
                    xthumb_cache_store(
                        std::ptr::addr_of_mut!(fake_path) as *mut u16,
                        (10000i32 + i) as i64,
                        50000u64 + (i as u64),
                        std::ptr::addr_of_mut!(dummy_blob) as *mut u8,
                        4096u32,
                        4000i32,
                        3000i32,
                        0u16,
                        256u16,
                        std::ptr::null_mut::<c_void>(),
                    );
                }
                i += 1;
            }
        }
        xthumb_cache_stats(
            std::ptr::addr_of_mut!(entries),
            std::ptr::addr_of_mut!(cbytes),
        );
        check!(
            ((entries <= 12i32) && (cbytes <= 32768u64)),
            "Bounded cache enforces max entries and byte cap"
        );
        let mut dat_file: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(dat_file) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\xthumbs_v1.dat") as *mut u16),
            std::ptr::addr_of_mut!(cdir) as *mut u16,
        );
        let mut fad: _WIN32_FILE_ATTRIBUTE_DATA =
            unsafe { std::mem::zeroed::<_WIN32_FILE_ATTRIBUTE_DATA>() };
        let got_dat: bool = GetFileAttributesExW(
            std::ptr::addr_of_mut!(dat_file) as *mut u16,
            GetFileExInfoStandard,
            (std::ptr::addr_of_mut!(fad)) as *mut c_void,
        ) != 0i32;
        let disk_sz: u64 = if (got_dat as i32) != 0 {
            (((fad.nFileSizeHigh) as u64) << 32i32) | ((fad.nFileSizeLow) as u64)
        } else {
            0u64
        };
        check!(
            (((got_dat as i32) != 0) && (disk_sz <= 32768u64)),
            "Disk cache compaction reclaims real file bytes on disk"
        );
        let mut hit_blob: *mut u8 = std::ptr::null_mut::<u8>();
        let mut hit_sz: u32 = 0u32;
        let mut how: i32 = 0i32;
        let mut hoh: i32 = 0i32;
        let mut hfl: u16 = 0u16;
        check!(
            (!xthumb_cache_lookup(
                (windows_sys::w!("C:\\photos\\img_019.jpg") as *mut u16),
                99999i64,
                50019u64,
                std::ptr::addr_of_mut!(hit_blob),
                std::ptr::addr_of_mut!(hit_sz),
                std::ptr::addr_of_mut!(how),
                std::ptr::addr_of_mut!(hoh),
                std::ptr::addr_of_mut!(hfl),
                std::ptr::null_mut::<c_void>()
            )),
            "Cache invalidates when file size changes"
        );
        check!(
            (((((((xthumb_cache_lookup(
                (windows_sys::w!("C:\\photos\\img_019.jpg") as *mut u16),
                10019i64,
                50019u64,
                std::ptr::addr_of_mut!(hit_blob),
                std::ptr::addr_of_mut!(hit_sz),
                std::ptr::addr_of_mut!(how),
                std::ptr::addr_of_mut!(hoh),
                std::ptr::addr_of_mut!(hfl),
                std::ptr::null_mut::<c_void>()
            )) as i32)
                != 0)
                && (hit_blob != std::ptr::null_mut::<u8>()))
                && ((hit_sz as u64) == 4096u64))
                && (how == 4000i32))
                && (hoh == 3000i32)),
            "Cache hits for newest un-evicted entry with matching size and mtime"
        );
        free((hit_blob) as *mut c_void);
        xthumb_cache_clear();
        xthumb_cache_stats(
            std::ptr::addr_of_mut!(entries),
            std::ptr::addr_of_mut!(cbytes),
        );
        check!(
            ((entries == 0i32) && (cbytes == 0u64)),
            "Clear cache removes all entries and resets bytes"
        );
        xthumb_cache_shutdown();
        let asym: *mut XImage = ximg_create(4i32, 2i32);
        (*asym).bytes_mut()[(0i32) as usize] = 11u8;
        (*asym).bytes_mut()[(1i32) as usize] = 22u8;
        (*asym).bytes_mut()[(2i32) as usize] = 33u8;
        (*asym).bytes_mut()[(3i32) as usize] = 255u8;
        let rot1: *mut XImage = xedit_rotate90(asym, 1i32);
        check!(
            (((((rot1 != std::ptr::null_mut::<XImage>()) && ((*rot1).width == 2i32))
                && ((*rot1).height == 4i32))
                && (((*rot1).bytes_mut()[((1i32 * 4i32) + 0i32) as usize] as i32) == 11i32))
                && (((*rot1).bytes_mut()[((1i32 * 4i32) + 2i32) as usize] as i32) == 33i32)),
            "Tiled rotate90 CW preserves exact pixel placement"
        );
        let rot3: *mut XImage = xedit_rotate90(rot1, 3i32);
        check!(
            (((((rot3 != std::ptr::null_mut::<XImage>()) && ((*rot3).width == 4i32))
                && ((*rot3).height == 2i32))
                && (((*rot3).bytes_mut()[(0i32) as usize] as i32) == 11i32))
                && (((*rot3).bytes_mut()[(2i32) as usize] as i32) == 33i32)),
            "Tiled rotate90 CCW restores exact pixel placement"
        );
        ximg_free(rot3);
        ximg_free(rot1);
        ximg_free(asym);
        ximg_free(land);
        ximg_free(port);
    }
    {
        check!(
            ximg_is_supported_file((windows_sys::w!("C:\\art\\design.psd") as *mut u16)),
            ".psd is recognized as supported"
        );
        check!(
            ximg_is_supported_file((windows_sys::w!("C:\\art\\poster.psb") as *mut u16)),
            ".psb is recognized as supported"
        );
        let mut psd_rgb: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_rgb) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_rgb.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_rgb) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 2u32, 2u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            let mut r: [u8; 4] = [255u8, 0u8, 0u8, 200u8];
            let mut g: [u8; 4] = [0u8, 255u8, 0u8, 150u8];
            let mut b: [u8; 4] = [0u8, 0u8, 255u8, 100u8];
            fwrite(
                (std::ptr::addr_of_mut!(r) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(g) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fclose(f);
        }
        let mut pw: i32 = 0i32;
        let mut ph: i32 = 0i32;
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(psd_rgb) as *mut u16,
                std::ptr::addr_of_mut!(pw),
                std::ptr::addr_of_mut!(ph)
            )) as i32)
                != 0)
                && (pw == 2i32))
                && (ph == 2i32)),
            "Fast PSD header dimensions"
        );
        let im_rgb: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_rgb) as *mut u16, 0i32, false);
        check!(
            ((((((((((((((((im_rgb != std::ptr::null_mut::<XImage>())
                && ((*im_rgb).width == 2i32))
                && ((*im_rgb).height == 2i32))
                && (((*im_rgb).bytes_mut()[(0i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(1i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(2i32) as usize] as i32) == 255i32))
                && (((*im_rgb).bytes_mut()[(3i32) as usize] as i32) == 255i32))
                && (((*im_rgb).bytes_mut()[(4i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(5i32) as usize] as i32) == 255i32))
                && (((*im_rgb).bytes_mut()[(6i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(8i32) as usize] as i32) == 255i32))
                && (((*im_rgb).bytes_mut()[(9i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(10i32) as usize] as i32) == 0i32))
                && (((*im_rgb).bytes_mut()[(12i32) as usize] as i32) == 100i32))
                && (((*im_rgb).bytes_mut()[(13i32) as usize] as i32) == 150i32))
                && (((*im_rgb).bytes_mut()[(14i32) as usize] as i32) == 200i32)),
            "8-bit RGB Raw PSD decodes exact BGRA pixels"
        );
        check!(
            (!ximg_save(im_rgb, std::ptr::addr_of_mut!(psd_rgb) as *mut u16, 90i32)),
            "ximg_save refuses to overwrite PSD with flat PNG"
        );
        ximg_free(im_rgb);
        let mut psd_rle: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_rle) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_rle_alpha.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_rle) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 4u16, 4u32, 2u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 6u32);
            wr_be32(f, 2u32);
            wr_be16(f, ((-1i32) as i16) as u16);
            wr_be16(f, 1u16);
            {
                let mut i: i32 = 0i32;
                while i < 8i32 {
                    {
                        wr_be16(f, 2u16);
                    }
                    i += 1;
                }
            }
            let rle_vals: [u8; 8] = [10u8, 20u8, 30u8, 40u8, 50u8, 60u8, 128u8, 255u8];
            {
                let mut i: i32 = 0i32;
                while i < 8i32 {
                    {
                        let mut run: [u8; 2] = [(((-3i32) as i8) as u8), rle_vals[i as usize]];
                        fwrite(
                            (std::ptr::addr_of_mut!(run) as *mut u8) as *mut c_void,
                            1u64,
                            2u64,
                            f,
                        );
                    }
                    i += 1;
                }
            }
            fclose(f);
        }
        let im_rle: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_rle) as *mut u16, 0i32, false);
        check!(
            (((((((((((im_rle != std::ptr::null_mut::<XImage>())
                && ((*im_rle).width == 4i32))
                && ((*im_rle).height == 2i32))
                && (((*im_rle).bytes_mut()[(2i32) as usize] as i32) == 10i32))
                && (((*im_rle).bytes_mut()[(1i32) as usize] as i32) == 30i32))
                && (((*im_rle).bytes_mut()[(0i32) as usize] as i32) == 50i32))
                && (((*im_rle).bytes_mut()[(3i32) as usize] as i32) == 128i32))
                && (((*im_rle).bytes_mut()[((4i32 * 4i32) + 2i32) as usize] as i32) == 20i32))
                && (((*im_rle).bytes_mut()[((4i32 * 4i32) + 1i32) as usize] as i32) == 40i32))
                && (((*im_rle).bytes_mut()[((4i32 * 4i32) + 0i32) as usize] as i32) == 60i32))
                && (((*im_rle).bytes_mut()[((4i32 * 4i32) + 3i32) as usize] as i32) == 255i32)),
            "8-bit RGBA RLE PSD with negative layer_count preserves merged alpha"
        );
        ximg_free(im_rle);
        let mut psd_extra: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_extra) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_user_alpha.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_extra) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 4u16, 2u32, 1u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 6u32);
            wr_be32(f, 2u32);
            wr_be16(f, 1u16);
            wr_be16(f, 0u16);
            let mut data: [u8; 8] = [80u8, 90u8, 100u8, 110u8, 120u8, 130u8, 0u8, 0u8];
            fwrite(
                (std::ptr::addr_of_mut!(data) as *mut u8) as *mut c_void,
                1u64,
                8u64,
                f,
            );
            fclose(f);
        }
        let im_extra: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_extra) as *mut u16, 0i32, false);
        check!(
            (((((im_extra != std::ptr::null_mut::<XImage>())
                && (((*im_extra).bytes_mut()[(2i32) as usize] as i32) == 80i32))
                && (((*im_extra).bytes_mut()[(1i32) as usize] as i32) == 100i32))
                && (((*im_extra).bytes_mut()[(0i32) as usize] as i32) == 120i32))
                && (((*im_extra).bytes_mut()[(3i32) as usize] as i32) == 255i32)),
            "Positive layer_count treats extra channel as non-transparency (alpha stays 255)"
        );
        ximg_free(im_extra);
        let mut psd_16: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_16) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_16bit.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_16) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 2u32, 1u32, 16u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            wr_be16(f, 65535u16);
            wr_be16(f, 0u16);
            wr_be16(f, 32768u16);
            wr_be16(f, 65535u16);
            wr_be16(f, 0u16);
            wr_be16(f, 32768u16);
            fclose(f);
        }
        let im_16: *mut XImage = ximg_load(std::ptr::addr_of_mut!(psd_16) as *mut u16, 0i32, false);
        check!(
            (((((((im_16 != std::ptr::null_mut::<XImage>())
                && (((*im_16).bytes_mut()[(2i32) as usize] as i32) == 255i32))
                && (((*im_16).bytes_mut()[(1i32) as usize] as i32) == 128i32))
                && (((*im_16).bytes_mut()[(0i32) as usize] as i32) == 0i32))
                && (((*im_16).bytes_mut()[(6i32) as usize] as i32) == 0i32))
                && (((*im_16).bytes_mut()[(5i32) as usize] as i32) == 255i32))
                && (((*im_16).bytes_mut()[(4i32) as usize] as i32) == 128i32)),
            "16-bit RGB PSD converts big-endian 16-bit channels cleanly"
        );
        ximg_free(im_16);
        let mut psd_32: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_32) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_32bit_zip_pred.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_32) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 2u32, 1u32, 32u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 3u16);
            let mut vals: [[f32; 2]; 3] =
                [[1.0f32, 0.0f32], [0.0f32, 1.0f32], [0.214041f32, 0.0f32]];
            let mut raw: [u8; 24] = unsafe { std::mem::zeroed::<[u8; 24]>() };
            {
                let mut c: i32 = 0i32;
                while c < 3i32 {
                    {
                        let mut be: [u8; 8] = unsafe { std::mem::zeroed::<[u8; 8]>() };
                        {
                            let mut x: i32 = 0i32;
                            while x < 2i32 {
                                {
                                    let mut bits: u32 = 0u32;
                                    memcpy(
                                        (std::ptr::addr_of_mut!(bits)) as *mut c_void,
                                        (std::ptr::addr_of_mut!(vals[c as usize][(x) as usize]))
                                            as *mut c_void,
                                        4u64 as usize,
                                    );
                                    be[((x * 4i32) + 0i32) as usize] = (bits >> 24i32) as u8;
                                    be[((x * 4i32) + 1i32) as usize] = (bits >> 16i32) as u8;
                                    be[((x * 4i32) + 2i32) as usize] = (bits >> 8i32) as u8;
                                    be[((x * 4i32) + 3i32) as usize] = (bits & 255u32) as u8;
                                }
                                x += 1;
                            }
                        }
                        let planes: [u8; 8] =
                            [be[0], be[4], be[1], be[5], be[2], be[6], be[3], be[7]];
                        raw[((c * 8i32) + 0i32) as usize] = planes[0];
                        {
                            let mut i: i32 = 1i32;
                            while i < 8i32 {
                                {
                                    raw[((c * 8i32) + i) as usize] = (((planes[i as usize]) as i32)
                                        - ((planes[(i - 1i32) as usize]) as i32))
                                        as u8;
                                }
                                i += 1;
                            }
                        }
                    }
                    c += 1;
                }
            }
            wr_zlib_stored(f, std::ptr::addr_of_mut!(raw) as *mut u8, 24u64);
            fclose(f);
        }
        let im_32: *mut XImage = ximg_load(std::ptr::addr_of_mut!(psd_32) as *mut u16, 0i32, false);
        check!(
            ((((((((im_32 != std::ptr::null_mut::<XImage>())
                && (((*im_32).bytes_mut()[(2i32) as usize] as i32) == 255i32))
                && (((*im_32).bytes_mut()[(1i32) as usize] as i32) == 0i32))
                && (((*im_32).bytes_mut()[(0i32) as usize] as i32) >= 125i32))
                && (((*im_32).bytes_mut()[(0i32) as usize] as i32) <= 130i32))
                && (((*im_32).bytes_mut()[(6i32) as usize] as i32) == 0i32))
                && (((*im_32).bytes_mut()[(5i32) as usize] as i32) == 255i32))
                && (((*im_32).bytes_mut()[(4i32) as usize] as i32) == 0i32)),
            "32-bit float HDR RGB PSD with ZIP+prediction decodes & gamma-maps cleanly"
        );
        ximg_free(im_32);
        let mut psd_cmyk: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_cmyk) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_cmyk.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_cmyk) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 4u16, 4u32, 1u32, 8u16, 4u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            let mut c_ch: [u8; 4] = [255u8, 255u8, 0u8, 255u8];
            let mut m_ch: [u8; 4] = [255u8, 255u8, 255u8, 0u8];
            let mut y_ch: [u8; 4] = [255u8, 255u8, 255u8, 0u8];
            let mut k_ch: [u8; 4] = [255u8, 0u8, 255u8, 255u8];
            fwrite(
                (std::ptr::addr_of_mut!(c_ch) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(m_ch) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(y_ch) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(k_ch) as *mut u8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            fclose(f);
        }
        let im_cmyk: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_cmyk) as *mut u16, 0i32, false);
        check!(
            (((((((((((((im_cmyk != std::ptr::null_mut::<XImage>())
                && (((*im_cmyk).bytes_mut()[(0i32) as usize] as i32) == 255i32))
                && (((*im_cmyk).bytes_mut()[(1i32) as usize] as i32) == 255i32))
                && (((*im_cmyk).bytes_mut()[(2i32) as usize] as i32) == 255i32))
                && (((*im_cmyk).bytes_mut()[(4i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(5i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(6i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(8i32) as usize] as i32) == 255i32))
                && (((*im_cmyk).bytes_mut()[(9i32) as usize] as i32) == 255i32))
                && (((*im_cmyk).bytes_mut()[(10i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(12i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(13i32) as usize] as i32) == 0i32))
                && (((*im_cmyk).bytes_mut()[(14i32) as usize] as i32) == 255i32)),
            "8-bit CMYK PSD converts inverted CMYK channels to exact RGB"
        );
        ximg_free(im_cmyk);
        let mut psd_idx: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut psd_bmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut psd_lab: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_idx) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_idx.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_bmp) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_bmp.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_lab) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_lab.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_idx) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 1u16, 2u32, 1u32, 8u16, 2u16);
            wr_be32(f, 768u32);
            let mut pal: [u8; 768] = unsafe { std::mem::zeroed::<[u8; 768]>() };
            pal[1] = 10u8;
            pal[(256i32 + 1i32) as usize] = 20u8;
            pal[(512i32 + 1i32) as usize] = 30u8;
            pal[2] = 40u8;
            pal[(256i32 + 2i32) as usize] = 50u8;
            pal[(512i32 + 2i32) as usize] = 60u8;
            fwrite(
                (std::ptr::addr_of_mut!(pal) as *mut u8) as *mut c_void,
                1u64,
                768u64,
                f,
            );
            wr_be32(f, 14u32);
            fwrite(
                (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            wr_be16(f, 1047u16);
            wr_be16(f, 0u16);
            wr_be32(f, 2u32);
            wr_be16(f, 2u16);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            let mut idx_px: [u8; 2] = [1u8, 2u8];
            fwrite(
                (std::ptr::addr_of_mut!(idx_px) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fclose(f);
        }
        let im_idx: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_idx) as *mut u16, 0i32, false);
        check!(
            ((((((im_idx != std::ptr::null_mut::<XImage>())
                && (((*im_idx).bytes_mut()[(2i32) as usize] as i32) == 10i32))
                && (((*im_idx).bytes_mut()[(1i32) as usize] as i32) == 20i32))
                && (((*im_idx).bytes_mut()[(0i32) as usize] as i32) == 30i32))
                && (((*im_idx).bytes_mut()[(3i32) as usize] as i32) == 255i32))
                && (((*im_idx).bytes_mut()[(7i32) as usize] as i32) == 0i32)),
            "Indexed PSD decodes 768-byte palette and Resource 1047 transparency index"
        );
        ximg_free(im_idx);
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_bmp) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 1u16, 4u32, 1u32, 1u16, 0u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            let mut b1: u8 = 160u8;
            fwrite((std::ptr::addr_of_mut!(b1)) as *mut c_void, 1u64, 1u64, f);
            fclose(f);
        }
        let im_bmp: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_bmp) as *mut u16, 0i32, false);
        check!(
            (((((im_bmp != std::ptr::null_mut::<XImage>())
                && (((*im_bmp).bytes_mut()[(0i32) as usize] as i32) == 0i32))
                && (((*im_bmp).bytes_mut()[(4i32) as usize] as i32) == 255i32))
                && (((*im_bmp).bytes_mut()[(8i32) as usize] as i32) == 0i32))
                && (((*im_bmp).bytes_mut()[(12i32) as usize] as i32) == 255i32)),
            "1-bit Bitmap PSD unpacks MSB-first monochrome pixels"
        );
        ximg_free(im_bmp);
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_lab) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 2u32, 1u32, 8u16, 9u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 0u16);
            let mut lp: [u8; 2] = [255u8, 0u8];
            let mut ap: [u8; 2] = [128u8, 128u8];
            let mut bp: [u8; 2] = [128u8, 128u8];
            fwrite(
                (std::ptr::addr_of_mut!(lp) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(ap) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(bp) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fclose(f);
        }
        let im_lab: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_lab) as *mut u16, 0i32, false);
        check!(
            (((((((im_lab != std::ptr::null_mut::<XImage>())
                && (((*im_lab).bytes_mut()[(0i32) as usize] as i32) >= 253i32))
                && (((*im_lab).bytes_mut()[(1i32) as usize] as i32) >= 253i32))
                && (((*im_lab).bytes_mut()[(2i32) as usize] as i32) >= 253i32))
                && (((*im_lab).bytes_mut()[(4i32) as usize] as i32) == 0i32))
                && (((*im_lab).bytes_mut()[(5i32) as usize] as i32) == 0i32))
                && (((*im_lab).bytes_mut()[(6i32) as usize] as i32) == 0i32)),
            "8-bit CIE Lab PSD converts white and black accurately"
        );
        ximg_free(im_lab);
        let mut psb_p: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psb_p) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_big.psb") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psb_p) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 2u16, 1u16, 3u32, 1u32, 8u16, 1u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be64(f, 0u64);
            wr_be16(f, 1u16);
            wr_be32(f, 2u32);
            let mut run: [u8; 2] = [(((-2i32) as i8) as u8), 177u8];
            fwrite(
                (std::ptr::addr_of_mut!(run) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fclose(f);
        }
        check!(
            (((((ximg_get_dimensions(
                std::ptr::addr_of_mut!(psb_p) as *mut u16,
                std::ptr::addr_of_mut!(pw),
                std::ptr::addr_of_mut!(ph)
            )) as i32)
                != 0)
                && (pw == 3i32))
                && (ph == 1i32)),
            "Fast PSB header dimensions"
        );
        let im_psb: *mut XImage = ximg_load(std::ptr::addr_of_mut!(psb_p) as *mut u16, 0i32, false);
        check!(
            ((((im_psb != std::ptr::null_mut::<XImage>())
                && (((*im_psb).bytes_mut()[(0i32) as usize] as i32) == 177i32))
                && (((*im_psb).bytes_mut()[(1i32) as usize] as i32) == 177i32))
                && (((*im_psb).bytes_mut()[(2i32) as usize] as i32) == 177i32)),
            "PSB v2 with 64-bit lengths and 32-bit RLE row counts decodes cleanly"
        );
        ximg_free(im_psb);
        let mut psd_nocmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_nocmp) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_nocompat.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_nocmp) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 2u32, 2u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 18u32);
            fwrite(
                (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            wr_be16(f, 1057u16);
            wr_be16(f, 0u16);
            wr_be32(f, 5u32);
            wr_be32(f, 1u32);
            let mut hrmd: [u8; 2] = [0u8, 0u8];
            fwrite(
                (std::ptr::addr_of_mut!(hrmd) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            let li_len: u32 = ((2i32 + (2i32 * 64i32)) + (2i32 * 18i32)) as u32;
            wr_be32(f, 4u32 + li_len);
            wr_be32(f, li_len);
            wr_be16(f, 2u16);
            {
                let mut l: i32 = 0i32;
                while l < 2i32 {
                    {
                        wr_be32(f, 0u32);
                        wr_be32(f, 0u32);
                        wr_be32(f, 2u32);
                        wr_be32(f, 2u32);
                        wr_be16(f, 3u16);
                        {
                            let mut c: i32 = 0i32;
                            while c < 3i32 {
                                {
                                    wr_be16(f, c as u16);
                                    wr_be32(f, 6u32);
                                }
                                c += 1;
                            }
                        }
                        fwrite(
                            (b"8BIMnorm\x00".as_ptr() as *mut i8) as *mut c_void,
                            1u64,
                            8u64,
                            f,
                        );
                        let mut meta: [u8; 4] = [
                            255u8,
                            0u8,
                            ((if l == 1i32 { 2i32 } else { 0i32 }) as u8),
                            0u8,
                        ];
                        fwrite(
                            (std::ptr::addr_of_mut!(meta) as *mut u8) as *mut c_void,
                            1u64,
                            4u64,
                            f,
                        );
                        wr_be32(f, 12u32);
                        wr_be32(f, 0u32);
                        wr_be32(f, 0u32);
                        wr_be32(f, 0u32);
                    }
                    l += 1;
                }
            }
            let mut l0: [[u8; 4]; 3] = [
                [0u8, 0u8, 0u8, 0u8],
                [200u8, 200u8, 200u8, 200u8],
                [50u8, 50u8, 50u8, 50u8],
            ];
            {
                let mut c: i32 = 0i32;
                while c < 3i32 {
                    {
                        wr_be16(f, 0u16);
                        fwrite(
                            (std::ptr::addr_of_mut!(l0[c as usize]) as *mut u8) as *mut c_void,
                            1u64,
                            4u64,
                            f,
                        );
                    }
                    c += 1;
                }
            }
            let mut l1: [[u8; 4]; 3] = [
                [255u8, 255u8, 255u8, 255u8],
                [0u8, 0u8, 0u8, 0u8],
                [0u8, 0u8, 0u8, 0u8],
            ];
            {
                let mut c: i32 = 0i32;
                while c < 3i32 {
                    {
                        wr_be16(f, 0u16);
                        fwrite(
                            (std::ptr::addr_of_mut!(l1[c as usize]) as *mut u8) as *mut c_void,
                            1u64,
                            4u64,
                            f,
                        );
                    }
                    c += 1;
                }
            }
            wr_be16(f, 0u16);
            let mut white: [u8; 12] = unsafe { std::mem::zeroed::<[u8; 12]>() };
            memset(
                (std::ptr::addr_of_mut!(white) as *mut u8) as *mut c_void,
                255i32,
                12u64 as usize,
            );
            fwrite(
                (std::ptr::addr_of_mut!(white) as *mut u8) as *mut c_void,
                1u64,
                12u64,
                f,
            );
            fclose(f);
        }
        let im_nc: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_nocmp) as *mut u16, 0i32, false);
        check!(((((im_nc != std::ptr::null_mut::<XImage>()) && ((((*im_nc).bytes_mut()[(2i32) as usize]) as i32) == 0i32)) && ((((*im_nc).bytes_mut()[(1i32) as usize]) as i32) == 200i32)) && ((((*im_nc).bytes_mut()[(0i32) as usize]) as i32) == 50i32)),"Maximize Compatibility OFF PSD falls back to compositing visible layers and skips hidden layers");
        ximg_free(im_nc);
        let mut psd_thumb: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_thumb) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_thumb.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let tj: *mut XImage = make_pattern(160i32, 120i32);
            let mut jsz: u64 = 0u64;
            let jbytes: *mut u8 = ximg_encode_memory(
                tj,
                (windows_sys::w!(".jpg") as *mut u16),
                85i32,
                std::ptr::addr_of_mut!(jsz),
            );
            ximg_free(tj);
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_thumb) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 640u32, 480u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            let dlen: u32 = (28u64 + jsz) as u32;
            let dpad: u32 = dlen & 1u32;
            wr_be32(f, (12u32 + dlen) + dpad);
            fwrite(
                (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
                1u64,
                4u64,
                f,
            );
            wr_be16(f, 1036u16);
            wr_be16(f, 0u16);
            wr_be32(f, dlen);
            wr_be32(f, 1u32);
            wr_be32(f, 160u32);
            wr_be32(f, 120u32);
            wr_be32(f, (160i32 * 3i32) as u32);
            wr_be32(f, ((160i32 * 120i32) * 3i32) as u32);
            wr_be32(f, jsz as u32);
            wr_be16(f, 24u16);
            wr_be16(f, 1u16);
            fwrite((jbytes) as *mut c_void, 1u64, jsz, f);
            if dpad != 0 {
                fputc(0i32, f);
            }
            wr_be32(f, 0u32);
            fclose(f);
            free((jbytes) as *mut c_void);
        }
        let mut tow: i32 = 0i32;
        let mut toh: i32 = 0i32;
        let th_psd: *mut XImage = ximg_generate_thumbnail(
            std::ptr::addr_of_mut!(psd_thumb) as *mut u16,
            160i32,
            std::ptr::addr_of_mut!(tow),
            std::ptr::addr_of_mut!(toh),
        );
        check!(
            (((((th_psd != std::ptr::null_mut::<XImage>()) && (tow == 640i32))
                && (toh == 480i32))
                && ((*th_psd).width == 160i32))
                && ((*th_psd).height == 120i32)),
            "PSD fast thumbnail extraction uses embedded JPEG resource 1036"
        );
        ximg_free(th_psd);
        tow = 0i32;
        toh = 0i32;
        let th_raw: *mut XImage = ximg_generate_thumbnail(
            std::ptr::addr_of_mut!(psd_rgb) as *mut u16,
            160i32,
            std::ptr::addr_of_mut!(tow),
            std::ptr::addr_of_mut!(toh),
        );
        check!(
            (((((th_raw != std::ptr::null_mut::<XImage>()) && (tow == 2i32)) && (toh == 2i32))
                && ((*th_raw).width == 2i32))
                && ((*th_raw).height == 2i32)),
            "PSD without embedded thumbnail generates thumbnail from native decoder"
        );
        ximg_free(th_raw);
        let mut psd_zfix: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        let mut psd_zdyn: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_zfix) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_zip_fixed.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_zdyn) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_zip_dyn.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            static mut defl_fixed: [u8; 9] =
                [227u8, 18u8, 145u8, 211u8, 224u8, 162u8, 0u8, 3u8, 0u8];
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_zfix) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 1u16, 8u32, 8u32, 8u16, 1u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 2u16);
            let mut zhdr: [u8; 2] = [120u8, 156u8];
            fwrite(
                (std::ptr::addr_of_mut!(zhdr) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(defl_fixed) as *mut u8) as *mut c_void,
                1u64,
                9u64,
                f,
            );
            // Adler-32 of the decompressed test pixels.
            wr_be32(f, 0xc8400641);
            fclose(f);
        }
        let im_zfix: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_zfix) as *mut u16, 0i32, false);
        check!(
            ((((((((im_zfix != std::ptr::null_mut::<XImage>()) && ((*im_zfix).width == 8i32))
                && ((*im_zfix).height == 8i32))
                && (((*im_zfix).bytes_mut()[(0i32) as usize] as i32) == 10i32))
                && (((*im_zfix).bytes_mut()[(4i32) as usize] as i32) == 20i32))
                && (((*im_zfix).bytes_mut()[(8i32) as usize] as i32) == 30i32))
                && (((*im_zfix).bytes_mut()[(12i32) as usize] as i32) == 40i32))
                && (((*im_zfix).bytes_mut()[(63i32 * 4i32) as usize] as i32) == 40i32)),
            "Fixed-Huffman (btype=1) + LZ77 ZIP PSD inflates exact pixels"
        );
        ximg_free(im_zfix);
        {
            static mut defl_dyn: [u8; 337] = [
                29u8, 146u8, 9u8, 21u8, 68u8, 49u8, 8u8, 3u8, 43u8, 39u8, 114u8, 144u8, 131u8,
                28u8, 228u8, 32u8, 171u8, 51u8, 188u8, 189u8, 254u8, 22u8, 8u8, 57u8, 58u8, 239u8,
                117u8, 50u8, 157u8, 73u8, 58u8, 149u8, 126u8, 211u8, 245u8, 222u8, 12u8, 15u8,
                111u8, 57u8, 127u8, 233u8, 121u8, 61u8, 195u8, 33u8, 165u8, 71u8, 95u8, 51u8,
                210u8, 175u8, 172u8, 85u8, 232u8, 170u8, 55u8, 197u8, 204u8, 208u8, 208u8, 111u8,
                183u8, 138u8, 162u8, 229u8, 202u8, 50u8, 186u8, 27u8, 42u8, 229u8, 87u8, 186u8,
                119u8, 6u8, 128u8, 165u8, 99u8, 95u8, 196u8, 174u8, 183u8, 20u8, 50u8, 148u8,
                233u8, 228u8, 221u8, 13u8, 31u8, 42u8, 187u8, 204u8, 194u8, 201u8, 237u8, 5u8,
                232u8, 22u8, 195u8, 172u8, 200u8, 222u8, 182u8, 165u8, 181u8, 14u8, 143u8, 159u8,
                97u8, 19u8, 67u8, 194u8, 206u8, 14u8, 20u8, 118u8, 81u8, 229u8, 232u8, 88u8, 108u8,
                168u8, 222u8, 22u8, 123u8, 170u8, 160u8, 70u8, 135u8, 237u8, 0u8, 67u8, 132u8,
                85u8, 144u8, 129u8, 186u8, 5u8, 224u8, 95u8, 157u8, 9u8, 117u8, 84u8, 16u8, 203u8,
                89u8, 193u8, 225u8, 90u8, 34u8, 44u8, 84u8, 168u8, 14u8, 248u8, 114u8, 130u8,
                163u8, 154u8, 166u8, 182u8, 65u8, 187u8, 206u8, 173u8, 20u8, 134u8, 133u8, 51u8,
                136u8, 241u8, 65u8, 113u8, 0u8, 58u8, 225u8, 188u8, 240u8, 137u8, 61u8, 227u8,
                158u8, 115u8, 19u8, 127u8, 91u8, 226u8, 168u8, 132u8, 189u8, 214u8, 235u8, 154u8,
                29u8, 208u8, 116u8, 201u8, 2u8, 185u8, 90u8, 229u8, 142u8, 54u8, 20u8, 61u8, 189u8,
                237u8, 144u8, 17u8, 77u8, 63u8, 88u8, 186u8, 40u8, 6u8, 35u8, 118u8, 65u8, 1u8,
                115u8, 176u8, 76u8, 186u8, 102u8, 72u8, 185u8, 104u8, 82u8, 146u8, 241u8, 240u8,
                101u8, 46u8, 43u8, 79u8, 157u8, 32u8, 126u8, 212u8, 197u8, 145u8, 184u8, 22u8,
                53u8, 134u8, 3u8, 51u8, 106u8, 124u8, 80u8, 255u8, 80u8, 17u8, 161u8, 61u8, 109u8,
                147u8, 222u8, 92u8, 230u8, 232u8, 80u8, 161u8, 17u8, 184u8, 253u8, 228u8, 159u8,
                13u8, 186u8, 112u8, 107u8, 202u8, 4u8, 224u8, 172u8, 178u8, 246u8, 25u8, 78u8,
                241u8, 90u8, 17u8, 115u8, 95u8, 68u8, 12u8, 94u8, 56u8, 239u8, 82u8, 101u8, 11u8,
                118u8, 201u8, 72u8, 247u8, 13u8, 93u8, 227u8, 244u8, 135u8, 91u8, 37u8, 238u8,
                232u8, 24u8, 9u8, 223u8, 133u8, 229u8, 47u8, 224u8, 82u8, 224u8, 130u8, 209u8,
                112u8, 88u8, 134u8, 174u8, 112u8, 158u8, 33u8, 198u8, 220u8, 85u8, 177u8, 44u8,
                94u8, 228u8, 117u8, 38u8, 31u8,
            ];
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_zdyn) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            wr_psd_hdr(f, 1u16, 3u16, 16u32, 16u32, 8u16, 3u16);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be32(f, 0u32);
            wr_be16(f, 2u16);
            let mut zhdr: [u8; 2] = [120u8, 156u8];
            fwrite(
                (std::ptr::addr_of_mut!(zhdr) as *mut u8) as *mut c_void,
                1u64,
                2u64,
                f,
            );
            fwrite(
                (std::ptr::addr_of_mut!(defl_dyn) as *mut u8) as *mut c_void,
                1u64,
                337u64,
                f,
            );
            // Adler-32 of the decompressed test pixels.
            wr_be32(f, 0xd8c72620);
            fclose(f);
        }
        let im_zdyn: *mut XImage =
            ximg_load(std::ptr::addr_of_mut!(psd_zdyn) as *mut u16, 0i32, false);
        check!(
            (((((((((im_zdyn != std::ptr::null_mut::<XImage>())
                && ((*im_zdyn).width == 16i32))
                && ((*im_zdyn).height == 16i32))
                && (((*im_zdyn).bytes_mut()[(2i32) as usize] as i32) == 160i32))
                && (((*im_zdyn).bytes_mut()[(1i32) as usize] as i32) == 0i32))
                && (((*im_zdyn).bytes_mut()[(0i32) as usize] as i32) == 40i32))
                && (((*im_zdyn).bytes_mut()[((255i32 * 4i32) + 2i32) as usize] as i32)
                    == 200i32))
                && (((*im_zdyn).bytes_mut()[((255i32 * 4i32) + 1i32) as usize] as i32) == 80i32))
                && (((*im_zdyn).bytes_mut()[((255i32 * 4i32) + 0i32) as usize] as i32) == 40i32)),
            "Dynamic-Huffman (btype=2) + LZ77 ZIP PSD inflates exact pixels"
        );
        ximg_free(im_zdyn);
        let mut psd_bad: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(psd_bad) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s\\test_bad.psd") as *mut u16),
            std::ptr::addr_of_mut!(dir) as *mut u16,
        );
        {
            let f: *mut _iobuf = _wfopen(
                std::ptr::addr_of_mut!(psd_bad) as *mut u16,
                (windows_sys::w!("wb") as *mut u16),
            );
            fwrite(
                (b"8BPS\x00\x01\x00\x00\x00\x00\x00\x00\x00\x03\x00".as_ptr() as *mut i8)
                    as *mut c_void,
                1u64,
                14u64,
                f,
            );
            fclose(f);
        }
        check!(
            (!ximg_get_dimensions(
                std::ptr::addr_of_mut!(psd_bad) as *mut u16,
                std::ptr::addr_of_mut!(pw),
                std::ptr::addr_of_mut!(ph)
            )),
            "Truncated PSD dimensions fails safely"
        );
        check!(
            (ximg_load(std::ptr::addr_of_mut!(psd_bad) as *mut u16, 0i32, false)
                == std::ptr::null_mut::<XImage>()),
            "Truncated PSD load returns NULL safely"
        );
    }
    {
        check!(
            (!ximg_has_alpha(pat)),
            "Opaque image reports ximg_has_alpha == false"
        );
        let logo: *mut XImage = ximg_create(64i32, 32i32);
        check!(
            ximg_has_alpha(logo),
            "Transparent image reports ximg_has_alpha == true"
        );
        {
            let mut y: i32 = 8i32;
            while y < 24i32 {
                {
                    {
                        let mut x: i32 = 40i32;
                        while x < 56i32 {
                            {
                                let p: *mut u8 = (((*logo).bytes_mut().as_mut_ptr())
                                    .wrapping_offset((y * (*logo).stride) as isize))
                                .wrapping_offset((x * 4i32) as isize);
                                (*(p).offset((0i32) as isize)) = 0u8;
                                (*(p).offset((1i32) as isize)) = 0u8;
                                (*(p).offset((2i32) as isize)) = 0u8;
                                (*(p).offset((3i32) as isize)) = 255u8;
                            }
                            x += 1;
                        }
                    }
                }
                y += 1;
            }
        }
        let scr: *mut HDC__ = GetDC(std::ptr::null_mut::<HWND__>());
        let mdc: *mut HDC__ = CreateCompatibleDC(scr);
        let mut bi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
        memset(
            (std::ptr::addr_of_mut!(bi)) as *mut c_void,
            0i32,
            44u64 as usize,
        );
        bi.bmiHeader.biSize = 40u32;
        bi.bmiHeader.biWidth = 128i32;
        bi.bmiHeader.biHeight = -64i32;
        bi.bmiHeader.biPlanes = 1u16;
        bi.bmiHeader.biBitCount = 32u16;
        bi.bmiHeader.biCompression = 0u32;
        let mut mbits: *mut c_void = std::ptr::null_mut::<c_void>();
        let mbm: *mut HBITMAP__ = CreateDIBSection(
            mdc,
            std::ptr::addr_of_mut!(bi),
            0u32,
            std::ptr::addr_of_mut!(mbits),
            std::ptr::null_mut::<c_void>(),
            0u32,
        );
        let oldbm: *mut c_void = SelectObject(mdc, (mbm) as *mut c_void);
        let dark: *mut HBRUSH__ =
            CreateSolidBrush(((17i32 | (19i32 << 8i32)) as u32) | (24u32 << 16i32));
        let mut full_rc: tagRECT = tagRECT {
            left: 0i32,
            top: 0i32,
            right: 128i32,
            bottom: 64i32,
        };
        FillRect(mdc, std::ptr::addr_of_mut!(full_rc), dark);
        DeleteObject((dark) as *mut c_void);
        ximg_draw_to_hdc(mdc, logo, 0i32, 0i32, 64i32, 32i32, true);
        let c_bg0: u32 = GetPixel(mdc, 2i32, 2i32);
        let c_bg1: u32 = GetPixel(mdc, 10i32, 2i32);
        let c_ink: u32 = GetPixel(mdc, 48i32, 16i32);
        check!((((((((((((((((c_bg0 as u64) & 255u64)) as u8)) as i32) == 255i32) && ((((((((((((c_bg0 as u16)) as i32) >> 8i32)) as u64) & 255u64)) as u8)) as i32) == 255i32)) && (((((((((c_bg0 >> 16i32)) as u64) & 255u64)) as u8)) as i32) == 255i32)) && (((((((c_bg1 as u64) & 255u64)) as u8)) as i32) == 212i32)) && ((((((((((((c_bg1 as u16)) as i32) >> 8i32)) as u64) & 255u64)) as u8)) as i32) == 212i32)) && (((((((((c_bg1 >> 16i32)) as u64) & 255u64)) as u8)) as i32) == 212i32)) && (((((((c_ink as u64) & 255u64)) as u8)) as i32) == 0i32)) && ((((((((((((c_ink as u16)) as i32) >> 8i32)) as u64) & 255u64)) as u8)) as i32) == 0i32)) && (((((((((c_ink >> 16i32)) as u64) & 255u64)) as u8)) as i32) == 0i32)),"1:1 transparent draw renders checkerboard behind transparent pixels and preserves black artwork");
        ximg_draw_to_hdc(mdc, logo, 64i32, 0i32, 32i32, 16i32, true);
        let d_bg: u32 = GetPixel(mdc, 66i32, 2i32);
        let d_ink: u32 = GetPixel(mdc, 64i32 + 24i32, 8i32);
        check!(
            ((((((d_bg as u64) & 255u64) as u8) as i32) >= 200i32)
                && (((((d_ink as u64) & 255u64) as u8) as i32) == 0i32)),
            "Downscaled transparent draw preserves black artwork on light checkerboard"
        );
        ximg_draw_to_hdc(mdc, logo, 0i32, 0i32, 128i32, 64i32, true);
        let u_bg: u32 = GetPixel(mdc, 4i32, 4i32);
        let u_ink: u32 = GetPixel(mdc, 96i32, 32i32);
        check!(
            ((((((u_bg as u64) & 255u64) as u8) as i32) >= 200i32)
                && (((((u_ink as u64) & 255u64) as u8) as i32) == 0i32)),
            "Upscaled transparent draw preserves black artwork on light checkerboard"
        );
        let peach: *mut HBRUSH__ =
            CreateSolidBrush(((240i32 | (200i32 << 8i32)) as u32) | (180u32 << 16i32));
        FillRect(mdc, std::ptr::addr_of_mut!(full_rc), peach);
        DeleteObject((peach) as *mut c_void);
        ximg_draw_to_hdc_ex(mdc, logo, 0i32, 0i32, 64i32, 32i32, true, false);
        let p_bg: u32 = GetPixel(mdc, 2i32, 2i32);
        let p_ink: u32 = GetPixel(mdc, 48i32, 16i32);
        check!(
            ((((((((((p_bg as u64) & 255u64) as u8) as i32) == 240i32)
                && ((((((((p_bg as u16) as i32) >> 8i32) as u64) & 255u64) as u8) as i32)
                    == 200i32))
                && ((((((p_bg >> 16i32) as u64) & 255u64) as u8) as i32) == 180i32))
                && (((((p_ink as u64) & 255u64) as u8) as i32) == 0i32))
                && ((((((((p_ink as u16) as i32) >> 8i32) as u64) & 255u64) as u8) as i32)
                    == 0i32))
                && ((((((p_ink >> 16i32) as u64) & 255u64) as u8) as i32) == 0i32)),
            "Non-checkerboard alpha draw blends cleanly over page background"
        );
        SelectObject(mdc, oldbm);
        DeleteObject((mbm) as *mut c_void);
        DeleteDC(mdc);
        ReleaseDC(std::ptr::null_mut::<HWND__>(), scr);
        ximg_free(logo);
    }
    if (argc < 2i32)
        || (strcmp(
            *(argv).offset((1i32) as isize),
            b"--preserve-clipboard\x00".as_ptr() as *mut i8,
        ) != 0i32)
    {
        let clip_img: *mut XImage = ximg_create(4i32, 2i32);
        (*clip_img).bytes_mut()[(0i32) as usize] = 10u8;
        (*clip_img).bytes_mut()[(1i32) as usize] = 20u8;
        (*clip_img).bytes_mut()[(2i32) as usize] = 200u8;
        (*clip_img).bytes_mut()[(3i32) as usize] = 255u8;
        (*clip_img).bytes_mut()[((3i32 * 4i32) + 3i32) as usize] = 0u8;
        check!(
            ximg_copy_to_clipboard(std::ptr::null_mut::<HWND__>(), clip_img),
            "Copy image to clipboard succeeds"
        );
        if OpenClipboard(std::ptr::null_mut::<HWND__>()) != 0 {
            let cf_png: u32 = RegisterClipboardFormatW((windows_sys::w!("PNG") as *mut u16));
            let hPng: *mut c_void = if cf_png != 0 {
                GetClipboardData(cf_png)
            } else {
                std::ptr::null_mut::<c_void>()
            };
            let hDib: *mut c_void = GetClipboardData(8u32);
            check!(
                ((hPng != (std::ptr::null_mut::<c_void>())) && (GlobalSize(hPng) > 16u64)),
                "Clipboard contains PNG format with alpha"
            );
            let mut dib_ok: bool = false;
            if !(hDib).is_null() {
                let d: *mut u8 = (GlobalLock(hDib)) as *mut u8;
                if !(d).is_null() {
                    let bh: *mut tagBITMAPINFOHEADER = (d) as *mut tagBITMAPINFOHEADER;
                    let top_row: *mut u8 =
                        ((d).wrapping_offset((40u64) as isize)).wrapping_offset((12i32) as isize);
                    dib_ok = (((((((((*bh).biWidth == 4i32) && ((*bh).biHeight == 2i32))
                        && ((((*bh).biBitCount) as i32) == 24i32))
                        && (((*(top_row).offset((0i32) as isize)) as i32) == 10i32))
                        && (((*(top_row).offset((1i32) as isize)) as i32) == 20i32))
                        && (((*(top_row).offset((2i32) as isize)) as i32) == 200i32))
                        && (((*(top_row).offset((9i32) as isize)) as i32) == 255i32))
                        && (((*(top_row).offset((10i32) as isize)) as i32) == 255i32))
                        && (((*(top_row).offset((11i32) as isize)) as i32) == 255i32);
                    GlobalUnlock(hDib);
                }
            }
            check!(
                dib_ok,
                "Clipboard CF_DIB is valid 24-bit bottom-up DIB with white-composited transparency"
            );
            CloseClipboard();
        }
        ximg_free(clip_img);
        check!(
            ximg_copy_file_to_clipboard(
                std::ptr::null_mut::<HWND__>(),
                std::ptr::addr_of_mut!(jpg_p) as *mut u16
            ),
            "Copy file (CF_HDROP) to clipboard succeeds"
        );
        if OpenClipboard(std::ptr::null_mut::<HWND__>()) != 0 {
            let hDrop: *mut c_void = GetClipboardData(15u32);
            let mut drop_ok: bool = false;
            if !(hDrop).is_null() {
                let df: *mut _DROPFILES = (GlobalLock(hDrop)) as *mut _DROPFILES;
                if (!(df).is_null()) && ((*df).fWide != 0) {
                    let fp: *mut u16 =
                        (((df) as *mut u8).wrapping_offset(((*df).pFiles) as isize)) as *mut u16;
                    drop_ok = _wcsicmp(fp, std::ptr::addr_of_mut!(jpg_p) as *mut u16) == 0i32;
                }
                if !(df).is_null() {
                    GlobalUnlock(hDrop);
                }
            }
            check!(drop_ok, "Clipboard CF_HDROP holds exact wide file path");
            CloseClipboard();
        }
        check!(
            ximg_copy_text_to_clipboard(
                std::ptr::null_mut::<HWND__>(),
                std::ptr::addr_of_mut!(jpg_p) as *mut u16
            ),
            "Copy file path (CF_UNICODETEXT) succeeds"
        );
        if OpenClipboard(std::ptr::null_mut::<HWND__>()) != 0 {
            let hTxt: *mut c_void = GetClipboardData(13u32);
            let mut txt_ok: bool = false;
            if !(hTxt).is_null() {
                let s: *mut u16 = (GlobalLock(hTxt)) as *mut u16;
                if !(s).is_null() {
                    txt_ok = wcscmp(s, std::ptr::addr_of_mut!(jpg_p) as *mut u16) == 0i32;
                    GlobalUnlock(hTxt);
                }
            }
            check!(txt_ok, "Clipboard CF_UNICODETEXT matches copied path");
            CloseClipboard();
        }
    }
    ximg_free(pat);
    CoUninitialize();
    printf(
        b"xImage Test Suite: %d checks run, %d failed.\x0a\x00".as_ptr() as *mut i8,
        g_tests_run,
        g_tests_failed,
    );
    return if g_tests_failed == 0i32 { 0i32 } else { 1i32 };
}
