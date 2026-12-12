#include "ximage.h"
#include <math.h>
#include <stdlib.h>
#include <string.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static inline uint8_t clamp_u8(double v) {
    if (v <= 0.0) return 0;
    if (v >= 255.0) return 255;
    return (uint8_t)(v + 0.5);
}

static inline int clamp_i(int v, int lo, int hi) {
    return v < lo ? lo : (v > hi ? hi : v);
}

/* ==================== Undo / Redo Session ==================== */

void xsession_init(XEditSession *s, XImage *initial, const wchar_t *path) {
    memset(s, 0, sizeof(*s));
    s->current = initial ? ximg_clone(initial) : NULL;
    if (path) wcscpy_s(s->source_path, MAX_PATH, path);
    s->is_dirty = false;
}

void xsession_init_take(XEditSession *s, XImage *initial_owned, const wchar_t *path) {
    memset(s, 0, sizeof(*s));
    s->current = initial_owned;
    if (path) wcscpy_s(s->source_path, MAX_PATH, path);
    s->is_dirty = false;
}

void xsession_mark_saved(XEditSession *s) {
    s->saved_depth = s->undo_count;
    s->saved_copy = false;
    s->is_dirty = false;
}

int xbrowser_reorder(int *indices, bool *selected, int count, int active, int from, int to) {
    if (from < 0 || to < 0 || from >= count || to >= count || from == to) return active;
    int item = indices[from], step = from < to ? 1 : -1;
    bool flag = selected[from];
    for (int i = from; i != to; i += step) {
        indices[i] = indices[i + step];
        selected[i] = selected[i + step];
    }
    indices[to] = item;
    selected[to] = flag;
    if (active == from) return to;
    if ((active > from && active <= to) || (active < from && active >= to)) return active - step;
    return active;
}

void xsession_commit(XEditSession *s, XImage *new_img) {
    if (!s || !new_img) return;
    if (s->saved_depth > s->undo_count) s->saved_depth = -1;
    if (s->current) {
        if (s->undo_count >= XIMAGE_MAX_HISTORY) {
            ximg_free(s->undo_stack[0]);
            memmove(&s->undo_stack[0], &s->undo_stack[1], sizeof(XImage *) * (XIMAGE_MAX_HISTORY - 1));
            s->undo_count--;
            if (s->saved_depth >= 0) s->saved_depth--;
        }
        s->undo_stack[s->undo_count++] = s->current;
    }
    for (int i = 0; i < s->redo_count; i++) ximg_free(s->redo_stack[i]);
    s->redo_count = 0;
    s->current = new_img;
    s->is_dirty = true;
}

bool xsession_undo(XEditSession *s) {
    if (!s || s->undo_count <= 0) return false;
    if (s->redo_count < XIMAGE_MAX_HISTORY) s->redo_stack[s->redo_count++] = s->current;
    else ximg_free(s->current);
    s->current = s->undo_stack[--s->undo_count];
    s->is_dirty = (s->undo_count != s->saved_depth);
    return true;
}

bool xsession_redo(XEditSession *s) {
    if (!s || s->redo_count <= 0) return false;
    if (s->undo_count < XIMAGE_MAX_HISTORY) s->undo_stack[s->undo_count++] = s->current;
    else ximg_free(s->current);
    s->current = s->redo_stack[--s->redo_count];
    s->is_dirty = (s->undo_count != s->saved_depth);
    return true;
}

void xsession_free(XEditSession *s) {
    if (!s) return;
    ximg_free(s->current);
    for (int i = 0; i < s->undo_count; i++) ximg_free(s->undo_stack[i]);
    for (int i = 0; i < s->redo_count; i++) ximg_free(s->redo_stack[i]);
    memset(s, 0, sizeof(*s));
}

/* ==================== 11 Resampling Algorithms ==================== */

const wchar_t *xedit_resample_name(XResampleAlg alg) {
    static const wchar_t *names[RESAMPLE_COUNT] = {
        L"Lanczos3 (Sharpest)",
        L"Lanczos2",
        L"Mitchell-Netravali",
        L"Catmull-Rom",
        L"Bicubic",
        L"B-Spline (Smooth)",
        L"Bilinear (Triangle)",
        L"Hermite",
        L"Bell (Quadratic)",
        L"Box (Area)",
        L"Nearest Neighbor"
    };
    if ((int)alg < 0 || alg >= RESAMPLE_COUNT) return names[0];
    return names[alg];
}

static double sinc(double x) {
    if (fabs(x) < 1e-9) return 1.0;
    double px = M_PI * x;
    return sin(px) / px;
}

static double cubic_bc(double x, double B, double C) {
    x = fabs(x);
    if (x < 1.0) {
        return ((12.0 - 9.0*B - 6.0*C)*x*x*x + (-18.0 + 12.0*B + 6.0*C)*x*x + (6.0 - 2.0*B)) / 6.0;
    } else if (x < 2.0) {
        return ((-B - 6.0*C)*x*x*x + (6.0*B + 30.0*C)*x*x + (-12.0*B - 48.0*C)*x + (8.0*B + 24.0*C)) / 6.0;
    }
    return 0.0;
}

static double filter_support(XResampleAlg alg) {
    switch (alg) {
        case RESAMPLE_LANCZOS3:   return 3.0;
        case RESAMPLE_LANCZOS2:   return 2.0;
        case RESAMPLE_MITCHELL:   return 2.0;
        case RESAMPLE_CATMULLROM: return 2.0;
        case RESAMPLE_BICUBIC:    return 2.0;
        case RESAMPLE_SPLINE:     return 2.0;
        case RESAMPLE_BELL:       return 1.5;
        case RESAMPLE_BILINEAR:   return 1.0;
        case RESAMPLE_HERMITE:    return 1.0;
        case RESAMPLE_BOX:        return 0.5;
        default:                  return 0.5;
    }
}

static double filter_eval(XResampleAlg alg, double x) {
    x = fabs(x);
    switch (alg) {
        case RESAMPLE_LANCZOS3:
            return x < 3.0 ? sinc(x) * sinc(x / 3.0) : 0.0;
        case RESAMPLE_LANCZOS2:
            return x < 2.0 ? sinc(x) * sinc(x / 2.0) : 0.0;
        case RESAMPLE_MITCHELL:
            return cubic_bc(x, 1.0 / 3.0, 1.0 / 3.0);
        case RESAMPLE_CATMULLROM:
            return cubic_bc(x, 0.0, 0.5);
        case RESAMPLE_BICUBIC:
            return cubic_bc(x, 0.0, 0.75);
        case RESAMPLE_SPLINE:
            return cubic_bc(x, 1.0, 0.0);
        case RESAMPLE_BILINEAR:
            return x < 1.0 ? (1.0 - x) : 0.0;
        case RESAMPLE_HERMITE:
            return x < 1.0 ? (2.0*x*x*x - 3.0*x*x + 1.0) : 0.0;
        case RESAMPLE_BELL:
            if (x < 0.5) return 0.75 - x * x;
            if (x < 1.5) { double t = x - 1.5; return 0.5 * t * t; }
            return 0.0;
        case RESAMPLE_BOX:
            return x <= 0.5 ? 1.0 : 0.0;
        default:
            return x <= 0.5 ? 1.0 : 0.0;
    }
}

