#ifndef _DARWIN_C_SOURCE
#define _DARWIN_C_SOURCE
#endif
#include "linux/ximage_linux_core.h"

#include <objc/objc.h>
#include <objc/runtime.h>
#include <objc/message.h>
#include <CoreFoundation/CoreFoundation.h>
#include <CoreGraphics/CoreGraphics.h>
#include <ImageIO/ImageIO.h>
#include <dispatch/dispatch.h>
#include <curl/curl.h>

#include <dirent.h>
#include <limits.h>
#include <math.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#define MAC_MAX_THUMB_WORKERS 8

/* AppKit global string constants (linked from -framework Cocoa) */
extern id const NSFontAttributeName;
extern id const NSForegroundColorAttributeName;
extern id const NSAppearanceNameAqua;
extern id const NSAppearanceNameDarkAqua;

#if defined(__aarch64__)
#define OBJC_BOOL_ENC "B"
#else
#define OBJC_BOOL_ENC "c"
#endif

/* AppKit numeric constants (ABI-stable across macOS) */
enum {
    X_NS_ACTIVATION_POLICY_REGULAR = 0,
    X_NS_WIN_TITLED                = 1UL << 0,
    X_NS_WIN_CLOSABLE              = 1UL << 1,
    X_NS_WIN_MINIATURIZABLE        = 1UL << 2,
    X_NS_WIN_RESIZABLE             = 1UL << 3,
    X_NS_WIN_FULLSCREEN            = 1UL << 14,
    X_NS_BACKING_BUFFERED          = 2UL,
    X_NS_BEZEL_ROUNDED             = 1UL,
    X_NS_BUTTON_MOMENTARY          = 7UL,
    X_NS_COLL_FULLSCREEN_PRIMARY   = 1UL << 7,
    X_NS_MODAL_OK                  = 1L,
    X_NS_ALERT_FIRST_BUTTON        = 1000L,
    X_NS_MOD_COMMAND               = 1UL << 20
};

/* macOS hardware virtual key codes */
enum {
    X_VK_RETURN    = 36,
    X_VK_SPACE     = 49,
    X_VK_BACKSPACE = 51,
    X_VK_ESCAPE    = 53,
    X_VK_KP_ENTER  = 76,
    X_VK_F11       = 103,
    X_VK_HOME      = 115,
    X_VK_PAGEUP    = 116,
    X_VK_END       = 119,
    X_VK_PAGEDOWN  = 121,
    X_VK_LEFT      = 123,
    X_VK_RIGHT     = 124,
    X_VK_DOWN      = 125,
    X_VK_UP        = 126,
    X_VK_EQUAL     = 24,
    X_VK_MINUS     = 27,
    X_VK_KP_PLUS   = 69,
    X_VK_KP_MINUS  = 78,
    X_VK_L         = 37,
    X_VK_R         = 15
};

/* ==================== Typed objc_msgSend Helpers (arm64 + x86_64 safe) ==================== */

static inline id cls_id(const char *name) {
    return (id)objc_getClass(name);
}

static inline SEL sel(const char *name) {
    return sel_registerName(name);
}

