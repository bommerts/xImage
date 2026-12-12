#include "ximage.h"
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

bool xmeta_is_jpeg(const wchar_t *path) {
    const wchar_t *ext = PathFindExtensionW(path);
    if (!ext) return false;
    return _wcsicmp(ext, L".jpg") == 0 || _wcsicmp(ext, L".jpeg") == 0 ||
           _wcsicmp(ext, L".jpe") == 0 || _wcsicmp(ext, L".jfif") == 0;
}

static uint16_t rd16(const uint8_t *p, bool le) {
    return le ? (uint16_t)(p[0] | (p[1] << 8)) : (uint16_t)((p[0] << 8) | p[1]);
}

static uint32_t rd32(const uint8_t *p, bool le) {
    return le ? ((uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24))
              : (((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | (uint32_t)p[3]);
}

static void copy_ascii_to_wide(const uint8_t *src, size_t max_len, wchar_t *dst, size_t dst_cap) {
    size_t n = 0;
    while (n < max_len && src[n] != 0) n++;
    while (n > 0 && (src[n - 1] == ' ' || src[n - 1] == '\r' || src[n - 1] == '\n')) n--;
    int w = MultiByteToWideChar(CP_UTF8, 0, (const char *)src, (int)n, dst, (int)dst_cap - 1);
    if (w < 0) w = 0;
    dst[w] = 0;
}

static void parse_exif_ifd(const uint8_t *tiff, size_t tiff_len, uint32_t ifd_off, bool le, XMetadata *meta) {
    if (ifd_off + 2 > tiff_len) return;
    uint16_t count = rd16(tiff + ifd_off, le);
    uint32_t pos = ifd_off + 2;

    for (uint16_t i = 0; i < count && pos + 12 <= tiff_len; i++, pos += 12) {
        uint16_t tag = rd16(tiff + pos, le);
        uint16_t type = rd16(tiff + pos + 2, le);
        uint32_t cnt = rd32(tiff + pos + 4, le);
        uint32_t val_off = rd32(tiff + pos + 8, le);
        const uint8_t *val_ptr = tiff + pos + 8;

        size_t type_size = (type == 1 || type == 2 || type == 7) ? 1 :
                           (type == 3) ? 2 : (type == 4 || type == 9) ? 4 :
                           (type == 5 || type == 10) ? 8 : 1;
        size_t total_bytes = cnt * type_size;
        if (total_bytes > 4) {
            if (val_off + total_bytes > tiff_len) continue;
            val_ptr = tiff + val_off;
        }

        switch (tag) {
            case 0x010F: /* Make */
                copy_ascii_to_wide(val_ptr, total_bytes, meta->camera_make, 64);
                break;
            case 0x0110: /* Model */
                copy_ascii_to_wide(val_ptr, total_bytes, meta->camera_model, 64);
                break;
            case 0x0112: /* Orientation */
                if (type == 3) meta->orientation = rd16(val_ptr, le);
                break;
            case 0x9003: /* DateTimeOriginal */
            case 0x0132: /* DateTime */
                if (!meta->date_taken[0])
                    copy_ascii_to_wide(val_ptr, total_bytes, meta->date_taken, 64);
                break;
            case 0x829A: /* ExposureTime */
                if (type == 5 && total_bytes >= 8) {
                    uint32_t num = rd32(val_ptr, le), den = rd32(val_ptr + 4, le);
                    if (den > 0) {
                        if (num < den && num > 0) _snwprintf_s(meta->exposure, 64, _TRUNCATE, L"1/%u s", den / num);
                        else _snwprintf_s(meta->exposure, 64, _TRUNCATE, L"%.2f s", (double)num / den);
                    }
                }
                break;
            case 0x829D: /* FNumber */
                if (type == 5 && total_bytes >= 8) {
                    uint32_t num = rd32(val_ptr, le), den = rd32(val_ptr + 4, le);
                    if (den > 0) _snwprintf_s(meta->fnumber, 32, _TRUNCATE, L"f/%.1f", (double)num / den);
                }
                break;
            case 0x8827: /* ISO */
                if (type == 3) _snwprintf_s(meta->iso, 32, _TRUNCATE, L"%u", rd16(val_ptr, le));
                break;
            case 0x920A: /* FocalLength */
                if (type == 5 && total_bytes >= 8) {
                    uint32_t num = rd32(val_ptr, le), den = rd32(val_ptr + 4, le);
                    if (den > 0) _snwprintf_s(meta->focal_length, 32, _TRUNCATE, L"%.0f mm", (double)num / den);
                }
                break;
            case 0x8769: /* ExifIFD pointer */
                if (type == 4 && val_off < tiff_len) {
                    parse_exif_ifd(tiff, tiff_len, val_off, le, meta);
                }
                break;
        }
    }
}

bool xmeta_read_jpeg_comment(const wchar_t *path, char *out_buf, size_t cap) {
    if (!out_buf || cap == 0) return false;
    out_buf[0] = 0;

    FILE *f = _wfopen(path, L"rb");
    if (!f) return false;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 4) { fclose(f); return false; }
    if (sz > 512 * 1024) sz = 512 * 1024; /* COM markers appear before SOS scan data */

    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf) { fclose(f); return false; }
    bool complete = fread(buf, 1, (size_t)sz, f) == (size_t)sz;
    fclose(f);
    if (!complete) { free(buf); return false; }

    bool found = false;
    if (buf[0] == 0xFF && buf[1] == 0xD8) {
        size_t pos = 2;
        while (pos + 4 <= (size_t)sz) {
            if (buf[pos] != 0xFF) break;
            while (pos < (size_t)sz && buf[pos] == 0xFF) pos++;
            if (pos >= (size_t)sz) break;
            uint8_t marker = buf[pos++];
            if (marker == 0xDA || marker == 0xD9) break;
            if (marker >= 0xD0 && marker <= 0xD7) continue;
            if (pos + 2 > (size_t)sz) break;
            int seg_len = (buf[pos] << 8) | buf[pos + 1];
            if (seg_len < 2 || pos + (size_t)seg_len > (size_t)sz) break;
            if (marker == 0xFE) {
                size_t clen = (size_t)(seg_len - 2);
                if (clen >= cap) clen = cap - 1;
                memcpy(out_buf, buf + pos + 2, clen);
                out_buf[clen] = 0;
                found = true;
                break;
            }
            pos += (size_t)seg_len;
        }
    }

    free(buf);
    return found;
}

