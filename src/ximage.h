#ifndef XIMAGE_H
#define XIMAGE_H

#include <windows.h>
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdio.h>

#define XIMAGE_VERSION_MAJOR 1
#define XIMAGE_VERSION_MINOR 5
#define XIMAGE_VERSION_PATCH 0
#define XIMAGE_VERSION_STR   L"1.5.0"

#define XIMAGE_MAX_HISTORY   30
#define XIMAGE_MAX_FAVS      16
#define XIMAGE_MAX_EDITORS   8
#define XIMAGE_MAX_ANNOTS    256

/* ==================== Enums ==================== */

typedef enum {
    THEME_SYSTEM = 0,
    THEME_LIGHT  = 1,
    THEME_DARK   = 2
} XThemeMode;

typedef enum {
    EFF_THEME_LIGHT = 0,
    EFF_THEME_DARK  = 1
} XEffectiveTheme;

typedef enum {
    WHEEL_ZOOM = 0,
    WHEEL_NEXT_PREV = 1,
    WHEEL_SCROLL = 2
} XWheelAction;

typedef enum {
    MAG_SQUARE = 0,
    MAG_CIRCLE = 1
} XMagShape;

typedef enum {
    SORT_NAME = 0,
    SORT_DATE_MODIFIED = 1,
    SORT_SIZE = 2,
    SORT_TYPE = 3,
    SORT_RATING = 4,
    SORT_CUSTOM = 5
} XSortField;

/* 11 FastStone resampling algorithms */
typedef enum {
    RESAMPLE_LANCZOS3 = 0,
    RESAMPLE_LANCZOS2 = 1,
    RESAMPLE_MITCHELL = 2,
    RESAMPLE_CATMULLROM = 3,
    RESAMPLE_BICUBIC = 4,
    RESAMPLE_SPLINE = 5,
    RESAMPLE_BILINEAR = 6,
    RESAMPLE_HERMITE = 7,
    RESAMPLE_BELL = 8,
    RESAMPLE_BOX = 9,
    RESAMPLE_NEAREST = 10,
    RESAMPLE_COUNT = 11
} XResampleAlg;

typedef enum {
    COLOR_FX_GRAYSCALE = 0,
    COLOR_FX_SEPIA = 1,
    COLOR_FX_NEGATIVE = 2,
    COLOR_FX_AUTO_COLOR = 3,
    COLOR_FX_AUTO_CONTRAST = 4
} XColorEffect;

typedef enum {
    SPECIAL_FX_DROPSHADOW = 0,
    SPECIAL_FX_FRAMING = 1,
    SPECIAL_FX_BUMPMAP = 2,
    SPECIAL_FX_SKETCH = 3,
    SPECIAL_FX_OILPAINT = 4,
    SPECIAL_FX_LENS = 5,
    SPECIAL_FX_COUNT = 6
} XSpecialEffect;

typedef enum {
    ANNOT_ARROW = 0,
    ANNOT_LINE = 1,
    ANNOT_RECT = 2,
    ANNOT_OVAL = 3,
    ANNOT_HIGHLIGHT = 4,
    ANNOT_TEXT = 5,
    ANNOT_CALLOUT = 6,
    ANNOT_FREEHAND = 7
} XAnnotTool;

typedef enum {
    CANVAS_TOOL_VIEW = 0,
    CANVAS_TOOL_CLONE = 1,
    CANVAS_TOOL_HEAL = 2,
    CANVAS_TOOL_REDEYE = 3
} XCanvasTool;

/* ==================== Core Image & Editing ==================== */

typedef struct {
    int width;
    int height;
    int stride;      /* width * 4 */
    uint8_t *bgra;   /* 32-bit BGRA */
} XImage;

typedef struct {
    XImage *image;
    int delay_ms;
} XAnimFrame;

