#include "ximage.h"
#include <wincodec.h>
#include <shlwapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static const wchar_t *g_supported_exts[] = {
    L".bmp", L".dib", L".jpg", L".jpeg", L".jpe", L".jfif",
    L".heic", L".heif", L".webp", L".gif", L".jxl", L".png",
    L".pcx", L".pdf", L".psd", L".eps", L".svg", L".tif", L".tiff",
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

XImage *ximg_clone(const XImage *src) {
    if (!src || !src->bgra) return NULL;
    XImage *dst = ximg_create(src->width, src->height);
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

static bool save_tga_native(const XImage *img, const wchar_t *path) {
    FILE *f = _wfopen(path, L"wb");
    if (!f) return false;
    uint8_t hdr[18] = {0};
    hdr[2] = 2; /* uncompressed truecolor */
    hdr[12] = (uint8_t)(img->width & 0xFF);
    hdr[13] = (uint8_t)((img->width >> 8) & 0xFF);
    hdr[14] = (uint8_t)(img->height & 0xFF);
    hdr[15] = (uint8_t)((img->height >> 8) & 0xFF);
    hdr[16] = 32;
    hdr[17] = 0x28; /* top-left origin + 8-bit alpha */
    fwrite(hdr, 1, 18, f);
    fwrite(img->bgra, 1, (size_t)img->stride * (size_t)img->height, f);
    fclose(f);
    return true;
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

int ximg_get_frame_count(const wchar_t *path) {
    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return 1;
    IWICBitmapDecoder *decoder = NULL;
    UINT count = 1;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        IWICBitmapDecoder_GetFrameCount(decoder, &count);
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);
    return count > 0 ? (int)count : 1;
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

    XImage *img = ximg_create((int)w, (int)h);
    if (img) {
        hr = IWICFormatConverter_CopyPixels(conv, NULL, (UINT)img->stride,
                                            (UINT)(img->stride * img->height), img->bgra);
        if (FAILED(hr)) { ximg_free(img); img = NULL; }
    }
    IWICFormatConverter_Release(conv);
    return img;
}

XImage *ximg_load(const wchar_t *path, int frame_index, bool auto_orient) {
    if (!path || !path[0]) return NULL;
    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && _wcsicmp(ext, L".tga") == 0) return load_tga_native(path);
    if (ext && _wcsicmp(ext, L".pcx") == 0) return load_pcx_native(path);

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
        XMetadata m;
        memset(&m, 0, sizeof(m));
        /* Read orientation directly without recursing into ximg_load */
        FILE *f = _wfopen(path, L"rb");
        if (f) {
            uint8_t hdr[65536];
            size_t rd = fread(hdr, 1, sizeof(hdr), f);
            fclose(f);
            if (rd > 16 && hdr[0] == 0xFF && hdr[1] == 0xD8) {
                /* Quick orientation check via Exif tag 0x0112 */
                for (size_t p = 2; p + 12 < rd; p++) {
                    if (hdr[p] == 'E' && hdr[p+1] == 'x' && hdr[p+2] == 'i' && hdr[p+3] == 'f' && hdr[p+4] == 0 && hdr[p+5] == 0) {
                        const uint8_t *t = hdr + p + 6;
                        size_t tl = rd - (p + 6);
                        if (tl >= 10) {
                            bool le = (t[0] == 'I' && t[1] == 'I');
                            uint32_t ifd = le ? (t[4] | (t[5]<<8) | (t[6]<<16) | (t[7]<<24)) : ((t[4]<<24) | (t[5]<<16) | (t[6]<<8) | t[7]);
                            if (ifd + 2 < tl) {
                                uint16_t cnt = le ? (uint16_t)(t[ifd] | (t[ifd+1]<<8)) : (uint16_t)((t[ifd]<<8) | t[ifd+1]);
                                for (uint16_t i = 0; i < cnt && ifd + 2 + (size_t)(i+1)*12 <= tl; i++) {
                                    const uint8_t *e = t + ifd + 2 + i * 12;
                                    uint16_t tag = le ? (uint16_t)(e[0] | (e[1]<<8)) : (uint16_t)((e[0]<<8) | e[1]);
                                    if (tag == 0x0112) {
                                        int orient = le ? (e[8] | (e[9]<<8)) : ((e[8]<<8) | e[9]);
                                        img = apply_exif_orientation(img, orient);
                                        break;
                                    }
                                }
                            }
                        }
                        break;
                    }
                }
            }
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

static int read_jpeg_exif_orientation(const wchar_t *path) {
    if (!xmeta_is_jpeg(path)) return 1;
    FILE *f = _wfopen(path, L"rb");
    if (!f) return 1;
    uint8_t hdr[65536];
    size_t rd = fread(hdr, 1, sizeof(hdr), f);
    fclose(f);
    if (rd <= 16 || hdr[0] != 0xFF || hdr[1] != 0xD8) return 1;

    for (size_t p = 2; p + 12 < rd; p++) {
        if (hdr[p] == 'E' && hdr[p+1] == 'x' && hdr[p+2] == 'i' && hdr[p+3] == 'f' && hdr[p+4] == 0 && hdr[p+5] == 0) {
            const uint8_t *t = hdr + p + 6;
            size_t tl = rd - (p + 6);
            if (tl >= 10) {
                bool le = (t[0] == 'I' && t[1] == 'I');
                uint32_t ifd = le ? (t[4] | (t[5]<<8) | (t[6]<<16) | (t[7]<<24)) : ((t[4]<<24) | (t[5]<<16) | (t[6]<<8) | t[7]);
                if (ifd + 2 < tl) {
                    uint16_t cnt = le ? (uint16_t)(t[ifd] | (t[ifd+1]<<8)) : (uint16_t)((t[ifd]<<8) | t[ifd+1]);
                    for (uint16_t i = 0; i < cnt && ifd + 2 + (size_t)(i+1)*12 <= tl; i++) {
                        const uint8_t *e = t + ifd + 2 + i * 12;
                        uint16_t tag = le ? (uint16_t)(e[0] | (e[1]<<8)) : (uint16_t)((e[0]<<8) | e[1]);
                        if (tag == 0x0112) {
                            return le ? (e[8] | (e[9]<<8)) : ((e[8]<<8) | e[9]);
                        }
                    }
                }
            }
            break;
        }
    }
    return 1;
}

XImage *ximg_generate_thumbnail(const wchar_t *path, int max_size, int *orig_w, int *orig_h) {
    if (!path || !path[0]) return NULL;
    if (max_size < 16) max_size = 160;

    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && (_wcsicmp(ext, L".tga") == 0 || _wcsicmp(ext, L".pcx") == 0)) {
        XImage *full = ximg_load(path, 0, false);
        if (!full) return NULL;
        if (orig_w) *orig_w = full->width;
        if (orig_h) *orig_h = full->height;
        if (full->width <= max_size && full->height <= max_size) return full;
        double scale = (double)max_size / (double)(full->width > full->height ? full->width : full->height);
        int nw = (int)(full->width * scale); if (nw < 1) nw = 1;
        int nh = (int)(full->height * scale); if (nh < 1) nh = 1;
        XImage *thumb = xedit_resize(full, nw, nh, RESAMPLE_BILINEAR);
        ximg_free(full);
        return thumb;
    }

    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return NULL;

    IWICBitmapDecoder *decoder = NULL;
    XImage *thumb = NULL;
    if (SUCCEEDED(IWICImagingFactory_CreateDecoderFromFilename(
            factory, path, NULL, GENERIC_READ, WICDecodeMetadataCacheOnDemand, &decoder))) {
        IWICBitmapFrameDecode *frame = NULL;
        if (SUCCEEDED(IWICBitmapDecoder_GetFrame(decoder, 0, &frame))) {
            UINT w = 0, h = 0;
            if (SUCCEEDED(IWICBitmapFrameDecode_GetSize(frame, &w, &h)) && w > 0 && h > 0) {
                int orient = g_settings.auto_rotate_exif ? read_jpeg_exif_orientation(path) : 1;
                if (orig_w) *orig_w = (orient == 6 || orient == 8) ? (int)h : (int)w;
                if (orig_h) *orig_h = (orient == 6 || orient == 8) ? (int)w : (int)h;

                /* Fast path: scale directly via WIC without allocating full-res BGRA buffer */
                IWICBitmapSource *src = (IWICBitmapSource *)frame;
                IWICBitmapSource *embedded = NULL;
                if (SUCCEEDED(IWICBitmapFrameDecode_GetThumbnail(frame, &embedded)) && embedded) {
                    UINT tw = 0, th = 0;
                    if (SUCCEEDED(IWICBitmapSource_GetSize(embedded, &tw, &th)) && tw >= 64 && th >= 64) {
                        src = embedded;
                        w = tw;
                        h = th;
                    } else {
                        IWICBitmapSource_Release(embedded);
                        embedded = NULL;
                    }
                }

                UINT dst_w = w, dst_h = h;
                if ((int)w > max_size || (int)h > max_size) {
                    double scale = (double)max_size / (double)(w > h ? w : h);
                    dst_w = (UINT)(w * scale); if (dst_w < 1) dst_w = 1;
                    dst_h = (UINT)(h * scale); if (dst_h < 1) dst_h = 1;
                }

                IWICBitmapScaler *scaler = NULL;
                IWICBitmapSource *scaled_src = src;
                if ((dst_w != w || dst_h != h) &&
                    SUCCEEDED(IWICImagingFactory_CreateBitmapScaler(factory, &scaler))) {
                    if (SUCCEEDED(IWICBitmapScaler_Initialize(scaler, src, dst_w, dst_h, WICBitmapInterpolationModeFant))) {
                        scaled_src = (IWICBitmapSource *)scaler;
                    } else {
                        IWICBitmapScaler_Release(scaler);
                        scaler = NULL;
                    }
                }

                IWICFormatConverter *conv = NULL;
                if (SUCCEEDED(IWICImagingFactory_CreateFormatConverter(factory, &conv))) {
                    if (SUCCEEDED(IWICFormatConverter_Initialize(
                            conv, scaled_src, &GUID_WICPixelFormat32bppBGRA,
                            WICBitmapDitherTypeNone, NULL, 0.0, WICBitmapPaletteTypeCustom))) {
                        thumb = ximg_create((int)dst_w, (int)dst_h);
                        if (thumb) {
                            if (FAILED(IWICFormatConverter_CopyPixels(
                                    conv, NULL, (UINT)thumb->stride,
                                    (UINT)(thumb->stride * thumb->height), thumb->bgra))) {
                                ximg_free(thumb);
                                thumb = NULL;
                            }
                        }
                    }
                    IWICFormatConverter_Release(conv);
                }

                if (scaler) IWICBitmapScaler_Release(scaler);
                if (embedded) IWICBitmapSource_Release(embedded);
                if (thumb && orient > 1) thumb = apply_exif_orientation(thumb, orient);
            }
            IWICBitmapFrameDecode_Release(frame);
        }
        IWICBitmapDecoder_Release(decoder);
    }
    IWICImagingFactory_Release(factory);
    return thumb;
}

static const GUID *ext_to_wic_container(const wchar_t *ext) {
    if (!ext) return &GUID_ContainerFormatPng;
    if (ext[0] == L'.') ext++;
    if (_wcsicmp(ext, L"jpg") == 0 || _wcsicmp(ext, L"jpeg") == 0 || _wcsicmp(ext, L"jpe") == 0)
        return &GUID_ContainerFormatJpeg;
    if (_wcsicmp(ext, L"bmp") == 0 || _wcsicmp(ext, L"dib") == 0)
        return &GUID_ContainerFormatBmp;
    if (_wcsicmp(ext, L"tif") == 0 || _wcsicmp(ext, L"tiff") == 0)
        return &GUID_ContainerFormatTiff;
    if (_wcsicmp(ext, L"gif") == 0)
        return &GUID_ContainerFormatGif;
    return &GUID_ContainerFormatPng;
}

uint8_t *ximg_encode_memory(const XImage *img, const wchar_t *ext, int quality, size_t *out_size) {
    if (out_size) *out_size = 0;
    if (!img || !img->bgra) return NULL;

    IWICImagingFactory *factory = create_wic_factory();
    if (!factory) return NULL;

    IStream *stream = NULL;
    uint8_t *result = NULL;
    if (SUCCEEDED(CreateStreamOnHGlobal(NULL, TRUE, &stream))) {
        const GUID *container = ext_to_wic_container(ext);
        IWICBitmapEncoder *encoder = NULL;
        if (SUCCEEDED(IWICImagingFactory_CreateEncoder(factory, container, NULL, &encoder))) {
            if (SUCCEEDED(IWICBitmapEncoder_Initialize(encoder, stream, WICBitmapEncoderNoCache))) {
                IWICBitmapFrameEncode *frame = NULL;
                IPropertyBag2 *props = NULL;
                if (SUCCEEDED(IWICBitmapEncoder_CreateNewFrame(encoder, &frame, &props))) {
                    if (props && IsEqualGUID(container, &GUID_ContainerFormatJpeg)) {
                        PROPBAG2 opt;
                        memset(&opt, 0, sizeof(opt));
                        opt.pstrName = L"ImageQuality";
                        VARIANT v;
                        VariantInit(&v);
                        v.vt = VT_R4;
                        v.fltVal = (float)(quality < 1 ? 1 : (quality > 100 ? 100 : quality)) / 100.0f;
                        IPropertyBag2_Write(props, 1, &opt, &v);
                    }
                    if (SUCCEEDED(IWICBitmapFrameEncode_Initialize(frame, props))) {
                        IWICBitmapFrameEncode_SetSize(frame, (UINT)img->width, (UINT)img->height);
                        WICPixelFormatGUID pf = GUID_WICPixelFormat32bppBGRA;
                        if (IsEqualGUID(container, &GUID_ContainerFormatJpeg)) {
                            pf = GUID_WICPixelFormat24bppBGR;
                        }
                        IWICBitmapFrameEncode_SetPixelFormat(frame, &pf);

                        if (IsEqualGUID(&pf, &GUID_WICPixelFormat24bppBGR)) {
                            int bgr_stride = ((img->width * 3) + 3) & ~3;
                            uint8_t *bgr = (uint8_t *)calloc((size_t)bgr_stride * (size_t)img->height, 1);
                            if (bgr) {
                                for (int y = 0; y < img->height; y++) {
                                    const uint8_t *src_row = img->bgra + y * img->stride;
                                    uint8_t *dst_row = bgr + y * bgr_stride;
                                    for (int x = 0; x < img->width; x++) {
                                        dst_row[x * 3 + 0] = src_row[x * 4 + 0];
                                        dst_row[x * 3 + 1] = src_row[x * 4 + 1];
                                        dst_row[x * 3 + 2] = src_row[x * 4 + 2];
                                    }
                                }
                                IWICBitmapFrameEncode_WritePixels(frame, (UINT)img->height, (UINT)bgr_stride, (UINT)(bgr_stride * img->height), bgr);
                                free(bgr);
                            }
                        } else {
                            IWICBitmapFrameEncode_WritePixels(frame, (UINT)img->height, (UINT)img->stride, (UINT)(img->stride * img->height), img->bgra);
                        }
                        IWICBitmapFrameEncode_Commit(frame);
                        IWICBitmapEncoder_Commit(encoder);
                    }
                    if (props) IPropertyBag2_Release(props);
                    IWICBitmapFrameEncode_Release(frame);
                }
            }
            IWICBitmapEncoder_Release(encoder);
        }

        HGLOBAL hMem = NULL;
        if (SUCCEEDED(GetHGlobalFromStream(stream, &hMem)) && hMem) {
            STATSTG st;
            if (SUCCEEDED(IStream_Stat(stream, &st, STATFLAG_NONAME)) && st.cbSize.QuadPart > 0) {
                size_t sz = (size_t)st.cbSize.QuadPart;
                void *ptr = GlobalLock(hMem);
                if (ptr) {
                    result = (uint8_t *)malloc(sz);
                    if (result) {
                        memcpy(result, ptr, sz);
                        if (out_size) *out_size = sz;
                    }
                    GlobalUnlock(hMem);
                }
            }
        }
        IStream_Release(stream);
    }

    IWICImagingFactory_Release(factory);
    return result;
}

/* Pure-C multi-page PDF 1.4 writer (embeds each page as DCTDecode JPEG stream) */
bool ximg_save_pdf_pages(XImage **pages, int page_count, const wchar_t *pdf_path, int jpeg_quality) {
    if (!pages || page_count <= 0) return false;
    FILE *f = _wfopen(pdf_path, L"wb");
    if (!f) return false;

    int total_objs = 2 + page_count * 3;
    long *offsets = (long *)calloc((size_t)(total_objs + 1), sizeof(long));
    if (!offsets) { fclose(f); return false; }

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
        if (!jpg) continue;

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
        fwrite(jpg, 1, jpg_sz, f);
        fprintf(f, "\nendstream\nendobj\n");
        free(jpg);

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
    fclose(f);
    return true;
}

bool ximg_save(const XImage *img, const wchar_t *path, int quality) {
    if (!img || !path) return false;
    const wchar_t *ext = PathFindExtensionW(path);
    if (ext && _wcsicmp(ext, L".tga") == 0) return save_tga_native(img, path);
    if (ext && _wcsicmp(ext, L".pdf") == 0) {
        XImage *arr[1] = { (XImage *)img };
        return ximg_save_pdf_pages(arr, 1, path, quality);
    }

    size_t sz = 0;
    uint8_t *bytes = ximg_encode_memory(img, ext, quality, &sz);
    if (!bytes || sz == 0) { free(bytes); return false; }

    FILE *f = _wfopen(path, L"wb");
    if (!f) { free(bytes); return false; }
    bool ok = (fwrite(bytes, 1, sz, f) == sz);
    fclose(f);
    free(bytes);
    return ok;
}

void ximg_draw_to_hdc(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh, bool smooth) {
    if (!hdc || !img || !img->bgra || dw <= 0 || dh <= 0) return;
    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = img->width;
    bmi.bmiHeader.biHeight = -img->height; /* top-down DIB */
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    if (dw == img->width && dh == img->height) {
        SetDIBitsToDevice(hdc, dx, dy, (DWORD)dw, (DWORD)dh, 0, 0, 0, (UINT)img->height,
                          img->bgra, &bmi, DIB_RGB_COLORS);
        return;
    }

    SetStretchBltMode(hdc, smooth ? HALFTONE : COLORONCOLOR);
    if (smooth) SetBrushOrgEx(hdc, 0, 0, NULL);
    StretchDIBits(hdc, dx, dy, dw, dh, 0, 0, img->width, img->height,
                  img->bgra, &bmi, DIB_RGB_COLORS, SRCCOPY);
}
