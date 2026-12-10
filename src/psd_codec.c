#include "psd_codec.h"
#include <limits.h>
#include <math.h>
#include <stdlib.h>
#include <string.h>

/* ==================== Portable 64-bit File I/O & Endian Helpers ==================== */

static int64_t psd_tell(FILE *f) {
#ifdef _WIN32
    return _ftelli64(f);
#else
    return (int64_t)ftello(f);
#endif
}

static bool psd_seek(FILE *f, int64_t off, int origin) {
#ifdef _WIN32
    return _fseeki64(f, off, origin) == 0;
#else
    return fseeko(f, (off_t)off, origin) == 0;
#endif
}

static bool psd_read_exact(FILE *f, void *buf, size_t len) {
    if (len == 0) return true;
    return fread(buf, 1, len, f) == len;
}

static uint16_t be16(const uint8_t *p) {
    return (uint16_t)(((uint16_t)p[0] << 8) | (uint16_t)p[1]);
}

static uint32_t be32(const uint8_t *p) {
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] << 8)  |  (uint32_t)p[3];
}

static uint64_t be64(const uint8_t *p) {
    return ((uint64_t)be32(p) << 32) | (uint64_t)be32(p + 4);
}

static bool read_be16(FILE *f, uint16_t *out) {
    uint8_t b[2];
    if (!psd_read_exact(f, b, 2)) return false;
    *out = be16(b);
    return true;
}

static bool read_be32(FILE *f, uint32_t *out) {
    uint8_t b[4];
    if (!psd_read_exact(f, b, 4)) return false;
    *out = be32(b);
    return true;
}

static bool read_be_len(FILE *f, bool is_psb, uint64_t *out) {
    if (is_psb) {
        uint8_t b[8];
        if (!psd_read_exact(f, b, 8)) return false;
        *out = be64(b);
        return true;
    }
    uint32_t v = 0;
    if (!read_be32(f, &v)) return false;
    *out = (uint64_t)v;
    return true;
}

/* ==================== Minimal Pure-C RFC 1950 / 1951 (zlib / DEFLATE) Inflate ==================== */

typedef struct {
    const uint8_t *src;
    size_t len;
    size_t pos;
    uint32_t bitbuf;
    int bitcnt;
} InfBits;

typedef struct {
    int16_t count[16];
    int16_t symbol[288];
} InfHuff;

static int inf_get_bits(InfBits *b, int n) {
    while (b->bitcnt < n) {
        if (b->pos >= b->len) return -1;
        b->bitbuf |= (uint32_t)b->src[b->pos++] << b->bitcnt;
        b->bitcnt += 8;
    }
    int val = (int)(b->bitbuf & ((1u << n) - 1u));
    b->bitbuf >>= n;
    b->bitcnt -= n;
    return val;
}

static void inf_align_byte(InfBits *b) {
    int drop = b->bitcnt & 7;
    b->bitbuf >>= drop;
    b->bitcnt -= drop;
}

static size_t inf_byte_pos(const InfBits *b) {
    return b->pos - (size_t)(b->bitcnt / 8);
}

static bool inf_build_huff(InfHuff *h, const uint8_t *lens, int n) {
    int16_t offs[16];
    memset(h->count, 0, sizeof(h->count));
    for (int i = 0; i < n; i++) {
        if (lens[i] > 15) return false;
        h->count[lens[i]]++;
    }
    if (h->count[0] == n) return true; /* Empty tree allowed for unused distance table */

    int left = 1;
    for (int len = 1; len <= 15; len++) {
        left <<= 1;
        left -= h->count[len];
        if (left < 0) return false; /* Over-subscribed */
    }

    offs[1] = 0;
    for (int len = 1; len < 15; len++) {
        offs[len + 1] = (int16_t)(offs[len] + h->count[len]);
    }
    for (int i = 0; i < n; i++) {
        if (lens[i] != 0) {
            h->symbol[offs[lens[i]]++] = (int16_t)i;
        }
    }
    return true;
}

static int inf_decode_sym(InfBits *b, const InfHuff *h) {
    int code = 0, first = 0, index = 0;
    for (int len = 1; len <= 15; len++) {
        int bit = inf_get_bits(b, 1);
        if (bit < 0) return -1;
        code |= bit;
        int cnt = h->count[len];
        if (code - cnt < first) {
            return h->symbol[index + (code - first)];
        }
        index += cnt;
        first += cnt;
        first <<= 1;
        code <<= 1;
    }
    return -1;
}

static bool inf_decode_codes(InfBits *b, const InfHuff *litlen, const InfHuff *dist,
                             uint8_t *dst, size_t dst_cap, size_t *dst_pos) {
    static const uint16_t len_base[29] = {
        3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31,
        35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258
    };
    static const uint8_t len_extra[29] = {
        0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2,
        3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0
    };
    static const uint16_t dist_base[30] = {
        1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193,
        257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145,
        8193, 12289, 16385, 24577
    };
    static const uint8_t dist_extra[30] = {
        0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6,
        7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13
    };

    for (;;) {
        int sym = inf_decode_sym(b, litlen);
        if (sym < 0) return false;
        if (sym < 256) {
            if (*dst_pos >= dst_cap) return false;
            dst[(*dst_pos)++] = (uint8_t)sym;
        } else if (sym == 256) {
            return true;
        } else {
            sym -= 257;
            if (sym >= 29) return false;
            int ex = len_extra[sym];
            int eb = ex > 0 ? inf_get_bits(b, ex) : 0;
            if (eb < 0) return false;
            size_t match_len = (size_t)len_base[sym] + (size_t)eb;

            int dsym = inf_decode_sym(b, dist);
            if (dsym < 0 || dsym >= 30) return false;
            int dex = dist_extra[dsym];
            int deb = dex > 0 ? inf_get_bits(b, dex) : 0;
            if (deb < 0) return false;
            size_t match_dist = (size_t)dist_base[dsym] + (size_t)deb;

            if (match_dist == 0 || match_dist > *dst_pos || *dst_pos + match_len > dst_cap) {
                return false;
            }
            for (size_t i = 0; i < match_len; i++) {
                dst[*dst_pos] = dst[*dst_pos - match_dist];
                (*dst_pos)++;
            }
        }
    }
}

