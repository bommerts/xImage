#define _GNU_SOURCE
#include "ximage_linux_core.h"
#include <gtk/gtk.h>
#include <curl/curl.h>
#include <dirent.h>
#include <limits.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <unistd.h>

typedef struct {
    XLSettings settings;
    char data_dir[1024];
    char current_folder[1024];

    GtkWidget *win;
    GtkWidget *addr_entry;
    GtkWidget *filter_entry;
    GtkWidget *thumb_flow;
    GtkWidget *preview_area;
    GtkWidget *hist_area;
    GtkWidget *status_label;
    GtkWidget *theme_btn;

    XLImage *current;
    XLImage *undo_stack[XIMAGE_MAX_HISTORY];
    int undo_count;
    XLImage *redo_stack[XIMAGE_MAX_HISTORY];
    int redo_count;
    char current_file[1024];
    XLHistogram hist;

    double zoom;
    bool fit_mode;
    bool magnifying;
    double mag_x, mag_y;

    char **folder_files;
    int file_count;
    int current_idx;
} AppCtx;

static AppCtx g_ctx;

/* ==================== Theme (Light / Dark / Follow System) ==================== */

static bool detect_linux_dark_theme(void) {
    FILE *p = popen("gsettings get org.gnome.desktop.interface color-scheme 2>/dev/null", "r");
    if (p) {
        char buf[128] = {0};
        if (fgets(buf, sizeof(buf), p)) {
            pclose(p);
            if (strstr(buf, "prefer-dark")) return true;
            if (strstr(buf, "default") || strstr(buf, "prefer-light")) return false;
        } else {
            pclose(p);
        }
    }
    const char *gt = getenv("GTK_THEME");
    return (gt && (strstr(gt, "dark") || strstr(gt, "Dark")));
}

static bool is_linux_dark_effective(void) {
    return (g_ctx.settings.theme_mode == XTHEME_DARK) ? true
         : (g_ctx.settings.theme_mode == XTHEME_LIGHT ? false : detect_linux_dark_theme());
}

static void apply_linux_theme(void) {
    bool dark = is_linux_dark_effective();
    GtkSettings *gs = gtk_settings_get_default();
    if (gs) g_object_set(gs, "gtk-application-prefer-dark-theme", dark ? TRUE : FALSE, NULL);
    if (g_ctx.theme_btn) {
        gtk_button_set_label(GTK_BUTTON(g_ctx.theme_btn),
                             g_ctx.settings.theme_mode == XTHEME_LIGHT ? "Light"
                             : (g_ctx.settings.theme_mode == XTHEME_DARK ? "Dark" : "System"));
    }
    if (g_ctx.preview_area) gtk_widget_queue_draw(g_ctx.preview_area);
    if (g_ctx.hist_area) gtk_widget_queue_draw(g_ctx.hist_area);
}

/* ==================== GdkPixbuf <-> XLImage ==================== */

static XLImage *load_file_xl(const char *path) {
    GError *err = NULL;
    GdkPixbuf *pb = gdk_pixbuf_new_from_file(path, &err);
    if (!pb) { if (err) g_error_free(err); return NULL; }
    GdkPixbuf *rot = gdk_pixbuf_apply_embedded_orientation(pb);
    g_object_unref(pb);
    GdkPixbuf *rgba = gdk_pixbuf_add_alpha(rot, FALSE, 0, 0, 0);
    g_object_unref(rot);

    int w = gdk_pixbuf_get_width(rgba), h = gdk_pixbuf_get_height(rgba), rs = gdk_pixbuf_get_rowstride(rgba);
    const guchar *px = gdk_pixbuf_get_pixels(rgba);
    XLImage *im = xl_img_create(w, h);
    if (im) {
        for (int y = 0; y < h; y++) memcpy(im->rgba + y * im->stride, px + y * rs, (size_t)w * 4);
    }
    g_object_unref(rgba);
    return im;
}

static GdkPixbuf *xl_to_pixbuf(const XLImage *im) {
    if (!im) return NULL;
    GdkPixbuf *pb = gdk_pixbuf_new(GDK_COLORSPACE_RGB, TRUE, 8, im->width, im->height);
    guchar *dst = gdk_pixbuf_get_pixels(pb);
    int rs = gdk_pixbuf_get_rowstride(pb);
    for (int y = 0; y < im->height; y++) memcpy(dst + y * rs, im->rgba + y * im->stride, (size_t)im->width * 4);
    return pb;
}