XImage *xedit_resize(const XImage *src, int dst_w, int dst_h, XResampleAlg alg) {
    if (!src || dst_w <= 0 || dst_h <= 0) return NULL;
    if (src->width == dst_w && src->height == dst_h) return ximg_clone(src);

    if (alg == RESAMPLE_NEAREST) {
        XImage *dst = ximg_create(dst_w, dst_h);
        if (!dst) return NULL;
        for (int y = 0; y < dst_h; y++) {
            int sy = clamp_i((int)((y + 0.5) * src->height / dst_h), 0, src->height - 1);
            const uint8_t *srow = src->bgra + sy * src->stride;
            uint8_t *drow = dst->bgra + y * dst->stride;
            for (int x = 0; x < dst_w; x++) {
                int sx = clamp_i((int)((x + 0.5) * src->width / dst_w), 0, src->width - 1);
                memcpy(drow + x * 4, srow + sx * 4, 4);
            }
        }
        return dst;
    }

    /* Separable 2-pass resampling: horizontal -> temp, vertical -> dst */
    XImage *tmp = ximg_create(dst_w, src->height);
    XImage *dst = ximg_create(dst_w, dst_h);
    if (!tmp || !dst) { ximg_free(tmp); ximg_free(dst); return NULL; }

    double support = filter_support(alg);

    /* Pass 1: Horizontal */
    double sx_ratio = (double)src->width / dst_w;
    double scale_x = sx_ratio > 1.0 ? sx_ratio : 1.0;
    double rad_x = support * scale_x;

    for (int x = 0; x < dst_w; x++) {
        double center = (x + 0.5) * sx_ratio - 0.5;
        int left = (int)floor(center - rad_x);
        int right = (int)ceil(center + rad_x);
        int taps = right - left + 1;
        double *weights = (double *)malloc(sizeof(double) * (size_t)taps);
        double wsum = 0.0;
        for (int k = 0; k < taps; k++) {
            double w = filter_eval(alg, (center - (left + k)) / scale_x);
            weights[k] = w;
            wsum += w;
        }
        if (fabs(wsum) < 1e-9) wsum = 1.0;

        for (int y = 0; y < src->height; y++) {
            const uint8_t *srow = src->bgra + y * src->stride;
            double b = 0, g = 0, r = 0, a = 0;
            for (int k = 0; k < taps; k++) {
                int sx = clamp_i(left + k, 0, src->width - 1);
                double w = weights[k];
                const uint8_t *p = srow + sx * 4;
                b += p[0] * w; g += p[1] * w; r += p[2] * w; a += p[3] * w;
            }
            uint8_t *dp = tmp->bgra + y * tmp->stride + x * 4;
            dp[0] = clamp_u8(b / wsum);
            dp[1] = clamp_u8(g / wsum);
            dp[2] = clamp_u8(r / wsum);
            dp[3] = clamp_u8(a / wsum);
        }
        free(weights);
    }

    /* Pass 2: Vertical */
    double sy_ratio = (double)src->height / dst_h;
    double scale_y = sy_ratio > 1.0 ? sy_ratio : 1.0;
    double rad_y = support * scale_y;

    for (int y = 0; y < dst_h; y++) {
        double center = (y + 0.5) * sy_ratio - 0.5;
        int top = (int)floor(center - rad_y);
        int bot = (int)ceil(center + rad_y);
        int taps = bot - top + 1;
        double *weights = (double *)malloc(sizeof(double) * (size_t)taps);
        double wsum = 0.0;
        for (int k = 0; k < taps; k++) {
            double w = filter_eval(alg, (center - (top + k)) / scale_y);
            weights[k] = w;
            wsum += w;
        }
        if (fabs(wsum) < 1e-9) wsum = 1.0;

        uint8_t *drow = dst->bgra + y * dst->stride;
        for (int x = 0; x < dst_w; x++) {
            double b = 0, g = 0, r = 0, a = 0;
            for (int k = 0; k < taps; k++) {
                int sy = clamp_i(top + k, 0, src->height - 1);
                double w = weights[k];
                const uint8_t *p = tmp->bgra + sy * tmp->stride + x * 4;
                b += p[0] * w; g += p[1] * w; r += p[2] * w; a += p[3] * w;
            }
            uint8_t *dp = drow + x * 4;
            dp[0] = clamp_u8(b / wsum);
            dp[1] = clamp_u8(g / wsum);
            dp[2] = clamp_u8(r / wsum);
            dp[3] = clamp_u8(a / wsum);
        }
        free(weights);
    }

    ximg_free(tmp);
    return dst;
}

/* ==================== Rotate, Flip & Crop ==================== */

XImage *xedit_rotate90(const XImage *src, int clockwise_steps) {
    if (!src) return NULL;
    int steps = ((clockwise_steps % 4) + 4) % 4;
    if (steps == 0) return ximg_clone(src);
    int w = src->width, h = src->height;
    int nw = (steps == 1 || steps == 3) ? h : w;
    int nh = (steps == 1 || steps == 3) ? w : h;
    XImage *dst = ximg_create_uninit(nw, nh);
    if (!dst) return NULL;

    const uint32_t *spx = (const uint32_t *)src->bgra;
    uint32_t *dpx = (uint32_t *)dst->bgra;

    if (steps == 2) {
        for (int y = 0; y < h; y++) {
            const uint32_t *sr = spx + (size_t)y * (size_t)w;
            uint32_t *dr = dpx + (size_t)(h - 1 - y) * (size_t)w;
            for (int x = 0; x < w; x++) {
                dr[w - 1 - x] = sr[x];
            }
        }
        return dst;
    }

    /* Cache-friendly 32x32 tiled transpose for 90 / 270 degree rotations */
    const int TILE = 32;
    if (steps == 1) {
        for (int ty = 0; ty < h; ty += TILE) {
            int ymax = ty + TILE < h ? ty + TILE : h;
            for (int tx = 0; tx < w; tx += TILE) {
                int xmax = tx + TILE < w ? tx + TILE : w;
                for (int y = ty; y < ymax; y++) {
                    const uint32_t *sr = spx + (size_t)y * (size_t)w;
                    int dx = h - 1 - y;
                    for (int x = tx; x < xmax; x++) {
                        dpx[(size_t)x * (size_t)nw + (size_t)dx] = sr[x];
                    }
                }
            }
        }
    } else {
        for (int ty = 0; ty < h; ty += TILE) {
            int ymax = ty + TILE < h ? ty + TILE : h;
            for (int tx = 0; tx < w; tx += TILE) {
                int xmax = tx + TILE < w ? tx + TILE : w;
                for (int y = ty; y < ymax; y++) {
                    const uint32_t *sr = spx + (size_t)y * (size_t)w;
                    int dx = y;
                    for (int x = tx; x < xmax; x++) {
                        int dy = w - 1 - x;
                        dpx[(size_t)dy * (size_t)nw + (size_t)dx] = sr[x];
                    }
                }
            }
        }
    }
    return dst;
}