static bool zlib_inflate(const uint8_t *src, size_t src_len,
                         uint8_t *dst, size_t dst_cap,
                         size_t *out_written, size_t *out_consumed) {
    if (out_written) *out_written = 0;
    if (out_consumed) *out_consumed = 0;
    if (!src || !dst || src_len < 2) return false;

    uint8_t cmf = src[0];
    uint8_t flg = src[1];
    if ((cmf & 0x0F) != 8) return false;                  /* Must be DEFLATE */
    if (((uint32_t)cmf * 256u + (uint32_t)flg) % 31u != 0) return false;
    size_t hdr_len = 2;
    if (flg & 0x20) {
        if (src_len < 6) return false;
        hdr_len = 6; /* FDICT present */
    }

    InfBits b;
    b.src = src + hdr_len;
    b.len = src_len - hdr_len;
    b.pos = 0;
    b.bitbuf = 0;
    b.bitcnt = 0;

    size_t dst_pos = 0;
    int bfinal = 0;

    while (!bfinal) {
        bfinal = inf_get_bits(&b, 1);
        int btype = inf_get_bits(&b, 2);
        if (bfinal < 0 || btype < 0) return false;

        if (btype == 0) {
            inf_align_byte(&b);
            int len = inf_get_bits(&b, 16);
            int nlen = inf_get_bits(&b, 16);
            if (len < 0 || nlen < 0) return false;
            if (((uint16_t)len ^ (uint16_t)nlen) != 0xFFFFu) return false;
            b.pos = inf_byte_pos(&b);
            b.bitbuf = 0;
            b.bitcnt = 0;
            if (b.pos + (size_t)len > b.len || dst_pos + (size_t)len > dst_cap) return false;
            if (len > 0) {
                memcpy(dst + dst_pos, b.src + b.pos, (size_t)len);
                b.pos += (size_t)len;
                dst_pos += (size_t)len;
            }
        } else if (btype == 1) {
            uint8_t lit_lens[288];
            uint8_t dist_lens[32];
            for (int i = 0; i <= 143; i++) lit_lens[i] = 8;
            for (int i = 144; i <= 255; i++) lit_lens[i] = 9;
            for (int i = 256; i <= 279; i++) lit_lens[i] = 7;
            for (int i = 280; i <= 287; i++) lit_lens[i] = 8;
            for (int i = 0; i < 32; i++) dist_lens[i] = 5;

            InfHuff lh, dh;
            if (!inf_build_huff(&lh, lit_lens, 288) || !inf_build_huff(&dh, dist_lens, 32)) return false;
            if (!inf_decode_codes(&b, &lh, &dh, dst, dst_cap, &dst_pos)) return false;
        } else if (btype == 2) {
            static const uint8_t cl_order[19] = {
                16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15
            };
            int hlit = inf_get_bits(&b, 5);
            int hdist = inf_get_bits(&b, 5);
            int hclen = inf_get_bits(&b, 4);
            if (hlit < 0 || hdist < 0 || hclen < 0) return false;
            hlit += 257;
            hdist += 1;
            hclen += 4;
            if (hlit > 286 || hdist > 30) return false;

            uint8_t cl_lens[19];
            memset(cl_lens, 0, sizeof(cl_lens));
            for (int i = 0; i < hclen; i++) {
                int v = inf_get_bits(&b, 3);
                if (v < 0) return false;
                cl_lens[cl_order[i]] = (uint8_t)v;
            }
            InfHuff clh;
            if (!inf_build_huff(&clh, cl_lens, 19)) return false;

            uint8_t all_lens[286 + 30];
            int total = hlit + hdist;
            int idx = 0;
            while (idx < total) {
                int sym = inf_decode_sym(&b, &clh);
                if (sym < 0) return false;
                if (sym < 16) {
                    all_lens[idx++] = (uint8_t)sym;
                } else {
                    uint8_t rep_val = 0;
                    int rep_cnt = 0;
                    if (sym == 16) {
                        if (idx == 0) return false;
                        int eb = inf_get_bits(&b, 2);
                        if (eb < 0) return false;
                        rep_val = all_lens[idx - 1];
                        rep_cnt = 3 + eb;
                    } else if (sym == 17) {
                        int eb = inf_get_bits(&b, 3);
                        if (eb < 0) return false;
                        rep_val = 0;
                        rep_cnt = 3 + eb;
                    } else if (sym == 18) {
                        int eb = inf_get_bits(&b, 7);
                        if (eb < 0) return false;
                        rep_val = 0;
                        rep_cnt = 11 + eb;
                    } else {
                        return false;
                    }
                    if (idx + rep_cnt > total) return false;
                    while (rep_cnt-- > 0) all_lens[idx++] = rep_val;
                }
            }

            InfHuff lh, dh;
            if (!inf_build_huff(&lh, all_lens, hlit) ||
                !inf_build_huff(&dh, all_lens + hlit, hdist)) {
                return false;
            }
            if (!inf_decode_codes(&b, &lh, &dh, dst, dst_cap, &dst_pos)) return false;
        } else {
            return false;
        }
    }

    inf_align_byte(&b);
    size_t consumed = hdr_len + inf_byte_pos(&b);
    if (consumed + 4 <= src_len) consumed += 4; /* Skip trailing Adler-32 */
    if (out_written) *out_written = dst_pos;
    if (out_consumed) *out_consumed = consumed;
    return true;
}

/* ==================== PSD Header & Constants ==================== */

enum {
    PSD_MODE_BITMAP       = 0,
    PSD_MODE_GRAYSCALE    = 1,
    PSD_MODE_INDEXED      = 2,
    PSD_MODE_RGB          = 3,
    PSD_MODE_CMYK         = 4,
    PSD_MODE_MULTICHANNEL = 7,
    PSD_MODE_DUOTONE      = 8,
    PSD_MODE_LAB          = 9
};

enum {
    PSD_COMP_RAW      = 0,
    PSD_COMP_RLE      = 1,
    PSD_COMP_ZIP      = 2,
    PSD_COMP_ZIP_PRED = 3
};

typedef struct {
    uint16_t version;    /* 1 = PSD, 2 = PSB */
    uint16_t channels;   /* 1..56 */
    int width;
    int height;
    uint16_t depth;      /* 1, 8, 16, 32 */
    uint16_t color_mode;
} PsdHeader;

/* Guard maximum output image size to ~256 megapixels (1 GB BGRA) and avoid 32-bit stride overflow. */
#define PSD_MAX_DIM     300000
#define PSD_MAX_PIXELS  (256ULL * 1024ULL * 1024ULL)

static bool psd_read_header(FILE *f, PsdHeader *hdr) {
    memset(hdr, 0, sizeof(*hdr));
    if (!f) return false;
    if (!psd_seek(f, 0, SEEK_SET)) return false;

    uint8_t buf[26];
    if (!psd_read_exact(f, buf, 26)) return false;
    if (buf[0] != '8' || buf[1] != 'B' || buf[2] != 'P' || buf[3] != 'S') return false;

    uint16_t ver = be16(buf + 4);
    if (ver != 1 && ver != 2) return false;

    uint16_t channels = be16(buf + 12);
    uint32_t h = be32(buf + 14);
    uint32_t w = be32(buf + 18);
    uint16_t depth = be16(buf + 22);
    uint16_t mode = be16(buf + 24);

    if (channels < 1 || channels > 56) return false;
    if (w == 0 || h == 0 || w > PSD_MAX_DIM || h > PSD_MAX_DIM) return false;
    if ((uint64_t)w * (uint64_t)h > PSD_MAX_PIXELS) return false;
    if (depth != 1 && depth != 8 && depth != 16 && depth != 32) return false;
    if (depth == 1 && mode != PSD_MODE_BITMAP) return false;
    if (mode != PSD_MODE_BITMAP && mode != PSD_MODE_GRAYSCALE && mode != PSD_MODE_INDEXED &&
        mode != PSD_MODE_RGB && mode != PSD_MODE_CMYK && mode != PSD_MODE_MULTICHANNEL &&
        mode != PSD_MODE_DUOTONE && mode != PSD_MODE_LAB) {
        return false;
    }

    hdr->version = ver;
    hdr->channels = channels;
    hdr->width = (int)w;
    hdr->height = (int)h;
    hdr->depth = depth;
    hdr->color_mode = mode;
    return true;
}

static size_t psd_row_bytes(int width, uint16_t depth) {
    if (width <= 0) return 0;
    if (depth == 1) return (size_t)((width + 7) / 8);
    return (size_t)width * (size_t)(depth / 8);
}

/* ==================== Color & Sample Conversion Helpers ==================== */

static uint8_t linear_f32_to_srgb8(float fv) {
    if (!(fv > 0.0f)) return 0; /* Handles NaN and <= 0 */
    if (fv >= 1.0f) return 255;
    float s = (fv <= 0.0031308f) ? (fv * 12.92f)
                                 : (1.055f * powf(fv, 1.0f / 2.4f) - 0.055f);
    int v = (int)(s * 255.0f + 0.5f);
    return v < 0 ? 0 : (v > 255 ? 255 : (uint8_t)v);
}

static uint8_t linear_f32_to_u8(float fv) {
    if (!(fv > 0.0f)) return 0;
    if (fv >= 1.0f) return 255;
    int v = (int)(fv * 255.0f + 0.5f);
    return v < 0 ? 0 : (v > 255 ? 255 : (uint8_t)v);
}

static uint8_t sample_to_u8(const uint8_t *row, int x, uint16_t depth, bool is_alpha) {
    if (depth == 8) {
        return row[x];
    }
    if (depth == 16) {
        uint16_t v = be16(row + (size_t)x * 2);
        return (uint8_t)(((uint32_t)v * 255u + 32767u) / 65535u);
    }
    if (depth == 32) {
        uint32_t bits = be32(row + (size_t)x * 4);
        float fv = 0.0f;
        memcpy(&fv, &bits, sizeof(fv));
        return is_alpha ? linear_f32_to_u8(fv) : linear_f32_to_srgb8(fv);
    }
    return 0;
}