static bool save_file_xl(const XLImage *im, const char *path) {
    GdkPixbuf *pb = xl_to_pixbuf(im);
    if (!pb) return false;
    const char *dot = strrchr(path, '.');
    const char *type = (dot && (strcasecmp(dot, ".jpg") == 0 || strcasecmp(dot, ".jpeg") == 0)) ? "jpeg"
                     : (dot && strcasecmp(dot, ".bmp") == 0 ? "bmp" : "png");
    GError *err = NULL;
    gboolean ok = gdk_pixbuf_save(pb, path, type, &err, NULL);
    if (err) g_error_free(err);
    g_object_unref(pb);
    return ok != FALSE;
}

/* ==================== Undo / Redo & Refresh ==================== */

static void update_status(void) {
    char buf[512];
    const char *tmode = g_ctx.settings.theme_mode == XTHEME_LIGHT ? "Light"
                      : (g_ctx.settings.theme_mode == XTHEME_DARK ? "Dark" : "Follow System");
    if (g_ctx.current) {
        const char *fn = strrchr(g_ctx.current_file, '/'); fn = fn ? fn + 1 : g_ctx.current_file;
        snprintf(buf, sizeof(buf), " %d images  |  %s (%dx%d)  |  Unique Colors: %d  |  Theme: %s",
                 g_ctx.file_count, fn, g_ctx.current->width, g_ctx.current->height, g_ctx.hist.unique_colors, tmode);
    } else {
        snprintf(buf, sizeof(buf), " %d images  |  Theme: %s", g_ctx.file_count, tmode);
    }
    gtk_label_set_text(GTK_LABEL(g_ctx.status_label), buf);
}

static void refresh_preview(void) {
    if (g_ctx.current) xl_histogram(g_ctx.current, &g_ctx.hist);
    else memset(&g_ctx.hist, 0, sizeof(g_ctx.hist));
    gtk_widget_queue_draw(g_ctx.preview_area);
    gtk_widget_queue_draw(g_ctx.hist_area);
    update_status();
}

static void commit_edit(XLImage *next) {
    if (!next) return;
    if (g_ctx.current) {
        if (g_ctx.undo_count >= XIMAGE_MAX_HISTORY) {
            xl_img_free(g_ctx.undo_stack[0]);
            memmove(&g_ctx.undo_stack[0], &g_ctx.undo_stack[1], sizeof(XLImage *) * (XIMAGE_MAX_HISTORY - 1));
            g_ctx.undo_count--;
        }
        g_ctx.undo_stack[g_ctx.undo_count++] = g_ctx.current;
    }
    for (int i = 0; i < g_ctx.redo_count; i++) xl_img_free(g_ctx.redo_stack[i]);
    g_ctx.redo_count = 0;
    g_ctx.current = next;
    refresh_preview();
}

static void select_file_index(int idx) {
    if (idx < 0 || idx >= g_ctx.file_count) return;
    g_ctx.current_idx = idx;
    snprintf(g_ctx.current_file, sizeof(g_ctx.current_file), "%s", g_ctx.folder_files[idx]);
    for (int i = 0; i < g_ctx.undo_count; i++) xl_img_free(g_ctx.undo_stack[i]);
    for (int i = 0; i < g_ctx.redo_count; i++) xl_img_free(g_ctx.redo_stack[i]);
    g_ctx.undo_count = g_ctx.redo_count = 0;
    xl_img_free(g_ctx.current);
    g_ctx.current = load_file_xl(g_ctx.current_file);
    g_ctx.fit_mode = true;
    g_ctx.zoom = 1.0;
    refresh_preview();
}

/* ==================== Preview Canvas + Magnifier & Histogram ==================== */

