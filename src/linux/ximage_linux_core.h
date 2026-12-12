#ifndef XIMAGE_LINUX_CORE_H
#define XIMAGE_LINUX_CORE_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

#define XIMAGE_VERSION_MAJOR 1
#define XIMAGE_VERSION_MINOR 5
#define XIMAGE_VERSION_PATCH 0
#define XIMAGE_VERSION_STR   "1.5.0"
#define XIMAGE_MAX_HISTORY   25

typedef enum {
    XTHEME_SYSTEM = 0,
    XTHEME_LIGHT  = 1,
    XTHEME_DARK   = 2
} XThemeMode;

typedef enum {
    XRESAMPLE_LANCZOS3 = 0,
    XRESAMPLE_LANCZOS2,
    XRESAMPLE_MITCHELL,
    XRESAMPLE_CATMULLROM,
    XRESAMPLE_BICUBIC,
    XRESAMPLE_SPLINE,
    XRESAMPLE_BILINEAR,
    XRESAMPLE_HERMITE,
    XRESAMPLE_BELL,
    XRESAMPLE_BOX,
    XRESAMPLE_NEAREST,
    XRESAMPLE_COUNT = 11
} XResampleAlg;

typedef enum {
    XFX_DROPSHADOW = 0,
    XFX_FRAMING,
    XFX_BUMPMAP,
    XFX_SKETCH,
    XFX_OILPAINT,
    XFX_LENS,
    XFX_COUNT = 6
} XSpecialFx;

typedef struct {
    int width;
    int height;
    int stride;      /* width * 4 */
    uint8_t *rgba;   /* 32-bit RGBA (matches GdkPixbuf natively!) */
} XLImage;

typedef struct {
    int red[256], green[256], blue[256], lum[256];
    int max_count;
    int unique_colors;
    int64_t total_pixels;
    double mean_lum;
} XLHistogram;

typedef struct {
    XThemeMode theme_mode;
    bool auto_update_enabled;
    int update_check_interval_hours;
    int64_t last_update_check_unix;
    char github_owner[64];
    char github_repo[64];
    int thumb_size;
    bool show_folders;
    int sort_field;
    bool sort_desc;
    char last_folder[1024];
    bool magnifier_enabled;
    int magnifier_size;
    double magnifier_zoom;
    bool single_click_actual;
    bool esc_to_exit;
    int default_jpeg_quality;
    char external_editor[256];
    bool portable_mode;
    bool has_win_placement;
    int win_x, win_y, win_w, win_h;
    bool win_maximized;
} XLSettings;

typedef struct {
    char tag_name[64];
    int major, minor, patch;
    char html_url[256];
    char deb_url[512];
    char deb_name[128];
    char dmg_url[512];
    char dmg_name[128];
    bool update_available;
} XLUpdateRelease;

/* Core image ops */
XLImage *xl_img_create(int w, int h);
XLImage *xl_img_clone(const XLImage *src);
void     xl_img_free(XLImage *img);
const char *xl_resample_name(XResampleAlg alg);
XLImage *xl_resize(const XLImage *src, int dst_w, int dst_h, XResampleAlg alg);
XLImage *xl_rotate90(const XLImage *src, int cw_steps);
XLImage *xl_flip_h(const XLImage *src);
XLImage *xl_flip_v(const XLImage *src);
XLImage *xl_crop(const XLImage *src, int x, int y, int w, int h);
XLImage *xl_blur(const XLImage *src, int radius);
XLImage *xl_sharpen(const XLImage *src, double amount);
XLImage *xl_lighting(const XLImage *src, double shadows, double highlights, double contrast, double sat);
XLImage *xl_colors(const XLImage *src, double bright, double contrast, double gamma, double r_adj, double g_adj, double b_adj);
XLImage *xl_levels(const XLImage *src, int in_b, double mid_g, int in_w, int out_b, int out_w);
XLImage *xl_curves(const XLImage *src, const double y5[5]);
XLImage *xl_grayscale(const XLImage *src);
XLImage *xl_sepia(const XLImage *src);
XLImage *xl_negative(const XLImage *src);
XLImage *xl_auto_level(const XLImage *src);
XLImage *xl_special_fx(const XLImage *src, XSpecialFx fx, int p1, int p2);
XLImage *xl_clone_heal(const XLImage *src, int sx, int sy, int dx, int dy, int radius, bool healing);
XLImage *xl_redeye_remove(const XLImage *src, int x, int y, int w, int h);
void     xl_histogram(const XLImage *img, XLHistogram *out);

/* Metadata & lossless JPEG comment */
bool xl_stage_file(const char *path, char *tmp, size_t cap);
bool xl_finish_file(const char *tmp, const char *path, bool ok);
bool xl_is_supported_ext(const char *path);
bool xl_is_jpeg(const char *path);
bool xl_read_jpeg_comment(const char *path, char *out, size_t cap);
bool xl_write_jpeg_comment_lossless(const char *path, const char *comment);

/* Settings & tags/ratings persistence */
void xl_settings_defaults(XLSettings *s);
void xl_settings_data_dir(char *out, size_t cap, const char *override_app_dir);
void xl_settings_load(XLSettings *s, const char *override_data_dir);
void xl_settings_save(const XLSettings *s, const char *override_data_dir);
void xl_meta_get(const char *data_dir, const char *file_path, bool *tagged, int *rating);
void xl_meta_set(const char *data_dir, const char *file_path, bool tagged, int rating);

/* Batch rename & slideshow transitions (156) */
void xl_expand_rename_template(const char *tmpl, const char *file_path, int seq, char *out, size_t cap);
int  xl_transition_count(void);
const char *xl_transition_name(int idx);

/* GitHub release update parser & schedule */
bool xl_update_should_check(bool enabled, int interval_hours, int64_t last_check_unix, int64_t now_unix, bool is_startup);
bool xl_parse_github_release(const char *json, int cur_maj, int cur_min, int cur_pat, XLUpdateRelease *out);

#endif