static void lab_u8_to_rgb8(uint8_t l_u8, uint8_t a_u8, uint8_t b_u8,
                           uint8_t *out_r, uint8_t *out_g, uint8_t *out_b) {
    double L = (double)l_u8 * (100.0 / 255.0);
    double a = (double)a_u8 - 128.0;
    double b = (double)b_u8 - 128.0;

    double fy = (L + 16.0) / 116.0;
    double fx = a / 500.0 + fy;
    double fz = fy - b / 200.0;

    double xr = (fx > 6.0 / 29.0) ? (fx * fx * fx) : ((fx - 16.0 / 116.0) / 7.787);
    double yr = (L > 8.0)         ? (fy * fy * fy) : (L / 903.3);
    double zr = (fz > 6.0 / 29.0) ? (fz * fz * fz) : ((fz - 16.0 / 116.0) / 7.787);

    /* D50 white point (Photoshop Lab) -> Bradford-adapted linear sRGB */
    double X = xr * 0.96422;
    double Y = yr * 1.00000;
    double Z = zr * 0.82521;

    double rl =  3.1338561 * X - 1.6168667 * Y - 0.4906146 * Z;
    double gl = -0.9787684 * X + 1.9161415 * Y + 0.0334540 * Z;
    double bl =  0.0719453 * X - 0.2289914 * Y + 1.4052427 * Z;

    *out_r = linear_f32_to_srgb8((float)rl);
    *out_g = linear_f32_to_srgb8((float)gl);
    *out_b = linear_f32_to_srgb8((float)bl);
}

/* ==================== PackBits RLE & ZIP Prediction Helpers ==================== */

static void unpack_packbits(const uint8_t *src, size_t src_len, uint8_t *dst, size_t dst_len) {
    size_t sp = 0, dp = 0;
    while (sp < src_len && dp < dst_len) {
        int8_t n = (int8_t)src[sp++];
        if (n >= 0) {
            size_t cnt = (size_t)n + 1;
            if (sp + cnt > src_len) cnt = src_len - sp;
            if (dp + cnt > dst_len) cnt = dst_len - dp;
            memcpy(dst + dp, src + sp, cnt);
            sp += cnt;
            dp += cnt;
        } else if (n != -128) {
            if (sp >= src_len) break;
            uint8_t val = src[sp++];
            size_t cnt = (size_t)(1 - (int)n);
            if (dp + cnt > dst_len) cnt = dst_len - dp;
            memset(dst + dp, val, cnt);
            dp += cnt;
        }
    }
    if (dp < dst_len) {
        memset(dst + dp, 0, dst_len - dp);
    }
}

static void unpredict_scanline(uint8_t *row, int width, uint16_t depth, uint8_t *scratch32) {
    if (width <= 0) return;
    if (depth == 8) {
        for (int x = 1; x < width; x++) {
            row[x] = (uint8_t)(row[x] + row[x - 1]);
        }
    } else if (depth == 16) {
        uint16_t prev = be16(row);
        for (int x = 1; x < width; x++) {
            uint16_t cur = be16(row + (size_t)x * 2);
            prev = (uint16_t)(prev + cur);
            row[x * 2]     = (uint8_t)(prev >> 8);
            row[x * 2 + 1] = (uint8_t)(prev & 0xFF);
        }
    } else if (depth == 32 && scratch32) {
        size_t rb = (size_t)width * 4;
        for (size_t i = 1; i < rb; i++) {
            row[i] = (uint8_t)(row[i] + row[i - 1]);
        }
        /* Re-interleave 4 MSB-to-LSB byte planes back to big-endian IEEE 754 floats */
        const uint8_t *p0 = row;
        const uint8_t *p1 = row + (size_t)width;
        const uint8_t *p2 = row + (size_t)width * 2;
        const uint8_t *p3 = row + (size_t)width * 3;
        for (int x = 0; x < width; x++) {
            scratch32[x * 4 + 0] = p0[x];
            scratch32[x * 4 + 1] = p1[x];
            scratch32[x * 4 + 2] = p2[x];
            scratch32[x * 4 + 3] = p3[x];
        }
        memcpy(row, scratch32, rb);
    }
}

/* ==================== Image Resources Section (Section 3) Parser ==================== */

typedef struct {
    bool has_version_info;
    bool has_real_merged_data;
    int transparent_index; /* -1 if none */
    int64_t thumb_jpeg_off;
    size_t thumb_jpeg_len;
    int thumb_w;
    int thumb_h;
    bool thumb_bgr_swap;
} PsdResources;

static bool psd_parse_resources(FILE *f, int64_t sec_end, PsdResources *res) {
    memset(res, 0, sizeof(*res));
    res->has_real_merged_data = true; /* Default true when resource 1057 is absent */
    res->transparent_index = -1;

    while (psd_tell(f) + 12 <= sec_end) {
        uint8_t sig[4];
        if (!psd_read_exact(f, sig, 4)) break;
        if (memcmp(sig, "8BIM", 4) != 0 && memcmp(sig, "MeSa", 4) != 0 &&
            memcmp(sig, "AgHg", 4) != 0 && memcmp(sig, "DCSR", 4) != 0 &&
            memcmp(sig, "PHUT", 4) != 0) {
            break;
        }
        uint16_t res_id = 0;
        if (!read_be16(f, &res_id)) break;

        uint8_t name_len = 0;
        if (!psd_read_exact(f, &name_len, 1)) break;
        /* Pascal string is padded to even total length including length byte */
        int64_t name_skip = (int64_t)name_len + (((name_len + 1) & 1) ? 1 : 0);
        if (!psd_seek(f, name_skip, SEEK_CUR)) break;

        uint32_t data_len = 0;
        if (!read_be32(f, &data_len)) break;
        int64_t data_pos = psd_tell(f);
        int64_t padded_len = (int64_t)data_len + (data_len & 1u);
        if (data_pos < 0 || data_pos + (int64_t)data_len > sec_end) break;

        if (res_id == 1057 && data_len >= 5) {
            uint8_t vbuf[5];
            if (psd_read_exact(f, vbuf, 5)) {
                res->has_version_info = true;
                res->has_real_merged_data = (vbuf[4] != 0);
            }
        } else if (res_id == 1047 && data_len >= 2) {
            uint16_t tidx = 0;
            if (read_be16(f, &tidx)) {
                res->transparent_index = (int)tidx;
            }
        } else if ((res_id == 1036 || res_id == 1033) && data_len > 28) {
            /* Prefer resource 1036 (RGB) over legacy 1033 (BGR) */
            if (res_id == 1036 || res->thumb_jpeg_len == 0) {
                uint8_t thdr[28];
                if (psd_read_exact(f, thdr, 28)) {
                    uint32_t fmt = be32(thdr + 0);
                    uint32_t tw = be32(thdr + 4);
                    uint32_t th = be32(thdr + 8);
                    uint8_t soi[2];
                    if (fmt == 1 && tw > 0 && th > 0 &&
                        psd_read_exact(f, soi, 2) && soi[0] == 0xFF && soi[1] == 0xD8) {
                        res->thumb_jpeg_off = data_pos + 28;
                        res->thumb_jpeg_len = (size_t)(data_len - 28);
                        res->thumb_w = (int)tw;
                        res->thumb_h = (int)th;
                        res->thumb_bgr_swap = (res_id == 1033);
                    }
                }
            }
        }

        int64_t next_pos = data_pos + padded_len;
        if (next_pos > sec_end) next_pos = sec_end;
        if (!psd_seek(f, next_pos, SEEK_SET)) break;
    }

    return psd_seek(f, sec_end, SEEK_SET);
}

/* ==================== Composite Image Data (Section 5) Decoder ==================== */