bool xmeta_write_jpeg_comment_lossless(const wchar_t *path, const char *comment) {
    if (!xmeta_is_jpeg(path)) return false;
    FILE *f = _wfopen(path, L"rb");
    if (!f) return false;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 4) { fclose(f); return false; }

    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf) { fclose(f); return false; }
    bool complete = fread(buf, 1, (size_t)sz, f) == (size_t)sz;
    fclose(f);
    if (!complete) { free(buf); return false; }

    if (buf[0] != 0xFF || buf[1] != 0xD8) { free(buf); return false; }

    size_t clen = comment ? strlen(comment) : 0;
    if (clen > 65533) clen = 65533;
    uint8_t *out = (uint8_t *)malloc((size_t)sz + clen + 16);
    if (!out) { free(buf); return false; }

    size_t opos = 0;
    out[opos++] = 0xFF;
    out[opos++] = 0xD8;

    bool wrote_com = false;
    size_t pos = 2;

    while (pos < (size_t)sz) {
        if (buf[pos] != 0xFF) {
            if (!wrote_com && clen > 0) {
                uint16_t sl = (uint16_t)(clen + 2);
                out[opos++] = 0xFF; out[opos++] = 0xFE;
                out[opos++] = (uint8_t)(sl >> 8); out[opos++] = (uint8_t)(sl & 0xFF);
                memcpy(out + opos, comment, clen); opos += clen;
                wrote_com = true;
            }
            memcpy(out + opos, buf + pos, (size_t)sz - pos);
            opos += (size_t)sz - pos;
            break;
        }
        size_t mstart = pos;
        while (pos < (size_t)sz && buf[pos] == 0xFF) pos++;
        if (pos >= (size_t)sz) {
            memcpy(out + opos, buf + mstart, (size_t)sz - mstart);
            opos += (size_t)sz - mstart;
            break;
        }
        uint8_t marker = buf[pos++];
        if (marker == 0xDA || marker == 0xD9) {
            if (!wrote_com && clen > 0) {
                uint16_t sl = (uint16_t)(clen + 2);
                out[opos++] = 0xFF; out[opos++] = 0xFE;
                out[opos++] = (uint8_t)(sl >> 8); out[opos++] = (uint8_t)(sl & 0xFF);
                memcpy(out + opos, comment, clen); opos += clen;
                wrote_com = true;
            }
            memcpy(out + opos, buf + mstart, (size_t)sz - mstart);
            opos += (size_t)sz - mstart;
            break;
        }
        if (marker >= 0xD0 && marker <= 0xD7) {
            memcpy(out + opos, buf + mstart, pos - mstart);
            opos += pos - mstart;
            continue;
        }
        if (pos + 2 > (size_t)sz) {
            memcpy(out + opos, buf + mstart, (size_t)sz - mstart);
            opos += (size_t)sz - mstart;
            break;
        }
        int seg_len = (buf[pos] << 8) | buf[pos + 1];
        size_t seg_end = pos + (size_t)seg_len;
        if (seg_len < 2 || seg_end > (size_t)sz) {
            memcpy(out + opos, buf + mstart, (size_t)sz - mstart);
            opos += (size_t)sz - mstart;
            break;
        }
        if (marker == 0xFE) {
            if (!wrote_com && clen > 0) {
                uint16_t sl = (uint16_t)(clen + 2);
                out[opos++] = 0xFF; out[opos++] = 0xFE;
                out[opos++] = (uint8_t)(sl >> 8); out[opos++] = (uint8_t)(sl & 0xFF);
                memcpy(out + opos, comment, clen); opos += clen;
                wrote_com = true;
            }
        } else {
            memcpy(out + opos, buf + mstart, seg_end - mstart);
            opos += seg_end - mstart;
        }
        pos = seg_end;
    }

    free(buf);
    wchar_t tmp[MAX_PATH];
    FILE *wf = xfile_stage(path, tmp);
    bool ok = wf && fwrite(out, 1, opos, wf) == opos;
    free(out);
    return xfile_finish(wf, tmp, path, ok, true);
}

