#include "ximage.h"
#include "psd_codec.h"
#include <wincodec.h>
#include <shlobj.h>
#include <shlwapi.h>
#include <share.h>
#include <io.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const wchar_t *g_supported_exts[] = {
    L".bmp", L".dib", L".jpg", L".jpeg", L".jpe", L".jfif",
    L".heic", L".heif", L".webp", L".gif", L".jxl", L".png",
    L".pcx", L".pdf", L".psd", L".psb", L".eps", L".svg", L".tif", L".tiff",
    L".wmf", L".emf", L".ico", L".cur", L".tga", L".avif", L".jp2",
    L".wdp", L".jxr", L".dds", L".ppm", L".pgm",
    L".cr2", L".cr3", L".crw", L".nef", L".nrw", L".pef", L".raf",
    L".rwl", L".mrw", L".orf", L".srw", L".x3f", L".arw", L".sr2",
    L".srf", L".rw2", L".dng",
    NULL
};

bool ximg_is_supported_file(const wchar_t *path) {
    if (!path || !path[0]) return false;
    const wchar_t *ext = PathFindExtensionW(path);
    if (!ext || !ext[0]) return false;
    for (int i = 0; g_supported_exts[i]; i++) {
        if (_wcsicmp(ext, g_supported_exts[i]) == 0) return true;
    }
    return false;
}

XImage *ximg_create(int w, int h) {
    if (w <= 0 || h <= 0) return NULL;
    XImage *img = (XImage *)calloc(1, sizeof(XImage));
    if (!img) return NULL;
    img->width = w;
    img->height = h;
    img->stride = w * 4;
    img->bgra = (uint8_t *)calloc((size_t)img->stride * (size_t)h, 1);
    if (!img->bgra) { free(img); return NULL; }
    return img;
}

XImage *ximg_create_uninit(int w, int h) {
    if (w <= 0 || h <= 0) return NULL;
    XImage *img = (XImage *)malloc(sizeof(XImage));
    if (!img) return NULL;
    img->width = w;
    img->height = h;
    img->stride = w * 4;
    img->bgra = (uint8_t *)malloc((size_t)img->stride * (size_t)h);
    if (!img->bgra) { free(img); return NULL; }
    return img;
}

XImage *ximg_clone(const XImage *src) {
    if (!src || !src->bgra) return NULL;
    XImage *dst = ximg_create_uninit(src->width, src->height);
    if (!dst) return NULL;
    memcpy(dst->bgra, src->bgra, (size_t)src->stride * (size_t)src->height);
    return dst;
}

void ximg_free(XImage *img) {
    if (!img) return;
    free(img->bgra);
    free(img);
}

static IWICImagingFactory *create_wic_factory(void) {
    IWICImagingFactory *factory = NULL;
    HRESULT hr = CoCreateInstance(
        &CLSID_WICImagingFactory, NULL, CLSCTX_INPROC_SERVER,
        &IID_IWICImagingFactory, (void **)&factory);
    return SUCCEEDED(hr) ? factory : NULL;
}

/* Stage beside the destination so a failed encoder, flush or rename leaves the original intact. */
FILE *xfile_stage(const wchar_t *path, wchar_t tmp[MAX_PATH]) {
    wchar_t dir[MAX_PATH];
    DWORD n = GetFullPathNameW(path, MAX_PATH, dir, NULL);
    if (!n || n >= MAX_PATH || !PathRemoveFileSpecW(dir) ||
        !GetTempFileNameW(dir, L"xim", 0, tmp)) return NULL;
    FILE *f = _wfopen(tmp, L"wb");
    if (!f) DeleteFileW(tmp);
    return f;
}

bool xfile_finish(FILE *f, const wchar_t *tmp, const wchar_t *path, bool ok, bool replace) {
    if (!f) return false;
    ok = ok && !ferror(f) && fflush(f) == 0 && _commit(_fileno(f)) == 0;
    if (fclose(f) != 0) ok = false;
    DWORD flags = MOVEFILE_WRITE_THROUGH | (replace ? MOVEFILE_REPLACE_EXISTING : 0);
    if (ok && MoveFileExW(tmp, path, flags)) return true;
    DeleteFileW(tmp);
    return false;
}

/* Pure-C TGA decoder (uncompressed & RLE 24/32-bit) */
static XImage *load_tga_native(const wchar_t *path) {
    FILE *f = _wfopen(path, L"rb");
    if (!f) return NULL;
    uint8_t hdr[18];
    if (fread(hdr, 1, 18, f) != 18) { fclose(f); return NULL; }

    uint8_t id_len = hdr[0];
    uint8_t img_type = hdr[2];
    int w = hdr[12] | (hdr[13] << 8);
    int h = hdr[14] | (hdr[15] << 8);
    uint8_t bpp = hdr[16];
    uint8_t desc = hdr[17];
    if (w <= 0 || h <= 0 || (bpp != 24 && bpp != 32) || (img_type != 2 && img_type != 10)) {
        fclose(f);
        return NULL;
    }
    if (id_len > 0) fseek(f, id_len, SEEK_CUR);

    XImage *img = ximg_create(w, h);
    if (!img) { fclose(f); return NULL; }
    int bytes_pp = bpp / 8;
    bool top_origin = (desc & 0x20) != 0;
    int total = w * h;
    int idx = 0;

    if (img_type == 2) {
        uint8_t px[4] = {0, 0, 0, 255};
        for (int i = 0; i < total; i++) {
            if (fread(px, 1, (size_t)bytes_pp, f) != (size_t)bytes_pp) break;
            int y = top_origin ? (i / w) : (h - 1 - (i / w));
            int x = i % w;
            uint8_t *dst = img->bgra + (y * w + x) * 4;
            dst[0] = px[0]; dst[1] = px[1]; dst[2] = px[2]; dst[3] = (bytes_pp == 4) ? px[3] : 255;
        }
    } else {
        while (idx < total) {
            int ch = fgetc(f);
            if (ch == EOF) break;
            int count = (ch & 0x7F) + 1;
            if (ch & 0x80) {
                uint8_t px[4] = {0, 0, 0, 255};
                if (fread(px, 1, (size_t)bytes_pp, f) != (size_t)bytes_pp) break;
                for (int k = 0; k < count && idx < total; k++, idx++) {
                    int y = top_origin ? (idx / w) : (h - 1 - (idx / w));
                    int x = idx % w;
                    uint8_t *dst = img->bgra + (y * w + x) * 4;
                    dst[0] = px[0]; dst[1] = px[1]; dst[2] = px[2]; dst[3] = (bytes_pp == 4) ? px[3] : 255;
                }
            } else {
                for (int k = 0; k < count && idx < total; k++, idx++) {
                    uint8_t px[4] = {0, 0, 0, 255};
                    if (fread(px, 1, (size_t)bytes_pp, f) != (size_t)bytes_pp) break;
                    int y = top_origin ? (idx / w) : (h - 1 - (idx / w));
                    int x = idx % w;
                    uint8_t *dst = img->bgra + (y * w + x) * 4;
                    dst[0] = px[0]; dst[1] = px[1]; dst[2] = px[2]; dst[3] = (bytes_pp == 4) ? px[3] : 255;
                }
            }
        }
    }
    fclose(f);
    return img;
}

static bool save_tga_native(const XImage *img, const wchar_t *path, bool replace) {
    if (img->width > 65535 || img->height > 65535) return false;
    wchar_t tmp[MAX_PATH];
    FILE *f = xfile_stage(path, tmp);
    if (!f) return false;
    uint8_t hdr[18] = {0};
    hdr[2] = 2; /* uncompressed truecolor */
    hdr[12] = (uint8_t)(img->width & 0xFF);
    hdr[13] = (uint8_t)((img->width >> 8) & 0xFF);
    hdr[14] = (uint8_t)(img->height & 0xFF);
    hdr[15] = (uint8_t)((img->height >> 8) & 0xFF);
    hdr[16] = 32;
    hdr[17] = 0x28; /* top-left origin + 8-bit alpha */
    size_t size = (size_t)img->stride * img->height;
    bool ok = fwrite(hdr, 1, 18, f) == 18 && fwrite(img->bgra, 1, size, f) == size;
    return xfile_finish(f, tmp, path, ok, replace);
}

/* Pure-C PCX decoder (24-bit 3-plane RLE) */
static XImage *load_pcx_native(const wchar_t *path) {
    FILE *f = _wfopen(path, L"rb");
    if (!f) return NULL;
    uint8_t hdr[128];
    if (fread(hdr, 1, 128, f) != 128 || hdr[0] != 0x0A) { fclose(f); return NULL; }
    int xmin = hdr[4] | (hdr[5] << 8);
    int ymin = hdr[6] | (hdr[7] << 8);
    int xmax = hdr[8] | (hdr[9] << 8);
    int ymax = hdr[10] | (hdr[11] << 8);
    int w = xmax - xmin + 1;
    int h = ymax - ymin + 1;
    int planes = hdr[65];
    int bpl = hdr[66] | (hdr[67] << 8);
    if (w <= 0 || h <= 0 || planes != 3 || bpl < w) { fclose(f); return NULL; }

    XImage *img = ximg_create(w, h);
    uint8_t *scan = (uint8_t *)malloc((size_t)bpl * 3);
    if (!img || !scan) { free(scan); ximg_free(img); fclose(f); return NULL; }

    for (int y = 0; y < h; y++) {
        int pos = 0, total = bpl * 3;
        while (pos < total) {
            int b = fgetc(f);
            if (b == EOF) break;
            if ((b & 0xC0) == 0xC0) {
                int cnt = b & 0x3F;
                int val = fgetc(f);
                if (val == EOF) break;
                while (cnt-- > 0 && pos < total) scan[pos++] = (uint8_t)val;
            } else {
                scan[pos++] = (uint8_t)b;
            }
        }
        uint8_t *row = img->bgra + y * img->stride;
        for (int x = 0; x < w; x++) {
            row[x * 4 + 2] = scan[x];
            row[x * 4 + 1] = scan[bpl + x];
            row[x * 4 + 0] = scan[bpl * 2 + x];
            row[x * 4 + 3] = 255;
        }
    }
    free(scan);
    fclose(f);
    return img;
}

static bool is_psd_ext(const wchar_t *ext) {
    return ext && (_wcsicmp(ext, L".psd") == 0 || _wcsicmp(ext, L".psb") == 0);
}

