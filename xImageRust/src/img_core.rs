use super::*;
pub static mut g_supported_exts: [*mut u16; 50] = [
    (windows_sys::w!(".bmp") as *mut u16),
    (windows_sys::w!(".dib") as *mut u16),
    (windows_sys::w!(".jpg") as *mut u16),
    (windows_sys::w!(".jpeg") as *mut u16),
    (windows_sys::w!(".jpe") as *mut u16),
    (windows_sys::w!(".jfif") as *mut u16),
    (windows_sys::w!(".heic") as *mut u16),
    (windows_sys::w!(".heif") as *mut u16),
    (windows_sys::w!(".webp") as *mut u16),
    (windows_sys::w!(".gif") as *mut u16),
    (windows_sys::w!(".jxl") as *mut u16),
    (windows_sys::w!(".png") as *mut u16),
    (windows_sys::w!(".pcx") as *mut u16),
    (windows_sys::w!(".pdf") as *mut u16),
    (windows_sys::w!(".psd") as *mut u16),
    (windows_sys::w!(".psb") as *mut u16),
    (windows_sys::w!(".eps") as *mut u16),
    (windows_sys::w!(".svg") as *mut u16),
    (windows_sys::w!(".tif") as *mut u16),
    (windows_sys::w!(".tiff") as *mut u16),
    (windows_sys::w!(".wmf") as *mut u16),
    (windows_sys::w!(".emf") as *mut u16),
    (windows_sys::w!(".ico") as *mut u16),
    (windows_sys::w!(".cur") as *mut u16),
    (windows_sys::w!(".tga") as *mut u16),
    (windows_sys::w!(".avif") as *mut u16),
    (windows_sys::w!(".jp2") as *mut u16),
    (windows_sys::w!(".wdp") as *mut u16),
    (windows_sys::w!(".jxr") as *mut u16),
    (windows_sys::w!(".dds") as *mut u16),
    (windows_sys::w!(".ppm") as *mut u16),
    (windows_sys::w!(".pgm") as *mut u16),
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

pub unsafe extern "C" fn ximg_is_supported_file(path: *mut u16) -> bool {
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return false;
    }
    let ext: *mut u16 = PathFindExtensionW(path);
    if ((ext).is_null()) || (!((*(ext).offset((0i32) as isize)) != 0)) {
        return false;
    }
    {
        let mut i: i32 = 0i32;
        while !(g_supported_exts[i as usize]).is_null() {
            {
                if _wcsicmp(ext, g_supported_exts[i as usize]) == 0i32 {
                    return true;
                }
            }
            i += 1;
        }
    }
    return false;
}

// Only the translated Windows code uses raw handles. Storage and pixel
// operations live in image.rs, which forbids unsafe code.
pub fn image_handle(image: Option<XImage>) -> *mut XImage {
    image.map_or(std::ptr::null_mut(), |image| Box::into_raw(Box::new(image)))
}
pub fn ximg_create(w: i32, h: i32) -> *mut XImage {
    image_handle(XImage::new(w, h))
}
pub unsafe fn ximg_clone(src: *mut XImage) -> *mut XImage {
    image_handle(src.as_ref().and_then(XImage::duplicate))
}
/// Takes ownership of a handle returned by image_handle exactly once.
pub unsafe fn ximg_free(img: *mut XImage) {
    if !img.is_null() {
        drop(Box::from_raw(img));
    }
}

pub unsafe extern "C" fn create_wic_factory() -> *mut IWICImagingFactory {
    let mut factory: *mut IWICImagingFactory = std::ptr::null_mut::<IWICImagingFactory>();
    let hr: i32 = CoCreateInstance(
        std::ptr::addr_of_mut!(CLSID_WICImagingFactory2),
        std::ptr::null_mut::<IUnknown>(),
        CLSCTX_INPROC_SERVER as u32,
        std::ptr::addr_of_mut!(IID_IWICImagingFactory),
        (std::ptr::addr_of_mut!(factory)) as *mut *mut c_void,
    );
    return if hr >= 0i32 {
        factory
    } else {
        std::ptr::null_mut::<IWICImagingFactory>()
    };
}

pub unsafe extern "C" fn xfile_stage(path: *mut u16, tmp: *mut u16) -> *mut _iobuf {
    let mut dir: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let n: u32 = GetFullPathNameW(
        path,
        260u32,
        std::ptr::addr_of_mut!(dir) as *mut u16,
        std::ptr::null_mut::<*mut u16>(),
    );
    if (((!(n != 0)) || (n >= 260u32))
        || (!(PathRemoveFileSpecW(std::ptr::addr_of_mut!(dir) as *mut u16) != 0)))
        || (!(GetTempFileNameW(
            std::ptr::addr_of_mut!(dir) as *mut u16,
            (windows_sys::w!("xim") as *mut u16),
            0u32,
            tmp,
        ) != 0))
    {
        return std::ptr::null_mut::<_iobuf>();
    }
    let f: *mut _iobuf = _wfopen(tmp, (windows_sys::w!("wb") as *mut u16));
    if (f).is_null() {
        DeleteFileW(tmp);
    }
    return f;
}

pub unsafe extern "C" fn xfile_finish(
    f: *mut _iobuf,
    tmp: *mut u16,
    path: *mut u16,
    mut ok: bool,
    replace: bool,
) -> bool {
    if (f).is_null() {
        return false;
    }
    ok = ((((ok as i32) != 0) && (!(ferror(f) != 0))) && (fflush(f) == 0i32))
        && (_commit(_fileno(f)) == 0i32);
    if fclose(f) != 0i32 {
        ok = false;
    }
    let flags: u32 = (8i32 | (if (replace as i32) != 0 { 1i32 } else { 0i32 })) as u32;
    if ((ok as i32) != 0) && (MoveFileExW(tmp, path, flags) != 0) {
        return true;
    }
    DeleteFileW(tmp);
    return false;
}

// SAFETY: The UI supplies a NUL-terminated UTF-16 file name valid for the call.
pub(super) unsafe fn open_image_file(path: *mut u16) -> Option<std::io::BufReader<std::fs::File>> {
    use std::os::windows::ffi::OsStringExt;
    if path.is_null() {
        return None;
    }
    let wide = std::slice::from_raw_parts(path, wcslen(path) as usize);
    let file = std::fs::File::open(std::ffi::OsString::from_wide(wide)).ok()?;
    Some(std::io::BufReader::new(file))
}
pub unsafe fn load_tga_native(path: *mut u16) -> *mut XImage {
    image_handle(open_image_file(path).and_then(image::decode_tga))
}
pub unsafe fn load_pcx_native(path: *mut u16) -> *mut XImage {
    image_handle(open_image_file(path).and_then(image::decode_pcx))
}
pub unsafe extern "C" fn save_tga_native(img: *mut XImage, path: *mut u16, replace: bool) -> bool {
    if ((*img).width > 65535i32) || ((*img).height > 65535i32) {
        return false;
    }
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let f: *mut _iobuf = xfile_stage(path, std::ptr::addr_of_mut!(tmp) as *mut u16);
    if (f).is_null() {
        return false;
    }
    let mut hdr: [u8; 18] = unsafe { std::mem::zeroed::<[u8; 18]>() };
    hdr[2] = 2u8;
    hdr[12] = ((*img).width & 255i32) as u8;
    hdr[13] = (((*img).width >> 8i32) & 255i32) as u8;
    hdr[14] = ((*img).height & 255i32) as u8;
    hdr[15] = (((*img).height >> 8i32) & 255i32) as u8;
    hdr[16] = 32u8;
    hdr[17] = 40u8;
    let size: u64 = (((*img).stride) as u64) * (((*img).height) as u64);
    let ok: bool = (fwrite(
        (std::ptr::addr_of_mut!(hdr) as *mut u8) as *mut c_void,
        1u64,
        18u64,
        f,
    ) == 18u64)
        && (fwrite(
            ((*img).bytes().as_ptr().cast_mut()) as *mut c_void,
            1u64,
            size,
            f,
        ) == size);
    return xfile_finish(
        f,
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        path,
        ok,
        replace,
    );
}

pub unsafe extern "C" fn is_psd_ext(ext: *mut u16) -> bool {
    return (!(ext).is_null())
        && ((_wcsicmp(ext, (windows_sys::w!(".psd") as *mut u16)) == 0i32)
            || (_wcsicmp(ext, (windows_sys::w!(".psb") as *mut u16)) == 0i32));
}

pub unsafe extern "C" fn load_psd_native(path: *mut u16) -> *mut XImage {
    let f: *mut _iobuf = _wfsopen(path, (windows_sys::w!("rb") as *mut u16), 64i32);
    if (f).is_null() {
        return std::ptr::null_mut::<XImage>();
    }
    let mut w: i32 = 0i32;
    let mut h: i32 = 0i32;
    let mut bgra: *mut u8 = std::ptr::null_mut::<u8>();
    let ok: bool = xpsd_decode_fp(
        f,
        true,
        std::ptr::addr_of_mut!(w),
        std::ptr::addr_of_mut!(h),
        std::ptr::addr_of_mut!(bgra),
    );
    fclose(f);
    if (((!ok) || ((bgra).is_null())) || (w <= 0i32)) || (h <= 0i32) {
        free((bgra) as *mut c_void);
        return std::ptr::null_mut::<XImage>();
    }

    let mut image = XImage::new(w, h);
    if let Some(img) = image.as_mut() {
        // The PSD decoder returns an owned CRT allocation, never a Rust Vec.
        let bytes = img.bytes_mut();
        bytes.copy_from_slice(std::slice::from_raw_parts(bgra, bytes.len()));
    }
    free(bgra.cast());
    image_handle(image)
}

pub unsafe extern "C" fn apply_exif_orientation(img: *mut XImage, orientation: i32) -> *mut XImage {
    if ((img).is_null()) || (orientation <= 1i32) {
        return img;
    }
    let mut res: *mut XImage = std::ptr::null_mut::<XImage>();
    'switch1: {
        match orientation {
            2 => {
                res = xedit_flip_h(img);
                break 'switch1;
            }
            3 => {
                res = xedit_rotate90(img, 2i32);
                break 'switch1;
            }
            4 => {
                res = xedit_flip_v(img);
                break 'switch1;
            }
            6 => {
                res = xedit_rotate90(img, 1i32);
                break 'switch1;
            }
            8 => {
                res = xedit_rotate90(img, 3i32);
                break 'switch1;
            }
            _ => {
                return img;
            }
        }
    }
    if !(res).is_null() {
        ximg_free(img);
        return res;
    }
    return img;
}

pub unsafe extern "C" fn read_frame_count(path: *mut u16) -> i32 {
    let factory: *mut IWICImagingFactory = create_wic_factory();
    if (factory).is_null() {
        return 0i32;
    }
    let mut decoder: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();
    let mut count: u32 = 0u32;
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICImagingFactory,
            *mut u16,
            *mut _GUID,
            u32,
            i32,
            *mut *mut IWICBitmapDecoder,
        ) -> i32,
    >((*(*factory).lpVtbl).CreateDecoderFromFilename))(
        factory,
        path,
        std::ptr::null_mut::<_GUID>(),
        2147483648u32,
        WICDecodeMetadataCacheOnDemand,
        std::ptr::addr_of_mut!(decoder),
    ) >= 0i32
    {
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IWICBitmapDecoder, *mut u32) -> i32,
        >((*(*decoder).lpVtbl).GetFrameCount))(decoder, std::ptr::addr_of_mut!(count))
            < 0i32
        {
            count = 0u32;
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
            (*(*decoder).lpVtbl).Release,
        ))(decoder);
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
        (*(*factory).lpVtbl).Release,
    ))(factory);
    return count as i32;
}

pub unsafe extern "C" fn ximg_get_frame_count(path: *mut u16) -> i32 {
    let count: i32 = read_frame_count(path);
    return if count > 0i32 { count } else { 1i32 };
}

