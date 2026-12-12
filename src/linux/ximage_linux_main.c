#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif
#include "ximage_linux_core.h"
#include "psd_codec.h"
#include <gtk/gtk.h>
#include <gdk/gdkkeysyms.h>
#include <curl/curl.h>
#include <dirent.h>
#include <limits.h>
#include <math.h>
#include <pthread.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <strings.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

#define LINUX_MAX_THUMB_WORKERS 8

typedef struct {
    int gen;
    int idx;
    GdkPixbuf *pb;
} LinuxThumbResult;

typedef struct {
    XLSettings settings;
    char data_dir[1024];
    char current_folder[PATH_MAX];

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
    int undo_count, saved_depth;
    XLImage *redo_stack[XIMAGE_MAX_HISTORY];
    int redo_count;
    char current_file[PATH_MAX];
    XLHistogram hist;

    double zoom;
    bool fit_mode;
    bool is_fullscreen;
    bool magnifying;
    double mag_x, mag_y;

    char **folder_files;
    GtkWidget **thumb_imgs;
    int file_count;
    int current_idx;

    /* Background multi-threaded thumbnail worker pool */
    pthread_mutex_t thumb_mu;
    pthread_cond_t thumb_cv;
    pthread_t thumb_threads[LINUX_MAX_THUMB_WORKERS];
    int thumb_worker_count;
    bool thumb_pool_ready;
    bool thumb_stop;
    int thumb_gen;
    int thumb_next_idx;
    char **thumb_paths;
    int thumb_path_count;
    int thumb_target_size;

    bool update_check_inflight;
    bool update_prompt_open;
    guint update_timer_id;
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

static bool is_psd_path_c(const char *path) {
    const char *dot = path ? strrchr(path, '.') : NULL;
    return dot && (strcasecmp(dot, ".psd") == 0 || strcasecmp(dot, ".psb") == 0);
}

static XLImage *load_psd_xl(const char *path) {
    FILE *f = fopen(path, "rb");
    if (!f) return NULL;
    int w = 0, h = 0;
    uint8_t *rgba = NULL;
    bool ok = xpsd_decode_fp(f, false, &w, &h, &rgba);
    fclose(f);
    if (!ok || !rgba || w <= 0 || h <= 0) { free(rgba); return NULL; }
    XLImage *im = (XLImage *)calloc(1, sizeof(XLImage));
    if (!im) { free(rgba); return NULL; }
    im->width = w; im->height = h; im->stride = w * 4; im->rgba = rgba;
    return im;
}

static XLImage *load_file_xl(const char *path) {
    if (is_psd_path_c(path)) return load_psd_xl(path);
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
    if (!pb) return NULL;
    guchar *dst = gdk_pixbuf_get_pixels(pb);
    int rs = gdk_pixbuf_get_rowstride(pb);
    for (int y = 0; y < im->height; y++) memcpy(dst + y * rs, im->rgba + y * im->stride, (size_t)im->width * 4);
    return pb;
}

static bool save_current(void) {
    const char *path = g_ctx.current_file;
    const char *dot = strrchr(path, '.');
    const char *type = xl_is_jpeg(path) ? "jpeg" :
        dot && !strcasecmp(dot, ".bmp") ? "bmp" :
        dot && !strcasecmp(dot, ".png") ? "png" : NULL;
    char *copy = NULL;
    if (!type) {
        GtkWidget *dlg = gtk_file_chooser_dialog_new("Save a PNG copy", GTK_WINDOW(g_ctx.win),
            GTK_FILE_CHOOSER_ACTION_SAVE, "_Cancel", GTK_RESPONSE_CANCEL, "_Save", GTK_RESPONSE_ACCEPT, NULL);
        gtk_file_chooser_set_do_overwrite_confirmation(GTK_FILE_CHOOSER(dlg), TRUE);
        gtk_file_chooser_set_current_folder(GTK_FILE_CHOOSER(dlg), g_ctx.current_folder);
        gtk_file_chooser_set_current_name(GTK_FILE_CHOOSER(dlg), "Edited.png");
        if (gtk_dialog_run(GTK_DIALOG(dlg)) == GTK_RESPONSE_ACCEPT)
            copy = gtk_file_chooser_get_filename(GTK_FILE_CHOOSER(dlg));
        gtk_widget_destroy(dlg);
        if (!copy) return false;
        path = copy;
        type = "png";
    }
    char tmp[PATH_MAX];
    GdkPixbuf *pb = xl_to_pixbuf(g_ctx.current);
    bool ok = false;
    if (pb && (!copy || (strrchr(copy, '.') && !strcasecmp(strrchr(copy, '.'), ".png"))) &&
        xl_stage_file(path, tmp, sizeof(tmp))) {
        ok = xl_finish_file(tmp, path, gdk_pixbuf_save(pb, tmp, type, NULL, NULL));
    }
    if (pb) g_object_unref(pb);
    g_free(copy);
    if (ok) g_ctx.saved_depth = g_ctx.undo_count;
    else {
        GtkWidget *dlg = gtk_message_dialog_new(GTK_WINDOW(g_ctx.win), GTK_DIALOG_MODAL,
            GTK_MESSAGE_ERROR, GTK_BUTTONS_OK, "Save failed. Check the file extension and permissions.");
        gtk_dialog_run(GTK_DIALOG(dlg));
        gtk_widget_destroy(dlg);
    }
    return ok;
}

static bool confirm_edits(void) {
    if (!g_ctx.current || g_ctx.saved_depth == g_ctx.undo_count) return true;
    GtkWidget *dlg = gtk_message_dialog_new(GTK_WINDOW(g_ctx.win), GTK_DIALOG_MODAL, GTK_MESSAGE_WARNING,
        GTK_BUTTONS_NONE, "Save changes to %s?", g_ctx.current_file);
    gtk_dialog_add_buttons(GTK_DIALOG(dlg), "_Cancel", GTK_RESPONSE_CANCEL, "_Discard", GTK_RESPONSE_REJECT,
                           "_Save", GTK_RESPONSE_ACCEPT, NULL);
    gint answer = gtk_dialog_run(GTK_DIALOG(dlg));
    gtk_widget_destroy(dlg);
    if (answer == GTK_RESPONSE_REJECT) { g_ctx.saved_depth = g_ctx.undo_count; return true; }
    return answer == GTK_RESPONSE_ACCEPT && save_current();
}

/* ==================== Undo / Redo & Refresh ==================== */

static void update_status(void) {
    char buf[PATH_MAX + 128];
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
    if (g_ctx.saved_depth > g_ctx.undo_count) g_ctx.saved_depth = -1;
    if (g_ctx.current) {
        if (g_ctx.undo_count >= XIMAGE_MAX_HISTORY) {
            xl_img_free(g_ctx.undo_stack[0]);
            memmove(&g_ctx.undo_stack[0], &g_ctx.undo_stack[1], sizeof(XLImage *) * (XIMAGE_MAX_HISTORY - 1));
            g_ctx.undo_count--;
            if (g_ctx.saved_depth >= 0) g_ctx.saved_depth--;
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
    if (!confirm_edits()) return;
    g_ctx.current_idx = idx;
    snprintf(g_ctx.current_file, sizeof(g_ctx.current_file), "%s", g_ctx.folder_files[idx]);
    for (int i = 0; i < g_ctx.undo_count; i++) xl_img_free(g_ctx.undo_stack[i]);
    for (int i = 0; i < g_ctx.redo_count; i++) xl_img_free(g_ctx.redo_stack[i]);
    g_ctx.saved_depth = g_ctx.undo_count = g_ctx.redo_count = 0;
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
    if (dw < 1) dw = 1;
    if (dh < 1) dh = 1;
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

static gboolean on_linux_thumb_ready(gpointer data) {
    LinuxThumbResult *res = (LinuxThumbResult *)data;
    if (res) {
        if (res->gen == g_ctx.thumb_gen && res->idx >= 0 && res->idx < g_ctx.file_count &&
            g_ctx.thumb_imgs && g_ctx.thumb_imgs[res->idx] && res->pb) {
            gtk_image_set_from_pixbuf(GTK_IMAGE(g_ctx.thumb_imgs[res->idx]), res->pb);
        }
        if (res->pb) g_object_unref(res->pb);
        free(res);
    }
    return G_SOURCE_REMOVE;
}

static void *linux_thumb_worker(void *arg) {
    (void)arg;
    for (;;) {
        char path[PATH_MAX] = {0};
        int gen = 0, idx = -1, tsz = 160;

        pthread_mutex_lock(&g_ctx.thumb_mu);
        while (!g_ctx.thumb_stop && (!g_ctx.thumb_paths || g_ctx.thumb_next_idx >= g_ctx.thumb_path_count)) {
            pthread_cond_wait(&g_ctx.thumb_cv, &g_ctx.thumb_mu);
        }
        if (g_ctx.thumb_stop) {
            pthread_mutex_unlock(&g_ctx.thumb_mu);
            break;
        }
        idx = g_ctx.thumb_next_idx++;
        gen = g_ctx.thumb_gen;
        tsz = g_ctx.thumb_target_size > 32 ? g_ctx.thumb_target_size : 160;
        if (idx >= 0 && idx < g_ctx.thumb_path_count && g_ctx.thumb_paths[idx]) {
            snprintf(path, sizeof(path), "%s", g_ctx.thumb_paths[idx]);
        }
        pthread_mutex_unlock(&g_ctx.thumb_mu);

        if (!path[0]) continue;
        GdkPixbuf *pb = NULL;
        if (is_psd_path_c(path)) {
            XLImage *im = load_psd_xl(path);
            if (im) {
                GdkPixbuf *full = xl_to_pixbuf(im);
                xl_img_free(im);
                if (full) {
                    int ow = gdk_pixbuf_get_width(full), oh = gdk_pixbuf_get_height(full);
                    int dw = ow, dh = oh;
                    if (ow > tsz || oh > tsz) {
                        double sc = (double)tsz / (ow > oh ? ow : oh);
                        dw = (int)(ow * sc + 0.5); if (dw < 1) dw = 1;
                        dh = (int)(oh * sc + 0.5); if (dh < 1) dh = 1;
                        pb = gdk_pixbuf_scale_simple(full, dw, dh, GDK_INTERP_BILINEAR);
                        g_object_unref(full);
                    } else {
                        pb = full;
                    }
                }
            }
        } else {
            GdkPixbuf *raw = gdk_pixbuf_new_from_file_at_scale(path, tsz, tsz, TRUE, NULL);
            if (!raw) continue;
            pb = gdk_pixbuf_apply_embedded_orientation(raw);
            g_object_unref(raw);
        }
        if (!pb) continue;

        LinuxThumbResult *res = (LinuxThumbResult *)calloc(1, sizeof(LinuxThumbResult));
        if (res) {
            res->gen = gen;
            res->idx = idx;
            res->pb = pb;
            g_idle_add(on_linux_thumb_ready, res);
        } else {
            g_object_unref(pb);
        }
    }
    return NULL;
}

static void linux_thumb_pool_start(void) {
    if (g_ctx.thumb_pool_ready) return;
    pthread_mutex_init(&g_ctx.thumb_mu, NULL);
    pthread_cond_init(&g_ctx.thumb_cv, NULL);
    g_ctx.thumb_pool_ready = true;
    g_ctx.thumb_stop = false;
    long ncpu = sysconf(_SC_NPROCESSORS_ONLN);
    int nw = (ncpu > 0) ? (int)(ncpu / 2) : 4;
    if (nw < 2) nw = 2;
    if (nw > LINUX_MAX_THUMB_WORKERS) nw = LINUX_MAX_THUMB_WORKERS;
    g_ctx.thumb_worker_count = 0;
    for (int i = 0; i < nw; i++) {
        if (pthread_create(&g_ctx.thumb_threads[i], NULL, linux_thumb_worker, NULL) == 0) {
            g_ctx.thumb_worker_count++;
        }
    }
}

static void linux_thumb_pool_stop(void) {
    if (!g_ctx.thumb_pool_ready) return;
    pthread_mutex_lock(&g_ctx.thumb_mu);
    g_ctx.thumb_stop = true;
    g_ctx.thumb_gen++;
    pthread_cond_broadcast(&g_ctx.thumb_cv);
    pthread_mutex_unlock(&g_ctx.thumb_mu);

    for (int i = 0; i < g_ctx.thumb_worker_count; i++) {
        pthread_join(g_ctx.thumb_threads[i], NULL);
    }
    g_ctx.thumb_worker_count = 0;
    for (int i = 0; i < g_ctx.thumb_path_count; i++) free(g_ctx.thumb_paths[i]);
    free(g_ctx.thumb_paths);
    g_ctx.thumb_paths = NULL;
    g_ctx.thumb_path_count = 0;
    pthread_cond_destroy(&g_ctx.thumb_cv);
    pthread_mutex_destroy(&g_ctx.thumb_mu);
    g_ctx.thumb_pool_ready = false;
}

static void load_folder(const char *input) {
    char folder[PATH_MAX];
    if (!input || !input[0] || strlen(input) >= sizeof(folder)) return;
    snprintf(folder, sizeof(folder), "%s", input);
    DIR *d = opendir(folder);
    if (!d) return;
    if (!confirm_edits()) { closedir(d); return; }
    for (int i = 0; i < g_ctx.undo_count; ++i) xl_img_free(g_ctx.undo_stack[i]);
    for (int i = 0; i < g_ctx.redo_count; ++i) xl_img_free(g_ctx.redo_stack[i]);
    g_ctx.saved_depth = g_ctx.undo_count = g_ctx.redo_count = 0;
    snprintf(g_ctx.current_folder, sizeof(g_ctx.current_folder), "%s", folder);
    snprintf(g_ctx.settings.last_folder, sizeof(g_ctx.settings.last_folder), "%s", folder);
    gtk_entry_set_text(GTK_ENTRY(g_ctx.addr_entry), folder);

    GList *children = gtk_container_get_children(GTK_CONTAINER(g_ctx.thumb_flow));
    for (GList *l = children; l; l = l->next) gtk_widget_destroy(GTK_WIDGET(l->data));
    g_list_free(children);

    for (int i = 0; i < g_ctx.file_count; i++) free(g_ctx.folder_files[i]);
    free(g_ctx.folder_files);
    free(g_ctx.thumb_imgs);
    g_ctx.folder_files = NULL;
    g_ctx.thumb_imgs = NULL;
    g_ctx.file_count = 0;

    int cap = 64;
    g_ctx.folder_files = (char **)calloc((size_t)cap, sizeof(char *));
    struct dirent *ent;
    while ((ent = readdir(d)) != NULL) {
        if (ent->d_name[0] == '.') continue;
        char full[PATH_MAX];
        int len = snprintf(full, sizeof(full), "%s%s%s", folder, folder[strlen(folder)-1] == '/' ? "" : "/", ent->d_name);
        if (len < 0 || (size_t)len >= sizeof(full)) continue;
        struct stat st; if (stat(full, &st) != 0 || S_ISDIR(st.st_mode)) continue;
        if (!xl_is_supported_ext(full)) continue;
        if (g_ctx.file_count >= cap) { cap *= 2; g_ctx.folder_files = (char **)realloc(g_ctx.folder_files, sizeof(char *) * (size_t)cap); }
        g_ctx.folder_files[g_ctx.file_count++] = strdup(full);
    }
    closedir(d);

    if (g_ctx.file_count > 1) qsort(g_ctx.folder_files, (size_t)g_ctx.file_count, sizeof(char *), cmp_str_ci);

    if (g_ctx.file_count > 0) {
        g_ctx.thumb_imgs = (GtkWidget **)calloc((size_t)g_ctx.file_count, sizeof(GtkWidget *));
    }

    int tsz = g_ctx.settings.thumb_size > 32 ? g_ctx.settings.thumb_size : 160;
    for (int i = 0; i < g_ctx.file_count; i++) {
        GtkWidget *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 4);
        GtkWidget *img = gtk_image_new_from_icon_name("image-x-generic", GTK_ICON_SIZE_DIALOG);
        gtk_widget_set_size_request(img, tsz, tsz);
        if (g_ctx.thumb_imgs) g_ctx.thumb_imgs[i] = img;
        const char *fn = strrchr(g_ctx.folder_files[i], '/'); fn = fn ? fn + 1 : g_ctx.folder_files[i];
        GtkWidget *lbl = gtk_label_new(fn);
        gtk_label_set_ellipsize(GTK_LABEL(lbl), PANGO_ELLIPSIZE_END);
        gtk_label_set_max_width_chars(GTK_LABEL(lbl), 20);
        gtk_box_pack_start(GTK_BOX(box), img, TRUE, TRUE, 2);
        gtk_box_pack_start(GTK_BOX(box), lbl, FALSE, FALSE, 2);
        gtk_container_add(GTK_CONTAINER(g_ctx.thumb_flow), box);
    }
    gtk_widget_show_all(g_ctx.thumb_flow);

    /* Kick off parallel background thumbnail generation for the entire folder */
    linux_thumb_pool_start();
    char **job_paths = g_ctx.file_count > 0 ? (char **)calloc((size_t)g_ctx.file_count, sizeof(char *)) : NULL;
    for (int i = 0; i < g_ctx.file_count && job_paths; i++) {
        job_paths[i] = strdup(g_ctx.folder_files[i]);
    }
    pthread_mutex_lock(&g_ctx.thumb_mu);
    char **old_paths = g_ctx.thumb_paths;
    int old_cnt = g_ctx.thumb_path_count;
    g_ctx.thumb_gen++;
    g_ctx.thumb_paths = job_paths;
    g_ctx.thumb_path_count = job_paths ? g_ctx.file_count : 0;
    g_ctx.thumb_next_idx = 0;
    g_ctx.thumb_target_size = tsz;
    pthread_cond_broadcast(&g_ctx.thumb_cv);
    pthread_mutex_unlock(&g_ctx.thumb_mu);
    for (int i = 0; i < old_cnt; i++) free(old_paths[i]);
    free(old_paths);

    if (g_ctx.file_count > 0) select_file_index(0);
    else {
        xl_img_free(g_ctx.current);
        g_ctx.current = NULL;
        g_ctx.current_file[0] = 0;
        refresh_preview();
    }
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

static const int k_linux_upd_hours[] = { 0, 1, 6, 12, 24, 168, 720 };
static const char *k_linux_upd_labels[] = {
    "Every Launch",
    "Every Hour",
    "Every 6 Hours",
    "Every 12 Hours",
    "Daily (Default)",
    "Weekly",
    "Monthly"
};
#define LINUX_UPD_PRESET_COUNT ((int)(sizeof(k_linux_upd_hours) / sizeof(k_linux_upd_hours[0])))

static bool fetch_github_release(const char *owner, const char *repo, XLUpdateRelease *out_rel) {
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

static void show_linux_update_popup(GtkWidget *parent, const XLUpdateRelease *rel) {
    if (!parent || !rel || !rel->update_available) return;
    g_ctx.update_prompt_open = true;
    GtkWidget *dlg = gtk_message_dialog_new(GTK_WINDOW(parent), GTK_DIALOG_MODAL, GTK_MESSAGE_INFO, GTK_BUTTONS_NONE,
        "A new version of xImage (%s) is available!", rel->tag_name);
    gtk_window_set_title(GTK_WINDOW(dlg), "xImage Update Available");
    gtk_message_dialog_format_secondary_text(GTK_MESSAGE_DIALOG(dlg),
        "Installed: v%s   |   Latest: %s\n\n%s",
        XIMAGE_VERSION_STR, rel->tag_name,
        rel->html_url[0] ? rel->html_url : "Visit GitHub Releases to download the latest installer.");
    if (rel->html_url[0]) {
        gtk_dialog_add_button(GTK_DIALOG(dlg), "Open Release Page", GTK_RESPONSE_ACCEPT);
    }
    gtk_dialog_add_button(GTK_DIALOG(dlg), "Later", GTK_RESPONSE_CANCEL);
    gtk_dialog_set_default_response(GTK_DIALOG(dlg), rel->html_url[0] ? GTK_RESPONSE_ACCEPT : GTK_RESPONSE_CANCEL);
    gint resp = gtk_dialog_run(GTK_DIALOG(dlg));
    gtk_widget_destroy(dlg);
    if (resp == GTK_RESPONSE_ACCEPT && rel->html_url[0]) {
        gtk_show_uri_on_window(GTK_WINDOW(parent), rel->html_url, GDK_CURRENT_TIME, NULL);
    }
    g_ctx.update_prompt_open = false;
}

static void check_github_updates_interactive(GtkWidget *parent) {
    XLUpdateRelease rel;
    if (fetch_github_release(g_ctx.settings.github_owner, g_ctx.settings.github_repo, &rel)) {
        g_ctx.settings.last_update_check_unix = (int64_t)time(NULL);
        xl_settings_save(&g_ctx.settings, NULL);
        if (rel.update_available) {
            show_linux_update_popup(parent, &rel);
        } else {
            GtkWidget *dlg = gtk_message_dialog_new(GTK_WINDOW(parent), GTK_DIALOG_MODAL, GTK_MESSAGE_INFO, GTK_BUTTONS_OK,
                "xImage v%s is up to date (latest: %s).", XIMAGE_VERSION_STR, rel.tag_name);
            gtk_dialog_run(GTK_DIALOG(dlg));
            gtk_widget_destroy(dlg);
        }
    }
}

typedef struct {
    char owner[64];
    char repo[64];
} LinuxUpdReq;

typedef struct {
    bool ok;
    XLUpdateRelease rel;
} LinuxUpdRes;

static gboolean on_linux_update_ready(gpointer data) {
    LinuxUpdRes *res = (LinuxUpdRes *)data;
    g_ctx.update_check_inflight = false;
    if (res && g_ctx.win && GTK_IS_WIDGET(g_ctx.win)) {
        if (res->ok) {
            g_ctx.settings.last_update_check_unix = (int64_t)time(NULL);
            xl_settings_save(&g_ctx.settings, NULL);
            if (res->rel.update_available && !g_ctx.update_prompt_open) {
                show_linux_update_popup(g_ctx.win, &res->rel);
            }
        }
    }
    free(res);
    return G_SOURCE_REMOVE;
}

static void *linux_update_worker(void *arg) {
    LinuxUpdReq *req = (LinuxUpdReq *)arg;
    LinuxUpdRes *res = (LinuxUpdRes *)calloc(1, sizeof(LinuxUpdRes));
    if (req && res) {
        res->ok = fetch_github_release(req->owner, req->repo, &res->rel);
    }
    free(req);
    if (res) g_idle_add(on_linux_update_ready, res);
    return NULL;
}

static void linux_maybe_start_auto_update(bool is_startup) {
    if (g_ctx.update_check_inflight || g_ctx.update_prompt_open) return;
    if (!xl_update_should_check(g_ctx.settings.auto_update_enabled,
                                g_ctx.settings.update_check_interval_hours,
                                g_ctx.settings.last_update_check_unix,
                                (int64_t)time(NULL),
                                is_startup)) {
        return;
    }
    LinuxUpdReq *req = (LinuxUpdReq *)calloc(1, sizeof(LinuxUpdReq));
    if (!req) return;
    snprintf(req->owner, sizeof(req->owner), "%s", g_ctx.settings.github_owner);
    snprintf(req->repo, sizeof(req->repo), "%s", g_ctx.settings.github_repo);
    g_ctx.update_check_inflight = true;
    pthread_t tid;
    if (pthread_create(&tid, NULL, linux_update_worker, req) == 0) {
        pthread_detach(tid);
    } else {
        g_ctx.update_check_inflight = false;
        free(req);
    }
}

static gboolean on_linux_update_timer(gpointer data) {
    (void)data;
    linux_maybe_start_auto_update(false);
    return G_SOURCE_CONTINUE;
}

static void on_linux_upd_chk_toggled(GtkToggleButton *btn, gpointer data) {
    GtkWidget *combo = (GtkWidget *)data;
    if (combo) gtk_widget_set_sensitive(combo, gtk_toggle_button_get_active(btn));
}

static void on_settings(GtkWidget *w, gpointer d) {
    (void)w; (void)d;
    GtkWidget *dlg = gtk_dialog_new_with_buttons("xImage Settings", GTK_WINDOW(g_ctx.win),
        GTK_DIALOG_MODAL | GTK_DIALOG_DESTROY_WITH_PARENT,
        "Cancel", GTK_RESPONSE_CANCEL,
        "Save Settings", GTK_RESPONSE_ACCEPT, NULL);
    GtkWidget *area = gtk_dialog_get_content_area(GTK_DIALOG(dlg));
    GtkWidget *box = gtk_box_new(GTK_ORIENTATION_VERTICAL, 10);
    gtk_container_set_border_width(GTK_CONTAINER(box), 14);

    GtkWidget *chk_upd = gtk_check_button_new_with_label("Enable Auto-Update from GitHub Releases");
    gtk_toggle_button_set_active(GTK_TOGGLE_BUTTON(chk_upd), g_ctx.settings.auto_update_enabled ? TRUE : FALSE);
    gtk_box_pack_start(GTK_BOX(box), chk_upd, FALSE, FALSE, 0);

    GtkWidget *frow = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 8);
    GtkWidget *flbl = gtk_label_new("Check Frequency:");
    GtkWidget *cmb_freq = gtk_combo_box_text_new();
    int matched = -1;
    bool has_custom = false;
    int custom_hours = g_ctx.settings.update_check_interval_hours;
    for (int i = 0; i < LINUX_UPD_PRESET_COUNT; i++) {
        gtk_combo_box_text_append_text(GTK_COMBO_BOX_TEXT(cmb_freq), k_linux_upd_labels[i]);
        if (k_linux_upd_hours[i] == g_ctx.settings.update_check_interval_hours) matched = i;
    }
    if (matched < 0 && custom_hours > 0) {
        char clbl[64];
        snprintf(clbl, sizeof(clbl), "Every %d Hours (Custom)", custom_hours);
        gtk_combo_box_text_append_text(GTK_COMBO_BOX_TEXT(cmb_freq), clbl);
        has_custom = true;
        matched = LINUX_UPD_PRESET_COUNT;
    }
    if (matched < 0) matched = 4;
    gtk_combo_box_set_active(GTK_COMBO_BOX(cmb_freq), matched);
    gtk_widget_set_sensitive(cmb_freq, g_ctx.settings.auto_update_enabled ? TRUE : FALSE);
    g_signal_connect(chk_upd, "toggled", G_CALLBACK(on_linux_upd_chk_toggled), cmb_freq);
    gtk_box_pack_start(GTK_BOX(frow), flbl, FALSE, FALSE, 0);
    gtk_box_pack_start(GTK_BOX(frow), cmb_freq, TRUE, TRUE, 0);
    gtk_box_pack_start(GTK_BOX(box), frow, FALSE, FALSE, 0);

    GtkWidget *chk_esc = gtk_check_button_new_with_label("Press Esc key to exit xImage");
    gtk_toggle_button_set_active(GTK_TOGGLE_BUTTON(chk_esc), g_ctx.settings.esc_to_exit ? TRUE : FALSE);
    gtk_box_pack_start(GTK_BOX(box), chk_esc, FALSE, FALSE, 0);

    gtk_container_add(GTK_CONTAINER(area), box);
    gtk_widget_show_all(dlg);

    if (gtk_dialog_run(GTK_DIALOG(dlg)) == GTK_RESPONSE_ACCEPT) {
        g_ctx.settings.auto_update_enabled = gtk_toggle_button_get_active(GTK_TOGGLE_BUTTON(chk_upd)) != FALSE;
        gint sel = gtk_combo_box_get_active(GTK_COMBO_BOX(cmb_freq));
        if (sel >= 0 && sel < LINUX_UPD_PRESET_COUNT) {
            g_ctx.settings.update_check_interval_hours = k_linux_upd_hours[sel];
        } else if (has_custom && sel == LINUX_UPD_PRESET_COUNT) {
            g_ctx.settings.update_check_interval_hours = custom_hours;
        }
        g_ctx.settings.esc_to_exit = gtk_toggle_button_get_active(GTK_TOGGLE_BUTTON(chk_esc)) != FALSE;
        xl_settings_save(&g_ctx.settings, NULL);
        linux_maybe_start_auto_update(false);
    }
    gtk_widget_destroy(dlg);
}

static void on_rot_l(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_rotate90(g_ctx.current, 3)); }
static void on_rot_r(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_rotate90(g_ctx.current, 1)); }
static void on_gray(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_grayscale(g_ctx.current)); }
static void on_sepia(GtkWidget *w, gpointer d) { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_sepia(g_ctx.current)); }
static void on_auto(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current) commit_edit(xl_auto_level(g_ctx.current)); }
static void on_undo(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.undo_count > 0) { g_ctx.redo_stack[g_ctx.redo_count++] = g_ctx.current; g_ctx.current = g_ctx.undo_stack[--g_ctx.undo_count]; refresh_preview(); } }
static void on_save(GtkWidget *w, gpointer d)  { (void)w; (void)d; if (g_ctx.current && g_ctx.current_file[0]) save_current(); }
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
    g_ctx.is_fullscreen = !g_ctx.is_fullscreen;
    if (g_ctx.is_fullscreen) gtk_window_fullscreen(GTK_WINDOW(g_ctx.win));
    else gtk_window_unfullscreen(GTK_WINDOW(g_ctx.win));
}
static gboolean on_win_key_press(GtkWidget *w, GdkEventKey *ev, gpointer d) {
    (void)d;
    if (!ev) return FALSE;
    if (ev->state & (GDK_CONTROL_MASK | GDK_MOD1_MASK | GDK_SHIFT_MASK)) return FALSE;
    if (ev->keyval == GDK_KEY_Return || ev->keyval == GDK_KEY_KP_Enter || ev->keyval == GDK_KEY_F11) {
        GtkWidget *foc = gtk_window_get_focus(GTK_WINDOW(w));
        if (foc && GTK_IS_EDITABLE(foc) && ev->keyval != GDK_KEY_F11) return FALSE;
        if (g_ctx.is_fullscreen) {
            g_ctx.is_fullscreen = false;
            gtk_window_unfullscreen(GTK_WINDOW(w));
            return TRUE;
        }
        if (ev->keyval == GDK_KEY_F11) {
            g_ctx.is_fullscreen = true;
            gtk_window_fullscreen(GTK_WINDOW(w));
            return TRUE;
        }
        return FALSE;
    }
    if (ev->keyval != GDK_KEY_Escape) return FALSE;
    if (g_ctx.is_fullscreen) {
        if (g_ctx.settings.esc_to_exit) {
            gtk_window_close(GTK_WINDOW(w));
            return TRUE;
        }
        g_ctx.is_fullscreen = false;
        gtk_window_unfullscreen(GTK_WINDOW(w));
        return TRUE;
    }
    GtkWidget *foc = gtk_window_get_focus(GTK_WINDOW(w));
    if (foc && GTK_IS_EDITABLE(foc)) {
        if (foc == g_ctx.addr_entry && g_ctx.current_folder[0] &&
            strcmp(gtk_entry_get_text(GTK_ENTRY(g_ctx.addr_entry)), g_ctx.current_folder) != 0) {
            gtk_entry_set_text(GTK_ENTRY(g_ctx.addr_entry), g_ctx.current_folder);
            gtk_window_set_focus(GTK_WINDOW(w), g_ctx.thumb_flow);
            return TRUE;
        }
    }
    if (g_ctx.settings.esc_to_exit) {
        gtk_window_close(GTK_WINDOW(w));
        return TRUE;
    }
    return FALSE;
}
static void on_addr_enter(GtkEntry *e, gpointer d) { (void)d; load_folder(gtk_entry_get_text(e)); }