XImage *xedit_rotate_arbitrary(const XImage *src, double degrees, COLORREF bg) {
    if (!src) return NULL;
    double rad = degrees * M_PI / 180.0;
    double c = cos(rad), s = sin(rad);
    int nw = (int)ceil(fabs(src->width * c) + fabs(src->height * s));
    int nh = (int)ceil(fabs(src->width * s) + fabs(src->height * c));
    if (nw < 1) nw = 1;
    if (nh < 1) nh = 1;

    XImage *dst = ximg_create(nw, nh);
    if (!dst) return NULL;

    double cx = src->width * 0.5, cy = src->height * 0.5;
    double ncx = nw * 0.5, ncy = nh * 0.5;
    uint8_t br = GetRValue(bg), bg_c = GetGValue(bg), bb = GetBValue(bg);

    for (int y = 0; y < nh; y++) {
        for (int x = 0; x < nw; x++) {
            double dx = x - ncx, dy = y - ncy;
            double sx = dx * c + dy * s + cx;
            double sy = -dx * s + dy * c + cy;
            uint8_t *dp = dst->bgra + y * dst->stride + x * 4;
            int ix = (int)floor(sx), iy = (int)floor(sy);
            if (ix >= 0 && ix < src->width - 1 && iy >= 0 && iy < src->height - 1) {
                double fx = sx - ix, fy = sy - iy;
                const uint8_t *p00 = src->bgra + iy * src->stride + ix * 4;
                const uint8_t *p10 = p00 + 4;
                const uint8_t *p01 = p00 + src->stride;
                const uint8_t *p11 = p01 + 4;
                for (int k = 0; k < 4; k++) {
                    double v = (p00[k]*(1-fx) + p10[k]*fx)*(1-fy) + (p01[k]*(1-fx) + p11[k]*fx)*fy;
                    dp[k] = clamp_u8(v);
                }
            } else {
                dp[0] = bb; dp[1] = bg_c; dp[2] = br; dp[3] = 255;
            }
        }
    }
    return dst;
}

XImage *xedit_flip_h(const XImage *src) {
    if (!src) return NULL;
    XImage *dst = ximg_create_uninit(src->width, src->height);
    if (!dst) return NULL;
    int w = src->width;
    for (int y = 0; y < src->height; y++) {
        const uint32_t *sr = (const uint32_t *)(src->bgra + (size_t)y * (size_t)src->stride);
        uint32_t *dr = (uint32_t *)(dst->bgra + (size_t)y * (size_t)dst->stride);
        for (int x = 0; x < w; x++) {
            dr[w - 1 - x] = sr[x];
        }
    }
    return dst;
}

XImage *xedit_flip_v(const XImage *src) {
    if (!src) return NULL;
    XImage *dst = ximg_create_uninit(src->width, src->height);
    if (!dst) return NULL;
    for (int y = 0; y < src->height; y++) {
        memcpy(dst->bgra + (size_t)(src->height - 1 - y) * (size_t)dst->stride,
               src->bgra + (size_t)y * (size_t)src->stride, (size_t)src->stride);
    }
    return dst;
}

XImage *xedit_crop(const XImage *src, int x, int y, int w, int h) {
    if (!src) return NULL;
    x = clamp_i(x, 0, src->width - 1);
    y = clamp_i(y, 0, src->height - 1);
    w = clamp_i(w, 1, src->width - x);
    h = clamp_i(h, 1, src->height - y);
    XImage *dst = ximg_create_uninit(w, h);
    if (!dst) return NULL;
    for (int row = 0; row < h; row++) {
        memcpy(dst->bgra + (size_t)row * (size_t)dst->stride,
               src->bgra + (size_t)(y + row) * (size_t)src->stride + (size_t)x * 4, (size_t)w * 4);
    }
    return dst;
}

/* ==================== Blur & Sharpen ==================== */

XImage *xedit_blur(const XImage *src, int radius) {
    if (!src) return NULL;
    if (radius < 1) return ximg_clone(src);
    if (radius > 20) radius = 20;

    int ksize = radius * 2 + 1;
    double *kernel = (double *)malloc(sizeof(double) * (size_t)ksize);
    double sigma = radius * 0.5;
    if (sigma < 0.5) sigma = 0.5;
    double sum = 0.0;
    for (int i = -radius; i <= radius; i++) {
        double v = exp(-(i * i) / (2.0 * sigma * sigma));
        kernel[i + radius] = v;
        sum += v;
    }
    for (int i = 0; i < ksize; i++) kernel[i] /= sum;

    XImage *tmp = ximg_create(src->width, src->height);
    XImage *dst = ximg_create(src->width, src->height);
    if (!tmp || !dst) { free(kernel); ximg_free(tmp); ximg_free(dst); return NULL; }

    for (int y = 0; y < src->height; y++) {
        const uint8_t *sr = src->bgra + y * src->stride;
        uint8_t *tr = tmp->bgra + y * tmp->stride;
        for (int x = 0; x < src->width; x++) {
            double b = 0, g = 0, r = 0, a = 0;
            for (int k = -radius; k <= radius; k++) {
                int sx = clamp_i(x + k, 0, src->width - 1);
                double w = kernel[k + radius];
                const uint8_t *p = sr + sx * 4;
                b += p[0]*w; g += p[1]*w; r += p[2]*w; a += p[3]*w;
            }
            tr[x*4+0] = clamp_u8(b); tr[x*4+1] = clamp_u8(g);
            tr[x*4+2] = clamp_u8(r); tr[x*4+3] = clamp_u8(a);
        }
    }

    for (int y = 0; y < src->height; y++) {
        uint8_t *dr = dst->bgra + y * dst->stride;
        for (int x = 0; x < src->width; x++) {
            double b = 0, g = 0, r = 0, a = 0;
            for (int k = -radius; k <= radius; k++) {
                int sy = clamp_i(y + k, 0, src->height - 1);
                double w = kernel[k + radius];
                const uint8_t *p = tmp->bgra + sy * tmp->stride + x * 4;
                b += p[0]*w; g += p[1]*w; r += p[2]*w; a += p[3]*w;
            }
            dr[x*4+0] = clamp_u8(b); dr[x*4+1] = clamp_u8(g);
            dr[x*4+2] = clamp_u8(r); dr[x*4+3] = clamp_u8(a);
        }
    }

    free(kernel);
    ximg_free(tmp);
    return dst;
}

