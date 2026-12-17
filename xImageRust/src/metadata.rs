use super::*;
pub unsafe extern "C" fn xmeta_is_jpeg(path: *mut u16) -> bool {
    if path.is_null() {
        return false;
    }
    let ext: *mut u16 = PathFindExtensionW(path);
    if (ext).is_null() {
        return false;
    }
    return (((_wcsicmp(ext, (windows_sys::w!(".jpg") as *mut u16)) == 0i32)
        || (_wcsicmp(ext, (windows_sys::w!(".jpeg") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".jpe") as *mut u16)) == 0i32))
        || (_wcsicmp(ext, (windows_sys::w!(".jfif") as *mut u16)) == 0i32);
}

use std::io::{self, Read};

fn header(file: impl Read) -> Option<Vec<u8>> {
    let mut data = Vec::new();
    file.take(512 * 1024).read_to_end(&mut data).ok()?;
    Some(data)
}
fn copy_comment(dst: &mut [i8], src: &[u8]) {
    let n = src.len().min(dst.len() - 1);
    for (a, &b) in dst.iter_mut().zip(&src[..n]) {
        *a = b as i8;
    }
    dst[n] = 0;
}
pub unsafe fn xmeta_read_jpeg_comment(path: *mut u16, out: *mut i8, cap: u64) -> bool {
    if out.is_null() || cap == 0 || cap > isize::MAX as u64 {
        return false;
    }
    out.write(0);
    let Some(data) = open_image_file(path).and_then(header) else {
        return false;
    };
    let Some(comment) = image::inspect_jpeg(&data, None).1 else {
        return false;
    };
    let count = comment.len().min(cap as usize - 1);
    // Only initialize the bytes the caller needs, including the terminator.
    std::ptr::copy_nonoverlapping(comment.as_ptr().cast::<i8>(), out, count);
    out.add(count).write(0);
    true
}

// Keep only one JPEG segment in memory. After the scan marker, preserve
// the compressed data byte for byte. An incomplete header cancels the save.
fn rewrite_comment(
    mut src: impl Read,
    comment: &[u8],
    mut emit: impl FnMut(&[u8]) -> io::Result<()>,
) -> io::Result<()> {
    fn byte(src: &mut impl Read) -> io::Result<u8> {
        let mut b = [0];
        src.read_exact(&mut b)?;
        Ok(b[0])
    }
    let mut start = [0; 2];
    src.read_exact(&mut start)?;
    if start != [255, 216] {
        return Err(io::ErrorKind::InvalidData.into());
    }
    emit(&start)?;
    let mut pending = !comment.is_empty();
    let mut buf = [0; 65536];
    loop {
        if byte(&mut src)? != 255 {
            return Err(io::ErrorKind::InvalidData.into());
        }
        let mut marker = byte(&mut src)?;
        while marker == 255 {
            emit(&[255])?;
            marker = byte(&mut src)?;
        }
        if pending && matches!(marker, 0xfe | 0xda | 0xd9) {
            let len = u16::try_from(comment.len() + 2).map_err(|_| io::ErrorKind::InvalidInput)?;
            emit(&[255, 254])?;
            emit(&len.to_be_bytes())?;
            emit(comment)?;
            pending = false;
        }
        if marker != 0xfe {
            emit(&[255, marker])?
        }
        if marker == 0xda || marker == 0xd9 {
            loop {
                let n = src.read(&mut buf)?;
                if n == 0 {
                    return Ok(());
                }
                emit(&buf[..n])?;
            }
        }
        if matches!(marker, 1 | 0xd0..=0xd7) {
            continue;
        }
        src.read_exact(&mut buf[..2])?;
        let len = u16::from_be_bytes([buf[0], buf[1]]) as usize;
        if len < 2 {
            return Err(io::ErrorKind::InvalidData.into());
        }
        src.read_exact(&mut buf[2..len])?;
        if marker != 0xfe {
            emit(&buf[..len])?
        }
    }
}

