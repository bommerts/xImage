use super::*;
pub unsafe extern "C" fn psd_tell(f: *mut _iobuf) -> i64 {
    return _ftelli64(f);
}

pub unsafe extern "C" fn psd_seek(f: *mut _iobuf, off: i64, origin: i32) -> bool {
    return _fseeki64(f, off, origin) == 0i32;
}

pub unsafe extern "C" fn psd_read_exact(f: *mut _iobuf, buf: *mut c_void, len: u64) -> bool {
    if len == 0u64 {
        return true;
    }
    return fread(buf, 1u64, len, f) == len;
}

pub unsafe extern "C" fn be16(p: *mut u8) -> u16 {
    return (((((*(p).offset((0i32) as isize)) as u16) as i32) << 8i32)
        | (((*(p).offset((1i32) as isize)) as u16) as i32)) as u16;
}

pub unsafe extern "C" fn be32(p: *mut u8) -> u32 {
    return (((((*(p).offset((0i32) as isize)) as u32) << 24i32)
        | (((*(p).offset((1i32) as isize)) as u32) << 16i32))
        | (((*(p).offset((2i32) as isize)) as u32) << 8i32))
        | ((*(p).offset((3i32) as isize)) as u32);
}

pub unsafe extern "C" fn be64(p: *mut u8) -> u64 {
    return (((be32(p)) as u64) << 32i32) | ((be32((p).wrapping_offset((4i32) as isize))) as u64);
}