pub unsafe extern "C" fn decode_wic_frame(
    factory: *mut IWICImagingFactory,
    frame: *mut IWICBitmapFrameDecode,
) -> *mut XImage {
    let mut w: u32 = 0u32;
    let mut h: u32 = 0u32;
    if (((std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IWICBitmapFrameDecode, *mut u32, *mut u32) -> i32,
    >((*(*frame).lpVtbl).GetSize))(
        frame, std::ptr::addr_of_mut!(w), std::ptr::addr_of_mut!(h)
    ) < 0i32)
        || (w == 0u32))
        || (h == 0u32)
    {
        return std::ptr::null_mut::<XImage>();
    }
    let mut conv: *mut IWICFormatConverter = std::ptr::null_mut::<IWICFormatConverter>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IWICImagingFactory, *mut *mut IWICFormatConverter) -> i32,
    >((*(*factory).lpVtbl).CreateFormatConverter))(factory, std::ptr::addr_of_mut!(conv))
        < 0i32
    {
        return std::ptr::null_mut::<XImage>();
    }
    let mut hr: i32 = (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICFormatConverter,
            *mut IWICBitmapSource,
            *mut _GUID,
            i32,
            *mut IWICPalette,
            f64,
            i32,
        ) -> i32,
    >((*(*conv).lpVtbl).Initialize))(
        conv,
        (frame) as *mut IWICBitmapSource,
        std::ptr::addr_of_mut!(GUID_WICPixelFormat32bppBGRA),
        WICBitmapDitherTypeNone,
        std::ptr::null_mut::<IWICPalette>(),
        0.0f64,
        WICBitmapPaletteTypeCustom,
    );
    if hr < 0i32 {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICFormatConverter) -> u32>(
            (*(*conv).lpVtbl).Release,
        ))(conv);
        return std::ptr::null_mut::<XImage>();
    }
    let mut img: *mut XImage = ximg_create(w as i32, h as i32);
    if !(img).is_null() {
        hr = (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IWICFormatConverter, *mut WICRect, u32, u32, *mut u8) -> i32,
        >((*(*conv).lpVtbl).CopyPixels))(
            conv,
            std::ptr::null_mut::<WICRect>(),
            ((*img).stride) as u32,
            ((*img).stride * (*img).height) as u32,
            (*img).bytes_mut().as_mut_ptr(),
        );
        if hr < 0i32 {
            ximg_free(img);
            img = std::ptr::null_mut::<XImage>();
        }
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICFormatConverter) -> u32>(
        (*(*conv).lpVtbl).Release,
    ))(conv);
    return img;
}

pub unsafe fn fast_jpeg_inspect_buf(buf: *mut u8, len: u64, out: *mut JpegHeaderInfo) -> bool {
    if out.is_null() {
        return false;
    }
    let data = if buf.is_null() || len > isize::MAX as u64 {
        &[][..]
    } else {
        std::slice::from_raw_parts(buf, len as usize)
    };
    let info = image::jpeg_info(data);
    out.write(info);
    info.has_sof
}
pub unsafe extern "C" fn read_file_head(path: *mut u16, buf: *mut u8, max_bytes: u64) -> u64 {
    let fh: *mut c_void = CreateFileW(
        path,
        2147483648u32,
        ((1i32 | 2i32) | 4i32) as u32,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        3u32,
        128u32,
        std::ptr::null_mut::<c_void>(),
    );
    if fh == (((-1i32) as i64) as *mut c_void) {
        return 0u64;
    }
    let mut rd: u32 = 0u32;
    let ok: i32 = ReadFile(
        fh,
        (buf) as *mut c_void,
        max_bytes as u32,
        std::ptr::addr_of_mut!(rd),
        std::ptr::null_mut::<_OVERLAPPED>(),
    );
    CloseHandle(fh);
    return if ok != 0 { rd as u64 } else { 0u64 };
}

pub unsafe extern "C" fn read_jpeg_exif_orientation(path: *mut u16) -> i32 {
    if !xmeta_is_jpeg(path) {
        return 1i32;
    }
    let mut hdr: [u8; 65536] = unsafe { std::mem::zeroed::<[u8; 65536]>() };
    let rd: u64 = read_file_head(path, std::ptr::addr_of_mut!(hdr) as *mut u8, 65536u64);
    if rd <= 16u64 {
        return 1i32;
    }
    let mut info: JpegHeaderInfo = unsafe { std::mem::zeroed::<JpegHeaderInfo>() };
    fast_jpeg_inspect_buf(
        std::ptr::addr_of_mut!(hdr) as *mut u8,
        rd,
        std::ptr::addr_of_mut!(info),
    );
    return if info.orient > 0i32 {
        info.orient
    } else {
        1i32
    };
}

pub unsafe extern "C" fn ximg_get_dimensions(
    path: *mut u16,
    out_w: *mut i32,
    out_h: *mut i32,
) -> bool {
    if !(out_w).is_null() {
        (*out_w) = 0i32;
    }
    if !(out_h).is_null() {
        (*out_h) = 0i32;
    }
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return false;
    }

    let ext = PathFindExtensionW(path);
    if !ext.is_null() {
        let wide = std::slice::from_raw_parts(ext, wcslen(ext) as usize);
        let suffix = String::from_utf16_lossy(wide).to_ascii_lowercase();
        let suffix = suffix.trim_start_matches('.');
        if matches!(
            suffix,
            "jpg" | "jpeg" | "jpe" | "jfif" | "png" | "bmp" | "dib" | "tga" | "psd" | "psb"
        ) {
            if let Some((w, h)) = open_image_file(path).and_then(|f| image::dimensions(suffix, f)) {
                if !out_w.is_null() {
                    out_w.write(w)
                }
                if !out_h.is_null() {
                    out_h.write(h)
                }
                return true;
            }
            if matches!(suffix, "psd" | "psb") {
                return false;
            }
        }
    }
    let factory: *mut IWICImagingFactory = create_wic_factory();
    if (factory).is_null() {
        return false;
    }
    let mut ok: bool = false;
    let mut decoder: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICImagingFactory,
            *mut u16,
            *mut _GUID,
            u32,
            i32,
            *mut *mut IWICBitmapDecoder,
        ) -> i32,
    >((*(*factory).lpVtbl).CreateDecoderFromFilename))(
        factory,
        path,
        std::ptr::null_mut::<_GUID>(),
        2147483648u32,
        WICDecodeMetadataCacheOnDemand,
        std::ptr::addr_of_mut!(decoder),
    ) >= 0i32
    {
        let mut frame: *mut IWICBitmapFrameDecode = std::ptr::null_mut::<IWICBitmapFrameDecode>();
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IWICBitmapDecoder,
                u32,
                *mut *mut IWICBitmapFrameDecode,
            ) -> i32,
        >((*(*decoder).lpVtbl).GetFrame))(decoder, 0u32, std::ptr::addr_of_mut!(frame))
            >= 0i32
        {
            let mut w: u32 = 0u32;
            let mut h: u32 = 0u32;
            if (((std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICBitmapFrameDecode, *mut u32, *mut u32) -> i32,
            >((*(*frame).lpVtbl).GetSize))(
                frame,
                std::ptr::addr_of_mut!(w),
                std::ptr::addr_of_mut!(h),
            ) >= 0i32)
                && (w > 0u32))
                && (h > 0u32)
            {
                if !(out_w).is_null() {
                    (*out_w) = w as i32;
                }
                if !(out_h).is_null() {
                    (*out_h) = h as i32;
                }
                ok = true;
            }
            (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICBitmapFrameDecode) -> u32,
            >((*(*frame).lpVtbl).Release))(frame);
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
            (*(*decoder).lpVtbl).Release,
        ))(decoder);
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
        (*(*factory).lpVtbl).Release,
    ))(factory);
    return ok;
}

pub unsafe extern "C" fn ximg_load(
    path: *mut u16,
    frame_index: i32,
    auto_orient: bool,
) -> *mut XImage {
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return std::ptr::null_mut::<XImage>();
    }
    let ext: *mut u16 = PathFindExtensionW(path);
    if (!(ext).is_null()) && (_wcsicmp(ext, (windows_sys::w!(".tga") as *mut u16)) == 0i32) {
        return load_tga_native(path);
    }
    if (!(ext).is_null()) && (_wcsicmp(ext, (windows_sys::w!(".pcx") as *mut u16)) == 0i32) {
        return load_pcx_native(path);
    }
    if is_psd_ext(ext) {
        return load_psd_native(path);
    }
    let factory: *mut IWICImagingFactory = create_wic_factory();
    if (factory).is_null() {
        return std::ptr::null_mut::<XImage>();
    }
    let mut decoder: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();
    let mut img: *mut XImage = std::ptr::null_mut::<XImage>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICImagingFactory,
            *mut u16,
            *mut _GUID,
            u32,
            i32,
            *mut *mut IWICBitmapDecoder,
        ) -> i32,
    >((*(*factory).lpVtbl).CreateDecoderFromFilename))(
        factory,
        path,
        std::ptr::null_mut::<_GUID>(),
        2147483648u32,
        WICDecodeMetadataCacheOnDemand,
        std::ptr::addr_of_mut!(decoder),
    ) >= 0i32
    {
        let mut count: u32 = 0u32;
        (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IWICBitmapDecoder, *mut u32) -> i32,
        >((*(*decoder).lpVtbl).GetFrameCount))(decoder, std::ptr::addr_of_mut!(count));
        if count > 0u32 {
            let idx: u32 = if (frame_index >= 0i32) && ((frame_index as u32) < count) {
                frame_index as u32
            } else {
                0u32
            };
            let mut frame: *mut IWICBitmapFrameDecode =
                std::ptr::null_mut::<IWICBitmapFrameDecode>();
            if (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(
                    *mut IWICBitmapDecoder,
                    u32,
                    *mut *mut IWICBitmapFrameDecode,
                ) -> i32,
            >((*(*decoder).lpVtbl).GetFrame))(
                decoder, idx, std::ptr::addr_of_mut!(frame)
            ) >= 0i32
            {
                img = decode_wic_frame(factory, frame);
                (std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameDecode) -> u32,
                >((*(*frame).lpVtbl).Release))(frame);
            }
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
            (*(*decoder).lpVtbl).Release,
        ))(decoder);
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
        (*(*factory).lpVtbl).Release,
    ))(factory);
    if ((!(img).is_null()) && ((auto_orient as i32) != 0)) && (((xmeta_is_jpeg(path)) as i32) != 0)
    {
        let orient: i32 = read_jpeg_exif_orientation(path);
        if orient > 1i32 {
            img = apply_exif_orientation(img, orient);
        }
    }
    if (img).is_null() {
        let mut sig: [u8; 4] = unsafe { std::mem::zeroed::<[u8; 4]>() };
        if ((((read_file_head(path, std::ptr::addr_of_mut!(sig) as *mut u8, 4u64) == 4u64)
            && (((sig[0]) as i32) == 56i32))
            && (((sig[1]) as i32) == 66i32))
            && (((sig[2]) as i32) == 80i32))
            && (((sig[3]) as i32) == 83i32)
        {
            img = load_psd_native(path);
        }
    }
    return img;
}