pub unsafe fn xmeta_write_jpeg_comment_lossless(path: *mut u16, comment: *mut i8) -> bool {
    if !xmeta_is_jpeg(path) {
        return false;
    }
    let Some(input) = open_image_file(path) else {
        return false;
    };
    let text = if comment.is_null() {
        &[][..]
    } else {
        std::ffi::CStr::from_ptr(comment).to_bytes()
    };
    let mut temp = [0u16; 260];
    let f = xfile_stage(path, temp.as_mut_ptr());
    if f.is_null() {
        return false;
    }
    let result = rewrite_comment(input, &text[..text.len().min(65533)], |bytes| {
        let len = bytes.len() as u64;
        if fwrite(bytes.as_ptr().cast_mut().cast(), 1, len, f) == len {
            Ok(())
        } else {
            Err(io::ErrorKind::WriteZero.into())
        }
    });
    xfile_finish(f, temp.as_mut_ptr(), path, result.is_ok(), true)
}

pub unsafe fn xmeta_read(path: *mut u16, out: *mut XMetadata) {
    if out.is_null() {
        return;
    }
    let mut fields: XMetadata = std::mem::zeroed();
    if !path.is_null() {
        let wide = std::slice::from_raw_parts(path, wcslen(path) as usize);
        let n = wide.len().min(fields.file_path.len() - 1);
        fields.file_path[..n].copy_from_slice(&wide[..n]);
        let ext = PathFindExtensionW(path);
        if !ext.is_null() && *ext == 46 {
            let suffix = std::slice::from_raw_parts(ext, wcslen(ext) as usize);
            for (dst, &ch) in fields.format[..31].iter_mut().zip(&suffix[1..]) {
                *dst = if ch <= 127 {
                    (ch as u8).to_ascii_uppercase() as u16
                } else {
                    ch
                };
            }
        }
        ximg_get_dimensions(path, &mut fields.width, &mut fields.height);
        if let Some(file) = open_image_file(path) {
            if let Ok(attr) = file.get_ref().metadata() {
                fields.file_size = attr.len() as i64;
            }
            if xmeta_is_jpeg(path) {
                if let Some(data) = header(file) {
                    if let Some(comment) = image::inspect_jpeg(&data, Some(&mut fields)).1 {
                        copy_comment(&mut fields.jpeg_comment, comment);
                    }
                }
            }
        }
    }
    out.write(fields);
}
#[test]
fn comment_replacement_preserves_scan_data() {
    let src = [
        255, 216, 255, 254, 0, 3, 88, 255, 254, 0, 3, 89, 255, 218, 0, 2, 31, 255, 0, 255, 217,
    ];
    let mut saved = Vec::new();
    rewrite_comment(&src[..], b"test", |bytes| {
        saved.extend_from_slice(bytes);
        Ok(())
    })
    .unwrap();
    assert_eq!(&saved[10..], &src[12..]);
    assert_eq!(
        image::inspect_jpeg(&saved, None).1,
        Some(b"test".as_slice())
    );
    assert!(rewrite_comment(&src[..5], b"test", |_| Ok(())).is_err());
}

#[test]
fn exif_reads_a_bounded_directory() {
    // The last tag points to its own directory. No recursion is needed.
    let tiff = [
        73, 73, 42, 0, 8, 0, 0, 0, 3, 0, 15, 1, 2, 0, 4, 0, 0, 0, 65, 66, 67, 0, 18, 1, 3, 0, 1, 0,
        0, 0, 6, 0, 0, 0, 105, 135, 4, 0, 1, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 0,
    ];
    let mut data = vec![
        255,
        216,
        255,
        225,
        0,
        (tiff.len() + 8) as u8,
        69,
        120,
        105,
        102,
        0,
        0,
    ];
    data.extend(tiff);
    let mut fields: XMetadata = unsafe { std::mem::zeroed() };
    let (info, _) = image::inspect_jpeg(&data, Some(&mut fields));
    assert_eq!(&fields.camera_make[..4], &[65, 66, 67, 0]);
    assert_eq!((fields.orientation, info.orient), (6, 6));
}