static void apply_composite_row(uint8_t *pixels, int w, int y, int ch,
                                const uint8_t *row, const PsdHeader *hdr,
                                const uint8_t *palette, bool has_palette,
                                int transparent_index, bool has_merged_alpha,
                                int r_off, int g_off, int b_off, int a_off) {
    uint8_t *dst = pixels + (size_t)y * (size_t)w * 4;
    uint16_t mode = hdr->color_mode;
    uint16_t depth = hdr->depth;

    if (mode == PSD_MODE_BITMAP) {
        if (ch != 0) return;
        for (int x = 0; x < w; x++) {
            uint8_t bit = (uint8_t)((row[x >> 3] >> (7 - (x & 7))) & 1u);
            uint8_t v = bit ? 0 : 255;
            uint8_t *p = dst + (size_t)x * 4;
            p[r_off] = v; p[g_off] = v; p[b_off] = v; p[a_off] = 255;
        }
    } else if (mode == PSD_MODE_GRAYSCALE || mode == PSD_MODE_DUOTONE) {
        if (ch == 0) {
            for (int x = 0; x < w; x++) {
                uint8_t v = sample_to_u8(row, x, depth, false);
                uint8_t *p = dst + (size_t)x * 4;
                p[r_off] = v; p[g_off] = v; p[b_off] = v; p[a_off] = 255;
            }
        } else if (ch == 1 && has_merged_alpha) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)a_off] = sample_to_u8(row, x, depth, true);
            }
        }
    } else if (mode == PSD_MODE_INDEXED) {
        if (ch == 0) {
            for (int x = 0; x < w; x++) {
                uint8_t idx = row[x];
                uint8_t *p = dst + (size_t)x * 4;
                if (has_palette) {
                    p[r_off] = palette[idx];
                    p[g_off] = palette[256 + idx];
                    p[b_off] = palette[512 + idx];
                } else {
                    p[r_off] = idx; p[g_off] = idx; p[b_off] = idx;
                }
                p[a_off] = (transparent_index >= 0 && (int)idx == transparent_index) ? 0 : 255;
            }
        } else if (ch == 1 && has_merged_alpha) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)a_off] = sample_to_u8(row, x, depth, true);
            }
        }
    } else if (mode == PSD_MODE_RGB) {
        if (ch == 0) {
            for (int x = 0; x < w; x++) {
                uint8_t *p = dst + (size_t)x * 4;
                p[r_off] = sample_to_u8(row, x, depth, false);
                p[a_off] = 255;
            }
        } else if (ch == 1) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)g_off] = sample_to_u8(row, x, depth, false);
            }
        } else if (ch == 2) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)b_off] = sample_to_u8(row, x, depth, false);
            }
        } else if (ch == 3 && has_merged_alpha) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)a_off] = sample_to_u8(row, x, depth, true);
            }
        }
    } else if (mode == PSD_MODE_CMYK) {
        /* PSD CMYK is stored inverted: 255 = 0% ink, 0 = 100% ink */
        if (ch == 0) {
            for (int x = 0; x < w; x++) {
                uint8_t *p = dst + (size_t)x * 4;
                p[r_off] = sample_to_u8(row, x, depth, false);
                p[a_off] = 255;
            }
        } else if (ch == 1) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)g_off] = sample_to_u8(row, x, depth, false);
            }
        } else if (ch == 2) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)b_off] = sample_to_u8(row, x, depth, false);
            }
        } else if (ch == 3) {
            for (int x = 0; x < w; x++) {
                uint8_t k = sample_to_u8(row, x, depth, false);
                uint8_t *p = dst + (size_t)x * 4;
                p[r_off] = (uint8_t)(((uint32_t)p[r_off] * (uint32_t)k + 127u) / 255u);
                p[g_off] = (uint8_t)(((uint32_t)p[g_off] * (uint32_t)k + 127u) / 255u);
                p[b_off] = (uint8_t)(((uint32_t)p[b_off] * (uint32_t)k + 127u) / 255u);
            }
        } else if (ch == 4 && has_merged_alpha) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)a_off] = sample_to_u8(row, x, depth, true);
            }
        }
    } else if (mode == PSD_MODE_LAB) {
        if (ch == 0) {
            for (int x = 0; x < w; x++) {
                uint8_t *p = dst + (size_t)x * 4;
                p[r_off] = sample_to_u8(row, x, depth, true); /* L is linear 0..255 */
                p[a_off] = 255;
            }
        } else if (ch == 1) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)g_off] = sample_to_u8(row, x, depth, true);
            }
        } else if (ch == 2) {
            for (int x = 0; x < w; x++) {
                uint8_t *p = dst + (size_t)x * 4;
                uint8_t lv = p[r_off];
                uint8_t av = p[g_off];
                uint8_t bv = sample_to_u8(row, x, depth, true);
                uint8_t rr, gg, bb;
                lab_u8_to_rgb8(lv, av, bv, &rr, &gg, &bb);
                p[r_off] = rr; p[g_off] = gg; p[b_off] = bb;
            }
        } else if (ch == 3 && has_merged_alpha) {
            for (int x = 0; x < w; x++) {
                dst[(size_t)x * 4 + (size_t)a_off] = sample_to_u8(row, x, depth, true);
            }
        }
    } else if (mode == PSD_MODE_MULTICHANNEL) {
        if (hdr->channels < 3) {
            if (ch == 0) {
                for (int x = 0; x < w; x++) {
                    uint8_t v = sample_to_u8(row, x, depth, false);
                    uint8_t *p = dst + (size_t)x * 4;
                    p[r_off] = v; p[g_off] = v; p[b_off] = v; p[a_off] = 255;
                }
            }
        } else {
            if (ch == 0) {
                for (int x = 0; x < w; x++) {
                    uint8_t *p = dst + (size_t)x * 4;
                    p[r_off] = sample_to_u8(row, x, depth, false);
                    p[a_off] = 255;
                }
            } else if (ch == 1) {
                for (int x = 0; x < w; x++) {
                    dst[(size_t)x * 4 + (size_t)g_off] = sample_to_u8(row, x, depth, false);
                }
            } else if (ch == 2) {
                for (int x = 0; x < w; x++) {
                    dst[(size_t)x * 4 + (size_t)b_off] = sample_to_u8(row, x, depth, false);
                }
            }
        }
    }
}

static int psd_needed_channels(const PsdHeader *hdr, bool has_merged_alpha) {
    int base = 1;
    switch (hdr->color_mode) {
        case PSD_MODE_BITMAP:       base = 1; break;
        case PSD_MODE_GRAYSCALE:
        case PSD_MODE_DUOTONE:
        case PSD_MODE_INDEXED:      base = 1; break;
        case PSD_MODE_RGB:
        case PSD_MODE_LAB:          base = 3; break;
        case PSD_MODE_CMYK:         base = 4; break;
        case PSD_MODE_MULTICHANNEL: base = hdr->channels >= 3 ? 3 : 1; break;
        default:                    base = 1; break;
    }
    int need = base + ((has_merged_alpha && hdr->color_mode != PSD_MODE_BITMAP &&
                        hdr->color_mode != PSD_MODE_MULTICHANNEL) ? 1 : 0);
    if (need > (int)hdr->channels) need = (int)hdr->channels;
    return need;
}