typedef struct {
    XImage *current;
    XImage *undo_stack[XIMAGE_MAX_HISTORY];
    int undo_count;
    XImage *redo_stack[XIMAGE_MAX_HISTORY];
    int redo_count;
    wchar_t source_path[MAX_PATH];
    bool is_dirty;
    bool saved_copy;
    int saved_depth; /* -1 when the saved revision is no longer in history */
} XEditSession;

typedef struct {
    double shadows;     /* -100..100 */
    double highlights;  /* -100..100 */
    double contrast;    /* -100..100 */
    double saturation;  /* -100..100 */
} XLightingOpts;

typedef struct {
    double brightness;  /* -100..100 */
    double contrast;    /* -100..100 */
    double gamma;       /* 0.1..5.0  */
    double hue;         /* -180..180 */
    double saturation;  /* -100..100 */
    double lightness;   /* -100..100 */
    double red;         /* -100..100 */
    double green;       /* -100..100 */
    double blue;        /* -100..100 */
} XColorOpts;

typedef struct {
    int in_black;       /* 0..254 */
    double mid_gamma;   /* 0.1..5.0 */
    int in_white;       /* 1..255 */
    int out_black;      /* 0..255 */
    int out_white;      /* 0..255 */
    int channel;        /* 0=RGB, 1=R, 2=G, 3=B */
} XLevelsOpts;

typedef struct {
    double y[5];        /* output at x = 0, 64, 128, 192, 255 */
} XCurvesOpts;

typedef struct {
    XSpecialEffect type;
    int param1;         /* blur / border / depth / radius */
    int param2;         /* offset / angle / intensity / lens */
    COLORREF bg_color;
    COLORREF fg_color;
} XSpecialFxOpts;

typedef struct {
    XAnnotTool tool;
    int x1, y1, x2, y2;
    COLORREF color;
    int stroke_width;
    bool shadow;
    wchar_t text[128];
    POINT *pts;
    int pt_count;
} XAnnotation;

typedef struct {
    int src_x, src_y;
    int dst_x, dst_y;
    int radius;
    double hardness;
    double opacity;
    bool is_healing;
} XRetouchStroke;

typedef struct {
    int red[256];
    int green[256];
    int blue[256];
    int lum[256];
    int max_count;
    int unique_colors;
    int64_t total_pixels;
    double mean_lum;
} XHistogram;

/* ==================== Metadata, Browser & Settings ==================== */

typedef struct {
    wchar_t file_path[MAX_PATH];
    int width;
    int height;
    int64_t file_size;
    wchar_t format[32];
    wchar_t camera_make[64];
    wchar_t camera_model[64];
    wchar_t date_taken[64];
    wchar_t exposure[64];
    wchar_t fnumber[32];
    wchar_t iso[32];
    wchar_t focal_length[32];
    int orientation;
    char jpeg_comment[1024];
} XMetadata;

typedef struct {
    wchar_t name[64];
    wchar_t exe_path[MAX_PATH];
    wchar_t args[128];
} XExternalEditor;

typedef struct {
    XThemeMode theme_mode;
    bool auto_update_enabled;
    wchar_t github_owner[64];
    wchar_t github_repo[64];
    int update_check_interval_hours;
    int64_t last_update_check_unix;

    int thumb_size;
    bool show_folders;
    bool show_hidden;
    XSortField sort_field;
    bool sort_desc;
    wchar_t last_folder[MAX_PATH];

    XWheelAction wheel_action;
    bool single_click_actual_size;
    bool auto_rotate_exif;
    bool smooth_scaling;
    bool fs_show_filename;
    bool wrap_navigation;

    bool magnifier_enabled;
    int magnifier_size;
    double magnifier_zoom;
    XMagShape magnifier_shape;

    bool dual_monitor_preview;
    bool allow_dual_instances;
    bool esc_to_exit;
    int default_jpeg_quality;
    bool preserve_exif;
    XResampleAlg default_resample;
    bool portable_mode;

    int fav_count;
    wchar_t favorites[XIMAGE_MAX_FAVS][MAX_PATH];

    int editor_count;
    XExternalEditor editors[XIMAGE_MAX_EDITORS];

    /* Remembered main window placement */
    bool has_win_placement;
    int win_x;
    int win_y;
    int win_w;
    int win_h;
    bool win_maximized;
} XSettings;