pub unsafe fn ximg_load_animation(path: *mut u16) -> Vec<XAnimFrame> {
    let mut frames = Vec::new();
    let factory: *mut IWICImagingFactory = create_wic_factory();
    if (factory).is_null() {
        return frames;
    }
    let mut decoder: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();

    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICImagingFactory,
            *mut u16,
            *mut _GUID,
            u32,
            i32,
            *mut *mut IWICBitmapDecoder,
        ) -> i32,
    >((*(*factory).lpVtbl).CreateDecoderFromFilename))(
        factory,
        path,
        std::ptr::null_mut::<_GUID>(),
        2147483648u32,
        WICDecodeMetadataCacheOnDemand,
        std::ptr::addr_of_mut!(decoder),
    ) >= 0i32
    {
        let mut count: u32 = 0u32;
        (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IWICBitmapDecoder, *mut u32) -> i32,
        >((*(*decoder).lpVtbl).GetFrameCount))(decoder, std::ptr::addr_of_mut!(count));
        if (count > 1u32) && (count <= 500u32) {
            if frames.try_reserve_exact(count as usize).is_ok() {
                {
                    let mut i: u32 = 0u32;
                    while i < count {
                        {
                            let mut frame: *mut IWICBitmapFrameDecode =
                                std::ptr::null_mut::<IWICBitmapFrameDecode>();
                            if (std::mem::transmute::<
                                *mut c_void,
                                unsafe extern "C" fn(
                                    *mut IWICBitmapDecoder,
                                    u32,
                                    *mut *mut IWICBitmapFrameDecode,
                                ) -> i32,
                            >((*(*decoder).lpVtbl).GetFrame))(
                                decoder,
                                i,
                                std::ptr::addr_of_mut!(frame),
                            ) >= 0i32
                            {
                                let im: *mut XImage = decode_wic_frame(factory, frame);
                                if !(im).is_null() {
                                    let mut delay: i32 = 90i32;
                                    let mut qr: *mut IWICMetadataQueryReader =
                                        std::ptr::null_mut::<IWICMetadataQueryReader>();
                                    if (std::mem::transmute::<
                                        *mut c_void,
                                        unsafe extern "C" fn(
                                            *mut IWICBitmapFrameDecode,
                                            *mut *mut IWICMetadataQueryReader,
                                        )
                                            -> i32,
                                    >(
                                        (*(*frame).lpVtbl).GetMetadataQueryReader
                                    ))(
                                        frame, std::ptr::addr_of_mut!(qr)
                                    ) >= 0i32
                                    {
                                        let mut pv: tagPROPVARIANT =
                                            unsafe { std::mem::zeroed::<tagPROPVARIANT>() };
                                        memset(
                                            (std::ptr::addr_of_mut!(pv)) as *mut c_void,
                                            0i32,
                                            24u64 as usize,
                                        );
                                        if (std::mem::transmute::<
                                            *mut c_void,
                                            unsafe extern "C" fn(
                                                *mut IWICMetadataQueryReader,
                                                *mut u16,
                                                *mut tagPROPVARIANT,
                                            )
                                                -> i32,
                                        >(
                                            (*(*qr).lpVtbl).GetMetadataByName
                                        ))(
                                            qr,
                                            (windows_sys::w!("/grctlext/Delay") as *mut u16),
                                            std::ptr::addr_of_mut!(pv),
                                        ) >= 0i32
                                        {
                                            if (((pv.inner0.inner0.vt) as i32) == VT_UI2)
                                                && (((pv.inner0.inner0.inner4.uiVal) as i32) > 0i32)
                                            {
                                                delay = ((pv.inner0.inner0.inner4.uiVal) as i32)
                                                    * 10i32;
                                            }
                                            PropVariantClear(std::ptr::addr_of_mut!(pv));
                                        }
                                        (std::mem::transmute::<
                                            *mut c_void,
                                            unsafe extern "C" fn(
                                                *mut IWICMetadataQueryReader,
                                            )
                                                -> u32,
                                        >(
                                            (*(*qr).lpVtbl).Release
                                        ))(qr);
                                    }
                                    frames.push(XAnimFrame {
                                        image: Arc::new(*Box::from_raw(im)),
                                        delay_ms: if delay < 20 { 80 } else { delay },
                                    });
                                }
                                (std::mem::transmute::<
                                    *mut c_void,
                                    unsafe extern "C" fn(*mut IWICBitmapFrameDecode) -> u32,
                                >((*(*frame).lpVtbl).Release))(
                                    frame
                                );
                            }
                        }
                        i += 1;
                    }
                }
            }
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
            (*(*decoder).lpVtbl).Release,
        ))(decoder);
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
        (*(*factory).lpVtbl).Release,
    ))(factory);
    return frames;
}

pub unsafe extern "C" fn ext_to_wic_container(mut ext: *mut u16) -> *mut _GUID {
    if (ext).is_null() {
        return std::ptr::null_mut::<_GUID>();
    }
    if ((*(ext).offset((0i32) as isize)) as i32) == 46i32 {
        ({
            let place = std::ptr::addr_of_mut!(ext);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    if (((_wcsicmp(ext, (windows_sys::w!("jpg") as *mut u16)) == 0i32)
        || (_wcsicmp(ext, (windows_sys::w!("jpeg") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!("jpe") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!("jfif") as *mut u16)) == 0i32)
    {
        return std::ptr::addr_of_mut!(GUID_ContainerFormatJpeg);
    }
    if (_wcsicmp(ext, (windows_sys::w!("bmp") as *mut u16)) == 0i32)
        || (_wcsicmp(ext, (windows_sys::w!("dib") as *mut u16)) == 0i32)
    {
        return std::ptr::addr_of_mut!(GUID_ContainerFormatBmp);
    }
    if (_wcsicmp(ext, (windows_sys::w!("tif") as *mut u16)) == 0i32)
        || (_wcsicmp(ext, (windows_sys::w!("tiff") as *mut u16)) == 0i32)
    {
        return std::ptr::addr_of_mut!(GUID_ContainerFormatTiff);
    }
    if _wcsicmp(ext, (windows_sys::w!("gif") as *mut u16)) == 0i32 {
        return std::ptr::addr_of_mut!(GUID_ContainerFormatGif);
    }
    return if _wcsicmp(ext, (windows_sys::w!("png") as *mut u16)) == 0i32 {
        std::ptr::addr_of_mut!(GUID_ContainerFormatPng)
    } else {
        std::ptr::null_mut::<_GUID>()
    };
}

pub unsafe extern "C" fn encode_memory_with_factory(
    factory: *mut IWICImagingFactory,
    img: *mut XImage,
    ext: *mut u16,
    quality: i32,
    out_size: *mut u64,
) -> *mut u8 {
    if !(out_size).is_null() {
        (*out_size) = 0u64;
    }
    if (((factory).is_null()) || ((img).is_null())) || ((*img).pixels().is_empty()) {
        return std::ptr::null_mut::<u8>();
    }
    let container: *mut _GUID = ext_to_wic_container(ext);
    let size: u64 = (((*img).stride) as u64) * (((*img).height) as u64);
    if ((container).is_null()) || (size > 4294967295u64) {
        return std::ptr::null_mut::<u8>();
    }
    let mut stream: *mut IStream = std::ptr::null_mut::<IStream>();
    let mut encoder: *mut IWICBitmapEncoder = std::ptr::null_mut::<IWICBitmapEncoder>();
    let mut frame: *mut IWICBitmapFrameEncode = std::ptr::null_mut::<IWICBitmapFrameEncode>();
    let mut source: *mut IWICBitmap = std::ptr::null_mut::<IWICBitmap>();
    let mut converted: *mut IWICBitmapSource = std::ptr::null_mut::<IWICBitmapSource>();
    let mut props: *mut IPropertyBag2 = std::ptr::null_mut::<IPropertyBag2>();
    let mut result: *mut u8 = std::ptr::null_mut::<u8>();
    let mut pf: _GUID = GUID_WICPixelFormat32bppBGRA;
    'cleanup: {
        {
            if (((CreateStreamOnHGlobal(
                std::ptr::null_mut::<c_void>(),
                1i32,
                std::ptr::addr_of_mut!(stream),
            ) < 0i32)
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICImagingFactory,
                        *mut _GUID,
                        *mut _GUID,
                        *mut *mut IWICBitmapEncoder,
                    ) -> i32,
                >((*(*factory).lpVtbl).CreateEncoder))(
                    factory,
                    container,
                    std::ptr::null_mut::<_GUID>(),
                    std::ptr::addr_of_mut!(encoder),
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapEncoder, *mut IStream, i32) -> i32,
                >((*(*encoder).lpVtbl).Initialize))(
                    encoder, stream, WICBitmapEncoderNoCache
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICBitmapEncoder,
                        *mut *mut IWICBitmapFrameEncode,
                        *mut *mut IPropertyBag2,
                    ) -> i32,
                >((*(*encoder).lpVtbl).CreateNewFrame))(
                    encoder,
                    std::ptr::addr_of_mut!(frame),
                    std::ptr::addr_of_mut!(props),
                ) < 0i32)
            {
                break 'cleanup;
            }
            if !(memcmp(
                (container) as *mut c_void,
                (std::ptr::addr_of_mut!(GUID_ContainerFormatJpeg)) as *mut c_void,
                16u64 as usize,
            ) != 0)
            {
                pf = GUID_WICPixelFormat24bppBGR;
                if !(props).is_null() {
                    let mut opt: tagPROPBAG2 = unsafe { std::mem::zeroed::<tagPROPBAG2>() };
                    opt.pstrName = (windows_sys::w!("ImageQuality") as *mut u16);
                    let mut v: tagVARIANT = unsafe { std::mem::zeroed::<tagVARIANT>() };
                    VariantInit(std::ptr::addr_of_mut!(v));
                    v.inner0.inner0.vt = VT_R4 as u16;
                    v.inner0.inner0.inner4.fltVal = ((if quality < 1i32 {
                        1i32
                    } else {
                        if quality > 100i32 {
                            100i32
                        } else {
                            quality
                        }
                    }) as f32)
                        / 100.0f32;
                    if (std::mem::transmute::<
                        *mut c_void,
                        unsafe extern "C" fn(
                            *mut IPropertyBag2,
                            u32,
                            *mut tagPROPBAG2,
                            *mut tagVARIANT,
                        ) -> i32,
                    >((*(*props).lpVtbl).Write))(
                        props,
                        1u32,
                        std::ptr::addr_of_mut!(opt),
                        std::ptr::addr_of_mut!(v),
                    ) < 0i32
                    {
                        break 'cleanup;
                    }
                }
            }
            if ((((((((std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICBitmapFrameEncode, *mut IPropertyBag2) -> i32,
            >((*(*frame).lpVtbl).Initialize))(frame, props)
                < 0i32)
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameEncode, u32, u32) -> i32,
                >((*(*frame).lpVtbl).SetSize))(
                    frame,
                    ((*img).width) as u32,
                    ((*img).height) as u32,
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameEncode, *mut _GUID) -> i32,
                >((*(*frame).lpVtbl).SetPixelFormat))(
                    frame, std::ptr::addr_of_mut!(pf)
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICImagingFactory,
                        u32,
                        u32,
                        *mut _GUID,
                        u32,
                        u32,
                        *mut u8,
                        *mut *mut IWICBitmap,
                    ) -> i32,
                >((*(*factory).lpVtbl).CreateBitmapFromMemory))(
                    factory,
                    ((*img).width) as u32,
                    ((*img).height) as u32,
                    std::ptr::addr_of_mut!(GUID_WICPixelFormat32bppBGRA),
                    ((*img).stride) as u32,
                    size as u32,
                    (*img).bytes().as_ptr().cast_mut(),
                    std::ptr::addr_of_mut!(source),
                ) < 0i32))
                || (WICConvertBitmapSource(
                    std::ptr::addr_of_mut!(pf),
                    (source) as *mut IWICBitmapSource,
                    std::ptr::addr_of_mut!(converted),
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICBitmapFrameEncode,
                        *mut IWICBitmapSource,
                        *mut WICRect,
                    ) -> i32,
                >((*(*frame).lpVtbl).WriteSource))(
                    frame,
                    converted,
                    std::ptr::null_mut::<WICRect>(),
                ) < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameEncode) -> i32,
                >((*(*frame).lpVtbl).Commit))(frame)
                    < 0i32))
                || ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapEncoder) -> i32,
                >((*(*encoder).lpVtbl).Commit))(encoder)
                    < 0i32)
            {
                break 'cleanup;
            }
            let mut mem: *mut c_void = std::ptr::null_mut::<c_void>();
            let mut stat: tagSTATSTG = unsafe { std::mem::zeroed::<tagSTATSTG>() };
            if (((GetHGlobalFromStream(stream, std::ptr::addr_of_mut!(mem)) >= 0i32)
                && (!(mem).is_null()))
                && ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IStream, *mut tagSTATSTG, u32) -> i32,
                >((*(*stream).lpVtbl).Stat))(
                    stream,
                    std::ptr::addr_of_mut!(stat),
                    STATFLAG_NONAME as u32,
                ) >= 0i32))
                && (stat.cbSize.QuadPart > 0u64)
            {
                let len: u64 = stat.cbSize.QuadPart;
                let bytes: *mut c_void = GlobalLock(mem);
                if !(bytes).is_null() {
                    result = (malloc(len)) as *mut u8;
                    if !(result).is_null() {
                        memcpy((result) as *mut c_void, bytes, len as usize);
                        if !(out_size).is_null() {
                            (*out_size) = len;
                        }
                    }
                    GlobalUnlock(mem);
                }
            }
        }
    }
    if !(converted).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapSource) -> u32>(
            (*(*converted).lpVtbl).Release,
        ))(converted);
    }
    if !(source).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmap) -> u32>(
            (*(*source).lpVtbl).Release,
        ))(source);
    }
    if !(props).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IPropertyBag2) -> u32>(
            (*(*props).lpVtbl).Release,
        ))(props);
    }
    if !(frame).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapFrameEncode) -> u32>(
            (*(*frame).lpVtbl).Release,
        ))(frame);
    }
    if !(encoder).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapEncoder) -> u32>(
            (*(*encoder).lpVtbl).Release,
        ))(encoder);
    }
    if !(stream).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IStream) -> u32>(
            (*(*stream).lpVtbl).Release,
        ))(stream);
    }
    return result;
}