static gboolean on_draw_preview(GtkWidget *w, cairo_t *cr, gpointer data) {
    (void)data;
    int aw = gtk_widget_get_allocated_width(w), ah = gtk_widget_get_allocated_height(w);
    if (is_linux_dark_effective()) cairo_set_source_rgb(cr, 0.08, 0.09, 0.11);
    else cairo_set_source_rgb(cr, 0.90, 0.91, 0.93);
    cairo_paint(cr);
    if (!g_ctx.current) return FALSE;

    GdkPixbuf *pb = xl_to_pixbuf(g_ctx.current);
    double sc = g_ctx.fit_mode ? fmin((double)aw / g_ctx.current->width, (double)ah / g_ctx.current->height) : g_ctx.zoom;
    int dw = (int)(g_ctx.current->width * sc), dh = (int)(g_ctx.current->height * sc);
    if (dw < 1) dw = 1; if (dh < 1) dh = 1;
    GdkPixbuf *scaled = gdk_pixbuf_scale_simple(pb, dw, dh, GDK_INTERP_BILINEAR);
    int ox = (aw - dw) / 2, oy = (ah - dh) / 2;
    gdk_cairo_set_source_pixbuf(cr, scaled, ox, oy);
    cairo_paint(cr);

    if (g_ctx.magnifying && g_ctx.settings.magnifier_enabled) {
        int msz = g_ctx.settings.magnifier_size;
        double mz = g_ctx.settings.magnifier_zoom;
        double ix = (g_ctx.mag_x - ox) / sc, iy = (g_ctx.mag_y - oy) / sc;
        double lx = g_ctx.mag_x - msz * 0.5, ly = g_ctx.mag_y - msz * 0.5;
        cairo_save(cr);
        cairo_rectangle(cr, lx, ly, msz, msz);
        cairo_clip(cr);
        cairo_translate(cr, lx + msz * 0.5 - ix * mz, ly + msz * 0.5 - iy * mz);
        cairo_scale(cr, mz, mz);
        gdk_cairo_set_source_pixbuf(cr, pb, 0, 0);
        cairo_paint(cr);
        cairo_restore(cr);
        cairo_set_source_rgb(cr, 0.27, 0.58, 0.97);
        cairo_set_line_width(cr, 2.0);
        cairo_rectangle(cr, lx, ly, msz, msz);
        cairo_stroke(cr);
    }

    g_object_unref(scaled);
    g_object_unref(pb);
    return FALSE;
}

static gboolean on_preview_press(GtkWidget *w, GdkEventButton *ev, gpointer data) {
    (void)w; (void)data;
    if (ev->button == 1 && g_ctx.current) {
        g_ctx.magnifying = true; g_ctx.mag_x = ev->x; g_ctx.mag_y = ev->y;
        gtk_widget_queue_draw(g_ctx.preview_area);
    }
    return TRUE;
}

static gboolean on_preview_motion(GtkWidget *w, GdkEventMotion *ev, gpointer data) {
    (void)w; (void)data;
    if (g_ctx.magnifying) { g_ctx.mag_x = ev->x; g_ctx.mag_y = ev->y; gtk_widget_queue_draw(g_ctx.preview_area); }
    return TRUE;
}

static gboolean on_preview_release(GtkWidget *w, GdkEventButton *ev, gpointer data) {
    (void)w; (void)ev; (void)data;
    g_ctx.magnifying = false;
    gtk_widget_queue_draw(g_ctx.preview_area);
    return TRUE;
}

static gboolean on_draw_hist(GtkWidget *w, cairo_t *cr, gpointer data) {
    (void)data;
    int aw = gtk_widget_get_allocated_width(w), ah = gtk_widget_get_allocated_height(w);
    if (is_linux_dark_effective()) cairo_set_source_rgb(cr, 0.11, 0.13, 0.16);
    else cairo_set_source_rgb(cr, 0.94, 0.95, 0.96);
    cairo_paint(cr);
    if (g_ctx.hist.max_count <= 0) return FALSE;
    const int *series[4] = { g_ctx.hist.lum, g_ctx.hist.red, g_ctx.hist.green, g_ctx.hist.blue };
    const double col[4][3] = { {0.7,0.72,0.76}, {0.94,0.27,0.27}, {0.13,0.77,0.37}, {0.23,0.51,0.96} };
    for (int s = 0; s < 4; s++) {
        cairo_set_source_rgb(cr, col[s][0], col[s][1], col[s][2]);
        cairo_set_line_width(cr, 1.2);
        for (int i = 0; i < 256; i++) {
            double x = (i / 255.0) * aw;
            double y = ah - 4 - ((double)series[s][i] / g_ctx.hist.max_count) * (ah - 10);
            if (i == 0) cairo_move_to(cr, x, y); else cairo_line_to(cr, x, y);
        }
        cairo_stroke(cr);
    }
    return FALSE;
}