/* Pure-C PSD/PSB decoder (allows shared read even if open in Photoshop) */
static XImage *load_psd_native(const wchar_t *path) {
    FILE *f = _wfsopen(path, L"rb", _SH_DENYNO);
    if (!f) return NULL;

    int w = 0, h = 0;
    uint8_t *bgra = NULL;
    bool ok = xpsd_decode_fp(f, true, &w, &h, &bgra);
    fclose(f);
    if (!ok || !bgra || w <= 0 || h <= 0) {
        free(bgra);
        return NULL;
    }

    XImage *img = (XImage *)calloc(1, sizeof(XImage));
    if (!img) {
        free(bgra);
        return NULL;
    }
    img->width = w;
    img->height = h;
    img->stride = w * 4;
    img->bgra = bgra;
    return img;
}

static XImage *apply_exif_orientation(XImage *img, int orientation) {
    if (!img || orientation <= 1) return img;
    XImage *res = NULL;
    switch (orientation) {
        case 2: res = xedit_flip_h(img); break;
        case 3: res = xedit_rotate90(img, 2); break;
        case 4: res = xedit_flip_v(img); break;
        case 6: res = xedit_rotate90(img, 1); break;
        case 8: res = xedit_rotate90(img, 3); break;
        default: return img;
    }
    if (res) { ximg_free(img); return res; }
    return img;
}

static int read_frame_count(const wchar_t *path) {
    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return 0;
    IWICBitmapDecoder *decoder = NULL;
    UINT count = 0;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        if (FAILED(IWICBitmapDecoder_GetFrameCount(decoder, &count))) count = 0;
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);
    return (int)count;
}

int ximg_get_frame_count(const wchar_t *path) {
    int count = read_frame_count(path);
    return count > 0 ? count : 1;
}

static XImage *decode_wic_frame(IWICImagingFactory *factory, IWICBitmapFrameDecode *frame) {
    UINT w = 0, h = 0;
    if (FAILED(IWICBitmapFrameDecode_GetSize(frame, &w, &h)) || w == 0 || h == 0) return NULL;

    IWICFormatConverter *conv = NULL;
    if (FAILED(IWICImagingFactory_CreateFormatConverter(factory, &conv))) return NULL;
    HRESULT hr = IWICFormatConverter_Initialize(
        conv, (IWICBitmapSource *)frame, &GUID_WICPixelFormat32bppBGRA,
        WICBitmapDitherTypeNone, NULL, 0.0, WICBitmapPaletteTypeCustom);
    if (FAILED(hr)) {
        IWICFormatConverter_Release(conv);
        return NULL;
    }

    XImage *img = ximg_create_uninit((int)w, (int)h);
    if (img) {
        hr = IWICFormatConverter_CopyPixels(conv, NULL, (UINT)img->stride,
                                            (UINT)(img->stride * img->height), img->bgra);
        if (FAILED(hr)) { ximg_free(img); img = NULL; }
    }
    IWICFormatConverter_Release(conv);
    return img;
}

/* Single-pass JPEG header inspector: extracts dimensions, EXIF orientation, and IFD1 thumbnail slice */
typedef struct {
    int orig_w;
    int orig_h;
    int orient;
    int thumb_orient;
    size_t thumb_off;
    size_t thumb_len;
    bool has_sof;
} JpegHeaderInfo;

static uint16_t jpg_rd16(const uint8_t *p, bool le) {
    return le ? (uint16_t)(p[0] | (p[1] << 8)) : (uint16_t)((p[0] << 8) | p[1]);
}

static uint32_t jpg_rd32(const uint8_t *p, bool le) {
    return le ? ((uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24))
              : (((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) | ((uint32_t)p[2] << 8) | p[3]);
}

static bool fast_jpeg_inspect_buf(const uint8_t *buf, size_t len, JpegHeaderInfo *out) {
    memset(out, 0, sizeof(*out));
    out->orient = 1;
    out->thumb_orient = 0;
    if (!buf || len < 16 || buf[0] != 0xFF || buf[1] != 0xD8) return false;

    size_t pos = 2;
    while (pos + 4 <= len) {
        if (buf[pos] != 0xFF) break;
        while (pos < len && buf[pos] == 0xFF) pos++;
        if (pos >= len) break;
        uint8_t marker = buf[pos++];
        if (marker == 0xDA || marker == 0xD9) break;
        if (marker >= 0xD0 && marker <= 0xD7) continue;
        if (pos + 2 > len) break;
        size_t seg_len = ((size_t)buf[pos] << 8) | buf[pos + 1];
        if (seg_len < 2 || pos + seg_len > len) break;

        if (marker == 0xE1 && seg_len > 14 && memcmp(buf + pos + 2, "Exif\0\0", 6) == 0) {
            const uint8_t *t = buf + pos + 8;
            size_t tl = seg_len - 8;
            if (tl >= 8 && ((t[0] == 'I' && t[1] == 'I') || (t[0] == 'M' && t[1] == 'M'))) {
                bool le = (t[0] == 'I');
                uint32_t ifd0 = jpg_rd32(t + 4, le);
                if (ifd0 + 2 <= tl) {
                    uint16_t cnt = jpg_rd16(t + ifd0, le);
                    size_t next_off_pos = ifd0 + 2 + (size_t)cnt * 12;
                    for (uint16_t i = 0; i < cnt && ifd0 + 2 + (size_t)(i + 1) * 12 <= tl; i++) {
                        const uint8_t *e = t + ifd0 + 2 + (size_t)i * 12;
                        uint16_t tag = jpg_rd16(e, le);
                        if (tag == 0x0112) {
                            out->orient = (int)jpg_rd16(e + 8, le);
                        }
                    }
                    if (next_off_pos + 4 <= tl) {
                        uint32_t ifd1 = jpg_rd32(t + next_off_pos, le);
                        if (ifd1 > 0 && ifd1 + 2 <= tl) {
                            uint16_t cnt1 = jpg_rd16(t + ifd1, le);
                            uint32_t joff = 0, jlen = 0;
                            for (uint16_t i = 0; i < cnt1 && ifd1 + 2 + (size_t)(i + 1) * 12 <= tl; i++) {
                                const uint8_t *e = t + ifd1 + 2 + (size_t)i * 12;
                                uint16_t tag = jpg_rd16(e, le);
                                uint16_t type = jpg_rd16(e + 2, le);
                                uint32_t val = (type == 3) ? (uint32_t)jpg_rd16(e + 8, le) : jpg_rd32(e + 8, le);
                                if (tag == 0x0201) joff = val;
                                else if (tag == 0x0202) jlen = val;
                                else if (tag == 0x0112) out->thumb_orient = (int)jpg_rd16(e + 8, le);
                            }
                            if (joff > 0 && jlen > 64 && (size_t)joff + (size_t)jlen <= tl &&
                                t[joff] == 0xFF && t[joff + 1] == 0xD8) {
                                out->thumb_off = (pos + 8) + (size_t)joff;
                                out->thumb_len = (size_t)jlen;
                            }
                        }
                    }
                }
            }
        } else if ((marker >= 0xC0 && marker <= 0xC3) || (marker >= 0xC5 && marker <= 0xC7) ||
                   (marker >= 0xC9 && marker <= 0xCB) || (marker >= 0xCD && marker <= 0xCF)) {
            if (seg_len >= 7) {
                out->orig_h = (int)(((uint32_t)buf[pos + 3] << 8) | buf[pos + 4]);
                out->orig_w = (int)(((uint32_t)buf[pos + 5] << 8) | buf[pos + 6]);
                out->has_sof = (out->orig_w > 0 && out->orig_h > 0);
                break;
            }
        }
        pos += seg_len;
    }
    return out->has_sof;
}

static size_t read_file_head(const wchar_t *path, uint8_t *buf, size_t max_bytes) {
    HANDLE fh = CreateFileW(path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE | FILE_SHARE_DELETE,
                            NULL, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, NULL);
    if (fh == INVALID_HANDLE_VALUE) return 0;
    DWORD rd = 0;
    BOOL ok = ReadFile(fh, buf, (DWORD)max_bytes, &rd, NULL);
    CloseHandle(fh);
    return ok ? (size_t)rd : 0;
}

static int read_jpeg_exif_orientation(const wchar_t *path) {
    if (!xmeta_is_jpeg(path)) return 1;
    uint8_t hdr[65536];
    size_t rd = read_file_head(path, hdr, sizeof(hdr));
    if (rd <= 16) return 1;
    JpegHeaderInfo info;
    fast_jpeg_inspect_buf(hdr, rd, &info);
    return info.orient > 0 ? info.orient : 1;
}

bool ximg_get_dimensions(const wchar_t *path, int *out_w, int *out_h) {
    if (out_w) *out_w = 0;
    if (out_h) *out_h = 0;
    if (!path || !path[0]) return false;

    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && (_wcsicmp(ext, L".jpg") == 0 || _wcsicmp(ext, L".jpeg") == 0 ||
                _wcsicmp(ext, L".jpe") == 0 || _wcsicmp(ext, L".jfif") == 0)) {
        uint8_t hdr[65536];
        size_t rd = read_file_head(path, hdr, sizeof(hdr));
        JpegHeaderInfo info;
        if (rd > 16 && fast_jpeg_inspect_buf(hdr, rd, &info) && info.has_sof) {
            if (out_w) *out_w = info.orig_w;
            if (out_h) *out_h = info.orig_h;
            return true;
        }
    } else if (ext && _wcsicmp(ext, L".png") == 0) {
        uint8_t hdr[24];
        if (read_file_head(path, hdr, sizeof(hdr)) == 24 &&
            hdr[0] == 0x89 && hdr[1] == 'P' && hdr[2] == 'N' && hdr[3] == 'G' &&
            hdr[12] == 'I' && hdr[13] == 'H' && hdr[14] == 'D' && hdr[15] == 'R') {
            int w = (int)jpg_rd32(hdr + 16, false);
            int h = (int)jpg_rd32(hdr + 20, false);
            if (w > 0 && h > 0) {
                if (out_w) *out_w = w;
                if (out_h) *out_h = h;
                return true;
            }
        }
    } else if (ext && (_wcsicmp(ext, L".bmp") == 0 || _wcsicmp(ext, L".dib") == 0)) {
        uint8_t hdr[26];
        if (read_file_head(path, hdr, sizeof(hdr)) == 26 && hdr[0] == 'B' && hdr[1] == 'M') {
            int32_t w = (int32_t)jpg_rd32(hdr + 18, true);
            int32_t h = (int32_t)jpg_rd32(hdr + 22, true);
            if (h < 0) h = -h;
            if (w > 0 && h > 0) {
                if (out_w) *out_w = (int)w;
                if (out_h) *out_h = (int)h;
                return true;
            }
        }
    } else if (ext && _wcsicmp(ext, L".tga") == 0) {
        uint8_t hdr[18];
        if (read_file_head(path, hdr, sizeof(hdr)) == 18) {
            int w = hdr[12] | (hdr[13] << 8);
            int h = hdr[14] | (hdr[15] << 8);
            if (w > 0 && h > 0) {
                if (out_w) *out_w = w;
                if (out_h) *out_h = h;
                return true;
            }
        }
    } else if (is_psd_ext(ext)) {
        uint8_t hdr[26];
        if (read_file_head(path, hdr, sizeof(hdr)) == 26 &&
            hdr[0] == '8' && hdr[1] == 'B' && hdr[2] == 'P' && hdr[3] == 'S') {
            uint16_t ver = jpg_rd16(hdr + 4, false);
            int h = (int)jpg_rd32(hdr + 14, false);
            int w = (int)jpg_rd32(hdr + 18, false);
            if ((ver == 1 || ver == 2) && w > 0 && h > 0) {
                if (out_w) *out_w = w;
                if (out_h) *out_h = h;
                return true;
            }
        }
        return false;
    }

    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return false;
    bool ok = false;
    IWICBitmapDecoder *decoder = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        IWICBitmapFrameDecode *frame = NULL;
        if (SUCCEEDED(IWICBitmapDecoder_GetFrame(decoder, 0, &frame))) {
            UINT w = 0, h = 0;
            if (SUCCEEDED(IWICBitmapFrameDecode_GetSize(frame, &w, &h)) && w > 0 && h > 0) {
                if (out_w) *out_w = (int)w;
                if (out_h) *out_h = (int)h;
                ok = true;
            }
            IWICBitmapFrameDecode_Release(frame);
        }
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);
    return ok;
}