typedef struct {
    wchar_t file_path[MAX_PATH];
    bool is_tagged;
    int rating;
    int custom_order;
} XFileMeta;

typedef enum {
    THUMB_NONE    = 0,
    THUMB_LOADING = 1,
    THUMB_READY   = 2
} XThumbState;

typedef struct {
    wchar_t file_path[MAX_PATH];
    wchar_t file_name[MAX_PATH];
    bool is_folder;
    int64_t file_size;
    FILETIME modified;
    int width;
    int height;
    bool is_tagged;
    int rating;
    int custom_order;
    XImage *thumb;
    int thumb_state;       /* XThumbState */
    int thumb_target_w;    /* target box width when generated */
    int thumb_target_h;    /* target box height when generated */
    bool thumb_loaded;     /* kept in sync with thumb_state == THUMB_READY */
} XBrowserItem;

typedef struct {
    int id;
    const wchar_t *name;
    const wchar_t *category;
    int kind;       /* 0=Fade,1=Wipe,2=Slide,3=Zoom,4=Blinds,5=Iris,6=Split,7=Checker,8=Clock,9=Rotate */
    int angle_deg;
    int segments;
    bool reverse;
} XSlideshowTransition;

typedef struct {
    char tag_name[64];
    int major, minor, patch;
    char title[128];
    char notes[4096];
    char html_url[256];
    char asset_url[512];
    char asset_name[128];
    int64_t asset_size;
    char sha256[65];
    bool update_available;
} XUpdateRelease;

enum {
    XUPD_ACT_LATER     = 0,
    XUPD_ACT_DOWNLOAD  = 1,
    XUPD_ACT_VIEW_PAGE = 2
};

typedef struct {
    COLORREF win_bg;
    COLORREF surface_bg;
    COLORREF panel_bg;
    COLORREF canvas_bg;
    COLORREF toolbar_bg;
    COLORREF border;
    COLORREF text_primary;
    COLORREF text_secondary;
    COLORREF accent;
    COLORREF selection_bg;
    COLORREF hover_bg;
    COLORREF input_bg;
    COLORREF tag_badge;
    COLORREF danger;

    HBRUSH br_win_bg;
    HBRUSH br_surface_bg;
    HBRUSH br_panel_bg;
    HBRUSH br_toolbar_bg;
    HBRUSH br_input_bg;
    HBRUSH br_selection_bg;
    HBRUSH br_border;
    HFONT font_ui;
    HFONT font_bold;
    HFONT font_small;
} XTheme;

typedef struct {
    wchar_t out_dir[MAX_PATH];
    wchar_t format[16];     /* jpg, png, bmp, tif, gif, pdf, tga */
    int quality;
    bool overwrite;
    bool enable_resize;
    int resize_w, resize_h;
    bool keep_aspect;
    XResampleAlg resample_alg;
    int rotate_deg;
    bool grayscale;
    bool sepia;
    bool enable_watermark;
    wchar_t watermark_text[128];
} XBatchConvertOpts;

typedef struct {
    wchar_t tmpl[128];      /* e.g. Photo_$Y$M$D_#### */
    int start_num;
    int step;
    wchar_t search[64];
    wchar_t replace[64];
    int case_mode;          /* 0=keep, 1=lower, 2=upper */
} XBatchRenameOpts;

typedef struct {
    int cols;
    int rows;
    int page_w;
    int page_h;
    int margin;
    int spacing;
    COLORREF bg_color;
    COLORREF text_color;
    wchar_t header[128];
    wchar_t footer[128];
    bool show_names;
    bool show_dims;
    bool drop_shadow;
} XContactSheetOpts;

