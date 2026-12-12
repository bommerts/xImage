#define _GNU_SOURCE
#include "ximage_linux_core.h"
#include <ctype.h>
#include <fcntl.h>
#include <limits.h>
#include <errno.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

static inline uint8_t clamp8(double v) {
    if (v <= 0.0) return 0;
    if (v >= 255.0) return 255;
    return (uint8_t)(v + 0.5);
}

static inline int clampi(int v, int lo, int hi) {
    return v < lo ? lo : (v > hi ? hi : v);
}

XLImage *xl_img_create(int w, int h) {
    if (w <= 0 || h <= 0) return NULL;
    XLImage *im = (XLImage *)calloc(1, sizeof(XLImage));
    if (!im) return NULL;
    im->width = w; im->height = h; im->stride = w * 4;
    im->rgba = (uint8_t *)calloc((size_t)im->stride * (size_t)h, 1);
    if (!im->rgba) { free(im); return NULL; }
    return im;
}

XLImage *xl_img_clone(const XLImage *src) {
    if (!src || !src->rgba) return NULL;
    XLImage *dst = xl_img_create(src->width, src->height);
    if (dst) memcpy(dst->rgba, src->rgba, (size_t)src->stride * (size_t)src->height);
    return dst;
}

void xl_img_free(XLImage *img) {
    if (!img) return;
    free(img->rgba);
    free(img);
}

const char *xl_resample_name(XResampleAlg alg) {
    static const char *names[XRESAMPLE_COUNT] = {
        "Lanczos3", "Lanczos2", "Mitchell", "Catmull-Rom", "Bicubic",
        "B-Spline", "Bilinear", "Hermite", "Bell", "Box", "Nearest Neighbor"
    };
    return (alg >= 0 && alg < XRESAMPLE_COUNT) ? names[alg] : names[0];
}

static double sinc(double x) {
    if (fabs(x) < 1e-9) return 1.0;
    return sin(M_PI * x) / (M_PI * x);
}

static double cubic_bc(double x, double B, double C) {
    x = fabs(x);
    if (x < 1.0) return ((12 - 9*B - 6*C)*x*x*x + (-18 + 12*B + 6*C)*x*x + (6 - 2*B)) / 6.0;
    if (x < 2.0) return ((-B - 6*C)*x*x*x + (6*B + 30*C)*x*x + (-12*B - 48*C)*x + (8*B + 24*C)) / 6.0;
    return 0.0;
}

static double filt_support(XResampleAlg a) {
    switch (a) {
        case XRESAMPLE_LANCZOS3: return 3.0;
        case XRESAMPLE_LANCZOS2: case XRESAMPLE_MITCHELL: case XRESAMPLE_CATMULLROM:
        case XRESAMPLE_BICUBIC:  case XRESAMPLE_SPLINE: return 2.0;
        case XRESAMPLE_BELL: return 1.5;
        case XRESAMPLE_BILINEAR: case XRESAMPLE_HERMITE: return 1.0;
        default: return 0.5;
    }
}

static double filt_eval(XResampleAlg a, double x) {
    x = fabs(x);
    switch (a) {
        case XRESAMPLE_LANCZOS3:   return x < 3.0 ? sinc(x) * sinc(x / 3.0) : 0.0;
        case XRESAMPLE_LANCZOS2:   return x < 2.0 ? sinc(x) * sinc(x / 2.0) : 0.0;
        case XRESAMPLE_MITCHELL:   return cubic_bc(x, 1.0/3.0, 1.0/3.0);
        case XRESAMPLE_CATMULLROM: return cubic_bc(x, 0.0, 0.5);
        case XRESAMPLE_BICUBIC:    return cubic_bc(x, 0.0, 0.75);
        case XRESAMPLE_SPLINE:     return cubic_bc(x, 1.0, 0.0);
        case XRESAMPLE_BILINEAR:   return x < 1.0 ? (1.0 - x) : 0.0;
        case XRESAMPLE_HERMITE:    return x < 1.0 ? (2*x*x*x - 3*x*x + 1.0) : 0.0;
        case XRESAMPLE_BELL:       if (x < 0.5) return 0.75 - x*x; if (x < 1.5) { double t = x - 1.5; return 0.5*t*t; } return 0.0;
        default:                   return x <= 0.5 ? 1.0 : 0.0;
    }
}

XLImage *xl_resize(const XLImage *src, int dst_w, int dst_h, XResampleAlg alg) {
    if (!src || dst_w <= 0 || dst_h <= 0) return NULL;
    if (src->width == dst_w && src->height == dst_h) return xl_img_clone(src);

    if (alg == XRESAMPLE_NEAREST) {
        XLImage *dst = xl_img_create(dst_w, dst_h);
        if (!dst) return NULL;
        for (int y = 0; y < dst_h; y++) {
            int sy = clampi((int)((y + 0.5) * src->height / dst_h), 0, src->height - 1);
            for (int x = 0; x < dst_w; x++) {
                int sx = clampi((int)((x + 0.5) * src->width / dst_w), 0, src->width - 1);
                memcpy(dst->rgba + y * dst->stride + x * 4, src->rgba + sy * src->stride + sx * 4, 4);
            }
        }
        return dst;
    }

    XLImage *tmp = xl_img_create(dst_w, src->height);
    XLImage *dst = xl_img_create(dst_w, dst_h);
    if (!tmp || !dst) { xl_img_free(tmp); xl_img_free(dst); return NULL; }

    double sup = filt_support(alg);
    double rx = (double)src->width / dst_w, scx = rx > 1.0 ? rx : 1.0, radx = sup * scx;
    for (int x = 0; x < dst_w; x++) {
        double c = (x + 0.5) * rx - 0.5;
        int l = (int)floor(c - radx), r = (int)ceil(c + radx), taps = r - l + 1;
        double *ws = (double *)malloc(sizeof(double) * (size_t)taps), wsum = 0.0;
        for (int k = 0; k < taps; k++) { ws[k] = filt_eval(alg, (c - (l + k)) / scx); wsum += ws[k]; }
        if (fabs(wsum) < 1e-9) wsum = 1.0;
        for (int y = 0; y < src->height; y++) {
            double ch[4] = {0};
            for (int k = 0; k < taps; k++) {
                int sx = clampi(l + k, 0, src->width - 1);
                const uint8_t *p = src->rgba + y * src->stride + sx * 4;
                for (int q = 0; q < 4; q++) ch[q] += p[q] * ws[k];
            }
            uint8_t *dp = tmp->rgba + y * tmp->stride + x * 4;
            for (int q = 0; q < 4; q++) dp[q] = clamp8(ch[q] / wsum);
        }
        free(ws);
    }

    double ry = (double)src->height / dst_h, scy = ry > 1.0 ? ry : 1.0, rady = sup * scy;
    for (int y = 0; y < dst_h; y++) {
        double c = (y + 0.5) * ry - 0.5;
        int t = (int)floor(c - rady), b = (int)ceil(c + rady), taps = b - t + 1;
        double *ws = (double *)malloc(sizeof(double) * (size_t)taps), wsum = 0.0;
        for (int k = 0; k < taps; k++) { ws[k] = filt_eval(alg, (c - (t + k)) / scy); wsum += ws[k]; }
        if (fabs(wsum) < 1e-9) wsum = 1.0;
        for (int x = 0; x < dst_w; x++) {
            double ch[4] = {0};
            for (int k = 0; k < taps; k++) {
                int sy = clampi(t + k, 0, src->height - 1);
                const uint8_t *p = tmp->rgba + sy * tmp->stride + x * 4;
                for (int q = 0; q < 4; q++) ch[q] += p[q] * ws[k];
            }
            uint8_t *dp = dst->rgba + y * dst->stride + x * 4;
            for (int q = 0; q < 4; q++) dp[q] = clamp8(ch[q] / wsum);
        }
        free(ws);
    }

    xl_img_free(tmp);
    return dst;
}