XImage *ximg_load(const wchar_t *path, int frame_index, bool auto_orient) {
    if (!path || !path[0]) return NULL;
    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && _wcsicmp(ext, L".tga") == 0) return load_tga_native(path);
    if (ext && _wcsicmp(ext, L".pcx") == 0) return load_pcx_native(path);
    if (is_psd_ext(ext)) return load_psd_native(path);

    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return NULL;

    IWICBitmapDecoder *decoder = NULL;
    XImage *img = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        UINT count = 0;
        IWICBitmapDecoder_GetFrameCount(decoder, &count);
        if (count > 0) {
            UINT idx = (frame_index >= 0 && (UINT)frame_index < count) ? (UINT)frame_index : 0;
            IWICBitmapFrameDecode *frame = NULL;
            if (SUCCEEDED(IWICBitmapDecoder_GetFrame(decoder, idx, &frame))) {
                img = decode_wic_frame(factory, frame);
                IWICBitmapFrameDecode_Release(frame);
            }
        }
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);

    if (img && auto_orient && xmeta_is_jpeg(path)) {
        int orient = read_jpeg_exif_orientation(path);
        if (orient > 1) img = apply_exif_orientation(img, orient);
    }

    if (!img) {
        uint8_t sig[4];
        if (read_file_head(path, sig, 4) == 4 &&
            sig[0] == '8' && sig[1] == 'B' && sig[2] == 'P' && sig[3] == 'S') {
            img = load_psd_native(path);
        }
    }

    return img;
}

XAnimFrame *ximg_load_animation(const wchar_t *path, int *out_count) {
    *out_count = 0;
    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return NULL;

    IWICBitmapDecoder *decoder = NULL;
    XAnimFrame *frames = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        UINT count = 0;
        IWICBitmapDecoder_GetFrameCount(decoder, &count);
        if (count > 1 && count <= 500) {
            frames = (XAnimFrame *)calloc(count, sizeof(XAnimFrame));
            if (frames) {
                int loaded = 0;
                for (UINT i = 0; i < count; i++) {
                    IWICBitmapFrameDecode *frame = NULL;
                    if (SUCCEEDED(IWICBitmapDecoder_GetFrame(decoder, i, &frame))) {
                        XImage *im = decode_wic_frame(factory, frame);
                        if (im) {
                            int delay = 90;
                            IWICMetadataQueryReader *qr = NULL;
                            if (SUCCEEDED(IWICBitmapFrameDecode_GetMetadataQueryReader(frame, &qr))) {
                                PROPVARIANT pv;
                                PropVariantInit(&pv);
                                if (SUCCEEDED(IWICMetadataQueryReader_GetMetadataByName(qr, L"/grctlext/Delay", &pv))) {
                                    if (pv.vt == VT_UI2 && pv.uiVal > 0) delay = pv.uiVal * 10;
                                    PropVariantClear(&pv);
                                }
                                IWICMetadataQueryReader_Release(qr);
                            }
                            frames[loaded].image = im;
                            frames[loaded].delay_ms = delay < 20 ? 80 : delay;
                            loaded++;
                        }
                        IWICBitmapFrameDecode_Release(frame);
                    }
                }
                *out_count = loaded;
            }
        }
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);
    return frames;
}

void ximg_free_animation(XAnimFrame *frames, int count) {
    if (!frames) return;
    for (int i = 0; i < count; i++) ximg_free(frames[i].image);
    free(frames);
}

static const GUID *ext_to_wic_container(const wchar_t *ext) {
    if (!ext) return NULL;
    if (ext[0] == L'.') ext++;
    if (_wcsicmp(ext, L"jpg") == 0 || _wcsicmp(ext, L"jpeg") == 0 || _wcsicmp(ext, L"jpe") == 0 || _wcsicmp(ext, L"jfif") == 0)
        return &GUID_ContainerFormatJpeg;
    if (_wcsicmp(ext, L"bmp") == 0 || _wcsicmp(ext, L"dib") == 0)
        return &GUID_ContainerFormatBmp;
    if (_wcsicmp(ext, L"tif") == 0 || _wcsicmp(ext, L"tiff") == 0)
        return &GUID_ContainerFormatTiff;
    if (_wcsicmp(ext, L"gif") == 0)
        return &GUID_ContainerFormatGif;
    return _wcsicmp(ext, L"png") == 0 ? &GUID_ContainerFormatPng : NULL;
}

static uint8_t *encode_memory_with_factory(IWICImagingFactory *factory, const XImage *img,
                                           const wchar_t *ext, int quality, size_t *out_size) {
    if (out_size) *out_size = 0;
    if (!factory || !img || !img->bgra) return NULL;

    const GUID *container = ext_to_wic_container(ext);
    uint64_t size = (uint64_t)img->stride * img->height;
    if (!container || size > UINT32_MAX) return NULL;
    IStream *stream = NULL;
    IWICBitmapEncoder *encoder = NULL;
    IWICBitmapFrameEncode *frame = NULL;
    IWICBitmap *source = NULL;
    IWICBitmapSource *converted = NULL;
    IPropertyBag2 *props = NULL;
    uint8_t *result = NULL;
    WICPixelFormatGUID pf = GUID_WICPixelFormat32bppBGRA;
    if (FAILED(CreateStreamOnHGlobal(NULL, TRUE, &stream)) ||
        FAILED(IWICImagingFactory_CreateEncoder(factory, container, NULL, &encoder)) ||
        FAILED(IWICBitmapEncoder_Initialize(encoder, stream, WICBitmapEncoderNoCache)) ||
        FAILED(IWICBitmapEncoder_CreateNewFrame(encoder, &frame, &props))) goto done;

    if (IsEqualGUID(container, &GUID_ContainerFormatJpeg)) {
        pf = GUID_WICPixelFormat24bppBGR;
        if (props) {
            PROPBAG2 opt = {0};
            opt.pstrName = L"ImageQuality";
            VARIANT v;
            VariantInit(&v);
            v.vt = VT_R4;
            v.fltVal = (float)(quality < 1 ? 1 : (quality > 100 ? 100 : quality)) / 100.0f;
            if (FAILED(IPropertyBag2_Write(props, 1, &opt, &v))) goto done;
        }
    }
    if (FAILED(IWICBitmapFrameEncode_Initialize(frame, props)) ||
        FAILED(IWICBitmapFrameEncode_SetSize(frame, img->width, img->height)) ||
        FAILED(IWICBitmapFrameEncode_SetPixelFormat(frame, &pf)) ||
        FAILED(IWICImagingFactory_CreateBitmapFromMemory(factory, img->width, img->height,
               &GUID_WICPixelFormat32bppBGRA, img->stride, (UINT)size, img->bgra, &source)) ||
        FAILED(WICConvertBitmapSource(&pf, (IWICBitmapSource *)source, &converted)) ||
        FAILED(IWICBitmapFrameEncode_WriteSource(frame, converted, NULL)) ||
        FAILED(IWICBitmapFrameEncode_Commit(frame)) ||
        FAILED(IWICBitmapEncoder_Commit(encoder))) goto done;

    HGLOBAL mem = NULL;
    STATSTG stat;
    if (SUCCEEDED(GetHGlobalFromStream(stream, &mem)) && mem &&
        SUCCEEDED(IStream_Stat(stream, &stat, STATFLAG_NONAME)) && stat.cbSize.QuadPart > 0) {
        size_t len = (size_t)stat.cbSize.QuadPart;
        void *bytes = GlobalLock(mem);
        if (bytes) {
            result = (uint8_t *)malloc(len);
            if (result) {
                memcpy(result, bytes, len);
                if (out_size) *out_size = len;
            }
            GlobalUnlock(mem);
        }
    }
done:
    if (converted) IWICBitmapSource_Release(converted);
    if (source) IWICBitmap_Release(source);
    if (props) IPropertyBag2_Release(props);
    if (frame) IWICBitmapFrameEncode_Release(frame);
    if (encoder) IWICBitmapEncoder_Release(encoder);
    if (stream) IStream_Release(stream);
    return result;
}