XImage *xedit_sharpen(const XImage *src, double amount) {
    if (!src) return NULL;
    XImage *blurred = xedit_blur(src, 2);
    XImage *dst = ximg_clone(src);
    if (!blurred || !dst) { ximg_free(blurred); ximg_free(dst); return NULL; }

    size_t n = (size_t)src->width * (size_t)src->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        for (int c = 0; c < 3; c++) {
            double diff = (double)src->bgra[i + c] - (double)blurred->bgra[i + c];
            dst->bgra[i + c] = clamp_u8((double)src->bgra[i + c] + diff * amount);
        }
    }
    ximg_free(blurred);
    return dst;
}

/* ==================== Lighting, Colors, Levels & Curves ==================== */

XImage *xedit_lighting(const XImage *src, const XLightingOpts *opts) {
    if (!src || !opts) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    double sh = opts->shadows / 100.0;
    double hi = opts->highlights / 100.0;
    double cf = pow(1.0 + (opts->contrast / 100.0) * 0.8, 2.0);
    double sf = 1.0 + opts->saturation / 100.0;

    uint8_t lut[256];
    for (int i = 0; i < 256; i++) {
        double v = i / 255.0;
        v += sh * 0.45 * pow(1.0 - v, 2.2);
        v += hi * 0.45 * pow(v, 2.2);
        v = ((v - 0.5) * cf) + 0.5;
        lut[i] = clamp_u8(v * 255.0);
    }

    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        double b = lut[dst->bgra[i]];
        double g = lut[dst->bgra[i + 1]];
        double r = lut[dst->bgra[i + 2]];
        if (fabs(sf - 1.0) > 0.001) {
            double lum = 0.299 * r + 0.587 * g + 0.114 * b;
            r = lum + (r - lum) * sf;
            g = lum + (g - lum) * sf;
            b = lum + (b - lum) * sf;
        }
        dst->bgra[i] = clamp_u8(b);
        dst->bgra[i + 1] = clamp_u8(g);
        dst->bgra[i + 2] = clamp_u8(r);
    }
    return dst;
}

static void rgb_to_hsl(double r, double g, double b, double *h, double *s, double *l) {
    double mx = r > g ? (r > b ? r : b) : (g > b ? g : b);
    double mn = r < g ? (r < b ? r : b) : (g < b ? g : b);
    *l = (mx + mn) * 0.5;
    double d = mx - mn;
    if (d < 1e-6) { *h = 0; *s = 0; return; }
    *s = *l > 0.5 ? d / (2.0 - mx - mn) : d / (mx + mn);
    if (mx == r) *h = fmod((g - b) / d + (g < b ? 6.0 : 0.0), 6.0);
    else if (mx == g) *h = (b - r) / d + 2.0;
    else *h = (r - g) / d + 4.0;
    *h /= 6.0;
}

static double hue2rgb(double p, double q, double t) {
    if (t < 0.0) t += 1.0;
    if (t > 1.0) t -= 1.0;
    if (t < 1.0 / 6.0) return p + (q - p) * 6.0 * t;
    if (t < 0.5) return q;
    if (t < 2.0 / 3.0) return p + (q - p) * (2.0 / 3.0 - t) * 6.0;
    return p;
}

static void hsl_to_rgb(double h, double s, double l, double *r, double *g, double *b) {
    if (s < 1e-6) { *r = *g = *b = l; return; }
    double q = l < 0.5 ? l * (1.0 + s) : l + s - l * s;
    double p = 2.0 * l - q;
    *r = hue2rgb(p, q, h + 1.0 / 3.0);
    *g = hue2rgb(p, q, h);
    *b = hue2rgb(p, q, h - 1.0 / 3.0);
}

XImage *xedit_colors(const XImage *src, const XColorOpts *opts) {
    if (!src || !opts) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    double br = opts->brightness * 2.55;
    double cf = pow((100.0 + opts->contrast) / 100.0, 2.0);
    double inv_gamma = 1.0 / (opts->gamma < 0.1 ? 0.1 : (opts->gamma > 5.0 ? 5.0 : opts->gamma));
    double dr = opts->red * 2.55, dg = opts->green * 2.55, db = opts->blue * 2.55;
    bool do_hsl = fabs(opts->hue) > 0.01 || fabs(opts->saturation) > 0.01 || fabs(opts->lightness) > 0.01;

    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        double b = dst->bgra[i], g = dst->bgra[i + 1], r = dst->bgra[i + 2];

        if (do_hsl) {
            double h, s, l;
            rgb_to_hsl(r / 255.0, g / 255.0, b / 255.0, &h, &s, &l);
            h = fmod(h + opts->hue / 360.0 + 1.0, 1.0);
            s = s * (1.0 + opts->saturation / 100.0);
            if (s < 0) s = 0; if (s > 1) s = 1;
            l = l + opts->lightness / 200.0;
            if (l < 0) l = 0; if (l > 1) l = 1;
            hsl_to_rgb(h, s, l, &r, &g, &b);
            r *= 255.0; g *= 255.0; b *= 255.0;
        }

        r = ((r + br - 128.0) * cf) + 128.0 + dr;
        g = ((g + br - 128.0) * cf) + 128.0 + dg;
        b = ((b + br - 128.0) * cf) + 128.0 + db;

        if (fabs(opts->gamma - 1.0) > 0.01) {
            r = pow(clamp_u8(r) / 255.0, inv_gamma) * 255.0;
            g = pow(clamp_u8(g) / 255.0, inv_gamma) * 255.0;
            b = pow(clamp_u8(b) / 255.0, inv_gamma) * 255.0;
        }

        dst->bgra[i] = clamp_u8(b);
        dst->bgra[i + 1] = clamp_u8(g);
        dst->bgra[i + 2] = clamp_u8(r);
    }
    return dst;
}