pub unsafe extern "C" fn ximg_encode_memory(
    img: *mut XImage,
    ext: *mut u16,
    quality: i32,
    out_size: *mut u64,
) -> *mut u8 {
    if !(out_size).is_null() {
        (*out_size) = 0u64;
    }
    if ((img).is_null()) || ((*img).pixels().is_empty()) {
        return std::ptr::null_mut::<u8>();
    }
    let factory: *mut IWICImagingFactory = create_wic_factory();
    if (factory).is_null() {
        return std::ptr::null_mut::<u8>();
    }
    let result: *mut u8 = encode_memory_with_factory(factory, img, ext, quality, out_size);
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
        (*(*factory).lpVtbl).Release,
    ))(factory);
    return result;
}

pub unsafe extern "C" fn fit_thumb_box(
    sw: i32,
    sh: i32,
    mut max_w: i32,
    mut max_h: i32,
    out_dw: *mut i32,
    out_dh: *mut i32,
) {
    if (sw <= 0i32) || (sh <= 0i32) {
        (*out_dw) = 1i32;
        (*out_dh) = 1i32;
        return;
    }
    if max_w < 16i32 {
        max_w = 16i32;
    }
    if max_h < 16i32 {
        max_h = 16i32;
    }
    if (sw <= max_w) && (sh <= max_h) {
        (*out_dw) = sw;
        (*out_dh) = sh;
        return;
    }
    let sx: f64 = (max_w as f64) / (sw as f64);
    let sy: f64 = (max_h as f64) / (sh as f64);
    let sc: f64 = if sx < sy { sx } else { sy };
    let mut dw: i32 = (((sw as f64) * sc) + 0.5f64) as i32;
    let mut dh: i32 = (((sh as f64) * sc) + 0.5f64) as i32;
    if dw < 1i32 {
        dw = 1i32;
    }
    if dh < 1i32 {
        dh = 1i32;
    }
    if dw > max_w {
        dw = max_w;
    }
    if dh > max_h {
        dh = max_h;
    }
    (*out_dw) = dw;
    (*out_dh) = dh;
}

pub unsafe extern "C" fn aspect_matches(w1: i32, h1: i32, w2: i32, h2: i32) -> bool {
    if (((w1 <= 0i32) || (h1 <= 0i32)) || (w2 <= 0i32)) || (h2 <= 0i32) {
        return false;
    }
    let r1: f64 = (w1 as f64) / (h1 as f64);
    let r2: f64 = (w2 as f64) / (h2 as f64);
    let ratio: f64 = if r1 > r2 { r1 / r2 } else { r2 / r1 };
    return ratio <= 1.22f64;
}

pub unsafe fn ximg_has_alpha(img: *mut XImage) -> bool {
    img.as_ref().is_some_and(XImage::has_alpha)
}
pub unsafe fn img_has_transparency(img: *mut XImage) -> bool {
    img.as_ref()
        .is_some_and(|i| i.pixels().iter().any(|p| p[3] < 254))
}
pub unsafe fn downscale_bgra_fast(src: *mut XImage, dw: i32, dh: i32) -> *mut XImage {
    image_handle(src.as_ref().and_then(|i| i.downscale(dw, dh)))
}
pub unsafe extern "C" fn ximg_downscale_fast(src: *mut XImage, dw: i32, dh: i32) -> *mut XImage {
    return downscale_bgra_fast(src, dw, dh);
}

pub unsafe extern "C" fn decode_wic_source_scaled(
    factory: *mut IWICImagingFactory,
    src: *mut IWICBitmapSource,
    src_w: u32,
    src_h: u32,
    dst_w: u32,
    dst_h: u32,
) -> *mut XImage {
    if ((((factory).is_null()) || ((src).is_null())) || (dst_w == 0u32)) || (dst_h == 0u32) {
        return std::ptr::null_mut::<XImage>();
    }
    let mut scaler: *mut IWICBitmapScaler = std::ptr::null_mut::<IWICBitmapScaler>();
    let mut scaled_src: *mut IWICBitmapSource = src;
    if ((dst_w != src_w) || (dst_h != src_h))
        && ((std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(*mut IWICImagingFactory, *mut *mut IWICBitmapScaler) -> i32,
        >((*(*factory).lpVtbl).CreateBitmapScaler))(
            factory, std::ptr::addr_of_mut!(scaler)
        ) >= 0i32)
    {
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IWICBitmapScaler,
                *mut IWICBitmapSource,
                u32,
                u32,
                i32,
            ) -> i32,
        >((*(*scaler).lpVtbl).Initialize))(
            scaler,
            src,
            dst_w,
            dst_h,
            WICBitmapInterpolationModeLinear,
        ) >= 0i32
        {
            scaled_src = (scaler) as *mut IWICBitmapSource;
        } else {
            (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapScaler) -> u32>(
                (*(*scaler).lpVtbl).Release,
            ))(scaler);
            scaler = std::ptr::null_mut::<IWICBitmapScaler>();
        }
    }
    let mut img: *mut XImage = std::ptr::null_mut::<XImage>();
    let mut conv: *mut IWICFormatConverter = std::ptr::null_mut::<IWICFormatConverter>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IWICImagingFactory, *mut *mut IWICFormatConverter) -> i32,
    >((*(*factory).lpVtbl).CreateFormatConverter))(factory, std::ptr::addr_of_mut!(conv))
        >= 0i32
    {
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IWICFormatConverter,
                *mut IWICBitmapSource,
                *mut _GUID,
                i32,
                *mut IWICPalette,
                f64,
                i32,
            ) -> i32,
        >((*(*conv).lpVtbl).Initialize))(
            conv,
            scaled_src,
            std::ptr::addr_of_mut!(GUID_WICPixelFormat32bppBGRA),
            WICBitmapDitherTypeNone,
            std::ptr::null_mut::<IWICPalette>(),
            0.0f64,
            WICBitmapPaletteTypeCustom,
        ) >= 0i32
        {
            img = ximg_create(dst_w as i32, dst_h as i32);
            if !(img).is_null() {
                if (std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICFormatConverter,
                        *mut WICRect,
                        u32,
                        u32,
                        *mut u8,
                    ) -> i32,
                >((*(*conv).lpVtbl).CopyPixels))(
                    conv,
                    std::ptr::null_mut::<WICRect>(),
                    ((*img).stride) as u32,
                    ((*img).stride * (*img).height) as u32,
                    (*img).bytes_mut().as_mut_ptr(),
                ) < 0i32
                {
                    ximg_free(img);
                    img = std::ptr::null_mut::<XImage>();
                }
            }
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICFormatConverter) -> u32>(
            (*(*conv).lpVtbl).Release,
        ))(conv);
    }
    if !(scaler).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapScaler) -> u32>(
            (*(*scaler).lpVtbl).Release,
        ))(scaler);
    }
    return img;
}

pub unsafe extern "C" fn decode_memory_blob_scaled(
    factory: *mut IWICImagingFactory,
    blob: *mut u8,
    blob_len: u64,
    max_w: i32,
    max_h: i32,
) -> *mut XImage {
    if (((factory).is_null()) || ((blob).is_null())) || (blob_len < 16u64) {
        return std::ptr::null_mut::<XImage>();
    }
    let mut ws: *mut IWICStream = std::ptr::null_mut::<IWICStream>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IWICImagingFactory, *mut *mut IWICStream) -> i32,
    >((*(*factory).lpVtbl).CreateStream))(factory, std::ptr::addr_of_mut!(ws))
        < 0i32
    {
        return std::ptr::null_mut::<XImage>();
    }
    let mut img: *mut XImage = std::ptr::null_mut::<XImage>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(*mut IWICStream, *mut u8, u32) -> i32,
    >((*(*ws).lpVtbl).InitializeFromMemory))(ws, blob, blob_len as u32)
        >= 0i32
    {
        let mut dec: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IWICImagingFactory,
                *mut IStream,
                *mut _GUID,
                i32,
                *mut *mut IWICBitmapDecoder,
            ) -> i32,
        >((*(*factory).lpVtbl).CreateDecoderFromStream))(
            factory,
            (ws) as *mut IStream,
            std::ptr::null_mut::<_GUID>(),
            WICDecodeMetadataCacheOnDemand,
            std::ptr::addr_of_mut!(dec),
        ) >= 0i32
        {
            let mut fr: *mut IWICBitmapFrameDecode = std::ptr::null_mut::<IWICBitmapFrameDecode>();
            if (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(
                    *mut IWICBitmapDecoder,
                    u32,
                    *mut *mut IWICBitmapFrameDecode,
                ) -> i32,
            >((*(*dec).lpVtbl).GetFrame))(dec, 0u32, std::ptr::addr_of_mut!(fr))
                >= 0i32
            {
                let mut w: u32 = 0u32;
                let mut h: u32 = 0u32;
                if (((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameDecode, *mut u32, *mut u32) -> i32,
                >((*(*fr).lpVtbl).GetSize))(
                    fr,
                    std::ptr::addr_of_mut!(w),
                    std::ptr::addr_of_mut!(h),
                ) >= 0i32)
                    && (w > 0u32))
                    && (h > 0u32)
                {
                    let mut dw: i32 = w as i32;
                    let mut dh: i32 = h as i32;
                    fit_thumb_box(
                        w as i32,
                        h as i32,
                        max_w,
                        max_h,
                        std::ptr::addr_of_mut!(dw),
                        std::ptr::addr_of_mut!(dh),
                    );
                    img = decode_wic_source_scaled(
                        factory,
                        (fr) as *mut IWICBitmapSource,
                        w,
                        h,
                        dw as u32,
                        dh as u32,
                    );
                }
                (std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICBitmapFrameDecode) -> u32,
                >((*(*fr).lpVtbl).Release))(fr);
            }
            (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
                (*(*dec).lpVtbl).Release,
            ))(dec);
        }
    }
    (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICStream) -> u32>(
        (*(*ws).lpVtbl).Release,
    ))(ws);
    return img;
}