uint8_t *ximg_encode_memory(const XImage *img, const wchar_t *ext, int quality, size_t *out_size) {
    if (out_size) *out_size = 0;
    if (!img || !img->bgra) return NULL;
    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return NULL;
    uint8_t *result = encode_memory_with_factory(factory, img, ext, quality, out_size);
    IWICImagingFactory_Release(factory);
    return result;
}

static void fit_thumb_box(int sw, int sh, int max_w, int max_h, int *out_dw, int *out_dh) {
    if (sw <= 0 || sh <= 0) { *out_dw = 1; *out_dh = 1; return; }
    if (max_w < 16) max_w = 16;
    if (max_h < 16) max_h = 16;
    if (sw <= max_w && sh <= max_h) { *out_dw = sw; *out_dh = sh; return; }
    double sx = (double)max_w / (double)sw;
    double sy = (double)max_h / (double)sh;
    double sc = sx < sy ? sx : sy;
    int dw = (int)(sw * sc + 0.5);
    int dh = (int)(sh * sc + 0.5);
    if (dw < 1) dw = 1;
    if (dh < 1) dh = 1;
    if (dw > max_w) dw = max_w;
    if (dh > max_h) dh = max_h;
    *out_dw = dw;
    *out_dh = dh;
}

static bool aspect_matches(int w1, int h1, int w2, int h2) {
    if (w1 <= 0 || h1 <= 0 || w2 <= 0 || h2 <= 0) return false;
    double r1 = (double)w1 / (double)h1;
    double r2 = (double)w2 / (double)h2;
    double ratio = r1 > r2 ? (r1 / r2) : (r2 / r1);
    return ratio <= 1.22;
}

bool ximg_has_alpha(const XImage *img) {
    if (!img || !img->bgra || img->width <= 0 || img->height <= 0) return false;
    size_t n = (size_t)img->width * (size_t)img->height;
    const uint8_t *p = img->bgra + 3;
    for (size_t i = 0; i < n; i++, p += 4) {
        if (*p < 255) return true;
    }
    return false;
}

static bool img_has_transparency(const XImage *img) {
    if (!img || !img->bgra) return false;
    size_t n = (size_t)img->width * (size_t)img->height;
    const uint8_t *p = img->bgra + 3;
    for (size_t i = 0; i < n; i++, p += 4) {
        if (*p < 254) return true;
    }
    return false;
}

/* Fast fixed-point bilinear downscaler (premultiplied-alpha safe for transparent images) */
static XImage *downscale_bgra_fast(const XImage *src, int dw, int dh) {
    if (!src || !src->bgra || dw <= 0 || dh <= 0) return NULL;
    if (src->width == dw && src->height == dh) return ximg_clone(src);
    XImage *dst = ximg_create_uninit(dw, dh);
    if (!dst) return NULL;

    int sw = src->width, sh = src->height;
    uint32_t x_step = (uint32_t)(((uint64_t)sw << 16) / (uint64_t)dw);
    uint32_t y_step = (uint32_t)(((uint64_t)sh << 16) / (uint64_t)dh);

    for (int y = 0; y < dh; y++) {
        uint32_t sy_fp = (uint32_t)y * y_step + (y_step >> 1);
        if (sy_fp > 32768u) sy_fp -= 32768u;
        else sy_fp = 0;
        int y0 = (int)(sy_fp >> 16);
        int y1 = y0 + 1;
        if (y0 >= sh) y0 = sh - 1;
        if (y1 >= sh) y1 = sh - 1;
        uint32_t fy = (sy_fp & 0xFFFFu) >> 8; /* 0..255 */
        uint32_t ify = 256u - fy;

        const uint8_t *r0 = src->bgra + (size_t)y0 * (size_t)src->stride;
        const uint8_t *r1 = src->bgra + (size_t)y1 * (size_t)src->stride;
        uint8_t *dp = dst->bgra + (size_t)y * (size_t)dst->stride;

        uint32_t sx_fp = (x_step >> 1);
        if (sx_fp > 32768u) sx_fp -= 32768u;
        else sx_fp = 0;

        for (int x = 0; x < dw; x++, sx_fp += x_step, dp += 4) {
            int x0 = (int)(sx_fp >> 16);
            int x1 = x0 + 1;
            if (x0 >= sw) x0 = sw - 1;
            if (x1 >= sw) x1 = sw - 1;
            uint32_t fx = (sx_fp & 0xFFFFu) >> 8;
            uint32_t ifx = 256u - fx;

            uint32_t w00 = ifx * ify;
            uint32_t w10 = fx  * ify;
            uint32_t w01 = ifx * fy;
            uint32_t w11 = fx  * fy;

            const uint8_t *p00 = r0 + x0 * 4;
            const uint8_t *p10 = r0 + x1 * 4;
            const uint8_t *p01 = r1 + x0 * 4;
            const uint8_t *p11 = r1 + x1 * 4;

            /* Opaque samples use the same rounded weights even if other pixels
               are transparent. Avoid scanning the whole source for a preview. */
            if ((p00[3] & p10[3] & p01[3] & p11[3]) == 255) {
                dp[0] = (uint8_t)((p00[0]*w00 + p10[0]*w10 + p01[0]*w01 + p11[0]*w11 + 32768u) >> 16);
                dp[1] = (uint8_t)((p00[1]*w00 + p10[1]*w10 + p01[1]*w01 + p11[1]*w11 + 32768u) >> 16);
                dp[2] = (uint8_t)((p00[2]*w00 + p10[2]*w10 + p01[2]*w01 + p11[2]*w11 + 32768u) >> 16);
                dp[3] = 255;
            } else {
                uint32_t a00 = w00 * p00[3], a10 = w10 * p10[3], a01 = w01 * p01[3], a11 = w11 * p11[3];
                uint32_t asum = a00 + a10 + a01 + a11;
                uint32_t out_a = (asum + 32768u) >> 16;
                if (out_a == 0 || asum == 0) {
                    dp[0] = dp[1] = dp[2] = dp[3] = 0;
                } else {
                    uint32_t bsum = p00[0]*a00 + p10[0]*a10 + p01[0]*a01 + p11[0]*a11;
                    uint32_t gsum = p00[1]*a00 + p10[1]*a10 + p01[1]*a01 + p11[1]*a11;
                    uint32_t rsum = p00[2]*a00 + p10[2]*a10 + p01[2]*a01 + p11[2]*a11;
                    uint32_t half = asum >> 1;
                    uint32_t ob = (bsum + half) / asum;
                    uint32_t og = (gsum + half) / asum;
                    uint32_t or_ = (rsum + half) / asum;
                    dp[0] = ob > 255u ? 255 : (uint8_t)ob;
                    dp[1] = og > 255u ? 255 : (uint8_t)og;
                    dp[2] = or_ > 255u ? 255 : (uint8_t)or_;
                    dp[3] = out_a > 255u ? 255 : (uint8_t)out_a;
                }
            }
        }
    }
    return dst;
}

XImage *ximg_downscale_fast(const XImage *src, int dw, int dh) {
    return downscale_bgra_fast(src, dw, dh);
}

static XImage *decode_wic_source_scaled(IWICImagingFactory *factory, IWICBitmapSource *src,
                                        UINT src_w, UINT src_h, UINT dst_w, UINT dst_h) {
    if (!factory || !src || dst_w == 0 || dst_h == 0) return NULL;
    IWICBitmapScaler *scaler = NULL;
    IWICBitmapSource *scaled_src = src;
    if ((dst_w != src_w || dst_h != src_h) &&
        SUCCEEDED(IWICImagingFactory_CreateBitmapScaler(factory, &scaler))) {
        if (SUCCEEDED(IWICBitmapScaler_Initialize(scaler, src, dst_w, dst_h, WICBitmapInterpolationModeLinear))) {
            scaled_src = (IWICBitmapSource *)scaler;
        } else {
            IWICBitmapScaler_Release(scaler);
            scaler = NULL;
        }
    }

    XImage *img = NULL;
    IWICFormatConverter *conv = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateFormatConverter(factory, &conv))) {
        if (SUCCEEDED(IWICFormatConverter_Initialize(
                conv, scaled_src, &GUID_WICPixelFormat32bppBGRA,
                WICBitmapDitherTypeNone, NULL, 0.0, WICBitmapPaletteTypeCustom))) {
            img = ximg_create_uninit((int)dst_w, (int)dst_h);
            if (img) {
                if (FAILED(IWICFormatConverter_CopyPixels(
                        conv, NULL, (UINT)img->stride,
                        (UINT)(img->stride * img->height), img->bgra))) {
                    ximg_free(img);
                    img = NULL;
                }
            }
        }
        IWICFormatConverter_Release(conv);
    }
    if (scaler) IWICBitmapScaler_Release(scaler);
    return img;
}

static XImage *decode_memory_blob_scaled(IWICImagingFactory *factory, const uint8_t *blob, size_t blob_len,
                                         int max_w, int max_h) {
    if (!factory || !blob || blob_len < 16) return NULL;
    IWICStream *ws = NULL;
    if (FAILED(IWICImagingFactory_CreateStream(factory, &ws))) return NULL;

    XImage *img = NULL;
    if (SUCCEEDED(IWICStream_InitializeFromMemory(ws, (BYTE *)blob, (DWORD)blob_len))) {
        IWICBitmapDecoder *dec = NULL;
        if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromStream(
                factory, (IStream *)ws, NULL, WICDecodeMetadataCacheOnDemand, &dec))) {
            IWICBitmapFrameDecode *fr = NULL;
            if (SUCCEEDED(IWICBitmapDecoder_GetFrame(dec, 0, &fr))) {
                UINT w = 0, h = 0;
                if (SUCCEEDED(IWICBitmapFrameDecode_GetSize(fr, &w, &h)) && w > 0 && h > 0) {
                    int dw = (int)w, dh = (int)h;
                    fit_thumb_box((int)w, (int)h, max_w, max_h, &dw, &dh);
                    img = decode_wic_source_scaled(factory, (IWICBitmapSource *)fr, w, h, (UINT)dw, (UINT)dh);
                }
                IWICBitmapFrameDecode_Release(fr);
            }
            IWICBitmapDecoder_Release(dec);
        }
    }
    IWICStream_Release(ws);
    return img;
}