XImage *xedit_levels(const XImage *src, const XLevelsOpts *opts) {
    if (!src || !opts) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    int in_b = clamp_i(opts->in_black, 0, 254);
    int in_w = clamp_i(opts->in_white, in_b + 1, 255);
    int out_b = clamp_i(opts->out_black, 0, 255);
    int out_w = clamp_i(opts->out_white, 0, 255);
    double inv_g = 1.0 / (opts->mid_gamma < 0.1 ? 0.1 : opts->mid_gamma);

    uint8_t lut[256];
    for (int i = 0; i < 256; i++) {
        double t = (double)(i - in_b) / (double)(in_w - in_b);
        if (t < 0.0) t = 0.0; if (t > 1.0) t = 1.0;
        t = pow(t, inv_g);
        lut[i] = clamp_u8(out_b + t * (out_w - out_b));
    }

    bool do_r = (opts->channel == 0 || opts->channel == 1);
    bool do_g = (opts->channel == 0 || opts->channel == 2);
    bool do_b = (opts->channel == 0 || opts->channel == 3);

    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        if (do_b) dst->bgra[i] = lut[dst->bgra[i]];
        if (do_g) dst->bgra[i + 1] = lut[dst->bgra[i + 1]];
        if (do_r) dst->bgra[i + 2] = lut[dst->bgra[i + 2]];
    }
    return dst;
}

XImage *xedit_curves(const XImage *src, const XCurvesOpts *opts) {
    if (!src || !opts) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    const double xs[5] = { 0.0, 64.0, 128.0, 192.0, 255.0 };
    double slopes[4], m[5];
    for (int i = 0; i < 4; i++) slopes[i] = (opts->y[i + 1] - opts->y[i]) / (xs[i + 1] - xs[i]);
    m[0] = slopes[0];
    m[4] = slopes[3];
    for (int i = 1; i < 4; i++) {
        m[i] = (slopes[i - 1] * slopes[i] <= 0.0) ? 0.0 : (slopes[i - 1] + slopes[i]) * 0.5;
    }

    uint8_t lut[256];
    for (int x = 0; x < 256; x++) {
        int seg = x < 64 ? 0 : (x < 128 ? 1 : (x < 192 ? 2 : 3));
        double h = xs[seg + 1] - xs[seg];
        double t = (x - xs[seg]) / h;
        double t2 = t * t, t3 = t2 * t;
        double y = (2*t3 - 3*t2 + 1)*opts->y[seg] + (t3 - 2*t2 + t)*h*m[seg]
                 + (-2*t3 + 3*t2)*opts->y[seg + 1] + (t3 - t2)*h*m[seg + 1];
        lut[x] = clamp_u8(y);
    }

    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        dst->bgra[i] = lut[dst->bgra[i]];
        dst->bgra[i + 1] = lut[dst->bgra[i + 1]];
        dst->bgra[i + 2] = lut[dst->bgra[i + 2]];
    }
    return dst;
}

XImage *xedit_color_effect(const XImage *src, XColorEffect fx) {
    if (!src) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    if (fx == COLOR_FX_GRAYSCALE) {
        for (size_t i = 0; i < n; i += 4) {
            uint8_t y = clamp_u8(0.299 * dst->bgra[i + 2] + 0.587 * dst->bgra[i + 1] + 0.114 * dst->bgra[i]);
            dst->bgra[i] = dst->bgra[i + 1] = dst->bgra[i + 2] = y;
        }
    } else if (fx == COLOR_FX_SEPIA) {
        for (size_t i = 0; i < n; i += 4) {
            double b = dst->bgra[i], g = dst->bgra[i + 1], r = dst->bgra[i + 2];
            dst->bgra[i + 2] = clamp_u8(0.393*r + 0.769*g + 0.189*b);
            dst->bgra[i + 1] = clamp_u8(0.349*r + 0.686*g + 0.168*b);
            dst->bgra[i + 0] = clamp_u8(0.272*r + 0.534*g + 0.131*b);
        }
    } else if (fx == COLOR_FX_NEGATIVE) {
        for (size_t i = 0; i < n; i += 4) {
            dst->bgra[i] = 255 - dst->bgra[i];
            dst->bgra[i + 1] = 255 - dst->bgra[i + 1];
            dst->bgra[i + 2] = 255 - dst->bgra[i + 2];
        }
    } else if (fx == COLOR_FX_AUTO_COLOR || fx == COLOR_FX_AUTO_CONTRAST) {
        int mn[3] = {255, 255, 255}, mx[3] = {0, 0, 0};
        for (size_t i = 0; i < n; i += 4) {
            for (int c = 0; c < 3; c++) {
                if (dst->bgra[i + c] < mn[c]) mn[c] = dst->bgra[i + c];
                if (dst->bgra[i + c] > mx[c]) mx[c] = dst->bgra[i + c];
            }
        }
        if (fx == COLOR_FX_AUTO_CONTRAST) {
            int gmn = mn[0] < mn[1] ? (mn[0] < mn[2] ? mn[0] : mn[2]) : (mn[1] < mn[2] ? mn[1] : mn[2]);
            int gmx = mx[0] > mx[1] ? (mx[0] > mx[2] ? mx[0] : mx[2]) : (mx[1] > mx[2] ? mx[1] : mx[2]);
            mn[0] = mn[1] = mn[2] = gmn;
            mx[0] = mx[1] = mx[2] = gmx;
        }
        for (size_t i = 0; i < n; i += 4) {
            for (int c = 0; c < 3; c++) {
                int span = mx[c] - mn[c];
                if (span > 0) dst->bgra[i + c] = clamp_u8((dst->bgra[i + c] - mn[c]) * 255.0 / span);
            }
        }
    }
    return dst;
}

/* ==================== 6 Special Effects ==================== */