typedef struct {
    int canvas_w;
    int canvas_h;
    COLORREF bg_color;
    COLORREF frame_color;
    int frame_width;
    bool random_tilt;
    bool drop_shadow;
    unsigned int seed;
} XMontageOpts;

typedef struct {
    bool landscape;
    int cols;
    int rows;
    double margin_in;
    bool fit_to_cell;
    bool print_filename;
    wchar_t header[128];
    wchar_t footer[128];
} XPrintOpts;

/* ==================== Globals ==================== */
extern XSettings g_settings;
extern XTheme g_theme;
extern XEffectiveTheme g_effective_theme;

/* ==================== settings.c ==================== */
bool xsettings_normalize_path(const wchar_t *in, wchar_t *out, size_t cap);
bool xsettings_get_parent_dir(const wchar_t *file_path, wchar_t *out_dir, size_t cap);
void xsettings_init_defaults(XSettings *s);
bool xsettings_detect_portable(const wchar_t *app_dir);
void xsettings_get_data_dir(wchar_t *out_dir, size_t cap, const wchar_t *override_app_dir);
void xsettings_load(XSettings *s, const wchar_t *override_data_dir);
void xsettings_save(const XSettings *s, const wchar_t *override_data_dir);
void xsettings_set_portable(XSettings *s, bool enabled, const wchar_t *override_app_dir);
bool xsettings_installed_copy(bool repair);
bool xsettings_register_file_assocs(const wchar_t *override_exe_path, const wchar_t *override_software_root);
void xsettings_unregister_file_assocs(const wchar_t *override_software_root);
bool xsettings_open_default_apps(void);

enum { XDB_TAG = 1, XDB_RATING = 2, XDB_ORDER = 4, XDB_ALL = 7 };
bool xdb_begin(void);
bool xdb_end(void);
void xdb_cancel(void);
bool xdb_update(const wchar_t *path, bool tagged, int rating, int order, int fields);
void xdb_remove(const wchar_t *path);
void xdb_init(const wchar_t *data_dir);
void xdb_shutdown(void);
void xdb_get_meta(const wchar_t *file_path, bool *is_tagged, int *rating, int *custom_order);
void xdb_set_meta(const wchar_t *file_path, bool is_tagged, int rating, int custom_order);
void xdb_rename_entry(const wchar_t *old_path, const wchar_t *new_path);
void xdb_clear_thumb_cache(void);

/* ==================== thumb_cache.c ==================== */
void xthumb_cache_set_limits(uint64_t max_bytes, int max_entries);
void xthumb_cache_init(const wchar_t *cache_dir);
void xthumb_cache_flush_index(void);
void xthumb_cache_shutdown(void);
void xthumb_cache_clear(void);
bool xthumb_cache_lookup(const wchar_t *path, int64_t file_size, uint64_t mtime,
                         uint8_t **out_blob, uint32_t *out_size,
                         int *out_orig_w, int *out_orig_h, uint16_t *out_flags,
                         HANDLE io_evt);
void xthumb_cache_store(const wchar_t *path, int64_t file_size, uint64_t mtime,
                        const uint8_t *blob, uint32_t size,
                        int orig_w, int orig_h, uint16_t flags, uint16_t max_px,
                        HANDLE io_evt);
void xthumb_cache_stats(int *out_entries, uint64_t *out_bytes);

/* ==================== theme.c ==================== */
XEffectiveTheme xtheme_detect_windows_system(void);
XEffectiveTheme xtheme_resolve(XThemeMode mode);
void xtheme_init(XThemeMode mode);
void xtheme_set_mode(XThemeMode mode);
void xtheme_refresh_system(void);
void xtheme_apply_window(HWND hwnd);
void xtheme_style_control(HWND ctrl, int kind); /* 0=Explorer/Scroll, 1=ComboBox, 2=CheckBox/NoTheme */
bool xtheme_handle_menubar_msg(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp, LRESULT *out_res);
void xtheme_draw_button(const DRAWITEMSTRUCT *dis);
void xtheme_cleanup(void);