void xmeta_read(const wchar_t *path, XMetadata *out_meta) {
    memset(out_meta, 0, sizeof(*out_meta));
    wcscpy_s(out_meta->file_path, MAX_PATH, path);
    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && ext[0] == L'.') {
        wcscpy_s(out_meta->format, 32, ext + 1);
        _wcsupr_s(out_meta->format, 32);
    }

    WIN32_FILE_ATTRIBUTE_DATA fad;
    if (GetFileAttributesExW(path, GetFileExInfoStandard, &fad)) {
        LARGE_INTEGER li;
        li.HighPart = (LONG)fad.nFileSizeHigh;
        li.LowPart = fad.nFileSizeLow;
        out_meta->file_size = li.QuadPart;
    }

    ximg_get_dimensions(path, &out_meta->width, &out_meta->height);

    if (!xmeta_is_jpeg(path)) return;

    FILE *f = _wfopen(path, L"rb");
    if (!f) return;
    fseek(f, 0, SEEK_END);
    long sz = ftell(f);
    fseek(f, 0, SEEK_SET);
    if (sz < 16) { fclose(f); return; }
    if (sz > 512 * 1024) sz = 512 * 1024; /* EXIF/COM headers are near start */

    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf) { fclose(f); return; }
    fread(buf, 1, (size_t)sz, f);
    fclose(f);

    if (buf[0] == 0xFF && buf[1] == 0xD8) {
        size_t pos = 2;
        while (pos + 4 <= (size_t)sz) {
            if (buf[pos] != 0xFF) break;
            while (pos < (size_t)sz && buf[pos] == 0xFF) pos++;
            if (pos >= (size_t)sz) break;
            uint8_t marker = buf[pos++];
            if (marker == 0xDA || marker == 0xD9) break;
            if (marker >= 0xD0 && marker <= 0xD7) continue;
            if (pos + 2 > (size_t)sz) break;
            int seg_len = (buf[pos] << 8) | buf[pos + 1];
            if (seg_len < 2 || pos + (size_t)seg_len > (size_t)sz) break;

            if (marker == 0xE1 && seg_len > 14 && memcmp(buf + pos + 2, "Exif\0\0", 6) == 0) {
                const uint8_t *tiff = buf + pos + 8;
                size_t tiff_len = (size_t)(seg_len - 8);
                if (tiff_len >= 8) {
                    bool le = (tiff[0] == 'I' && tiff[1] == 'I');
                    uint32_t ifd0 = rd32(tiff + 4, le);
                    parse_exif_ifd(tiff, tiff_len, ifd0, le, out_meta);
                }
            } else if (marker == 0xFE && !out_meta->jpeg_comment[0]) {
                size_t clen = (size_t)(seg_len - 2);
                if (clen >= sizeof(out_meta->jpeg_comment)) clen = sizeof(out_meta->jpeg_comment) - 1;
                memcpy(out_meta->jpeg_comment, buf + pos + 2, clen);
                out_meta->jpeg_comment[clen] = 0;
            }
            pos += (size_t)seg_len;
        }
    }

    free(buf);
}
