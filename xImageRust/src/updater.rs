use super::*;
pub unsafe extern "C" fn xupdate_parse_semver(
    mut tag: *mut i8,
    maj: *mut i32,
    min: *mut i32,
    pat: *mut i32,
) {
    (*maj) = {
        let value = {
            let value = 0i32;
            (*pat) = value;
            value
        };
        (*min) = value;
        value
    };
    if (tag).is_null() {
        return;
    }
    while ((((*tag) as i32) == 32i32) || (((*tag) as i32) == 118i32)) || (((*tag) as i32) == 86i32)
    {
        ({
            let place = std::ptr::addr_of_mut!(tag);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    sscanf(tag, b"%d.%d.%d\x00".as_ptr() as *mut i8, maj, min, pat);
}

pub unsafe extern "C" fn xupdate_is_newer(
    maj: i32,
    min: i32,
    pat: i32,
    cur_maj: i32,
    cur_min: i32,
    cur_pat: i32,
) -> bool {
    if maj != cur_maj {
        return maj > cur_maj;
    }
    if min != cur_min {
        return min > cur_min;
    }
    return pat > cur_pat;
}

pub unsafe extern "C" fn xupdate_should_check(
    enabled: bool,
    interval_hours: i32,
    last_check_unix: i64,
    now_unix: i64,
    is_startup: bool,
) -> bool {
    if !enabled {
        return false;
    }
    if interval_hours <= 0i32 {
        return is_startup;
    }
    if last_check_unix <= 0i64 {
        return true;
    }
    if now_unix < last_check_unix {
        return true;
    }
    return (now_unix - last_check_unix) >= ((interval_hours as i64) * 3600i64);
}

pub unsafe extern "C" fn json_extract_string(
    json: *mut i8,
    key: *mut i8,
    out: *mut i8,
    cap: u64,
) -> bool {
    if ((((json).is_null()) || ((key).is_null())) || ((out).is_null())) || (cap == 0u64) {
        return false;
    }
    (*(out).offset((0i32) as isize)) = 0i8;
    let mut pat: [i8; 128] = unsafe { std::mem::zeroed::<[i8; 128]>() };
    snprintf(
        std::ptr::addr_of_mut!(pat) as *mut i8,
        128u64,
        b"\x22%s\x22\x00".as_ptr() as *mut i8,
        key,
    );
    let mut p: *mut i8 = strstr(json, std::ptr::addr_of_mut!(pat) as *mut i8);
    if (p).is_null() {
        return false;
    }
    ({
        let place = std::ptr::addr_of_mut!(p);
        *place = (*place)
            .wrapping_offset((strlen(std::ptr::addr_of_mut!(pat) as *mut i8) as u64) as isize);
        *place
    });
    while (((((*p) as i32) == 32i32) || (((*p) as i32) == 9i32)) || (((*p) as i32) == 13i32))
        || (((*p) as i32) == 10i32)
    {
        ({
            let place = std::ptr::addr_of_mut!(p);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    if ((*p) as i32) != 58i32 {
        return false;
    }
    ({
        let place = std::ptr::addr_of_mut!(p);
        let prev = *place;
        *place = prev.wrapping_offset(1);
        prev
    });
    while (((((*p) as i32) == 32i32) || (((*p) as i32) == 9i32)) || (((*p) as i32) == 13i32))
        || (((*p) as i32) == 10i32)
    {
        ({
            let place = std::ptr::addr_of_mut!(p);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            prev
        });
    }
    if ((*p) as i32) != 34i32 {
        return false;
    }
    ({
        let place = std::ptr::addr_of_mut!(p);
        let prev = *place;
        *place = prev.wrapping_offset(1);
        prev
    });
    let mut pos: u64 = 0u64;
    while ((((*p) as i32) != 0) && (((*p) as i32) != 34i32)) && ((pos + 1u64) < cap) {
        if (((*p) as i32) == 92i32) && (((*(p).offset((1i32) as isize)) as i32) != 0) {
            ({
                let place = std::ptr::addr_of_mut!(p);
                let prev = *place;
                *place = prev.wrapping_offset(1);
                prev
            });
            if ((*p) as i32) == 110i32 {
                (*(out).offset(
                    ({
                        let place = std::ptr::addr_of_mut!(pos);
                        let prev = *place;
                        *place = prev + 1u64;
                        prev
                    }) as isize,
                )) = 10i8;
            } else {
                if ((*p) as i32) == 114i32 {
                    (*(out).offset(
                        ({
                            let place = std::ptr::addr_of_mut!(pos);
                            let prev = *place;
                            *place = prev + 1u64;
                            prev
                        }) as isize,
                    )) = 13i8;
                } else {
                    if ((*p) as i32) == 116i32 {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = 9i8;
                    } else {
                        (*(out).offset(
                            ({
                                let place = std::ptr::addr_of_mut!(pos);
                                let prev = *place;
                                *place = prev + 1u64;
                                prev
                            }) as isize,
                        )) = *p;
                    }
                }
            }
            ({
                let place = std::ptr::addr_of_mut!(p);
                let prev = *place;
                *place = prev.wrapping_offset(1);
                prev
            });
        } else {
            (*(out).offset(
                ({
                    let place = std::ptr::addr_of_mut!(pos);
                    let prev = *place;
                    *place = prev + 1u64;
                    prev
                }) as isize,
            )) = *({
                let place = std::ptr::addr_of_mut!(p);
                let prev = *place;
                *place = prev.wrapping_offset(1);
                prev
            });
        }
    }
    (*(out).offset((pos) as isize)) = 0i8;
    return ((*p) as i32) == 34i32;
}

pub unsafe extern "C" fn asset_end(mut p: *mut i8) -> *mut i8 {
    let mut depth: i32 = 0i32;
    let mut quoted: bool = false;
    {
        while (*p) != 0 {
            'step1: {
                if (((quoted as i32) != 0) && (((*p) as i32) == 92i32))
                    && (((*(p).offset((1i32) as isize)) as i32) != 0)
                {
                    ({
                        let place = std::ptr::addr_of_mut!(p);
                        let prev = *place;
                        *place = prev.wrapping_offset(1);
                        *place
                    });
                    break 'step1;
                }
                if ((*p) as i32) == 34i32 {
                    quoted = !quoted;
                }
                if (!quoted) && (((*p) as i32) == 123i32) {
                    depth += 1;
                }
                if ((!quoted) && (((*p) as i32) == 125i32))
                    && (({
                        let place = std::ptr::addr_of_mut!(depth);
                        let prev = *place;
                        *place = prev - 1i32;
                        *place
                    }) == 0i32)
                {
                    return (p).wrapping_offset((1i32) as isize);
                }
            }
            ({
                let place = std::ptr::addr_of_mut!(p);
                let prev = *place;
                *place = prev.wrapping_offset(1);
                *place
            });
        }
    }
    return std::ptr::null_mut::<i8>();
}

pub unsafe extern "C" fn xupdate_parse_release_json(
    json: *mut i8,
    cur_maj: i32,
    cur_min: i32,
    cur_pat: i32,
    out_rel: *mut XUpdateRelease,
    installed: bool,
) -> bool {
    if ((json).is_null()) || ((out_rel).is_null()) {
        return false;
    }
    memset((out_rel) as *mut c_void, 0i32, 5280u64 as usize);
    if !json_extract_string(
        json,
        b"tag_name\x00".as_ptr() as *mut i8,
        std::ptr::addr_of_mut!((*out_rel).tag_name) as *mut i8,
        64u64,
    ) {
        return false;
    }
    json_extract_string(
        json,
        b"name\x00".as_ptr() as *mut i8,
        std::ptr::addr_of_mut!((*out_rel).title) as *mut i8,
        128u64,
    );
    json_extract_string(
        json,
        b"body\x00".as_ptr() as *mut i8,
        std::ptr::addr_of_mut!((*out_rel).notes) as *mut i8,
        4096u64,
    );
    json_extract_string(
        json,
        b"html_url\x00".as_ptr() as *mut i8,
        std::ptr::addr_of_mut!((*out_rel).html_url) as *mut i8,
        256u64,
    );
    let mut ver: *mut i8 = std::ptr::addr_of_mut!((*out_rel).tag_name) as *mut i8;
    if (((*ver) as i32) == 118i32) || (((*ver) as i32) == 86i32) {
        ({
            let place = std::ptr::addr_of_mut!(ver);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            *place
        });
    }
    if (!((*ver) != 0))
        || (strspn(ver, b"0123456789.\x00".as_ptr() as *mut i8) != (strlen(ver) as u64))
    {
        return false;
    }
    let mut expected: [i8; 128] = unsafe { std::mem::zeroed::<[i8; 128]>() };
    snprintf(
        std::ptr::addr_of_mut!(expected) as *mut i8,
        128u64,
        match (installed, cfg!(target_arch = "aarch64")) {
            (true, true) => c"xImage-Setup-%s-arm64.exe",
            (true, false) => c"xImage-Setup-%s.exe",
            (false, true) => c"xImage-ARM64-%s-win.zip",
            (false, false) => c"xImage-%s-win-x64.zip",
        }
        .as_ptr()
        .cast_mut(),
        ver,
    );
    let assets: *mut i8 = strstr(json, b"\x22assets\x22\x00".as_ptr() as *mut i8);
    let mut scan: *mut i8 = if !(assets).is_null() {
        strchr(assets, 91i32)
    } else {
        std::ptr::null_mut::<i8>()
    };
    if !(scan).is_null() {
        ({
            let place = std::ptr::addr_of_mut!(scan);
            let prev = *place;
            *place = prev.wrapping_offset(1);
            *place
        });
    }
    while !(scan).is_null() {
        ({
            let place = std::ptr::addr_of_mut!(scan);
            *place = (*place).wrapping_offset(
                (strspn(scan, b" \x09\x0d\x0a,\x00".as_ptr() as *mut i8)) as isize,
            );
            *place
        });
        if ((*scan) as i32) == 93i32 {
            break;
        }
        if ((*scan) as i32) != 123i32 {
            return false;
        }
        let end: *mut i8 = asset_end(scan);
        if (end).is_null() {
            return false;
        }
        let len: u64 = ((end).offset_from(scan) as i64) as u64;
        let asset: *mut i8 = (malloc(len + 1u64)) as *mut i8;
        if (asset).is_null() {
            return false;
        }
        memcpy((asset) as *mut c_void, (scan) as *mut c_void, len as usize);
        (*(asset).offset((len) as isize)) = 0i8;
        let mut url: [i8; 512] = unsafe { std::mem::zeroed::<[i8; 512]>() };
        if json_extract_string(
            asset,
            b"browser_download_url\x00".as_ptr() as *mut i8,
            std::ptr::addr_of_mut!(url) as *mut i8,
            512u64,
        ) {
            let name: *mut i8 = strrchr(std::ptr::addr_of_mut!(url) as *mut i8, 47i32);
            if ((!(name).is_null())
                && (!(_stricmp(
                    (name).wrapping_offset((1i32) as isize),
                    std::ptr::addr_of_mut!(expected) as *mut i8,
                ) != 0)))
                && (!(_strnicmp(
                    std::ptr::addr_of_mut!(url) as *mut i8,
                    b"https://github.com/\x00".as_ptr() as *mut i8,
                    19u64,
                ) != 0))
            {
                strcpy_s(
                    std::ptr::addr_of_mut!((*out_rel).asset_url) as *mut i8,
                    512u64,
                    std::ptr::addr_of_mut!(url) as *mut i8,
                );
                strcpy_s(
                    std::ptr::addr_of_mut!((*out_rel).asset_name) as *mut i8,
                    128u64,
                    (name).wrapping_offset((1i32) as isize),
                );
                let mut size: *mut i8 = strstr(asset, b"\x22size\x22\x00".as_ptr() as *mut i8);
                if (!(size).is_null())
                    && (!({
                        let value = strchr((size).wrapping_offset((6i32) as isize), 58i32);
                        size = value;
                        value
                    })
                    .is_null())
                {
                    (*out_rel).asset_size = _strtoi64(
                        (size).wrapping_offset((1i32) as isize),
                        std::ptr::null_mut::<*mut i8>(),
                        10i32,
                    );
                }
                let mut digest: [i8; 80] = unsafe { std::mem::zeroed::<[i8; 80]>() };
                if (((((json_extract_string(
                    asset,
                    b"digest\x00".as_ptr() as *mut i8,
                    std::ptr::addr_of_mut!(digest) as *mut i8,
                    80u64,
                )) as i32)
                    != 0)
                    && (!(strncmp(
                        std::ptr::addr_of_mut!(digest) as *mut i8,
                        b"sha256:\x00".as_ptr() as *mut i8,
                        7u64,
                    ) != 0)))
                    && ((strlen(
                        (std::ptr::addr_of_mut!(digest) as *mut i8)
                            .wrapping_offset((7i32) as isize),
                    ) as u64)
                        == 64u64))
                    && (strspn(
                        (std::ptr::addr_of_mut!(digest) as *mut i8)
                            .wrapping_offset((7i32) as isize),
                        b"0123456789abcdefABCDEF\x00".as_ptr() as *mut i8,
                    ) == 64u64)
                {
                    strcpy_s(
                        std::ptr::addr_of_mut!((*out_rel).sha256) as *mut i8,
                        65u64,
                        (std::ptr::addr_of_mut!(digest) as *mut i8)
                            .wrapping_offset((7i32) as isize),
                    );
                }
                free((asset) as *mut c_void);
                break;
            }
        }
        free((asset) as *mut c_void);
        scan = end;
    }
    xupdate_parse_semver(
        std::ptr::addr_of_mut!((*out_rel).tag_name) as *mut i8,
        (std::ptr::addr_of_mut!((*out_rel).major)),
        (std::ptr::addr_of_mut!((*out_rel).minor)),
        (std::ptr::addr_of_mut!((*out_rel).patch)),
    );
    (*out_rel).update_available = xupdate_is_newer(
        (*out_rel).major,
        (*out_rel).minor,
        (*out_rel).patch,
        cur_maj,
        cur_min,
        cur_pat,
    );
    return true;
}

pub unsafe extern "C" fn add_github_auth_header(hReq: *mut c_void) {
    let mut tok: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
    let mut n: u32 = GetEnvironmentVariableW(
        (windows_sys::w!("XIMAGE_GITHUB_TOKEN") as *mut u16),
        std::ptr::addr_of_mut!(tok) as *mut u16,
        256u32,
    );
    if n == 0u32 {
        n = GetEnvironmentVariableW(
            (windows_sys::w!("GITHUB_TOKEN") as *mut u16),
            std::ptr::addr_of_mut!(tok) as *mut u16,
            256u32,
        );
    }
    if (n > 0u32) && (n < 256u32) {
        let mut hdr: [u16; 320] = unsafe { std::mem::zeroed::<[u16; 320]>() };
        _snwprintf_s(
            std::ptr::addr_of_mut!(hdr) as *mut u16,
            320u64,
            (-1i32) as u64,
            (windows_sys::w!("Authorization: Bearer %s\r\n") as *mut u16),
            std::ptr::addr_of_mut!(tok) as *mut u16,
        );
        WinHttpAddRequestHeaders(
            hReq,
            std::ptr::addr_of_mut!(hdr) as *mut u16,
            (-1i32) as u32,
            536870912u32,
        );
    }
}

pub unsafe extern "C" fn xupdate_check_github(
    owner: *mut u16,
    repo: *mut u16,
    out_rel: *mut XUpdateRelease,
) -> bool {
    if (((((owner).is_null()) || (!((*(owner).offset((0i32) as isize)) != 0)))
        || ((repo).is_null()))
        || (!((*(repo).offset((0i32) as isize)) != 0)))
        || ((out_rel).is_null())
    {
        return false;
    }
    let hSess: *mut c_void = WinHttpOpen(
        UPDATE_AGENT.cast_mut(),
        0u32,
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        0u32,
    );
    if (hSess).is_null() {
        return false;
    }
    WinHttpSetTimeouts(hSess, 8000i32, 8000i32, 10000i32, 15000i32);
    let hConn: *mut c_void = WinHttpConnect(
        hSess,
        (windows_sys::w!("api.github.com") as *mut u16),
        443u16,
        0u32,
    );
    if (hConn).is_null() {
        WinHttpCloseHandle(hSess);
        return false;
    }
    let mut path: [u16; 256] = unsafe { std::mem::zeroed::<[u16; 256]>() };
    _snwprintf_s(
        std::ptr::addr_of_mut!(path) as *mut u16,
        256u64,
        (-1i32) as u64,
        (windows_sys::w!("/repos/%s/%s/releases/latest") as *mut u16),
        owner,
        repo,
    );
    let hReq: *mut c_void = WinHttpOpenRequest(
        hConn,
        (windows_sys::w!("GET") as *mut u16),
        std::ptr::addr_of_mut!(path) as *mut u16,
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<*mut u16>(),
        8388608u32,
    );
    let mut ok: bool = false;
    if !(hReq).is_null() {
        WinHttpAddRequestHeaders(
            hReq,
            (windows_sys::w!("Accept: application/vnd.github+json\r\n") as *mut u16),
            (-1i32) as u32,
            536870912u32,
        );
        add_github_auth_header(hReq);
        if (WinHttpSendRequest(
            hReq,
            std::ptr::null_mut::<u16>(),
            0u32,
            std::ptr::null_mut::<c_void>(),
            0u32,
            0u32,
            0u64,
        ) != 0)
            && (WinHttpReceiveResponse(hReq, std::ptr::null_mut::<c_void>()) != 0)
        {
            let mut status: u32 = 0u32;
            let mut ssz: u32 = 4u32;
            WinHttpQueryHeaders(
                hReq,
                (19i32 | 536870912i32) as u32,
                std::ptr::null_mut::<u16>(),
                (std::ptr::addr_of_mut!(status)) as *mut c_void,
                std::ptr::addr_of_mut!(ssz),
                std::ptr::null_mut::<u32>(),
            );
            if status == 200u32 {
                let mut cap: u64 = 65536u64;
                let mut len: u64 = 0u64;
                let mut buf: *mut i8 = (malloc(cap)) as *mut i8;
                if !(buf).is_null() {
                    let mut avail: u32 = 0u32;
                    let mut complete: bool = false;
                    while WinHttpQueryDataAvailable(hReq, std::ptr::addr_of_mut!(avail)) != 0 {
                        if avail == 0u32 {
                            complete = true;
                            break;
                        }
                        if (len + (avail as u64)) > (((4i32 * 1024i32) * 1024i32) as u64) {
                            break;
                        }
                        if ((len + (avail as u64)) + 1u64) > cap {
                            cap = ((len + (avail as u64)) + 1u64) * 2u64;
                            let nb: *mut i8 = (realloc((buf) as *mut c_void, cap)) as *mut i8;
                            if (nb).is_null() {
                                break;
                            }
                            buf = nb;
                        }
                        let mut rd: u32 = 0u32;
                        if (!(WinHttpReadData(
                            hReq,
                            ((buf).wrapping_offset((len) as isize)) as *mut c_void,
                            avail,
                            std::ptr::addr_of_mut!(rd),
                        ) != 0))
                            || (rd == 0u32)
                        {
                            break;
                        }
                        len += rd as u64;
                    }
                    (*(buf).offset((len) as isize)) = 0i8;
                    ok = ((complete as i32) != 0)
                        && (((xupdate_parse_release_json(
                            buf,
                            APP_SEMVER.0,
                            APP_SEMVER.1,
                            APP_SEMVER.2,
                            out_rel,
                            (!g_settings.portable_mode)
                                && (((xsettings_installed_copy(false)) as i32) != 0),
                        )) as i32)
                            != 0);
                    free((buf) as *mut c_void);
                }
            }
        }
        WinHttpCloseHandle(hReq);
    }
    WinHttpCloseHandle(hConn);
    WinHttpCloseHandle(hSess);
    return ok;
}

pub unsafe extern "C" fn xupdate_verify_file(path: *mut u16, rel: *mut XUpdateRelease) -> bool {
    if (((rel).is_null()) || ((*rel).asset_size <= 0i64))
        || ((strlen(std::ptr::addr_of_mut!((*rel).sha256) as *mut i8) as u64) != 64u64)
    {
        return false;
    }
    let f: *mut _iobuf = _wfopen(path, (windows_sys::w!("rb") as *mut u16));
    if (f).is_null() {
        return false;
    }
    let mut alg: *mut c_void = std::ptr::null_mut::<c_void>();
    let mut hash: *mut c_void = std::ptr::null_mut::<c_void>();
    let mut ok: bool = (BCryptOpenAlgorithmProvider(
        std::ptr::addr_of_mut!(alg),
        (windows_sys::w!("SHA256") as *mut u16),
        std::ptr::null_mut::<u16>(),
        0u32,
    ) == 0i32)
        && (BCryptCreateHash(
            alg,
            std::ptr::addr_of_mut!(hash),
            std::ptr::null_mut::<u8>(),
            0u32,
            std::ptr::null_mut::<u8>(),
            0u32,
            0u32,
        ) == 0i32);
    let mut buffer: [u8; 32768] = unsafe { std::mem::zeroed::<[u8; 32768]>() };
    let mut digest: [u8; 32] = unsafe { std::mem::zeroed::<[u8; 32]>() };
    let mut n: u64 = 0;
    let mut total: i64 = 0i64;
    while ((ok as i32) != 0)
        && (({
            let value = fread(
                (std::ptr::addr_of_mut!(buffer) as *mut u8) as *mut c_void,
                1u64,
                32768u64,
                f,
            );
            n = value;
            value
        }) != 0u64)
    {
        ({
            let place = std::ptr::addr_of_mut!(total);
            *place = *place + (n as i64);
            *place
        });
        ok = (total <= (*rel).asset_size)
            && (BCryptHashData(
                hash,
                std::ptr::addr_of_mut!(buffer) as *mut u8,
                n as u32,
                0u32,
            ) == 0i32);
    }
    ok = (((((ok as i32) != 0) && (feof(f) != 0)) && (!(ferror(f) != 0)))
        && (total == (*rel).asset_size))
        && (BCryptFinishHash(hash, std::ptr::addr_of_mut!(digest) as *mut u8, 32u32, 0u32) == 0i32);
    if !(hash).is_null() {
        BCryptDestroyHash(hash);
    }
    if !(alg).is_null() {
        BCryptCloseAlgorithmProvider(alg, 0u32);
    }
    fclose(f);
    if !ok {
        return false;
    }
    let mut actual: [i8; 65] = unsafe { std::mem::zeroed::<[i8; 65]>() };
    {
        let mut i: i32 = 0i32;
        while i < 32i32 {
            {
                snprintf(
                    (std::ptr::addr_of_mut!(actual) as *mut i8)
                        .wrapping_offset((2i32 * i) as isize),
                    3u64,
                    b"%02x\x00".as_ptr() as *mut i8,
                    (digest[i as usize]) as i32,
                );
            }
            i += 1;
        }
    }
    return !(_stricmp(
        std::ptr::addr_of_mut!(actual) as *mut i8,
        std::ptr::addr_of_mut!((*rel).sha256) as *mut i8,
    ) != 0);
}

pub unsafe extern "C" fn xupdate_download_asset(
    rel: *mut XUpdateRelease,
    out_local_path: *mut u16,
    cap: u64,
) -> bool {
    if ((((((((rel).is_null()) || ((out_local_path).is_null())) || (!(cap != 0)))
        || (!((*rel).asset_name[0] != 0)))
        || ((strlen(std::ptr::addr_of_mut!((*rel).sha256) as *mut i8) as u64) != 64u64))
        || ((*rel).asset_size <= 0i64))
        || ((*rel).asset_size > (((128i32 * 1024i32) * 1024i32) as i64)))
        || (_strnicmp(
            std::ptr::addr_of_mut!((*rel).asset_url) as *mut i8,
            b"https://github.com/\x00".as_ptr() as *mut i8,
            19u64,
        ) != 0)
    {
        return false;
    }
    (*(out_local_path).offset((0i32) as isize)) = 0u16;
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut url: [u16; 512] = unsafe { std::mem::zeroed::<[u16; 512]>() };
    let mut name: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    let mut path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let len: u32 = GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
    if ((((((!(len != 0)) || (len >= 260u32))
        || (!(MultiByteToWideChar(
            65001u32,
            0u32,
            std::ptr::addr_of_mut!((*rel).asset_url) as *mut i8,
            -1i32,
            std::ptr::addr_of_mut!(url) as *mut u16,
            512i32,
        ) != 0)))
        || (!(MultiByteToWideChar(
            65001u32,
            0u32,
            std::ptr::addr_of_mut!((*rel).asset_name) as *mut i8,
            -1i32,
            std::ptr::addr_of_mut!(name) as *mut u16,
            128i32,
        ) != 0)))
        || (PathFindFileNameW(std::ptr::addr_of_mut!(name) as *mut u16)
            != (std::ptr::addr_of_mut!(name) as *mut u16)))
        || (_snwprintf_s(
            std::ptr::addr_of_mut!(path) as *mut u16,
            260u64,
            (-1i32) as u64,
            (windows_sys::w!("%s%lu-%llu-%s") as *mut u16),
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            GetCurrentProcessId(),
            GetTickCount64(),
            std::ptr::addr_of_mut!(name) as *mut u16,
        ) < 0i32))
        || (wcslen(std::ptr::addr_of_mut!(path) as *mut u16) >= cap)
    {
        return false;
    }
    let session: *mut c_void = WinHttpOpen(
        UPDATE_AGENT.cast_mut(),
        0u32,
        std::ptr::null_mut::<u16>(),
        std::ptr::null_mut::<u16>(),
        0u32,
    );
    if (session).is_null() {
        return false;
    }
    WinHttpSetTimeouts(session, 8000i32, 8000i32, 10000i32, 30000i32);
    let conn: *mut c_void = WinHttpConnect(
        session,
        (windows_sys::w!("github.com") as *mut u16),
        443u16,
        0u32,
    );
    let req: *mut c_void = if !(conn).is_null() {
        WinHttpOpenRequest(
            conn,
            (windows_sys::w!("GET") as *mut u16),
            (std::ptr::addr_of_mut!(url) as *mut u16).wrapping_offset((18i32) as isize),
            std::ptr::null_mut::<u16>(),
            std::ptr::null_mut::<u16>(),
            std::ptr::null_mut::<*mut u16>(),
            8388608u32,
        )
    } else {
        std::ptr::null_mut::<c_void>()
    };
    let mut status: u32 = 0u32;
    let mut size: u32 = 4u32;
    let mut ok: bool = ((((!(req).is_null())
        && (WinHttpSendRequest(
            req,
            std::ptr::null_mut::<u16>(),
            0u32,
            std::ptr::null_mut::<c_void>(),
            0u32,
            0u32,
            0u64,
        ) != 0))
        && (WinHttpReceiveResponse(req, std::ptr::null_mut::<c_void>()) != 0))
        && (WinHttpQueryHeaders(
            req,
            (19i32 | 536870912i32) as u32,
            std::ptr::null_mut::<u16>(),
            (std::ptr::addr_of_mut!(status)) as *mut c_void,
            std::ptr::addr_of_mut!(size),
            std::ptr::null_mut::<u32>(),
        ) != 0))
        && (status == 200u32);
    let f: *mut _iobuf = if (ok as i32) != 0 {
        _wfopen(
            std::ptr::addr_of_mut!(path) as *mut u16,
            (windows_sys::w!("wbx") as *mut u16),
        )
    } else {
        std::ptr::null_mut::<_iobuf>()
    };
    if !(f).is_null() {
        let mut chunk: [u8; 32768] = unsafe { std::mem::zeroed::<[u8; 32768]>() };
        let mut total: i64 = 0i64;
        {
            'repeat1: loop {
                {
                    let mut rd: u32 = 0u32;
                    if !(WinHttpReadData(
                        req,
                        (std::ptr::addr_of_mut!(chunk) as *mut u8) as *mut c_void,
                        32768u32,
                        std::ptr::addr_of_mut!(rd),
                    ) != 0)
                    {
                        ok = false;
                        break 'repeat1;
                    }
                    if rd == 0u32 {
                        break 'repeat1;
                    }
                    total += rd as i64;
                    if (total > (*rel).asset_size)
                        || (fwrite(
                            (std::ptr::addr_of_mut!(chunk) as *mut u8) as *mut c_void,
                            1u64,
                            rd as u64,
                            f,
                        ) != (rd as u64))
                    {
                        ok = false;
                        break 'repeat1;
                    }
                }
            }
        }
        if (fclose(f) != 0) || (total != (*rel).asset_size) {
            ok = false;
        }
        if ((ok as i32) != 0)
            && (((xupdate_verify_file(std::ptr::addr_of_mut!(path) as *mut u16, rel)) as i32) != 0)
        {
            wcscpy_s(
                out_local_path,
                cap,
                std::ptr::addr_of_mut!(path) as *mut u16,
            );
        } else {
            DeleteFileW(std::ptr::addr_of_mut!(path) as *mut u16);
        }
    }
    if !(req).is_null() {
        WinHttpCloseHandle(req);
    }
    if !(conn).is_null() {
        WinHttpCloseHandle(conn);
    }
    WinHttpCloseHandle(session);
    return ((*(out_local_path).offset((0i32) as isize)) as i32) != 0i32;
}

pub unsafe extern "C" fn xupdate_create_apply_script(
    pid: u32,
    out_script_path: *mut u16,
    cap: u64,
) -> bool {
    let mut tmp: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let len: u32 = GetTempPathW(260u32, std::ptr::addr_of_mut!(tmp) as *mut u16);
    if ((!(len != 0)) || (len >= 260u32))
        || (_snwprintf_s(
            out_script_path,
            cap,
            (-1i32) as u64,
            (windows_sys::w!("%sxImage_apply_update_%lu_%llu.ps1") as *mut u16),
            std::ptr::addr_of_mut!(tmp) as *mut u16,
            pid,
            GetTickCount64(),
        ) < 0i32)
    {
        return false;
    }
    let f: *mut _iobuf = _wfopen(out_script_path, (windows_sys::w!("wbx") as *mut u16));
    if (f).is_null() {
        return false;
    }
    fprintf(f,b"param([string]$asset,[string]$exe,[string]$digest)\x0d\x0a$ErrorActionPreference = 'Stop'\x0d\x0atry {\x0d\x0a  if (Get-Process -Id %lu -ErrorAction SilentlyContinue) { Wait-Process -Id %lu -Timeout 60 }\x0d\x0a  if ((Get-FileHash -LiteralPath $asset -Algorithm SHA256).Hash -ne $digest) { throw 'Checksum mismatch' }\x0d\x0a  if ($asset.EndsWith('.zip')) {\x0d\x0a    $stage = Join-Path ([IO.Path]::GetDirectoryName($exe)) ([guid]::NewGuid().ToString('N'))\x0d\x0a    try {\x0d\x0a      Expand-Archive -LiteralPath $asset -DestinationPath $stage\x0d\x0a      [IO.File]::Replace((Join-Path $stage 'xImage.exe'), $exe, (Join-Path $stage 'previous.exe'))\x0d\x0a    } finally { if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force } }\x0d\x0a  } else {\x0d\x0a    $p = Start-Process -FilePath $asset -ArgumentList '/S --update' -WindowStyle Hidden -Wait -PassThru\x0d\x0a    if ($p.ExitCode -ne 0) { throw 'Installation failed' }\x0d\x0a  }\x0d\x0a  Start-Process -FilePath $exe\x0d\x0a} finally { Remove-Item -LiteralPath $asset,$PSCommandPath -Force -ErrorAction SilentlyContinue }\x0d\x0a\x00".as_ptr() as *mut i8,pid,pid);
    let mut ok: bool = !(ferror(f) != 0);
    if fclose(f) != 0 {
        ok = false;
    }
    if !ok {
        DeleteFileW(out_script_path);
    }
    return ok;
}

pub unsafe extern "C" fn xupdate_launch_installer(
    asset_path: *mut u16,
    rel: *mut XUpdateRelease,
) -> bool {
    let mut exe_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let mut script_path: [u16; 260] = unsafe { std::mem::zeroed::<[u16; 260]>() };
    let n: u32 = GetModuleFileNameW(
        std::ptr::null_mut::<HINSTANCE__>(),
        std::ptr::addr_of_mut!(exe_path) as *mut u16,
        260u32,
    );
    if (((!(n != 0)) || (n >= 260u32)) || (!xupdate_verify_file(asset_path, rel)))
        || (!xupdate_create_apply_script(
            GetCurrentProcessId(),
            std::ptr::addr_of_mut!(script_path) as *mut u16,
            260u64,
        ))
    {
        DeleteFileW(asset_path);
        return false;
    }
    let mut cmd: [u16; 1280] = unsafe { std::mem::zeroed::<[u16; 1280]>() };
    _snwprintf_s(std::ptr::addr_of_mut!(cmd) as *mut u16,2560u64 / 2u64,((-1i32)) as u64,(windows_sys::w!("powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"%s\" \"%s\" \"%s\" %hs") as *mut u16),std::ptr::addr_of_mut!(script_path) as *mut u16,asset_path,std::ptr::addr_of_mut!(exe_path) as *mut u16,std::ptr::addr_of_mut!((*rel).sha256) as *mut i8);
    let mut si: _STARTUPINFOW = unsafe { std::mem::zeroed::<_STARTUPINFOW>() };
    let mut pi: _PROCESS_INFORMATION = unsafe { std::mem::zeroed::<_PROCESS_INFORMATION>() };
    memset(
        (std::ptr::addr_of_mut!(si)) as *mut c_void,
        0i32,
        104u64 as usize,
    );
    memset(
        (std::ptr::addr_of_mut!(pi)) as *mut c_void,
        0i32,
        24u64 as usize,
    );
    si.cb = 104u32;
    if CreateProcessW(
        std::ptr::null_mut::<u16>(),
        std::ptr::addr_of_mut!(cmd) as *mut u16,
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        std::ptr::null_mut::<_SECURITY_ATTRIBUTES>(),
        0i32,
        134217728u32,
        std::ptr::null_mut::<c_void>(),
        std::ptr::null_mut::<u16>(),
        std::ptr::addr_of_mut!(si),
        std::ptr::addr_of_mut!(pi),
    ) != 0
    {
        CloseHandle(pi.hThread);
        CloseHandle(pi.hProcess);
        return true;
    }
    DeleteFileW(std::ptr::addr_of_mut!(script_path) as *mut u16);
    DeleteFileW(asset_path);
    return false;
}