pub unsafe extern "C" fn store_thumb_in_cache(
    factory: *mut IWICImagingFactory,
    io_evt: *mut c_void,
    path: *mut u16,
    file_size: i64,
    mtime: u64,
    oriented_img: *mut XImage,
    orig_w: i32,
    orig_h: i32,
    max_px: u16,
) {
    if (((factory).is_null()) || ((oriented_img).is_null())) || (file_size <= 0i64) {
        return;
    }
    let has_alpha: bool = img_has_transparency(oriented_img);
    let mut enc_sz: u64 = 0u64;
    let enc: *mut u8 = encode_memory_with_factory(
        factory,
        oriented_img,
        if (has_alpha as i32) != 0 {
            (windows_sys::w!(".png") as *mut u16)
        } else {
            (windows_sys::w!(".jpg") as *mut u16)
        },
        82i32,
        std::ptr::addr_of_mut!(enc_sz),
    );
    if (!(enc).is_null()) && (enc_sz > 0u64) {
        xthumb_cache_store(
            path,
            file_size,
            mtime,
            enc,
            enc_sz as u32,
            orig_w,
            orig_h,
            (if (has_alpha as i32) != 0 { 1i32 } else { 0i32 }) as u16,
            max_px,
            io_evt,
        );
        free((enc) as *mut c_void);
    }
}

pub unsafe extern "C" fn ximg_generate_thumbnail_ex(
    wic_factory: *mut c_void,
    scratch_buf: *mut u8,
    scratch_cap: u64,
    cache_io_evt: *mut c_void,
    path: *mut u16,
    mut file_size: i64,
    mut mtime: u64,
    mut max_w: i32,
    mut max_h: i32,
    orig_w: *mut i32,
    orig_h: *mut i32,
) -> *mut XImage {
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return std::ptr::null_mut::<XImage>();
    }
    if max_w < 16i32 {
        max_w = 160i32;
    }
    if max_h < 16i32 {
        max_h = max_w;
    }
    let max_dim: i32 = if max_w > max_h { max_w } else { max_h };
    if (file_size <= 0i64) && (mtime == 0u64) {
        let mut fad: _WIN32_FILE_ATTRIBUTE_DATA =
            unsafe { std::mem::zeroed::<_WIN32_FILE_ATTRIBUTE_DATA>() };
        if GetFileAttributesExW(
            path,
            GetFileExInfoStandard,
            (std::ptr::addr_of_mut!(fad)) as *mut c_void,
        ) != 0
        {
            let mut li: _LARGE_INTEGER = unsafe { std::mem::zeroed::<_LARGE_INTEGER>() };
            li.inner0.HighPart = (fad.nFileSizeHigh) as i32;
            li.inner0.LowPart = fad.nFileSizeLow;
            file_size = li.QuadPart;
            mtime = (((fad.ftLastWriteTime.dwHighDateTime) as u64) << 32i32)
                | ((fad.ftLastWriteTime.dwLowDateTime) as u64);
        }
    }
    let mut factory: *mut IWICImagingFactory = (wic_factory) as *mut IWICImagingFactory;
    let mut own_factory: bool = false;
    if (factory).is_null() {
        factory = create_wic_factory();
        if (factory).is_null() {
            return std::ptr::null_mut::<XImage>();
        }
        own_factory = true;
    }
    if file_size > 0i64 {
        let mut cblob: *mut u8 = std::ptr::null_mut::<u8>();
        let mut csz: u32 = 0u32;
        let mut cow: i32 = 0i32;
        let mut coh: i32 = 0i32;
        let mut cflags: u16 = 0u16;
        if xthumb_cache_lookup(
            path,
            file_size,
            mtime,
            std::ptr::addr_of_mut!(cblob),
            std::ptr::addr_of_mut!(csz),
            std::ptr::addr_of_mut!(cow),
            std::ptr::addr_of_mut!(coh),
            std::ptr::addr_of_mut!(cflags),
            cache_io_evt,
        ) {
            let cached: *mut XImage =
                decode_memory_blob_scaled(factory, cblob, csz as u64, max_w, max_h);
            free((cblob) as *mut c_void);
            if !(cached).is_null() {
                if !(orig_w).is_null() {
                    (*orig_w) = cow;
                }
                if !(orig_h).is_null() {
                    (*orig_h) = coh;
                }
                if own_factory {
                    (std::mem::transmute::<
                        *mut c_void,
                        unsafe extern "C" fn(*mut IWICImagingFactory) -> u32,
                    >((*(*factory).lpVtbl).Release))(factory);
                }
                return cached;
            }
        }
    }
    let ext: *mut u16 = PathFindExtensionW(path);
    if is_psd_ext(ext) {
        let pf: *mut _iobuf = _wfsopen(path, (windows_sys::w!("rb") as *mut u16), 64i32);
        if !(pf).is_null() {
            let mut jlen: u64 = 0u64;
            let mut ow: i32 = 0i32;
            let mut oh: i32 = 0i32;
            let mut tw: i32 = 0i32;
            let mut th: i32 = 0i32;
            let mut bgr_swap: bool = false;
            let jbuf: *mut u8 = xpsd_extract_thumb_jpeg_fp(
                pf,
                std::ptr::addr_of_mut!(jlen),
                std::ptr::addr_of_mut!(ow),
                std::ptr::addr_of_mut!(oh),
                std::ptr::addr_of_mut!(tw),
                std::ptr::addr_of_mut!(th),
                std::ptr::addr_of_mut!(bgr_swap),
            );
            fclose(pf);
            if (((((!(jbuf).is_null()) && (jlen > 64u64)) && (tw >= 96i32)) && (th >= 96i32))
                && ((tw >= (max_dim / 2i32)) || (th >= (max_dim / 2i32))))
                && (((aspect_matches(ow, oh, tw, th)) as i32) != 0)
            {
                let thumb: *mut XImage =
                    decode_memory_blob_scaled(factory, jbuf, jlen, max_w, max_h);
                if !(thumb).is_null() {
                    if bgr_swap {
                        for pixel in (*thumb).pixels_mut() {
                            pixel.swap(0, 2);
                        }
                    }
                    if !(orig_w).is_null() {
                        (*orig_w) = ow;
                    }
                    if !(orig_h).is_null() {
                        (*orig_h) = oh;
                    }
                    if file_size > 0i64 {
                        if (((!bgr_swap) && (tw <= 540i32)) && (th <= 540i32)) && (jlen <= 49152u64)
                        {
                            xthumb_cache_store(
                                path,
                                file_size,
                                mtime,
                                jbuf,
                                jlen as u32,
                                ow,
                                oh,
                                0u16,
                                (if tw > th { tw } else { th }) as u16,
                                cache_io_evt,
                            );
                        } else {
                            store_thumb_in_cache(
                                factory,
                                cache_io_evt,
                                path,
                                file_size,
                                mtime,
                                thumb,
                                ow,
                                oh,
                                max_dim as u16,
                            );
                        }
                    }
                    free((jbuf) as *mut c_void);
                    if own_factory {
                        (std::mem::transmute::<
                            *mut c_void,
                            unsafe extern "C" fn(*mut IWICImagingFactory) -> u32,
                        >((*(*factory).lpVtbl).Release))(factory);
                    }
                    return thumb;
                }
            }
            free((jbuf) as *mut c_void);
        }
    }
    if (!(ext).is_null())
        && (((_wcsicmp(ext, (windows_sys::w!(".tga") as *mut u16)) == 0i32)
            || (_wcsicmp(ext, (windows_sys::w!(".pcx") as *mut u16)) == 0i32))
            || (((is_psd_ext(ext)) as i32) != 0))
    {
        let full: *mut XImage = ximg_load(path, 0i32, false);
        if (full).is_null() {
            if own_factory {
                (std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(*mut IWICImagingFactory) -> u32,
                >((*(*factory).lpVtbl).Release))(factory);
            }
            return std::ptr::null_mut::<XImage>();
        }
        let ow: i32 = (*full).width;
        let oh: i32 = (*full).height;
        if !(orig_w).is_null() {
            (*orig_w) = ow;
        }
        if !(orig_h).is_null() {
            (*orig_h) = oh;
        }
        let cache_dim: i32 = if max_dim > 256i32 { max_dim } else { 256i32 };
        let mut cw: i32 = ow;
        let mut ch: i32 = oh;
        fit_thumb_box(
            ow,
            oh,
            cache_dim,
            cache_dim,
            std::ptr::addr_of_mut!(cw),
            std::ptr::addr_of_mut!(ch),
        );
        let cimg: *mut XImage = if (cw != ow) || (ch != oh) {
            downscale_bgra_fast(full, cw, ch)
        } else {
            full
        };
        if !(cimg).is_null() {
            store_thumb_in_cache(
                factory,
                cache_io_evt,
                path,
                file_size,
                mtime,
                cimg,
                ow,
                oh,
                cache_dim as u16,
            );
        }
        let mut dw: i32 = ow;
        let mut dh: i32 = oh;
        fit_thumb_box(
            ow,
            oh,
            max_w,
            max_h,
            std::ptr::addr_of_mut!(dw),
            std::ptr::addr_of_mut!(dh),
        );
        let thumb: *mut XImage =
            if (!(cimg).is_null()) && ((dw != (*cimg).width) || (dh != (*cimg).height)) {
                downscale_bgra_fast(cimg, dw, dh)
            } else {
                cimg
            };
        if thumb != cimg {
            ximg_free(cimg);
        }
        if (full != cimg) && (full != thumb) {
            ximg_free(full);
        }
        if own_factory {
            (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICImagingFactory) -> u32,
            >((*(*factory).lpVtbl).Release))(factory);
        }
        return thumb;
    }
    let is_jpg: bool = (!(ext).is_null())
        && ((((_wcsicmp(ext, (windows_sys::w!(".jpg") as *mut u16)) == 0i32)
            || (_wcsicmp(ext, (windows_sys::w!(".jpeg") as *mut u16)) == 0i32))
            || (_wcsicmp(ext, (windows_sys::w!(".jpe") as *mut u16)) == 0i32))
            || (_wcsicmp(ext, (windows_sys::w!(".jfif") as *mut u16)) == 0i32));
    let mut parsed_orient: i32 = 1i32;
    let mut have_parsed_orient: bool = false;
    if is_jpg {
        let mut buf_cap: u64 = if (!(scratch_buf).is_null()) && (scratch_cap >= 65536u64) {
            scratch_cap
        } else {
            262144u64
        };
        if buf_cap > 262144u64 {
            buf_cap = 262144u64;
        }
        let hdr: *mut u8 = if (!(scratch_buf).is_null()) && (scratch_cap >= 65536u64) {
            scratch_buf
        } else {
            (malloc(buf_cap)) as *mut u8
        };
        let own_hdr: bool = hdr != scratch_buf;
        if !(hdr).is_null() {
            let first_chunk: u64 = if buf_cap < 65536u64 {
                buf_cap
            } else {
                65536u64
            };
            let mut rd: u64 = read_file_head(path, hdr, first_chunk);
            let mut jinfo: JpegHeaderInfo = unsafe { std::mem::zeroed::<JpegHeaderInfo>() };
            let mut ok: bool = (rd > 16u64)
                && (((fast_jpeg_inspect_buf(hdr, rd, std::ptr::addr_of_mut!(jinfo))) as i32) != 0);
            if ((!ok) && (rd == first_chunk)) && (buf_cap > first_chunk) {
                rd = read_file_head(path, hdr, buf_cap);
                ok = (rd > 16u64)
                    && (((fast_jpeg_inspect_buf(hdr, rd, std::ptr::addr_of_mut!(jinfo))) as i32)
                        != 0);
            }
            if (rd > 16u64) && (jinfo.orient > 0i32) {
                parsed_orient = jinfo.orient;
                have_parsed_orient = true;
            }
            if ((ok as i32) != 0) && (jinfo.thumb_len > 64u64) {
                let mut tinfo: JpegHeaderInfo = unsafe { std::mem::zeroed::<JpegHeaderInfo>() };
                if ((((((fast_jpeg_inspect_buf(
                    (hdr).wrapping_offset((jinfo.thumb_off) as isize),
                    jinfo.thumb_len,
                    std::ptr::addr_of_mut!(tinfo),
                )) as i32)
                    != 0)
                    && (tinfo.orig_w >= 96i32))
                    && (tinfo.orig_h >= 96i32))
                    && ((tinfo.orig_w >= (max_dim / 2i32)) || (tinfo.orig_h >= (max_dim / 2i32))))
                    && (((aspect_matches(jinfo.orig_w, jinfo.orig_h, tinfo.orig_w, tinfo.orig_h))
                        as i32)
                        != 0)
                {
                    let eff_orient: i32 = if ((g_settings.auto_rotate_exif) as i32) != 0 {
                        if jinfo.thumb_orient > 0i32 {
                            jinfo.thumb_orient
                        } else {
                            jinfo.orient
                        }
                    } else {
                        1i32
                    };
                    let swap_wh: bool = (eff_orient == 6i32) || (eff_orient == 8i32);
                    let ow: i32 = if (((g_settings.auto_rotate_exif) as i32) != 0)
                        && ((jinfo.orient == 6i32) || (jinfo.orient == 8i32))
                    {
                        jinfo.orig_h
                    } else {
                        jinfo.orig_w
                    };
                    let oh: i32 = if (((g_settings.auto_rotate_exif) as i32) != 0)
                        && ((jinfo.orient == 6i32) || (jinfo.orient == 8i32))
                    {
                        jinfo.orig_w
                    } else {
                        jinfo.orig_h
                    };
                    let pre_w: i32 = if (swap_wh as i32) != 0 { max_h } else { max_w };
                    let pre_h: i32 = if (swap_wh as i32) != 0 { max_w } else { max_h };
                    let mut thumb: *mut XImage = decode_memory_blob_scaled(
                        factory,
                        (hdr).wrapping_offset((jinfo.thumb_off) as isize),
                        jinfo.thumb_len,
                        pre_w,
                        pre_h,
                    );
                    if !(thumb).is_null() {
                        if eff_orient > 1i32 {
                            thumb = apply_exif_orientation(thumb, eff_orient);
                        }
                        if !(orig_w).is_null() {
                            (*orig_w) = ow;
                        }
                        if !(orig_h).is_null() {
                            (*orig_h) = oh;
                        }
                        if file_size > 0i64 {
                            if (((eff_orient <= 1i32) && (tinfo.orig_w <= 540i32))
                                && (tinfo.orig_h <= 540i32))
                                && (jinfo.thumb_len <= 49152u64)
                            {
                                xthumb_cache_store(
                                    path,
                                    file_size,
                                    mtime,
                                    (hdr).wrapping_offset((jinfo.thumb_off) as isize),
                                    (jinfo.thumb_len) as u32,
                                    ow,
                                    oh,
                                    0u16,
                                    (if tinfo.orig_w > tinfo.orig_h {
                                        tinfo.orig_w
                                    } else {
                                        tinfo.orig_h
                                    }) as u16,
                                    cache_io_evt,
                                );
                            } else {
                                store_thumb_in_cache(
                                    factory,
                                    cache_io_evt,
                                    path,
                                    file_size,
                                    mtime,
                                    thumb,
                                    ow,
                                    oh,
                                    max_dim as u16,
                                );
                            }
                        }
                        if own_hdr {
                            free((hdr) as *mut c_void);
                        }
                        if own_factory {
                            (std::mem::transmute::<
                                *mut c_void,
                                unsafe extern "C" fn(*mut IWICImagingFactory) -> u32,
                            >((*(*factory).lpVtbl).Release))(factory);
                        }
                        return thumb;
                    }
                }
            }
            if own_hdr {
                free((hdr) as *mut c_void);
            }
        }
    }
    let mut decoder: *mut IWICBitmapDecoder = std::ptr::null_mut::<IWICBitmapDecoder>();
    let mut thumb: *mut XImage = std::ptr::null_mut::<XImage>();
    if (std::mem::transmute::<
        *mut c_void,
        unsafe extern "C" fn(
            *mut IWICImagingFactory,
            *mut u16,
            *mut _GUID,
            u32,
            i32,
            *mut *mut IWICBitmapDecoder,
        ) -> i32,
    >((*(*factory).lpVtbl).CreateDecoderFromFilename))(
        factory,
        path,
        std::ptr::null_mut::<_GUID>(),
        2147483648u32,
        WICDecodeMetadataCacheOnDemand,
        std::ptr::addr_of_mut!(decoder),
    ) >= 0i32
    {
        let mut frame: *mut IWICBitmapFrameDecode = std::ptr::null_mut::<IWICBitmapFrameDecode>();
        if (std::mem::transmute::<
            *mut c_void,
            unsafe extern "C" fn(
                *mut IWICBitmapDecoder,
                u32,
                *mut *mut IWICBitmapFrameDecode,
            ) -> i32,
        >((*(*decoder).lpVtbl).GetFrame))(decoder, 0u32, std::ptr::addr_of_mut!(frame))
            >= 0i32
        {
            let mut w: u32 = 0u32;
            let mut h: u32 = 0u32;
            if (((std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICBitmapFrameDecode, *mut u32, *mut u32) -> i32,
            >((*(*frame).lpVtbl).GetSize))(
                frame,
                std::ptr::addr_of_mut!(w),
                std::ptr::addr_of_mut!(h),
            ) >= 0i32)
                && (w > 0u32))
                && (h > 0u32)
            {
                let mut orient: i32 = 1i32;
                if (((g_settings.auto_rotate_exif) as i32) != 0) && ((is_jpg as i32) != 0) {
                    orient = if (have_parsed_orient as i32) != 0 {
                        parsed_orient
                    } else {
                        read_jpeg_exif_orientation(path)
                    };
                }
                let swap_wh: bool = (orient == 6i32) || (orient == 8i32);
                let ow: i32 = if (swap_wh as i32) != 0 {
                    h as i32
                } else {
                    w as i32
                };
                let oh: i32 = if (swap_wh as i32) != 0 {
                    w as i32
                } else {
                    h as i32
                };
                if !(orig_w).is_null() {
                    (*orig_w) = ow;
                }
                if !(orig_h).is_null() {
                    (*orig_h) = oh;
                }
                let mut src: *mut IWICBitmapSource = (frame) as *mut IWICBitmapSource;
                let mut embedded: *mut IWICBitmapSource = std::ptr::null_mut::<IWICBitmapSource>();
                let mut sw: u32 = w;
                let mut sh: u32 = h;
                if ((std::mem::transmute::<
                    *mut c_void,
                    unsafe extern "C" fn(
                        *mut IWICBitmapFrameDecode,
                        *mut *mut IWICBitmapSource,
                    ) -> i32,
                >((*(*frame).lpVtbl).GetThumbnail))(
                    frame, std::ptr::addr_of_mut!(embedded)
                ) >= 0i32)
                    && (!(embedded).is_null())
                {
                    let mut tw: u32 = 0u32;
                    let mut th: u32 = 0u32;
                    if (((((std::mem::transmute::<
                        *mut c_void,
                        unsafe extern "C" fn(*mut IWICBitmapSource, *mut u32, *mut u32) -> i32,
                    >((*(*embedded).lpVtbl).GetSize))(
                        embedded,
                        std::ptr::addr_of_mut!(tw),
                        std::ptr::addr_of_mut!(th),
                    ) >= 0i32)
                        && (tw >= 96u32))
                        && (th >= 96u32))
                        && (((tw as i32) >= (max_dim / 2i32)) || ((th as i32) >= (max_dim / 2i32))))
                        && (((aspect_matches(w as i32, h as i32, tw as i32, th as i32)) as i32)
                            != 0)
                    {
                        src = embedded;
                        sw = tw;
                        sh = th;
                    } else {
                        (std::mem::transmute::<
                            *mut c_void,
                            unsafe extern "C" fn(*mut IWICBitmapSource) -> u32,
                        >((*(*embedded).lpVtbl).Release))(embedded);
                        embedded = std::ptr::null_mut::<IWICBitmapSource>();
                    }
                }
                let cache_dim: i32 = if max_dim > 256i32 { max_dim } else { 256i32 };
                let mut cw: i32 = sw as i32;
                let mut ch: i32 = sh as i32;
                fit_thumb_box(
                    sw as i32,
                    sh as i32,
                    cache_dim,
                    cache_dim,
                    std::ptr::addr_of_mut!(cw),
                    std::ptr::addr_of_mut!(ch),
                );
                let mut cimg: *mut XImage =
                    decode_wic_source_scaled(factory, src, sw, sh, cw as u32, ch as u32);
                if (!(cimg).is_null()) && (orient > 1i32) {
                    cimg = apply_exif_orientation(cimg, orient);
                }
                if !(cimg).is_null() {
                    if file_size > 0i64 {
                        store_thumb_in_cache(
                            factory,
                            cache_io_evt,
                            path,
                            file_size,
                            mtime,
                            cimg,
                            ow,
                            oh,
                            cache_dim as u16,
                        );
                    }
                    let mut dw: i32 = (*cimg).width;
                    let mut dh: i32 = (*cimg).height;
                    fit_thumb_box(
                        (*cimg).width,
                        (*cimg).height,
                        max_w,
                        max_h,
                        std::ptr::addr_of_mut!(dw),
                        std::ptr::addr_of_mut!(dh),
                    );
                    if (dw != (*cimg).width) || (dh != (*cimg).height) {
                        thumb = downscale_bgra_fast(cimg, dw, dh);
                        ximg_free(cimg);
                    } else {
                        thumb = cimg;
                    }
                }
                if !(embedded).is_null() {
                    (std::mem::transmute::<
                        *mut c_void,
                        unsafe extern "C" fn(*mut IWICBitmapSource) -> u32,
                    >((*(*embedded).lpVtbl).Release))(embedded);
                }
            }
            (std::mem::transmute::<
                *mut c_void,
                unsafe extern "C" fn(*mut IWICBitmapFrameDecode) -> u32,
            >((*(*frame).lpVtbl).Release))(frame);
        }
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICBitmapDecoder) -> u32>(
            (*(*decoder).lpVtbl).Release,
        ))(decoder);
    }
    if own_factory {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut IWICImagingFactory) -> u32>(
            (*(*factory).lpVtbl).Release,
        ))(factory);
    }
    return thumb;
}