/* ==================== img_core.c ==================== */
bool ximg_is_supported_file(const wchar_t *path);
XImage *ximg_create(int w, int h);
XImage *ximg_create_uninit(int w, int h);
XImage *ximg_clone(const XImage *src);
void ximg_free(XImage *img);
int ximg_get_frame_count(const wchar_t *path);
bool ximg_get_dimensions(const wchar_t *path, int *out_w, int *out_h);
XImage *ximg_load(const wchar_t *path, int frame_index, bool auto_orient);
XAnimFrame *ximg_load_animation(const wchar_t *path, int *out_count);
void ximg_free_animation(XAnimFrame *frames, int count);
XImage *ximg_generate_thumbnail(const wchar_t *path, int max_size, int *orig_w, int *orig_h);
XImage *ximg_generate_thumbnail_ex(void *wic_factory, uint8_t *scratch_buf, size_t scratch_cap,
                                   HANDLE cache_io_evt, const wchar_t *path,
                                   int64_t file_size, uint64_t mtime,
                                   int max_w, int max_h, int *orig_w, int *orig_h);
FILE *xfile_stage(const wchar_t *path, wchar_t tmp[MAX_PATH]);
bool xfile_finish(FILE *f, const wchar_t *tmp, const wchar_t *path, bool ok, bool replace);
bool ximg_save_ex(const XImage *img, const wchar_t *path, int quality, bool replace);
bool ximg_save(const XImage *img, const wchar_t *path, int quality);
uint8_t *ximg_encode_memory(const XImage *img, const wchar_t *ext, int quality, size_t *out_size);
bool ximg_save_pdf_pages(XImage **pages, int page_count, const wchar_t *pdf_path, int jpeg_quality);
bool ximg_has_alpha(const XImage *img);
XImage *ximg_downscale_fast(const XImage *src, int dw, int dh);
void ximg_draw_checkerboard(HDC hdc, int dx, int dy, int dw, int dh);
void ximg_draw_to_hdc(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh, bool smooth);
void ximg_draw_to_hdc_ex(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh, bool smooth, bool checkerboard);
void ximg_draw_subrect_to_hdc(HDC hdc, const XImage *img, int dx, int dy, int dw, int dh,
                              int sx, int sy, int sw, int sh, bool smooth, bool checkerboard);
bool ximg_copy_to_clipboard(HWND owner, const XImage *img);
bool ximg_copy_file_to_clipboard(HWND owner, const wchar_t *path);
bool ximg_copy_text_to_clipboard(HWND owner, const wchar_t *text);

/* ==================== img_edit.c ==================== */
const wchar_t *xedit_resample_name(XResampleAlg alg);
void xsession_init(XEditSession *s, XImage *initial, const wchar_t *path);
void xsession_init_take(XEditSession *s, XImage *initial_owned, const wchar_t *path);
void xsession_mark_saved(XEditSession *s);
int xbrowser_reorder(int *indices, bool *selected, int count, int active, int from, int to);
void xsession_commit(XEditSession *s, XImage *new_img);
bool xsession_undo(XEditSession *s);
bool xsession_redo(XEditSession *s);
void xsession_free(XEditSession *s);

XImage *xedit_resize(const XImage *src, int dst_w, int dst_h, XResampleAlg alg);
XImage *xedit_rotate90(const XImage *src, int clockwise_steps);
XImage *xedit_rotate_arbitrary(const XImage *src, double degrees, COLORREF bg);
XImage *xedit_flip_h(const XImage *src);
XImage *xedit_flip_v(const XImage *src);
XImage *xedit_crop(const XImage *src, int x, int y, int w, int h);
XImage *xedit_sharpen(const XImage *src, double amount);
XImage *xedit_blur(const XImage *src, int radius);
XImage *xedit_lighting(const XImage *src, const XLightingOpts *opts);
XImage *xedit_colors(const XImage *src, const XColorOpts *opts);
XImage *xedit_levels(const XImage *src, const XLevelsOpts *opts);
XImage *xedit_curves(const XImage *src, const XCurvesOpts *opts);
XImage *xedit_color_effect(const XImage *src, XColorEffect fx);
XImage *xedit_special_effect(const XImage *src, const XSpecialFxOpts *opts);
XImage *xedit_clone_or_heal(const XImage *src, const XRetouchStroke *stroke);
XImage *xedit_redeye_removal(const XImage *src, int x, int y, int w, int h);
XImage *xedit_render_annotations(const XImage *src, const XAnnotation *annots, int count);
void xedit_compute_histogram(const XImage *img, XHistogram *out_hist);