/* ==================== Folder Loading ==================== */

static void on_thumb_activated(GtkFlowBox *box, GtkFlowBoxChild *child, gpointer data) {
    (void)box; (void)data;
    int idx = gtk_flow_box_child_get_index(child);
    select_file_index(idx);
}

static int cmp_str_ci(const void *a, const void *b) {
    return strcasecmp(*(const char *const *)a, *(const char *const *)b);
}

static void load_folder(const char *folder) {
    DIR *d = opendir(folder);
    if (!d) return;
    snprintf(g_ctx.current_folder, sizeof(g_ctx.current_folder), "%s", folder);
    snprintf(g_ctx.settings.last_folder, sizeof(g_ctx.settings.last_folder), "%s", folder);
    gtk_entry_set_text(GTK_ENTRY(g_ctx.addr_entry), folder);

    GList *children = gtk_container_get_children(GTK_CONTAINER(g_ctx.thumb_flow));
    for (GList *l = children; l; l = l->next) gtk_widget_destroy(GTK_WIDGET(l->data));
    g_list_free(children);

    for (int i = 0; i < g_ctx.file_count; i++) free(g_ctx.folder_files[i]);
    free(g_ctx.folder_files);
    g_ctx.folder_files = NULL; g_ctx.file_count = 0;

    int cap = 64;
    g_ctx.folder_files = (char **)calloc((size_t)cap, sizeof(char *));
    struct dirent *ent;
    while ((ent = readdir(d)) != NULL) {
        if (ent->d_name[0] == '.') continue;
        char full[1024]; snprintf(full, sizeof(full), "%s/%s", folder, ent->d_name);
        struct stat st; if (stat(full, &st) != 0 || S_ISDIR(st.st_mode)) continue;
        if (!xl_is_supported_ext(full)) continue;
        if (g_ctx.file_count >= cap) { cap *= 2; g_ctx.folder_files = (char **)realloc(g_ctx.folder_files, sizeof(char *) * (size_t)cap); }
        g_ctx.folder_files[g_ctx.file_count++] = strdup(full);
    }
    closedir(d);

    if (g_ctx.file_count > 1) qsort(g_ctx.folder_files, (size_t)g_ctx.file_count, sizeof(char *), cmp_str_ci);

    for (int i = 0; i < g_ctx.file_count; i++) {
        GtkWidget *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 4);
        GdkPixbuf *th = gdk_pixbuf_new_from_file_at_scale(g_ctx.folder_files[i], g_ctx.settings.thumb_size, g_ctx.settings.thumb_size, TRUE, NULL);
        GtkWidget *img = th ? gtk_image_new_from_pixbuf(th) : gtk_image_new_from_icon_name("image-x-generic", GTK_ICON_SIZE_DIALOG);
        if (th) g_object_unref(th);
        const char *fn = strrchr(g_ctx.folder_files[i], '/'); fn = fn ? fn + 1 : g_ctx.folder_files[i];
        GtkWidget *lbl = gtk_label_new(fn);
        gtk_label_set_ellipsize(GTK_LABEL(lbl), PANGO_ELLIPSIZE_END);
        gtk_label_set_max_width_chars(GTK_LABEL(lbl), 20);
        gtk_box_pack_start(GTK_BOX(box), img, TRUE, TRUE, 2);
        gtk_box_pack_start(GTK_BOX(box), lbl, FALSE, FALSE, 2);
        gtk_container_add(GTK_CONTAINER(g_ctx.thumb_flow), box);
    }
    gtk_widget_show_all(g_ctx.thumb_flow);
    if (g_ctx.file_count > 0) select_file_index(0);
    else update_status();
}

/* ==================== Toolbar Actions & GitHub Auto-Update ==================== */