pub unsafe extern "C" fn read_be16(f: *mut _iobuf, out: *mut u16) -> bool {
    let mut b: [u8; 2] = unsafe { std::mem::zeroed::<[u8; 2]>() };
    if !psd_read_exact(
        f,
        (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
        2u64,
    ) {
        return false;
    }
    (*out) = be16(std::ptr::addr_of_mut!(b) as *mut u8);
    return true;
}

pub unsafe extern "C" fn read_be32(f: *mut _iobuf, out: *mut u32) -> bool {
    let mut b: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
    if !psd_read_exact(
        f,
        (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
        4u64,
    ) {
        return false;
    }
    (*out) = be32(std::ptr::addr_of_mut!(b) as *mut u8);
    return true;
}

pub unsafe extern "C" fn read_be_len(f: *mut _iobuf, is_psb: bool, out: *mut u64) -> bool {
    if is_psb {
        let mut b: [u8; 8] = unsafe { std::mem::zeroed::<[u8; 8]>() };
        if !psd_read_exact(
            f,
            (std::ptr::addr_of_mut!(b) as *mut u8) as *mut c_void,
            8u64,
        ) {
            return false;
        }
        (*out) = be64(std::ptr::addr_of_mut!(b) as *mut u8);
        return true;
    }
    let mut v: u32 = 0u32;
    if !read_be32(f, std::ptr::addr_of_mut!(v)) {
        return false;
    }
    (*out) = v as u64;
    return true;
}

// The caller owns separate, bounded input and output allocations. Decode
// one stream so a PSD with a zlib stream per channel can consume the next.
unsafe fn zlib_inflate(
    src: *mut u8,
    src_len: u64,
    dst: *mut u8,
    dst_cap: u64,
    out_written: *mut u64,
    out_consumed: *mut u64,
) -> bool {
    use miniz_oxide::inflate::{
        core::{decompress, inflate_flags::*, DecompressorOxide},
        TINFLStatus,
    };
    if !out_written.is_null() {
        out_written.write(0)
    }
    if !out_consumed.is_null() {
        out_consumed.write(0)
    }
    if src.is_null()
        || dst.is_null()
        || src_len < 2
        || src_len > isize::MAX as u64
        || dst_cap > isize::MAX as u64
    {
        return false;
    }
    let input = std::slice::from_raw_parts(src, src_len as usize);
    dst.write_bytes(0, dst_cap as usize);
    let output = std::slice::from_raw_parts_mut(dst, dst_cap as usize);
    let (status, consumed, written) = decompress(
        &mut DecompressorOxide::new(),
        input,
        output,
        0,
        TINFL_FLAG_USING_NON_WRAPPING_OUTPUT_BUF | TINFL_FLAG_PARSE_ZLIB_HEADER,
    );
    if status != TINFLStatus::Done {
        return false;
    }
    if !out_written.is_null() {
        out_written.write(written as u64)
    }
    if !out_consumed.is_null() {
        out_consumed.write(consumed as u64)
    }
    true
}
pub unsafe extern "C" fn psd_read_header(f: *mut _iobuf, hdr: *mut PsdHeader) -> bool {
    memset((hdr) as *mut c_void, 0i32, 16u64 as usize);
    if (f).is_null() {
        return false;
    }
    if !psd_seek(f, 0i64, 0i32) {
        return false;
    }
    let mut buf: [u8; 26] = unsafe { std::mem::zeroed::<[u8; 26]>() };
    if !psd_read_exact(
        f,
        (std::ptr::addr_of_mut!(buf) as *mut u8) as *mut c_void,
        26u64,
    ) {
        return false;
    }
    if (((((buf[0]) as i32) != 56i32) || (((buf[1]) as i32) != 66i32))
        || (((buf[2]) as i32) != 80i32))
        || (((buf[3]) as i32) != 83i32)
    {
        return false;
    }
    let ver: u16 = be16((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((4i32) as isize));
    if ((ver as i32) != 1i32) && ((ver as i32) != 2i32) {
        return false;
    }
    let channels: u16 =
        be16((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((12i32) as isize));
    let h: u32 = be32((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((14i32) as isize));
    let w: u32 = be32((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((18i32) as isize));
    let depth: u16 =
        be16((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((22i32) as isize));
    let mode: u16 =
        be16((std::ptr::addr_of_mut!(buf) as *mut u8).wrapping_offset((24i32) as isize));
    if ((channels as i32) < 1i32) || ((channels as i32) > 56i32) {
        return false;
    }
    if (((w == 0u32) || (h == 0u32)) || (w > 300000u32)) || (h > 300000u32) {
        return false;
    }
    if ((w as u64) * (h as u64)) > ((256u64 * 1024u64) * 1024u64) {
        return false;
    }
    if ((((depth as i32) != 1i32) && ((depth as i32) != 8i32)) && ((depth as i32) != 16i32))
        && ((depth as i32) != 32i32)
    {
        return false;
    }
    if ((depth as i32) == 1i32) && ((mode as i32) != PSD_MODE_BITMAP) {
        return false;
    }
    if ((((((((mode as i32) != PSD_MODE_BITMAP) && ((mode as i32) != PSD_MODE_GRAYSCALE))
        && ((mode as i32) != PSD_MODE_INDEXED))
        && ((mode as i32) != PSD_MODE_RGB))
        && ((mode as i32) != PSD_MODE_CMYK))
        && ((mode as i32) != PSD_MODE_MULTICHANNEL))
        && ((mode as i32) != PSD_MODE_DUOTONE))
        && ((mode as i32) != PSD_MODE_LAB)
    {
        return false;
    }
    (*hdr).version = ver;
    (*hdr).channels = channels;
    (*hdr).width = w as i32;
    (*hdr).height = h as i32;
    (*hdr).depth = depth;
    (*hdr).color_mode = mode;
    return true;
}

pub unsafe extern "C" fn psd_row_bytes(width: i32, depth: u16) -> u64 {
    if width <= 0i32 {
        return 0u64;
    }
    if (depth as i32) == 1i32 {
        return ((width + 7i32) / 8i32) as u64;
    }
    return (width as u64) * (((depth as i32) / 8i32) as u64);
}

pub unsafe extern "C" fn linear_f32_to_srgb8(fv: f32) -> u8 {
    if !(fv > 0.0f32) {
        return 0u8;
    }
    if fv >= 1.0f32 {
        return 255u8;
    }
    let s: f32 = if fv <= 0.0031308f32 {
        fv * 12.92f32
    } else {
        (1.055f32 * powf(fv, 1.0f32 / 2.4f32)) - 0.055f32
    };
    let v: i32 = ((s * 255.0f32) + 0.5f32) as i32;
    return (if v < 0i32 {
        0i32
    } else {
        if v > 255i32 {
            255i32
        } else {
            (v as u8) as i32
        }
    }) as u8;
}

pub unsafe extern "C" fn linear_f32_to_u8(fv: f32) -> u8 {
    if !(fv > 0.0f32) {
        return 0u8;
    }
    if fv >= 1.0f32 {
        return 255u8;
    }
    let v: i32 = ((fv * 255.0f32) + 0.5f32) as i32;
    return (if v < 0i32 {
        0i32
    } else {
        if v > 255i32 {
            255i32
        } else {
            (v as u8) as i32
        }
    }) as u8;
}

pub unsafe extern "C" fn sample_to_u8(row: *mut u8, x: i32, depth: u16, is_alpha: bool) -> u8 {
    if (depth as i32) == 8i32 {
        return *(row).offset((x) as isize);
    }
    if (depth as i32) == 16i32 {
        let v: u16 = be16((row).wrapping_offset(((x as u64) * 2u64) as isize));
        return ((((v as u32) * 255u32) + 32767u32) / 65535u32) as u8;
    }
    if (depth as i32) == 32i32 {
        let mut bits: u32 = be32((row).wrapping_offset(((x as u64) * 4u64) as isize));
        let mut fv: f32 = 0.0f32;
        memcpy(
            (std::ptr::addr_of_mut!(fv)) as *mut c_void,
            (std::ptr::addr_of_mut!(bits)) as *mut c_void,
            4u64 as usize,
        );
        return (if (is_alpha as i32) != 0 {
            (linear_f32_to_u8(fv)) as i32
        } else {
            (linear_f32_to_srgb8(fv)) as i32
        }) as u8;
    }
    return 0u8;
}

pub unsafe extern "C" fn lab_u8_to_rgb8(
    l_u8: u8,
    a_u8: u8,
    b_u8: u8,
    out_r: *mut u8,
    out_g: *mut u8,
    out_b: *mut u8,
) {
    let L: f64 = (l_u8 as f64) * (100.0f64 / 255.0f64);
    let a: f64 = (a_u8 as f64) - 128.0f64;
    let b: f64 = (b_u8 as f64) - 128.0f64;
    let fy: f64 = (L + 16.0f64) / 116.0f64;
    let fx: f64 = (a / 500.0f64) + fy;
    let fz: f64 = fy - (b / 200.0f64);
    let xr: f64 = if fx > (6.0f64 / 29.0f64) {
        (fx * fx) * fx
    } else {
        (fx - (16.0f64 / 116.0f64)) / 7.787f64
    };
    let yr: f64 = if L > 8.0f64 {
        (fy * fy) * fy
    } else {
        L / 903.3f64
    };
    let zr: f64 = if fz > (6.0f64 / 29.0f64) {
        (fz * fz) * fz
    } else {
        (fz - (16.0f64 / 116.0f64)) / 7.787f64
    };
    let X: f64 = xr * 0.96422f64;
    let Y: f64 = yr * 1.00000f64;
    let Z: f64 = zr * 0.82521f64;
    let rl: f64 = ((3.1338561f64 * X) - (1.6168667f64 * Y)) - (0.4906146f64 * Z);
    let gl: f64 = (((-0.9787684f64) * X) + (1.9161415f64 * Y)) + (0.0334540f64 * Z);
    let bl: f64 = ((0.0719453f64 * X) - (0.2289914f64 * Y)) + (1.4052427f64 * Z);
    (*out_r) = linear_f32_to_srgb8(rl as f32);
    (*out_g) = linear_f32_to_srgb8(gl as f32);
    (*out_b) = linear_f32_to_srgb8(bl as f32);
}

unsafe fn unpack_packbits(src: *mut u8, src_len: u64, dst: *mut u8, dst_len: u64) -> bool {
    if src.is_null() || dst.is_null() || src_len > isize::MAX as u64 || dst_len > isize::MAX as u64
    {
        return false;
    }
    dst.write_bytes(0, dst_len as usize);
    let input = std::slice::from_raw_parts(src, src_len as usize);
    let output = std::slice::from_raw_parts_mut(dst, dst_len as usize);
    unpack_row(input, output).is_some()
}

fn unpack_row(mut src: &[u8], mut dst: &mut [u8]) -> Option<()> {
    while !dst.is_empty() {
        let (&control, rest) = src.split_first()?;
        src = rest;
        match control {
            128 => continue,
            0..=127 => {
                let n = control as usize + 1;
                let (data, remaining) = src.split_at_checked(n)?;
                let (out, tail) = dst.split_at_mut_checked(n)?;
                out.copy_from_slice(data);
                src = remaining;
                dst = tail;
            }
            _ => {
                let (&value, remaining) = src.split_first()?;
                let (out, tail) = dst.split_at_mut_checked(257 - control as usize)?;
                out.fill(value);
                src = remaining;
                dst = tail;
            }
        }
    }
    Some(())
}
pub unsafe extern "C" fn unpredict_scanline(
    row: *mut u8,
    width: i32,
    depth: u16,
    scratch32: *mut u8,
) {
    if width <= 0i32 {
        return;
    }
    if (depth as i32) == 8i32 {
        {
            let mut x: i32 = 1i32;
            while x < width {
                {
                    (*(row).offset((x) as isize)) = (((*(row).offset((x) as isize)) as i32)
                        + ((*(row).offset((x - 1i32) as isize)) as i32))
                        as u8;
                }
                x += 1;
            }
        }
    } else {
        if (depth as i32) == 16i32 {
            let mut prev: u16 = be16(row);
            {
                let mut x: i32 = 1i32;
                while x < width {
                    {
                        let cur: u16 = be16((row).wrapping_offset(((x as u64) * 2u64) as isize));
                        prev = ((prev as i32) + (cur as i32)) as u16;
                        (*(row).offset((x * 2i32) as isize)) = ((prev as i32) >> 8i32) as u8;
                        (*(row).offset(((x * 2i32) + 1i32) as isize)) =
                            ((prev as i32) & 255i32) as u8;
                    }
                    x += 1;
                }
            }
        } else {
            if ((depth as i32) == 32i32) && (!(scratch32).is_null()) {
                let rb: u64 = (width as u64) * 4u64;
                {
                    let mut i: u64 = 1u64;
                    while i < rb {
                        {
                            (*(row).offset((i) as isize)) = (((*(row).offset((i) as isize)) as i32)
                                + ((*(row).offset(((i).wrapping_sub(1u64)) as isize)) as i32))
                                as u8;
                        }
                        i += 1;
                    }
                }
                let p0: *mut u8 = row;
                let p1: *mut u8 = (row).wrapping_offset((width as u64) as isize);
                let p2: *mut u8 = (row).wrapping_offset(((width as u64) * 2u64) as isize);
                let p3: *mut u8 = (row).wrapping_offset(((width as u64) * 3u64) as isize);
                {
                    let mut x: i32 = 0i32;
                    while x < width {
                        {
                            (*(scratch32).offset(((x * 4i32) + 0i32) as isize)) =
                                *(p0).offset((x) as isize);
                            (*(scratch32).offset(((x * 4i32) + 1i32) as isize)) =
                                *(p1).offset((x) as isize);
                            (*(scratch32).offset(((x * 4i32) + 2i32) as isize)) =
                                *(p2).offset((x) as isize);
                            (*(scratch32).offset(((x * 4i32) + 3i32) as isize)) =
                                *(p3).offset((x) as isize);
                        }
                        x += 1;
                    }
                }
                memcpy(
                    (row) as *mut c_void,
                    (scratch32) as *mut c_void,
                    rb as usize,
                );
            }
        }
    }
}

pub unsafe extern "C" fn psd_parse_resources(
    f: *mut _iobuf,
    sec_end: i64,
    res: *mut PsdResources,
) -> bool {
    memset((res) as *mut c_void, 0i32, 40u64 as usize);
    (*res).has_real_merged_data = true;
    (*res).transparent_index = -1i32;
    while (psd_tell(f) + 12i64) <= sec_end {
        let mut sig: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
        if !psd_read_exact(
            f,
            (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
            4u64,
        ) {
            break;
        }
        if ((((memcmp(
            (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
            (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
            4u64 as usize,
        ) != 0i32)
            && (memcmp(
                (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
                (b"MeSa\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) != 0i32))
            && (memcmp(
                (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
                (b"AgHg\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) != 0i32))
            && (memcmp(
                (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
                (b"DCSR\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) != 0i32))
            && (memcmp(
                (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
                (b"PHUT\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) != 0i32)
        {
            break;
        }
        let mut res_id: u16 = 0u16;
        if !read_be16(f, std::ptr::addr_of_mut!(res_id)) {
            break;
        }
        let mut name_len: u8 = 0u8;
        if !psd_read_exact(f, (std::ptr::addr_of_mut!(name_len)) as *mut c_void, 1u64) {
            break;
        }
        let name_skip: i64 = (name_len as i64)
            + ((if (((name_len as i32) + 1i32) & 1i32) != 0 {
                1i32
            } else {
                0i32
            }) as i64);
        if !psd_seek(f, name_skip, 1i32) {
            break;
        }
        let mut data_len: u32 = 0u32;
        if !read_be32(f, std::ptr::addr_of_mut!(data_len)) {
            break;
        }
        let data_pos: i64 = psd_tell(f);
        let padded_len: i64 = (data_len as i64) + ((data_len & 1u32) as i64);
        if (data_pos < 0i64) || ((data_pos + (data_len as i64)) > sec_end) {
            break;
        }
        if ((res_id as i32) == 1057i32) && (data_len >= 5u32) {
            let mut vbuf: [u8; 5] = unsafe { std::mem::zeroed::<[u8; 5]>() };
            if psd_read_exact(
                f,
                (std::ptr::addr_of_mut!(vbuf) as *mut u8) as *mut c_void,
                5u64,
            ) {
                (*res).has_version_info = true;
                (*res).has_real_merged_data = ((vbuf[4]) as i32) != 0i32;
            }
        } else {
            if ((res_id as i32) == 1047i32) && (data_len >= 2u32) {
                let mut tidx: u16 = 0u16;
                if read_be16(f, std::ptr::addr_of_mut!(tidx)) {
                    (*res).transparent_index = tidx as i32;
                }
            } else {
                if (((res_id as i32) == 1036i32) || ((res_id as i32) == 1033i32))
                    && (data_len > 28u32)
                {
                    if ((res_id as i32) == 1036i32) || ((*res).thumb_jpeg_len == 0u64) {
                        let mut thdr: [u8; 28] = unsafe { std::mem::zeroed::<[u8; 28]>() };
                        if psd_read_exact(
                            f,
                            (std::ptr::addr_of_mut!(thdr) as *mut u8) as *mut c_void,
                            28u64,
                        ) {
                            let fmt: u32 = be32(
                                (std::ptr::addr_of_mut!(thdr) as *mut u8)
                                    .wrapping_offset((0i32) as isize),
                            );
                            let tw: u32 = be32(
                                (std::ptr::addr_of_mut!(thdr) as *mut u8)
                                    .wrapping_offset((4i32) as isize),
                            );
                            let th: u32 = be32(
                                (std::ptr::addr_of_mut!(thdr) as *mut u8)
                                    .wrapping_offset((8i32) as isize),
                            );
                            let mut soi: [u8; 2] = unsafe { std::mem::zeroed::<[u8; 2]>() };
                            if (((((fmt == 1u32) && (tw > 0u32)) && (th > 0u32))
                                && (((psd_read_exact(
                                    f,
                                    (std::ptr::addr_of_mut!(soi) as *mut u8) as *mut c_void,
                                    2u64,
                                )) as i32)
                                    != 0))
                                && (((soi[0]) as i32) == 255i32))
                                && (((soi[1]) as i32) == 216i32)
                            {
                                (*res).thumb_jpeg_off = data_pos + 28i64;
                                (*res).thumb_jpeg_len = ((data_len).wrapping_sub(28u32)) as u64;
                                (*res).thumb_w = tw as i32;
                                (*res).thumb_h = th as i32;
                                (*res).thumb_bgr_swap = (res_id as i32) == 1033i32;
                            }
                        }
                    }
                }
            }
        }
        let mut next_pos: i64 = data_pos + padded_len;
        if next_pos > sec_end {
            next_pos = sec_end;
        }
        if !psd_seek(f, next_pos, 0i32) {
            break;
        }
    }
    return psd_seek(f, sec_end, 0i32);
}

pub unsafe extern "C" fn apply_composite_row(
    pixels: *mut u8,
    w: i32,
    y: i32,
    ch: i32,
    row: *mut u8,
    hdr: *mut PsdHeader,
    palette: *mut u8,
    has_palette: bool,
    transparent_index: i32,
    has_merged_alpha: bool,
    r_off: i32,
    g_off: i32,
    b_off: i32,
    a_off: i32,
) {
    let dst: *mut u8 = (pixels).wrapping_offset((((y as u64) * (w as u64)) * 4u64) as isize);
    let mode: u16 = (*hdr).color_mode;
    let depth: u16 = (*hdr).depth;
    if (mode as i32) == PSD_MODE_BITMAP {
        if ch != 0i32 {
            return;
        }
        {
            let mut x: i32 = 0i32;
            while x < w {
                {
                    let bit: u8 = (((((*(row).offset((x >> 3i32) as isize)) as i32)
                        >> (7i32 - (x & 7i32))) as u32)
                        & 1u32) as u8;
                    let v: u8 = (if (bit as i32) != 0 { 0i32 } else { 255i32 }) as u8;
                    let p: *mut u8 = (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                    (*(p).offset((r_off) as isize)) = v;
                    (*(p).offset((g_off) as isize)) = v;
                    (*(p).offset((b_off) as isize)) = v;
                    (*(p).offset((a_off) as isize)) = 255u8;
                }
                x += 1;
            }
        }
    } else {
        if ((mode as i32) == PSD_MODE_GRAYSCALE) || ((mode as i32) == PSD_MODE_DUOTONE) {
            if ch == 0i32 {
                {
                    let mut x: i32 = 0i32;
                    while x < w {
                        {
                            let v: u8 = sample_to_u8(row, x, depth, false);
                            let p: *mut u8 = (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                            (*(p).offset((r_off) as isize)) = v;
                            (*(p).offset((g_off) as isize)) = v;
                            (*(p).offset((b_off) as isize)) = v;
                            (*(p).offset((a_off) as isize)) = 255u8;
                        }
                        x += 1;
                    }
                }
            } else {
                if (ch == 1i32) && ((has_merged_alpha as i32) != 0) {
                    {
                        let mut x: i32 = 0i32;
                        while x < w {
                            {
                                (*(dst).offset((((x as u64) * 4u64) + (a_off as u64)) as isize)) =
                                    sample_to_u8(row, x, depth, true);
                            }
                            x += 1;
                        }
                    }
                }
            }
        } else {
            if (mode as i32) == PSD_MODE_INDEXED {
                if ch == 0i32 {
                    {
                        let mut x: i32 = 0i32;
                        while x < w {
                            {
                                let idx: u8 = *(row).offset((x) as isize);
                                let p: *mut u8 =
                                    (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                                if has_palette {
                                    (*(p).offset((r_off) as isize)) =
                                        *(palette).offset((idx) as isize);
                                    (*(p).offset((g_off) as isize)) =
                                        *(palette).offset((256i32 + (idx as i32)) as isize);
                                    (*(p).offset((b_off) as isize)) =
                                        *(palette).offset((512i32 + (idx as i32)) as isize);
                                } else {
                                    (*(p).offset((r_off) as isize)) = idx;
                                    (*(p).offset((g_off) as isize)) = idx;
                                    (*(p).offset((b_off) as isize)) = idx;
                                }
                                (*(p).offset((a_off) as isize)) = (if (transparent_index >= 0i32)
                                    && ((idx as i32) == transparent_index)
                                {
                                    0i32
                                } else {
                                    255i32
                                })
                                    as u8;
                            }
                            x += 1;
                        }
                    }
                } else {
                    if (ch == 1i32) && ((has_merged_alpha as i32) != 0) {
                        {
                            let mut x: i32 = 0i32;
                            while x < w {
                                {
                                    (*(dst)
                                        .offset((((x as u64) * 4u64) + (a_off as u64)) as isize)) =
                                        sample_to_u8(row, x, depth, true);
                                }
                                x += 1;
                            }
                        }
                    }
                }
            } else {
                if (mode as i32) == PSD_MODE_RGB {
                    if ch == 0i32 {
                        {
                            let mut x: i32 = 0i32;
                            while x < w {
                                {
                                    let p: *mut u8 =
                                        (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                                    (*(p).offset((r_off) as isize)) =
                                        sample_to_u8(row, x, depth, false);
                                    (*(p).offset((a_off) as isize)) = 255u8;
                                }
                                x += 1;
                            }
                        }
                    } else {
                        if ch == 1i32 {
                            {
                                let mut x: i32 = 0i32;
                                while x < w {
                                    {
                                        (*(dst).offset(
                                            (((x as u64) * 4u64) + (g_off as u64)) as isize,
                                        )) = sample_to_u8(row, x, depth, false);
                                    }
                                    x += 1;
                                }
                            }
                        } else {
                            if ch == 2i32 {
                                {
                                    let mut x: i32 = 0i32;
                                    while x < w {
                                        {
                                            (*(dst).offset(
                                                (((x as u64) * 4u64) + (b_off as u64)) as isize,
                                            )) = sample_to_u8(row, x, depth, false);
                                        }
                                        x += 1;
                                    }
                                }
                            } else {
                                if (ch == 3i32) && ((has_merged_alpha as i32) != 0) {
                                    {
                                        let mut x: i32 = 0i32;
                                        while x < w {
                                            {
                                                (*(dst).offset(
                                                    (((x as u64) * 4u64) + (a_off as u64)) as isize,
                                                )) = sample_to_u8(row, x, depth, true);
                                            }
                                            x += 1;
                                        }
                                    }
                                }
                            }
                        }
                    }
                } else {
                    if (mode as i32) == PSD_MODE_CMYK {
                        if ch == 0i32 {
                            {
                                let mut x: i32 = 0i32;
                                while x < w {
                                    {
                                        let p: *mut u8 =
                                            (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                                        (*(p).offset((r_off) as isize)) =
                                            sample_to_u8(row, x, depth, false);
                                        (*(p).offset((a_off) as isize)) = 255u8;
                                    }
                                    x += 1;
                                }
                            }
                        } else {
                            if ch == 1i32 {
                                {
                                    let mut x: i32 = 0i32;
                                    while x < w {
                                        {
                                            (*(dst).offset(
                                                (((x as u64) * 4u64) + (g_off as u64)) as isize,
                                            )) = sample_to_u8(row, x, depth, false);
                                        }
                                        x += 1;
                                    }
                                }
                            } else {
                                if ch == 2i32 {
                                    {
                                        let mut x: i32 = 0i32;
                                        while x < w {
                                            {
                                                (*(dst).offset(
                                                    (((x as u64) * 4u64) + (b_off as u64)) as isize,
                                                )) = sample_to_u8(row, x, depth, false);
                                            }
                                            x += 1;
                                        }
                                    }
                                } else {
                                    if ch == 3i32 {
                                        {
                                            let mut x: i32 = 0i32;
                                            while x < w {
                                                {
                                                    let k: u8 = sample_to_u8(row, x, depth, false);
                                                    let p: *mut u8 = (dst).wrapping_offset(
                                                        ((x as u64) * 4u64) as isize,
                                                    );
                                                    (*(p).offset((r_off) as isize)) = (((((*(p)
                                                        .offset((r_off) as isize))
                                                        as u32)
                                                        * (k as u32))
                                                        + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                    (*(p).offset((g_off) as isize)) = (((((*(p)
                                                        .offset((g_off) as isize))
                                                        as u32)
                                                        * (k as u32))
                                                        + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                    (*(p).offset((b_off) as isize)) = (((((*(p)
                                                        .offset((b_off) as isize))
                                                        as u32)
                                                        * (k as u32))
                                                        + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                }
                                                x += 1;
                                            }
                                        }
                                    } else {
                                        if (ch == 4i32) && ((has_merged_alpha as i32) != 0) {
                                            {
                                                let mut x: i32 = 0i32;
                                                while x < w {
                                                    {
                                                        (*(dst).offset(
                                                            (((x as u64) * 4u64) + (a_off as u64))
                                                                as isize,
                                                        )) = sample_to_u8(row, x, depth, true);
                                                    }
                                                    x += 1;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } else {
                        if (mode as i32) == PSD_MODE_LAB {
                            if ch == 0i32 {
                                {
                                    let mut x: i32 = 0i32;
                                    while x < w {
                                        {
                                            let p: *mut u8 =
                                                (dst).wrapping_offset(((x as u64) * 4u64) as isize);
                                            (*(p).offset((r_off) as isize)) =
                                                sample_to_u8(row, x, depth, true);
                                            (*(p).offset((a_off) as isize)) = 255u8;
                                        }
                                        x += 1;
                                    }
                                }
                            } else {
                                if ch == 1i32 {
                                    {
                                        let mut x: i32 = 0i32;
                                        while x < w {
                                            {
                                                (*(dst).offset(
                                                    (((x as u64) * 4u64) + (g_off as u64)) as isize,
                                                )) = sample_to_u8(row, x, depth, true);
                                            }
                                            x += 1;
                                        }
                                    }
                                } else {
                                    if ch == 2i32 {
                                        {
                                            let mut x: i32 = 0i32;
                                            while x < w {
                                                {
                                                    let p: *mut u8 = (dst).wrapping_offset(
                                                        ((x as u64) * 4u64) as isize,
                                                    );
                                                    let lv: u8 = *(p).offset((r_off) as isize);
                                                    let av: u8 = *(p).offset((g_off) as isize);
                                                    let bv: u8 = sample_to_u8(row, x, depth, true);
                                                    let mut rr: u8 = 0;
                                                    let mut gg: u8 = 0;
                                                    let mut bb: u8 = 0;
                                                    lab_u8_to_rgb8(
                                                        lv,
                                                        av,
                                                        bv,
                                                        std::ptr::addr_of_mut!(rr),
                                                        std::ptr::addr_of_mut!(gg),
                                                        std::ptr::addr_of_mut!(bb),
                                                    );
                                                    (*(p).offset((r_off) as isize)) = rr;
                                                    (*(p).offset((g_off) as isize)) = gg;
                                                    (*(p).offset((b_off) as isize)) = bb;
                                                }
                                                x += 1;
                                            }
                                        }
                                    } else {
                                        if (ch == 3i32) && ((has_merged_alpha as i32) != 0) {
                                            {
                                                let mut x: i32 = 0i32;
                                                while x < w {
                                                    {
                                                        (*(dst).offset(
                                                            (((x as u64) * 4u64) + (a_off as u64))
                                                                as isize,
                                                        )) = sample_to_u8(row, x, depth, true);
                                                    }
                                                    x += 1;
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        } else {
                            if (mode as i32) == PSD_MODE_MULTICHANNEL {
                                if (((*hdr).channels) as i32) < 3i32 {
                                    if ch == 0i32 {
                                        {
                                            let mut x: i32 = 0i32;
                                            while x < w {
                                                {
                                                    let v: u8 = sample_to_u8(row, x, depth, false);
                                                    let p: *mut u8 = (dst).wrapping_offset(
                                                        ((x as u64) * 4u64) as isize,
                                                    );
                                                    (*(p).offset((r_off) as isize)) = v;
                                                    (*(p).offset((g_off) as isize)) = v;
                                                    (*(p).offset((b_off) as isize)) = v;
                                                    (*(p).offset((a_off) as isize)) = 255u8;
                                                }
                                                x += 1;
                                            }
                                        }
                                    }
                                } else {
                                    if ch == 0i32 {
                                        {
                                            let mut x: i32 = 0i32;
                                            while x < w {
                                                {
                                                    let p: *mut u8 = (dst).wrapping_offset(
                                                        ((x as u64) * 4u64) as isize,
                                                    );
                                                    (*(p).offset((r_off) as isize)) =
                                                        sample_to_u8(row, x, depth, false);
                                                    (*(p).offset((a_off) as isize)) = 255u8;
                                                }
                                                x += 1;
                                            }
                                        }
                                    } else {
                                        if ch == 1i32 {
                                            {
                                                let mut x: i32 = 0i32;
                                                while x < w {
                                                    {
                                                        (*(dst).offset(
                                                            (((x as u64) * 4u64) + (g_off as u64))
                                                                as isize,
                                                        )) = sample_to_u8(row, x, depth, false);
                                                    }
                                                    x += 1;
                                                }
                                            }
                                        } else {
                                            if ch == 2i32 {
                                                {
                                                    let mut x: i32 = 0i32;
                                                    while x < w {
                                                        {
                                                            (*(dst).offset(
                                                                (((x as u64) * 4u64)
                                                                    + (b_off as u64))
                                                                    as isize,
                                                            )) = sample_to_u8(row, x, depth, false);
                                                        }
                                                        x += 1;
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}

pub unsafe extern "C" fn psd_needed_channels(hdr: *mut PsdHeader, has_merged_alpha: bool) -> i32 {
    let mut base: i32 = 1i32;
    'switch1: {
        match ((*hdr).color_mode) as i32 {
            0 => {
                base = 1i32;
                break 'switch1;
            }
            1 | 8 | 2 => {
                base = 1i32;
                break 'switch1;
            }
            3 | 9 => {
                base = 3i32;
                break 'switch1;
            }
            4 => {
                base = 4i32;
                break 'switch1;
            }
            7 => {
                base = if (((*hdr).channels) as i32) >= 3i32 {
                    3i32
                } else {
                    1i32
                };
                break 'switch1;
            }
            _ => {
                base = 1i32;
                break 'switch1;
            }
        }
    }
    let mut need: i32 = base
        + (if (((has_merged_alpha as i32) != 0)
            && ((((*hdr).color_mode) as i32) != PSD_MODE_BITMAP))
            && ((((*hdr).color_mode) as i32) != PSD_MODE_MULTICHANNEL)
        {
            1i32
        } else {
            0i32
        });
    if need > (((*hdr).channels) as i32) {
        need = ((*hdr).channels) as i32;
    }
    return need;
}

pub unsafe extern "C" fn psd_decode_composite(
    f: *mut _iobuf,
    hdr: *mut PsdHeader,
    palette: *mut u8,
    has_palette: bool,
    transparent_index: i32,
    has_merged_alpha: bool,
    output_bgra: bool,
    out_pixels: *mut *mut u8,
) -> bool {
    (*out_pixels) = std::ptr::null_mut::<u8>();
    let mut comp: u16 = 0u16;
    if !read_be16(f, std::ptr::addr_of_mut!(comp)) {
        return false;
    }
    if (comp as i32) > PSD_COMP_ZIP_PRED {
        return false;
    }
    let w: i32 = (*hdr).width;
    let h: i32 = (*hdr).height;
    let rb: u64 = psd_row_bytes(w, (*hdr).depth);
    if rb == 0u64 {
        return false;
    }
    let pixels: *mut u8 = (calloc((w as u64) * (h as u64), 4u64)) as *mut u8;
    if (pixels).is_null() {
        return false;
    }
    let r_off: i32 = if (output_bgra as i32) != 0 {
        2i32
    } else {
        0i32
    };
    let g_off: i32 = 1i32;
    let b_off: i32 = if (output_bgra as i32) != 0 {
        0i32
    } else {
        2i32
    };
    let a_off: i32 = 3i32;
    let need_ch: i32 = psd_needed_channels(hdr, has_merged_alpha);
    if (comp as i32) == PSD_COMP_RAW {
        let row: *mut u8 = (malloc(rb)) as *mut u8;
        if (row).is_null() {
            free((pixels) as *mut c_void);
            return false;
        }
        let mut ok: bool = true;
        {
            let mut ch: i32 = 0i32;
            while (ch < need_ch) && ((ok as i32) != 0) {
                {
                    {
                        let mut y: i32 = 0i32;
                        'repeat2: while y < h {
                            {
                                if !psd_read_exact(f, (row) as *mut c_void, rb) {
                                    ok = false;
                                    break 'repeat2;
                                }
                                apply_composite_row(
                                    pixels,
                                    w,
                                    y,
                                    ch,
                                    row,
                                    hdr,
                                    palette,
                                    has_palette,
                                    transparent_index,
                                    has_merged_alpha,
                                    r_off,
                                    g_off,
                                    b_off,
                                    a_off,
                                );
                            }
                            y += 1;
                        }
                    }
                }
                ch += 1;
            }
        }
        free((row) as *mut c_void);
        if !ok {
            free((pixels) as *mut c_void);
            return false;
        }
        (*out_pixels) = pixels;
        return true;
    }
    if (comp as i32) == PSD_COMP_RLE {
        let is_psb: bool = (((*hdr).version) as i32) == 2i32;
        let total_rows: u64 = (((*hdr).channels) as u64) * (h as u64);
        if total_rows > ((64u64 * 1024u64) * 1024u64) {
            free((pixels) as *mut c_void);
            return false;
        }
        let row_lens: *mut u32 = (malloc(total_rows * 4u64)) as *mut u32;
        let row: *mut u8 = (malloc(rb)) as *mut u8;
        if ((row_lens).is_null()) || ((row).is_null()) {
            free((row_lens) as *mut c_void);
            free((row) as *mut c_void);
            free((pixels) as *mut c_void);
            return false;
        }
        let mut ok: bool = true;
        let mut max_packed: u32 = 0u32;
        {
            let mut i: u64 = 0u64;
            'repeat3: while i < total_rows {
                {
                    if is_psb {
                        let mut rl: u32 = 0u32;
                        if !read_be32(f, std::ptr::addr_of_mut!(rl)) {
                            ok = false;
                            break 'repeat3;
                        }
                        (*(row_lens).offset((i) as isize)) = rl;
                    } else {
                        let mut rl: u16 = 0u16;
                        if !read_be16(f, std::ptr::addr_of_mut!(rl)) {
                            ok = false;
                            break 'repeat3;
                        }
                        (*(row_lens).offset((i) as isize)) = rl as u32;
                    }
                    if (i < ((need_ch as u64) * (h as u64)))
                        && ((*(row_lens).offset((i) as isize)) > max_packed)
                    {
                        max_packed = *(row_lens).offset((i) as isize);
                    }
                }
                i += 1;
            }
        }
        let packed: *mut u8 = if ((ok as i32) != 0) && (max_packed > 0u32) {
            (malloc(max_packed as u64)) as *mut u8
        } else {
            std::ptr::null_mut::<u8>()
        };
        if (((ok as i32) != 0) && (max_packed > 0u32)) && ((packed).is_null()) {
            ok = false;
        }
        {
            let mut ch: i32 = 0i32;
            while (ch < need_ch) && ((ok as i32) != 0) {
                {
                    {
                        let mut y: i32 = 0i32;
                        'repeat5: while y < h {
                            {
                                let plen: u32 = *(row_lens)
                                    .offset((((ch as u64) * (h as u64)) + (y as u64)) as isize);
                                if plen > 0u32 {
                                    if !psd_read_exact(f, (packed) as *mut c_void, plen as u64) {
                                        ok = false;
                                        break 'repeat5;
                                    }
                                    if !unpack_packbits(packed, plen as u64, row, rb) {
                                        ok = false;
                                        break;
                                    }
                                } else {
                                    memset((row) as *mut c_void, 0i32, rb as usize);
                                }
                                apply_composite_row(
                                    pixels,
                                    w,
                                    y,
                                    ch,
                                    row,
                                    hdr,
                                    palette,
                                    has_palette,
                                    transparent_index,
                                    has_merged_alpha,
                                    r_off,
                                    g_off,
                                    b_off,
                                    a_off,
                                );
                            }
                            y += 1;
                        }
                    }
                }
                ch += 1;
            }
        }
        free((packed) as *mut c_void);
        free((row) as *mut c_void);
        free((row_lens) as *mut c_void);
        if !ok {
            free((pixels) as *mut c_void);
            return false;
        }
        (*out_pixels) = pixels;
        return true;
    }
    let cur_pos: i64 = psd_tell(f);
    if !psd_seek(f, 0i64, 2i32) {
        free((pixels) as *mut c_void);
        return false;
    }
    let file_end: i64 = psd_tell(f);
    if (file_end <= cur_pos) || (!psd_seek(f, cur_pos, 0i32)) {
        free((pixels) as *mut c_void);
        return false;
    }
    let comp_sz64: u64 = (file_end - cur_pos) as u64;
    if comp_sz64 > ((512u64 * 1024u64) * 1024u64) {
        free((pixels) as *mut c_void);
        return false;
    }
    let comp_sz: u64 = comp_sz64;
    let plane_bytes64: u64 = (h as u64) * rb;
    let total_raw64: u64 = plane_bytes64 * (((*hdr).channels) as u64);
    if (total_raw64 == 0u64) || (total_raw64 > ((1024u64 * 1024u64) * 1024u64)) {
        free((pixels) as *mut c_void);
        return false;
    }
    let comp_buf: *mut u8 = (malloc(comp_sz)) as *mut u8;
    let raw_buf: *mut u8 = (malloc(total_raw64)) as *mut u8;
    let scratch32: *mut u8 =
        if ((comp as i32) == PSD_COMP_ZIP_PRED) && ((((*hdr).depth) as i32) == 32i32) {
            (malloc(rb)) as *mut u8
        } else {
            std::ptr::null_mut::<u8>()
        };
    if (((comp_buf).is_null()) || ((raw_buf).is_null()))
        || ((((comp as i32) == PSD_COMP_ZIP_PRED) && ((((*hdr).depth) as i32) == 32i32))
            && ((scratch32).is_null()))
    {
        free((comp_buf) as *mut c_void);
        free((raw_buf) as *mut c_void);
        free((scratch32) as *mut c_void);
        free((pixels) as *mut c_void);
        return false;
    }
    let mut ok: bool = psd_read_exact(f, (comp_buf) as *mut c_void, comp_sz);
    if ok {
        let mut written: u64 = 0u64;
        let mut consumed: u64 = 0u64;
        ok = zlib_inflate(
            comp_buf,
            comp_sz,
            raw_buf,
            total_raw64,
            std::ptr::addr_of_mut!(written),
            std::ptr::addr_of_mut!(consumed),
        );
        if ((((ok as i32) != 0) && (written == plane_bytes64)) && (need_ch > 1i32))
            && (consumed < comp_sz)
        {
            let mut off_in: u64 = consumed;
            {
                let mut ch: i32 = 1i32;
                while (ch < need_ch) && ((ok as i32) != 0) {
                    {
                        let mut ch_w: u64 = 0u64;
                        let mut ch_c: u64 = 0u64;
                        ok = (((zlib_inflate(
                            (comp_buf).wrapping_offset((off_in) as isize),
                            (comp_sz).wrapping_sub(off_in),
                            (raw_buf).wrapping_offset(((ch as u64) * plane_bytes64) as isize),
                            plane_bytes64,
                            std::ptr::addr_of_mut!(ch_w),
                            std::ptr::addr_of_mut!(ch_c),
                        )) as i32)
                            != 0)
                            && (ch_w == plane_bytes64);
                        off_in += ch_c;
                    }
                    ch += 1;
                }
            }
        } else {
            if ((ok as i32) != 0) && (written < ((need_ch as u64) * plane_bytes64)) {
                ok = false;
            }
        }
    }
    if ok {
        {
            let mut ch: i32 = 0i32;
            while ch < need_ch {
                {
                    let plane: *mut u8 =
                        (raw_buf).wrapping_offset(((ch as u64) * plane_bytes64) as isize);
                    {
                        let mut y: i32 = 0i32;
                        while y < h {
                            {
                                let row: *mut u8 =
                                    (plane).wrapping_offset(((y as u64) * rb) as isize);
                                if (comp as i32) == PSD_COMP_ZIP_PRED {
                                    unpredict_scanline(row, w, (*hdr).depth, scratch32);
                                }
                                apply_composite_row(
                                    pixels,
                                    w,
                                    y,
                                    ch,
                                    row,
                                    hdr,
                                    palette,
                                    has_palette,
                                    transparent_index,
                                    has_merged_alpha,
                                    r_off,
                                    g_off,
                                    b_off,
                                    a_off,
                                );
                            }
                            y += 1;
                        }
                    }
                }
                ch += 1;
            }
        }
    }
    free((scratch32) as *mut c_void);
    free((raw_buf) as *mut c_void);
    free((comp_buf) as *mut c_void);
    if !ok {
        free((pixels) as *mut c_void);
        return false;
    }
    (*out_pixels) = pixels;
    return true;
}

pub unsafe extern "C" fn decode_single_layer_channel(
    f: *mut _iobuf,
    chan_len: u64,
    lw: i32,
    lh: i32,
    depth: u16,
    is_psb: bool,
    out_u8: *mut u8,
    is_alpha: bool,
) -> bool {
    if ((chan_len < 2u64) || (lw <= 0i32)) || (lh <= 0i32) {
        return false;
    }
    let mut comp: u16 = 0u16;
    if !read_be16(f, std::ptr::addr_of_mut!(comp)) {
        return false;
    }
    let payload_len: u64 = (chan_len).wrapping_sub(2u64);
    let rb: u64 = psd_row_bytes(lw, depth);
    if rb == 0u64 {
        return false;
    }
    if (comp as i32) == PSD_COMP_RAW {
        if payload_len < ((lh as u64) * rb) {
            return false;
        }
        let row: *mut u8 = (malloc(rb)) as *mut u8;
        if (row).is_null() {
            return false;
        }
        let mut ok: bool = true;
        {
            let mut y: i32 = 0i32;
            'repeat1: while y < lh {
                {
                    if !psd_read_exact(f, (row) as *mut c_void, rb) {
                        ok = false;
                        break 'repeat1;
                    }
                    let dst: *mut u8 =
                        (out_u8).wrapping_offset(((y as u64) * (lw as u64)) as isize);
                    {
                        let mut x: i32 = 0i32;
                        while x < lw {
                            {
                                (*(dst).offset((x) as isize)) =
                                    sample_to_u8(row, x, depth, is_alpha);
                            }
                            x += 1;
                        }
                    }
                }
                y += 1;
            }
        }
        free((row) as *mut c_void);
        return ok;
    }
    if (comp as i32) == PSD_COMP_RLE {
        let tbl_entry: u64 = (if (is_psb as i32) != 0 { 4i32 } else { 2i32 }) as u64;
        if payload_len < ((lh as u64) * tbl_entry) {
            return false;
        }
        let rlens: *mut u32 = (malloc((lh as u64) * 4u64)) as *mut u32;
        let row: *mut u8 = (malloc(rb)) as *mut u8;
        if ((rlens).is_null()) || ((row).is_null()) {
            free((rlens) as *mut c_void);
            free((row) as *mut c_void);
            return false;
        }
        let mut ok: bool = true;
        let mut max_p: u32 = 0u32;
        {
            let mut y: i32 = 0i32;
            'repeat3: while y < lh {
                {
                    if is_psb {
                        let mut v: u32 = 0u32;
                        if !read_be32(f, std::ptr::addr_of_mut!(v)) {
                            ok = false;
                            break 'repeat3;
                        }
                        (*(rlens).offset((y) as isize)) = v;
                    } else {
                        let mut v: u16 = 0u16;
                        if !read_be16(f, std::ptr::addr_of_mut!(v)) {
                            ok = false;
                            break 'repeat3;
                        }
                        (*(rlens).offset((y) as isize)) = v as u32;
                    }
                    if (*(rlens).offset((y) as isize)) > max_p {
                        max_p = *(rlens).offset((y) as isize);
                    }
                }
                y += 1;
            }
        }
        let packed: *mut u8 = if ((ok as i32) != 0) && (max_p > 0u32) {
            (malloc(max_p as u64)) as *mut u8
        } else {
            std::ptr::null_mut::<u8>()
        };
        if (((ok as i32) != 0) && (max_p > 0u32)) && ((packed).is_null()) {
            ok = false;
        }
        {
            let mut y: i32 = 0i32;
            'repeat4: while (y < lh) && ((ok as i32) != 0) {
                {
                    if (*(rlens).offset((y) as isize)) > 0u32 {
                        if !psd_read_exact(
                            f,
                            (packed) as *mut c_void,
                            (*(rlens).offset((y) as isize)) as u64,
                        ) {
                            ok = false;
                            break 'repeat4;
                        }
                        if !unpack_packbits(packed, (*(rlens).offset((y) as isize)) as u64, row, rb)
                        {
                            ok = false;
                            break;
                        }
                    } else {
                        memset((row) as *mut c_void, 0i32, rb as usize);
                    }
                    let dst: *mut u8 =
                        (out_u8).wrapping_offset(((y as u64) * (lw as u64)) as isize);
                    {
                        let mut x: i32 = 0i32;
                        while x < lw {
                            {
                                (*(dst).offset((x) as isize)) =
                                    sample_to_u8(row, x, depth, is_alpha);
                            }
                            x += 1;
                        }
                    }
                }
                y += 1;
            }
        }
        free((packed) as *mut c_void);
        free((row) as *mut c_void);
        free((rlens) as *mut c_void);
        return ok;
    }
    if ((comp as i32) == PSD_COMP_ZIP) || ((comp as i32) == PSD_COMP_ZIP_PRED) {
        let raw_sz64: u64 = (lh as u64) * rb;
        if (payload_len > ((256u64 * 1024u64) * 1024u64))
            || (raw_sz64 > ((256u64 * 1024u64) * 1024u64))
        {
            return false;
        }
        let cbuf: *mut u8 = (malloc(payload_len)) as *mut u8;
        let rbuf: *mut u8 = (malloc(raw_sz64)) as *mut u8;
        let scratch32: *mut u8 =
            if ((comp as i32) == PSD_COMP_ZIP_PRED) && ((depth as i32) == 32i32) {
                (malloc(rb)) as *mut u8
            } else {
                std::ptr::null_mut::<u8>()
            };
        if (((cbuf).is_null()) || ((rbuf).is_null()))
            || ((((comp as i32) == PSD_COMP_ZIP_PRED) && ((depth as i32) == 32i32))
                && ((scratch32).is_null()))
        {
            free((cbuf) as *mut c_void);
            free((rbuf) as *mut c_void);
            free((scratch32) as *mut c_void);
            return false;
        }
        let mut written: u64 = 0u64;
        let ok: bool = ((((psd_read_exact(f, (cbuf) as *mut c_void, payload_len)) as i32) != 0)
            && (((zlib_inflate(
                cbuf,
                payload_len,
                rbuf,
                raw_sz64,
                std::ptr::addr_of_mut!(written),
                std::ptr::null_mut::<u64>(),
            )) as i32)
                != 0))
            && (written == raw_sz64);
        if ok {
            {
                let mut y: i32 = 0i32;
                while y < lh {
                    {
                        let row: *mut u8 = (rbuf).wrapping_offset(((y as u64) * rb) as isize);
                        if (comp as i32) == PSD_COMP_ZIP_PRED {
                            unpredict_scanline(row, lw, depth, scratch32);
                        }
                        let dst: *mut u8 =
                            (out_u8).wrapping_offset(((y as u64) * (lw as u64)) as isize);
                        {
                            let mut x: i32 = 0i32;
                            while x < lw {
                                {
                                    (*(dst).offset((x) as isize)) =
                                        sample_to_u8(row, x, depth, is_alpha);
                                }
                                x += 1;
                            }
                        }
                    }
                    y += 1;
                }
            }
        }
        free((scratch32) as *mut c_void);
        free((rbuf) as *mut c_void);
        free((cbuf) as *mut c_void);
        return ok;
    }
    return false;
}

pub unsafe extern "C" fn psd_find_layer_info_block(
    f: *mut _iobuf,
    sec4_start: i64,
    sec4_end: i64,
    is_psb: bool,
    out_li_body: *mut i64,
    out_li_end: *mut i64,
    out_has_merged_alpha: *mut bool,
) -> bool {
    (*out_li_body) = 0i64;
    (*out_li_end) = 0i64;
    (*out_has_merged_alpha) = false;
    if sec4_end <= sec4_start {
        return false;
    }
    if !psd_seek(f, sec4_start, 0i32) {
        return false;
    }
    let mut li_len: u64 = 0u64;
    if !read_be_len(f, is_psb, std::ptr::addr_of_mut!(li_len)) {
        return false;
    }
    let li_body: i64 = psd_tell(f);
    if (li_len >= 2u64) && (li_len <= ((sec4_end - li_body) as u64)) {
        let mut raw_cnt: u16 = 0u16;
        if read_be16(f, std::ptr::addr_of_mut!(raw_cnt)) {
            let scnt: i16 = raw_cnt as i16;
            (*out_has_merged_alpha) = (scnt as i32) < 0i32;
            (*out_li_body) = li_body;
            (*out_li_end) = li_body + (li_len as i64);
            return true;
        }
        return false;
    }
    if li_len > ((sec4_end - li_body) as u64) {
        return false;
    }
    if !psd_seek(f, li_body + (li_len as i64), 0i32) {
        return false;
    }
    let mut gmask_len: u32 = 0u32;
    if ((psd_tell(f) + 4i64) > sec4_end) || (!read_be32(f, std::ptr::addr_of_mut!(gmask_len))) {
        return false;
    }
    let gmask_pos: i64 = psd_tell(f);
    if (gmask_len as u64) > ((sec4_end - gmask_pos) as u64) {
        return false;
    }
    if !psd_seek(f, gmask_pos + (gmask_len as i64), 0i32) {
        return false;
    }
    while (psd_tell(f) + 12i64) <= sec4_end {
        let mut sig: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
        let mut key: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
        if (!psd_read_exact(
            f,
            (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
            4u64,
        )) || (!psd_read_exact(
            f,
            (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
            4u64,
        )) {
            break;
        }
        if (memcmp(
            (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
            (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
            4u64 as usize,
        ) != 0i32)
            && (memcmp(
                (std::ptr::addr_of_mut!(sig) as *mut u8) as *mut c_void,
                (b"8B64\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) != 0i32)
        {
            break;
        }
        let blk64: bool = ((is_psb as i32) != 0)
            && (((((((((((((memcmp(
                (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                (b"LMsk\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) == 0i32)
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Lr16\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Lr32\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Layr\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Mt16\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Mt32\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Mtrn\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"Alph\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"FMsk\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"lnk2\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"FEid\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"FXid\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32))
                || (memcmp(
                    (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                    (b"PxSD\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) == 0i32));
        let mut blen: u64 = 0u64;
        if !read_be_len(f, blk64, std::ptr::addr_of_mut!(blen)) {
            break;
        }
        let bpos: i64 = psd_tell(f);
        if blen > ((sec4_end - bpos) as u64) {
            break;
        }
        if (((memcmp(
            (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
            (b"Lr16\x00".as_ptr() as *mut i8) as *mut c_void,
            4u64 as usize,
        ) == 0i32)
            || (memcmp(
                (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                (b"Lr32\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) == 0i32))
            || (memcmp(
                (std::ptr::addr_of_mut!(key) as *mut u8) as *mut c_void,
                (b"Layr\x00".as_ptr() as *mut i8) as *mut c_void,
                4u64 as usize,
            ) == 0i32))
            && (blen >= 2u64)
        {
            let mut raw_cnt: u16 = 0u16;
            if read_be16(f, std::ptr::addr_of_mut!(raw_cnt)) {
                let scnt: i16 = raw_cnt as i16;
                (*out_has_merged_alpha) = (scnt as i32) < 0i32;
                (*out_li_body) = bpos;
                (*out_li_end) = bpos + (blen as i64);
                return true;
            }
            break;
        }
        let mut step: i64 = ((blen + 3u64) & (!3u64)) as i64;
        if (bpos + step) > sec4_end {
            step = ((blen + 1u64) & (!1u64)) as i64;
            if (bpos + step) > sec4_end {
                break;
            }
        }
        if !psd_seek(f, bpos + step, 0i32) {
            break;
        }
    }
    return false;
}

pub unsafe extern "C" fn psd_composite_layers_fallback(
    f: *mut _iobuf,
    li_body: i64,
    li_end: i64,
    hdr: *mut PsdHeader,
    output_bgra: bool,
    out_pixels: *mut *mut u8,
) -> bool {
    (*out_pixels) = std::ptr::null_mut::<u8>();
    if ((((*hdr).color_mode) as i32) == PSD_MODE_BITMAP)
        || ((((*hdr).color_mode) as i32) == PSD_MODE_INDEXED)
    {
        return false;
    }
    if (li_body <= 0i64) || (li_end <= (li_body + 2i64)) {
        return false;
    }
    let is_psb: bool = (((*hdr).version) as i32) == 2i32;
    if !psd_seek(f, li_body, 0i32) {
        return false;
    }
    let mut raw_cnt: u16 = 0u16;
    if !read_be16(f, std::ptr::addr_of_mut!(raw_cnt)) {
        return false;
    }
    let signed_cnt: i16 = raw_cnt as i16;
    let layer_cnt: i32 = if (signed_cnt as i32) < 0i32 {
        -(signed_cnt as i32)
    } else {
        signed_cnt as i32
    };
    if (layer_cnt <= 0i32) || (layer_cnt > 4096i32) {
        return false;
    }
    let layers: *mut PsdLayerRec = (calloc(layer_cnt as u64, 48u64)) as *mut PsdLayerRec;
    if (layers).is_null() {
        return false;
    }
    let mut ok: bool = true;
    {
        let mut i: i32 = 0i32;
        'repeat1: while (i < layer_cnt) && ((ok as i32) != 0) {
            {
                let mut rbuf: [u8; 18] = unsafe { std::mem::zeroed::<[u8; 18]>() };
                if !psd_read_exact(
                    f,
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8) as *mut c_void,
                    18u64,
                ) {
                    ok = false;
                    break 'repeat1;
                }
                (*(layers).offset((i) as isize)).top = (be32(
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8).wrapping_offset((0i32) as isize),
                )) as i32;
                (*(layers).offset((i) as isize)).left = (be32(
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8).wrapping_offset((4i32) as isize),
                )) as i32;
                (*(layers).offset((i) as isize)).bottom = (be32(
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8).wrapping_offset((8i32) as isize),
                )) as i32;
                (*(layers).offset((i) as isize)).right = (be32(
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8).wrapping_offset((12i32) as isize),
                )) as i32;
                (*(layers).offset((i) as isize)).num_chans = be16(
                    (std::ptr::addr_of_mut!(rbuf) as *mut u8).wrapping_offset((16i32) as isize),
                );
                if (((*(layers).offset((i) as isize)).num_chans) as i32) > 64i32 {
                    ok = false;
                    break 'repeat1;
                }
                if (((*(layers).offset((i) as isize)).num_chans) as i32) > 0i32 {
                    (*(layers).offset((i) as isize)).chans =
                        (calloc(((*(layers).offset((i) as isize)).num_chans) as u64, 16u64))
                            as *mut PsdLayerChan;
                    if ((*(layers).offset((i) as isize)).chans).is_null() {
                        ok = false;
                        break 'repeat1;
                    }
                    {
                        let mut c: u16 = 0u16;
                        'repeat2: while (c as i32)
                            < (((*(layers).offset((i) as isize)).num_chans) as i32)
                        {
                            {
                                let mut cid: u16 = 0u16;
                                let mut clen: u64 = 0u64;
                                if (!read_be16(f, std::ptr::addr_of_mut!(cid)))
                                    || (!read_be_len(f, is_psb, std::ptr::addr_of_mut!(clen)))
                                {
                                    ok = false;
                                    break 'repeat2;
                                }
                                (*((*(layers).offset((i) as isize)).chans).offset((c) as isize))
                                    .id = cid as i16;
                                (*((*(layers).offset((i) as isize)).chans).offset((c) as isize))
                                    .data_len = clen;
                            }
                            c += 1;
                        }
                    }
                    if !ok {
                        break 'repeat1;
                    }
                }
                let mut meta: [u8; 16] = unsafe { std::mem::zeroed::<[u8; 16]>() };
                if !psd_read_exact(
                    f,
                    (std::ptr::addr_of_mut!(meta) as *mut u8) as *mut c_void,
                    16u64,
                ) {
                    ok = false;
                    break 'repeat1;
                }
                if memcmp(
                    (std::ptr::addr_of_mut!(meta) as *mut u8) as *mut c_void,
                    (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
                    4u64 as usize,
                ) != 0i32
                {
                    ok = false;
                    break 'repeat1;
                }
                (*(layers).offset((i) as isize)).opacity = meta[8];
                (*(layers).offset((i) as isize)).flags = meta[10];
                (*(layers).offset((i) as isize)).visible =
                    ((((*(layers).offset((i) as isize)).flags) as i32) & 2i32) == 0i32;
                let extra_len: u32 = be32(
                    (std::ptr::addr_of_mut!(meta) as *mut u8).wrapping_offset((12i32) as isize),
                );
                let extra_start: i64 = psd_tell(f);
                let extra_end: i64 = extra_start + (extra_len as i64);
                if extra_end > li_end {
                    ok = false;
                    break 'repeat1;
                }
                let mut mask_len: u32 = 0u32;
                let mut blend_len: u32 = 0u32;
                if ((((extra_len >= 8u32)
                    && (((read_be32(f, std::ptr::addr_of_mut!(mask_len))) as i32) != 0))
                    && (((psd_seek(f, mask_len as i64, 1i32)) as i32) != 0))
                    && (((read_be32(f, std::ptr::addr_of_mut!(blend_len))) as i32) != 0))
                    && (((psd_seek(f, blend_len as i64, 1i32)) as i32) != 0)
                {
                    let mut lname_len: u8 = 0u8;
                    if (psd_tell(f) < extra_end)
                        && (((psd_read_exact(
                            f,
                            (std::ptr::addr_of_mut!(lname_len)) as *mut c_void,
                            1u64,
                        )) as i32)
                            != 0)
                    {
                        let pad: i64 = (((1i64 + (lname_len as i64)) + 3i64) & (!3i64)) - 1i64;
                        if psd_seek(f, pad, 1i32) {
                            while (psd_tell(f) + 12i64) <= extra_end {
                                let mut bsig: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
                                let mut bkey: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
                                let mut blen: u32 = 0u32;
                                if (!psd_read_exact(
                                    f,
                                    (std::ptr::addr_of_mut!(bsig) as *mut u8) as *mut c_void,
                                    4u64,
                                )) || (!psd_read_exact(
                                    f,
                                    (std::ptr::addr_of_mut!(bkey) as *mut u8) as *mut c_void,
                                    4u64,
                                )) {
                                    break;
                                }
                                if (memcmp(
                                    (std::ptr::addr_of_mut!(bsig) as *mut u8) as *mut c_void,
                                    (b"8BIM\x00".as_ptr() as *mut i8) as *mut c_void,
                                    4u64 as usize,
                                ) != 0i32)
                                    && (memcmp(
                                        (std::ptr::addr_of_mut!(bsig) as *mut u8) as *mut c_void,
                                        (b"8B64\x00".as_ptr() as *mut i8) as *mut c_void,
                                        4u64 as usize,
                                    ) != 0i32)
                                {
                                    break;
                                }
                                let is_64_blk: bool = ((is_psb as i32) != 0)
                                    && (((((((((((((memcmp(
                                        (std::ptr::addr_of_mut!(bkey) as *mut u8) as *mut c_void,
                                        (b"LMsk\x00".as_ptr() as *mut i8) as *mut c_void,
                                        4u64 as usize,
                                    ) == 0i32)
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Lr16\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Lr32\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Layr\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Mt16\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Mt32\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Mtrn\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"Alph\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"FMsk\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"lnk2\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"FEid\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"FXid\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32))
                                        || (memcmp(
                                            (std::ptr::addr_of_mut!(bkey) as *mut u8)
                                                as *mut c_void,
                                            (b"PxSD\x00".as_ptr() as *mut i8) as *mut c_void,
                                            4u64 as usize,
                                        ) == 0i32));
                                let mut blen64: u64 = 0u64;
                                if !read_be_len(f, is_64_blk, std::ptr::addr_of_mut!(blen64)) {
                                    break;
                                }
                                let bpos: i64 = psd_tell(f);
                                if ((memcmp(
                                    (std::ptr::addr_of_mut!(bkey) as *mut u8) as *mut c_void,
                                    (b"lsct\x00".as_ptr() as *mut i8) as *mut c_void,
                                    4u64 as usize,
                                ) == 0i32)
                                    || (memcmp(
                                        (std::ptr::addr_of_mut!(bkey) as *mut u8) as *mut c_void,
                                        (b"lsdk\x00".as_ptr() as *mut i8) as *mut c_void,
                                        4u64 as usize,
                                    ) == 0i32))
                                    && (blen64 >= 4u64)
                                {
                                    if read_be32(f, std::ptr::addr_of_mut!(blen)) {
                                        (*(layers).offset((i) as isize)).divider_type = blen as i32;
                                    }
                                }
                                let bnext: i64 = bpos + (((blen64 + 1u64) & (!1u64)) as i64);
                                if bnext > extra_end {
                                    break;
                                }
                                if !psd_seek(f, bnext, 0i32) {
                                    break;
                                }
                            }
                        }
                    }
                }
                if !psd_seek(f, extra_end, 0i32) {
                    ok = false;
                    break 'repeat1;
                }
            }
            i += 1;
        }
    }
    if ok {
        let mut hidden_depth: i32 = 0i32;
        {
            let mut i: i32 = layer_cnt - 1i32;
            while i >= 0i32 {
                {
                    if ((*(layers).offset((i) as isize)).divider_type == 1i32)
                        || ((*(layers).offset((i) as isize)).divider_type == 2i32)
                    {
                        if (!(*(layers).offset((i) as isize)).visible) || (hidden_depth > 0i32) {
                            hidden_depth += 1;
                        }
                    } else {
                        if (*(layers).offset((i) as isize)).divider_type == 3i32 {
                            if hidden_depth > 0i32 {
                                hidden_depth -= 1;
                            }
                        } else {
                            if hidden_depth > 0i32 {
                                (*(layers).offset((i) as isize)).visible = false;
                            }
                        }
                    }
                }
                i -= 1;
            }
        }
    }
    let doc_w: i32 = (*hdr).width;
    let doc_h: i32 = (*hdr).height;
    let canvas: *mut u8 = if (ok as i32) != 0 {
        (calloc((doc_w as u64) * (doc_h as u64), 4u64)) as *mut u8
    } else {
        std::ptr::null_mut::<u8>()
    };
    if (canvas).is_null() {
        ok = false;
    }
    let r_off: i32 = if (output_bgra as i32) != 0 {
        2i32
    } else {
        0i32
    };
    let g_off: i32 = 1i32;
    let b_off: i32 = if (output_bgra as i32) != 0 {
        0i32
    } else {
        2i32
    };
    let a_off: i32 = 3i32;
    let mut rendered_layers: i32 = 0i32;
    {
        let mut i: i32 = 0i32;
        while (i < layer_cnt) && ((ok as i32) != 0) {
            {
                let lr: *mut PsdLayerRec =
                    (std::ptr::addr_of_mut!((*(layers).offset((i) as isize))));
                let lw64: i64 = (((*lr).right) as i64) - (((*lr).left) as i64);
                let lh64: i64 = (((*lr).bottom) as i64) - (((*lr).top) as i64);
                let want: bool = (((((((((((*lr).visible) as i32) != 0)
                    && ((((*lr).opacity) as i32) > 0i32))
                    && ((*lr).divider_type == 0i32))
                    && (((((*lr).flags) as i32) & 16i32) == 0i32))
                    && (lw64 > 0i64))
                    && (lh64 > 0i64))
                    && (lw64 <= 300000i64))
                    && (lh64 <= 300000i64))
                    && (((lw64 as u64) * (lh64 as u64)) <= ((256u64 * 1024u64) * 1024u64));
                let lw: i32 = if (want as i32) != 0 {
                    lw64 as i32
                } else {
                    0i32
                };
                let lh: i32 = if (want as i32) != 0 {
                    lh64 as i32
                } else {
                    0i32
                };
                let mut ch_buf: [*mut u8; 5] = [
                    std::ptr::null_mut::<u8>(),
                    std::ptr::null_mut::<u8>(),
                    std::ptr::null_mut::<u8>(),
                    std::ptr::null_mut::<u8>(),
                    std::ptr::null_mut::<u8>(),
                ];
                {
                    let mut c: u16 = 0u16;
                    'repeat5: while (c as i32) < (((*lr).num_chans) as i32) {
                        {
                            let cstart: i64 = psd_tell(f);
                            let cend: i64 =
                                cstart + (((*((*lr).chans).offset((c) as isize)).data_len) as i64);
                            if cend > li_end {
                                ok = false;
                                break 'repeat5;
                            }
                            let mut slot: i32 = -1i32;
                            if want {
                                if (((*((*lr).chans).offset((c) as isize)).id) as i32) == (-1i32) {
                                    slot = 4i32;
                                } else {
                                    if ((((*((*lr).chans).offset((c) as isize)).id) as i32) >= 0i32)
                                        && ((((*((*lr).chans).offset((c) as isize)).id) as i32)
                                            <= 3i32)
                                    {
                                        slot = ((*((*lr).chans).offset((c) as isize)).id) as i32;
                                    }
                                }
                            }
                            if (slot >= 0i32) && ((ch_buf[slot as usize]).is_null()) {
                                ch_buf[slot as usize] =
                                    (malloc((lw as u64) * (lh as u64))) as *mut u8;
                                if !(ch_buf[slot as usize]).is_null() {
                                    let is_a: bool = (slot == 4i32)
                                        || ((((*hdr).color_mode) as i32) == PSD_MODE_LAB);
                                    if !decode_single_layer_channel(
                                        f,
                                        (*((*lr).chans).offset((c) as isize)).data_len,
                                        lw,
                                        lh,
                                        (*hdr).depth,
                                        is_psb,
                                        ch_buf[slot as usize],
                                        is_a,
                                    ) {
                                        free((ch_buf[slot as usize]) as *mut c_void);
                                        ch_buf[slot as usize] = std::ptr::null_mut::<u8>();
                                    }
                                }
                            }
                            if !psd_seek(f, cend, 0i32) {
                                ok = false;
                                break 'repeat5;
                            }
                        }
                        c += 1;
                    }
                }
                if (((ok as i32) != 0) && ((want as i32) != 0)) && (!(ch_buf[0]).is_null()) {
                    let y0: i32 = if (*lr).top < 0i32 { 0i32 } else { (*lr).top };
                    let y1: i32 = if (*lr).bottom > doc_h {
                        doc_h
                    } else {
                        (*lr).bottom
                    };
                    let x0: i32 = if (*lr).left < 0i32 { 0i32 } else { (*lr).left };
                    let x1: i32 = if (*lr).right > doc_w {
                        doc_w
                    } else {
                        (*lr).right
                    };
                    {
                        let mut dy: i32 = y0;
                        while dy < y1 {
                            {
                                let sy: i32 = dy - (*lr).top;
                                let srow: u64 = (sy as u64) * (lw as u64);
                                let drow: *mut u8 = (canvas).wrapping_offset(
                                    (((dy as u64) * (doc_w as u64)) * 4u64) as isize,
                                );
                                {
                                    let mut dx: i32 = x0;
                                    while dx < x1 {
                                        'step7: {
                                            let si: u64 = srow + ((dx - (*lr).left) as u64);
                                            let mut sr: u8 = 0u8;
                                            let mut sg: u8 = 0u8;
                                            let mut sb: u8 = 0u8;
                                            if ((((*hdr).color_mode) as i32) == PSD_MODE_RGB)
                                                || ((((*hdr).color_mode) as i32)
                                                    == PSD_MODE_MULTICHANNEL)
                                            {
                                                sr = *(ch_buf[0]).offset((si) as isize);
                                                sg = (if !(ch_buf[1]).is_null() {
                                                    (*(ch_buf[1]).offset((si) as isize)) as i32
                                                } else {
                                                    sr as i32
                                                })
                                                    as u8;
                                                sb = (if !(ch_buf[2]).is_null() {
                                                    (*(ch_buf[2]).offset((si) as isize)) as i32
                                                } else {
                                                    sr as i32
                                                })
                                                    as u8;
                                            } else {
                                                if (((*hdr).color_mode) as i32) == PSD_MODE_CMYK {
                                                    let cv: u8 = *(ch_buf[0]).offset((si) as isize);
                                                    let mv: u8 = (if !(ch_buf[1]).is_null() {
                                                        (*(ch_buf[1]).offset((si) as isize)) as i32
                                                    } else {
                                                        255i32
                                                    })
                                                        as u8;
                                                    let yv: u8 = (if !(ch_buf[2]).is_null() {
                                                        (*(ch_buf[2]).offset((si) as isize)) as i32
                                                    } else {
                                                        255i32
                                                    })
                                                        as u8;
                                                    let kv: u8 = (if !(ch_buf[3]).is_null() {
                                                        (*(ch_buf[3]).offset((si) as isize)) as i32
                                                    } else {
                                                        255i32
                                                    })
                                                        as u8;
                                                    sr = ((((cv as u32) * (kv as u32)) + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                    sg = ((((mv as u32) * (kv as u32)) + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                    sb = ((((yv as u32) * (kv as u32)) + 127u32)
                                                        / 255u32)
                                                        as u8;
                                                } else {
                                                    if (((*hdr).color_mode) as i32) == PSD_MODE_LAB
                                                    {
                                                        lab_u8_to_rgb8(
                                                            *(ch_buf[0]).offset((si) as isize),
                                                            (if !(ch_buf[1]).is_null() {
                                                                (*(ch_buf[1]).offset((si) as isize))
                                                                    as i32
                                                            } else {
                                                                128i32
                                                            })
                                                                as u8,
                                                            (if !(ch_buf[2]).is_null() {
                                                                (*(ch_buf[2]).offset((si) as isize))
                                                                    as i32
                                                            } else {
                                                                128i32
                                                            })
                                                                as u8,
                                                            std::ptr::addr_of_mut!(sr),
                                                            std::ptr::addr_of_mut!(sg),
                                                            std::ptr::addr_of_mut!(sb),
                                                        );
                                                    } else {
                                                        sr = {
                                                            let value = {
                                                                let value = *(ch_buf[0])
                                                                    .offset((si) as isize);
                                                                sb = value;
                                                                value
                                                            };
                                                            sg = value;
                                                            value
                                                        };
                                                    }
                                                }
                                            }
                                            let mut sa: u32 = if !(ch_buf[4]).is_null() {
                                                (*(ch_buf[4]).offset((si) as isize)) as u32
                                            } else {
                                                255u32
                                            };
                                            sa =
                                                ((sa * (((*lr).opacity) as u32)) + 127u32) / 255u32;
                                            if sa == 0u32 {
                                                break 'step7;
                                            }
                                            let dp: *mut u8 = (drow)
                                                .wrapping_offset(((dx as u64) * 4u64) as isize);
                                            if sa == 255u32 {
                                                (*(dp).offset((r_off) as isize)) = sr;
                                                (*(dp).offset((g_off) as isize)) = sg;
                                                (*(dp).offset((b_off) as isize)) = sb;
                                                (*(dp).offset((a_off) as isize)) = 255u8;
                                            } else {
                                                let da: u32 =
                                                    (*(dp).offset((a_off) as isize)) as u32;
                                                let inv_sa: u32 = (255u32).wrapping_sub(sa);
                                                let out_a: u32 =
                                                    sa + (((da * inv_sa) + 127u32) / 255u32);
                                                if out_a > 0u32 {
                                                    let dr_p: u32 =
                                                        ((*(dp).offset((r_off) as isize)) as u32)
                                                            * da;
                                                    let dg_p: u32 =
                                                        ((*(dp).offset((g_off) as isize)) as u32)
                                                            * da;
                                                    let db_p: u32 =
                                                        ((*(dp).offset((b_off) as isize)) as u32)
                                                            * da;
                                                    let nr: u32 = (((((sr as u32) * sa) * 255u32)
                                                        + (dr_p * inv_sa))
                                                        + (127u32 * out_a))
                                                        / (255u32 * out_a);
                                                    let ng: u32 = (((((sg as u32) * sa) * 255u32)
                                                        + (dg_p * inv_sa))
                                                        + (127u32 * out_a))
                                                        / (255u32 * out_a);
                                                    let nb: u32 = (((((sb as u32) * sa) * 255u32)
                                                        + (db_p * inv_sa))
                                                        + (127u32 * out_a))
                                                        / (255u32 * out_a);
                                                    (*(dp).offset((r_off) as isize)) =
                                                        (if nr > 255u32 {
                                                            255i32
                                                        } else {
                                                            (nr as u8) as i32
                                                        })
                                                            as u8;
                                                    (*(dp).offset((g_off) as isize)) =
                                                        (if ng > 255u32 {
                                                            255i32
                                                        } else {
                                                            (ng as u8) as i32
                                                        })
                                                            as u8;
                                                    (*(dp).offset((b_off) as isize)) =
                                                        (if nb > 255u32 {
                                                            255i32
                                                        } else {
                                                            (nb as u8) as i32
                                                        })
                                                            as u8;
                                                    (*(dp).offset((a_off) as isize)) =
                                                        (if out_a > 255u32 {
                                                            255i32
                                                        } else {
                                                            (out_a as u8) as i32
                                                        })
                                                            as u8;
                                                }
                                            }
                                        }
                                        dx += 1;
                                    }
                                }
                            }
                            dy += 1;
                        }
                    }
                    rendered_layers += 1;
                }
                {
                    let mut s: i32 = 0i32;
                    while s < 5i32 {
                        {
                            free((ch_buf[s as usize]) as *mut c_void);
                        }
                        s += 1;
                    }
                }
            }
            i += 1;
        }
    }
    {
        let mut i: i32 = 0i32;
        while i < layer_cnt {
            {
                free(((*(layers).offset((i) as isize)).chans) as *mut c_void);
            }
            i += 1;
        }
    }
    free((layers) as *mut c_void);
    if (!ok) || (rendered_layers == 0i32) {
        free((canvas) as *mut c_void);
        return false;
    }
    let total_px: u64 = (doc_w as u64) * (doc_h as u64);
    {
        let mut i: u64 = 0u64;
        while i < total_px {
            {
                let p: *mut u8 = (canvas).wrapping_offset((i * 4u64) as isize);
                let a: u32 = (*(p).offset((a_off) as isize)) as u32;
                if a < 255u32 {
                    let inv: u32 = (255u32).wrapping_sub(a);
                    (*(p).offset((r_off) as isize)) =
                        ((((((*(p).offset((r_off) as isize)) as u32) * a) + (255u32 * inv))
                            + 127u32)
                            / 255u32) as u8;
                    (*(p).offset((g_off) as isize)) =
                        ((((((*(p).offset((g_off) as isize)) as u32) * a) + (255u32 * inv))
                            + 127u32)
                            / 255u32) as u8;
                    (*(p).offset((b_off) as isize)) =
                        ((((((*(p).offset((b_off) as isize)) as u32) * a) + (255u32 * inv))
                            + 127u32)
                            / 255u32) as u8;
                }
            }
            i += 1;
        }
    }
    (*out_pixels) = canvas;
    return true;
}

pub unsafe extern "C" fn xpsd_read_dimensions_fp(
    f: *mut _iobuf,
    out_w: *mut i32,
    out_h: *mut i32,
) -> bool {
    if !(out_w).is_null() {
        (*out_w) = 0i32;
    }
    if !(out_h).is_null() {
        (*out_h) = 0i32;
    }
    let mut hdr: PsdHeader = unsafe { std::mem::zeroed::<PsdHeader>() };
    if !psd_read_header(f, std::ptr::addr_of_mut!(hdr)) {
        return false;
    }
    if !(out_w).is_null() {
        (*out_w) = hdr.width;
    }
    if !(out_h).is_null() {
        (*out_h) = hdr.height;
    }
    return true;
}

pub unsafe extern "C" fn xpsd_extract_thumb_jpeg_fp(
    f: *mut _iobuf,
    out_len: *mut u64,
    out_orig_w: *mut i32,
    out_orig_h: *mut i32,
    out_thumb_w: *mut i32,
    out_thumb_h: *mut i32,
    out_bgr_swap: *mut bool,
) -> *mut u8 {
    if !(out_len).is_null() {
        (*out_len) = 0u64;
    }
    if !(out_orig_w).is_null() {
        (*out_orig_w) = 0i32;
    }
    if !(out_orig_h).is_null() {
        (*out_orig_h) = 0i32;
    }
    if !(out_thumb_w).is_null() {
        (*out_thumb_w) = 0i32;
    }
    if !(out_thumb_h).is_null() {
        (*out_thumb_h) = 0i32;
    }
    if !(out_bgr_swap).is_null() {
        (*out_bgr_swap) = false;
    }
    let mut hdr: PsdHeader = unsafe { std::mem::zeroed::<PsdHeader>() };
    if !psd_read_header(f, std::ptr::addr_of_mut!(hdr)) {
        return std::ptr::null_mut::<u8>();
    }
    if !(out_orig_w).is_null() {
        (*out_orig_w) = hdr.width;
    }
    if !(out_orig_h).is_null() {
        (*out_orig_h) = hdr.height;
    }
    if !psd_seek(f, 0i64, 2i32) {
        return std::ptr::null_mut::<u8>();
    }
    let file_size: i64 = psd_tell(f);
    if (file_size < 38i64) || (!psd_seek(f, 26i64, 0i32)) {
        return std::ptr::null_mut::<u8>();
    }
    let mut cm_len: u32 = 0u32;
    if !read_be32(f, std::ptr::addr_of_mut!(cm_len)) {
        return std::ptr::null_mut::<u8>();
    }
    let cm_pos: i64 = psd_tell(f);
    if (cm_len as u64) > ((file_size - cm_pos) as u64) {
        return std::ptr::null_mut::<u8>();
    }
    if !psd_seek(f, cm_pos + (cm_len as i64), 0i32) {
        return std::ptr::null_mut::<u8>();
    }
    let mut res_len: u32 = 0u32;
    if (!read_be32(f, std::ptr::addr_of_mut!(res_len))) || (res_len == 0u32) {
        return std::ptr::null_mut::<u8>();
    }
    let res_pos: i64 = psd_tell(f);
    if (res_len as u64) > ((file_size - res_pos) as u64) {
        return std::ptr::null_mut::<u8>();
    }
    let res_end: i64 = res_pos + (res_len as i64);
    let mut res: PsdResources = unsafe { std::mem::zeroed::<PsdResources>() };
    if !psd_parse_resources(f, res_end, std::ptr::addr_of_mut!(res)) {
        return std::ptr::null_mut::<u8>();
    }
    if (res.thumb_jpeg_len < 64u64) || (res.thumb_jpeg_len > (((16u32 * 1024u32) * 1024u32) as u64))
    {
        return std::ptr::null_mut::<u8>();
    }
    if !psd_seek(f, res.thumb_jpeg_off, 0i32) {
        return std::ptr::null_mut::<u8>();
    }
    let jpeg: *mut u8 = (malloc(res.thumb_jpeg_len)) as *mut u8;
    if (jpeg).is_null() {
        return std::ptr::null_mut::<u8>();
    }
    if !psd_read_exact(f, (jpeg) as *mut c_void, res.thumb_jpeg_len) {
        free((jpeg) as *mut c_void);
        return std::ptr::null_mut::<u8>();
    }
    if !(out_len).is_null() {
        (*out_len) = res.thumb_jpeg_len;
    }
    if !(out_thumb_w).is_null() {
        (*out_thumb_w) = res.thumb_w;
    }
    if !(out_thumb_h).is_null() {
        (*out_thumb_h) = res.thumb_h;
    }
    if !(out_bgr_swap).is_null() {
        (*out_bgr_swap) = res.thumb_bgr_swap;
    }
    return jpeg;
}

pub unsafe extern "C" fn xpsd_decode_fp(
    f: *mut _iobuf,
    output_bgra: bool,
    out_w: *mut i32,
    out_h: *mut i32,
    out_pixels: *mut *mut u8,
) -> bool {
    if !(out_w).is_null() {
        (*out_w) = 0i32;
    }
    if !(out_h).is_null() {
        (*out_h) = 0i32;
    }
    if !(out_pixels).is_null() {
        (*out_pixels) = std::ptr::null_mut::<u8>();
    }
    if ((f).is_null()) || ((out_pixels).is_null()) {
        return false;
    }
    let mut hdr: PsdHeader = unsafe { std::mem::zeroed::<PsdHeader>() };
    if !psd_read_header(f, std::ptr::addr_of_mut!(hdr)) {
        return false;
    }
    if !psd_seek(f, 0i64, 2i32) {
        return false;
    }
    let file_size: i64 = psd_tell(f);
    if (file_size < 38i64) || (!psd_seek(f, 26i64, 0i32)) {
        return false;
    }
    let mut cm_len: u32 = 0u32;
    if !read_be32(f, std::ptr::addr_of_mut!(cm_len)) {
        return false;
    }
    let cm_pos: i64 = psd_tell(f);
    if (cm_len as u64) > ((file_size - cm_pos) as u64) {
        return false;
    }
    let mut palette: [u8; 768] = unsafe { std::mem::zeroed::<[u8; 768]>() };
    let mut has_palette: bool = false;
    if (((hdr.color_mode) as i32) == PSD_MODE_INDEXED) && (cm_len == 768u32) {
        if !psd_read_exact(
            f,
            (std::ptr::addr_of_mut!(palette) as *mut u8) as *mut c_void,
            768u64,
        ) {
            return false;
        }
        has_palette = true;
    } else {
        if cm_len > 0u32 {
            if !psd_seek(f, cm_pos + (cm_len as i64), 0i32) {
                return false;
            }
        }
    }
    let mut res_len: u32 = 0u32;
    if !read_be32(f, std::ptr::addr_of_mut!(res_len)) {
        return false;
    }
    let res_pos: i64 = psd_tell(f);
    if (res_len as u64) > ((file_size - res_pos) as u64) {
        return false;
    }
    let mut res: PsdResources = unsafe { std::mem::zeroed::<PsdResources>() };
    memset(
        (std::ptr::addr_of_mut!(res)) as *mut c_void,
        0i32,
        40u64 as usize,
    );
    res.has_real_merged_data = true;
    res.transparent_index = -1i32;
    if res_len > 0u32 {
        if !psd_parse_resources(f, res_pos + (res_len as i64), std::ptr::addr_of_mut!(res)) {
            return false;
        }
    }
    let is_psb: bool = ((hdr.version) as i32) == 2i32;
    let mut lm_len: u64 = 0u64;
    if !read_be_len(f, is_psb, std::ptr::addr_of_mut!(lm_len)) {
        return false;
    }
    let sec4_start: i64 = psd_tell(f);
    if lm_len > ((file_size - sec4_start) as u64) {
        return false;
    }
    let sec4_end: i64 = sec4_start + (lm_len as i64);
    let mut has_merged_alpha: bool = false;
    let mut li_body: i64 = 0i64;
    let mut li_end: i64 = 0i64;
    let mut has_li: bool = false;
    if lm_len > 0u64 {
        has_li = psd_find_layer_info_block(
            f,
            sec4_start,
            sec4_end,
            is_psb,
            std::ptr::addr_of_mut!(li_body),
            std::ptr::addr_of_mut!(li_end),
            std::ptr::addr_of_mut!(has_merged_alpha),
        );
    }
    let mut pixels: *mut u8 = std::ptr::null_mut::<u8>();
    if (!res.has_real_merged_data) && ((has_li as i32) != 0) {
        if psd_composite_layers_fallback(
            f,
            li_body,
            li_end,
            std::ptr::addr_of_mut!(hdr),
            output_bgra,
            std::ptr::addr_of_mut!(pixels),
        ) {
            if !(out_w).is_null() {
                (*out_w) = hdr.width;
            }
            if !(out_h).is_null() {
                (*out_h) = hdr.height;
            }
            (*out_pixels) = pixels;
            return true;
        }
    }
    if (sec4_end < file_size) && (((psd_seek(f, sec4_end, 0i32)) as i32) != 0) {
        if psd_decode_composite(
            f,
            std::ptr::addr_of_mut!(hdr),
            std::ptr::addr_of_mut!(palette) as *mut u8,
            has_palette,
            res.transparent_index,
            has_merged_alpha,
            output_bgra,
            std::ptr::addr_of_mut!(pixels),
        ) {
            if !(out_w).is_null() {
                (*out_w) = hdr.width;
            }
            if !(out_h).is_null() {
                (*out_h) = hdr.height;
            }
            (*out_pixels) = pixels;
            return true;
        }
    }
    if ((has_li as i32) != 0)
        && (((psd_composite_layers_fallback(
            f,
            li_body,
            li_end,
            std::ptr::addr_of_mut!(hdr),
            output_bgra,
            std::ptr::addr_of_mut!(pixels),
        )) as i32)
            != 0)
    {
        if !(out_w).is_null() {
            (*out_w) = hdr.width;
        }
        if !(out_h).is_null() {
            (*out_h) = hdr.height;
        }
        (*out_pixels) = pixels;
        return true;
    }
    return false;
}

#[cfg(test)]
#[test]
fn packed_rows_require_complete_runs() {
    let mut row = [0; 4];
    assert_eq!(unpack_row(&[0, 9, 254, 8], &mut row), Some(()));
    assert_eq!(row, [9, 8, 8, 8]);
    assert!(unpack_row(&[252, 8], &mut row).is_none());
    assert!(unpack_row(&[3, 1, 2, 3], &mut row).is_none());
    assert!(unpack_row(&[128], &mut row).is_none());
}