XLImage *xl_rotate90(const XLImage *src, int cw_steps) {
    if (!src) return NULL;
    int s = ((cw_steps % 4) + 4) % 4;
    if (s == 0) return xl_img_clone(src);
    int w = src->width, h = src->height;
    XLImage *dst = xl_img_create((s == 1 || s == 3) ? h : w, (s == 1 || s == 3) ? w : h);
    if (!dst) return NULL;
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            int dx = (s == 1) ? h - 1 - y : (s == 2 ? w - 1 - x : y);
            int dy = (s == 1) ? x : (s == 2 ? h - 1 - y : w - 1 - x);
            memcpy(dst->rgba + dy * dst->stride + dx * 4, src->rgba + y * src->stride + x * 4, 4);
        }
    }
    return dst;
}

XLImage *xl_flip_h(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_create(src->width, src->height);
    if (!dst) return NULL;
    for (int y = 0; y < src->height; y++)
        for (int x = 0; x < src->width; x++)
            memcpy(dst->rgba + y * dst->stride + (src->width - 1 - x) * 4, src->rgba + y * src->stride + x * 4, 4);
    return dst;
}

XLImage *xl_flip_v(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_create(src->width, src->height);
    if (!dst) return NULL;
    for (int y = 0; y < src->height; y++)
        memcpy(dst->rgba + (src->height - 1 - y) * dst->stride, src->rgba + y * src->stride, (size_t)src->stride);
    return dst;
}

XLImage *xl_crop(const XLImage *src, int x, int y, int w, int h) {
    if (!src) return NULL;
    x = clampi(x, 0, src->width - 1); y = clampi(y, 0, src->height - 1);
    w = clampi(w, 1, src->width - x); h = clampi(h, 1, src->height - y);
    XLImage *dst = xl_img_create(w, h);
    if (!dst) return NULL;
    for (int r = 0; r < h; r++)
        memcpy(dst->rgba + r * dst->stride, src->rgba + (y + r) * src->stride + x * 4, (size_t)w * 4);
    return dst;
}

XLImage *xl_blur(const XLImage *src, int radius) {
    if (!src) return NULL;
    if (radius < 1) return xl_img_clone(src);
    if (radius > 16) radius = 16;
    int ks = radius * 2 + 1;
    double *ker = (double *)malloc(sizeof(double) * (size_t)ks), sum = 0.0, sig = radius * 0.5;
    if (sig < 0.5) sig = 0.5;
    for (int i = -radius; i <= radius; i++) { ker[i + radius] = exp(-(i * i) / (2 * sig * sig)); sum += ker[i + radius]; }
    for (int i = 0; i < ks; i++) ker[i] /= sum;

    XLImage *tmp = xl_img_create(src->width, src->height);
    XLImage *dst = xl_img_create(src->width, src->height);
    for (int y = 0; y < src->height; y++) {
        for (int x = 0; x < src->width; x++) {
            double c[4] = {0};
            for (int k = -radius; k <= radius; k++) {
                const uint8_t *p = src->rgba + y * src->stride + clampi(x + k, 0, src->width - 1) * 4;
                for (int q = 0; q < 4; q++) c[q] += p[q] * ker[k + radius];
            }
            for (int q = 0; q < 4; q++) tmp->rgba[y * tmp->stride + x * 4 + q] = clamp8(c[q]);
        }
    }
    for (int y = 0; y < src->height; y++) {
        for (int x = 0; x < src->width; x++) {
            double c[4] = {0};
            for (int k = -radius; k <= radius; k++) {
                const uint8_t *p = tmp->rgba + clampi(y + k, 0, src->height - 1) * tmp->stride + x * 4;
                for (int q = 0; q < 4; q++) c[q] += p[q] * ker[k + radius];
            }
            for (int q = 0; q < 4; q++) dst->rgba[y * dst->stride + x * 4 + q] = clamp8(c[q]);
        }
    }
    free(ker); xl_img_free(tmp);
    return dst;
}

XLImage *xl_sharpen(const XLImage *src, double amount) {
    if (!src) return NULL;
    XLImage *b = xl_blur(src, 2), *dst = xl_img_clone(src);
    size_t n = (size_t)src->width * (size_t)src->height * 4;
    for (size_t i = 0; i < n; i += 4)
        for (int c = 0; c < 3; c++)
            dst->rgba[i + c] = clamp8(src->rgba[i + c] + ((double)src->rgba[i + c] - b->rgba[i + c]) * amount);
    xl_img_free(b);
    return dst;
}