/* ==================== metadata.c ==================== */
bool xmeta_is_jpeg(const wchar_t *path);
void xmeta_read(const wchar_t *path, XMetadata *out_meta);
bool xmeta_read_jpeg_comment(const wchar_t *path, char *out_buf, size_t cap);
bool xmeta_write_jpeg_comment_lossless(const wchar_t *path, const char *comment);

/* ==================== batch.c ==================== */
void xbatch_expand_template(const wchar_t *tmpl, const wchar_t *file_path, int seq, wchar_t *out_stem, size_t cap);
int xbatch_convert(const wchar_t **files, int count, const XBatchConvertOpts *opts, int *out_failed);
int xbatch_rename(const wchar_t **files, int count, const XBatchRenameOpts *opts, int *out_failed);
XImage *xcreate_contact_sheet_page(const wchar_t **files, int count, int page_idx, const XContactSheetOpts *opts);
bool xcreate_save_contact_sheet(const wchar_t **files, int count, const XContactSheetOpts *opts, const wchar_t *out_path);
XImage *xcreate_montage(const wchar_t **files, int count, const XMontageOpts *opts);
bool xcreate_set_wallpaper(const wchar_t *image_path, int style_mode); /* 0=Fill,1=Fit,2=Center */
int xcreate_export_email(const wchar_t **files, int count, int max_dim, int quality, const wchar_t *out_dir, wchar_t *first_out_file);

/* ==================== slideshow_catalog.c ==================== */
int xslide_get_transition_count(void);
const XSlideshowTransition *xslide_get_transition(int index);
void xslide_render(const XSlideshowTransition *tr, const uint32_t *a, const uint32_t *b,
                   uint32_t *dst, int w, int h, double t);

/* ==================== tools_hw.c ==================== */
XImage *xcapture_primary_screen(void);
XImage *xcapture_all_monitors(void);
XImage *xcapture_active_window(void);
XImage *xcapture_rect(int x, int y, int w, int h);
XImage *xcapture_freehand_polygon(const XImage *screen_img, const POINT *pts, int count);
XImage *xscanner_acquire_page(HWND owner);
bool xprint_images(HWND owner, const wchar_t **files, int count, const XPrintOpts *opts);
bool xexternal_launch(const XExternalEditor *ed, const wchar_t *file_path);

/* ==================== updater.c ==================== */
void xupdate_parse_semver(const char *tag, int *maj, int *min, int *pat);
bool xupdate_is_newer(int maj, int min, int pat, int cur_maj, int cur_min, int cur_pat);
bool xupdate_should_check(bool enabled, int interval_hours, int64_t last_check_unix, int64_t now_unix, bool is_startup);
bool xupdate_parse_release_json(const char *json, int cur_maj, int cur_min, int cur_pat, XUpdateRelease *out_rel, bool installed);
bool xupdate_check_github(const wchar_t *owner, const wchar_t *repo, XUpdateRelease *out_rel);
bool xupdate_verify_file(const wchar_t *path, const XUpdateRelease *rel);
bool xupdate_download_asset(const XUpdateRelease *rel, wchar_t *out_local_path, size_t cap);
bool xupdate_create_apply_script(DWORD pid, wchar_t *out_script_path, size_t cap);
bool xupdate_launch_installer(const wchar_t *asset_path, const XUpdateRelease *rel);