XImage *xedit_special_effect(const XImage *src, const XSpecialFxOpts *opts) {
    if (!src || !opts) return NULL;

    switch (opts->type) {
        case SPECIAL_FX_DROPSHADOW: {
            int blur = clamp_i(opts->param1, 2, 20);
            int off = clamp_i(opts->param2 / 4, -25, 25);
            if (off == 0) off = 10;
            int pad = blur * 2 + abs(off) + 8;
            int nw = src->width + pad * 2, nh = src->height + pad * 2;

            XImage *shadow = ximg_create(nw, nh);
            if (!shadow) return NULL;
            uint8_t br = GetRValue(opts->bg_color), bg = GetGValue(opts->bg_color), bb = GetBValue(opts->bg_color);
            for (int y = 0; y < nh; y++) {
                for (int x = 0; x < nw; x++) {
                    bool in_sh = (x >= pad + off && x < pad + off + src->width &&
                                  y >= pad + off && y < pad + off + src->height);
                    uint8_t *p = shadow->bgra + y * shadow->stride + x * 4;
                    if (in_sh) { p[0] = 35; p[1] = 35; p[2] = 35; p[3] = 255; }
                    else       { p[0] = bb; p[1] = bg; p[2] = br; p[3] = 255; }
                }
            }
            XImage *blurred = xedit_blur(shadow, blur);
            ximg_free(shadow);
            if (!blurred) return NULL;
            for (int y = 0; y < src->height; y++) {
                memcpy(blurred->bgra + (y + pad) * blurred->stride + pad * 4,
                       src->bgra + y * src->stride, (size_t)src->stride);
            }
            return blurred;
        }

        case SPECIAL_FX_FRAMING: {
            int outer = clamp_i(opts->param1 * 2, 4, 60);
            int inner = clamp_i(opts->param1 / 2, 2, 16);
            int pad = outer + inner;
            int nw = src->width + pad * 2, nh = src->height + pad * 2;
            XImage *dst = ximg_create(nw, nh);
            if (!dst) return NULL;

            for (int y = 0; y < nh; y++) {
                for (int x = 0; x < nw; x++) {
                    uint8_t *p = dst->bgra + y * dst->stride + x * 4;
                    bool in_inner = (x >= outer && x < nw - outer && y >= outer && y < nh - outer);
                    if (in_inner) { p[0] = 210; p[1] = 230; p[2] = 240; p[3] = 255; }
                    else          { p[0] = 38;  p[1] = 38;  p[2] = 42;  p[3] = 255; }
                }
            }
            for (int y = 0; y < src->height; y++) {
                memcpy(dst->bgra + (y + pad) * dst->stride + pad * 4,
                       src->bgra + y * src->stride, (size_t)src->stride);
            }
            return dst;
        }

        case SPECIAL_FX_BUMPMAP: {
            XImage *dst = ximg_create(src->width, src->height);
            if (!dst) return NULL;
            double depth = clamp_i(opts->param1, 1, 15) * 0.35;
            for (int y = 0; y < src->height; y++) {
                for (int x = 0; x < src->width; x++) {
                    int x0 = clamp_i(x - 1, 0, src->width - 1);
                    int y0 = clamp_i(y - 1, 0, src->height - 1);
                    int x1 = clamp_i(x + 1, 0, src->width - 1);
                    int y1 = clamp_i(y + 1, 0, src->height - 1);
                    const uint8_t *a = src->bgra + y0 * src->stride + x0 * 4;
                    const uint8_t *b = src->bgra + y1 * src->stride + x1 * 4;
                    double la = 0.299*a[2] + 0.587*a[1] + 0.114*a[0];
                    double lb = 0.299*b[2] + 0.587*b[1] + 0.114*b[0];
                    uint8_t v = clamp_u8(128.0 + (lb - la) * depth);
                    uint8_t *p = dst->bgra + y * dst->stride + x * 4;
                    p[0] = p[1] = p[2] = v; p[3] = 255;
                }
            }
            return dst;
        }

        case SPECIAL_FX_SKETCH: {
            XImage *gray = xedit_color_effect(src, COLOR_FX_GRAYSCALE);
            XImage *inv = xedit_color_effect(gray, COLOR_FX_NEGATIVE);
            XImage *blur = xedit_blur(inv, clamp_i(opts->param1 / 2, 2, 12));
            ximg_free(inv);
            if (!gray || !blur) { ximg_free(gray); ximg_free(blur); return NULL; }
            size_t n = (size_t)gray->width * (size_t)gray->height * 4;
            for (size_t i = 0; i < n; i += 4) {
                int base = gray->bgra[i];
                int top = blur->bgra[i];
                uint8_t v = (top >= 255) ? 255 : clamp_u8((base * 255.0) / (255.0 - top));
                gray->bgra[i] = gray->bgra[i + 1] = gray->bgra[i + 2] = v;
            }
            ximg_free(blur);
            return gray;
        }

        case SPECIAL_FX_OILPAINT: {
            int rad = clamp_i(opts->param1 / 4, 1, 5);
            XImage *dst = ximg_create(src->width, src->height);
            if (!dst) return NULL;
            const int levels = 20;
            for (int y = 0; y < src->height; y++) {
                for (int x = 0; x < src->width; x++) {
                    int cnt[20] = {0}, sumR[20] = {0}, sumG[20] = {0}, sumB[20] = {0};
                    for (int dy = -rad; dy <= rad; dy++) {
                        int sy = clamp_i(y + dy, 0, src->height - 1);
                        const uint8_t *sr = src->bgra + sy * src->stride;
                        for (int dx = -rad; dx <= rad; dx++) {
                            int sx = clamp_i(x + dx, 0, src->width - 1);
                            const uint8_t *p = sr + sx * 4;
                            int bin = ((p[2] + p[1] + p[0]) * levels) / (3 * 256);
                            if (bin >= levels) bin = levels - 1;
                            cnt[bin]++; sumB[bin] += p[0]; sumG[bin] += p[1]; sumR[bin] += p[2];
                        }
                    }
                    int best = 0;
                    for (int b = 1; b < levels; b++) if (cnt[b] > cnt[best]) best = b;
                    uint8_t *dp = dst->bgra + y * dst->stride + x * 4;
                    int c = cnt[best] > 0 ? cnt[best] : 1;
                    dp[0] = (uint8_t)(sumB[best] / c);
                    dp[1] = (uint8_t)(sumG[best] / c);
                    dp[2] = (uint8_t)(sumR[best] / c);
                    dp[3] = 255;
                }
            }
            return dst;
        }

        case SPECIAL_FX_LENS: {
            XImage *dst = ximg_create(src->width, src->height);
            if (!dst) return NULL;
            double cx = src->width * 0.5, cy = src->height * 0.5;
            double maxR = cx < cy ? cx : cy;
            double strength = opts->param2 / 100.0;
            if (strength < -1.0) strength = -1.0;
            if (strength > 1.0) strength = 1.0;

            for (int y = 0; y < src->height; y++) {
                double dy = (y - cy) / maxR;
                for (int x = 0; x < src->width; x++) {
                    double dx = (x - cx) / maxR;
                    double r = sqrt(dx * dx + dy * dy);
                    double sx = x, sy = y;
                    if (r < 1.0 && r > 1e-4) {
                        double factor = strength >= 0.0
                            ? pow(r, 1.0 + strength * 1.5) / r
                            : pow(r, 1.0 / (1.0 - strength * 1.5)) / r;
                        sx = cx + dx * factor * maxR;
                        sy = cy + dy * factor * maxR;
                    }
                    int ix = clamp_i((int)(sx + 0.5), 0, src->width - 1);
                    int iy = clamp_i((int)(sy + 0.5), 0, src->height - 1);
                    memcpy(dst->bgra + y * dst->stride + x * 4,
                           src->bgra + iy * src->stride + ix * 4, 4);
                }
            }
            return dst;
        }

        default:
            return ximg_clone(src);
    }
}

/* ==================== Clone Stamp, Healing Brush & Red-Eye ==================== */