static bool psd_decode_composite(FILE *f, const PsdHeader *hdr,
                                 const uint8_t *palette, bool has_palette,
                                 int transparent_index, bool has_merged_alpha,
                                 bool output_bgra, uint8_t **out_pixels) {
    *out_pixels = NULL;
    uint16_t comp = 0;
    if (!read_be16(f, &comp)) return false;
    if (comp > PSD_COMP_ZIP_PRED) return false;

    int w = hdr->width;
    int h = hdr->height;
    size_t rb = psd_row_bytes(w, hdr->depth);
    if (rb == 0) return false;

    uint8_t *pixels = (uint8_t *)calloc((size_t)w * (size_t)h, 4);
    if (!pixels) return false;

    int r_off = output_bgra ? 2 : 0;
    int g_off = 1;
    int b_off = output_bgra ? 0 : 2;
    int a_off = 3;
    int need_ch = psd_needed_channels(hdr, has_merged_alpha);

    if (comp == PSD_COMP_RAW) {
        uint8_t *row = (uint8_t *)malloc(rb);
        if (!row) { free(pixels); return false; }
        bool ok = true;
        for (int ch = 0; ch < need_ch && ok; ch++) {
            for (int y = 0; y < h; y++) {
                if (!psd_read_exact(f, row, rb)) { ok = false; break; }
                apply_composite_row(pixels, w, y, ch, row, hdr, palette, has_palette,
                                    transparent_index, has_merged_alpha, r_off, g_off, b_off, a_off);
            }
        }
        free(row);
        if (!ok) { free(pixels); return false; }
        *out_pixels = pixels;
        return true;
    }

    if (comp == PSD_COMP_RLE) {
        bool is_psb = (hdr->version == 2);
        uint64_t total_rows = (uint64_t)hdr->channels * (uint64_t)h;
        if (total_rows > 64ULL * 1024ULL * 1024ULL) { free(pixels); return false; }

        uint32_t *row_lens = (uint32_t *)malloc((size_t)total_rows * sizeof(uint32_t));
        uint8_t *row = (uint8_t *)malloc(rb);
        if (!row_lens || !row) {
            free(row_lens); free(row); free(pixels);
            return false;
        }

        bool ok = true;
        uint32_t max_packed = 0;
        for (uint64_t i = 0; i < total_rows; i++) {
            if (is_psb) {
                uint32_t rl = 0;
                if (!read_be32(f, &rl)) { ok = false; break; }
                row_lens[i] = rl;
            } else {
                uint16_t rl = 0;
                if (!read_be16(f, &rl)) { ok = false; break; }
                row_lens[i] = (uint32_t)rl;
            }
            if (i < (uint64_t)need_ch * (uint64_t)h && row_lens[i] > max_packed) {
                max_packed = row_lens[i];
            }
        }

        uint8_t *packed = (ok && max_packed > 0) ? (uint8_t *)malloc(max_packed) : NULL;
        if (ok && max_packed > 0 && !packed) ok = false;

        for (int ch = 0; ch < need_ch && ok; ch++) {
            for (int y = 0; y < h; y++) {
                uint32_t plen = row_lens[(uint64_t)ch * (uint64_t)h + (uint64_t)y];
                if (plen > 0) {
                    if (!psd_read_exact(f, packed, plen)) { ok = false; break; }
                    unpack_packbits(packed, plen, row, rb);
                } else {
                    memset(row, 0, rb);
                }
                apply_composite_row(pixels, w, y, ch, row, hdr, palette, has_palette,
                                    transparent_index, has_merged_alpha, r_off, g_off, b_off, a_off);
            }
        }

        free(packed);
        free(row);
        free(row_lens);
        if (!ok) { free(pixels); return false; }
        *out_pixels = pixels;
        return true;
    }

    /* ZIP (2) or ZIP with prediction (3) */
    int64_t cur_pos = psd_tell(f);
    if (!psd_seek(f, 0, SEEK_END)) { free(pixels); return false; }
    int64_t file_end = psd_tell(f);
    if (file_end <= cur_pos || !psd_seek(f, cur_pos, SEEK_SET)) { free(pixels); return false; }

    uint64_t comp_sz64 = (uint64_t)(file_end - cur_pos);
    if (comp_sz64 > 512ULL * 1024ULL * 1024ULL) { free(pixels); return false; }
    size_t comp_sz = (size_t)comp_sz64;

    uint64_t plane_bytes64 = (uint64_t)h * (uint64_t)rb;
    uint64_t total_raw64 = plane_bytes64 * (uint64_t)hdr->channels;
    if (total_raw64 == 0 || total_raw64 > 1024ULL * 1024ULL * 1024ULL) { free(pixels); return false; }

    uint8_t *comp_buf = (uint8_t *)malloc(comp_sz);
    uint8_t *raw_buf = (uint8_t *)malloc((size_t)total_raw64);
    uint8_t *scratch32 = (comp == PSD_COMP_ZIP_PRED && hdr->depth == 32) ? (uint8_t *)malloc(rb) : NULL;
    if (!comp_buf || !raw_buf || (comp == PSD_COMP_ZIP_PRED && hdr->depth == 32 && !scratch32)) {
        free(comp_buf); free(raw_buf); free(scratch32); free(pixels);
        return false;
    }

    bool ok = psd_read_exact(f, comp_buf, comp_sz);
    if (ok) {
        size_t written = 0, consumed = 0;
        ok = zlib_inflate(comp_buf, comp_sz, raw_buf, (size_t)total_raw64, &written, &consumed);
        /* Also handle per-channel separate zlib streams if writer split them */
        if (ok && written == (size_t)plane_bytes64 && need_ch > 1 && consumed < comp_sz) {
            size_t off_in = consumed;
            for (int ch = 1; ch < need_ch && ok; ch++) {
                size_t ch_w = 0, ch_c = 0;
                ok = zlib_inflate(comp_buf + off_in, comp_sz - off_in,
                                  raw_buf + (size_t)ch * (size_t)plane_bytes64,
                                  (size_t)plane_bytes64, &ch_w, &ch_c) &&
                     ch_w == (size_t)plane_bytes64;
                off_in += ch_c;
            }
        } else if (ok && written < (size_t)need_ch * (size_t)plane_bytes64) {
            ok = false;
        }
    }

    if (ok) {
        for (int ch = 0; ch < need_ch; ch++) {
            uint8_t *plane = raw_buf + (size_t)ch * (size_t)plane_bytes64;
            for (int y = 0; y < h; y++) {
                uint8_t *row = plane + (size_t)y * rb;
                if (comp == PSD_COMP_ZIP_PRED) {
                    unpredict_scanline(row, w, hdr->depth, scratch32);
                }
                apply_composite_row(pixels, w, y, ch, row, hdr, palette, has_palette,
                                    transparent_index, has_merged_alpha, r_off, g_off, b_off, a_off);
            }
        }
    }

    free(scratch32);
    free(raw_buf);
    free(comp_buf);
    if (!ok) { free(pixels); return false; }
    *out_pixels = pixels;
    return true;
}

/* ==================== Layer Compositing Fallback (Maximize Compatibility OFF) ==================== */

typedef struct {
    int16_t id;
    uint64_t data_len;
} PsdLayerChan;

typedef struct {
    int32_t top, left, bottom, right;
    uint16_t num_chans;
    PsdLayerChan *chans;
    uint8_t opacity;
    uint8_t flags;
    int divider_type; /* 0=normal, 1=open folder, 2=closed folder, 3=bounding section divider */
    bool visible;
} PsdLayerRec;

static bool decode_single_layer_channel(FILE *f, uint64_t chan_len, int lw, int lh,
                                        uint16_t depth, bool is_psb, uint8_t *out_u8, bool is_alpha) {
    if (chan_len < 2 || lw <= 0 || lh <= 0) return false;
    uint16_t comp = 0;
    if (!read_be16(f, &comp)) return false;
    uint64_t payload_len = chan_len - 2;
    size_t rb = psd_row_bytes(lw, depth);
    if (rb == 0) return false;

    if (comp == PSD_COMP_RAW) {
        if (payload_len < (uint64_t)lh * (uint64_t)rb) return false;
        uint8_t *row = (uint8_t *)malloc(rb);
        if (!row) return false;
        bool ok = true;
        for (int y = 0; y < lh; y++) {
            if (!psd_read_exact(f, row, rb)) { ok = false; break; }
            uint8_t *dst = out_u8 + (size_t)y * (size_t)lw;
            for (int x = 0; x < lw; x++) dst[x] = sample_to_u8(row, x, depth, is_alpha);
        }
        free(row);
        return ok;
    }

    if (comp == PSD_COMP_RLE) {
        size_t tbl_entry = is_psb ? 4 : 2;
        if (payload_len < (uint64_t)lh * (uint64_t)tbl_entry) return false;
        uint32_t *rlens = (uint32_t *)malloc((size_t)lh * sizeof(uint32_t));
        uint8_t *row = (uint8_t *)malloc(rb);
        if (!rlens || !row) { free(rlens); free(row); return false; }

        bool ok = true;
        uint32_t max_p = 0;
        for (int y = 0; y < lh; y++) {
            if (is_psb) {
                uint32_t v = 0;
                if (!read_be32(f, &v)) { ok = false; break; }
                rlens[y] = v;
            } else {
                uint16_t v = 0;
                if (!read_be16(f, &v)) { ok = false; break; }
                rlens[y] = (uint32_t)v;
            }
            if (rlens[y] > max_p) max_p = rlens[y];
        }
        uint8_t *packed = (ok && max_p > 0) ? (uint8_t *)malloc(max_p) : NULL;
        if (ok && max_p > 0 && !packed) ok = false;

        for (int y = 0; y < lh && ok; y++) {
            if (rlens[y] > 0) {
                if (!psd_read_exact(f, packed, rlens[y])) { ok = false; break; }
                unpack_packbits(packed, rlens[y], row, rb);
            } else {
                memset(row, 0, rb);
            }
            uint8_t *dst = out_u8 + (size_t)y * (size_t)lw;
            for (int x = 0; x < lw; x++) dst[x] = sample_to_u8(row, x, depth, is_alpha);
        }

        free(packed);
        free(row);
        free(rlens);
        return ok;
    }

    if (comp == PSD_COMP_ZIP || comp == PSD_COMP_ZIP_PRED) {
        uint64_t raw_sz64 = (uint64_t)lh * (uint64_t)rb;
        if (payload_len > 256ULL * 1024ULL * 1024ULL || raw_sz64 > 256ULL * 1024ULL * 1024ULL) return false;
        uint8_t *cbuf = (uint8_t *)malloc((size_t)payload_len);
        uint8_t *rbuf = (uint8_t *)malloc((size_t)raw_sz64);
        uint8_t *scratch32 = (comp == PSD_COMP_ZIP_PRED && depth == 32) ? (uint8_t *)malloc(rb) : NULL;
        if (!cbuf || !rbuf || (comp == PSD_COMP_ZIP_PRED && depth == 32 && !scratch32)) {
            free(cbuf); free(rbuf); free(scratch32);
            return false;
        }
        size_t written = 0;
        bool ok = psd_read_exact(f, cbuf, (size_t)payload_len) &&
                  zlib_inflate(cbuf, (size_t)payload_len, rbuf, (size_t)raw_sz64, &written, NULL) &&
                  written == (size_t)raw_sz64;
        if (ok) {
            for (int y = 0; y < lh; y++) {
                uint8_t *row = rbuf + (size_t)y * rb;
                if (comp == PSD_COMP_ZIP_PRED) unpredict_scanline(row, lw, depth, scratch32);
                uint8_t *dst = out_u8 + (size_t)y * (size_t)lw;
                for (int x = 0; x < lw; x++) dst[x] = sample_to_u8(row, x, depth, is_alpha);
            }
        }
        free(scratch32);
        free(rbuf);
        free(cbuf);
        return ok;
    }

    return false;
}