/* ==================== UI Controls & Dialogs ==================== */
void xui_canvas_register(HINSTANCE hInst);
HWND xui_canvas_create(HWND parent, HINSTANCE hInst, int id);
void xui_canvas_set_image(HWND hwnd, const XImage *img, bool fit);
void xui_canvas_set_animation(HWND hwnd, XAnimFrame *frames, int count);
void xui_canvas_fit(HWND hwnd);
void xui_canvas_actual_size(HWND hwnd);
void xui_canvas_toggle_fit_actual(HWND hwnd);
void xui_canvas_zoom_step(HWND hwnd, double factor);
void xui_canvas_set_tool(HWND hwnd, XCanvasTool tool);
void xui_canvas_sync_view(HWND hwnd, double zoom, double ox, double oy);
void xui_canvas_get_view(HWND hwnd, double *zoom, double *ox, double *oy);
HMENU xui_build_image_context_menu(bool is_fullscreen, bool has_path,
                                   bool can_undo, bool can_redo,
                                   bool is_tagged, int rating);
bool xui_browse_folder(HWND owner, const wchar_t *title, wchar_t *out_path);

void xui_hist_register(HINSTANCE hInst);
HWND xui_hist_create(HWND parent, HINSTANCE hInst, int id);
void xui_hist_set_data(HWND hwnd, const XHistogram *hist);

void xui_fullscreen_open(HWND owner, const wchar_t **paths, int count, int start_idx, const wchar_t *folder, const RECT *monitor_rect);
bool xui_fullscreen_confirm_edits(void);
void xui_fullscreen_close_active(void);
HWND xui_fullscreen_get_active(void);
void xui_fullscreen_get_last_path(wchar_t *out, size_t cap);
bool xui_fullscreen_was_modified(void);
XImage *xui_fullscreen_take_last_image(wchar_t *out_path, size_t cap);
HWND xui_fullscreen_open_mirror(HWND owner, const RECT *monitor_rect);
void xui_fullscreen_mirror_show(HWND fs_hwnd, const wchar_t *path);

XImage *xui_dlg_resize(HWND owner, const XImage *src);
XImage *xui_dlg_crop(HWND owner, const XImage *src);
XImage *xui_dlg_draw(HWND owner, const XImage *src);
XImage *xui_dlg_adjust_effects(HWND owner, const XImage *src, int initial_tab, XSpecialEffect initial_fx);
bool xui_dlg_save_as_compare(HWND owner, const XImage *src, const wchar_t *src_path, wchar_t *out_saved_path);
void xui_dlg_compare(HWND owner, const wchar_t **paths, int count);
void xui_dlg_slideshow(HWND owner, const wchar_t **paths, int count);
void xui_dlg_batch(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir);
void xui_dlg_contact_sheet(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir);
void xui_dlg_montage(HWND owner, const wchar_t **paths, int count, const wchar_t *default_dir);
void xui_dlg_print(HWND owner, const wchar_t **paths, int count);
void xui_dlg_scanner(HWND owner, const wchar_t *default_dir);
void xui_dlg_email(HWND owner, const wchar_t **paths, int count);
void xui_dlg_exif_comment(HWND owner, const wchar_t *file_path);
bool xui_dlg_settings(HWND owner);
int xui_dlg_update_available(HWND owner, const XUpdateRelease *rel);
XImage *xui_dlg_capture_overlay(HWND owner, const XImage *full_screen, bool freehand);
bool xui_dlg_input_text(HWND owner, const wchar_t *title, const wchar_t *prompt, wchar_t *buf, size_t cap);
bool xui_confirm_edits(HWND owner, XEditSession *s);
bool xui_transfer_file(HWND owner, const wchar_t *source, const wchar_t *target, bool move);
int xui_msgbox(HWND owner, const wchar_t *text, const wchar_t *title, UINT flags);

#endif /* XIMAGE_H */