static void store_thumb_in_cache(IWICImagingFactory *factory, HANDLE io_evt,
                                 const wchar_t *path, int64_t file_size, uint64_t mtime,
                                 const XImage *oriented_img, int orig_w, int orig_h, uint16_t max_px) {
    if (!factory || !oriented_img || file_size <= 0) return;
    bool has_alpha = img_has_transparency(oriented_img);
    size_t enc_sz = 0;
    uint8_t *enc = encode_memory_with_factory(factory, oriented_img, has_alpha ? L".png" : L".jpg", 82, &enc_sz);
    if (enc && enc_sz > 0) {
        xthumb_cache_store(path, file_size, mtime, enc, (uint32_t)enc_sz,
                           orig_w, orig_h, has_alpha ? 1 : 0, max_px, io_evt);
        free(enc);
    }
}

XImage *ximg_generate_thumbnail_ex(void *wic_factory, uint8_t *scratch_buf, size_t scratch_cap,
                                   HANDLE cache_io_evt, const wchar_t *path,
                                   int64_t file_size, uint64_t mtime,
                                   int max_w, int max_h, int *orig_w, int *orig_h) {
    if (!path || !path[0]) return NULL;
    if (max_w < 16) max_w = 160;
    if (max_h < 16) max_h = max_w;
    int max_dim = max_w > max_h ? max_w : max_h;

    if (file_size <= 0 && mtime == 0) {
        WIN32_FILE_ATTRIBUTE_DATA fad;
        if (GetFileAttributesExW(path, GetFileExInfoStandard, &fad)) {
            LARGE_INTEGER li;
            li.HighPart = (LONG)fad.nFileSizeHigh;
            li.LowPart = fad.nFileSizeLow;
            file_size = li.QuadPart;
            mtime = ((uint64_t)fad.ftLastWriteTime.dwHighDateTime << 32) | fad.ftLastWriteTime.dwLowDateTime;
        }
    }

    IWICImagingFactory *factory = (IWICImagingFactory *)wic_factory;
    bool own_factory = false;
    if (!factory) {
        factory = create_wic_factory();
        if (!factory) return NULL;
        own_factory = true;
    }

    /* Tier 0: Persistent bounded disk thumbnail cache (O(1) RAM lookup, lock-free parallel read) */
    if (file_size > 0) {
        uint8_t *cblob = NULL;
        uint32_t csz = 0;
        int cow = 0, coh = 0;
        uint16_t cflags = 0;
        if (xthumb_cache_lookup(path, file_size, mtime, &cblob, &csz, &cow, &coh, &cflags, cache_io_evt)) {
            XImage *cached = decode_memory_blob_scaled(factory, cblob, csz, max_w, max_h);
            free(cblob);
            if (cached) {
                if (orig_w) *orig_w = cow;
                if (orig_h) *orig_h = coh;
                if (own_factory) IWICImagingFactory_Release(factory);
                return cached;
            }
        }
    }

    const wchar_t *ext = PathFindExtensionW(path);
    if (is_psd_ext(ext)) {
        /* Fast path: use embedded Photoshop JPEG thumbnail resource (1036 / 1033) when large enough */
        FILE *pf = _wfsopen(path, L"rb", _SH_DENYNO);
        if (pf) {
            size_t jlen = 0;
            int ow = 0, oh = 0, tw = 0, th = 0;
            bool bgr_swap = false;
            uint8_t *jbuf = xpsd_extract_thumb_jpeg_fp(pf, &jlen, &ow, &oh, &tw, &th, &bgr_swap);
            fclose(pf);
            if (jbuf && jlen > 64 && tw >= 96 && th >= 96 &&
                (tw >= max_dim / 2 || th >= max_dim / 2) &&
                aspect_matches(ow, oh, tw, th)) {
                XImage *thumb = decode_memory_blob_scaled(factory, jbuf, jlen, max_w, max_h);
                if (thumb) {
                    if (bgr_swap) {
                        size_t n = (size_t)thumb->width * (size_t)thumb->height;
                        for (size_t i = 0; i < n; i++) {
                            uint8_t *p = thumb->bgra + i * 4;
                            uint8_t tmp = p[0]; p[0] = p[2]; p[2] = tmp;
                        }
                    }
                    if (orig_w) *orig_w = ow;
                    if (orig_h) *orig_h = oh;
                    if (file_size > 0) {
                        if (!bgr_swap && tw <= 540 && th <= 540 && jlen <= 49152) {
                            xthumb_cache_store(path, file_size, mtime, jbuf, (uint32_t)jlen,
                                               ow, oh, 0, (uint16_t)(tw > th ? tw : th), cache_io_evt);
                        } else {
                            store_thumb_in_cache(factory, cache_io_evt, path, file_size, mtime,
                                                 thumb, ow, oh, (uint16_t)max_dim);
                        }
                    }
                    free(jbuf);
                    if (own_factory) IWICImagingFactory_Release(factory);
                    return thumb;
                }
            }
            free(jbuf);
        }
    }

    if (ext && (_wcsicmp(ext, L".tga") == 0 || _wcsicmp(ext, L".pcx") == 0 || is_psd_ext(ext))) {
        XImage *full = ximg_load(path, 0, false);
        if (!full) {
            if (own_factory) IWICImagingFactory_Release(factory);
            return NULL;
        }
        int ow = full->width, oh = full->height;
        if (orig_w) *orig_w = ow;
        if (orig_h) *orig_h = oh;
        int cache_dim = max_dim > 256 ? max_dim : 256;
        int cw = ow, ch = oh;
        fit_thumb_box(ow, oh, cache_dim, cache_dim, &cw, &ch);
        XImage *cimg = (cw != ow || ch != oh) ? downscale_bgra_fast(full, cw, ch) : full;
        if (cimg) {
            store_thumb_in_cache(factory, cache_io_evt, path, file_size, mtime, cimg, ow, oh, (uint16_t)cache_dim);
        }
        int dw = ow, dh = oh;
        fit_thumb_box(ow, oh, max_w, max_h, &dw, &dh);
        XImage *thumb = (cimg && (dw != cimg->width || dh != cimg->height)) ? downscale_bgra_fast(cimg, dw, dh) : cimg;
        if (thumb != cimg) ximg_free(cimg);
        if (full != cimg && full != thumb) ximg_free(full);
        if (own_factory) IWICImagingFactory_Release(factory);
        return thumb;
    }

    /* Tier 1: Direct single-read JPEG EXIF embedded thumbnail + SOF dimensions (skips full 3-10MB file) */
    bool is_jpg = (ext && (_wcsicmp(ext, L".jpg") == 0 || _wcsicmp(ext, L".jpeg") == 0 ||
                           _wcsicmp(ext, L".jpe") == 0 || _wcsicmp(ext, L".jfif") == 0));
    int parsed_orient = 1;
    bool have_parsed_orient = false;

    if (is_jpg) {
        size_t buf_cap = (scratch_buf && scratch_cap >= 65536) ? scratch_cap : 262144;
        if (buf_cap > 262144) buf_cap = 262144;
        uint8_t *hdr = (scratch_buf && scratch_cap >= 65536) ? scratch_buf : (uint8_t *)malloc(buf_cap);
        bool own_hdr = (hdr != scratch_buf);

        if (hdr) {
            /* Fast first read of 64KB; only read up to 256KB if headers extend further */
            size_t first_chunk = buf_cap < 65536 ? buf_cap : 65536;
            size_t rd = read_file_head(path, hdr, first_chunk);
            JpegHeaderInfo jinfo;
            bool ok = (rd > 16) && fast_jpeg_inspect_buf(hdr, rd, &jinfo);
            if (!ok && rd == first_chunk && buf_cap > first_chunk) {
                rd = read_file_head(path, hdr, buf_cap);
                ok = (rd > 16) && fast_jpeg_inspect_buf(hdr, rd, &jinfo);
            }

            if (rd > 16 && jinfo.orient > 0) {
                parsed_orient = jinfo.orient;
                have_parsed_orient = true;
            }

            if (ok && jinfo.thumb_len > 64) {
                JpegHeaderInfo tinfo;
                if (fast_jpeg_inspect_buf(hdr + jinfo.thumb_off, jinfo.thumb_len, &tinfo) &&
                    tinfo.orig_w >= 96 && tinfo.orig_h >= 96 &&
                    (tinfo.orig_w >= max_dim / 2 || tinfo.orig_h >= max_dim / 2) &&
                    aspect_matches(jinfo.orig_w, jinfo.orig_h, tinfo.orig_w, tinfo.orig_h)) {

                    int eff_orient = g_settings.auto_rotate_exif
                        ? (jinfo.thumb_orient > 0 ? jinfo.thumb_orient : jinfo.orient)
                        : 1;
                    bool swap_wh = (eff_orient == 6 || eff_orient == 8);
                    int ow = (g_settings.auto_rotate_exif && (jinfo.orient == 6 || jinfo.orient == 8)) ? jinfo.orig_h : jinfo.orig_w;
                    int oh = (g_settings.auto_rotate_exif && (jinfo.orient == 6 || jinfo.orient == 8)) ? jinfo.orig_w : jinfo.orig_h;

                    int pre_w = swap_wh ? max_h : max_w;
                    int pre_h = swap_wh ? max_w : max_h;
                    XImage *thumb = decode_memory_blob_scaled(factory, hdr + jinfo.thumb_off, jinfo.thumb_len, pre_w, pre_h);
                    if (thumb) {
                        if (eff_orient > 1) thumb = apply_exif_orientation(thumb, eff_orient);
                        if (orig_w) *orig_w = ow;
                        if (orig_h) *orig_h = oh;

                        /* Zero-reencode disk cache store for unrotated compact EXIF thumbnails */
                        if (file_size > 0) {
                            if (eff_orient <= 1 && tinfo.orig_w <= 540 && tinfo.orig_h <= 540 && jinfo.thumb_len <= 49152) {
                                xthumb_cache_store(path, file_size, mtime,
                                                   hdr + jinfo.thumb_off, (uint32_t)jinfo.thumb_len,
                                                   ow, oh, 0, (uint16_t)(tinfo.orig_w > tinfo.orig_h ? tinfo.orig_w : tinfo.orig_h),
                                                   cache_io_evt);
                            } else {
                                store_thumb_in_cache(factory, cache_io_evt, path, file_size, mtime,
                                                     thumb, ow, oh, (uint16_t)max_dim);
                            }
                        }

                        if (own_hdr) free(hdr);
                        if (own_factory) IWICImagingFactory_Release(factory);
                        return thumb;
                    }
                }
            }
            if (own_hdr) free(hdr);
        }
    }

    /* Tier 2 & 3: WIC decoder with embedded thumbnail check + fast Linear scaling (uses JPEG DCT 1/8 automatically) */
    IWICBitmapDecoder *decoder = NULL;
    XImage *thumb = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        IWICBitmapFrameDecode *frame = NULL;
        if (SUCCEEDED(IWICBitmapDecoder_GetFrame(decoder, 0, &frame))) {
            UINT w = 0, h = 0;
            if (SUCCEEDED(IWICBitmapFrameDecode_GetSize(frame, &w, &h)) && w > 0 && h > 0) {
                int orient = 1;
                if (g_settings.auto_rotate_exif && is_jpg) {
                    orient = have_parsed_orient ? parsed_orient : read_jpeg_exif_orientation(path);
                }
                bool swap_wh = (orient == 6 || orient == 8);
                int ow = swap_wh ? (int)h : (int)w;
                int oh = swap_wh ? (int)w : (int)h;
                if (orig_w) *orig_w = ow;
                if (orig_h) *orig_h = oh;

                IWICBitmapSource *src = (IWICBitmapSource *)frame;
                IWICBitmapSource *embedded = NULL;
                UINT sw = w, sh = h;
                if (SUCCEEDED(IWICBitmapFrameDecode_GetThumbnail(frame, &embedded)) && embedded) {
                    UINT tw = 0, th = 0;
                    if (SUCCEEDED(IWICBitmapSource_GetSize(embedded, &tw, &th)) &&
                        tw >= 96 && th >= 96 &&
                        ((int)tw >= max_dim / 2 || (int)th >= max_dim / 2) &&
                        aspect_matches((int)w, (int)h, (int)tw, (int)th)) {
                        src = embedded;
                        sw = tw;
                        sh = th;
                    } else {
                        IWICBitmapSource_Release(embedded);
                        embedded = NULL;
                    }
                }

                /* Decode at cache bucket (up to 256px) so cache stays sharp across slider changes */
                int cache_dim = max_dim > 256 ? max_dim : 256;
                int cw = (int)sw, ch = (int)sh;
                fit_thumb_box((int)sw, (int)sh, cache_dim, cache_dim, &cw, &ch);

                XImage *cimg = decode_wic_source_scaled(factory, src, sw, sh, (UINT)cw, (UINT)ch);
                if (cimg && orient > 1) cimg = apply_exif_orientation(cimg, orient);
                if (cimg) {
                    if (file_size > 0) {
                        store_thumb_in_cache(factory, cache_io_evt, path, file_size, mtime,
                                             cimg, ow, oh, (uint16_t)cache_dim);
                    }
                    int dw = cimg->width, dh = cimg->height;
                    fit_thumb_box(cimg->width, cimg->height, max_w, max_h, &dw, &dh);
                    if (dw != cimg->width || dh != cimg->height) {
                        thumb = downscale_bgra_fast(cimg, dw, dh);
                        ximg_free(cimg);
                    } else {
                        thumb = cimg;
                    }
                }

                if (embedded) IWICBitmapSource_Release(embedded);
            }
            IWICBitmapFrameDecode_Release(frame);
        }
        IWICBitmapDecoder_Release(decoder);
    }

    if (own_factory) IWICImagingFactory_Release(factory);
    return thumb;
}