static bool psd_find_layer_info_block(FILE *f, int64_t sec4_start, int64_t sec4_end,
                                      bool is_psb, int64_t *out_li_body, int64_t *out_li_end,
                                      bool *out_has_merged_alpha) {
    *out_li_body = 0;
    *out_li_end = 0;
    *out_has_merged_alpha = false;
    if (sec4_end <= sec4_start) return false;
    if (!psd_seek(f, sec4_start, SEEK_SET)) return false;

    uint64_t li_len = 0;
    if (!read_be_len(f, is_psb, &li_len)) return false;
    int64_t li_body = psd_tell(f);
    if (li_len >= 2 && li_len <= (uint64_t)(sec4_end - li_body)) {
        uint16_t raw_cnt = 0;
        if (read_be16(f, &raw_cnt)) {
            int16_t scnt = (int16_t)raw_cnt;
            *out_has_merged_alpha = (scnt < 0);
            *out_li_body = li_body;
            *out_li_end = li_body + (int64_t)li_len;
            return true;
        }
        return false;
    }

    /* For 16-bit and 32-bit PSD/PSB files, Layer Info may be stored in Additional Layer Info (Lr16 / Lr32) */
    if (li_len > (uint64_t)(sec4_end - li_body)) return false;
    if (!psd_seek(f, li_body + (int64_t)li_len, SEEK_SET)) return false;

    /* Skip Global Layer Mask Info (4-byte length + data) */
    uint32_t gmask_len = 0;
    if (psd_tell(f) + 4 > sec4_end || !read_be32(f, &gmask_len)) return false;
    int64_t gmask_pos = psd_tell(f);
    if ((uint64_t)gmask_len > (uint64_t)(sec4_end - gmask_pos)) return false;
    if (!psd_seek(f, gmask_pos + (int64_t)gmask_len, SEEK_SET)) return false;

    /* Scan Additional Layer Info tagged blocks for Lr16 / Lr32 / Layr */
    while (psd_tell(f) + 12 <= sec4_end) {
        uint8_t sig[4], key[4];
        if (!psd_read_exact(f, sig, 4) || !psd_read_exact(f, key, 4)) break;
        if (memcmp(sig, "8BIM", 4) != 0 && memcmp(sig, "8B64", 4) != 0) break;
        bool blk64 = is_psb && (
            memcmp(key, "LMsk", 4) == 0 || memcmp(key, "Lr16", 4) == 0 ||
            memcmp(key, "Lr32", 4) == 0 || memcmp(key, "Layr", 4) == 0 ||
            memcmp(key, "Mt16", 4) == 0 || memcmp(key, "Mt32", 4) == 0 ||
            memcmp(key, "Mtrn", 4) == 0 || memcmp(key, "Alph", 4) == 0 ||
            memcmp(key, "FMsk", 4) == 0 || memcmp(key, "lnk2", 4) == 0 ||
            memcmp(key, "FEid", 4) == 0 || memcmp(key, "FXid", 4) == 0 ||
            memcmp(key, "PxSD", 4) == 0);
        uint64_t blen = 0;
        if (!read_be_len(f, blk64, &blen)) break;
        int64_t bpos = psd_tell(f);
        if (blen > (uint64_t)(sec4_end - bpos)) break;

        if ((memcmp(key, "Lr16", 4) == 0 || memcmp(key, "Lr32", 4) == 0 || memcmp(key, "Layr", 4) == 0) && blen >= 2) {
            uint16_t raw_cnt = 0;
            if (read_be16(f, &raw_cnt)) {
                int16_t scnt = (int16_t)raw_cnt;
                *out_has_merged_alpha = (scnt < 0);
                *out_li_body = bpos;
                *out_li_end = bpos + (int64_t)blen;
                return true;
            }
            break;
        }
        /* Tagged blocks in Section 4 are padded to 4-byte boundary (or 2-byte) */
        int64_t step = (int64_t)((blen + 3ULL) & ~3ULL);
        if (bpos + step > sec4_end) {
            step = (int64_t)((blen + 1ULL) & ~1ULL);
            if (bpos + step > sec4_end) break;
        }
        if (!psd_seek(f, bpos + step, SEEK_SET)) break;
    }
    return false;
}