XLImage *xl_lighting(const XLImage *src, double shadows, double highlights, double contrast, double sat) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    double sh = shadows / 100.0, hi = highlights / 100.0, cf = pow(1.0 + (contrast / 100.0) * 0.8, 2.0), sf = 1.0 + sat / 100.0;
    uint8_t lut[256];
    for (int i = 0; i < 256; i++) {
        double v = i / 255.0;
        v += sh * 0.45 * pow(1.0 - v, 2.2) + hi * 0.45 * pow(v, 2.2);
        lut[i] = clamp8(((v - 0.5) * cf + 0.5) * 255.0);
    }
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        double r = lut[dst->rgba[i]], g = lut[dst->rgba[i+1]], b = lut[dst->rgba[i+2]];
        double lum = 0.299*r + 0.587*g + 0.114*b;
        dst->rgba[i]   = clamp8(lum + (r - lum) * sf);
        dst->rgba[i+1] = clamp8(lum + (g - lum) * sf);
        dst->rgba[i+2] = clamp8(lum + (b - lum) * sf);
    }
    return dst;
}

XLImage *xl_colors(const XLImage *src, double bright, double contrast, double gamma, double r_adj, double g_adj, double b_adj) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    double br = bright * 2.55, cf = pow((100.0 + contrast) / 100.0, 2.0), ig = 1.0 / (gamma < 0.1 ? 0.1 : gamma);
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        double r = ((dst->rgba[i]   + br - 128.0) * cf) + 128.0 + r_adj * 2.55;
        double g = ((dst->rgba[i+1] + br - 128.0) * cf) + 128.0 + g_adj * 2.55;
        double b = ((dst->rgba[i+2] + br - 128.0) * cf) + 128.0 + b_adj * 2.55;
        dst->rgba[i]   = clamp8(pow(clamp8(r) / 255.0, ig) * 255.0);
        dst->rgba[i+1] = clamp8(pow(clamp8(g) / 255.0, ig) * 255.0);
        dst->rgba[i+2] = clamp8(pow(clamp8(b) / 255.0, ig) * 255.0);
    }
    return dst;
}

XLImage *xl_levels(const XLImage *src, int in_b, double mid_g, int in_w, int out_b, int out_w) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    in_b = clampi(in_b, 0, 254); in_w = clampi(in_w, in_b + 1, 255);
    double ig = 1.0 / (mid_g < 0.1 ? 0.1 : mid_g);
    uint8_t lut[256];
    for (int i = 0; i < 256; i++) {
        double t = (double)(i - in_b) / (double)(in_w - in_b);
        if (t < 0) t = 0; if (t > 1) t = 1;
        lut[i] = clamp8(out_b + pow(t, ig) * (out_w - out_b));
    }
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        dst->rgba[i] = lut[dst->rgba[i]]; dst->rgba[i+1] = lut[dst->rgba[i+1]]; dst->rgba[i+2] = lut[dst->rgba[i+2]];
    }
    return dst;
}

XLImage *xl_curves(const XLImage *src, const double y5[5]) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    const double xs[5] = {0, 64, 128, 192, 255};
    double sl[4], m[5];
    for (int i = 0; i < 4; i++) sl[i] = (y5[i+1] - y5[i]) / (xs[i+1] - xs[i]);
    m[0] = sl[0]; m[4] = sl[3];
    for (int i = 1; i < 4; i++) m[i] = (sl[i-1]*sl[i] <= 0) ? 0 : (sl[i-1]+sl[i])*0.5;
    uint8_t lut[256];
    for (int x = 0; x < 256; x++) {
        int s = x < 64 ? 0 : (x < 128 ? 1 : (x < 192 ? 2 : 3));
        double h = xs[s+1] - xs[s], t = (x - xs[s]) / h, t2 = t*t, t3 = t2*t;
        lut[x] = clamp8((2*t3 - 3*t2 + 1)*y5[s] + (t3 - 2*t2 + t)*h*m[s] + (-2*t3 + 3*t2)*y5[s+1] + (t3 - t2)*h*m[s+1]);
    }
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        dst->rgba[i] = lut[dst->rgba[i]]; dst->rgba[i+1] = lut[dst->rgba[i+1]]; dst->rgba[i+2] = lut[dst->rgba[i+2]];
    }
    return dst;
}

XLImage *xl_grayscale(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        uint8_t y = clamp8(0.299*dst->rgba[i] + 0.587*dst->rgba[i+1] + 0.114*dst->rgba[i+2]);
        dst->rgba[i] = dst->rgba[i+1] = dst->rgba[i+2] = y;
    }
    return dst;
}

XLImage *xl_sepia(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        double r = dst->rgba[i], g = dst->rgba[i+1], b = dst->rgba[i+2];
        dst->rgba[i]   = clamp8(0.393*r + 0.769*g + 0.189*b);
        dst->rgba[i+1] = clamp8(0.349*r + 0.686*g + 0.168*b);
        dst->rgba[i+2] = clamp8(0.272*r + 0.534*g + 0.131*b);
    }
    return dst;
}

XLImage *xl_negative(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4) {
        dst->rgba[i] = 255 - dst->rgba[i]; dst->rgba[i+1] = 255 - dst->rgba[i+1]; dst->rgba[i+2] = 255 - dst->rgba[i+2];
    }
    return dst;
}

XLImage *xl_auto_level(const XLImage *src) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    int mn[3] = {255,255,255}, mx[3] = {0,0,0};
    size_t n = (size_t)dst->width * (size_t)dst->height * 4;
    for (size_t i = 0; i < n; i += 4)
        for (int c = 0; c < 3; c++) { if (dst->rgba[i+c] < mn[c]) mn[c] = dst->rgba[i+c]; if (dst->rgba[i+c] > mx[c]) mx[c] = dst->rgba[i+c]; }
    for (size_t i = 0; i < n; i += 4)
        for (int c = 0; c < 3; c++) if (mx[c] > mn[c]) dst->rgba[i+c] = clamp8((dst->rgba[i+c] - mn[c]) * 255.0 / (mx[c] - mn[c]));
    return dst;
}