XImage *ximg_generate_thumbnail(const wchar_t *path, int max_size, int *orig_w, int *orig_h) {
    if (max_size < 16) max_size = 160;
    return ximg_generate_thumbnail_ex(NULL, NULL, 0, NULL, path, 0, 0, max_size, max_size, orig_w, orig_h);
}

/* Pure-C multi-page PDF 1.4 writer (embeds each page as DCTDecode JPEG stream) */
static bool save_pdf(XImage **pages, int page_count, const wchar_t *pdf_path, int jpeg_quality, bool replace) {
    if (!pages || page_count <= 0) return false;
    wchar_t tmp[MAX_PATH];
    FILE *f = xfile_stage(pdf_path, tmp);
    if (!f) return false;

    int total_objs = 2 + page_count * 3;
    long *offsets = (long *)calloc((size_t)(total_objs + 1), sizeof(long));
    if (!offsets) return xfile_finish(f, tmp, pdf_path, false, replace);

    fprintf(f, "%%PDF-1.4\n%%\xE2\xE3\xCF\xD3\n");

    offsets[1] = ftell(f);
    fprintf(f, "1 0 obj\n<< /Type /Catalog /Pages 2 0 R >>\nendobj\n");

    offsets[2] = ftell(f);
    fprintf(f, "2 0 obj\n<< /Type /Pages /Count %d /Kids [", page_count);
    for (int i = 0; i < page_count; i++) fprintf(f, " %d 0 R", 3 + i * 3);
    fprintf(f, " ] >>\nendobj\n");

    for (int i = 0; i < page_count; i++) {
        XImage *pg = pages[i];
        size_t jpg_sz = 0;
        uint8_t *jpg = ximg_encode_memory(pg, L".jpg", jpeg_quality, &jpg_sz);
        if (!jpg) {
            free(offsets);
            return xfile_finish(f, tmp, pdf_path, false, replace);
        }

        int page_id = 3 + i * 3;
        int img_id = page_id + 1;
        int cnt_id = page_id + 2;

        double pt_w = pg->width * 72.0 / 96.0;
        double pt_h = pg->height * 72.0 / 96.0;

        offsets[page_id] = ftell(f);
        fprintf(f, "%d 0 obj\n<< /Type /Page /Parent 2 0 R /MediaBox [0 0 %.2f %.2f] /Resources << /XObject << /Im0 %d 0 R >> >> /Contents %d 0 R >>\nendobj\n",
                page_id, pt_w, pt_h, img_id, cnt_id);

        offsets[img_id] = ftell(f);
        fprintf(f, "%d 0 obj\n<< /Type /XObject /Subtype /Image /Width %d /Height %d /ColorSpace /DeviceRGB /BitsPerComponent 8 /Filter /DCTDecode /Length %zu >>\nstream\n",
                img_id, pg->width, pg->height, jpg_sz);
        bool written = fwrite(jpg, 1, jpg_sz, f) == jpg_sz;
        free(jpg);
        if (!written || ftell(f) < 0) {
            free(offsets);
            return xfile_finish(f, tmp, pdf_path, false, replace);
        }
        fprintf(f, "\nendstream\nendobj\n");

        char content[128];
        int clen = snprintf(content, sizeof(content), "q\n%.2f 0 0 %.2f 0 0 cm\n/Im0 Do\nQ\n", pt_w, pt_h);
        offsets[cnt_id] = ftell(f);
        fprintf(f, "%d 0 obj\n<< /Length %d >>\nstream\n%sendstream\nendobj\n", cnt_id, clen, content);
    }

    long xref_pos = ftell(f);
    fprintf(f, "xref\n0 %d\n0000000000 65535 f \n", total_objs + 1);
    for (int i = 1; i <= total_objs; i++) {
        fprintf(f, "%010ld 00000 n \n", offsets[i]);
    }
    fprintf(f, "trailer\n<< /Size %d /Root 1 0 R >>\nstartxref\n%ld\n%%%%EOF\n", total_objs + 1, xref_pos);

    free(offsets);
    return xfile_finish(f, tmp, pdf_path, xref_pos > 0, replace);
}

bool ximg_save_pdf_pages(XImage **pages, int count, const wchar_t *path, int quality) {
    return save_pdf(pages, count, path, quality, true);
}

bool ximg_save_ex(const XImage *img, const wchar_t *path, int quality, bool replace) {
    if (!img || !img->bgra || !path || !path[0]) return false;
    const wchar_t *ext = PathFindExtensionW(path);
    if (!ext || !ext[0]) return false;
    if (GetFileAttributesW(path) != INVALID_FILE_ATTRIBUTES) {
        if (!replace) return false;
        if ((!_wcsicmp(ext, L".gif") || !_wcsicmp(ext, L".tif") || !_wcsicmp(ext, L".tiff")) &&
            read_frame_count(path) != 1) return false;
    }
    if (_wcsicmp(ext, L".tga") == 0) return save_tga_native(img, path, replace);
    if (_wcsicmp(ext, L".pdf") == 0) {
        XImage *arr[1] = { (XImage *)img };
        return save_pdf(arr, 1, path, quality, replace);
    }
    size_t sz = 0;
    uint8_t *bytes = ximg_encode_memory(img, ext, quality, &sz);
    if (!bytes || !sz) { free(bytes); return false; }
    wchar_t tmp[MAX_PATH];
    FILE *f = xfile_stage(path, tmp);
    bool ok = f && fwrite(bytes, 1, sz, f) == sz;
    free(bytes);
    return xfile_finish(f, tmp, path, ok, replace);
}

bool ximg_save(const XImage *img, const wchar_t *path, int quality) {
    return ximg_save_ex(img, path, quality, true);
}

void ximg_draw_checkerboard(HDC hdc, int dx, int dy, int dw, int dh) {
    if (!hdc || dw <= 0 || dh <= 0) return;

    struct {
        BITMAPINFOHEADER bih;
        uint32_t pixels[16 * 16];
    } pat;
    memset(&pat.bih, 0, sizeof(pat.bih));
    pat.bih.biSize = sizeof(BITMAPINFOHEADER);
    pat.bih.biWidth = 16;
    pat.bih.biHeight = -16;
    pat.bih.biPlanes = 1;
    pat.bih.biBitCount = 32;
    pat.bih.biCompression = BI_RGB;

    /* Classic light checkerboard (#FFFFFF / #D4D4D4) so both black and white artwork read clearly in Light & Dark modes */
    for (int y = 0; y < 16; y++) {
        for (int x = 0; x < 16; x++) {
            bool light = (((x >> 3) ^ (y >> 3)) & 1) == 0;
            pat.pixels[y * 16 + x] = light ? 0x00FFFFFFu : 0x00D4D4D4u;
        }
    }

    HBRUSH br = CreateDIBPatternBrushPt(&pat, DIB_RGB_COLORS);
    if (!br) return;
    POINT old_org = {0, 0};
    SetBrushOrgEx(hdc, dx, dy, &old_org);
    RECT rc = { dx, dy, dx + dw, dy + dh };
    FillRect(hdc, &rc, br);
    SetBrushOrgEx(hdc, old_org.x, old_org.y, NULL);
    DeleteObject(br);
}