static bool psd_composite_layers_fallback(FILE *f, int64_t li_body, int64_t li_end,
                                          const PsdHeader *hdr, bool output_bgra,
                                          uint8_t **out_pixels) {
    *out_pixels = NULL;
    if (hdr->color_mode == PSD_MODE_BITMAP || hdr->color_mode == PSD_MODE_INDEXED) return false;
    if (li_body <= 0 || li_end <= li_body + 2) return false;

    bool is_psb = (hdr->version == 2);
    if (!psd_seek(f, li_body, SEEK_SET)) return false;

    uint16_t raw_cnt = 0;
    if (!read_be16(f, &raw_cnt)) return false;
    int16_t signed_cnt = (int16_t)raw_cnt;
    int layer_cnt = signed_cnt < 0 ? -(int)signed_cnt : (int)signed_cnt;
    if (layer_cnt <= 0 || layer_cnt > 4096) return false;

    PsdLayerRec *layers = (PsdLayerRec *)calloc((size_t)layer_cnt, sizeof(PsdLayerRec));
    if (!layers) return false;

    bool ok = true;
    for (int i = 0; i < layer_cnt && ok; i++) {
        uint8_t rbuf[18];
        if (!psd_read_exact(f, rbuf, 18)) { ok = false; break; }
        layers[i].top    = (int32_t)be32(rbuf + 0);
        layers[i].left   = (int32_t)be32(rbuf + 4);
        layers[i].bottom = (int32_t)be32(rbuf + 8);
        layers[i].right  = (int32_t)be32(rbuf + 12);
        layers[i].num_chans = be16(rbuf + 16);
        if (layers[i].num_chans > 64) { ok = false; break; }

        if (layers[i].num_chans > 0) {
            layers[i].chans = (PsdLayerChan *)calloc(layers[i].num_chans, sizeof(PsdLayerChan));
            if (!layers[i].chans) { ok = false; break; }
            for (uint16_t c = 0; c < layers[i].num_chans; c++) {
                uint16_t cid = 0;
                uint64_t clen = 0;
                if (!read_be16(f, &cid) || !read_be_len(f, is_psb, &clen)) { ok = false; break; }
                layers[i].chans[c].id = (int16_t)cid;
                layers[i].chans[c].data_len = clen;
            }
            if (!ok) break;
        }

        uint8_t meta[16];
        if (!psd_read_exact(f, meta, 16)) { ok = false; break; }
        if (memcmp(meta, "8BIM", 4) != 0) { ok = false; break; }
        layers[i].opacity = meta[8];
        layers[i].flags = meta[10];
        layers[i].visible = ((layers[i].flags & 0x02) == 0);

        uint32_t extra_len = be32(meta + 12);
        int64_t extra_start = psd_tell(f);
        int64_t extra_end = extra_start + (int64_t)extra_len;
        if (extra_end > li_end) { ok = false; break; }

        /* Parse extra data briefly to detect section dividers (lsct / lsdk) for hidden folder handling */
        uint32_t mask_len = 0, blend_len = 0;
        if (extra_len >= 8 && read_be32(f, &mask_len) && psd_seek(f, (int64_t)mask_len, SEEK_CUR) &&
            read_be32(f, &blend_len) && psd_seek(f, (int64_t)blend_len, SEEK_CUR)) {
            uint8_t lname_len = 0;
            if (psd_tell(f) < extra_end && psd_read_exact(f, &lname_len, 1)) {
                /* Layer name Pascal string padded to multiple of 4 */
                int64_t pad = ((1 + (int64_t)lname_len + 3) & ~3LL) - 1;
                if (psd_seek(f, pad, SEEK_CUR)) {
                    while (psd_tell(f) + 12 <= extra_end) {
                        uint8_t bsig[4], bkey[4];
                        uint32_t blen = 0;
                        if (!psd_read_exact(f, bsig, 4) || !psd_read_exact(f, bkey, 4)) break;
                        if (memcmp(bsig, "8BIM", 4) != 0 && memcmp(bsig, "8B64", 4) != 0) break;
                        bool is_64_blk = is_psb && (
                            memcmp(bkey, "LMsk", 4) == 0 || memcmp(bkey, "Lr16", 4) == 0 ||
                            memcmp(bkey, "Lr32", 4) == 0 || memcmp(bkey, "Layr", 4) == 0 ||
                            memcmp(bkey, "Mt16", 4) == 0 || memcmp(bkey, "Mt32", 4) == 0 ||
                            memcmp(bkey, "Mtrn", 4) == 0 || memcmp(bkey, "Alph", 4) == 0 ||
                            memcmp(bkey, "FMsk", 4) == 0 || memcmp(bkey, "lnk2", 4) == 0 ||
                            memcmp(bkey, "FEid", 4) == 0 || memcmp(bkey, "FXid", 4) == 0 ||
                            memcmp(bkey, "PxSD", 4) == 0);
                        uint64_t blen64 = 0;
                        if (!read_be_len(f, is_64_blk, &blen64)) break;
                        int64_t bpos = psd_tell(f);
                        if ((memcmp(bkey, "lsct", 4) == 0 || memcmp(bkey, "lsdk", 4) == 0) && blen64 >= 4) {
                            if (read_be32(f, &blen)) layers[i].divider_type = (int)blen;
                        }
                        int64_t bnext = bpos + (int64_t)((blen64 + 1ULL) & ~1ULL);
                        if (bnext > extra_end) break;
                        if (!psd_seek(f, bnext, SEEK_SET)) break;
                    }
                }
            }
        }
        if (!psd_seek(f, extra_end, SEEK_SET)) { ok = false; break; }
    }

    /* Propagate hidden state from folder headers (top) down to child layers */
    if (ok) {
        int hidden_depth = 0;
        for (int i = layer_cnt - 1; i >= 0; i--) {
            if (layers[i].divider_type == 1 || layers[i].divider_type == 2) {
                if (!layers[i].visible || hidden_depth > 0) hidden_depth++;
            } else if (layers[i].divider_type == 3) {
                if (hidden_depth > 0) hidden_depth--;
            } else if (hidden_depth > 0) {
                layers[i].visible = false;
            }
        }
    }

    int doc_w = hdr->width;
    int doc_h = hdr->height;
    uint8_t *canvas = ok ? (uint8_t *)calloc((size_t)doc_w * (size_t)doc_h, 4) : NULL;
    if (!canvas) ok = false;

    int r_off = output_bgra ? 2 : 0;
    int g_off = 1;
    int b_off = output_bgra ? 0 : 2;
    int a_off = 3;
    int rendered_layers = 0;

    for (int i = 0; i < layer_cnt && ok; i++) {
        PsdLayerRec *lr = &layers[i];
        int64_t lw64 = (int64_t)lr->right - (int64_t)lr->left;
        int64_t lh64 = (int64_t)lr->bottom - (int64_t)lr->top;
        bool want = lr->visible && lr->opacity > 0 && lr->divider_type == 0 &&
                    ((lr->flags & 0x10) == 0) &&
                    lw64 > 0 && lh64 > 0 && lw64 <= PSD_MAX_DIM && lh64 <= PSD_MAX_DIM &&
                    (uint64_t)lw64 * (uint64_t)lh64 <= PSD_MAX_PIXELS;

        int lw = want ? (int)lw64 : 0;
        int lh = want ? (int)lh64 : 0;
        uint8_t *ch_buf[5] = { NULL, NULL, NULL, NULL, NULL }; /* 0..3 color, 4 = alpha (-1) */

        for (uint16_t c = 0; c < lr->num_chans; c++) {
            int64_t cstart = psd_tell(f);
            int64_t cend = cstart + (int64_t)lr->chans[c].data_len;
            if (cend > li_end) { ok = false; break; }

            int slot = -1;
            if (want) {
                if (lr->chans[c].id == -1) slot = 4;
                else if (lr->chans[c].id >= 0 && lr->chans[c].id <= 3) slot = lr->chans[c].id;
            }
            if (slot >= 0 && !ch_buf[slot]) {
                ch_buf[slot] = (uint8_t *)malloc((size_t)lw * (size_t)lh);
                if (ch_buf[slot]) {
                    bool is_a = (slot == 4) || (hdr->color_mode == PSD_MODE_LAB);
                    if (!decode_single_layer_channel(f, lr->chans[c].data_len, lw, lh,
                                                     hdr->depth, is_psb, ch_buf[slot], is_a)) {
                        free(ch_buf[slot]);
                        ch_buf[slot] = NULL;
                    }
                }
            }
            if (!psd_seek(f, cend, SEEK_SET)) { ok = false; break; }
        }

        if (ok && want && ch_buf[0]) {
            int y0 = lr->top < 0 ? 0 : lr->top;
            int y1 = lr->bottom > doc_h ? doc_h : lr->bottom;
            int x0 = lr->left < 0 ? 0 : lr->left;
            int x1 = lr->right > doc_w ? doc_w : lr->right;

            for (int dy = y0; dy < y1; dy++) {
                int sy = dy - lr->top;
                size_t srow = (size_t)sy * (size_t)lw;
                uint8_t *drow = canvas + (size_t)dy * (size_t)doc_w * 4;
                for (int dx = x0; dx < x1; dx++) {
                    size_t si = srow + (size_t)(dx - lr->left);
                    uint8_t sr = 0, sg = 0, sb = 0;
                    if (hdr->color_mode == PSD_MODE_RGB || hdr->color_mode == PSD_MODE_MULTICHANNEL) {
                        sr = ch_buf[0][si];
                        sg = ch_buf[1] ? ch_buf[1][si] : sr;
                        sb = ch_buf[2] ? ch_buf[2][si] : sr;
                    } else if (hdr->color_mode == PSD_MODE_CMYK) {
                        uint8_t cv = ch_buf[0][si];
                        uint8_t mv = ch_buf[1] ? ch_buf[1][si] : 255;
                        uint8_t yv = ch_buf[2] ? ch_buf[2][si] : 255;
                        uint8_t kv = ch_buf[3] ? ch_buf[3][si] : 255;
                        sr = (uint8_t)(((uint32_t)cv * kv + 127u) / 255u);
                        sg = (uint8_t)(((uint32_t)mv * kv + 127u) / 255u);
                        sb = (uint8_t)(((uint32_t)yv * kv + 127u) / 255u);
                    } else if (hdr->color_mode == PSD_MODE_LAB) {
                        lab_u8_to_rgb8(ch_buf[0][si],
                                       ch_buf[1] ? ch_buf[1][si] : 128,
                                       ch_buf[2] ? ch_buf[2][si] : 128,
                                       &sr, &sg, &sb);
                    } else {
                        sr = sg = sb = ch_buf[0][si];
                    }

                    uint32_t sa = ch_buf[4] ? (uint32_t)ch_buf[4][si] : 255u;
                    sa = (sa * (uint32_t)lr->opacity + 127u) / 255u;
                    if (sa == 0) continue;

                    uint8_t *dp = drow + (size_t)dx * 4;
                    if (sa == 255u) {
                        dp[r_off] = sr; dp[g_off] = sg; dp[b_off] = sb; dp[a_off] = 255;
                    } else {
                        uint32_t da = dp[a_off];
                        uint32_t inv_sa = 255u - sa;
                        uint32_t out_a = sa + (da * inv_sa + 127u) / 255u;
                        if (out_a > 0) {
                            uint32_t dr_p = (uint32_t)dp[r_off] * da;
                            uint32_t dg_p = (uint32_t)dp[g_off] * da;
                            uint32_t db_p = (uint32_t)dp[b_off] * da;
                            uint32_t nr = (sr * sa * 255u + dr_p * inv_sa + 127u * out_a) / (255u * out_a);
                            uint32_t ng = (sg * sa * 255u + dg_p * inv_sa + 127u * out_a) / (255u * out_a);
                            uint32_t nb = (sb * sa * 255u + db_p * inv_sa + 127u * out_a) / (255u * out_a);
                            dp[r_off] = nr > 255u ? 255 : (uint8_t)nr;
                            dp[g_off] = ng > 255u ? 255 : (uint8_t)ng;
                            dp[b_off] = nb > 255u ? 255 : (uint8_t)nb;
                            dp[a_off] = out_a > 255u ? 255 : (uint8_t)out_a;
                        }
                    }
                }
            }
            rendered_layers++;
        }

        for (int s = 0; s < 5; s++) free(ch_buf[s]);
    }

    for (int i = 0; i < layer_cnt; i++) free(layers[i].chans);
    free(layers);

    if (!ok || rendered_layers == 0) {
        free(canvas);
        return false;
    }

    /* Matte RGB over white where alpha < 255 (matches Photoshop composite display under SRCCOPY) */
    size_t total_px = (size_t)doc_w * (size_t)doc_h;
    for (size_t i = 0; i < total_px; i++) {
        uint8_t *p = canvas + i * 4;
        uint32_t a = p[a_off];
        if (a < 255u) {
            uint32_t inv = 255u - a;
            p[r_off] = (uint8_t)((p[r_off] * a + 255u * inv + 127u) / 255u);
            p[g_off] = (uint8_t)((p[g_off] * a + 255u * inv + 127u) / 255u);
            p[b_off] = (uint8_t)((p[b_off] * a + 255u * inv + 127u) / 255u);
        }
    }

    *out_pixels = canvas;
    return true;
}