XLImage *xl_special_fx(const XLImage *src, XSpecialFx fx, int p1, int p2) {
    if (!src) return NULL;
    if (fx == XFX_FRAMING) {
        int pad = clampi(p1 * 2, 8, 48);
        XLImage *dst = xl_img_create(src->width + pad * 2, src->height + pad * 2);
        for (int y = 0; y < dst->height; y++)
            for (int x = 0; x < dst->width; x++) {
                uint8_t *p = dst->rgba + y * dst->stride + x * 4;
                bool inner = (x >= pad - 4 && x < dst->width - pad + 4 && y >= pad - 4 && y < dst->height - pad + 4);
                p[0] = inner ? 235 : 38; p[1] = inner ? 228 : 40; p[2] = inner ? 210 : 46; p[3] = 255;
            }
        for (int y = 0; y < src->height; y++)
            memcpy(dst->rgba + (y + pad) * dst->stride + pad * 4, src->rgba + y * src->stride, (size_t)src->stride);
        return dst;
    }
    if (fx == XFX_DROPSHADOW) {
        int blur = clampi(p1, 2, 14), off = 8, pad = blur * 2 + off + 6;
        XLImage *sh = xl_img_create(src->width + pad * 2, src->height + pad * 2);
        for (int y = 0; y < sh->height; y++)
            for (int x = 0; x < sh->width; x++) {
                bool in = (x >= pad + off && x < pad + off + src->width && y >= pad + off && y < pad + off + src->height);
                uint8_t *p = sh->rgba + y * sh->stride + x * 4;
                p[0] = p[1] = p[2] = in ? 35 : 255; p[3] = 255;
            }
        XLImage *dst = xl_blur(sh, blur); xl_img_free(sh);
        for (int y = 0; y < src->height; y++)
            memcpy(dst->rgba + (y + pad) * dst->stride + pad * 4, src->rgba + y * src->stride, (size_t)src->stride);
        return dst;
    }
    if (fx == XFX_BUMPMAP) {
        XLImage *dst = xl_img_create(src->width, src->height);
        for (int y = 0; y < src->height; y++)
            for (int x = 0; x < src->width; x++) {
                const uint8_t *a = src->rgba + clampi(y-1,0,src->height-1)*src->stride + clampi(x-1,0,src->width-1)*4;
                const uint8_t *b = src->rgba + clampi(y+1,0,src->height-1)*src->stride + clampi(x+1,0,src->width-1)*4;
                double la = 0.299*a[0]+0.587*a[1]+0.114*a[2], lb = 0.299*b[0]+0.587*b[1]+0.114*b[2];
                uint8_t v = clamp8(128.0 + (lb - la) * 2.0);
                uint8_t *p = dst->rgba + y * dst->stride + x * 4;
                p[0] = p[1] = p[2] = v; p[3] = 255;
            }
        return dst;
    }
    if (fx == XFX_SKETCH) {
        XLImage *g = xl_grayscale(src), *inv = xl_negative(g), *bl = xl_blur(inv, 4);
        xl_img_free(inv);
        size_t n = (size_t)g->width * (size_t)g->height * 4;
        for (size_t i = 0; i < n; i += 4) {
            uint8_t v = bl->rgba[i] >= 255 ? 255 : clamp8((g->rgba[i] * 255.0) / (255.0 - bl->rgba[i]));
            g->rgba[i] = g->rgba[i+1] = g->rgba[i+2] = v;
        }
        xl_img_free(bl);
        return g;
    }
    if (fx == XFX_OILPAINT) {
        int rad = clampi(p1 / 3, 1, 4);
        XLImage *dst = xl_img_create(src->width, src->height);
        for (int y = 0; y < src->height; y++) {
            for (int x = 0; x < src->width; x++) {
                int cnt[16]={0}, sr[16]={0}, sg[16]={0}, sb[16]={0};
                for (int dy = -rad; dy <= rad; dy++)
                    for (int dx = -rad; dx <= rad; dx++) {
                        const uint8_t *p = src->rgba + clampi(y+dy,0,src->height-1)*src->stride + clampi(x+dx,0,src->width-1)*4;
                        int bin = ((p[0]+p[1]+p[2]) * 16) / (3 * 256);
                        if (bin > 15) bin = 15;
                        cnt[bin]++; sr[bin]+=p[0]; sg[bin]+=p[1]; sb[bin]+=p[2];
                    }
                int best = 0; for (int k = 1; k < 16; k++) if (cnt[k] > cnt[best]) best = k;
                int c = cnt[best] > 0 ? cnt[best] : 1;
                uint8_t *dp = dst->rgba + y * dst->stride + x * 4;
                dp[0] = (uint8_t)(sr[best]/c); dp[1] = (uint8_t)(sg[best]/c); dp[2] = (uint8_t)(sb[best]/c); dp[3] = 255;
            }
        }
        return dst;
    }
    /* XFX_LENS */
    XLImage *dst = xl_img_create(src->width, src->height);
    double cx = src->width*0.5, cy = src->height*0.5, maxR = cx < cy ? cx : cy, str = p2 / 100.0;
    for (int y = 0; y < src->height; y++) {
        double dy = (y - cy) / maxR;
        for (int x = 0; x < src->width; x++) {
            double dx = (x - cx) / maxR, r = sqrt(dx*dx + dy*dy), sx = x, sy = y;
            if (r < 1.0 && r > 1e-4) {
                double f = str >= 0 ? pow(r, 1.0 + str*1.4)/r : pow(r, 1.0/(1.0 - str*1.4))/r;
                sx = cx + dx*f*maxR; sy = cy + dy*f*maxR;
            }
            memcpy(dst->rgba + y*dst->stride + x*4,
                   src->rgba + clampi((int)(sy+0.5),0,src->height-1)*src->stride + clampi((int)(sx+0.5),0,src->width-1)*4, 4);
        }
    }
    return dst;
}