pub unsafe extern "C" fn ximg_generate_thumbnail(
    path: *mut u16,
    mut max_size: i32,
    orig_w: *mut i32,
    orig_h: *mut i32,
) -> *mut XImage {
    if max_size < 16i32 {
        max_size = 160i32;
    }
    return ximg_generate_thumbnail_ex(
        std::ptr::null_mut::<c_void>(),
        std::ptr::null_mut::<u8>(),
        0u64,
        std::ptr::null_mut::<c_void>(),
        path,
        0i64,
        0u64,
        max_size,
        max_size,
        orig_w,
        orig_h,
    );
}

pub unsafe extern "C" fn save_pdf(
    pages: *mut *mut XImage,
    page_count: i32,
    pdf_path: *mut u16,
    jpeg_quality: i32,
    replace: bool,
) -> bool {
    if ((pages).is_null()) || (page_count <= 0i32) {
        return false;
    }
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let f: *mut _iobuf = xfile_stage(pdf_path, std::ptr::addr_of_mut!(tmp) as *mut u16);
    if (f).is_null() {
        return false;
    }
    let total_objs: i32 = 2i32 + (page_count * 3i32);
    let offsets: *mut i32 = (calloc((total_objs + 1i32) as u64, 4u64)) as *mut i32;
    if (offsets).is_null() {
        return xfile_finish(
            f,
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            pdf_path,
            false,
            replace,
        );
    }
    fprintf(
        f,
        b"%%PDF-1.4\x0a%%\xe2\xe3\xcf\xd3\x0a\x00".as_ptr() as *mut i8,
    );
    (*(offsets).offset((1i32) as isize)) = ftell(f);
    fprintf(
        f,
        b"1 0 obj\x0a<< /Type /Catalog /Pages 2 0 R >>\x0aendobj\x0a\x00".as_ptr() as *mut i8,
    );
    (*(offsets).offset((2i32) as isize)) = ftell(f);
    fprintf(
        f,
        b"2 0 obj\x0a<< /Type /Pages /Count %d /Kids [\x00".as_ptr() as *mut i8,
        page_count,
    );
    {
        let mut i: i32 = 0i32;
        while i < page_count {
            {
                fprintf(f, b" %d 0 R\x00".as_ptr() as *mut i8, 3i32 + (i * 3i32));
            }
            i += 1;
        }
    }
    fprintf(f, b" ] >>\x0aendobj\x0a\x00".as_ptr() as *mut i8);
    {
        let mut i: i32 = 0i32;
        while i < page_count {
            {
                let pg: *mut XImage = *(pages).offset((i) as isize);
                let mut jpg_sz: u64 = 0u64;
                let jpg: *mut u8 = ximg_encode_memory(
                    pg,
                    (windows_sys::w!(".jpg") as *mut u16),
                    jpeg_quality,
                    std::ptr::addr_of_mut!(jpg_sz),
                );
                if (jpg).is_null() {
                    free((offsets) as *mut c_void);
                    return xfile_finish(
                        f,
                        std::ptr::addr_of_mut!(tmp) as *mut u16,
                        pdf_path,
                        false,
                        replace,
                    );
                }
                let page_id: i32 = 3i32 + (i * 3i32);
                let img_id: i32 = page_id + 1i32;
                let cnt_id: i32 = page_id + 2i32;
                let pt_w: f64 = ((((*pg).width) as f64) * 72.0f64) / 96.0f64;
                let pt_h: f64 = ((((*pg).height) as f64) * 72.0f64) / 96.0f64;
                (*(offsets).offset((page_id) as isize)) = ftell(f);
                fprintf(f,b"%d 0 obj\x0a<< /Type /Page /Parent 2 0 R /MediaBox [0 0 %.2f %.2f] /Resources << /XObject << /Im0 %d 0 R >> >> /Contents %d 0 R >>\x0aendobj\x0a\x00".as_ptr() as *mut i8,page_id,pt_w,pt_h,img_id,cnt_id);
                (*(offsets).offset((img_id) as isize)) = ftell(f);
                fprintf(f,b"%d 0 obj\x0a<< /Type /XObject /Subtype /Image /Width %d /Height %d /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length %zu >>\x0astream\x0a\x00".as_ptr() as *mut i8,img_id,(*pg).width,(*pg).height,jpg_sz);
                let written: bool = fwrite((jpg) as *mut c_void, 1u64, jpg_sz, f) == jpg_sz;
                free((jpg) as *mut c_void);
                if (!written) || (ftell(f) < 0i32) {
                    free((offsets) as *mut c_void);
                    return xfile_finish(
                        f,
                        std::ptr::addr_of_mut!(tmp) as *mut u16,
                        pdf_path,
                        false,
                        replace,
                    );
                }
                fprintf(f, b"\x0aendstream\x0aendobj\x0a\x00".as_ptr() as *mut i8);
                let mut content: [i8; 128] = unsafe { std::mem::zeroed::<[i8; 128]>() };
                let clen: i32 = snprintf(
                    std::ptr::addr_of_mut!(content) as *mut i8,
                    128u64,
                    b"q\x0a%.2f 0 0 %.2f 0 0 cm\x0a/Im0 Do\x0aQ\x0a\x00".as_ptr() as *mut i8,
                    pt_w,
                    pt_h,
                );
                (*(offsets).offset((cnt_id) as isize)) = ftell(f);
                fprintf(
                    f,
                    b"%d 0 obj\x0a<< /Length %d >>\x0astream\x0a%sendstream\x0aendobj\x0a\x00"
                        .as_ptr() as *mut i8,
                    cnt_id,
                    clen,
                    std::ptr::addr_of_mut!(content) as *mut i8,
                );
            }
            i += 1;
        }
    }
    let xref_pos: i32 = ftell(f);
    fprintf(
        f,
        b"xref\x0a0 %d\x0a0000000000 65535 f \x0a\x00".as_ptr() as *mut i8,
        total_objs + 1i32,
    );
    {
        let mut i: i32 = 1i32;
        while i <= total_objs {
            {
                fprintf(
                    f,
                    b"%010ld 00000 n \x0a\x00".as_ptr() as *mut i8,
                    *(offsets).offset((i) as isize),
                );
            }
            i += 1;
        }
    }
    fprintf(
        f,
        b"trailer\x0a<< /Size %d /Root 1 0 R >>\x0astartxref\x0a%ld\x0a%%%%EOF\x0a\x00".as_ptr()
            as *mut i8,
        total_objs + 1i32,
        xref_pos,
    );
    free((offsets) as *mut c_void);
    return xfile_finish(
        f,
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        pdf_path,
        xref_pos > 0i32,
        replace,
    );
}