XImage *xedit_clone_or_heal(const XImage *src, const XRetouchStroke *st) {
    if (!src || !st) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    int w = src->width, h = src->height;
    int r = st->radius < 2 ? 2 : st->radius;
    int dx_off = st->src_x - st->dst_x;
    int dy_off = st->src_y - st->dst_y;

    double dB = 0, dG = 0, dR = 0;
    if (st->is_healing) {
        double sB = 0, sG = 0, sR = 0, tB = 0, tG = 0, tR = 0;
        int samples = 0;
        int outer = r + 3;
        for (int dy = -outer; dy <= outer; dy++) {
            for (int dx = -outer; dx <= outer; dx++) {
                double dist = sqrt((double)(dx * dx + dy * dy));
                if (dist < r * 0.8 || dist > outer) continue;
                int px = st->dst_x + dx, py = st->dst_y + dy;
                int sx = px + dx_off, sy = py + dy_off;
                if (px < 0 || px >= w || py < 0 || py >= h || sx < 0 || sx >= w || sy < 0 || sy >= h) continue;
                const uint8_t *tp = src->bgra + py * src->stride + px * 4;
                const uint8_t *sp = src->bgra + sy * src->stride + sx * 4;
                tB += tp[0]; tG += tp[1]; tR += tp[2];
                sB += sp[0]; sG += sp[1]; sR += sp[2];
                samples++;
            }
        }
        if (samples > 0) {
            dB = (tB - sB) / samples;
            dG = (tG - sG) / samples;
            dR = (tR - sR) / samples;
        }
    }

    double hard = st->hardness < 0.05 ? 0.05 : (st->hardness > 0.99 ? 0.99 : st->hardness);
    double op = st->opacity < 0.05 ? 0.05 : (st->opacity > 1.0 ? 1.0 : st->opacity);

    for (int dy = -r; dy <= r; dy++) {
        int py = st->dst_y + dy, sy = py + dy_off;
        if (py < 0 || py >= h || sy < 0 || sy >= h) continue;
        for (int dx = -r; dx <= r; dx++) {
            int px = st->dst_x + dx, sx = px + dx_off;
            if (px < 0 || px >= w || sx < 0 || sx >= w) continue;
            double nd = sqrt((double)(dx * dx + dy * dy)) / r;
            if (nd > 1.0) continue;
            double falloff = (nd <= hard) ? 1.0 : cos(((nd - hard) / (1.0 - hard)) * (M_PI * 0.5));
            double alpha = falloff * op;
            const uint8_t *opx = src->bgra + py * src->stride + px * 4;
            const uint8_t *spx = src->bgra + sy * src->stride + sx * 4;
            uint8_t *dpx = dst->bgra + py * dst->stride + px * 4;
            dpx[0] = clamp_u8(opx[0] * (1.0 - alpha) + (spx[0] + dB) * alpha);
            dpx[1] = clamp_u8(opx[1] * (1.0 - alpha) + (spx[1] + dG) * alpha);
            dpx[2] = clamp_u8(opx[2] * (1.0 - alpha) + (spx[2] + dR) * alpha);
        }
    }
    return dst;
}

XImage *xedit_redeye_removal(const XImage *src, int x, int y, int w, int h) {
    if (!src) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst) return NULL;

    double rx = w * 0.5; if (rx < 2.0) rx = 2.0;
    double ry = h * 0.5; if (ry < 2.0) ry = 2.0;
    double cx = x + rx, cy = y + ry;

    int minY = clamp_i(y, 0, src->height - 1);
    int maxY = clamp_i(y + h, 0, src->height - 1);
    int minX = clamp_i(x, 0, src->width - 1);
    int maxX = clamp_i(x + w, 0, src->width - 1);

    for (int py = minY; py <= maxY; py++) {
        double ny = (py - cy) / ry;
        for (int px = minX; px <= maxX; px++) {
            double nx = (px - cx) / rx;
            double d2 = nx * nx + ny * ny;
            if (d2 > 1.0) continue;
            uint8_t *p = dst->bgra + py * dst->stride + px * 4;
            double b = p[0], g = p[1], r = p[2];
            if (r > 230 && g > 215 && b > 215) continue; /* preserve catchlight */
            double gb = (g + b) * 0.5;
            double ratio = r / (gb < 1.0 ? 1.0 : gb);
            if (ratio > 1.45 && r > 60.0) {
                double str = (ratio - 1.45) * 1.4;
                if (str < 0.25) str = 0.25;
                if (str > 1.0) str = 1.0;
                str *= (1.0 - d2 * d2);
                double dark = gb * 0.70;
                p[2] = clamp_u8(r * (1.0 - str) + dark * str);
                p[1] = clamp_u8(g * (1.0 - str * 0.35) + dark * (str * 0.35));
                p[0] = clamp_u8(b * (1.0 - str * 0.35) + dark * (str * 0.35));
            }
        }
    }
    return dst;
}

/* ==================== Draw Board Annotations via Offscreen DIB ==================== */