/* ==================== Public API ==================== */

bool xpsd_read_dimensions_fp(FILE *f, int *out_w, int *out_h) {
    if (out_w) *out_w = 0;
    if (out_h) *out_h = 0;
    PsdHeader hdr;
    if (!psd_read_header(f, &hdr)) return false;
    if (out_w) *out_w = hdr.width;
    if (out_h) *out_h = hdr.height;
    return true;
}

uint8_t *xpsd_extract_thumb_jpeg_fp(FILE *f, size_t *out_len,
                                    int *out_orig_w, int *out_orig_h,
                                    int *out_thumb_w, int *out_thumb_h,
                                    bool *out_bgr_swap) {
    if (out_len) *out_len = 0;
    if (out_orig_w) *out_orig_w = 0;
    if (out_orig_h) *out_orig_h = 0;
    if (out_thumb_w) *out_thumb_w = 0;
    if (out_thumb_h) *out_thumb_h = 0;
    if (out_bgr_swap) *out_bgr_swap = false;

    PsdHeader hdr;
    if (!psd_read_header(f, &hdr)) return NULL;
    if (out_orig_w) *out_orig_w = hdr.width;
    if (out_orig_h) *out_orig_h = hdr.height;

    if (!psd_seek(f, 0, SEEK_END)) return NULL;
    int64_t file_size = psd_tell(f);
    if (file_size < 38 || !psd_seek(f, 26, SEEK_SET)) return NULL;

    /* Skip Section 2: Color Mode Data */
    uint32_t cm_len = 0;
    if (!read_be32(f, &cm_len)) return NULL;
    int64_t cm_pos = psd_tell(f);
    if ((uint64_t)cm_len > (uint64_t)(file_size - cm_pos)) return NULL;
    if (!psd_seek(f, cm_pos + (int64_t)cm_len, SEEK_SET)) return NULL;

    /* Parse Section 3: Image Resources */
    uint32_t res_len = 0;
    if (!read_be32(f, &res_len) || res_len == 0) return NULL;
    int64_t res_pos = psd_tell(f);
    if ((uint64_t)res_len > (uint64_t)(file_size - res_pos)) return NULL;
    int64_t res_end = res_pos + (int64_t)res_len;

    PsdResources res;
    if (!psd_parse_resources(f, res_end, &res)) return NULL;
    if (res.thumb_jpeg_len < 64 || res.thumb_jpeg_len > 16U * 1024U * 1024U) return NULL;

    if (!psd_seek(f, res.thumb_jpeg_off, SEEK_SET)) return NULL;
    uint8_t *jpeg = (uint8_t *)malloc(res.thumb_jpeg_len);
    if (!jpeg) return NULL;
    if (!psd_read_exact(f, jpeg, res.thumb_jpeg_len)) {
        free(jpeg);
        return NULL;
    }

    if (out_len) *out_len = res.thumb_jpeg_len;
    if (out_thumb_w) *out_thumb_w = res.thumb_w;
    if (out_thumb_h) *out_thumb_h = res.thumb_h;
    if (out_bgr_swap) *out_bgr_swap = res.thumb_bgr_swap;
    return jpeg;
}

bool xpsd_decode_fp(FILE *f, bool output_bgra,
                    int *out_w, int *out_h, uint8_t **out_pixels) {
    if (out_w) *out_w = 0;
    if (out_h) *out_h = 0;
    if (out_pixels) *out_pixels = NULL;
    if (!f || !out_pixels) return false;

    PsdHeader hdr;
    if (!psd_read_header(f, &hdr)) return false;

    if (!psd_seek(f, 0, SEEK_END)) return false;
    int64_t file_size = psd_tell(f);
    if (file_size < 38 || !psd_seek(f, 26, SEEK_SET)) return false;

    /* Section 2: Color Mode Data */
    uint32_t cm_len = 0;
    if (!read_be32(f, &cm_len)) return false;
    int64_t cm_pos = psd_tell(f);
    if ((uint64_t)cm_len > (uint64_t)(file_size - cm_pos)) return false;
    uint8_t palette[768];
    bool has_palette = false;
    if (hdr.color_mode == PSD_MODE_INDEXED && cm_len == 768) {
        if (!psd_read_exact(f, palette, 768)) return false;
        has_palette = true;
    } else if (cm_len > 0) {
        if (!psd_seek(f, cm_pos + (int64_t)cm_len, SEEK_SET)) return false;
    }

    /* Section 3: Image Resources */
    uint32_t res_len = 0;
    if (!read_be32(f, &res_len)) return false;
    int64_t res_pos = psd_tell(f);
    if ((uint64_t)res_len > (uint64_t)(file_size - res_pos)) return false;
    PsdResources res;
    memset(&res, 0, sizeof(res));
    res.has_real_merged_data = true;
    res.transparent_index = -1;
    if (res_len > 0) {
        if (!psd_parse_resources(f, res_pos + (int64_t)res_len, &res)) return false;
    }

    /* Section 4: Layer and Mask Information */
    bool is_psb = (hdr.version == 2);
    uint64_t lm_len = 0;
    if (!read_be_len(f, is_psb, &lm_len)) return false;
    int64_t sec4_start = psd_tell(f);
    if (lm_len > (uint64_t)(file_size - sec4_start)) return false;
    int64_t sec4_end = sec4_start + (int64_t)lm_len;

    bool has_merged_alpha = false;
    int64_t li_body = 0, li_end = 0;
    bool has_li = false;
    if (lm_len > 0) {
        has_li = psd_find_layer_info_block(f, sec4_start, sec4_end, is_psb,
                                           &li_body, &li_end, &has_merged_alpha);
    }

    /* If Photoshop saved with Maximize Compatibility OFF, try compositing layers first */
    uint8_t *pixels = NULL;
    if (!res.has_real_merged_data && has_li) {
        if (psd_composite_layers_fallback(f, li_body, li_end, &hdr, output_bgra, &pixels)) {
            if (out_w) *out_w = hdr.width;
            if (out_h) *out_h = hdr.height;
            *out_pixels = pixels;
            return true;
        }
    }

    /* Normal path: seek past Section 4 directly to Section 5 (Composite Image Data) */
    if (sec4_end < file_size && psd_seek(f, sec4_end, SEEK_SET)) {
        if (psd_decode_composite(f, &hdr, palette, has_palette, res.transparent_index,
                                 has_merged_alpha, output_bgra, &pixels)) {
            if (out_w) *out_w = hdr.width;
            if (out_h) *out_h = hdr.height;
            *out_pixels = pixels;
            return true;
        }
    }

    /* Final fallback: if Section 5 was missing or unsupported, try compositing layers */
    if (has_li && psd_composite_layers_fallback(f, li_body, li_end, &hdr, output_bgra, &pixels)) {
        if (out_w) *out_w = hdr.width;
        if (out_h) *out_h = hdr.height;
        *out_pixels = pixels;
        return true;
    }

    return false;
}