XLImage *xl_clone_heal(const XLImage *src, int sx, int sy, int dx, int dy, int radius, bool healing) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    int r = radius < 2 ? 2 : radius, ox = sx - dx, oy = sy - dy;
    double dR = 0, dG = 0, dB = 0;
    if (healing) {
        double sR=0,sG=0,sB=0,tR=0,tG=0,tB=0; int cnt=0;
        for (int py = -r-2; py <= r+2; py++)
            for (int px = -r-2; px <= r+2; px++) {
                double d = sqrt((double)(px*px+py*py));
                if (d < r*0.8 || d > r+2) continue;
                int tx=dx+px, ty=dy+py, fx=tx+ox, fy=ty+oy;
                if (tx<0||tx>=src->width||ty<0||ty>=src->height||fx<0||fx>=src->width||fy<0||fy>=src->height) continue;
                const uint8_t *tp = src->rgba + ty*src->stride + tx*4, *sp = src->rgba + fy*src->stride + fx*4;
                tR+=tp[0]; tG+=tp[1]; tB+=tp[2]; sR+=sp[0]; sG+=sp[1]; sB+=sp[2]; cnt++;
            }
        if (cnt > 0) { dR=(tR-sR)/cnt; dG=(tG-sG)/cnt; dB=(tB-sB)/cnt; }
    }
    for (int py = -r; py <= r; py++) {
        int ty = dy + py, fy = ty + oy;
        if (ty<0||ty>=src->height||fy<0||fy>=src->height) continue;
        for (int px = -r; px <= r; px++) {
            int tx = dx + px, fx = tx + ox;
            if (tx<0||tx>=src->width||fx<0||fx>=src->width) continue;
            double nd = sqrt((double)(px*px + py*py)) / r;
            if (nd > 1.0) continue;
            double a = nd <= 0.5 ? 1.0 : cos((nd - 0.5) * M_PI);
            const uint8_t *op = src->rgba + ty*src->stride + tx*4, *sp = src->rgba + fy*src->stride + fx*4;
            uint8_t *dp = dst->rgba + ty*dst->stride + tx*4;
            dp[0] = clamp8(op[0]*(1-a) + (sp[0]+dR)*a);
            dp[1] = clamp8(op[1]*(1-a) + (sp[1]+dG)*a);
            dp[2] = clamp8(op[2]*(1-a) + (sp[2]+dB)*a);
        }
    }
    return dst;
}

XLImage *xl_redeye_remove(const XLImage *src, int x, int y, int w, int h) {
    if (!src) return NULL;
    XLImage *dst = xl_img_clone(src);
    double rx = w*0.5 < 2 ? 2 : w*0.5, ry = h*0.5 < 2 ? 2 : h*0.5, cx = x+rx, cy = y+ry;
    for (int py = clampi(y,0,src->height-1); py <= clampi(y+h,0,src->height-1); py++) {
        double ny = (py - cy) / ry;
        for (int px = clampi(x,0,src->width-1); px <= clampi(x+w,0,src->width-1); px++) {
            double nx = (px - cx) / rx, d2 = nx*nx + ny*ny;
            if (d2 > 1.0) continue;
            uint8_t *p = dst->rgba + py*dst->stride + px*4;
            double r = p[0], g = p[1], b = p[2];
            if (r > 230 && g > 215 && b > 215) continue;
            double gb = (g + b) * 0.5, ratio = r / (gb < 1 ? 1 : gb);
            if (ratio > 1.45 && r > 60) {
                double s = (ratio - 1.45) * 1.4; if (s < 0.25) s = 0.25; if (s > 1.0) s = 1.0;
                s *= (1.0 - d2 * d2);
                double dark = gb * 0.7;
                p[0] = clamp8(r*(1-s) + dark*s);
                p[1] = clamp8(g*(1-s*0.35) + dark*s*0.35);
                p[2] = clamp8(b*(1-s*0.35) + dark*s*0.35);
            }
        }
    }
    return dst;
}

void xl_histogram(const XLImage *img, XLHistogram *h) {
    memset(h, 0, sizeof(*h));
    if (!img || !img->rgba) return;
    uint8_t *seen = (uint8_t *)calloc(1u << 21, 1);
    int64_t tot = (int64_t)img->width * (int64_t)img->height, lsum = 0;
    int uniq = 0;
    const uint8_t *p = img->rgba;
    for (int64_t i = 0; i < tot; i++, p += 4) {
        uint8_t r = p[0], g = p[1], b = p[2];
        h->red[r]++; h->green[g]++; h->blue[b]++;
        int y = clampi((int)(0.299*r + 0.587*g + 0.114*b), 0, 255);
        h->lum[y]++; lsum += y;
        if (seen) {
            uint32_t k = ((uint32_t)r << 16) | ((uint32_t)g << 8) | b;
            uint8_t mask = (uint8_t)(1u << (k & 7));
            if (!(seen[k >> 3] & mask)) { seen[k >> 3] |= mask; uniq++; }
        }
    }
    free(seen);
    int mx = 1;
    for (int i = 0; i < 256; i++) {
        if (h->red[i]>mx) mx=h->red[i]; if (h->green[i]>mx) mx=h->green[i];
        if (h->blue[i]>mx) mx=h->blue[i]; if (h->lum[i]>mx) mx=h->lum[i];
    }
    h->max_count = mx; h->unique_colors = uniq; h->total_pixels = tot;
    h->mean_lum = tot > 0 ? (double)lsum / tot : 0.0;
}

bool xl_stage_file(const char *path, char *tmp, size_t cap) {
    struct stat st;
    if (!path || !path[0]) return false;
    if (lstat(path, &st) == 0) {
        if (!S_ISREG(st.st_mode) || access(path, W_OK)) return false;
    } else if (errno != ENOENT) return false;
    int n = snprintf(tmp, cap, "%s.ximage-XXXXXX", path);
    if (n < 0 || (size_t)n >= cap) return false;
    int fd = mkstemp(tmp);
    if (fd < 0) return false;
    if (close(fd)) { unlink(tmp); return false; }
    return true;
}

bool xl_finish_file(const char *tmp, const char *path, bool ok) {
    int fd = open(tmp, O_RDWR);
    struct stat st;
    if (fd < 0) ok = false;
    else {
        if (lstat(path, &st) == 0) {
            if (!S_ISREG(st.st_mode) || fchmod(fd, st.st_mode & 0777)) ok = false;
        } else if (errno != ENOENT) ok = false;
        if (fstat(fd, &st) || st.st_size == 0 || fsync(fd)) ok = false;
        if (close(fd)) ok = false;
    }
    if (ok && rename(tmp, path) == 0) return true;
    unlink(tmp);
    return false;
}