XImage *xedit_render_annotations(const XImage *src, const XAnnotation *annots, int count) {
    if (!src) return NULL;
    XImage *dst = ximg_clone(src);
    if (!dst || !annots || count <= 0) return dst;

    HDC screen = GetDC(NULL);
    HDC memdc = CreateCompatibleDC(screen);
    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = dst->width;
    bmi.bmiHeader.biHeight = -dst->height;
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void *bits = NULL;
    HBITMAP hbm = CreateDIBSection(memdc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
    if (hbm && bits) {
        memcpy(bits, dst->bgra, (size_t)dst->stride * (size_t)dst->height);
        HGDIOBJ oldbm = SelectObject(memdc, hbm);
        SetBkMode(memdc, TRANSPARENT);

        for (int i = 0; i < count; i++) {
            const XAnnotation *a = &annots[i];
            int sw = a->stroke_width < 1 ? 2 : a->stroke_width;
            HPEN pen = CreatePen(PS_SOLID, sw, a->color);
            HGDIOBJ oldp = SelectObject(memdc, pen);
            HGDIOBJ oldb = SelectObject(memdc, GetStockObject(HOLLOW_BRUSH));

            int x1 = a->x1 < a->x2 ? a->x1 : a->x2;
            int y1 = a->y1 < a->y2 ? a->y1 : a->y2;
            int x2 = a->x1 > a->x2 ? a->x1 : a->x2;
            int y2 = a->y1 > a->y2 ? a->y1 : a->y2;

            switch (a->tool) {
                case ANNOT_LINE:
                    MoveToEx(memdc, a->x1, a->y1, NULL);
                    LineTo(memdc, a->x2, a->y2);
                    break;
                case ANNOT_ARROW: {
                    MoveToEx(memdc, a->x1, a->y1, NULL);
                    LineTo(memdc, a->x2, a->y2);
                    double ang = atan2((double)(a->y2 - a->y1), (double)(a->x2 - a->x1));
                    double len = sw * 4.0 + 10.0;
                    POINT tri[3];
                    tri[0].x = a->x2; tri[0].y = a->y2;
                    tri[1].x = (LONG)(a->x2 - len * cos(ang - 0.45));
                    tri[1].y = (LONG)(a->y2 - len * sin(ang - 0.45));
                    tri[2].x = (LONG)(a->x2 - len * cos(ang + 0.45));
                    tri[2].y = (LONG)(a->y2 - len * sin(ang + 0.45));
                    HBRUSH fb = CreateSolidBrush(a->color);
                    SelectObject(memdc, fb);
                    Polygon(memdc, tri, 3);
                    SelectObject(memdc, GetStockObject(HOLLOW_BRUSH));
                    DeleteObject(fb);
                    break;
                }
                case ANNOT_RECT:
                    Rectangle(memdc, x1, y1, x2, y2);
                    break;
                case ANNOT_OVAL:
                    Ellipse(memdc, x1, y1, x2, y2);
                    break;
                case ANNOT_HIGHLIGHT: {
                    /* Translucent yellow/color highlight */
                    int cx1 = clamp_i(x1, 0, dst->width - 1), cy1 = clamp_i(y1, 0, dst->height - 1);
                    int cx2 = clamp_i(x2, 0, dst->width - 1), cy2 = clamp_i(y2, 0, dst->height - 1);
                    uint8_t hr = GetRValue(a->color), hg = GetGValue(a->color), hb = GetBValue(a->color);
                    GdiFlush();
                    uint8_t *pb = (uint8_t *)bits;
                    for (int py = cy1; py <= cy2; py++) {
                        for (int px = cx1; px <= cx2; px++) {
                            uint8_t *p = pb + py * dst->stride + px * 4;
                            p[0] = (uint8_t)(p[0] * 0.6 + hb * 0.4);
                            p[1] = (uint8_t)(p[1] * 0.6 + hg * 0.4);
                            p[2] = (uint8_t)(p[2] * 0.6 + hr * 0.4);
                        }
                    }
                    break;
                }
                case ANNOT_TEXT: {
                    int fsz = clamp_i(dst->width / 26, 16, 72);
                    HFONT fnt = CreateFontW(-fsz, 0, 0, 0, FW_BOLD, FALSE, FALSE, FALSE,
                        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
                        DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
                    HGDIOBJ of = SelectObject(memdc, fnt);
                    if (a->shadow) {
                        SetTextColor(memdc, RGB(0, 0, 0));
                        TextOutW(memdc, a->x1 + 2, a->y1 + 2, a->text, (int)wcslen(a->text));
                    }
                    SetTextColor(memdc, a->color);
                    TextOutW(memdc, a->x1, a->y1, a->text, (int)wcslen(a->text));
                    SelectObject(memdc, of);
                    DeleteObject(fnt);
                    break;
                }
                case ANNOT_CALLOUT: {
                    HBRUSH fill = CreateSolidBrush(RGB(255, 253, 232));
                    SelectObject(memdc, fill);
                    RoundRect(memdc, x1, y1, x2, y2, 16, 16);
                    POINT tail[3] = { { x1 + 20, y2 - 2 }, { x1 - 12, y2 + 22 }, { x1 + 42, y2 - 2 } };
                    Polygon(memdc, tail, 3);
                    SelectObject(memdc, GetStockObject(HOLLOW_BRUSH));
                    DeleteObject(fill);
                    int fsz = clamp_i(dst->width / 34, 14, 48);
                    HFONT fnt = CreateFontW(-fsz, 0, 0, 0, FW_SEMIBOLD, FALSE, FALSE, FALSE,
                        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY,
                        DEFAULT_PITCH | FF_SWISS, L"Segoe UI");
                    HGDIOBJ of = SelectObject(memdc, fnt);
                    SetTextColor(memdc, a->color);
                    RECT tr = { x1 + 10, y1 + 8, x2 - 10, y2 - 8 };
                    DrawTextW(memdc, a->text, -1, &tr, DT_LEFT | DT_WORDBREAK);
                    SelectObject(memdc, of);
                    DeleteObject(fnt);
                    break;
                }
                case ANNOT_FREEHAND:
                    if (a->pts && a->pt_count >= 2) {
                        Polyline(memdc, a->pts, a->pt_count);
                    }
                    break;
            }

            SelectObject(memdc, oldb);
            SelectObject(memdc, oldp);
            DeleteObject(pen);
        }

        GdiFlush();
        memcpy(dst->bgra, bits, (size_t)dst->stride * (size_t)dst->height);
        SelectObject(memdc, oldbm);
        DeleteObject(hbm);
    }

    DeleteDC(memdc);
    ReleaseDC(NULL, screen);
    return dst;
}

/* ==================== Histogram & Exact 24-bit Unique Color Counter ==================== */

void xedit_compute_histogram(const XImage *img, XHistogram *h) {
    memset(h, 0, sizeof(*h));
    if (!img || !img->bgra) return;

    /* 2^24 bits = 2 MB exact bitset for unique 24-bit RGB colors */
    uint8_t *seen = (uint8_t *)calloc(1u << 21, 1);
    int64_t total = (int64_t)img->width * (int64_t)img->height;
    int64_t lum_sum = 0;
    int unique = 0;

    const uint8_t *p = img->bgra;
    for (int64_t i = 0; i < total; i++, p += 4) {
        uint8_t b = p[0], g = p[1], r = p[2];
        h->blue[b]++;
        h->green[g]++;
        h->red[r]++;
        int y = (77 * r + 150 * g + 29 * b + 128) >> 8;
        if (y > 255) y = 255;
        h->lum[y]++;
        lum_sum += y;

        if (seen) {
            uint32_t key = ((uint32_t)r << 16) | ((uint32_t)g << 8) | b;
            uint32_t bidx = key >> 3;
            uint8_t mask = (uint8_t)(1u << (key & 7));
            if ((seen[bidx] & mask) == 0) {
                seen[bidx] |= mask;
                unique++;
            }
        }
    }

    free(seen);

    int mx = 1;
    for (int i = 0; i < 256; i++) {
        if (h->red[i] > mx) mx = h->red[i];
        if (h->green[i] > mx) mx = h->green[i];
        if (h->blue[i] > mx) mx = h->blue[i];
        if (h->lum[i] > mx) mx = h->lum[i];
    }

    h->max_count = mx;
    h->unique_colors = unique;
    h->total_pixels = total;
    h->mean_lum = total > 0 ? (double)lum_sum / (double)total : 0.0;
}