pub unsafe extern "C" fn ximg_save_pdf_pages(
    pages: *mut *mut XImage,
    count: i32,
    path: *mut u16,
    quality: i32,
) -> bool {
    return save_pdf(pages, count, path, quality, true);
}

pub unsafe extern "C" fn ximg_save_ex(
    img: *mut XImage,
    path: *mut u16,
    quality: i32,
    replace: bool,
) -> bool {
    if ((((img).is_null()) || ((*img).pixels().is_empty())) || ((path).is_null()))
        || (!((*(path).offset((0i32) as isize)) != 0))
    {
        return false;
    }
    let ext: *mut u16 = PathFindExtensionW(path);
    if ((ext).is_null()) || (!((*(ext).offset((0i32) as isize)) != 0)) {
        return false;
    }
    if GetFileAttributesW(path) != ((-1i32) as u32) {
        if !replace {
            return false;
        }
        if (((!(_wcsicmp(ext, (windows_sys::w!(".gif") as *mut u16)) != 0))
            || (!(_wcsicmp(ext, (windows_sys::w!(".tif") as *mut u16)) != 0)))
            || (!(_wcsicmp(ext, (windows_sys::w!(".tiff") as *mut u16)) != 0)))
            && (read_frame_count(path) != 1i32)
        {
            return false;
        }
    }
    if _wcsicmp(ext, (windows_sys::w!(".tga") as *mut u16)) == 0i32 {
        return save_tga_native(img, path, replace);
    }
    if _wcsicmp(ext, (windows_sys::w!(".pdf") as *mut u16)) == 0i32 {
        let mut arr: [*mut XImage; 1] = [img];
        return save_pdf(
            std::ptr::addr_of_mut!(arr) as *mut *mut XImage,
            1i32,
            path,
            quality,
            replace,
        );
    }
    let mut sz: u64 = 0u64;
    let bytes: *mut u8 = ximg_encode_memory(img, ext, quality, std::ptr::addr_of_mut!(sz));
    if ((bytes).is_null()) || (!(sz != 0)) {
        free((bytes) as *mut c_void);
        return false;
    }
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let f: *mut _iobuf = xfile_stage(path, std::ptr::addr_of_mut!(tmp) as *mut u16);
    let ok: bool = (!(f).is_null()) && (fwrite((bytes) as *mut c_void, 1u64, sz, f) == sz);
    free((bytes) as *mut c_void);
    return xfile_finish(
        f,
        std::ptr::addr_of_mut!(tmp) as *mut u16,
        path,
        ok,
        replace,
    );
}

pub unsafe extern "C" fn ximg_save(img: *mut XImage, path: *mut u16, quality: i32) -> bool {
    return ximg_save_ex(img, path, quality, true);
}

pub unsafe extern "C" fn ximg_draw_checkerboard(
    hdc: *mut HDC__,
    dx: i32,
    dy: i32,
    dw: i32,
    dh: i32,
) {
    if (((hdc).is_null()) || (dw <= 0i32)) || (dh <= 0i32) {
        return;
    }
    let mut pat: Layout140867 = unsafe { std::mem::zeroed::<Layout140867>() };
    memset(
        (std::ptr::addr_of_mut!(pat.bih)) as *mut c_void,
        0i32,
        40u64 as usize,
    );
    pat.bih.biSize = 40u32;
    pat.bih.biWidth = 16i32;
    pat.bih.biHeight = -16i32;
    pat.bih.biPlanes = 1u16;
    pat.bih.biBitCount = 32u16;
    pat.bih.biCompression = 0u32;
    {
        let mut y: i32 = 0i32;
        while y < 16i32 {
            {
                {
                    let mut x: i32 = 0i32;
                    while x < 16i32 {
                        {
                            let light: bool = (((x >> 3i32) ^ (y >> 3i32)) & 1i32) == 0i32;
                            pat.pixels[((y * 16i32) + x) as usize] = if (light as i32) != 0 {
                                16777215u32
                            } else {
                                13948116u32
                            };
                        }
                        x += 1;
                    }
                }
            }
            y += 1;
        }
    }
    let br: *mut HBRUSH__ =
        CreateDIBPatternBrushPt((std::ptr::addr_of_mut!(pat)) as *mut c_void, 0u32);
    if (br).is_null() {
        return;
    }
    let mut old_org: tagPOINT = tagPOINT { x: 0i32, y: 0i32 };
    SetBrushOrgEx(hdc, dx, dy, std::ptr::addr_of_mut!(old_org));
    let mut rc: tagRECT = tagRECT {
        left: dx,
        top: dy,
        right: (dx + dw),
        bottom: (dy + dh),
    };
    FillRect(hdc, std::ptr::addr_of_mut!(rc), br);
    SetBrushOrgEx(hdc, old_org.x, old_org.y, std::ptr::null_mut::<tagPOINT>());
    DeleteObject((br) as *mut c_void);
}

pub unsafe extern "C" fn draw_alpha_subrect_to_hdc(
    hdc: *mut HDC__,
    img: *mut XImage,
    dx: i32,
    dy: i32,
    dw: i32,
    dh: i32,
    sx: i32,
    sy: i32,
    sw: i32,
    sh: i32,
    smooth: bool,
    checkerboard: bool,
) {
    if (((((((hdc).is_null()) || ((img).is_null())) || ((*img).pixels().is_empty()))
        || (dw <= 0i32))
        || (dh <= 0i32))
        || (sw <= 0i32))
        || (sh <= 0i32)
    {
        return;
    }
    let mut vx0: i32 = dx;
    let mut vy0: i32 = dy;
    let mut vx1 = dx.saturating_add(dw);
    let mut vy1 = dy.saturating_add(dh);
    let mut clip: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    let clip_res: i32 = GetClipBox(hdc, std::ptr::addr_of_mut!(clip));
    if clip_res == 1i32 {
        return;
    }
    if clip_res != 0i32 {
        if clip.left > vx0 {
            vx0 = clip.left;
        }
        if clip.top > vy0 {
            vy0 = clip.top;
        }
        if clip.right < vx1 {
            vx1 = clip.right;
        }
        if clip.bottom < vy1 {
            vy1 = clip.bottom;
        }
    }
    let vw = vx1.saturating_sub(vx0);
    let vh = vy1.saturating_sub(vy0);
    if (vw <= 0i32) || (vh <= 0i32) {
        return;
    }
    if checkerboard {
        ximg_draw_checkerboard(hdc, vx0, vy0, vw, vh);
    }
    let Some(pixel_count) = vw.checked_mul(vh).filter(|n| *n <= i32::MAX / 4) else {
        return;
    };
    let is_printer: bool = GetDeviceCaps(hdc, 2i32) == 2i32;
    let mut bmi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
    memset(
        (std::ptr::addr_of_mut!(bmi)) as *mut c_void,
        0i32,
        44u64 as usize,
    );
    bmi.bmiHeader.biSize = 40u32;
    bmi.bmiHeader.biWidth = vw;
    bmi.bmiHeader.biHeight = -vh;
    bmi.bmiHeader.biPlanes = 1u16;
    bmi.bmiHeader.biBitCount = 32u16;
    bmi.bmiHeader.biCompression = 0u32;
    let mut dib_bits: *mut c_void = std::ptr::null_mut::<c_void>();
    let hbmp: *mut HBITMAP__ = CreateDIBSection(
        hdc,
        std::ptr::addr_of_mut!(bmi),
        0u32,
        std::ptr::addr_of_mut!(dib_bits),
        std::ptr::null_mut::<c_void>(),
        0u32,
    );
    if ((hbmp).is_null()) || ((dib_bits).is_null()) {
        if !(hbmp).is_null() {
            DeleteObject((hbmp) as *mut c_void);
        }
        return;
    }

    // SAFETY: The 32-bit top-down DIB has exactly vw * vh pixels. All pixels
    // are written before GDI uses the surface, with no overlapping GDI access.
    let dst_bits = dib_bits.cast::<u8>();
    dib_bits
        .cast::<[u8; 4]>()
        .write_bytes(0, pixel_count as usize);
    let surface = std::slice::from_raw_parts_mut(dib_bits.cast::<[u8; 4]>(), pixel_count as usize);
    (*img).draw_alpha(
        surface,
        vw as usize,
        [vx0 as i64 - dx as i64, vy0 as i64 - dy as i64],
        [sx, sy, sw, sh],
        [dw, dh],
        smooth,
        is_printer,
    );
    if is_printer {
        SetDIBitsToDevice(
            hdc,
            vx0,
            vy0,
            vw as u32,
            vh as u32,
            0i32,
            0i32,
            0u32,
            vh as u32,
            (dst_bits) as *mut c_void,
            std::ptr::addr_of_mut!(bmi),
            0u32,
        );
    } else {
        let sdc: *mut HDC__ = CreateCompatibleDC(hdc);
        if !(sdc).is_null() {
            let old: *mut c_void = SelectObject(sdc, (hbmp) as *mut c_void);
            let mut bf: _BLENDFUNCTION = unsafe { std::mem::zeroed::<_BLENDFUNCTION>() };
            bf.BlendOp = 0u8;
            bf.BlendFlags = 0u8;
            bf.SourceConstantAlpha = 255u8;
            bf.AlphaFormat = 1u8;
            AlphaBlend(hdc, vx0, vy0, vw, vh, sdc, 0i32, 0i32, vw, vh, bf);
            SelectObject(sdc, old);
            DeleteDC(sdc);
        }
    }
    DeleteObject((hbmp) as *mut c_void);
}