bool xl_is_supported_ext(const char *path) {
    const char *dot = strrchr(path, '.');
    if (!dot) return false;
    static const char *exts[] = {
        ".jpg",".jpeg",".png",".bmp",".gif",".webp",".tif",".tiff",".ico",".tga",
        ".psd",".psb",
        ".heic",".heif",".avif",".svg",".pnm",".ppm",".pgm",".xpm",".jxl",".dng",".cr2",".nef",".arw", NULL
    };
    for (int i = 0; exts[i]; i++) if (strcasecmp(dot, exts[i]) == 0) return true;
    return false;
}

bool xl_is_jpeg(const char *path) {
    const char *dot = strrchr(path, '.');
    return dot && (strcasecmp(dot, ".jpg") == 0 || strcasecmp(dot, ".jpeg") == 0);
}

bool xl_read_jpeg_comment(const char *path, char *out, size_t cap) {
    if (!out || cap == 0) return false;
    out[0] = 0;
    FILE *f = fopen(path, "rb"); if (!f) return false;
    fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
    if (sz < 4) { fclose(f); return false; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf || fread(buf, 1, (size_t)sz, f) != (size_t)sz) { free(buf); fclose(f); return false; }
    fclose(f);
    bool found = false;
    if (buf[0] == 0xFF && buf[1] == 0xD8) {
        size_t pos = 2;
        while (pos + 4 <= (size_t)sz && buf[pos] == 0xFF) {
            while (pos < (size_t)sz && buf[pos] == 0xFF) pos++;
            if (pos >= (size_t)sz) break;
            uint8_t m = buf[pos++];
            if (m == 0xDA || m == 0xD9) break;
            if (m >= 0xD0 && m <= 0xD7) continue;
            int sl = (buf[pos] << 8) | buf[pos + 1];
            if (sl < 2 || pos + (size_t)sl > (size_t)sz) break;
            if (m == 0xFE) {
                size_t cl = (size_t)(sl - 2); if (cl >= cap) cl = cap - 1;
                memcpy(out, buf + pos + 2, cl); out[cl] = 0; found = true; break;
            }
            pos += (size_t)sl;
        }
    }
    free(buf);
    return found;
}

bool xl_write_jpeg_comment_lossless(const char *path, const char *comment) {
    if (!xl_is_jpeg(path)) return false;
    FILE *f = fopen(path, "rb"); if (!f) return false;
    fseek(f, 0, SEEK_END); long sz = ftell(f); fseek(f, 0, SEEK_SET);
    if (sz < 4) { fclose(f); return false; }
    uint8_t *buf = (uint8_t *)malloc((size_t)sz);
    if (!buf || fread(buf, 1, (size_t)sz, f) != (size_t)sz) { free(buf); fclose(f); return false; }
    fclose(f);
    if (buf[0] != 0xFF || buf[1] != 0xD8) { free(buf); return false; }

    size_t clen = comment ? strlen(comment) : 0; if (clen > 65533) clen = 65533;
    uint8_t *out = (uint8_t *)malloc((size_t)sz + clen + 16);
    if (!out) { free(buf); return false; }
    size_t op = 0, pos = 2; bool wrote = false;
    out[op++] = 0xFF; out[op++] = 0xD8;
    while (pos < (size_t)sz) {
        if (buf[pos] != 0xFF) {
            if (!wrote && clen > 0) {
                uint16_t sl = (uint16_t)(clen + 2);
                out[op++]=0xFF; out[op++]=0xFE; out[op++]=(uint8_t)(sl>>8); out[op++]=(uint8_t)(sl&0xFF);
                memcpy(out+op, comment, clen); op+=clen; wrote=true;
            }
            memcpy(out+op, buf+pos, (size_t)sz - pos); op += (size_t)sz - pos; break;
        }
        size_t ms = pos;
        while (pos < (size_t)sz && buf[pos] == 0xFF) pos++;
        if (pos >= (size_t)sz) { memcpy(out+op, buf+ms, (size_t)sz - ms); op += (size_t)sz - ms; break; }
        uint8_t m = buf[pos++];
        if (m == 0xDA || m == 0xD9) {
            if (!wrote && clen > 0) {
                uint16_t sl = (uint16_t)(clen + 2);
                out[op++]=0xFF; out[op++]=0xFE; out[op++]=(uint8_t)(sl>>8); out[op++]=(uint8_t)(sl&0xFF);
                memcpy(out+op, comment, clen); op+=clen; wrote=true;
            }
            memcpy(out+op, buf+ms, (size_t)sz - ms); op += (size_t)sz - ms; break;
        }
        if (m >= 0xD0 && m <= 0xD7) { memcpy(out+op, buf+ms, pos - ms); op += pos - ms; continue; }
        if (pos + 2 > (size_t)sz) { free(out); free(buf); return false; }
        int sl = (buf[pos] << 8) | buf[pos + 1]; size_t end = pos + (size_t)sl;
        if (sl < 2 || end > (size_t)sz) { memcpy(out+op, buf+ms, (size_t)sz - ms); op += (size_t)sz - ms; break; }
        if (m == 0xFE) {
            if (!wrote && clen > 0) {
                uint16_t nsl = (uint16_t)(clen + 2);
                out[op++]=0xFF; out[op++]=0xFE; out[op++]=(uint8_t)(nsl>>8); out[op++]=(uint8_t)(nsl&0xFF);
                memcpy(out+op, comment, clen); op+=clen; wrote=true;
            }
        } else { memcpy(out+op, buf+ms, end - ms); op += end - ms; }
        pos = end;
    }
    free(buf);
    char tmp[PATH_MAX];
    if (!xl_stage_file(path, tmp, sizeof(tmp))) { free(out); return false; }
    FILE *wf = fopen(tmp, "wb");
    bool ok = wf && fwrite(out, 1, op, wf) == op;
    if (wf && fclose(wf)) ok = false;
    free(out);
    return xl_finish_file(tmp, path, ok);
}