typedef struct { char *data; size_t len; } CurlBuf;

static size_t curl_write_cb(void *ptr, size_t sz, size_t nm, void *ud) {
    CurlBuf *b = (CurlBuf *)ud;
    size_t add = sz * nm;
    b->data = (char *)realloc(b->data, b->len + add + 1);
    memcpy(b->data + b->len, ptr, add);
    b->len += add; b->data[b->len] = 0;
    return add;
}

static void check_github_updates_interactive(GtkWidget *parent) {
    CURL *c = curl_easy_init();
    if (!c) return;
    char url[256];
    snprintf(url, sizeof(url), "https://api.github.com/repos/%s/%s/releases/latest",
             g_ctx.settings.github_owner, g_ctx.settings.github_repo);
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

    XLUpdateRelease rel;
    if (res == CURLE_OK && buf.data && xl_parse_github_release(buf.data, XIMAGE_VERSION_MAJOR, XIMAGE_VERSION_MINOR, XIMAGE_VERSION_PATCH, &rel)) {
        GtkWidget *dlg = gtk_message_dialog_new(GTK_WINDOW(parent), GTK_DIALOG_MODAL, GTK_MESSAGE_INFO, GTK_BUTTONS_OK,
            rel.update_available ? "New xImage release %s is available!\n%s" : "xImage v%s is up to date (latest: %s).",
            rel.update_available ? rel.tag_name : XIMAGE_VERSION_STR,
            rel.update_available ? rel.html_url : rel.tag_name);
        gtk_dialog_run(GTK_DIALOG(dlg));
        gtk_widget_destroy(dlg);
    }
    free(buf.data);
}

static void on_rot_l(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_rotate90(g_ctx.current, 3)); }
static void on_rot_r(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_rotate90(g_ctx.current, 1)); }
static void on_gray(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_grayscale(g_ctx.current)); }
static void on_sepia(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_sepia(g_ctx.current)); }
static void on_auto(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_auto_level(g_ctx.current)); }
static void on_undo(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.undo_count > 0) { g_ctx.redo_stack[g_ctx.redo_count++] = g_ctx.current; g_ctx.current = g_ctx.undo_stack[--g_ctx.undo_count]; refresh_preview(); } }
static void on_save(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current && g_ctx.current_file[0]) save_file_xl(g_ctx.current, g_ctx.current_file); }
static void on_update(GtkWidget *w, gpointer d){ (void)w; (void)d; check_github_updates_interactive(g_ctx.win); }
static void on_theme_cycle(GtkWidget *w, gpointer d) {
    (void)w; (void)d;
    g_ctx.settings.theme_mode = (XThemeMode)(((int)g_ctx.settings.theme_mode + 1) % 3);
    apply_linux_theme();
    xl_settings_save(&g_ctx.settings, NULL);
    update_status();
}
static void on_open_folder(GtkWidget *w, gpointer d) {
    (void)w; (void)d;
    GtkWidget *dlg = gtk_file_chooser_dialog_new("Open Folder", GTK_WINDOW(g_ctx.win), GTK_FILE_CHOOSER_ACTION_SELECT_FOLDER,
                                                 "_Cancel", GTK_RESPONSE_CANCEL, "_Open", GTK_RESPONSE_ACCEPT, NULL);
    if (gtk_dialog_run(GTK_DIALOG(dlg)) == GTK_RESPONSE_ACCEPT) {
        char *f = gtk_file_chooser_get_filename(GTK_FILE_CHOOSER(dlg));
        if (f) { load_folder(f); g_free(f); }
    }
    gtk_widget_destroy(dlg);
}
static void on_fullscreen(GtkWidget *w, gpointer d) {
    (void)w; (void)d;
    static bool fs = false; fs = !fs;
    if (fs) gtk_window_fullscreen(GTK_WINDOW(g_ctx.win));
    else gtk_window_unfullscreen(GTK_WINDOW(g_ctx.win));
}
static void on_addr_enter(GtkEntry *e, gpointer d) { (void)d; load_folder(gtk_entry_get_text(e)); }