pub unsafe extern "C" fn ximg_draw_subrect_to_hdc(
    hdc: *mut HDC__,
    img: *mut XImage,
    dx: i32,
    dy: i32,
    dw: i32,
    dh: i32,
    sx: i32,
    sy: i32,
    sw: i32,
    sh: i32,
    smooth: bool,
    checkerboard: bool,
) {
    if (((((((hdc).is_null()) || ((img).is_null())) || ((*img).pixels().is_empty()))
        || (dw <= 0i32))
        || (dh <= 0i32))
        || (sw <= 0i32))
        || (sh <= 0i32)
    {
        return;
    }
    if ximg_has_alpha(img) {
        draw_alpha_subrect_to_hdc(
            hdc,
            img,
            dx,
            dy,
            dw,
            dh,
            sx,
            sy,
            sw,
            sh,
            smooth,
            checkerboard,
        );
        return;
    }
    let mut bmi: tagBITMAPINFO = unsafe { std::mem::zeroed::<tagBITMAPINFO>() };
    memset(
        (std::ptr::addr_of_mut!(bmi)) as *mut c_void,
        0i32,
        44u64 as usize,
    );
    bmi.bmiHeader.biSize = 40u32;
    bmi.bmiHeader.biWidth = (*img).width;
    bmi.bmiHeader.biHeight = -(*img).height;
    bmi.bmiHeader.biPlanes = 1u16;
    bmi.bmiHeader.biBitCount = 32u16;
    bmi.bmiHeader.biCompression = 0u32;
    if (((((sx == 0i32) && (sy == 0i32)) && (sw == (*img).width)) && (sh == (*img).height))
        && (dw == (*img).width))
        && (dh == (*img).height)
    {
        SetDIBitsToDevice(
            hdc,
            dx,
            dy,
            dw as u32,
            dh as u32,
            0i32,
            0i32,
            0u32,
            ((*img).height) as u32,
            ((*img).bytes().as_ptr().cast_mut()) as *mut c_void,
            std::ptr::addr_of_mut!(bmi),
            0u32,
        );
        return;
    }
    SetStretchBltMode(hdc, if (smooth as i32) != 0 { 4i32 } else { 3i32 });
    if smooth {
        SetBrushOrgEx(hdc, 0i32, 0i32, std::ptr::null_mut::<tagPOINT>());
    }
    StretchDIBits(
        hdc,
        dx,
        dy,
        dw,
        dh,
        sx,
        ((*img).height - sy) - sh,
        sw,
        sh,
        ((*img).bytes().as_ptr().cast_mut()) as *mut c_void,
        std::ptr::addr_of_mut!(bmi),
        0u32,
        13369376u32,
    );
}

pub unsafe extern "C" fn ximg_draw_to_hdc_ex(
    hdc: *mut HDC__,
    img: *mut XImage,
    dx: i32,
    dy: i32,
    dw: i32,
    dh: i32,
    smooth: bool,
    checkerboard: bool,
) {
    if (((((hdc).is_null()) || ((img).is_null())) || ((*img).pixels().is_empty())) || (dw <= 0i32))
        || (dh <= 0i32)
    {
        return;
    }
    ximg_draw_subrect_to_hdc(
        hdc,
        img,
        dx,
        dy,
        dw,
        dh,
        0i32,
        0i32,
        (*img).width,
        (*img).height,
        smooth,
        checkerboard,
    );
}

pub unsafe extern "C" fn ximg_draw_to_hdc(
    hdc: *mut HDC__,
    img: *mut XImage,
    dx: i32,
    dy: i32,
    dw: i32,
    dh: i32,
    smooth: bool,
) {
    ximg_draw_to_hdc_ex(hdc, img, dx, dy, dw, dh, smooth, true);
}

pub unsafe extern "C" fn ximg_copy_to_clipboard(owner: *mut HWND__, img: *mut XImage) -> bool {
    if ((((img).is_null()) || ((*img).pixels().is_empty())) || ((*img).width <= 0i32))
        || ((*img).height <= 0i32)
    {
        return false;
    }
    let w: i32 = (*img).width;
    let h: i32 = (*img).height;
    let dib_stride: u64 = (((w as u64) * 3u64) + 3u64) & ((!3u32) as u64);
    let pixel_bytes: u64 = dib_stride * (h as u64);
    let dib_total: u64 = 40u64 + pixel_bytes;
    let mut png_sz: u64 = 0u64;
    let png_bytes: *mut u8 = ximg_encode_memory(
        img,
        (windows_sys::w!(".png") as *mut u16),
        100i32,
        std::ptr::addr_of_mut!(png_sz),
    );
    let mut hPng: *mut c_void = std::ptr::null_mut::<c_void>();
    if (!(png_bytes).is_null()) && (png_sz > 0u64) {
        hPng = GlobalAlloc(2u32, png_sz);
        if !(hPng).is_null() {
            let dst: *mut c_void = GlobalLock(hPng);
            if !(dst).is_null() {
                memcpy(dst, (png_bytes) as *mut c_void, png_sz as usize);
                GlobalUnlock(hPng);
            } else {
                GlobalFree(hPng);
                hPng = std::ptr::null_mut::<c_void>();
            }
        }
    }
    free((png_bytes) as *mut c_void);
    let mut hDib: *mut c_void = GlobalAlloc(2u32, dib_total);
    if (hDib).is_null() {
        if !(hPng).is_null() {
            GlobalFree(hPng);
        }
        return false;
    }
    let dib_ptr: *mut u8 = (GlobalLock(hDib)) as *mut u8;
    if (dib_ptr).is_null() {
        GlobalFree(hDib);
        if !(hPng).is_null() {
            GlobalFree(hPng);
        }
        return false;
    }
    let bih: *mut tagBITMAPINFOHEADER = (dib_ptr) as *mut tagBITMAPINFOHEADER;
    memset((bih) as *mut c_void, 0i32, 40u64 as usize);
    (*bih).biSize = 40u32;
    (*bih).biWidth = w;
    (*bih).biHeight = h;
    (*bih).biPlanes = 1u16;
    (*bih).biBitCount = 24u16;
    (*bih).biCompression = 0u32;
    (*bih).biSizeImage = pixel_bytes as u32;
    // SAFETY: GlobalLock succeeded for a 40-byte header plus pixel_bytes.
    dib_ptr.add(40).write_bytes(0, pixel_bytes as usize);
    let dst = std::slice::from_raw_parts_mut(dib_ptr.add(40), pixel_bytes as usize);
    (*img).clipboard_dib(dst, dib_stride as usize);
    GlobalUnlock(hDib);
    if !(OpenClipboard(owner) != 0) {
        GlobalFree(hDib);
        if !(hPng).is_null() {
            GlobalFree(hPng);
        }
        return false;
    }
    let mut ok: bool = false;
    if EmptyClipboard() != 0 {
        if !(hPng).is_null() {
            let cf_png: u32 = RegisterClipboardFormatW((windows_sys::w!("PNG") as *mut u16));
            if (cf_png != 0) && (!(SetClipboardData(cf_png, hPng)).is_null()) {
                hPng = std::ptr::null_mut::<c_void>();
                ok = true;
            }
        }
        if !(SetClipboardData(8u32, hDib)).is_null() {
            hDib = std::ptr::null_mut::<c_void>();
            ok = true;
        }
    }
    CloseClipboard();
    if !(hDib).is_null() {
        GlobalFree(hDib);
    }
    if !(hPng).is_null() {
        GlobalFree(hPng);
    }
    return ok;
}

pub unsafe extern "C" fn ximg_copy_file_to_clipboard(owner: *mut HWND__, path: *mut u16) -> bool {
    if ((path).is_null()) || (!((*(path).offset((0i32) as isize)) != 0)) {
        return false;
    }
    let len: u64 = wcslen(path);
    let total: u64 = 20u64 + ((len + 2u64) * 2u64);
    let mut hDrop: *mut c_void = GlobalAlloc((2i32 | 64i32) as u32, total);
    if (hDrop).is_null() {
        return false;
    }
    let df: *mut _DROPFILES = (GlobalLock(hDrop)) as *mut _DROPFILES;
    if (df).is_null() {
        GlobalFree(hDrop);
        return false;
    }
    (*df).pFiles = 20u32;
    (*df).fWide = 1i32;
    memcpy(
        (((df) as *mut u8).wrapping_offset((20u64) as isize)) as *mut c_void,
        (path) as *mut c_void,
        ((len + 1u64) * 2u64) as usize,
    );
    GlobalUnlock(hDrop);
    if !(OpenClipboard(owner) != 0) {
        GlobalFree(hDrop);
        return false;
    }
    let mut ok: bool = false;
    if (EmptyClipboard() != 0) && (!(SetClipboardData(15u32, hDrop)).is_null()) {
        hDrop = std::ptr::null_mut::<c_void>();
        ok = true;
    }
    CloseClipboard();
    if !(hDrop).is_null() {
        GlobalFree(hDrop);
    }
    return ok;
}

pub unsafe extern "C" fn ximg_copy_text_to_clipboard(owner: *mut HWND__, text: *mut u16) -> bool {
    if ((text).is_null()) || (!((*(text).offset((0i32) as isize)) != 0)) {
        return false;
    }
    let bytes: u64 = (wcslen(text) + 1u64) * 2u64;
    let mut hTxt: *mut c_void = GlobalAlloc(2u32, bytes);
    if (hTxt).is_null() {
        return false;
    }
    let dst: *mut c_void = GlobalLock(hTxt);
    if (dst).is_null() {
        GlobalFree(hTxt);
        return false;
    }
    memcpy(dst, (text) as *mut c_void, bytes as usize);
    GlobalUnlock(hTxt);
    if !(OpenClipboard(owner) != 0) {
        GlobalFree(hTxt);
        return false;
    }
    let mut ok: bool = false;
    if (EmptyClipboard() != 0) && (!(SetClipboardData(13u32, hTxt)).is_null()) {
        hTxt = std::ptr::null_mut::<c_void>();
        ok = true;
    }
    CloseClipboard();
    if !(hTxt).is_null() {
        GlobalFree(hTxt);
    }
    return ok;
}