static void draw_alpha_subrect_to_hdc(HDC hdc, const XImage *img,
                                      int dx, int dy, int dw, int dh,
                                      int sx, int sy, int sw, int sh,
                                      bool smooth, bool checkerboard) {
    if (!hdc || !img || !img->bgra || dw <= 0 || dh <= 0 || sw <= 0 || sh <= 0) return;

    int vx0 = dx, vy0 = dy, vx1 = dx + dw, vy1 = dy + dh;
    RECT clip;
    int clip_res = GetClipBox(hdc, &clip);
    if (clip_res == NULLREGION) return;
    if (clip_res != ERROR) {
        if (clip.left > vx0) vx0 = clip.left;
        if (clip.top > vy0) vy0 = clip.top;
        if (clip.right < vx1) vx1 = clip.right;
        if (clip.bottom < vy1) vy1 = clip.bottom;
    }
    int vw = vx1 - vx0;
    int vh = vy1 - vy0;
    if (vw <= 0 || vh <= 0) return;

    if (checkerboard) {
        ximg_draw_checkerboard(hdc, vx0, vy0, vw, vh);
    }

    bool is_printer = (GetDeviceCaps(hdc, TECHNOLOGY) == DT_RASPRINTER);

    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = vw;
    bmi.bmiHeader.biHeight = -vh; /* top-down DIB */
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void *dib_bits = NULL;
    HBITMAP hbmp = CreateDIBSection(hdc, &bmi, DIB_RGB_COLORS, &dib_bits, NULL, 0);
    if (!hbmp || !dib_bits) {
        if (hbmp) DeleteObject(hbmp);
        return;
    }

    uint8_t *dst_bits = (uint8_t *)dib_bits;
    double scale_x = (double)sw / (double)dw;
    double scale_y = (double)sh / (double)dh;
    int iw = img->width, ih = img->height;

    if (sw == dw && sh == dh && sx >= 0 && sy >= 0 && sx + sw <= iw && sy + sh <= ih) {
        /* 1:1 exact premultiply */
        for (int y = 0; y < vh; y++) {
            int iy = sy + (vy0 - dy) + y;
            const uint8_t *srow = img->bgra + (size_t)iy * (size_t)img->stride + (size_t)(sx + (vx0 - dx)) * 4;
            uint8_t *drow = dst_bits + (size_t)y * (size_t)vw * 4;
            for (int x = 0; x < vw; x++) {
                uint32_t a = srow[x * 4 + 3];
                if (a == 255u) {
                    drow[x * 4 + 0] = srow[x * 4 + 0];
                    drow[x * 4 + 1] = srow[x * 4 + 1];
                    drow[x * 4 + 2] = srow[x * 4 + 2];
                    drow[x * 4 + 3] = 255;
                } else if (a == 0u) {
                    drow[x * 4 + 0] = drow[x * 4 + 1] = drow[x * 4 + 2] = drow[x * 4 + 3] = 0;
                } else {
                    drow[x * 4 + 0] = (uint8_t)((srow[x * 4 + 0] * a + 127u) / 255u);
                    drow[x * 4 + 1] = (uint8_t)((srow[x * 4 + 1] * a + 127u) / 255u);
                    drow[x * 4 + 2] = (uint8_t)((srow[x * 4 + 2] * a + 127u) / 255u);
                    drow[x * 4 + 3] = (uint8_t)a;
                }
            }
        }
    } else if (smooth && (scale_x >= 1.8 || scale_y >= 1.8)) {
        /* Premultiplied box/area averaging: preserves crisp thin lines/text on large downscales */
        for (int y = 0; y < vh; y++) {
            double fy0 = (double)sy + (double)(vy0 + y - dy) * scale_y;
            double fy1 = fy0 + scale_y;
            int iy0 = (int)fy0;
            int iy1 = (int)fy1;
            if ((double)iy1 < fy1) iy1++;
            if (iy1 <= iy0) iy1 = iy0 + 1;
            if (iy0 < 0) iy0 = 0;
            if (iy1 > ih) iy1 = ih;

            uint8_t *drow = dst_bits + (size_t)y * (size_t)vw * 4;
            for (int x = 0; x < vw; x++) {
                double fx0 = (double)sx + (double)(vx0 + x - dx) * scale_x;
                double fx1 = fx0 + scale_x;
                int ix0 = (int)fx0;
                int ix1 = (int)fx1;
                if ((double)ix1 < fx1) ix1++;
                if (ix1 <= ix0) ix1 = ix0 + 1;
                if (ix0 < 0) ix0 = 0;
                if (ix1 > iw) ix1 = iw;

                if (ix0 >= ix1 || iy0 >= iy1) {
                    drow[x * 4 + 0] = drow[x * 4 + 1] = drow[x * 4 + 2] = drow[x * 4 + 3] = 0;
                    continue;
                }

                uint64_t sb = 0, sg = 0, sr = 0, sa = 0;
                uint64_t cnt = (uint64_t)(ix1 - ix0) * (uint64_t)(iy1 - iy0);
                for (int iy = iy0; iy < iy1; iy++) {
                    const uint8_t *p = img->bgra + (size_t)iy * (size_t)img->stride + (size_t)ix0 * 4;
                    for (int ix = ix0; ix < ix1; ix++, p += 4) {
                        uint64_t a = p[3];
                        if (a > 0) {
                            sb += (uint64_t)p[0] * a;
                            sg += (uint64_t)p[1] * a;
                            sr += (uint64_t)p[2] * a;
                            sa += a * 255ULL;
                        }
                    }
                }
                uint64_t denom = cnt * 255ULL;
                uint64_t half = denom >> 1;
                uint32_t oa = (uint32_t)((sa + half) / denom);
                uint32_t ob = (uint32_t)((sb + half) / denom);
                uint32_t og = (uint32_t)((sg + half) / denom);
                uint32_t or_ = (uint32_t)((sr + half) / denom);
                if (oa > 255u) oa = 255u;
                if (ob > oa) ob = oa;
                if (og > oa) og = oa;
                if (or_ > oa) or_ = oa;
                drow[x * 4 + 0] = (uint8_t)ob;
                drow[x * 4 + 1] = (uint8_t)og;
                drow[x * 4 + 2] = (uint8_t)or_;
                drow[x * 4 + 3] = (uint8_t)oa;
            }
        }
    } else if (smooth) {
        /* Premultiplied bilinear sampling */
        for (int y = 0; y < vh; y++) {
            double fy = (double)sy + ((double)(vy0 + y - dy) + 0.5) * scale_y - 0.5;
            int y0 = (int)(fy >= 0.0 ? fy : (fy - 1.0));
            double ty = fy - (double)y0;
            if (ty < 0.0) ty = 0.0;
            if (ty > 1.0) ty = 1.0;
            int y1 = y0 + 1;
            uint32_t wy1 = (uint32_t)(ty * 256.0 + 0.5);
            if (wy1 > 256u) wy1 = 256u;
            uint32_t wy0 = 256u - wy1;

            uint8_t *drow = dst_bits + (size_t)y * (size_t)vw * 4;
            for (int x = 0; x < vw; x++) {
                double fx = (double)sx + ((double)(vx0 + x - dx) + 0.5) * scale_x - 0.5;
                int x0 = (int)(fx >= 0.0 ? fx : (fx - 1.0));
                double tx = fx - (double)x0;
                if (tx < 0.0) tx = 0.0;
                if (tx > 1.0) tx = 1.0;
                int x1 = x0 + 1;
                uint32_t wx1 = (uint32_t)(tx * 256.0 + 0.5);
                if (wx1 > 256u) wx1 = 256u;
                uint32_t wx0 = 256u - wx1;

                uint32_t ws[4] = { wx0 * wy0, wx1 * wy0, wx0 * wy1, wx1 * wy1 };
                int xs[4] = { x0, x1, x0, x1 };
                int ys[4] = { y0, y0, y1, y1 };

                uint64_t sb = 0, sg = 0, sr = 0, sa = 0;
                for (int k = 0; k < 4; k++) {
                    int cx = xs[k], cy = ys[k];
                    if (cx < 0) cx = 0; else if (cx >= iw) cx = iw - 1;
                    if (cy < 0) cy = 0; else if (cy >= ih) cy = ih - 1;
                    /* Out-of-bounds pixels outside full source image are transparent when magnifying past edges */
                    if (xs[k] < -1 || xs[k] > iw || ys[k] < -1 || ys[k] > ih) continue;
                    const uint8_t *p = img->bgra + (size_t)cy * (size_t)img->stride + (size_t)cx * 4;
                    uint64_t wa = (uint64_t)ws[k] * (uint64_t)p[3];
                    sb += wa * p[0];
                    sg += wa * p[1];
                    sr += wa * p[2];
                    sa += wa * 255ULL;
                }
                const uint64_t denom = 65536ULL * 255ULL;
                const uint64_t half = denom >> 1;
                uint32_t oa = (uint32_t)((sa + half) / denom);
                uint32_t ob = (uint32_t)((sb + half) / denom);
                uint32_t og = (uint32_t)((sg + half) / denom);
                uint32_t or_ = (uint32_t)((sr + half) / denom);
                if (oa > 255u) oa = 255u;
                if (ob > oa) ob = oa;
                if (og > oa) og = oa;
                if (or_ > oa) or_ = oa;
                drow[x * 4 + 0] = (uint8_t)ob;
                drow[x * 4 + 1] = (uint8_t)og;
                drow[x * 4 + 2] = (uint8_t)or_;
                drow[x * 4 + 3] = (uint8_t)oa;
            }
        }
    } else {
        /* Nearest-neighbor premultiplied sampling */
        for (int y = 0; y < vh; y++) {
            int iy = (int)((double)sy + ((double)(vy0 + y - dy) + 0.5) * scale_y);
            uint8_t *drow = dst_bits + (size_t)y * (size_t)vw * 4;
            if (iy < 0 || iy >= ih) {
                memset(drow, 0, (size_t)vw * 4);
                continue;
            }
            const uint8_t *srow = img->bgra + (size_t)iy * (size_t)img->stride;
            for (int x = 0; x < vw; x++) {
                int ix = (int)((double)sx + ((double)(vx0 + x - dx) + 0.5) * scale_x);
                if (ix < 0 || ix >= iw) {
                    drow[x * 4 + 0] = drow[x * 4 + 1] = drow[x * 4 + 2] = drow[x * 4 + 3] = 0;
                    continue;
                }
                const uint8_t *p = srow + (size_t)ix * 4;
                uint32_t a = p[3];
                drow[x * 4 + 0] = (uint8_t)((p[0] * a + 127u) / 255u);
                drow[x * 4 + 1] = (uint8_t)((p[1] * a + 127u) / 255u);
                drow[x * 4 + 2] = (uint8_t)((p[2] * a + 127u) / 255u);
                drow[x * 4 + 3] = (uint8_t)a;
            }
        }
    }

    if (is_printer) {
        size_t total = (size_t)vw * (size_t)vh;
        for (size_t i = 0; i < total; i++) {
            uint8_t *p = dst_bits + i * 4;
            uint32_t inv = 255u - (uint32_t)p[3];
            p[0] = (uint8_t)(p[0] + inv);
            p[1] = (uint8_t)(p[1] + inv);
            p[2] = (uint8_t)(p[2] + inv);
            p[3] = 255;
        }
        SetDIBitsToDevice(hdc, vx0, vy0, (DWORD)vw, (DWORD)vh, 0, 0, 0, (UINT)vh,
                          dst_bits, &bmi, DIB_RGB_COLORS);
    } else {
        HDC sdc = CreateCompatibleDC(hdc);
        if (sdc) {
            HGDIOBJ old = SelectObject(sdc, hbmp);
            BLENDFUNCTION bf;
            bf.BlendOp = AC_SRC_OVER;
            bf.BlendFlags = 0;
            bf.SourceConstantAlpha = 255;
            bf.AlphaFormat = AC_SRC_ALPHA;
            AlphaBlend(hdc, vx0, vy0, vw, vh, sdc, 0, 0, vw, vh, bf);
            SelectObject(sdc, old);
            DeleteDC(sdc);
        }
    }

    DeleteObject(hbmp);
}