static gboolean on_win_delete(GtkWidget *w, GdkEvent *ev, gpointer d) {
    (void)ev; (void)d;
    gint x, y, ww, hh;
    gtk_window_get_position(GTK_WINDOW(w), &x, &y);
    gtk_window_get_size(GTK_WINDOW(w), &ww, &hh);
    g_ctx.settings.has_win_placement = true;
    g_ctx.settings.win_x = x; g_ctx.settings.win_y = y;
    g_ctx.settings.win_w = ww; g_ctx.settings.win_h = hh;
    g_ctx.settings.win_maximized = gtk_window_is_maximized(GTK_WINDOW(w)) != FALSE;
    xl_settings_save(&g_ctx.settings, NULL);
    return FALSE;
}

int main(int argc, char **argv) {
    for (int i = 1; i < argc; i++) {
        if (strcmp(argv[i], "--version") == 0 || strcmp(argv[i], "-v") == 0) {
            printf("xImage %s\n", XIMAGE_VERSION_STR);
            return 0;
        }
    }
    gtk_init(&argc, &argv);
    memset(&g_ctx, 0, sizeof(g_ctx));
    xl_settings_data_dir(g_ctx.data_dir, sizeof(g_ctx.data_dir), NULL);
    xl_settings_load(&g_ctx.settings, NULL);
    apply_linux_theme();

    g_ctx.win = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(g_ctx.win), "xImage " XIMAGE_VERSION_STR);
    gtk_window_set_default_icon_name("ximage");
    if (!gtk_window_set_icon_from_file(GTK_WINDOW(g_ctx.win), "/usr/share/icons/hicolor/256x256/apps/ximage.png", NULL)) {
        gtk_window_set_icon_from_file(GTK_WINDOW(g_ctx.win), "assets/ximage-icon-256.png", NULL);
    }
    gtk_window_set_default_size(GTK_WINDOW(g_ctx.win), g_ctx.settings.win_w, g_ctx.settings.win_h);
    if (g_ctx.settings.has_win_placement) gtk_window_move(GTK_WINDOW(g_ctx.win), g_ctx.settings.win_x, g_ctx.settings.win_y);
    if (g_ctx.settings.win_maximized) gtk_window_maximize(GTK_WINDOW(g_ctx.win));
    g_signal_connect(g_ctx.win, "delete-event", G_CALLBACK(on_win_delete), NULL);
    g_signal_connect(g_ctx.win, "destroy", G_CALLBACK(gtk_main_quit), NULL);

    GtkWidget *root = gtk_box_new(GTK_ORIENTATION_VERTICAL, 0);
    gtk_container_add(GTK_CONTAINER(g_ctx.win), root);

    /* Toolbar */
    GtkWidget *tb = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 4);
    gtk_container_set_border_width(GTK_CONTAINER(tb), 6);
    const struct { const char *lbl; GCallback cb; } btns[] = {
        {"Open Folder", G_CALLBACK(on_open_folder)}, {"Full Screen", G_CALLBACK(on_fullscreen)},
        {"Rot L", G_CALLBACK(on_rot_l)}, {"Rot R", G_CALLBACK(on_rot_r)},
        {"Gray", G_CALLBACK(on_gray)}, {"Sepia", G_CALLBACK(on_sepia)},
        {"Auto", G_CALLBACK(on_auto)}, {"Undo", G_CALLBACK(on_undo)},
        {"Save", G_CALLBACK(on_save)}, {"Check Update", G_CALLBACK(on_update)}
    };
    for (int i = 0; i < 10; i++) {
        GtkWidget *b = gtk_button_new_with_label(btns[i].lbl);
        g_signal_connect(b, "clicked", btns[i].cb, NULL);
        gtk_box_pack_start(GTK_BOX(tb), b, FALSE, FALSE, 0);
    }
    g_ctx.theme_btn = gtk_button_new_with_label("System");
    g_signal_connect(g_ctx.theme_btn, "clicked", G_CALLBACK(on_theme_cycle), NULL);
    gtk_box_pack_start(GTK_BOX(tb), g_ctx.theme_btn, FALSE, FALSE, 0);
    apply_linux_theme();

    g_ctx.addr_entry = gtk_entry_new();
    g_signal_connect(g_ctx.addr_entry, "activate", G_CALLBACK(on_addr_enter), NULL);
    gtk_box_pack_start(GTK_BOX(tb), g_ctx.addr_entry, TRUE, TRUE, 4);
    gtk_box_pack_start(GTK_BOX(root), tb, FALSE, FALSE, 0);

    /* Main Split Pane */
    GtkWidget *paned = gtk_paned_new(GTK_ORIENTATION_HORIZONTAL);
    gtk_paned_set_position(GTK_PANED(paned), 360);
    gtk_box_pack_start(GTK_BOX(root), paned, TRUE, TRUE, 0);

    GtkWidget *left = gtk_box_new(GTK_ORIENTATION_VERTICAL, 4);
    g_ctx.preview_area = gtk_drawing_area_new();
    gtk_widget_add_events(g_ctx.preview_area, GDK_BUTTON_PRESS_MASK | GDK_BUTTON_RELEASE_MASK | GDK_POINTER_MOTION_MASK);
    g_signal_connect(g_ctx.preview_area, "draw", G_CALLBACK(on_draw_preview), NULL);
    g_signal_connect(g_ctx.preview_area, "button-press-event", G_CALLBACK(on_preview_press), NULL);
    g_signal_connect(g_ctx.preview_area, "motion-notify-event", G_CALLBACK(on_preview_motion), NULL);
    g_signal_connect(g_ctx.preview_area, "button-release-event", G_CALLBACK(on_preview_release), NULL);
    gtk_box_pack_start(GTK_BOX(left), g_ctx.preview_area, TRUE, TRUE, 0);

    g_ctx.hist_area = gtk_drawing_area_new();
    gtk_widget_set_size_request(g_ctx.hist_area, -1, 130);
    g_signal_connect(g_ctx.hist_area, "draw", G_CALLBACK(on_draw_hist), NULL);
    gtk_box_pack_start(GTK_BOX(left), g_ctx.hist_area, FALSE, FALSE, 0);
    gtk_paned_pack1(GTK_PANED(paned), left, FALSE, FALSE);

    GtkWidget *scroll = gtk_scrolled_window_new(NULL, NULL);
    g_ctx.thumb_flow = gtk_flow_box_new();
    gtk_flow_box_set_selection_mode(GTK_FLOW_BOX(g_ctx.thumb_flow), GTK_SELECTION_SINGLE);
    g_signal_connect(g_ctx.thumb_flow, "child-activated", G_CALLBACK(on_thumb_activated), NULL);
    gtk_container_add(GTK_CONTAINER(scroll), g_ctx.thumb_flow);
    gtk_paned_pack2(GTK_PANED(paned), scroll, TRUE, FALSE);

    g_ctx.status_label = gtk_label_new(" Ready");
    gtk_label_set_xalign(GTK_LABEL(g_ctx.status_label), 0.0f);
    gtk_box_pack_start(GTK_BOX(root), g_ctx.status_label, FALSE, FALSE, 4);

    gtk_widget_show_all(g_ctx.win);
    const char *start = (argc > 1) ? argv[1] : g_ctx.settings.last_folder;
    struct stat st_arg;
    char start_dir[1024] = {0};
    char initial_file[1024] = {0};
    if (start && stat(start, &st_arg) == 0 && S_ISREG(st_arg.st_mode)) {
        char resolved[PATH_MAX];
        if (realpath(start, resolved)) snprintf(initial_file, sizeof(initial_file), "%s", resolved);
        else snprintf(initial_file, sizeof(initial_file), "%s", start);
        snprintf(start_dir, sizeof(start_dir), "%s", initial_file);
        char *sl = strrchr(start_dir, '/');
        if (sl) { if (sl == start_dir) sl[1] = 0; else *sl = 0; }
        else snprintf(start_dir, sizeof(start_dir), ".");
        start = start_dir;
    } else if (!start || access(start, R_OK) != 0) {
        start = getenv("HOME") ? getenv("HOME") : "/";
    }
    load_folder(start);
    if (initial_file[0]) {
        for (int i = 0; i < g_ctx.file_count; i++) {
            if (strcmp(g_ctx.folder_files[i], initial_file) == 0) {
                select_file_index(i);
                break;
            }
        }
    }

    gtk_main();
    return 0;
}