void xl_settings_defaults(XLSettings *s) {
    memset(s, 0, sizeof(*s));
    s->theme_mode = XTHEME_SYSTEM;
    s->auto_update_enabled = true;
    s->update_check_interval_hours = 24;
    s->last_update_check_unix = 0;
    snprintf(s->github_owner, sizeof(s->github_owner), "bommerts");
    snprintf(s->github_repo, sizeof(s->github_repo), "xImage");
    s->thumb_size = 160;
    s->show_folders = true;
    s->magnifier_enabled = true;
    s->magnifier_size = 280;
    s->magnifier_zoom = 2.5;
    s->single_click_actual = true;
    s->esc_to_exit = true;
    s->default_jpeg_quality = 90;
    snprintf(s->external_editor, sizeof(s->external_editor), "gimp");
    const char *home = getenv("HOME");
    snprintf(s->last_folder, sizeof(s->last_folder), "%s/Pictures", home ? home : "/tmp");
    s->win_w = 1340; s->win_h = 840;
}

static void mkdir_p(const char *dir) {
    char tmp[1024]; snprintf(tmp, sizeof(tmp), "%s", dir);
    for (char *p = tmp + 1; *p; p++) {
        if (*p == '/') { *p = 0; mkdir(tmp, 0755); *p = '/'; }
    }
    mkdir(tmp, 0755);
}

void xl_settings_data_dir(char *out, size_t cap, const char *override_app_dir) {
    if (override_app_dir && override_app_dir[0]) {
        char marker[1200]; snprintf(marker, sizeof(marker), "%s/portable.txt", override_app_dir);
        if (access(marker, F_OK) == 0) {
            snprintf(out, cap, "%s/PortableData", override_app_dir);
            mkdir_p(out);
            return;
        }
    }
    const char *home = getenv("HOME");
#ifdef __APPLE__
    snprintf(out, cap, "%s/Library/Application Support/xImage", home ? home : "/tmp");
#else
    const char *xdg = getenv("XDG_CONFIG_HOME");
    if (xdg && xdg[0]) snprintf(out, cap, "%s/xImage", xdg);
    else snprintf(out, cap, "%s/.config/xImage", home ? home : "/tmp");
#endif
    mkdir_p(out);
}

void xl_settings_load(XLSettings *s, const char *override_data_dir) {
    xl_settings_defaults(s);
    char dir[1024], ini[1200];
    if (override_data_dir && override_data_dir[0]) snprintf(dir, sizeof(dir), "%s", override_data_dir);
    else xl_settings_data_dir(dir, sizeof(dir), NULL);
    snprintf(ini, sizeof(ini), "%s/xImage.ini", dir);
    FILE *f = fopen(ini, "r"); if (!f) return;
    char line[1200];
    while (fgets(line, sizeof(line), f)) {
        char *eq = strchr(line, '='); if (!eq) continue;
        *eq = 0; char *k = line, *v = eq + 1;
        size_t vl = strlen(v); while (vl > 0 && (v[vl-1] == '\n' || v[vl-1] == '\r')) v[--vl] = 0;
        if (strcmp(k, "ThemeMode") == 0) s->theme_mode = (XThemeMode)atoi(v);
        else if (strcmp(k, "AutoUpdate") == 0) s->auto_update_enabled = atoi(v) != 0;
        else if (strcmp(k, "UpdateIntervalHours") == 0) {
            int ih = atoi(v);
            if (ih < 0) ih = 24;
            if (ih > 8760) ih = 8760;
            s->update_check_interval_hours = ih;
        }
        else if (strcmp(k, "LastUpdateCheck") == 0) s->last_update_check_unix = (int64_t)strtoll(v, NULL, 10);
        else if (strcmp(k, "GitHubOwner") == 0) snprintf(s->github_owner, sizeof(s->github_owner), "%s", v);
        else if (strcmp(k, "GitHubRepo") == 0) snprintf(s->github_repo, sizeof(s->github_repo), "%s", v);
        else if (strcmp(k, "ThumbSize") == 0) s->thumb_size = clampi(atoi(v), 96, 280);
        else if (strcmp(k, "ShowFolders") == 0) s->show_folders = atoi(v) != 0;
        else if (strcmp(k, "LastFolder") == 0) snprintf(s->last_folder, sizeof(s->last_folder), "%s", v);
        else if (strcmp(k, "HasWinPlacement") == 0) s->has_win_placement = atoi(v) != 0;
        else if (strcmp(k, "WinX") == 0) s->win_x = atoi(v);
        else if (strcmp(k, "WinY") == 0) s->win_y = atoi(v);
        else if (strcmp(k, "WinW") == 0) s->win_w = clampi(atoi(v), 640, 7680);
        else if (strcmp(k, "WinH") == 0) s->win_h = clampi(atoi(v), 420, 4320);
        else if (strcmp(k, "WinMax") == 0) s->win_maximized = atoi(v) != 0;
        else if (strcmp(k, "EscToExit") == 0) s->esc_to_exit = atoi(v) != 0;
        else if (strcmp(k, "ExtEditor") == 0) snprintf(s->external_editor, sizeof(s->external_editor), "%s", v);
    }
    fclose(f);
}

void xl_settings_save(const XLSettings *s, const char *override_data_dir) {
    char dir[1024], ini[1200];
    if (override_data_dir && override_data_dir[0]) { snprintf(dir, sizeof(dir), "%s", override_data_dir); mkdir_p(dir); }
    else xl_settings_data_dir(dir, sizeof(dir), NULL);
    snprintf(ini, sizeof(ini), "%s/xImage.ini", dir);
    FILE *f = fopen(ini, "w"); if (!f) return;
    fprintf(f, "ThemeMode=%d\nAutoUpdate=%d\nUpdateIntervalHours=%d\nLastUpdateCheck=%lld\nGitHubOwner=%s\nGitHubRepo=%s\nThumbSize=%d\nShowFolders=%d\nLastFolder=%s\n",
            (int)s->theme_mode, s->auto_update_enabled ? 1 : 0, s->update_check_interval_hours,
            (long long)s->last_update_check_unix, s->github_owner, s->github_repo,
            s->thumb_size, s->show_folders ? 1 : 0, s->last_folder);
    fprintf(f, "HasWinPlacement=%d\nWinX=%d\nWinY=%d\nWinW=%d\nWinH=%d\nWinMax=%d\nEscToExit=%d\nExtEditor=%s\n",
            s->has_win_placement ? 1 : 0, s->win_x, s->win_y, s->win_w, s->win_h, s->win_maximized ? 1 : 0,
            s->esc_to_exit ? 1 : 0, s->external_editor);
    fclose(f);
}