static gboolean on_win_delete(GtkWidget *w, GdkEvent *ev, gpointer d) {
    (void)ev; (void)d;
    if (!confirm_edits()) return TRUE;
    if (!g_ctx.is_fullscreen) {
        gint x, y, ww, hh;
        gtk_window_get_position(GTK_WINDOW(w), &x, &y);
        gtk_window_get_size(GTK_WINDOW(w), &ww, &hh);
        g_ctx.settings.has_win_placement = true;
        g_ctx.settings.win_x = x; g_ctx.settings.win_y = y;
        g_ctx.settings.win_w = ww; g_ctx.settings.win_h = hh;
        g_ctx.settings.win_maximized = gtk_window_is_maximized(GTK_WINDOW(w)) != FALSE;
        xl_settings_save(&g_ctx.settings, NULL);
    }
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
    g_signal_connect(g_ctx.win, "key-press-event", G_CALLBACK(on_win_key_press), NULL);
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
        {"Save", G_CALLBACK(on_save)}, {"Check Update", G_CALLBACK(on_update)},
        {"Settings", G_CALLBACK(on_settings)}
    };
    for (int i = 0; i < 11; i++) {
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
    char start_dir[PATH_MAX] = {0};
    char initial_file[PATH_MAX] = {0};
    if (start && stat(start, &st_arg) == 0 && S_ISREG(st_arg.st_mode)) {
        if (!realpath(start, initial_file)) {
            if (strlen(start) >= sizeof(initial_file)) return 1;
            memcpy(initial_file, start, strlen(start) + 1);
        }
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

    g_ctx.update_timer_id = g_timeout_add_seconds(300, on_linux_update_timer, NULL);
    linux_maybe_start_auto_update(true);

    gtk_main();
    g_ctx.win = NULL;
    if (g_ctx.update_timer_id) {
        g_source_remove(g_ctx.update_timer_id);
        g_ctx.update_timer_id = 0;
    }
    linux_thumb_pool_stop();
    free(g_ctx.thumb_imgs);
    for (int i = 0; i < g_ctx.file_count; i++) free(g_ctx.folder_files[i]);
    free(g_ctx.folder_files);
    return 0;
}