void ximg_draw_subrect_to_hdc(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh,
                              int sx, int sy, int sw, int sh, bool smooth, bool checkerboard) {
    if (!hdc || !img || !img->bgra || dw <= 0 || dh <= 0 || sw <= 0 || sh <= 0) return;

    if (ximg_has_alpha(img)) {
        draw_alpha_subrect_to_hdc(hdc, img, dx, dy, dw, dh, sx, sy, sw, sh, smooth, checkerboard);
        return;
    }

    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = img->width;
    bmi.bmiHeader.biHeight = -img->height; /* top-down DIB */
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    if (sx == 0 && sy == 0 && sw == img->width && sh == img->height && dw == img->width && dh == img->height) {
        SetDIBitsToDevice(hdc, dx, dy, (DWORD)dw, (DWORD)dh, 0, 0, 0, (UINT)img->height,
                          img->bgra, &bmi, DIB_RGB_COLORS);
        return;
    }

    SetStretchBltMode(hdc, smooth ? HALFTONE : COLORONCOLOR);
    if (smooth) SetBrushOrgEx(hdc, 0, 0, NULL);
    /* StretchDIBits source Y is bottom-up even for top-down DIBs */
    StretchDIBits(hdc, dx, dy, dw, dh, sx, img->height - sy - sh, sw, sh,
                  img->bgra, &bmi, DIB_RGB_COLORS, SRCCOPY);
}

void ximg_draw_to_hdc_ex(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh, bool smooth, bool checkerboard) {
    if (!hdc || !img || !img->bgra || dw <= 0 || dh <= 0) return;
    ximg_draw_subrect_to_hdc(hdc, img, dx, dy, dw, dh, 0, 0, img->width, img->height, smooth, checkerboard);
}

void ximg_draw_to_hdc(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh, bool smooth) {
    ximg_draw_to_hdc_ex(hdc, img, dx, dy, dw, dh, smooth, true);
}

bool ximg_copy_to_clipboard(HWND owner, const XImage *img) {
    if (!img || !img->bgra || img->width <= 0 || img->height <= 0) return false;

    int w = img->width;
    int h = img->height;
    size_t dib_stride = (((size_t)w * 3u) + 3u) & ~3u;
    size_t pixel_bytes = dib_stride * (size_t)h;
    size_t dib_total = sizeof(BITMAPINFOHEADER) + pixel_bytes;

    /* Encode PNG first (preserves full alpha transparency for modern apps) */
    size_t png_sz = 0;
    uint8_t *png_bytes = ximg_encode_memory(img, L".png", 100, &png_sz);
    HGLOBAL hPng = NULL;
    if (png_bytes && png_sz > 0) {
        hPng = GlobalAlloc(GMEM_MOVEABLE, png_sz);
        if (hPng) {
            void *dst = GlobalLock(hPng);
            if (dst) {
                memcpy(dst, png_bytes, png_sz);
                GlobalUnlock(hPng);
            } else {
                GlobalFree(hPng);
                hPng = NULL;
            }
        }
    }
    free(png_bytes);

    /* Build universal 24-bit bottom-up CF_DIB (composited over white for transparent pixels) */
    HGLOBAL hDib = GlobalAlloc(GMEM_MOVEABLE, dib_total);
    if (!hDib) {
        if (hPng) GlobalFree(hPng);
        return false;
    }
    uint8_t *dib_ptr = (uint8_t *)GlobalLock(hDib);
    if (!dib_ptr) {
        GlobalFree(hDib);
        if (hPng) GlobalFree(hPng);
        return false;
    }

    BITMAPINFOHEADER *bih = (BITMAPINFOHEADER *)dib_ptr;
    memset(bih, 0, sizeof(*bih));
    bih->biSize = sizeof(BITMAPINFOHEADER);
    bih->biWidth = w;
    bih->biHeight = h; /* positive = bottom-up DIB */
    bih->biPlanes = 1;
    bih->biBitCount = 24;
    bih->biCompression = BI_RGB;
    bih->biSizeImage = (DWORD)pixel_bytes;

    uint8_t *dst_pixels = dib_ptr + sizeof(BITMAPINFOHEADER);
    for (int dy = 0; dy < h; dy++) {
        int sy = h - 1 - dy;
        const uint8_t *srow = img->bgra + (size_t)sy * (size_t)img->stride;
        uint8_t *drow = dst_pixels + (size_t)dy * dib_stride;
        if (dib_stride > (size_t)w * 3u) {
            memset(drow + (size_t)w * 3u, 0, dib_stride - (size_t)w * 3u);
        }
        for (int x = 0; x < w; x++) {
            uint32_t a = srow[x * 4 + 3];
            if (a == 255u) {
                drow[x * 3 + 0] = srow[x * 4 + 0];
                drow[x * 3 + 1] = srow[x * 4 + 1];
                drow[x * 3 + 2] = srow[x * 4 + 2];
            } else if (a == 0u) {
                drow[x * 3 + 0] = 255;
                drow[x * 3 + 1] = 255;
                drow[x * 3 + 2] = 255;
            } else {
                uint32_t inv = 255u - a;
                drow[x * 3 + 0] = (uint8_t)((srow[x * 4 + 0] * a + 255u * inv + 127u) / 255u);
                drow[x * 3 + 1] = (uint8_t)((srow[x * 4 + 1] * a + 255u * inv + 127u) / 255u);
                drow[x * 3 + 2] = (uint8_t)((srow[x * 4 + 2] * a + 255u * inv + 127u) / 255u);
            }
        }
    }
    GlobalUnlock(hDib);

    if (!OpenClipboard(owner)) {
        GlobalFree(hDib);
        if (hPng) GlobalFree(hPng);
        return false;
    }

    bool ok = false;
    if (EmptyClipboard()) {
        if (hPng) {
            UINT cf_png = RegisterClipboardFormatW(L"PNG");
            if (cf_png && SetClipboardData(cf_png, hPng)) {
                hPng = NULL; /* owned by clipboard */
                ok = true;
            }
        }
        if (SetClipboardData(CF_DIB, hDib)) {
            hDib = NULL; /* owned by clipboard */
            ok = true;
        }
    }
    CloseClipboard();

    if (hDib) GlobalFree(hDib);
    if (hPng) GlobalFree(hPng);
    return ok;
}

bool ximg_copy_file_to_clipboard(HWND owner, const wchar_t *path) {
    if (!path || !path[0]) return false;
    size_t len = wcslen(path);
    size_t total = sizeof(DROPFILES) + (len + 2) * sizeof(wchar_t);
    HGLOBAL hDrop = GlobalAlloc(GMEM_MOVEABLE | GMEM_ZEROINIT, total);
    if (!hDrop) return false;

    DROPFILES *df = (DROPFILES *)GlobalLock(hDrop);
    if (!df) { GlobalFree(hDrop); return false; }
    df->pFiles = sizeof(DROPFILES);
    df->fWide = TRUE;
    memcpy((uint8_t *)df + sizeof(DROPFILES), path, (len + 1) * sizeof(wchar_t));
    GlobalUnlock(hDrop);

    if (!OpenClipboard(owner)) { GlobalFree(hDrop); return false; }
    bool ok = false;
    if (EmptyClipboard() && SetClipboardData(CF_HDROP, hDrop)) {
        hDrop = NULL;
        ok = true;
    }
    CloseClipboard();
    if (hDrop) GlobalFree(hDrop);
    return ok;
}

bool ximg_copy_text_to_clipboard(HWND owner, const wchar_t *text) {
    if (!text || !text[0]) return false;
    size_t bytes = (wcslen(text) + 1) * sizeof(wchar_t);
    HGLOBAL hTxt = GlobalAlloc(GMEM_MOVEABLE, bytes);
    if (!hTxt) return false;

    void *dst = GlobalLock(hTxt);
    if (!dst) { GlobalFree(hTxt); return false; }
    memcpy(dst, text, bytes);
    GlobalUnlock(hTxt);

    if (!OpenClipboard(owner)) { GlobalFree(hTxt); return false; }
    bool ok = false;
    if (EmptyClipboard() && SetClipboardData(CF_UNICODETEXT, hTxt)) {
        hTxt = NULL;
        ok = true;
    }
    CloseClipboard();
    if (hTxt) GlobalFree(hTxt);
    return ok;
}