void xl_meta_get(const char *data_dir, const char *file_path, bool *tagged, int *rating) {
    if (tagged) *tagged = false; if (rating) *rating = 0;
    char db[1024]; snprintf(db, sizeof(db), "%s/meta.tsv", data_dir);
    FILE *f = fopen(db, "r"); if (!f) return;
    char line[1200];
    while (fgets(line, sizeof(line), f)) {
        int t = 0, r = 0; char p[1024] = {0};
        if (sscanf(line, "%d\t%d\t%1023[^\r\n]", &t, &r, p) == 3 && strcmp(p, file_path) == 0) {
            if (tagged) *tagged = t != 0;
            if (rating) *rating = clampi(r, 0, 5);
        }
    }
    fclose(f);
}

void xl_meta_set(const char *data_dir, const char *file_path, bool tagged, int rating) {
    mkdir_p(data_dir);
    char db[1024]; snprintf(db, sizeof(db), "%s/meta.tsv", data_dir);
    FILE *f = fopen(db, "a"); if (!f) return;
    fprintf(f, "%d\t%d\t%s\n", tagged ? 1 : 0, clampi(rating, 0, 5), file_path);
    fclose(f);
}

void xl_expand_rename_template(const char *tmpl, const char *file_path, int seq, char *out, size_t cap) {
    const char *base = strrchr(file_path, '/'); base = base ? base + 1 : file_path;
    char stem[256]; snprintf(stem, sizeof(stem), "%s", base);
    char *dot = strrchr(stem, '.'); if (dot) *dot = 0;
    time_t now = time(NULL); struct tm tm_val; localtime_r(&now, &tm_val);
    size_t pos = 0;
    for (size_t i = 0; tmpl[i] && pos + 1 < cap; ) {
        if (tmpl[i] == '$' && tmpl[i+1]) {
            char c = (char)toupper((unsigned char)tmpl[i+1]), tok[256] = {0};
            if (c == 'N') snprintf(tok, sizeof(tok), "%s", stem);
            else if (c == 'Y') snprintf(tok, sizeof(tok), "%04d", tm_val.tm_year + 1900);
            else if (c == 'M') snprintf(tok, sizeof(tok), "%02d", tm_val.tm_mon + 1);
            else if (c == 'D') snprintf(tok, sizeof(tok), "%02d", tm_val.tm_mday);
            for (size_t k = 0; tok[k] && pos + 1 < cap; k++) out[pos++] = tok[k];
            i += 2;
        } else if (tmpl[i] == '#') {
            int h = 0; while (tmpl[i] == '#') { h++; i++; }
            char num[32]; snprintf(num, sizeof(num), "%0*d", h, seq);
            for (size_t k = 0; num[k] && pos + 1 < cap; k++) out[pos++] = num[k];
        } else out[pos++] = tmpl[i++];
    }
    out[pos] = 0;
}

int xl_transition_count(void) { return 156; }

const char *xl_transition_name(int idx) {
    static char buf[64];
    static const char *cats[] = { "Fade", "Wipe", "Slide", "Push", "Zoom", "Blinds", "Iris", "Split", "Mosaic", "Radial", "Rotate" };
    if (idx < 0 || idx >= 156) idx = 0;
    snprintf(buf, sizeof(buf), "#%03d %s Effect %d", idx + 1, cats[idx % 11], (idx / 11) + 1);
    return buf;
}

static bool jstr(const char *json, const char *key, char *out, size_t cap) {
    char pat[128]; snprintf(pat, sizeof(pat), "\"%s\"", key);
    const char *p = strstr(json, pat); if (!p) return false;
    p += strlen(pat); while (*p == ' ' || *p == ':' || *p == '\t') p++;
    if (*p != '"') return false; p++;
    size_t n = 0;
    while (*p && *p != '"' && n + 1 < cap) { if (*p == '\\' && p[1]) p++; out[n++] = *p++; }
    out[n] = 0;
    return true;
}

bool xl_update_should_check(bool enabled, int interval_hours, int64_t last_check_unix, int64_t now_unix, bool is_startup) {
    if (!enabled) return false;
    if (interval_hours <= 0) return is_startup; /* 0 = check on every launch */
    if (last_check_unix <= 0) return true;      /* never checked yet */
    if (now_unix < last_check_unix) return true; /* system clock moved backward */
    return (now_unix - last_check_unix) >= (int64_t)interval_hours * 3600;
}

bool xl_parse_github_release(const char *json, int cur_maj, int cur_min, int cur_pat, XLUpdateRelease *out) {
    if (!json || !out) return false;
    memset(out, 0, sizeof(*out));
    if (!jstr(json, "tag_name", out->tag_name, sizeof(out->tag_name))) return false;
    jstr(json, "html_url", out->html_url, sizeof(out->html_url));
    const char *t = out->tag_name; while (*t == 'v' || *t == 'V') t++;
    sscanf(t, "%d.%d.%d", &out->major, &out->minor, &out->patch);
    out->update_available = (out->major != cur_maj) ? (out->major > cur_maj)
                          : (out->minor != cur_min ? out->minor > cur_min : out->patch > cur_pat);
    const char *scan = strstr(json, "\"assets\"");
    while (scan && (scan = strstr(scan, "\"browser_download_url\"")) != NULL) {
        char u[512] = {0};
        if (jstr(scan, "browser_download_url", u, sizeof(u))) {
            const char *sl = strrchr(u, '/');
            if (strstr(u, ".deb") && !out->deb_url[0]) {
                snprintf(out->deb_url, sizeof(out->deb_url), "%s", u);
                snprintf(out->deb_name, sizeof(out->deb_name), "%s", sl ? sl + 1 : "ximage.deb");
            } else if (strstr(u, ".dmg") && !out->dmg_url[0]) {
                snprintf(out->dmg_url, sizeof(out->dmg_url), "%s", u);
                snprintf(out->dmg_name, sizeof(out->dmg_name), "%s", sl ? sl + 1 : "xImage.dmg");
            }
        }
        scan += 22;
    }
    return true;
}