static inline id msg_id(id o, const char *s) {
    return ((id (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline id msg_id_id(id o, const char *s, id a) {
    return ((id (*)(id, SEL, id))objc_msgSend)(o, sel(s), a);
}

static inline id msg_id_str(id o, const char *s, const char *a) {
    return ((id (*)(id, SEL, const char *))objc_msgSend)(o, sel(s), a);
}

static inline id msg_id_dbl(id o, const char *s, double a) {
    return ((id (*)(id, SEL, double))objc_msgSend)(o, sel(s), a);
}

static inline id msg_id_ulong(id o, const char *s, unsigned long a) {
    return ((id (*)(id, SEL, unsigned long))objc_msgSend)(o, sel(s), a);
}

static inline id msg_id_rect(id o, const char *s, CGRect r) {
    return ((id (*)(id, SEL, CGRect))objc_msgSend)(o, sel(s), r);
}

static inline void msg_void(id o, const char *s) {
    ((void (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline void msg_void_id(id o, const char *s, id a) {
    ((void (*)(id, SEL, id))objc_msgSend)(o, sel(s), a);
}

static inline void msg_void_id_id(id o, const char *s, id a, id b) {
    ((void (*)(id, SEL, id, id))objc_msgSend)(o, sel(s), a, b);
}

static inline void msg_void_bool(id o, const char *s, BOOL a) {
    ((void (*)(id, SEL, BOOL))objc_msgSend)(o, sel(s), a);
}

static inline void msg_void_sel(id o, const char *s, SEL a) {
    ((void (*)(id, SEL, SEL))objc_msgSend)(o, sel(s), a);
}

static inline void msg_void_ulong(id o, const char *s, unsigned long a) {
    ((void (*)(id, SEL, unsigned long))objc_msgSend)(o, sel(s), a);
}

static inline void msg_void_long(id o, const char *s, long a) {
    ((void (*)(id, SEL, long))objc_msgSend)(o, sel(s), a);
}

static inline void msg_void_rect(id o, const char *s, CGRect r) {
    ((void (*)(id, SEL, CGRect))objc_msgSend)(o, sel(s), r);
}

static inline void msg_void_rect_id(id o, const char *s, CGRect r, id a) {
    ((void (*)(id, SEL, CGRect, id))objc_msgSend)(o, sel(s), r, a);
}

static inline void msg_void_size(id o, const char *s, CGSize sz) {
    ((void (*)(id, SEL, CGSize))objc_msgSend)(o, sel(s), sz);
}

static inline BOOL msg_bool(id o, const char *s) {
    return ((BOOL (*)(id, SEL))objc_msgSend)(o, sel(s));
}
static inline BOOL msg_bool_id(id o, const char *s, id a) {
    return ((BOOL (*)(id, SEL, id))objc_msgSend)(o, sel(s), a);
}

static inline BOOL msg_bool_long(id o, const char *s, long a) {
    return ((BOOL (*)(id, SEL, long))objc_msgSend)(o, sel(s), a);
}

static inline BOOL msg_bool_rect(id o, const char *s, CGRect r) {
    return ((BOOL (*)(id, SEL, CGRect))objc_msgSend)(o, sel(s), r);
}

static inline long msg_long(id o, const char *s) {
    return ((long (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline unsigned long msg_ulong(id o, const char *s) {
    return ((unsigned long (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline unsigned short msg_ushort(id o, const char *s) {
    return ((unsigned short (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline double msg_dbl(id o, const char *s) {
    return ((double (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline void *msg_ptr(id o, const char *s) {
    return ((void *(*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline const char *msg_cstr(id o, const char *s) {
    return ((const char *(*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline CGPoint msg_point(id o, const char *s) {
    return ((CGPoint (*)(id, SEL))objc_msgSend)(o, sel(s));
}

static inline CGPoint msg_point_pt_id(id o, const char *s, CGPoint pt, id v) {
    return ((CGPoint (*)(id, SEL, CGPoint, id))objc_msgSend)(o, sel(s), pt, v);
}

static inline CGRect msg_rect(id o, const char *s) {
#if defined(__x86_64__)
    return ((CGRect (*)(id, SEL))objc_msgSend_stret)(o, sel(s));
#else
    return ((CGRect (*)(id, SEL))objc_msgSend)(o, sel(s));
#endif
}

static inline id ns_str(const char *utf8) {
    return msg_id_str(cls_id("NSString"), "stringWithUTF8String:", utf8 ? utf8 : "");
}

static inline id ns_color(double r, double g, double b, double a) {
    return ((id (*)(id, SEL, double, double, double, double))objc_msgSend)(
        cls_id("NSColor"), sel("colorWithSRGBRed:green:blue:alpha:"), r, g, b, a);
}

static inline id pool_push(void) {
    return msg_id(msg_id(cls_id("NSAutoreleasePool"), "alloc"), "init");
}

static inline void pool_pop(id pool) {
    if (pool) msg_void(pool, "drain");
}

/* ==================== Application State ==================== */

typedef struct {
    char *path;
    char *name;
    CGImageRef thumb;
    int thumb_state; /* 0=none, 1=loading, 2=ready */
} MacThumbItem;

typedef struct {
    XLSettings settings;
    char data_dir[1024];
    char current_folder[1024];
    char current_file[1024];
    char pending_open_path[1024];
    bool launched;

    id app;
    id delegate;
    id window;
    id content_view;
    id toolbar_view;
    id addr_field;
    id theme_btn;
    id auto_upd_menu_item;
    id upd_freq_items[7];
    bool update_check_inflight;
    bool update_prompt_open;
    dispatch_source_t update_timer;
    id preview_view;
    id hist_view;
    id scroll_view;
    id thumb_view;
    id status_label;

    XLImage *current;
    CGImageRef current_cg;
    XLImage *undo_stack[XIMAGE_MAX_HISTORY];
    int undo_count, saved_depth;
    XLImage *redo_stack[XIMAGE_MAX_HISTORY];
    int redo_count;
    XLHistogram hist;

    double zoom;
    bool fit_mode;
    bool magnifying;
    double mag_x, mag_y;
    bool fullscreen_mode;

    MacThumbItem *items;
    int item_count;
    int current_idx;

    /* Multi-threaded background thumbnail preloader */
    pthread_mutex_t thumb_mu;
    pthread_cond_t thumb_cv;
    pthread_t thumb_threads[MAC_MAX_THUMB_WORKERS];
    int thumb_worker_count;
    bool thumb_pool_ready;
    bool thumb_stop;
    int thumb_gen;
    int vis_first;
    int vis_last;
    int ring_down;
    int ring_up;
    atomic_int redraw_pending;
} MacApp;

static MacApp g_mac;

/* Forward declarations */
static void layout_views(void);
static void load_folder(const char *folder, const char *select_file);
static void select_file_index(int idx);
static void set_fullscreen_mode(bool enabled);
static void scroll_selected_thumb_visible(void);

/* ==================== Theme Helpers ==================== */

static bool is_macos_dark_effective(void) {
    if (g_mac.settings.theme_mode == XTHEME_DARK) return true;
    if (g_mac.settings.theme_mode == XTHEME_LIGHT) return false;
    if (!g_mac.app) return false;
    id eff = msg_id(g_mac.app, "effectiveAppearance");
    if (!eff) return false;
    id name = msg_id(eff, "name");
    if (!name) return false;
    const char *s = msg_cstr(name, "UTF8String");
    return (s && (strstr(s, "Dark") != NULL || strstr(s, "dark") != NULL));
}

static void apply_macos_theme(void) {
    if (g_mac.window) {
        id app_appearance = nil;
        if (g_mac.settings.theme_mode == XTHEME_LIGHT) {
            app_appearance = msg_id_id(cls_id("NSAppearance"), "appearanceNamed:", NSAppearanceNameAqua);
        } else if (g_mac.settings.theme_mode == XTHEME_DARK) {
            app_appearance = msg_id_id(cls_id("NSAppearance"), "appearanceNamed:", NSAppearanceNameDarkAqua);
        }
        msg_void_id(g_mac.window, "setAppearance:", app_appearance);
    }
    if (g_mac.theme_btn) {
        const char *lbl = g_mac.settings.theme_mode == XTHEME_LIGHT ? "Light"
                        : (g_mac.settings.theme_mode == XTHEME_DARK ? "Dark" : "System");
        msg_void_id(g_mac.theme_btn, "setTitle:", ns_str(lbl));
    }
    if (g_mac.preview_view) msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
    if (g_mac.hist_view) msg_void_bool(g_mac.hist_view, "setNeedsDisplay:", YES);
    if (g_mac.thumb_view) msg_void_bool(g_mac.thumb_view, "setNeedsDisplay:", YES);
}

/* ==================== CoreGraphics / ImageIO <-> XLImage ==================== */

static void cg_release_malloc(void *info, const void *data, size_t size) {
    (void)info; (void)size;
    free((void *)data);
}

static CGImageRef xl_to_cgimage(const XLImage *im) {
    if (!im || !im->rgba || im->width <= 0 || im->height <= 0) return NULL;
    size_t bytes = (size_t)im->stride * (size_t)im->height;
    uint8_t *buf = (uint8_t *)malloc(bytes);
    if (!buf) return NULL;

    /* Premultiply alpha for CoreGraphics RGBA8 */
    for (size_t i = 0; i < bytes; i += 4) {
        uint8_t a = im->rgba[i + 3];
        if (a == 255) {
            buf[i]     = im->rgba[i];
            buf[i + 1] = im->rgba[i + 1];
            buf[i + 2] = im->rgba[i + 2];
            buf[i + 3] = 255;
        } else if (a == 0) {
            buf[i] = buf[i + 1] = buf[i + 2] = buf[i + 3] = 0;
        } else {
            buf[i]     = (uint8_t)((im->rgba[i]     * a + 127) / 255);
            buf[i + 1] = (uint8_t)((im->rgba[i + 1] * a + 127) / 255);
            buf[i + 2] = (uint8_t)((im->rgba[i + 2] * a + 127) / 255);
            buf[i + 3] = a;
        }
    }

    CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
    CGDataProviderRef prov = CGDataProviderCreateWithData(NULL, buf, bytes, cg_release_malloc);
    CGBitmapInfo info = (CGBitmapInfo)kCGImageAlphaPremultipliedLast | (CGBitmapInfo)kCGBitmapByteOrder32Big;
    CGImageRef cg = CGImageCreate((size_t)im->width, (size_t)im->height, 8, 32, (size_t)im->stride,
                                  cs, info, prov, NULL, true, kCGRenderingIntentDefault);
    CGDataProviderRelease(prov);
    CGColorSpaceRelease(cs);
    return cg;
}

static XLImage *apply_exif_orientation(XLImage *im, int orient) {
    if (!im || orient <= 1 || orient > 8) return im;
    XLImage *out = im;
    XLImage *tmp = NULL;
    switch (orient) {
        case 2: tmp = xl_flip_h(out); xl_img_free(out); out = tmp; break;
        case 3: tmp = xl_rotate90(out, 2); xl_img_free(out); out = tmp; break;
        case 4: tmp = xl_flip_v(out); xl_img_free(out); out = tmp; break;
        case 5: tmp = xl_rotate90(out, 1); xl_img_free(out); out = xl_flip_h(tmp); xl_img_free(tmp); break;
        case 6: tmp = xl_rotate90(out, 1); xl_img_free(out); out = tmp; break;
        case 7: tmp = xl_rotate90(out, 3); xl_img_free(out); out = xl_flip_h(tmp); xl_img_free(tmp); break;
        case 8: tmp = xl_rotate90(out, 3); xl_img_free(out); out = tmp; break;
        default: break;
    }
    return out;
}

static XLImage *load_file_mac(const char *path) {
    if (!path || !path[0]) return NULL;
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), false);
    if (!url) return NULL;

    CGImageSourceRef src = CGImageSourceCreateWithURL(url, NULL);
    CFRelease(url);
    if (!src) return NULL;

    int orient = 1;
    CFDictionaryRef props = CGImageSourceCopyPropertiesAtIndex(src, 0, NULL);
    if (props) {
        CFTypeRef val = CFDictionaryGetValue(props, kCGImagePropertyOrientation);
        if (val && CFGetTypeID(val) == CFNumberGetTypeID()) {
            CFNumberGetValue((CFNumberRef)val, kCFNumberIntType, &orient);
        }
        CFRelease(props);
    }

    CGImageRef cg = CGImageSourceCreateImageAtIndex(src, 0, NULL);
    CFRelease(src);
    if (!cg) return NULL;

    int w = (int)CGImageGetWidth(cg);
    int h = (int)CGImageGetHeight(cg);
    XLImage *im = xl_img_create(w, h);
    if (im) {
        CGColorSpaceRef cs = CGColorSpaceCreateDeviceRGB();
        CGBitmapInfo info = (CGBitmapInfo)kCGImageAlphaPremultipliedLast | (CGBitmapInfo)kCGBitmapByteOrder32Big;
        CGContextRef ctx = CGBitmapContextCreate(im->rgba, (size_t)w, (size_t)h, 8, (size_t)im->stride, cs, info);
        CGColorSpaceRelease(cs);
        if (ctx) {
            CGContextDrawImage(ctx, CGRectMake(0, 0, (CGFloat)w, (CGFloat)h), cg);
            CGContextRelease(ctx);
            /* Unpremultiply alpha */
            size_t bytes = (size_t)im->stride * (size_t)h;
            for (size_t i = 0; i < bytes; i += 4) {
                uint8_t a = im->rgba[i + 3];
                if (a > 0 && a < 255) {
                    int r = (im->rgba[i]     * 255 + a / 2) / a;
                    int g = (im->rgba[i + 1] * 255 + a / 2) / a;
                    int b = (im->rgba[i + 2] * 255 + a / 2) / a;
                    im->rgba[i]     = (uint8_t)(r > 255 ? 255 : r);
                    im->rgba[i + 1] = (uint8_t)(g > 255 ? 255 : g);
                    im->rgba[i + 2] = (uint8_t)(b > 255 ? 255 : b);
                }
            }
        }
    }
    CGImageRelease(cg);
    return apply_exif_orientation(im, orient);
}

static CGImageRef load_thumb_cg(const char *path, int max_px) {
    if (!path || !path[0]) return NULL;
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, (CFIndex)strlen(path), false);
    if (!url) return NULL;
    CGImageSourceRef src = CGImageSourceCreateWithURL(url, NULL);
    CFRelease(url);
    if (!src) return NULL;

    CFNumberRef max_num = CFNumberCreate(NULL, kCFNumberIntType, &max_px);
    /* Fast path: use embedded EXIF thumbnail when available and large enough */
    const void *fast_keys[4] = {
        kCGImageSourceCreateThumbnailFromImageIfAbsent,
        kCGImageSourceCreateThumbnailWithTransform,
        kCGImageSourceShouldCacheImmediately,
        kCGImageSourceThumbnailMaxPixelSize
    };
    const void *fast_vals[4] = { kCFBooleanTrue, kCFBooleanTrue, kCFBooleanTrue, max_num };
    CFDictionaryRef fast_opts = CFDictionaryCreate(NULL, fast_keys, fast_vals, 4, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CGImageRef thumb = CGImageSourceCreateThumbnailAtIndex(src, 0, fast_opts);
    CFRelease(fast_opts);

    if (thumb && (CGImageGetWidth(thumb) < 64 || CGImageGetHeight(thumb) < 64)) {
        CGImageRelease(thumb);
        thumb = NULL;
    }
    if (!thumb) {
        const void *keys[4] = {
            kCGImageSourceCreateThumbnailFromImageAlways,
            kCGImageSourceCreateThumbnailWithTransform,
            kCGImageSourceShouldCacheImmediately,
            kCGImageSourceThumbnailMaxPixelSize
        };
        const void *vals[4] = { kCFBooleanTrue, kCFBooleanTrue, kCFBooleanTrue, max_num };
        CFDictionaryRef opts = CFDictionaryCreate(NULL, keys, vals, 4, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
        thumb = CGImageSourceCreateThumbnailAtIndex(src, 0, opts);
        CFRelease(opts);
    }

    CFRelease(max_num);
    CFRelease(src);
    return thumb;
}

static void mac_redraw_thumbs_main(void *ctx) {
    (void)ctx;
    atomic_store(&g_mac.redraw_pending, 0);
    if (g_mac.thumb_view) {
        msg_void_bool(g_mac.thumb_view, "setNeedsDisplay:", YES);
    }
}

static void mac_update_vis_locked(int first, int last) {
    if (g_mac.item_count <= 0) {
        g_mac.vis_first = 0;
        g_mac.vis_last = 0;
        g_mac.ring_down = 0;
        g_mac.ring_up = -1;
        return;
    }
    if (first < 0) first = 0;
    if (first >= g_mac.item_count) first = g_mac.item_count - 1;
    if (last < first) last = first;
    if (last >= g_mac.item_count) last = g_mac.item_count - 1;
    if (g_mac.vis_first != first || g_mac.vis_last != last) {
        g_mac.vis_first = first;
        g_mac.vis_last = last;
        g_mac.ring_down = last + 1;
        g_mac.ring_up = first - 1;
    }
}

static void *mac_thumb_worker(void *arg) {
    (void)arg;
    for (;;) {
        char path[PATH_MAX] = {0};
        int idx = -1;
        int gen = 0;
        int tsz = 160;

        pthread_mutex_lock(&g_mac.thumb_mu);
        for (;;) {
            if (g_mac.thumb_stop) break;
            gen = g_mac.thumb_gen;
            tsz = g_mac.settings.thumb_size > 32 ? g_mac.settings.thumb_size : 160;
            if (g_mac.item_count > 0 && g_mac.items) {
                int first = g_mac.vis_first;
                int last = g_mac.vis_last;
                if (first < 0) first = 0;
                if (last >= g_mac.item_count) last = g_mac.item_count - 1;

                /* 1. Visible viewport first */
                for (int i = first; i <= last && i < g_mac.item_count; i++) {
                    if (g_mac.items[i].thumb_state == 0) { idx = i; break; }
                }
                /* 2. Outward expanding ring around viewport for instant scroll */
                if (idx < 0) {
                    if (g_mac.ring_up >= g_mac.item_count) g_mac.ring_up = g_mac.item_count - 1;
                    if (g_mac.ring_down < 0) g_mac.ring_down = 0;
                    while (g_mac.ring_down < g_mac.item_count || g_mac.ring_up >= 0) {
                        if (g_mac.ring_down < g_mac.item_count) {
                            int c = g_mac.ring_down++;
                            if (g_mac.items[c].thumb_state == 0) { idx = c; break; }
                        }
                        if (g_mac.ring_up >= 0) {
                            int c = g_mac.ring_up--;
                            if (c < g_mac.item_count && g_mac.items[c].thumb_state == 0) { idx = c; break; }
                        }
                    }
                }
            }

            if (idx >= 0) {
                g_mac.items[idx].thumb_state = 1;
                snprintf(path, sizeof(path), "%s", g_mac.items[idx].path ? g_mac.items[idx].path : "");
                break;
            }
            pthread_cond_wait(&g_mac.thumb_cv, &g_mac.thumb_mu);
        }
        bool stopping = g_mac.thumb_stop;
        pthread_mutex_unlock(&g_mac.thumb_mu);
        if (stopping || idx < 0) break;

        CGImageRef cg = path[0] ? load_thumb_cg(path, tsz) : NULL;

        bool stored = false;
        bool visible_now = false;
        pthread_mutex_lock(&g_mac.thumb_mu);
        if (!g_mac.thumb_stop && gen == g_mac.thumb_gen && idx < g_mac.item_count) {
            if (g_mac.items[idx].thumb) CGImageRelease(g_mac.items[idx].thumb);
            g_mac.items[idx].thumb = cg;
            g_mac.items[idx].thumb_state = 2;
            stored = true;
            visible_now = (idx >= g_mac.vis_first && idx <= g_mac.vis_last);
        }
        pthread_mutex_unlock(&g_mac.thumb_mu);

        if (!stored && cg) {
            CGImageRelease(cg);
        } else if (stored && visible_now) {
            int expected = 0;
            if (atomic_compare_exchange_strong(&g_mac.redraw_pending, &expected, 1)) {
                dispatch_async_f(dispatch_get_main_queue(), NULL, mac_redraw_thumbs_main);
            }
        }
    }
    return NULL;
}

static void mac_thumb_pool_start(void) {
    if (g_mac.thumb_pool_ready) return;
    pthread_mutex_init(&g_mac.thumb_mu, NULL);
    pthread_cond_init(&g_mac.thumb_cv, NULL);
    g_mac.thumb_pool_ready = true;
    g_mac.thumb_stop = false;
    g_mac.ring_down = 0;
    g_mac.ring_up = -1;
    atomic_store(&g_mac.redraw_pending, 0);
    long ncpu = sysconf(_SC_NPROCESSORS_ONLN);
    int nw = (ncpu > 0) ? (int)(ncpu / 2) : 4;
    if (nw < 2) nw = 2;
    if (nw > MAC_MAX_THUMB_WORKERS) nw = MAC_MAX_THUMB_WORKERS;
    g_mac.thumb_worker_count = 0;
    for (int i = 0; i < nw; i++) {
        if (pthread_create(&g_mac.thumb_threads[i], NULL, mac_thumb_worker, NULL) == 0) {
            g_mac.thumb_worker_count++;
        }
    }
}

static void mac_thumb_pool_stop(void) {
    if (!g_mac.thumb_pool_ready) return;
    pthread_mutex_lock(&g_mac.thumb_mu);
    g_mac.thumb_stop = true;
    g_mac.thumb_gen++;
    pthread_cond_broadcast(&g_mac.thumb_cv);
    pthread_mutex_unlock(&g_mac.thumb_mu);

    for (int i = 0; i < g_mac.thumb_worker_count; i++) {
        pthread_join(g_mac.thumb_threads[i], NULL);
    }
    g_mac.thumb_worker_count = 0;
    pthread_cond_destroy(&g_mac.thumb_cv);
    pthread_mutex_destroy(&g_mac.thumb_mu);
    g_mac.thumb_pool_ready = false;
}

static void show_alert(const char *title, const char *body, const char *open_url);

static CFStringRef save_type(const char *path) {
    const char *dot = strrchr(path, '.');
    if (!dot) return NULL;
    if (xl_is_jpeg(path)) return CFSTR("public.jpeg");
    if (!strcasecmp(dot, ".png")) return CFSTR("public.png");
    if (!strcasecmp(dot, ".bmp")) return CFSTR("com.microsoft.bmp");
    if (!strcasecmp(dot, ".tif") || !strcasecmp(dot, ".tiff")) {
        CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)path, strlen(path), false);
        CGImageSourceRef src = url ? CGImageSourceCreateWithURL(url, NULL) : NULL;
        bool single = src && CGImageSourceGetCount(src) == 1;
        if (src) CFRelease(src);
        if (url) CFRelease(url);
        if (single) return CFSTR("public.tiff");
    }
    return NULL;
}

static bool save_file_mac(const XLImage *im, const char *path, CFStringRef uti) {
    char tmp[PATH_MAX];
    if (!uti || !xl_stage_file(path, tmp, sizeof(tmp))) return false;
    CGImageRef cg = xl_to_cgimage(im);
    if (!cg) { unlink(tmp); return false; }
    CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL, (const UInt8 *)tmp, strlen(tmp), false);
    CGImageDestinationRef dst = url ? CGImageDestinationCreateWithURL(url, uti, 1, NULL) : NULL;
    if (url) CFRelease(url);
    if (!dst) { CGImageRelease(cg); unlink(tmp); return false; }

    double q = g_mac.settings.default_jpeg_quality / 100.0;
    if (q < 0.1) q = 0.1; if (q > 1.0) q = 1.0;
    CFNumberRef qnum = CFNumberCreate(NULL, kCFNumberDoubleType, &q);
    const void *k = kCGImageDestinationLossyCompressionQuality;
    const void *v = qnum;
    CFDictionaryRef opts = CFDictionaryCreate(NULL, &k, &v, 1, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    CGImageDestinationAddImage(dst, cg, opts);
    bool ok = CGImageDestinationFinalize(dst);

    CFRelease(opts);
    CFRelease(qnum);
    CFRelease(dst);
    CGImageRelease(cg);
    return xl_finish_file(tmp, path, ok);
}

static bool save_current(void) {
    const char *path = g_mac.current_file;
    CFStringRef uti = save_type(path);
    if (!uti) {
        id panel = msg_id(cls_id("NSSavePanel"), "savePanel");
        msg_void_id(panel, "setTitle:", ns_str("Save a PNG copy"));
        msg_void_id(panel, "setNameFieldStringValue:", ns_str("Edited.png"));
        if (msg_long(panel, "runModal") != X_NS_MODAL_OK) return false;
        path = msg_cstr(msg_id(msg_id(panel, "URL"), "path"), "UTF8String");
        if (!path || !strrchr(path, '.') || strcasecmp(strrchr(path, '.'), ".png")) {
            show_alert("Save failed", "Choose a filename ending in .png.", NULL);
            return false;
        }
        uti = CFSTR("public.png");
    }
    if (!save_file_mac(g_mac.current, path, uti)) {
        show_alert("Save failed", "Check the destination and permissions.", NULL);
        return false;
    }
    g_mac.saved_depth = g_mac.undo_count;
    return true;
}

static bool confirm_edits(void) {
    if (!g_mac.current || g_mac.saved_depth == g_mac.undo_count) return true;
    id alert = msg_id(msg_id(cls_id("NSAlert"), "alloc"), "init");
    msg_void_id(alert, "setMessageText:", ns_str("Save your changes?"));
    msg_void_id(alert, "setInformativeText:", ns_str(g_mac.current_file));
    msg_id_id(alert, "addButtonWithTitle:", ns_str("Save"));
    msg_id_id(alert, "addButtonWithTitle:", ns_str("Cancel"));
    msg_id_id(alert, "addButtonWithTitle:", ns_str("Discard"));
    long answer = msg_long(alert, "runModal");
    msg_void(alert, "release");
    if (answer == X_NS_ALERT_FIRST_BUTTON + 2) { g_mac.saved_depth = g_mac.undo_count; return true; }
    return answer == X_NS_ALERT_FIRST_BUTTON && save_current();
}

/* ==================== Status, Undo/Redo, Selection ==================== */

static void update_status(void) {
    if (!g_mac.status_label) return;
    char buf[512];
    const char *tmode = g_mac.settings.theme_mode == XTHEME_LIGHT ? "Light"
                      : (g_mac.settings.theme_mode == XTHEME_DARK ? "Dark" : "Follow System");
    if (g_mac.current) {
        const char *fn = strrchr(g_mac.current_file, '/');
        fn = fn ? fn + 1 : g_mac.current_file;
        snprintf(buf, sizeof(buf), " [%d/%d] %s (%dx%d)  |  Unique Colors: %d  |  Theme: %s",
                 g_mac.current_idx + 1, g_mac.item_count > 0 ? g_mac.item_count : 1,
                 fn, g_mac.current->width, g_mac.current->height, g_mac.hist.unique_colors, tmode);
    } else {
        snprintf(buf, sizeof(buf), " %d images  |  Theme: %s", g_mac.item_count, tmode);
    }
    msg_void_id(g_mac.status_label, "setStringValue:", ns_str(buf));
}

static void refresh_preview(void) {
    if (g_mac.current_cg) {
        CGImageRelease(g_mac.current_cg);
        g_mac.current_cg = NULL;
    }
    if (g_mac.current) {
        g_mac.current_cg = xl_to_cgimage(g_mac.current);
        xl_histogram(g_mac.current, &g_mac.hist);
    } else {
        memset(&g_mac.hist, 0, sizeof(g_mac.hist));
    }
    if (g_mac.preview_view) msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
    if (g_mac.hist_view) msg_void_bool(g_mac.hist_view, "setNeedsDisplay:", YES);
    update_status();
}

static void commit_edit(XLImage *next) {
    if (!next) return;
    if (g_mac.saved_depth > g_mac.undo_count) g_mac.saved_depth = -1;
    if (g_mac.current) {
        if (g_mac.undo_count >= XIMAGE_MAX_HISTORY) {
            xl_img_free(g_mac.undo_stack[0]);
            memmove(&g_mac.undo_stack[0], &g_mac.undo_stack[1], sizeof(XLImage *) * (XIMAGE_MAX_HISTORY - 1));
            g_mac.undo_count--;
            if (g_mac.saved_depth >= 0) g_mac.saved_depth--;
        }
        g_mac.undo_stack[g_mac.undo_count++] = g_mac.current;
    }
    for (int i = 0; i < g_mac.redo_count; i++) xl_img_free(g_mac.redo_stack[i]);
    g_mac.redo_count = 0;
    g_mac.current = next;
    refresh_preview();
}

static void select_file_index(int idx) {
    if (g_mac.item_count <= 0) return;
    if (idx < 0) idx = g_mac.item_count - 1;
    if (idx >= g_mac.item_count) idx = 0;
    if (!confirm_edits()) return;
    g_mac.current_idx = idx;
    snprintf(g_mac.current_file, sizeof(g_mac.current_file), "%s", g_mac.items[idx].path);

    for (int i = 0; i < g_mac.undo_count; i++) xl_img_free(g_mac.undo_stack[i]);
    for (int i = 0; i < g_mac.redo_count; i++) xl_img_free(g_mac.redo_stack[i]);
    g_mac.saved_depth = g_mac.undo_count = g_mac.redo_count = 0;
    xl_img_free(g_mac.current);

    g_mac.current = load_file_mac(g_mac.current_file);
    g_mac.fit_mode = true;
    g_mac.zoom = 1.0;
    refresh_preview();

    if (g_mac.thumb_view) {
        scroll_selected_thumb_visible();
        msg_void_bool(g_mac.thumb_view, "setNeedsDisplay:", YES);
    }
}

/* ==================== Thumbnail Grid Metrics & Folder Loading ==================== */

static void thumb_metrics(CGFloat view_w, int *out_cols, int *out_cw, int *out_ch) {
    int tsz = g_mac.settings.thumb_size;
    if (tsz < 96) tsz = 160;
    int cw = tsz + 24;
    int ch = tsz + 40;
    int cols = (int)((view_w - 16.0) / cw);
    if (cols < 1) cols = 1;
    *out_cols = cols;
    *out_cw = cw;
    *out_ch = ch;
}

static void update_thumb_doc_size(void) {
    if (!g_mac.scroll_view || !g_mac.thumb_view) return;
    id clip = msg_id(g_mac.scroll_view, "contentView");
    CGRect cb = msg_rect(clip, "bounds");
    CGFloat w = cb.size.width > 200.0 ? cb.size.width : 600.0;
    int cols, cw, ch;
    thumb_metrics(w, &cols, &cw, &ch);
    int rows = (g_mac.item_count + cols - 1) / cols;
    CGFloat h = (CGFloat)(rows * ch + 16);
    if (h < cb.size.height) h = cb.size.height;
    msg_void_rect(g_mac.thumb_view, "setFrame:", CGRectMake(0, 0, w, h));
}

static void scroll_selected_thumb_visible(void) {
    if (!g_mac.thumb_view || g_mac.current_idx < 0 || g_mac.current_idx >= g_mac.item_count) return;
    CGRect b = msg_rect(g_mac.thumb_view, "bounds");
    int cols, cw, ch;
    thumb_metrics(b.size.width, &cols, &cw, &ch);
    int row = g_mac.current_idx / cols;
    int col = g_mac.current_idx % cols;
    CGRect cell = CGRectMake(8.0 + col * cw, 8.0 + row * ch, (CGFloat)cw, (CGFloat)ch);
    msg_bool_rect(g_mac.thumb_view, "scrollRectToVisible:", cell);
}

static int cmp_thumb_item(const void *a, const void *b) {
    const MacThumbItem *ia = (const MacThumbItem *)a;
    const MacThumbItem *ib = (const MacThumbItem *)b;
    return strcasecmp(ia->name, ib->name);
}

static void free_folder_items(void) {
    MacThumbItem *old_items = NULL;
    int old_count = 0;
    if (g_mac.thumb_pool_ready) pthread_mutex_lock(&g_mac.thumb_mu);
    g_mac.thumb_gen++;
    old_items = g_mac.items;
    old_count = g_mac.item_count;
    g_mac.items = NULL;
    g_mac.item_count = 0;
    g_mac.current_idx = -1;
    g_mac.vis_first = 0;
    g_mac.vis_last = 0;
    g_mac.ring_down = 0;
    g_mac.ring_up = -1;
    if (g_mac.thumb_pool_ready) pthread_mutex_unlock(&g_mac.thumb_mu);

    for (int i = 0; i < old_count; i++) {
        free(old_items[i].path);
        free(old_items[i].name);
        if (old_items[i].thumb) CGImageRelease(old_items[i].thumb);
    }
    free(old_items);
}

static void load_folder(const char *folder, const char *select_file) {
    if (!folder || !folder[0]) return;
    char resolved_dir[PATH_MAX];
    const char *dir_path = realpath(folder, resolved_dir) ? resolved_dir : folder;

    DIR *d = opendir(dir_path);
    if (!d) return;
    if (!confirm_edits()) { closedir(d); return; }
    for (int i = 0; i < g_mac.undo_count; ++i) xl_img_free(g_mac.undo_stack[i]);
    for (int i = 0; i < g_mac.redo_count; ++i) xl_img_free(g_mac.redo_stack[i]);
    g_mac.saved_depth = g_mac.undo_count = g_mac.redo_count = 0;

    snprintf(g_mac.current_folder, sizeof(g_mac.current_folder), "%s", dir_path);
    snprintf(g_mac.settings.last_folder, sizeof(g_mac.settings.last_folder), "%s", dir_path);
    xl_settings_save(&g_mac.settings, NULL);
    if (g_mac.addr_field) msg_void_id(g_mac.addr_field, "setStringValue:", ns_str(dir_path));

    int cap = 64;
    int new_count = 0;
    MacThumbItem *new_items = (MacThumbItem *)calloc((size_t)cap, sizeof(MacThumbItem));
    struct dirent *ent;
    while ((ent = readdir(d)) != NULL) {
        if (ent->d_name[0] == '.') continue;
        char full[PATH_MAX];
        int len = snprintf(full, sizeof(full), "%s%s%s", dir_path, !strcmp(dir_path, "/") ? "" : "/", ent->d_name);
        if (len < 0 || (size_t)len >= sizeof(full)) continue;

        struct stat st;
        if (stat(full, &st) != 0 || S_ISDIR(st.st_mode)) continue;
        if (!xl_is_supported_ext(full)) continue;

        if (new_count >= cap) {
            cap *= 2;
            new_items = (MacThumbItem *)realloc(new_items, sizeof(MacThumbItem) * (size_t)cap);
        }
        MacThumbItem *it = &new_items[new_count++];
        memset(it, 0, sizeof(*it));
        it->path = strdup(full);
        it->name = strdup(ent->d_name);
    }
    closedir(d);

    if (new_count > 1) {
        qsort(new_items, (size_t)new_count, sizeof(MacThumbItem), cmp_thumb_item);
    }

    int target = -1;
    if (select_file && select_file[0]) {
        char sel_real[PATH_MAX];
        const char *sel_p = realpath(select_file, sel_real) ? sel_real : select_file;
        const char *sel_base = strrchr(sel_p, '/');
        sel_base = sel_base ? sel_base + 1 : sel_p;
        for (int i = 0; i < new_count; i++) {
            if (strcmp(new_items[i].path, sel_p) == 0 || strcasecmp(new_items[i].name, sel_base) == 0) {
                target = i;
                break;
            }
        }
    }
    if (target < 0 && new_count > 0) target = 0;

    mac_thumb_pool_start();
    MacThumbItem *old_items = NULL;
    int old_count = 0;
    pthread_mutex_lock(&g_mac.thumb_mu);
    g_mac.thumb_gen++;
    old_items = g_mac.items;
    old_count = g_mac.item_count;
    g_mac.items = new_items;
    g_mac.item_count = new_count;
    int pri_lo = target >= 0 ? target - 24 : 0;
    int pri_hi = target >= 0 ? target + 40 : 48;
    g_mac.vis_first = -1;
    g_mac.vis_last = -1;
    mac_update_vis_locked(pri_lo, pri_hi);
    pthread_cond_broadcast(&g_mac.thumb_cv);
    pthread_mutex_unlock(&g_mac.thumb_mu);

    for (int i = 0; i < old_count; i++) {
        free(old_items[i].path);
        free(old_items[i].name);
        if (old_items[i].thumb) CGImageRelease(old_items[i].thumb);
    }
    free(old_items);

    update_thumb_doc_size();

    if (target >= 0) {
        select_file_index(target);
    } else {
        xl_img_free(g_mac.current);
        g_mac.current = NULL;
        g_mac.current_file[0] = 0;
        refresh_preview();
        if (g_mac.thumb_view) msg_void_bool(g_mac.thumb_view, "setNeedsDisplay:", YES);
    }
}

static void open_external_path(const char *path, bool enter_fullscreen) {
    if (!path || !path[0]) return;
    struct stat st;
    if (stat(path, &st) != 0) return;

    if (g_mac.window) {
        msg_void_id(g_mac.window, "makeKeyAndOrderFront:", nil);
        msg_void_bool(g_mac.app, "activateIgnoringOtherApps:", YES);
    }

    if (S_ISDIR(st.st_mode)) {
        set_fullscreen_mode(false);
        load_folder(path, NULL);
    } else {
        char resolved[PATH_MAX];
        const char *full = realpath(path, resolved) ? resolved : path;
        char dir[PATH_MAX];
        snprintf(dir, sizeof(dir), "%s", full);
        char *sl = strrchr(dir, '/');
        if (sl) {
            if (sl == dir) sl[1] = 0;
            else *sl = 0;
        } else {
            snprintf(dir, sizeof(dir), ".");
        }
        load_folder(dir, full);
        if (enter_fullscreen) set_fullscreen_mode(true);
    }
}

/* ==================== Layout & Fullscreen ==================== */

static void layout_views(void) {
    if (!g_mac.content_view) return;
    CGRect b = msg_rect(g_mac.content_view, "bounds");
    CGFloat w = b.size.width;
    CGFloat h = b.size.height;
    if (w < 100.0 || h < 100.0) return;

    if (g_mac.fullscreen_mode) {
        msg_void_bool(g_mac.toolbar_view, "setHidden:", YES);
        msg_void_bool(g_mac.hist_view, "setHidden:", YES);
        msg_void_bool(g_mac.scroll_view, "setHidden:", YES);
        msg_void_bool(g_mac.status_label, "setHidden:", YES);
        msg_void_rect(g_mac.preview_view, "setFrame:", CGRectMake(0, 0, w, h));
        msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
        return;
    }

    msg_void_bool(g_mac.toolbar_view, "setHidden:", NO);
    msg_void_bool(g_mac.hist_view, "setHidden:", NO);
    msg_void_bool(g_mac.scroll_view, "setHidden:", NO);
    msg_void_bool(g_mac.status_label, "setHidden:", NO);

    CGFloat tb_h = 38.0;
    CGFloat st_h = 22.0;
    CGFloat body_h = h - tb_h - st_h;
    if (body_h < 100.0) body_h = 100.0;
    CGFloat left_w = 340.0;
    CGFloat hist_h = 130.0;
    CGFloat prev_h = body_h - hist_h - 4.0;
    if (prev_h < 80.0) prev_h = 80.0;

    msg_void_rect(g_mac.toolbar_view, "setFrame:", CGRectMake(0, h - tb_h, w, tb_h));
    if (g_mac.addr_field) {
        CGFloat ax = 760.0;
        CGFloat aw = w - ax - 10.0;
        if (aw < 120.0) aw = 120.0;
        msg_void_rect(g_mac.addr_field, "setFrame:", CGRectMake(ax, 7, aw, 24));
    }

    msg_void_rect(g_mac.hist_view, "setFrame:", CGRectMake(4, st_h + 2, left_w - 6, hist_h));
    msg_void_rect(g_mac.preview_view, "setFrame:", CGRectMake(4, st_h + hist_h + 6, left_w - 6, prev_h));
    msg_void_rect(g_mac.scroll_view, "setFrame:", CGRectMake(left_w + 2, st_h + 2, w - left_w - 6, body_h - 4));
    msg_void_rect(g_mac.status_label, "setFrame:", CGRectMake(6, 2, w - 12, st_h - 2));

    update_thumb_doc_size();
    msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
    msg_void_bool(g_mac.hist_view, "setNeedsDisplay:", YES);
    msg_void_bool(g_mac.thumb_view, "setNeedsDisplay:", YES);
}

static void set_fullscreen_mode(bool enabled) {
    if (g_mac.fullscreen_mode == enabled) return;
    g_mac.fullscreen_mode = enabled;
    g_mac.fit_mode = true;
    g_mac.zoom = 1.0;

    if (g_mac.window) {
        unsigned long mask = msg_ulong(g_mac.window, "styleMask");
        bool is_native_fs = (mask & X_NS_WIN_FULLSCREEN) != 0;
        if (enabled && !is_native_fs) {
            msg_void_id(g_mac.window, "toggleFullScreen:", nil);
        } else if (!enabled && is_native_fs) {
            msg_void_id(g_mac.window, "toggleFullScreen:", nil);
        }
    }
    layout_views();
    if (!enabled) {
        scroll_selected_thumb_visible();
        if (g_mac.window) msg_bool_id(g_mac.window, "makeFirstResponder:", g_mac.thumb_view);
    }
}

/* ==================== Custom NSView Drawing & Mouse Handling ==================== */

static void preview_draw_rect(id self, SEL _cmd, CGRect dirty) {
    (void)_cmd; (void)dirty;
    id pool = pool_push();
    id gctx = msg_id(cls_id("NSGraphicsContext"), "currentContext");
    CGContextRef cr = gctx ? (CGContextRef)msg_ptr(gctx, "CGContext") : NULL;
    if (!cr) { pool_pop(pool); return; }

    CGRect b = msg_rect(self, "bounds");
    bool dark = g_mac.fullscreen_mode || is_macos_dark_effective();
    if (g_mac.fullscreen_mode) CGContextSetRGBFillColor(cr, 0.04, 0.04, 0.05, 1.0);
    else if (dark) CGContextSetRGBFillColor(cr, 0.08, 0.09, 0.11, 1.0);
    else CGContextSetRGBFillColor(cr, 0.90, 0.91, 0.93, 1.0);
    CGContextFillRect(cr, b);

    if (g_mac.current && g_mac.current_cg) {
        double sc = g_mac.fit_mode
                  ? fmin(b.size.width / g_mac.current->width, b.size.height / g_mac.current->height)
                  : g_mac.zoom;
        if (sc <= 0.01) sc = 0.01;
        CGFloat dw = (CGFloat)(g_mac.current->width * sc);
        CGFloat dh = (CGFloat)(g_mac.current->height * sc);
        CGFloat ox = (b.size.width - dw) * 0.5;
        CGFloat oy = (b.size.height - dh) * 0.5;

        CGContextSetInterpolationQuality(cr, kCGInterpolationHigh);
        CGContextDrawImage(cr, CGRectMake(ox, oy, dw, dh), g_mac.current_cg);

        if (g_mac.magnifying && g_mac.settings.magnifier_enabled) {
            CGFloat msz = (CGFloat)g_mac.settings.magnifier_size;
            double mz = g_mac.settings.magnifier_zoom;
            double ix = (g_mac.mag_x - ox) / sc;
            double iy = (g_mac.mag_y - oy) / sc;
            CGFloat lx = (CGFloat)(g_mac.mag_x - msz * 0.5);
            CGFloat ly = (CGFloat)(g_mac.mag_y - msz * 0.5);

            CGContextSaveGState(cr);
            CGContextClipToRect(cr, CGRectMake(lx, ly, msz, msz));
            CGContextSetRGBFillColor(cr, 0.05, 0.05, 0.06, 1.0);
            CGContextFillRect(cr, CGRectMake(lx, ly, msz, msz));
            CGFloat zx = (CGFloat)(lx + msz * 0.5 - ix * mz);
            CGFloat zy = (CGFloat)(ly + msz * 0.5 - iy * mz);
            CGContextDrawImage(cr, CGRectMake(zx, zy, (CGFloat)(g_mac.current->width * mz), (CGFloat)(g_mac.current->height * mz)), g_mac.current_cg);
            CGContextRestoreGState(cr);

            CGContextSetRGBStrokeColor(cr, 0.27, 0.58, 0.97, 1.0);
            CGContextSetLineWidth(cr, 2.0);
            CGContextStrokeRect(cr, CGRectMake(lx, ly, msz, msz));
        }

        if (g_mac.fullscreen_mode) {
            char hud[512];
            const char *fn = strrchr(g_mac.current_file, '/');
            fn = fn ? fn + 1 : g_mac.current_file;
            snprintf(hud, sizeof(hud), "[%d/%d] %s (%dx%d)  |  Arrows: Prev/Next  |  Esc / Enter: Return to Folder",
                     g_mac.current_idx + 1, g_mac.item_count > 0 ? g_mac.item_count : 1,
                     fn, g_mac.current->width, g_mac.current->height);
            CGContextSetRGBFillColor(cr, 0.0, 0.0, 0.0, 0.62);
            CGContextFillRect(cr, CGRectMake(0, b.size.height - 28, b.size.width, 28));

            id attrs = msg_id(cls_id("NSMutableDictionary"), "dictionary");
            msg_void_id_id(attrs, "setObject:forKey:", msg_id_dbl(cls_id("NSFont"), "boldSystemFontOfSize:", 12.0), NSFontAttributeName);
            msg_void_id_id(attrs, "setObject:forKey:", ns_color(0.95, 0.96, 0.98, 1.0), NSForegroundColorAttributeName);
            msg_void_rect_id(ns_str(hud), "drawInRect:withAttributes:", CGRectMake(12, b.size.height - 24, b.size.width - 24, 20), attrs);
        }
    }
    pool_pop(pool);
}

static void preview_mouse_down(id self, SEL _cmd, id ev) {
    (void)_cmd;
    if (!g_mac.current) return;
    if (msg_long(ev, "clickCount") >= 2) {
        set_fullscreen_mode(!g_mac.fullscreen_mode);
        return;
    }
    CGPoint pt = msg_point_pt_id(self, "convertPoint:fromView:", msg_point(ev, "locationInWindow"), nil);
    g_mac.magnifying = true;
    g_mac.mag_x = pt.x;
    g_mac.mag_y = pt.y;
    msg_void_bool(self, "setNeedsDisplay:", YES);
}

static void preview_mouse_dragged(id self, SEL _cmd, id ev) {
    (void)_cmd;
    if (!g_mac.magnifying) return;
    CGPoint pt = msg_point_pt_id(self, "convertPoint:fromView:", msg_point(ev, "locationInWindow"), nil);
    g_mac.mag_x = pt.x;
    g_mac.mag_y = pt.y;
    msg_void_bool(self, "setNeedsDisplay:", YES);
}

static void preview_mouse_up(id self, SEL _cmd, id ev) {
    (void)_cmd; (void)ev;
    g_mac.magnifying = false;
    msg_void_bool(self, "setNeedsDisplay:", YES);
}

static void preview_scroll_wheel(id self, SEL _cmd, id ev) {
    (void)_cmd;
    if (!g_mac.current) return;
    double dy = msg_dbl(ev, "scrollingDeltaY");
    if (fabs(dy) < 0.01) return;
    if (g_mac.fit_mode) {
        CGRect b = msg_rect(self, "bounds");
        g_mac.zoom = fmin(b.size.width / g_mac.current->width, b.size.height / g_mac.current->height);
        g_mac.fit_mode = false;
    }
    g_mac.zoom *= (dy > 0.0) ? 1.12 : 0.89;
    if (g_mac.zoom < 0.05) g_mac.zoom = 0.05;
    if (g_mac.zoom > 16.0) g_mac.zoom = 16.0;
    msg_void_bool(self, "setNeedsDisplay:", YES);
}

static void hist_draw_rect(id self, SEL _cmd, CGRect dirty) {
    (void)_cmd; (void)dirty;
    id gctx = msg_id(cls_id("NSGraphicsContext"), "currentContext");
    CGContextRef cr = gctx ? (CGContextRef)msg_ptr(gctx, "CGContext") : NULL;
    if (!cr) return;

    CGRect b = msg_rect(self, "bounds");
    if (is_macos_dark_effective()) CGContextSetRGBFillColor(cr, 0.11, 0.13, 0.16, 1.0);
    else CGContextSetRGBFillColor(cr, 0.94, 0.95, 0.96, 1.0);
    CGContextFillRect(cr, b);

    if (g_mac.hist.max_count <= 0) return;
    const int *series[4] = { g_mac.hist.lum, g_mac.hist.red, g_mac.hist.green, g_mac.hist.blue };
    const double col[4][3] = {
        {0.70, 0.72, 0.76}, {0.94, 0.27, 0.27}, {0.13, 0.77, 0.37}, {0.23, 0.51, 0.96}
    };
    CGContextSetLineWidth(cr, 1.2);
    for (int s = 0; s < 4; s++) {
        CGContextSetRGBStrokeColor(cr, col[s][0], col[s][1], col[s][2], 0.95);
        for (int i = 0; i < 256; i++) {
            CGFloat x = (CGFloat)((i / 255.0) * b.size.width);
            CGFloat y = (CGFloat)(4.0 + ((double)series[s][i] / g_mac.hist.max_count) * (b.size.height - 10.0));
            if (i == 0) CGContextMoveToPoint(cr, x, y);
            else CGContextAddLineToPoint(cr, x, y);
        }
        CGContextStrokePath(cr);
    }
}

static BOOL thumb_is_flipped(id self, SEL _cmd) {
    (void)self; (void)_cmd;
    return YES;
}

static void thumb_draw_rect(id self, SEL _cmd, CGRect dirty) {
    (void)_cmd;
    id pool = pool_push();
    id gctx = msg_id(cls_id("NSGraphicsContext"), "currentContext");
    CGContextRef cr = gctx ? (CGContextRef)msg_ptr(gctx, "CGContext") : NULL;
    if (!cr) { pool_pop(pool); return; }

    CGRect b = msg_rect(self, "bounds");
    bool dark = is_macos_dark_effective();
    if (dark) CGContextSetRGBFillColor(cr, 0.10, 0.11, 0.14, 1.0);
    else CGContextSetRGBFillColor(cr, 0.96, 0.97, 0.98, 1.0);
    CGContextFillRect(cr, dirty);

    id attrs = msg_id(cls_id("NSMutableDictionary"), "dictionary");
    msg_void_id_id(attrs, "setObject:forKey:", msg_id_dbl(cls_id("NSFont"), "systemFontOfSize:", 11.0), NSFontAttributeName);
    msg_void_id_id(attrs, "setObject:forKey:",
                   dark ? ns_color(0.90, 0.92, 0.95, 1.0) : ns_color(0.12, 0.15, 0.20, 1.0),
                   NSForegroundColorAttributeName);

    if (g_mac.item_count == 0) {
        msg_void_rect_id(ns_str("No supported images in this folder."), "drawInRect:withAttributes:",
                         CGRectMake(24, 24, b.size.width - 48, 24), attrs);
        pool_pop(pool);
        return;
    }

    int cols, cw, ch;
    thumb_metrics(b.size.width, &cols, &cw, &ch);
    int first_row = (int)floor((dirty.origin.y - 8.0) / ch);
    int last_row  = (int)ceil((dirty.origin.y + dirty.size.height - 8.0) / ch);
    if (first_row < 0) first_row = 0;
    int max_row = (g_mac.item_count + cols - 1) / cols - 1;
    if (last_row > max_row) last_row = max_row;

    if (g_mac.thumb_pool_ready) {
        pthread_mutex_lock(&g_mac.thumb_mu);
        mac_update_vis_locked(first_row * cols, (last_row + 1) * cols - 1);
        pthread_cond_broadcast(&g_mac.thumb_cv);
        pthread_mutex_unlock(&g_mac.thumb_mu);
    }

    for (int r = first_row; r <= last_row; r++) {
        for (int c = 0; c < cols; c++) {
            int idx = r * cols + c;
            if (idx >= g_mac.item_count) break;
            MacThumbItem *it = &g_mac.items[idx];
            CGImageRef thumb_cg = NULL;
            if (g_mac.thumb_pool_ready) {
                pthread_mutex_lock(&g_mac.thumb_mu);
                if (it->thumb) thumb_cg = CGImageRetain(it->thumb);
                pthread_mutex_unlock(&g_mac.thumb_mu);
            } else if (it->thumb) {
                thumb_cg = CGImageRetain(it->thumb);
            }

            CGFloat cx = 8.0 + c * cw;
            CGFloat cy = 8.0 + r * ch;
            CGRect card = CGRectMake(cx + 4, cy + 4, cw - 8, ch - 8);
            bool sel_item = (idx == g_mac.current_idx);

            if (sel_item) {
                if (dark) CGContextSetRGBFillColor(cr, 0.16, 0.26, 0.42, 1.0);
                else CGContextSetRGBFillColor(cr, 0.84, 0.91, 0.99, 1.0);
            } else {
                if (dark) CGContextSetRGBFillColor(cr, 0.14, 0.16, 0.20, 1.0);
                else CGContextSetRGBFillColor(cr, 1.0, 1.0, 1.0, 1.0);
            }
            CGContextFillRect(cr, card);

            if (sel_item) {
                CGContextSetRGBStrokeColor(cr, 0.27, 0.58, 0.97, 1.0);
                CGContextSetLineWidth(cr, 2.0);
            } else {
                if (dark) CGContextSetRGBStrokeColor(cr, 0.24, 0.27, 0.33, 1.0);
                else CGContextSetRGBStrokeColor(cr, 0.82, 0.85, 0.89, 1.0);
                CGContextSetLineWidth(cr, 1.0);
            }
            CGContextStrokeRect(cr, card);

            CGRect ibox = CGRectMake(card.origin.x + 6, card.origin.y + 6, card.size.width - 12, card.size.height - 30);
            if (dark) CGContextSetRGBFillColor(cr, 0.08, 0.09, 0.11, 1.0);
            else CGContextSetRGBFillColor(cr, 0.92, 0.93, 0.95, 1.0);
            CGContextFillRect(cr, ibox);

            if (thumb_cg) {
                size_t tw = CGImageGetWidth(thumb_cg);
                size_t th = CGImageGetHeight(thumb_cg);
                if (tw > 0 && th > 0) {
                    double sc = fmin((ibox.size.width - 4.0) / tw, (ibox.size.height - 4.0) / th);
                    CGFloat dw = (CGFloat)(tw * sc);
                    CGFloat dh = (CGFloat)(th * sc);
                    CGFloat dx = ibox.origin.x + (ibox.size.width - dw) * 0.5;
                    CGFloat dy = ibox.origin.y + (ibox.size.height - dh) * 0.5;

                    /* Flip vertically inside flipped NSView so CGImage draws right-side up */
                    CGContextSaveGState(cr);
                    CGContextTranslateCTM(cr, dx, dy + dh);
                    CGContextScaleCTM(cr, 1.0, -1.0);
                    CGContextDrawImage(cr, CGRectMake(0, 0, dw, dh), thumb_cg);
                    CGContextRestoreGState(cr);
                }
                CGImageRelease(thumb_cg);
            }

            CGRect lbl_rc = CGRectMake(card.origin.x + 6, ibox.origin.y + ibox.size.height + 4, card.size.width - 12, 18);
            msg_void_rect_id(ns_str(it->name), "drawInRect:withAttributes:", lbl_rc, attrs);
        }
    }
    pool_pop(pool);
}

static void thumb_mouse_down(id self, SEL _cmd, id ev) {
    (void)_cmd;
    if (g_mac.item_count <= 0) return;
    CGRect b = msg_rect(self, "bounds");
    CGPoint pt = msg_point_pt_id(self, "convertPoint:fromView:", msg_point(ev, "locationInWindow"), nil);
    int cols, cw, ch;
    thumb_metrics(b.size.width, &cols, &cw, &ch);
    int col = (int)((pt.x - 8.0) / cw);
    int row = (int)((pt.y - 8.0) / ch);
    if (col < 0 || col >= cols || row < 0) return;
    int idx = row * cols + col;
    if (idx < 0 || idx >= g_mac.item_count) return;

    select_file_index(idx);
    if (msg_long(ev, "clickCount") >= 2) {
        set_fullscreen_mode(true);
    }
}

/* ==================== Window Key Handling ==================== */

static void win_key_down(id self, SEL _cmd, id ev) {
    if (g_mac.addr_field && msg_id(g_mac.addr_field, "currentEditor") != nil) {
        struct objc_super sup = { self, class_getSuperclass(object_getClass(self)) };
        ((void (*)(struct objc_super *, SEL, id))objc_msgSendSuper)(&sup, _cmd, ev);
        return;
    }

    unsigned short kc = msg_ushort(ev, "keyCode");
    unsigned long mods = msg_ulong(ev, "modifierFlags");
    if (mods & X_NS_MOD_COMMAND) {
        struct objc_super sup = { self, class_getSuperclass(object_getClass(self)) };
        ((void (*)(struct objc_super *, SEL, id))objc_msgSendSuper)(&sup, _cmd, ev);
        return;
    }

    if (kc == X_VK_ESCAPE) {
        if (msg_bool(ev, "isARepeat")) return;
        if (g_mac.settings.esc_to_exit && g_mac.window) {
            if (g_mac.fullscreen_mode) {
                msg_void_id(g_mac.app, "terminate:", nil);
            } else {
                msg_void_id(g_mac.window, "performClose:", nil);
            }
            return;
        }
        if (g_mac.fullscreen_mode) { set_fullscreen_mode(false); return; }
    } else if (kc == X_VK_RETURN || kc == X_VK_KP_ENTER || kc == X_VK_F11) {
        if (!msg_bool(ev, "isARepeat")) set_fullscreen_mode(!g_mac.fullscreen_mode);
        return;
    } else if (kc == X_VK_RIGHT || kc == X_VK_DOWN || kc == X_VK_SPACE || kc == X_VK_PAGEDOWN) {
        select_file_index(g_mac.current_idx + 1);
        return;
    } else if (kc == X_VK_LEFT || kc == X_VK_UP || kc == X_VK_BACKSPACE || kc == X_VK_PAGEUP) {
        select_file_index(g_mac.current_idx - 1);
        return;
    } else if (kc == X_VK_HOME) {
        select_file_index(0);
        return;
    } else if (kc == X_VK_END) {
        select_file_index(g_mac.item_count - 1);
        return;
    } else if (kc == X_VK_EQUAL || kc == X_VK_KP_PLUS) {
        if (g_mac.current) {
            if (g_mac.fit_mode) { g_mac.zoom = 1.0; g_mac.fit_mode = false; }
            g_mac.zoom *= 1.25;
            msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
        }
        return;
    } else if (kc == X_VK_MINUS || kc == X_VK_KP_MINUS) {
        if (g_mac.current) {
            if (g_mac.fit_mode) { g_mac.zoom = 1.0; g_mac.fit_mode = false; }
            g_mac.zoom *= 0.8;
            if (g_mac.zoom < 0.05) g_mac.zoom = 0.05;
            msg_void_bool(g_mac.preview_view, "setNeedsDisplay:", YES);
        }
        return;
    } else if (kc == X_VK_L) {
        if (g_mac.current) commit_edit(xl_rotate90(g_mac.current, 3));
        return;
    } else if (kc == X_VK_R) {
        if (g_mac.current) commit_edit(xl_rotate90(g_mac.current, 1));
        return;
    }

    struct objc_super sup = { self, class_getSuperclass(object_getClass(self)) };
    ((void (*)(struct objc_super *, SEL, id))objc_msgSendSuper)(&sup, _cmd, ev);
}

/* ==================== GitHub Update Check ==================== */

typedef struct { char *data; size_t len; } CurlBuf;

static size_t curl_write_cb(void *ptr, size_t sz, size_t nm, void *ud) {
    CurlBuf *b = (CurlBuf *)ud;
    size_t add = sz * nm;
    char *nb = (char *)realloc(b->data, b->len + add + 1);
    if (!nb) return 0;
    b->data = nb;
    memcpy(b->data + b->len, ptr, add);
    b->len += add;
    b->data[b->len] = 0;
    return add;
}

static void show_alert(const char *title, const char *body, const char *open_url) {
    id alert = msg_id(msg_id(cls_id("NSAlert"), "alloc"), "init");
    msg_void_id(alert, "setMessageText:", ns_str(title));
    msg_void_id(alert, "setInformativeText:", ns_str(body));
    if (open_url && open_url[0]) {
        msg_id_id(alert, "addButtonWithTitle:", ns_str("Download Update"));
        msg_id_id(alert, "addButtonWithTitle:", ns_str("Later"));
    } else {
        msg_id_id(alert, "addButtonWithTitle:", ns_str("OK"));
    }
    long res = msg_long(alert, "runModal");
    if (open_url && open_url[0] && res == X_NS_ALERT_FIRST_BUTTON) {
        id nsurl = msg_id_id(cls_id("NSURL"), "URLWithString:", ns_str(open_url));
        if (nsurl) {
            id ws = msg_id(cls_id("NSWorkspace"), "sharedWorkspace");
            msg_bool_id(ws, "openURL:", nsurl);
        }
    }
}

static const int k_mac_upd_hours[7] = { 0, 1, 6, 12, 24, 168, 720 };
static const char *k_mac_upd_labels[7] = {
    "Every Launch",
    "Every Hour",
    "Every 6 Hours",
    "Every 12 Hours",
    "Daily (Default)",
    "Weekly",
    "Monthly"
};

static bool fetch_github_release_mac(const char *owner, const char *repo, XLUpdateRelease *out_rel) {
    if (!owner || !owner[0] || !repo || !repo[0] || !out_rel) return false;
    CURL *c = curl_easy_init();
    if (!c) return false;
    char url[256];
    snprintf(url, sizeof(url), "https://api.github.com/repos/%s/%s/releases/latest", owner, repo);
    CurlBuf buf = {0};
    struct curl_slist *hdrs = curl_slist_append(NULL, "Accept: application/vnd.github+json");
    curl_easy_setopt(c, CURLOPT_URL, url);
    curl_easy_setopt(c, CURLOPT_USERAGENT, "xImage/" XIMAGE_VERSION_STR);
    curl_easy_setopt(c, CURLOPT_HTTPHEADER, hdrs);
    curl_easy_setopt(c, CURLOPT_WRITEFUNCTION, curl_write_cb);
    curl_easy_setopt(c, CURLOPT_WRITEDATA, &buf);
    curl_easy_setopt(c, CURLOPT_TIMEOUT, 12L);

    CURLcode res = curl_easy_perform(c);
    curl_slist_free_all(hdrs);
    curl_easy_cleanup(c);

    bool ok = (res == CURLE_OK && buf.data &&
               xl_parse_github_release(buf.data, XIMAGE_VERSION_MAJOR, XIMAGE_VERSION_MINOR, XIMAGE_VERSION_PATCH, out_rel));
    free(buf.data);
    return ok;
}

static void show_mac_update_alert(const XLUpdateRelease *rel) {
    if (!rel || !rel->update_available || g_mac.update_prompt_open) return;
    g_mac.update_prompt_open = true;
    char msg[512];
    const char *dl = rel->dmg_url[0] ? rel->dmg_url : rel->html_url;
    snprintf(msg, sizeof(msg),
             "xImage %s is available on GitHub (installed: v%s).\n\nOpen the download link in your browser?",
             rel->tag_name, XIMAGE_VERSION_STR);
    show_alert("xImage Update Available", msg, dl);
    g_mac.update_prompt_open = false;
}

static void check_github_updates(void) {
    XLUpdateRelease rel;
    if (fetch_github_release_mac(g_mac.settings.github_owner, g_mac.settings.github_repo, &rel)) {
        g_mac.settings.last_update_check_unix = (int64_t)time(NULL);
        xl_settings_save(&g_mac.settings, NULL);
        if (rel.update_available) {
            show_mac_update_alert(&rel);
        } else {
            char msg[256];
            snprintf(msg, sizeof(msg), "xImage v%s is up to date (latest: %s).", XIMAGE_VERSION_STR, rel.tag_name);
            show_alert("Check for Updates", msg, NULL);
        }
    } else {
        show_alert("Check for Updates", "Could not reach GitHub Releases right now.", NULL);
    }
}

typedef struct {
    char owner[64];
    char repo[64];
} MacUpdReq;

typedef struct {
    bool ok;
    XLUpdateRelease rel;
} MacUpdRes;

static void mac_update_done_main(void *ctx) {
    MacUpdRes *res = (MacUpdRes *)ctx;
    g_mac.update_check_inflight = false;
    if (res && res->ok) {
        g_mac.settings.last_update_check_unix = (int64_t)time(NULL);
        xl_settings_save(&g_mac.settings, NULL);
        if (res->rel.update_available && !g_mac.update_prompt_open) {
            show_mac_update_alert(&res->rel);
        }
    }
    free(res);
}

static void *mac_update_worker(void *arg) {
    MacUpdReq *req = (MacUpdReq *)arg;
    MacUpdRes *res = (MacUpdRes *)calloc(1, sizeof(MacUpdRes));
    if (req && res) {
        res->ok = fetch_github_release_mac(req->owner, req->repo, &res->rel);
    }
    free(req);
    if (res) dispatch_async_f(dispatch_get_main_queue(), res, mac_update_done_main);
    return NULL;
}

static void mac_maybe_start_auto_update(bool is_startup) {
    if (g_mac.update_check_inflight || g_mac.update_prompt_open) return;
    if (!xl_update_should_check(g_mac.settings.auto_update_enabled,
                                g_mac.settings.update_check_interval_hours,
                                g_mac.settings.last_update_check_unix,
                                (int64_t)time(NULL),
                                is_startup)) {
        return;
    }
    MacUpdReq *req = (MacUpdReq *)calloc(1, sizeof(MacUpdReq));
    if (!req) return;
    snprintf(req->owner, sizeof(req->owner), "%s", g_mac.settings.github_owner);
    snprintf(req->repo, sizeof(req->repo), "%s", g_mac.settings.github_repo);
    g_mac.update_check_inflight = true;
    pthread_t tid;
    if (pthread_create(&tid, NULL, mac_update_worker, req) == 0) {
        pthread_detach(tid);
    } else {
        g_mac.update_check_inflight = false;
        free(req);
    }
}

static void mac_update_timer_cb(void *ctx) {
    (void)ctx;
    mac_maybe_start_auto_update(false);
}

static void sync_update_menu_state(void) {
    if (g_mac.auto_upd_menu_item) {
        msg_void_long(g_mac.auto_upd_menu_item, "setState:", g_mac.settings.auto_update_enabled ? 1L : 0L);
    }
    for (int i = 0; i < 7; i++) {
        if (g_mac.upd_freq_items[i]) {
            long st = (g_mac.settings.update_check_interval_hours == k_mac_upd_hours[i]) ? 1L : 0L;
            msg_void_long(g_mac.upd_freq_items[i], "setState:", st);
        }
    }
}

/* ==================== App Delegate & Actions ==================== */

static void act_open_folder(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    id panel = msg_id(cls_id("NSOpenPanel"), "openPanel");
    msg_void_bool(panel, "setCanChooseFiles:", YES);
    msg_void_bool(panel, "setCanChooseDirectories:", YES);
    msg_void_bool(panel, "setAllowsMultipleSelection:", NO);
    if (msg_long(panel, "runModal") == X_NS_MODAL_OK) {
        id url = msg_id(panel, "URL");
        id path_str = url ? msg_id(url, "path") : nil;
        const char *p = path_str ? msg_cstr(path_str, "UTF8String") : NULL;
        if (p && p[0]) open_external_path(p, false);
    }
}

static void act_fullscreen(id self, SEL _cmd, id sender) { (void)self; (void)_cmd; (void)sender; set_fullscreen_mode(!g_mac.fullscreen_mode); }
static void act_prev(id self, SEL _cmd, id sender)       { (void)self; (void)_cmd; (void)sender; select_file_index(g_mac.current_idx - 1); }
static void act_next(id self, SEL _cmd, id sender)       { (void)self; (void)_cmd; (void)sender; select_file_index(g_mac.current_idx + 1); }
static void act_rot_l(id self, SEL _cmd, id sender)      { (void)self; (void)_cmd; (void)sender; if (g_mac.current) commit_edit(xl_rotate90(g_mac.current, 3)); }
static void act_rot_r(id self, SEL _cmd, id sender)      { (void)self; (void)_cmd; (void)sender; if (g_mac.current) commit_edit(xl_rotate90(g_mac.current, 1)); }
static void act_gray(id self, SEL _cmd, id sender)       { (void)self; (void)_cmd; (void)sender; if (g_mac.current) commit_edit(xl_grayscale(g_mac.current)); }
static void act_sepia(id self, SEL _cmd, id sender)      { (void)self; (void)_cmd; (void)sender; if (g_mac.current) commit_edit(xl_sepia(g_mac.current)); }
static void act_auto(id self, SEL _cmd, id sender)       { (void)self; (void)_cmd; (void)sender; if (g_mac.current) commit_edit(xl_auto_level(g_mac.current)); }

static void act_undo(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    if (g_mac.undo_count > 0) {
        g_mac.redo_stack[g_mac.redo_count++] = g_mac.current;
        g_mac.current = g_mac.undo_stack[--g_mac.undo_count];
        refresh_preview();
    }
}

static void act_save(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    if (g_mac.current && g_mac.current_file[0]) {
        save_current();
    }
}

static void act_theme(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    g_mac.settings.theme_mode = (XThemeMode)(((int)g_mac.settings.theme_mode + 1) % 3);
    apply_macos_theme();
    xl_settings_save(&g_mac.settings, NULL);
    update_status();
}

static void act_update(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    check_github_updates();
}

static void act_toggle_auto_update(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    g_mac.settings.auto_update_enabled = !g_mac.settings.auto_update_enabled;
    xl_settings_save(&g_mac.settings, NULL);
    sync_update_menu_state();
    mac_maybe_start_auto_update(false);
}

static void act_set_update_freq(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd;
    if (!sender) return;
    long idx = msg_long(sender, "tag");
    if (idx >= 0 && idx < 7) {
        g_mac.settings.update_check_interval_hours = k_mac_upd_hours[idx];
        xl_settings_save(&g_mac.settings, NULL);
        sync_update_menu_state();
        mac_maybe_start_auto_update(false);
    }
}

static void act_about(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    show_alert("About xImage " XIMAGE_VERSION_STR,
               "Fast native image browser, full-screen viewer, and editor written in C.\n\n"
               "- Light, Dark, and Follow System themes\n"
               "- Live RGB + Luminance histogram and one-click magnifier\n"
               "- Native macOS ImageIO support (JPEG, PNG, HEIC, WebP, GIF, TIFF, RAW)\n"
               "- GitHub Releases update checks",
               NULL);
}

static void act_addr_enter(id self, SEL _cmd, id sender) {
    (void)self; (void)_cmd; (void)sender;
    id s = msg_id(g_mac.addr_field, "stringValue");
    const char *p = s ? msg_cstr(s, "UTF8String") : NULL;
    if (p && p[0]) open_external_path(p, false);
    if (g_mac.window) msg_bool_id(g_mac.window, "makeFirstResponder:", g_mac.thumb_view);
}

static BOOL del_open_file(id self, SEL _cmd, id app, id filename) {
    (void)self; (void)_cmd; (void)app;
    const char *p = filename ? msg_cstr(filename, "UTF8String") : NULL;
    if (!p || !p[0]) return NO;
    if (g_mac.launched) {
        open_external_path(p, true);
    } else {
        snprintf(g_mac.pending_open_path, sizeof(g_mac.pending_open_path), "%s", p);
    }
    return YES;
}

static void del_open_files(id self, SEL _cmd, id app, id filenames) {
    (void)self; (void)_cmd; (void)app;
    if (!filenames || msg_ulong(filenames, "count") == 0) return;
    id first = msg_id_ulong(filenames, "objectAtIndex:", 0);
    const char *p = first ? msg_cstr(first, "UTF8String") : NULL;
    if (p && p[0]) {
        if (g_mac.launched) open_external_path(p, true);
        else snprintf(g_mac.pending_open_path, sizeof(g_mac.pending_open_path), "%s", p);
    }
}

static void del_did_finish_launching(id self, SEL _cmd, id note) {
    (void)self; (void)_cmd; (void)note;
    g_mac.launched = true;
    if (g_mac.pending_open_path[0]) {
        char p[1024];
        snprintf(p, sizeof(p), "%s", g_mac.pending_open_path);
        g_mac.pending_open_path[0] = 0;
        open_external_path(p, true);
    } else {
        const char *start = g_mac.settings.last_folder;
        if (!start[0] || access(start, R_OK) != 0) {
            const char *home = getenv("HOME");
            static char fallback[1024];
            snprintf(fallback, sizeof(fallback), "%s/Pictures", home ? home : "/");
            if (access(fallback, R_OK) == 0) start = fallback;
            else start = home ? home : "/";
        }
        load_folder(start, NULL);
        msg_void_id(g_mac.window, "makeKeyAndOrderFront:", nil);
        msg_void_bool(g_mac.app, "activateIgnoringOtherApps:", YES);
    }
    mac_maybe_start_auto_update(true);
    g_mac.update_timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    if (g_mac.update_timer) {
        uint64_t interval_ns = 300ULL * NSEC_PER_SEC;
        dispatch_source_set_timer(g_mac.update_timer,
            dispatch_time(DISPATCH_TIME_NOW, (int64_t)interval_ns), interval_ns, 10ULL * NSEC_PER_SEC);
        dispatch_source_set_event_handler_f(g_mac.update_timer, mac_update_timer_cb);
        dispatch_resume(g_mac.update_timer);
    }
}

static BOOL del_should_close(id self, SEL cmd, id window) {
    (void)self; (void)cmd; (void)window;
    return confirm_edits() ? YES : NO;
}

static unsigned long del_should_terminate(id self, SEL cmd, id app) {
    (void)self; (void)cmd; (void)app;
    return confirm_edits() ? 1UL : 0UL;
}

static BOOL del_terminate_after_last_win(id self, SEL _cmd, id app) {
    (void)self; (void)_cmd; (void)app;
    return YES;
}

static void del_win_resize(id self, SEL _cmd, id note) {
    (void)self; (void)_cmd; (void)note;
    layout_views();
}

static void del_win_exit_fs(id self, SEL _cmd, id note) {
    (void)self; (void)_cmd; (void)note;
    if (g_mac.fullscreen_mode) {
        g_mac.fullscreen_mode = false;
        layout_views();
        scroll_selected_thumb_visible();
    }
}

static void del_win_will_close(id self, SEL _cmd, id note) {
    (void)self; (void)_cmd; (void)note;
    if (g_mac.window && !g_mac.fullscreen_mode) {
        CGRect f = msg_rect(g_mac.window, "frame");
        g_mac.settings.has_win_placement = true;
        g_mac.settings.win_x = (int)f.origin.x;
        g_mac.settings.win_y = (int)f.origin.y;
        g_mac.settings.win_w = (int)f.size.width;
        g_mac.settings.win_h = (int)f.size.height;
        xl_settings_save(&g_mac.settings, NULL);
    }
}

/* ==================== Dynamic Cocoa Class Registration ==================== */

static void register_cocoa_classes(void) {
    Class del_cls = objc_allocateClassPair(objc_getClass("NSObject"), "XImageAppDelegate", 0);
    class_addMethod(del_cls, sel("application:openFile:"), (IMP)del_open_file, OBJC_BOOL_ENC "@:@@");
    class_addMethod(del_cls, sel("application:openFiles:"), (IMP)del_open_files, "v@:@@");
    class_addMethod(del_cls, sel("applicationDidFinishLaunching:"), (IMP)del_did_finish_launching, "v@:@");
    class_addMethod(del_cls, sel("applicationShouldTerminateAfterLastWindowClosed:"), (IMP)del_terminate_after_last_win, OBJC_BOOL_ENC "@:@");
    class_addMethod(del_cls, sel("windowDidResize:"), (IMP)del_win_resize, "v@:@");
    class_addMethod(del_cls, sel("windowDidExitFullScreen:"), (IMP)del_win_exit_fs, "v@:@");
    class_addMethod(del_cls, sel("windowShouldClose:"), (IMP)del_should_close, OBJC_BOOL_ENC "@:@");
    class_addMethod(del_cls, sel("applicationShouldTerminate:"), (IMP)del_should_terminate, "Q@:@");
    class_addMethod(del_cls, sel("windowWillClose:"), (IMP)del_win_will_close, "v@:@");
    class_addMethod(del_cls, sel("actOpenFolder:"), (IMP)act_open_folder, "v@:@");
    class_addMethod(del_cls, sel("actFullscreen:"), (IMP)act_fullscreen, "v@:@");
    class_addMethod(del_cls, sel("actPrev:"), (IMP)act_prev, "v@:@");
    class_addMethod(del_cls, sel("actNext:"), (IMP)act_next, "v@:@");
    class_addMethod(del_cls, sel("actRotL:"), (IMP)act_rot_l, "v@:@");
    class_addMethod(del_cls, sel("actRotR:"), (IMP)act_rot_r, "v@:@");
    class_addMethod(del_cls, sel("actGray:"), (IMP)act_gray, "v@:@");
    class_addMethod(del_cls, sel("actSepia:"), (IMP)act_sepia, "v@:@");
    class_addMethod(del_cls, sel("actAuto:"), (IMP)act_auto, "v@:@");
    class_addMethod(del_cls, sel("actUndo:"), (IMP)act_undo, "v@:@");
    class_addMethod(del_cls, sel("actSave:"), (IMP)act_save, "v@:@");
    class_addMethod(del_cls, sel("actTheme:"), (IMP)act_theme, "v@:@");
    class_addMethod(del_cls, sel("actUpdate:"), (IMP)act_update, "v@:@");
    class_addMethod(del_cls, sel("actToggleAutoUpdate:"), (IMP)act_toggle_auto_update, "v@:@");
    class_addMethod(del_cls, sel("actSetUpdateFreq:"), (IMP)act_set_update_freq, "v@:@");
    class_addMethod(del_cls, sel("actAbout:"), (IMP)act_about, "v@:@");
    class_addMethod(del_cls, sel("actAddrEnter:"), (IMP)act_addr_enter, "v@:@");
    objc_registerClassPair(del_cls);

    Class win_cls = objc_allocateClassPair(objc_getClass("NSWindow"), "XImageWindow", 0);
    class_addMethod(win_cls, sel("keyDown:"), (IMP)win_key_down, "v@:@");
    objc_registerClassPair(win_cls);

    Class prev_cls = objc_allocateClassPair(objc_getClass("NSView"), "XImagePreviewView", 0);
    class_addMethod(prev_cls, sel("drawRect:"), (IMP)preview_draw_rect, "v@:{CGRect={CGPoint=dd}{CGSize=dd}}");
    class_addMethod(prev_cls, sel("mouseDown:"), (IMP)preview_mouse_down, "v@:@");
    class_addMethod(prev_cls, sel("mouseDragged:"), (IMP)preview_mouse_dragged, "v@:@");
    class_addMethod(prev_cls, sel("mouseUp:"), (IMP)preview_mouse_up, "v@:@");
    class_addMethod(prev_cls, sel("scrollWheel:"), (IMP)preview_scroll_wheel, "v@:@");
    objc_registerClassPair(prev_cls);

    Class hist_cls = objc_allocateClassPair(objc_getClass("NSView"), "XImageHistView", 0);
    class_addMethod(hist_cls, sel("drawRect:"), (IMP)hist_draw_rect, "v@:{CGRect={CGPoint=dd}{CGSize=dd}}");
    objc_registerClassPair(hist_cls);

    Class thumb_cls = objc_allocateClassPair(objc_getClass("NSView"), "XImageThumbView", 0);
    class_addMethod(thumb_cls, sel("isFlipped"), (IMP)thumb_is_flipped, OBJC_BOOL_ENC "@:");
    class_addMethod(thumb_cls, sel("drawRect:"), (IMP)thumb_draw_rect, "v@:{CGRect={CGPoint=dd}{CGSize=dd}}");
    class_addMethod(thumb_cls, sel("mouseDown:"), (IMP)thumb_mouse_down, "v@:@");
    objc_registerClassPair(thumb_cls);
}

static id make_menu_item(const char *title, const char *action_sel, const char *key_eq, id target) {
    id item = msg_id(cls_id("NSMenuItem"), "alloc");
    item = ((id (*)(id, SEL, id, SEL, id))objc_msgSend)(
        item, sel("initWithTitle:action:keyEquivalent:"),
        ns_str(title), action_sel ? sel(action_sel) : (SEL)0, ns_str(key_eq));
    if (target) msg_void_id(item, "setTarget:", target);
    return item;
}

static void build_menu_bar(void) {
    id menubar = msg_id(msg_id(cls_id("NSMenu"), "alloc"), "init");

    /* App menu */
    id app_item = msg_id(msg_id(cls_id("NSMenuItem"), "alloc"), "init");
    id app_menu = msg_id_id(msg_id(cls_id("NSMenu"), "alloc"), "initWithTitle:", ns_str("xImage"));
    msg_void_id(app_menu, "addItem:", make_menu_item("About xImage", "actAbout:", "", g_mac.delegate));
    msg_void_id(app_menu, "addItem:", make_menu_item("Check for Updates...", "actUpdate:", "", g_mac.delegate));
    g_mac.auto_upd_menu_item = make_menu_item("Automatically Check for Updates", "actToggleAutoUpdate:", "", g_mac.delegate);
    msg_void_id(app_menu, "addItem:", g_mac.auto_upd_menu_item);
    id freq_item = msg_id(msg_id(cls_id("NSMenuItem"), "alloc"), "init");
    id freq_menu = msg_id_id(msg_id(cls_id("NSMenu"), "alloc"), "initWithTitle:", ns_str("Update Check Frequency"));
    msg_void_id(freq_item, "setTitle:", ns_str("Update Check Frequency"));
    for (int i = 0; i < 7; i++) {
        id mi = make_menu_item(k_mac_upd_labels[i], "actSetUpdateFreq:", "", g_mac.delegate);
        msg_void_long(mi, "setTag:", (long)i);
        g_mac.upd_freq_items[i] = mi;
        msg_void_id(freq_menu, "addItem:", mi);
    }
    msg_void_id(freq_item, "setSubmenu:", freq_menu);
    msg_void_id(app_menu, "addItem:", freq_item);
    sync_update_menu_state();
    msg_void_id(app_menu, "addItem:", msg_id(cls_id("NSMenuItem"), "separatorItem"));
    msg_void_id(app_menu, "addItem:", make_menu_item("Quit xImage", "terminate:", "q", g_mac.app));
    msg_void_id(app_item, "setSubmenu:", app_menu);
    msg_void_id(menubar, "addItem:", app_item);

    /* File menu */
    id file_item = msg_id(msg_id(cls_id("NSMenuItem"), "alloc"), "init");
    id file_menu = msg_id_id(msg_id(cls_id("NSMenu"), "alloc"), "initWithTitle:", ns_str("File"));
    msg_void_id(file_menu, "addItem:", make_menu_item("Open Folder or Image...", "actOpenFolder:", "o", g_mac.delegate));
    msg_void_id(file_menu, "addItem:", make_menu_item("Save Edits", "actSave:", "s", g_mac.delegate));
    msg_void_id(file_item, "setSubmenu:", file_menu);
    msg_void_id(menubar, "addItem:", file_item);

    /* Edit menu */
    id edit_item = msg_id(msg_id(cls_id("NSMenuItem"), "alloc"), "init");
    id edit_menu = msg_id_id(msg_id(cls_id("NSMenu"), "alloc"), "initWithTitle:", ns_str("Edit"));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Undo", "actUndo:", "z", g_mac.delegate));
    msg_void_id(edit_menu, "addItem:", msg_id(cls_id("NSMenuItem"), "separatorItem"));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Rotate Left 90", "actRotL:", "", g_mac.delegate));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Rotate Right 90", "actRotR:", "", g_mac.delegate));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Grayscale", "actGray:", "", g_mac.delegate));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Sepia", "actSepia:", "", g_mac.delegate));
    msg_void_id(edit_menu, "addItem:", make_menu_item("Auto Level", "actAuto:", "", g_mac.delegate));
    msg_void_id(edit_item, "setSubmenu:", edit_menu);
    msg_void_id(menubar, "addItem:", edit_item);

    /* View menu */
    id view_item = msg_id(msg_id(cls_id("NSMenuItem"), "alloc"), "init");
    id view_menu = msg_id_id(msg_id(cls_id("NSMenu"), "alloc"), "initWithTitle:", ns_str("View"));
    msg_void_id(view_menu, "addItem:", make_menu_item("Toggle Full Screen", "actFullscreen:", "f", g_mac.delegate));
    msg_void_id(view_menu, "addItem:", make_menu_item("Previous Image", "actPrev:", "", g_mac.delegate));
    msg_void_id(view_menu, "addItem:", make_menu_item("Next Image", "actNext:", "", g_mac.delegate));
    msg_void_id(view_menu, "addItem:", make_menu_item("Cycle Theme (System / Light / Dark)", "actTheme:", "", g_mac.delegate));
    msg_void_id(view_item, "setSubmenu:", view_menu);
    msg_void_id(menubar, "addItem:", view_item);

    msg_void_id(g_mac.app, "setMainMenu:", menubar);
}

static id make_button(id parent, const char *title, const char *action_sel, CGFloat x, CGFloat y, CGFloat w, CGFloat h) {
    id btn = msg_id_rect(msg_id(cls_id("NSButton"), "alloc"), "initWithFrame:", CGRectMake(x, y, w, h));
    msg_void_id(btn, "setTitle:", ns_str(title));
    msg_void_ulong(btn, "setBezelStyle:", X_NS_BEZEL_ROUNDED);
    msg_void_ulong(btn, "setButtonType:", X_NS_BUTTON_MOMENTARY);
    msg_void_id(btn, "setFont:", msg_id_dbl(cls_id("NSFont"), "systemFontOfSize:", 11.5));
    msg_void_id(btn, "setTarget:", g_mac.delegate);
    msg_void_sel(btn, "setAction:", sel(action_sel));
    msg_void_id(parent, "addSubview:", btn);
    return btn;
}

int main(int argc, char **argv) {
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--version") == 0 || strcmp(argv[i], "-v") == 0) {
            printf("xImage %s\n", XIMAGE_VERSION_STR);
            return 0;
        }
    }
    id pool = pool_push();
    memset(&g_mac, 0, sizeof(g_mac));
    g_mac.current_idx = -1;
    g_mac.fit_mode = true;
    g_mac.zoom = 1.0;

    xl_settings_data_dir(g_mac.data_dir, sizeof(g_mac.data_dir), NULL);
    xl_settings_load(&g_mac.settings, NULL);

    /* Capture CLI file/folder argument (ignoring macOS LaunchServices flags like -psn_...) */
    for (int i = 1; i < argc; i++) {
        if (argv[i] && argv[i][0] && argv[i][0] != '-') {
            snprintf(g_mac.pending_open_path, sizeof(g_mac.pending_open_path), "%s", argv[i]);
            break;
        }
    }

    register_cocoa_classes();

    g_mac.app = msg_id(cls_id("NSApplication"), "sharedApplication");
    msg_bool_long(g_mac.app, "setActivationPolicy:", X_NS_ACTIVATION_POLICY_REGULAR);

    g_mac.delegate = msg_id(msg_id(cls_id("XImageAppDelegate"), "alloc"), "init");
    msg_void_id(g_mac.app, "setDelegate:", g_mac.delegate);
    build_menu_bar();

    int ww = g_mac.settings.win_w >= 640 ? g_mac.settings.win_w : 1280;
    int wh = g_mac.settings.win_h >= 420 ? g_mac.settings.win_h : 800;
    CGRect win_rc = CGRectMake(g_mac.settings.has_win_placement ? g_mac.settings.win_x : 120,
                               g_mac.settings.has_win_placement ? g_mac.settings.win_y : 100,
                               (CGFloat)ww, (CGFloat)wh);
    unsigned long mask = X_NS_WIN_TITLED | X_NS_WIN_CLOSABLE | X_NS_WIN_MINIATURIZABLE | X_NS_WIN_RESIZABLE;
    g_mac.window = ((id (*)(id, SEL, CGRect, unsigned long, unsigned long, BOOL))objc_msgSend)(
        msg_id(cls_id("XImageWindow"), "alloc"),
        sel("initWithContentRect:styleMask:backing:defer:"),
        win_rc, mask, X_NS_BACKING_BUFFERED, NO);
    msg_void_id(g_mac.window, "setTitle:", ns_str("xImage " XIMAGE_VERSION_STR));
    msg_void_id(g_mac.window, "setDelegate:", g_mac.delegate);
    msg_void_size(g_mac.window, "setMinSize:", CGSizeMake(720, 480));
    msg_void_ulong(g_mac.window, "setCollectionBehavior:", X_NS_COLL_FULLSCREEN_PRIMARY);
    if (!g_mac.settings.has_win_placement) msg_void(g_mac.window, "center");

    g_mac.content_view = msg_id(g_mac.window, "contentView");

    /* Toolbar */
    g_mac.toolbar_view = msg_id_rect(msg_id(cls_id("NSView"), "alloc"), "initWithFrame:", CGRectMake(0, 0, (CGFloat)ww, 38));
    msg_void_id(g_mac.content_view, "addSubview:", g_mac.toolbar_view);

    const struct { const char *lbl; const char *act; CGFloat w; } btns[] = {
        {"Open", "actOpenFolder:", 54}, {"Full Screen", "actFullscreen:", 82},
        {"<", "actPrev:", 30}, {">", "actNext:", 30},
        {"Rot L", "actRotL:", 52}, {"Rot R", "actRotR:", 54},
        {"Gray", "actGray:", 48}, {"Sepia", "actSepia:", 52}, {"Auto", "actAuto:", 48},
        {"Undo", "actUndo:", 50}, {"Save", "actSave:", 50},
        {"System", "actTheme:", 64}, {"Update", "actUpdate:", 62}
    };
    CGFloat bx = 8.0;
    for (int i = 0; i < 13; i++) {
        id b = make_button(g_mac.toolbar_view, btns[i].lbl, btns[i].act, bx, 6, btns[i].w, 26);
        if (strcmp(btns[i].act, "actTheme:") == 0) g_mac.theme_btn = b;
        bx += btns[i].w + 4.0;
    }

    g_mac.addr_field = msg_id_rect(msg_id(cls_id("NSTextField"), "alloc"), "initWithFrame:", CGRectMake(760, 7, 480, 24));
    msg_void_id(g_mac.addr_field, "setFont:", msg_id_dbl(cls_id("NSFont"), "systemFontOfSize:", 12.0));
    msg_void_id(g_mac.addr_field, "setTarget:", g_mac.delegate);
    msg_void_sel(g_mac.addr_field, "setAction:", sel("actAddrEnter:"));
    msg_void_id(g_mac.toolbar_view, "addSubview:", g_mac.addr_field);

    /* Main panes */
    g_mac.preview_view = msg_id_rect(msg_id(cls_id("XImagePreviewView"), "alloc"), "initWithFrame:", CGRectMake(0, 0, 340, 500));
    msg_void_id(g_mac.content_view, "addSubview:", g_mac.preview_view);

    g_mac.hist_view = msg_id_rect(msg_id(cls_id("XImageHistView"), "alloc"), "initWithFrame:", CGRectMake(0, 0, 340, 130));
    msg_void_id(g_mac.content_view, "addSubview:", g_mac.hist_view);

    g_mac.scroll_view = msg_id_rect(msg_id(cls_id("NSScrollView"), "alloc"), "initWithFrame:", CGRectMake(344, 24, 900, 700));
    msg_void_bool(g_mac.scroll_view, "setHasVerticalScroller:", YES);
    msg_void_bool(g_mac.scroll_view, "setHasHorizontalScroller:", NO);
    msg_void_bool(g_mac.scroll_view, "setAutohidesScrollers:", YES);
    g_mac.thumb_view = msg_id_rect(msg_id(cls_id("XImageThumbView"), "alloc"), "initWithFrame:", CGRectMake(0, 0, 900, 700));
    msg_void_id(g_mac.scroll_view, "setDocumentView:", g_mac.thumb_view);
    msg_void_id(g_mac.content_view, "addSubview:", g_mac.scroll_view);

    /* Status bar */
    g_mac.status_label = msg_id_rect(msg_id(cls_id("NSTextField"), "alloc"), "initWithFrame:", CGRectMake(6, 2, (CGFloat)ww - 12, 20));
    msg_void_bool(g_mac.status_label, "setEditable:", NO);
    msg_void_bool(g_mac.status_label, "setSelectable:", NO);
    msg_void_bool(g_mac.status_label, "setBezeled:", NO);
    msg_void_bool(g_mac.status_label, "setDrawsBackground:", NO);
    msg_void_id(g_mac.status_label, "setFont:", msg_id_dbl(cls_id("NSFont"), "systemFontOfSize:", 11.5));
    msg_void_id(g_mac.status_label, "setStringValue:", ns_str(" Ready"));
    msg_void_id(g_mac.content_view, "addSubview:", g_mac.status_label);

    apply_macos_theme();
    layout_views();

    msg_void(g_mac.app, "run");

    if (g_mac.update_timer) {
        dispatch_source_cancel(g_mac.update_timer);
        dispatch_release(g_mac.update_timer);
        g_mac.update_timer = NULL;
    }
    mac_thumb_pool_stop();
    if (g_mac.current_cg) CGImageRelease(g_mac.current_cg);
    xl_img_free(g_mac.current);
    for (int i = 0; i < g_mac.undo_count; i++) xl_img_free(g_mac.undo_stack[i]);
    for (int i = 0; i < g_mac.redo_count; i++) xl_img_free(g_mac.redo_stack[i]);
    free_folder_items();
    pool_pop(pool);
    return 0;
}
