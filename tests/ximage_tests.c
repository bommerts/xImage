#include "ximage.h"
#include <objbase.h>
#include <shlobj.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int g_tests_run = 0;
static int g_tests_failed = 0;

#define CHECK(cond, msg) do { \
    g_tests_run++; \
    if (!(cond)) { \
        fprintf(stderr, "FAIL [%s:%d]: %s\n", __FILE__, __LINE__, msg); \
        g_tests_failed++; \
    } \
} while (0)

static XImage *make_pattern(int w, int h) {
    XImage *img = ximg_create(w, h);
    for (int y = 0; y < h; y++) {
        for (int x = 0; x < w; x++) {
            uint8_t *p = img->bgra + y * img->stride + x * 4;
            p[0] = (uint8_t)((x * 2) % 256);
            p[1] = (uint8_t)((y * 2) % 256);
            p[2] = (uint8_t)((x + y) % 256);
            p[3] = 255;
        }
    }
    return img;
}

static void make_temp_dir(wchar_t *out, size_t cap) {
    wchar_t tmp[MAX_PATH];
    GetTempPathW(MAX_PATH, tmp);
    _snwprintf_s(out, cap, _TRUNCATE, L"%sxImage_CTest_%u", tmp, GetTickCount());
    CreateDirectoryW(out, NULL);
}

/* ==================== PSD/PSB Test File Builders ==================== */

static void wr_be16(FILE *f, uint16_t v) {
    uint8_t b[2] = { (uint8_t)(v >> 8), (uint8_t)(v & 0xFF) };
    fwrite(b, 1, 2, f);
}

static void wr_be32(FILE *f, uint32_t v) {
    uint8_t b[4] = { (uint8_t)(v >> 24), (uint8_t)(v >> 16), (uint8_t)(v >> 8), (uint8_t)(v & 0xFF) };
    fwrite(b, 1, 4, f);
}

static void wr_be64(FILE *f, uint64_t v) {
    wr_be32(f, (uint32_t)(v >> 32));
    wr_be32(f, (uint32_t)(v & 0xFFFFFFFFu));
}

static void wr_psd_hdr(FILE *f, uint16_t ver, uint16_t ch, uint32_t w, uint32_t h, uint16_t depth, uint16_t mode) {
    uint8_t resv[6] = {0};
    fwrite("8BPS", 1, 4, f);
    wr_be16(f, ver);
    fwrite(resv, 1, 6, f);
    wr_be16(f, ch);
    wr_be32(f, h);
    wr_be32(f, w);
    wr_be16(f, depth);
    wr_be16(f, mode);
}

static uint32_t test_adler32(const uint8_t *data, size_t len) {
    uint32_t a = 1, b = 0;
    for (size_t i = 0; i < len; i++) {
        a = (a + data[i]) % 65521u;
        b = (b + a) % 65521u;
    }
    return (b << 16) | a;
}

/* Write a valid RFC 1950 zlib stream using stored DEFLATE blocks (btype=0) */
static void wr_zlib_stored(FILE *f, const uint8_t *data, size_t len) {
    uint8_t hdr[2] = { 0x78, 0x01 };
    fwrite(hdr, 1, 2, f);
    size_t pos = 0;
    do {
        size_t chunk = (len - pos > 65535u) ? 65535u : (len - pos);
        uint8_t bfinal = (pos + chunk >= len) ? 1 : 0;
        fwrite(&bfinal, 1, 1, f);
        uint16_t l16 = (uint16_t)chunk;
        uint16_t nl16 = (uint16_t)(~l16);
        uint8_t lb[4] = {
            (uint8_t)(l16 & 0xFF), (uint8_t)(l16 >> 8),
            (uint8_t)(nl16 & 0xFF), (uint8_t)(nl16 >> 8)
        };
        fwrite(lb, 1, 4, f);
        if (chunk > 0) fwrite(data + pos, 1, chunk, f);
        pos += chunk;
    } while (pos < len);
    wr_be32(f, test_adler32(data, len));
}

static void test_slides(void) {
    enum { W = 79, H = 55, N = W*H };
    uint32_t a[N], b[N], out[N], hashes[156];
    for (int i = 0; i < N; ++i) {
        a[i] = 0xff000000u | (i * 65539u & 0xffffff);
        b[i] = a[i] ^ 0xffffff;
    }
    CHECK(xslide_get_transition_count() == 156, "All 156 transitions are available");
    for (int i = 0; i < 156; ++i) {
        const XSlideshowTransition *tr = xslide_get_transition(i);
        xslide_render(tr, a, b, out, W, H, 0);
        CHECK(!memcmp(a, out, sizeof(a)), "Transition starts on previous frame");
        xslide_render(tr, a, b, out, W, H, 1);
        CHECK(!memcmp(b, out, sizeof(b)), "Transition ends on current frame");
        hashes[i] = 2166136261u;
        for (int step = 1; step <= 3; step++) {
            xslide_render(tr, a, b, out, W, H, step * 0.23);
            for (int k = 0; k < N; k++) hashes[i] = (hashes[i] ^ out[k]) * 16777619u;
        }
        int j = 0;
        while (j < i && hashes[j] != hashes[i]) j++;
        if (j < i) fprintf(stderr, "Duplicate effects %d and %d\n", j+1, i+1);
        CHECK(j == i, "Transition draws distinct intermediate frames");
    }
}

static void test_save_guards(const wchar_t *dir, const XImage *img) {
    wchar_t path[MAX_PATH], tmp[MAX_PATH];
    _snwprintf_s(path, MAX_PATH, _TRUNCATE, L"%s\\original.nef", dir);
    FILE *f = _wfopen(path, L"wb");
    if (f) { fputs("original", f); fclose(f); }
    CHECK(!ximg_save(img, path, 90), "Unsupported RAW format cannot be overwritten");
    f = xfile_stage(path, tmp);
    if (f) fputs("partial", f);
    CHECK(f && !xfile_finish(f, tmp, path, false, true) && GetFileAttributesW(tmp) == INVALID_FILE_ATTRIBUTES,
          "Aborted writes discard their temporary output");
    f = _wfopen(path, L"rb");
    char saved[16] = {0};
    CHECK(f && fread(saved, 1, sizeof(saved), f) == 8 && !strcmp(saved, "original"), "Previous file stays intact");
    if (f) fclose(f);

    static const uint8_t gif[] = {
        'G','I','F','8','9','a', 1,0,1,0,128,0,0, 0,0,0,255,255,255,
        44,0,0,0,0,1,0,1,0,0,2,2,68,1,0,
        44,0,0,0,0,1,0,1,0,0,2,2,76,1,0,59
    };
    _snwprintf_s(path, MAX_PATH, _TRUNCATE, L"%s\\two.gif", dir);
    f = _wfopen(path, L"wb");
    if (f) { fwrite(gif, 1, sizeof(gif), f); fclose(f); }
    CHECK(ximg_get_frame_count(path) == 2 && !ximg_save(img, path, 90) &&
          ximg_get_frame_count(path) == 2, "Saving one frame cannot flatten an animated GIF");
}

static uint8_t rounded_channel(double value) {
    return value >= 255.0 ? 255 : (uint8_t)(value + 0.5);
}

static void test_pixel_edits(void) {
    /* Uneven row and pixel splits, repeated colors across pieces, one flat
       channel and extrema confined to opposite ends of the image. */
    const int w = 2049, h = 1025, n = w * h;
    XImage *src = ximg_create(w, h);
    CHECK(src != NULL, "Allocate parallel edit fixture");
    if (!src) return;
    XHistogram expected = {0}, actual;
    int64_t sum = 0;
    for (int i = 0; i < n; ++i) {
        uint8_t *p = src->bgra + i * 4;
        p[0] = (uint8_t)(i == 0 ? 10 : 20 + i % 201);
        p[1] = (uint8_t)(i == n - 1 ? 240 : 30 + (i / 201) % 161);
        p[2] = 107;
        p[3] = (uint8_t)i;
        int lum = (77 * p[2] + 150 * p[1] + 29 * p[0] + 128) / 256;
        expected.blue[p[0]]++;
        expected.green[p[1]]++;
        expected.red[p[2]]++;
        expected.lum[lum]++;
        sum += lum;
    }
    xedit_compute_histogram(src, &actual);
    CHECK(actual.total_pixels == n && actual.unique_colors == 201 * 161 + 2 &&
          actual.max_count == n && actual.mean_lum == (double)sum / n &&
          !memcmp(expected.blue, actual.blue, sizeof(expected.blue)) &&
          !memcmp(expected.green, actual.green, sizeof(expected.green)) &&
          !memcmp(expected.red, actual.red, sizeof(expected.red)) &&
          !memcmp(expected.lum, actual.lum, sizeof(expected.lum)), "Exact histogram across pieces");

    for (int fx = COLOR_FX_GRAYSCALE; fx <= COLOR_FX_AUTO_CONTRAST; ++fx) {
        XImage *dst = xedit_color_effect(src, (XColorEffect)fx);
        bool match = dst && dst->width == w && dst->height == h;
        for (int i = 0; match && i < n; ++i) {
            const uint8_t *p = src->bgra + i * 4;
            uint8_t pixel[4] = {p[0], p[1], p[2], p[3]};
            double b = p[0], g = p[1], r = p[2];
            if (fx == COLOR_FX_GRAYSCALE) {
                pixel[0] = pixel[1] = pixel[2] = rounded_channel(0.299*r + 0.587*g + 0.114*b);
            } else if (fx == COLOR_FX_SEPIA) {
                pixel[0] = rounded_channel(0.272*r + 0.534*g + 0.131*b);
                pixel[1] = rounded_channel(0.349*r + 0.686*g + 0.168*b);
                pixel[2] = rounded_channel(0.393*r + 0.769*g + 0.189*b);
            } else if (fx == COLOR_FX_NEGATIVE) {
                for (int c = 0; c < 3; ++c) pixel[c] = 255 - p[c];
            } else if (fx == COLOR_FX_AUTO_COLOR) {
                pixel[0] = rounded_channel((b - 10) * 255.0 / 210);
                pixel[1] = rounded_channel((g - 30) * 255.0 / 210);
            } else {
                for (int c = 0; c < 3; ++c) pixel[c] = rounded_channel((p[c] - 10) * 255.0 / 230);
            }
            match = !memcmp(pixel, dst->bgra + 4 * i, 4);
        }
        CHECK(match, "Color effect matches scalar calculation and preserves alpha");
        ximg_free(dst);
    }
    for (int turn = 0; turn < 4; ++turn) {
        XImage *dst = turn ? xedit_rotate90(src, turn) : xedit_flip_h(src);
        bool match = dst && dst->width == (turn % 2 ? h : w) && dst->height == (turn % 2 ? w : h);
        for (int y = 0; match && y < h; ++y) {
            for (int x = 0; match && x < w; ++x) {
                int dx = turn == 1 ? h - 1 - y : turn == 3 ? y : w - 1 - x;
                int dy = turn == 1 ? x : turn == 3 ? w - 1 - x : turn == 2 ? h - 1 - y : y;
                match = !memcmp(src->bgra + y * src->stride + 4 * x, dst->bgra + dy * dst->stride + 4 * dx, 4);
            }
        }
        CHECK(match, "Flip and rotations preserve every pixel across uneven tile boundaries");
        ximg_free(dst);
    }
    ximg_free(src);

    uint8_t samples[] = {0, 0, 0, 255, 255, 255, 255, 255, 200, 30, 60, 255, 0, 255, 0, 0};
    XImage strip = {4, 1, 16, samples};
    XImage *preview = ximg_downscale_fast(&strip, 2, 1);
    const uint8_t want[] = {128, 128, 128, 255, 200, 30, 60, 128};
    CHECK(preview && !memcmp(preview->bgra, want, sizeof(want)), "Opaque and transparent preview samples");
    ximg_free(preview);
}

int main(int argc, char **argv) {
    CoInitializeEx(NULL, COINIT_APARTMENTTHREADED);
    test_pixel_edits();
    wchar_t dir[MAX_PATH];
    make_temp_dir(dir, MAX_PATH);

    /* 1. Default Settings: Follow System + Auto-Update Enabled */
    XSettings s;
    xsettings_init_defaults(&s);
    CHECK(s.theme_mode == THEME_SYSTEM, "Default theme must be Follow System");
    CHECK(s.auto_update_enabled == true, "Auto-update should default to enabled");
    CHECK(s.update_check_interval_hours == 24, "Auto-update interval should default to 24 hours");
    CHECK(s.esc_to_exit == true, "Esc key to exit should default to enabled");
    CHECK(wcscmp(s.github_owner, L"bommerts") == 0, "GitHub owner is bommerts");
    CHECK(wcscmp(s.github_repo, L"xImage") == 0, "GitHub repo is xImage");

    /* 2. Theme Resolution (Light / Dark / System) */
    CHECK(xtheme_resolve(THEME_LIGHT) == EFF_THEME_LIGHT, "Light theme resolves to Light");
    CHECK(xtheme_resolve(THEME_DARK) == EFF_THEME_DARK, "Dark theme resolves to Dark");
    xtheme_init(THEME_SYSTEM);
    xtheme_set_mode(THEME_DARK);
    CHECK(g_effective_theme == EFF_THEME_DARK, "Switch to Dark updates effective theme");
    xtheme_set_mode(THEME_LIGHT);
    CHECK(g_effective_theme == EFF_THEME_LIGHT, "Switch to Light updates effective theme");
    xtheme_cleanup();

    /* 3. Portable Mode & Settings Save/Load */
    xsettings_set_portable(&s, true, dir);
    CHECK(xsettings_detect_portable(dir), "Portable marker created");
    wchar_t pdata[MAX_PATH];
    xsettings_get_data_dir(pdata, MAX_PATH, dir);
    s.theme_mode = THEME_DARK;
    s.esc_to_exit = false;
    s.update_check_interval_hours = 0; /* Every Launch */
    s.last_update_check_unix = 1700000123;
    s.has_win_placement = true;
    s.win_x = 120; s.win_y = 80; s.win_w = 1520; s.win_h = 910; s.win_maximized = true;
    xsettings_save(&s, pdata);
    XSettings reloaded;
    xsettings_load(&reloaded, pdata);
    CHECK(reloaded.theme_mode == THEME_DARK, "Persisted theme reloaded cleanly");
    CHECK(reloaded.esc_to_exit == false, "Persisted esc_to_exit=false reloaded cleanly");
    CHECK(reloaded.update_check_interval_hours == 0, "Persisted interval 0 (Every Launch) reloaded cleanly");
    CHECK(reloaded.last_update_check_unix == 1700000123, "Persisted last_update_check_unix reloaded cleanly");
    s.update_check_interval_hours = 168; /* Weekly */
    xsettings_save(&s, pdata);
    xsettings_load(&reloaded, pdata);
    CHECK(reloaded.update_check_interval_hours == 168, "Persisted weekly interval (168h) reloaded cleanly");
    s.update_check_interval_hours = -5;
    xsettings_save(&s, pdata);
    xsettings_load(&reloaded, pdata);
    CHECK(reloaded.update_check_interval_hours == 24, "Negative update interval falls back to 24h default");
    CHECK(reloaded.has_win_placement && reloaded.win_x == 120 && reloaded.win_y == 80 &&
          reloaded.win_w == 1520 && reloaded.win_h == 910 && reloaded.win_maximized,
          "Persisted window size, position, and maximized state reloaded cleanly");

    /* 4. Metadata Database (Tags, Ratings, Custom Order, Rename) */
    wchar_t f1[MAX_PATH], f2[MAX_PATH];
    _snwprintf_s(f1, MAX_PATH, _TRUNCATE, L"%s\\a.jpg", dir);
    _snwprintf_s(f2, MAX_PATH, _TRUNCATE, L"%s\\b.jpg", dir);
    wchar_t dbpath[MAX_PATH];
    _snwprintf_s(dbpath, MAX_PATH, _TRUNCATE, L"%s\\xImage_meta.db", pdata);
    FILE *legacy = _wfopen(dbpath, L"wb");
    if (legacy) {
        uint32_t header[] = {0x584D4442, 1, 1};
        XFileMeta row = {0};
        wcscpy_s(row.file_path, MAX_PATH, f1);
        row.is_tagged = true; row.rating = 3; row.custom_order = 9;
        fwrite(header, sizeof(header), 1, legacy);
        fwrite(&row, sizeof(row), 1, legacy);
        fclose(legacy);
    }
    xdb_init(pdata);
    bool tg = false; int rt = 0, ord = 0;
    xdb_get_meta(f1, &tg, &rt, &ord);
    CHECK(tg && rt == 3 && ord == 9, "Imports existing tags, ratings and custom order");
    CHECK(xdb_begin() && xdb_update(f1, false, 4, 0, XDB_RATING) && xdb_end(),
          "Rating-only change commits");
    xdb_get_meta(f1, &tg, &rt, &ord);
    CHECK(tg && rt == 4 && ord == 9, "DB persists tag, rating, custom order");
    xdb_rename_entry(f1, f2);
    xdb_get_meta(f2, &tg, &rt, &ord);
    CHECK(tg && rt == 4 && ord == 9, "DB tracks renamed file entry");
    xdb_shutdown();
    xdb_init(pdata);
    xdb_get_meta(f1, &tg, &rt, &ord);
    CHECK(!tg && !rt && !ord, "Reopening does not reimport old metadata");
    xdb_get_meta(f2, &tg, &rt, &ord);
    CHECK(tg && rt == 4 && ord == 9, "New metadata survives reopening");
    xdb_remove(f2);
    xdb_get_meta(f2, &tg, &rt, &ord);
    CHECK(!tg && !rt && !ord, "Deleted image metadata is removed");
    wchar_t one[MAX_PATH], two[MAX_PATH];
    _snwprintf_s(one, MAX_PATH, _TRUNCATE, L"%s\\1.jpg", dir);
    _snwprintf_s(two, MAX_PATH, _TRUNCATE, L"%s\\2.jpg", dir);
    const wchar_t *swap[] = { two, one };
    for (int i = 0; i < 2; i++) {
        FILE *f = _wfopen(swap[i], L"wb");
        if (f) { fputc('a' + i, f); fclose(f); }
        xdb_set_meta(swap[i], false, 3+i, 0);
    }
    XBatchRenameOpts ren = {0};
    wcscpy_s(ren.tmpl, _countof(ren.tmpl), L"#");
    ren.start_num = 1;
    int failed = 0;
    CHECK(xbatch_rename(swap, 2, &ren, &failed) == 2 && !failed, "Batch renames can swap names");
    wcscpy_s(ren.tmpl, _countof(ren.tmpl), L"conflict");
    CHECK(!xbatch_rename(swap, 2, &ren, &failed) && failed == 2, "Duplicate destinations cancel the batch");
    for (int i = 0; i < 2; i++) {
        FILE *f = _wfopen(swap[i], L"rb");
        xdb_get_meta(swap[i], NULL, &rt, NULL);
        CHECK(f && fgetc(f) == 'b'-i && rt == 4-i, "Both contents and ratings survive swap and rollback");
        if (f) fclose(f);
    }
    xdb_shutdown();

    int ids[] = {0, 1, 2, 3};
    bool flags[] = {true, false, true, false};
    int active = xbrowser_reorder(ids, flags, 4, 0, 0, 3);
    CHECK(active == 3 && ids[active] == 0 && flags[1] && flags[3] && !flags[0] && !flags[2],
          "Dragging keeps selected flags with the files");
    active = xbrowser_reorder(ids, flags, 4, 1, 3, 0);
    CHECK(active == 2 && ids[active] == 2 && flags[active], "Shifted active file stays selected");

    /* 5. All 11 Resampling Algorithms */
    XImage *pat = make_pattern(100, 80);
    CHECK(RESAMPLE_COUNT == 11, "Must have 11 resampling algorithms");
    for (int i = 0; i < RESAMPLE_COUNT; i++) {
        XImage *rs = xedit_resize(pat, 48, 36, (XResampleAlg)i);
        CHECK(rs != NULL && rs->width == 48 && rs->height == 36, "Resample algorithm succeeds");
        ximg_free(rs);
    }

    /* 6. Multi-level Undo/Redo, Transform, Adjustments, Effects, Retouch & Annotations */
    XEditSession sess;
    xsession_init(&sess, pat, f1);
    xsession_commit(&sess, xedit_rotate90(sess.current, 1));
    CHECK(sess.current->width == 80 && sess.current->height == 100, "Rotate 90 swaps dimensions");
    CHECK(xsession_undo(&sess) && sess.current->width == 100, "Undo restores previous snapshot");
    CHECK(xsession_redo(&sess) && sess.current->width == 80, "Redo re-applies snapshot");
    xsession_mark_saved(&sess);
    CHECK(!sess.is_dirty && xsession_undo(&sess) && sess.is_dirty, "Undo after save has unsaved changes");
    CHECK(xsession_redo(&sess) && !sess.is_dirty, "Redo to saved version is clean");
    xsession_undo(&sess);
    xsession_commit(&sess, xedit_rotate90(sess.current, 3));
    CHECK(sess.is_dirty && !xsession_redo(&sess), "A different edit at the saved depth stays dirty");
    xsession_free(&sess);

    XImage *cr = xedit_crop(pat, 10, 10, 50, 40);
    CHECK(cr && cr->width == 50 && cr->height == 40, "Crop produces exact size");
    ximg_free(cr);

    XLightingOpts lo = { 25, -15, 10, 15 };
    XImage *lit = xedit_lighting(pat, &lo); CHECK(lit != NULL, "Lighting adjustment works"); ximg_free(lit);
    XColorOpts co = { 10, 10, 1.2, 15, 10, 5, 10, -5, 5 };
    XImage *col = xedit_colors(pat, &co); CHECK(col != NULL, "Color adjustment works"); ximg_free(col);
    XLevelsOpts lv = { 10, 1.1, 240, 0, 255, 0 };
    XImage *lvl = xedit_levels(pat, &lv); CHECK(lvl != NULL, "Levels adjustment works"); ximg_free(lvl);
    XCurvesOpts cv = { { 0, 58, 138, 200, 255 } };
    XImage *crv = xedit_curves(pat, &cv); CHECK(crv != NULL, "Curves adjustment works"); ximg_free(crv);

    for (int fx = 0; fx < SPECIAL_FX_COUNT; fx++) {
        XSpecialFxOpts fo = { (XSpecialEffect)fx, 8, 30, RGB(255,255,255), RGB(0,0,0) };
        XImage *fi = xedit_special_effect(pat, &fo);
        CHECK(fi != NULL && fi->width >= pat->width, "Special effect succeeds");
        ximg_free(fi);
    }

    /* Clone, Heal & Red-Eye */
    XRetouchStroke st = { 20, 20, 60, 45, 10, 0.5, 1.0, true };
    XImage *healed = xedit_clone_or_heal(pat, &st); CHECK(healed != NULL, "Healing brush succeeds"); ximg_free(healed);

    XImage *red = ximg_create(40, 40);
    for (int i = 0; i < 40 * 40; i++) { red->bgra[i*4+0]=25; red->bgra[i*4+1]=25; red->bgra[i*4+2]=220; red->bgra[i*4+3]=255; }
    XImage *fixed_eye = xedit_redeye_removal(red, 5, 5, 30, 30);
    CHECK(fixed_eye->bgra[(20*40 + 20)*4 + 2] < 140, "Red-eye removal suppresses red pupil");
    ximg_free(red); ximg_free(fixed_eye);

    /* Histogram & Exact Unique Color Counter */
    XImage *solid = ximg_create(20, 20);
    for (int i = 0; i < 400; i++) { solid->bgra[i*4+0]=200; solid->bgra[i*4+1]=100; solid->bgra[i*4+2]=50; solid->bgra[i*4+3]=255; }
    XHistogram hist;
    xedit_compute_histogram(solid, &hist);
    CHECK(hist.unique_colors == 1 && hist.total_pixels == 400 && hist.red[50] == 400, "Histogram & exact unique colors");
    ximg_free(solid);

    /* 7. WIC Save/Load + Pure-C TGA + Pure-C PDF + Lossless JPEG Comment */
    wchar_t jpg_p[MAX_PATH], tga_p[MAX_PATH], pdf_p[MAX_PATH];
    _snwprintf_s(jpg_p, MAX_PATH, _TRUNCATE, L"%s\\test.jpg", dir);
    _snwprintf_s(tga_p, MAX_PATH, _TRUNCATE, L"%s\\test.tga", dir);
    _snwprintf_s(pdf_p, MAX_PATH, _TRUNCATE, L"%s\\test.pdf", dir);

    CHECK(ximg_save(pat, jpg_p, 92), "Save JPEG via WIC");
    CHECK(ximg_save(pat, tga_p, 100), "Save TGA native");
    CHECK(ximg_save(pat, pdf_p, 90), "Save PDF native");

    XImage *re_tga = ximg_load(tga_p, 0, false);
    CHECK(re_tga && re_tga->width == 100 && re_tga->height == 80, "Reload TGA native");
    ximg_free(re_tga);

    CHECK(xmeta_write_jpeg_comment_lossless(jpg_p, "Lossless JPEG comment!"), "Write lossless JPEG comment");
    char com[256] = {0};
    CHECK(xmeta_read_jpeg_comment(jpg_p, com, sizeof(com)) && strcmp(com, "Lossless JPEG comment!") == 0,
          "Read lossless JPEG comment");

    /* 8. Batch Convert, Batch Rename, Contact Sheet, Montage & 156 Slideshow Transitions */
    test_slides();
    test_save_guards(dir, pat);

    const wchar_t *blist[1] = { jpg_p };
    XBatchConvertOpts bco; memset(&bco, 0, sizeof(bco));
    _snwprintf_s(bco.out_dir, MAX_PATH, _TRUNCATE, L"%s\\conv", dir);
    wcscpy_s(bco.format, 16, L"png"); bco.quality = 90; bco.overwrite = true;
    bco.enable_resize = true; bco.resize_w = 50; bco.resize_h = 40; bco.resample_alg = RESAMPLE_MITCHELL;
    int bfail = 0;
    CHECK(xbatch_convert(blist, 1, &bco, &bfail) == 1 && bfail == 0, "Batch convert succeeds");

    bco.overwrite = false;
    CHECK(xbatch_convert(blist, 1, &bco, &bfail) == 0 && bfail == 1, "Batch conversion skips existing output");

    wchar_t cs_pdf[MAX_PATH]; _snwprintf_s(cs_pdf, MAX_PATH, _TRUNCATE, L"%s\\sheet.pdf", dir);
    XContactSheetOpts cso; memset(&cso, 0, sizeof(cso));
    cso.cols = 2; cso.rows = 2; cso.page_w = 600; cso.page_h = 800; cso.margin = 30; cso.spacing = 16;
    cso.bg_color = RGB(255,255,255); cso.text_color = RGB(20,20,20); cso.show_names = true;
    CHECK(xcreate_save_contact_sheet(blist, 1, &cso, cs_pdf), "Contact sheet PDF export");

    XMontageOpts mo = { 640, 480, RGB(20,24,30), RGB(255,255,255), 8, true, true, 42 };
    XImage *mon = xcreate_montage(blist, 1, &mo);
    CHECK(mon && mon->width == 640 && mon->height == 480, "Artistic montage builds cleanly");
    ximg_free(mon);

    /* 9. GitHub Auto-Update JSON Parser & SemVer Comparison */
    const char *sample_json =
        "{\"tag_name\":\"v2.3.4\",\"name\":\"xImage 2.3.4\",\"body\":\"Lightning-fast C release\",\"html_url\":\"https://github.com/bommerts/xImage/releases/tag/v2.3.4\","
        "\"assets\":["
        "{\"name\":\"xImage-2.3.4-macos-universal.dmg\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-macos-universal.dmg\"},"
        "{\"name\":\"xImage-2.3.4-x86_64.AppImage\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-x86_64.AppImage\"},"
        "{\"name\":\"xImage-ARM64-2.3.4-win.zip\",\"size\":3,\"uploader\":{\"login\":\"test\"},\"digest\":\"sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-ARM64-2.3.4-win.zip\"},"
        "{\"name\":\"xImage-Portable-2.3.4-win-x64.zip\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Portable-2.3.4-win-x64.zip\"},"
        "{\"name\":\"xImage-2.3.4-win-x64.zip\",\"size\":3,\"uploader\":{\"login\":\"test\"},\"digest\":\"sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-win-x64.zip\"},"
        "{\"name\":\"xImage-Setup-2.3.4-arm64.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4-arm64.exe\"},"
        "{\"name\":\"xImage-Setup-2.3.4.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4.exe\"},"
        "{\"name\":\"ximage-2.3.4-1.x86_64.rpm\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage-2.3.4-1.x86_64.rpm\"},"
        "{\"name\":\"ximage_2.3.4_amd64.deb\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage_2.3.4_amd64.deb\"}"
        "]}";
    XUpdateRelease rel;
    CHECK(xupdate_parse_release_json(sample_json, 1, 0, 0, &rel, false), "Parse GitHub release JSON");
    CHECK(rel.update_available && rel.major == 2 && rel.minor == 3 && rel.patch == 4, "Detect newer SemVer");
#if defined(_M_ARM64) || defined(__aarch64__)
    CHECK(strcmp(rel.asset_name, "xImage-ARM64-2.3.4-win.zip") == 0, "Updater prefers ARM64 Windows ZIP on ARM64");
#else
    CHECK(strcmp(rel.asset_name, "xImage-2.3.4-win-x64.zip") == 0, "Updater prefers standard x64 Windows ZIP over ARM64/portable/macOS/Linux");
#endif

    wchar_t downloaded[MAX_PATH];
    _snwprintf_s(downloaded, MAX_PATH, _TRUNCATE, L"%s\\download.zip", dir);
    FILE *asset = _wfopen(downloaded, L"wb");
    if (asset) { fputs("abc", asset); fclose(asset); }
    CHECK(rel.asset_size == 3 && xupdate_verify_file(downloaded, &rel), "Selected asset digest and length verify");
    rel.asset_size++;
    CHECK(!xupdate_verify_file(downloaded, &rel), "Truncated update is rejected");
    rel.asset_size--;
    rel.sha256[0] = '0';
    CHECK(!xupdate_verify_file(downloaded, &rel), "Wrong update digest is rejected");
    rel.sha256[0] = 0;
    CHECK(!xupdate_verify_file(downloaded, &rel), "Missing update digest is rejected");

    CHECK(xupdate_parse_release_json(sample_json, 1, 0, 0, &rel, true), "Installed updater parses release");
#if defined(_M_ARM64) || defined(__aarch64__)
    CHECK(!strcmp(rel.asset_name, "xImage-Setup-2.3.4-arm64.exe"), "Installed ARM64 selects ARM64 installer");
#else
    CHECK(!strcmp(rel.asset_name, "xImage-Setup-2.3.4.exe"), "Installed x64 selects x64 installer");
#endif
    CHECK(!rel.sha256[0] && !rel.asset_size, "Installer cannot inherit a different asset's digest or size");

    /* 9b. Path Normalization & Parent Folder Extraction (including in-place aliasing) */
    {
        wchar_t pbuf[MAX_PATH] = L"\"C:/Users/joefarrell/OneDrive - Farrell Specialty Foods/Pictures/Camera Roll/2026/\"";
        CHECK(xsettings_normalize_path(pbuf, pbuf, MAX_PATH), "In-place path normalization succeeds");
        CHECK(_wcsicmp(pbuf, L"C:\\Users\\joefarrell\\OneDrive - Farrell Specialty Foods\\Pictures\\Camera Roll\\2026") == 0,
              "In-place normalized path preserves spaces, hyphens, and strips quotes/trailing slash");

        wchar_t fbuf[MAX_PATH] = L"C:\\Users\\joefarrell\\OneDrive - Farrell Specialty Foods\\Pictures\\Camera Roll\\2026\\PXL_20261202_211953050.jpg";
        wchar_t parent[MAX_PATH] = {0};
        CHECK(xsettings_get_parent_dir(fbuf, parent, MAX_PATH), "Parent dir extraction succeeds for Explorer image path");
        CHECK(_wcsicmp(parent, L"C:\\Users\\joefarrell\\OneDrive - Farrell Specialty Foods\\Pictures\\Camera Roll\\2026") == 0,
              "Parent dir matches containing folder of opened image");

        /* In-place parent extraction */
        CHECK(xsettings_get_parent_dir(fbuf, fbuf, MAX_PATH), "In-place parent dir extraction succeeds");
        CHECK(_wcsicmp(fbuf, parent) == 0, "In-place parent dir matches out-of-place result");

        /* Drive root parent extraction */
        wchar_t root_file[MAX_PATH] = L"C:\\photo.jpg";
        CHECK(xsettings_get_parent_dir(root_file, root_file, MAX_PATH) && _wcsicmp(root_file, L"C:\\") == 0,
              "Drive root file resolves to drive root folder");
    }

    CHECK(!xupdate_should_check(false, 24, 0, 1000000, true), "Auto-update disabled skips check");
    CHECK(xupdate_should_check(true, 0, 1000000, 1000001, true), "Every Launch checks on startup");
    CHECK(!xupdate_should_check(true, 0, 1000000, 1005000, false), "Every Launch does not re-check on timer");
    CHECK(xupdate_should_check(true, 24, 0, 1000000, false), "Never checked triggers immediately");
    CHECK(!xupdate_should_check(true, 24, 1000000, 1000000 + 23 * 3600, true), "Interval not elapsed skips check");
    CHECK(xupdate_should_check(true, 24, 1000000, 1000000 + 24 * 3600, false), "Interval elapsed triggers check");
    CHECK(xupdate_should_check(true, 168, 1000000, 999000, false), "Backward clock jump triggers check");

    wchar_t script[MAX_PATH];
    CHECK(xupdate_create_apply_script(99999, script, MAX_PATH),
          "Generate self-update apply script");
    DeleteFileW(script);

    /* 10. Windows File Association Registration & Cleanup (isolated HKCU sandbox) */
    wchar_t reg_sandbox[128];
    _snwprintf_s(reg_sandbox, 128, _TRUNCATE, L"Software\\xImage_TestSandbox_%u", GetTickCount());
    CHECK(xsettings_register_file_assocs(L"C:\\Program Files\\xImage\\xImage.exe", reg_sandbox),
          "Register Windows file associations in sandbox");
    {
        wchar_t kbuf[256], vbuf[512] = {0};
        DWORD vsz = sizeof(vbuf), vtype = 0;
        HKEY hk = NULL;
        _snwprintf_s(kbuf, 256, _TRUNCATE, L"%s\\Classes\\.jpg\\OpenWithProgids", reg_sandbox);
        CHECK(RegOpenKeyExW(HKEY_CURRENT_USER, kbuf, 0, KEY_READ, &hk) == ERROR_SUCCESS &&
              RegQueryValueExW(hk, L"xImage.Image", NULL, &vtype, NULL, NULL) == ERROR_SUCCESS,
              ".jpg OpenWithProgids contains xImage.Image");
        if (hk) { RegCloseKey(hk); hk = NULL; }

        _snwprintf_s(kbuf, 256, _TRUNCATE, L"%s\\RegisteredApplications", reg_sandbox);
        CHECK(RegOpenKeyExW(HKEY_CURRENT_USER, kbuf, 0, KEY_READ, &hk) == ERROR_SUCCESS &&
              RegQueryValueExW(hk, L"xImage", NULL, &vtype, (LPBYTE)vbuf, &vsz) == ERROR_SUCCESS &&
              wcsstr(vbuf, L"xImage\\Capabilities") != NULL,
              "RegisteredApplications points to xImage Capabilities");
        if (hk) { RegCloseKey(hk); hk = NULL; }

        _snwprintf_s(kbuf, 256, _TRUNCATE, L"%s\\Classes\\xImage.Image\\shell\\open\\command", reg_sandbox);
        vsz = sizeof(vbuf); vbuf[0] = 0;
        CHECK(RegOpenKeyExW(HKEY_CURRENT_USER, kbuf, 0, KEY_READ, &hk) == ERROR_SUCCESS &&
              RegQueryValueExW(hk, NULL, NULL, &vtype, (LPBYTE)vbuf, &vsz) == ERROR_SUCCESS &&
              wcsstr(vbuf, L"xImage.exe") != NULL && wcsstr(vbuf, L"%1") != NULL,
              "ProgID open command includes exe path and %1");
        if (hk) { RegCloseKey(hk); hk = NULL; }

        xsettings_unregister_file_assocs(reg_sandbox);
        _snwprintf_s(kbuf, 256, _TRUNCATE, L"%s\\Classes\\xImage.Image", reg_sandbox);
        CHECK(RegOpenKeyExW(HKEY_CURRENT_USER, kbuf, 0, KEY_READ, &hk) != ERROR_SUCCESS,
              "Unregister removes xImage.Image ProgID");
        if (hk) { RegCloseKey(hk); hk = NULL; }
        RegDeleteTreeW(HKEY_CURRENT_USER, reg_sandbox);
    }

    /* 11. Fast Header Dimensions, Box-Fit Thumbnail Generation & Bounded Disk Cache */
    {
        wchar_t png_p[MAX_PATH], bmp_p[MAX_PATH], port_p[MAX_PATH];
        _snwprintf_s(png_p, MAX_PATH, _TRUNCATE, L"%s\\dim_test.png", dir);
        _snwprintf_s(bmp_p, MAX_PATH, _TRUNCATE, L"%s\\dim_test.bmp", dir);
        _snwprintf_s(port_p, MAX_PATH, _TRUNCATE, L"%s\\portrait_test.jpg", dir);

        XImage *land = make_pattern(320, 180);
        XImage *port = make_pattern(180, 320);
        CHECK(ximg_save(land, png_p, 90), "Save PNG for dimension & thumbnail tests");
        CHECK(ximg_save(land, bmp_p, 90), "Save BMP for dimension tests");
        CHECK(ximg_save(port, port_p, 90), "Save portrait JPEG for thumbnail tests");

        int dw = 0, dh = 0;
        CHECK(ximg_get_dimensions(jpg_p, &dw, &dh) && dw == 100 && dh == 80, "Fast JPEG header dimensions");
        CHECK(ximg_get_dimensions(png_p, &dw, &dh) && dw == 320 && dh == 180, "Fast PNG header dimensions");
        CHECK(ximg_get_dimensions(bmp_p, &dw, &dh) && dw == 320 && dh == 180, "Fast BMP header dimensions");
        CHECK(ximg_get_dimensions(tga_p, &dw, &dh) && dw == 100 && dh == 80, "Fast TGA header dimensions");

        /* Rectangular box fit: landscape fits width, portrait fits height */
        wchar_t cdir[MAX_PATH];
        _snwprintf_s(cdir, MAX_PATH, _TRUNCATE, L"%s\\tcache_test", dir);
        xthumb_cache_set_limits(128ULL * 1024ULL * 1024ULL, 16000);
        xthumb_cache_init(cdir);

        int ow = 0, oh = 0;
        XImage *th_land = ximg_generate_thumbnail_ex(NULL, NULL, 0, NULL, png_p, 0, 0, 160, 146, &ow, &oh);
        CHECK(th_land != NULL && ow == 320 && oh == 180 && th_land->width == 160 && th_land->height == 90,
              "Landscape thumbnail fits 160x146 box with exact aspect ratio");
        ximg_free(th_land);

        ow = 0; oh = 0;
        XImage *th_port = ximg_generate_thumbnail_ex(NULL, NULL, 0, NULL, port_p, 0, 0, 160, 146, &ow, &oh);
        CHECK(th_port != NULL && ow == 180 && oh == 320 && th_port->width <= 160 && th_port->height == 146,
              "Portrait thumbnail fits 160x146 box for 1:1 blit");
        ximg_free(th_port);

        /* Repeat lookup hits persistent disk cache after restart */
        xthumb_cache_shutdown();
        xthumb_cache_init(cdir);
        int entries = 0; uint64_t cbytes = 0;
        xthumb_cache_stats(&entries, &cbytes);
        CHECK(entries >= 2 && cbytes > 0, "Disk thumbnail cache persists entries across restart");

        ow = 0; oh = 0;
        XImage *th_cached = ximg_generate_thumbnail_ex(NULL, NULL, 0, NULL, port_p, 0, 0, 160, 146, &ow, &oh);
        CHECK(th_cached != NULL && ow == 180 && oh == 320 && th_cached->height == 146,
              "Cached thumbnail reload returns exact dimensions and pixels");
        ximg_free(th_cached);

        /* Bounded disk cache eviction, invalidation, and real disk reclamation */
        xthumb_cache_clear();
        xthumb_cache_set_limits(32768ULL, 12);
        uint8_t dummy_blob[4096];
        memset(dummy_blob, 0x5A, sizeof(dummy_blob));
        for (int i = 0; i < 20; i++) {
            wchar_t fake_path[MAX_PATH];
            _snwprintf_s(fake_path, MAX_PATH, _TRUNCATE, L"C:\\photos\\img_%03d.jpg", i);
            xthumb_cache_store(fake_path, 10000 + i, 50000ULL + (uint64_t)i,
                               dummy_blob, sizeof(dummy_blob), 4000, 3000, 0, 256, NULL);
        }
        xthumb_cache_stats(&entries, &cbytes);
        CHECK(entries <= 12 && cbytes <= 32768ULL, "Bounded cache enforces max entries and byte cap");

        /* Check real file size on disk was reclaimed via compaction */
        wchar_t dat_file[MAX_PATH];
        _snwprintf_s(dat_file, MAX_PATH, _TRUNCATE, L"%s\\xthumbs_v1.dat", cdir);
        WIN32_FILE_ATTRIBUTE_DATA fad;
        bool got_dat = GetFileAttributesExW(dat_file, GetFileExInfoStandard, &fad) != FALSE;
        uint64_t disk_sz = got_dat ? (((uint64_t)fad.nFileSizeHigh << 32) | fad.nFileSizeLow) : 0;
        CHECK(got_dat && disk_sz <= 32768ULL, "Disk cache compaction reclaims real file bytes on disk");

        /* Stale mtime/size must miss cache */
        uint8_t *hit_blob = NULL; uint32_t hit_sz = 0; int how = 0, hoh = 0; uint16_t hfl = 0;
        CHECK(!xthumb_cache_lookup(L"C:\\photos\\img_019.jpg", 99999, 50019ULL, &hit_blob, &hit_sz, &how, &hoh, &hfl, NULL),
              "Cache invalidates when file size changes");
        CHECK(xthumb_cache_lookup(L"C:\\photos\\img_019.jpg", 10019, 50019ULL, &hit_blob, &hit_sz, &how, &hoh, &hfl, NULL) &&
              hit_blob != NULL && hit_sz == sizeof(dummy_blob) && how == 4000 && hoh == 3000,
              "Cache hits for newest un-evicted entry with matching size and mtime");
        free(hit_blob);

        xthumb_cache_clear();
        xthumb_cache_stats(&entries, &cbytes);
        CHECK(entries == 0 && cbytes == 0, "Clear cache removes all entries and resets bytes");
        xthumb_cache_shutdown();

        /* Tiled rotate90 exact corner check */
        XImage *asym = ximg_create(4, 2);
        asym->bgra[0] = 11; asym->bgra[1] = 22; asym->bgra[2] = 33; asym->bgra[3] = 255; /* (0,0) */
        XImage *rot1 = xedit_rotate90(asym, 1); /* 90 CW: (0,0) -> (h-1, 0) = (1, 0) in 2x4 */
        CHECK(rot1 != NULL && rot1->width == 2 && rot1->height == 4 &&
              rot1->bgra[1 * 4 + 0] == 11 && rot1->bgra[1 * 4 + 2] == 33,
              "Tiled rotate90 CW preserves exact pixel placement");
        XImage *rot3 = xedit_rotate90(rot1, 3); /* 270 CW restores original */
        CHECK(rot3 != NULL && rot3->width == 4 && rot3->height == 2 &&
              rot3->bgra[0] == 11 && rot3->bgra[2] == 33,
              "Tiled rotate90 CCW restores exact pixel placement");
        ximg_free(rot3);
        ximg_free(rot1);
        ximg_free(asym);
        ximg_free(land);
        ximg_free(port);
    }

    /* 12. Native Pure-C PSD / PSB Decoder, Dimensions, Thumbnails & Safety */
    {
        CHECK(ximg_is_supported_file(L"C:\\art\\design.psd"), ".psd is recognized as supported");
        CHECK(ximg_is_supported_file(L"C:\\art\\poster.psb"), ".psb is recognized as supported");

        /* 12a. 8-bit RGB PSD (Raw compression = 0) */
        wchar_t psd_rgb[MAX_PATH];
        _snwprintf_s(psd_rgb, MAX_PATH, _TRUNCATE, L"%s\\test_rgb.psd", dir);
        {
            FILE *f = _wfopen(psd_rgb, L"wb");
            wr_psd_hdr(f, 1, 3, 2, 2, 8, 3);
            wr_be32(f, 0); /* Color Mode Data */
            wr_be32(f, 0); /* Image Resources */
            wr_be32(f, 0); /* Layer & Mask Info */
            wr_be16(f, 0); /* Raw */
            uint8_t r[4] = { 255, 0,   0,   200 };
            uint8_t g[4] = { 0,   255, 0,   150 };
            uint8_t b[4] = { 0,   0,   255, 100 };
            fwrite(r, 1, 4, f); fwrite(g, 1, 4, f); fwrite(b, 1, 4, f);
            fclose(f);
        }
        int pw = 0, ph = 0;
        CHECK(ximg_get_dimensions(psd_rgb, &pw, &ph) && pw == 2 && ph == 2, "Fast PSD header dimensions");
        XImage *im_rgb = ximg_load(psd_rgb, 0, false);
        CHECK(im_rgb != NULL && im_rgb->width == 2 && im_rgb->height == 2 &&
              im_rgb->bgra[0] == 0 && im_rgb->bgra[1] == 0 && im_rgb->bgra[2] == 255 && im_rgb->bgra[3] == 255 &&
              im_rgb->bgra[4] == 0 && im_rgb->bgra[5] == 255 && im_rgb->bgra[6] == 0 &&
              im_rgb->bgra[8] == 255 && im_rgb->bgra[9] == 0 && im_rgb->bgra[10] == 0 &&
              im_rgb->bgra[12] == 100 && im_rgb->bgra[13] == 150 && im_rgb->bgra[14] == 200,
              "8-bit RGB Raw PSD decodes exact BGRA pixels");
        CHECK(!ximg_save(im_rgb, psd_rgb, 90), "ximg_save refuses to overwrite PSD with flat PNG");
        ximg_free(im_rgb);

        /* 12b. 8-bit RGBA PSD (RLE PackBits + negative layer_count = merged transparency) */
        wchar_t psd_rle[MAX_PATH];
        _snwprintf_s(psd_rle, MAX_PATH, _TRUNCATE, L"%s\\test_rle_alpha.psd", dir);
        {
            FILE *f = _wfopen(psd_rle, L"wb");
            wr_psd_hdr(f, 1, 4, 4, 2, 8, 3);
            wr_be32(f, 0); /* Color Mode Data */
            wr_be32(f, 0); /* Image Resources */
            /* Layer & Mask Info: 4-byte layer_info_len = 2, int16 layer_count = -1 (merged alpha!) */
            wr_be32(f, 6);
            wr_be32(f, 2);
            wr_be16(f, (uint16_t)(int16_t)-1);
            wr_be16(f, 1); /* RLE PackBits */
            /* 4 channels * 2 rows = 8 row lengths, each encoded as 2-byte repeat run (0xFD = -3 -> 4 copies) */
            for (int i = 0; i < 8; i++) wr_be16(f, 2);
            uint8_t rle_vals[8] = { 10, 20,  30, 40,  50, 60,  128, 255 };
            for (int i = 0; i < 8; i++) {
                uint8_t run[2] = { (uint8_t)(int8_t)-3, rle_vals[i] };
                fwrite(run, 1, 2, f);
            }
            fclose(f);
        }
        XImage *im_rle = ximg_load(psd_rle, 0, false);
        CHECK(im_rle != NULL && im_rle->width == 4 && im_rle->height == 2 &&
              im_rle->bgra[2] == 10 && im_rle->bgra[1] == 30 && im_rle->bgra[0] == 50 && im_rle->bgra[3] == 128 &&
              im_rle->bgra[4 * 4 + 2] == 20 && im_rle->bgra[4 * 4 + 1] == 40 &&
              im_rle->bgra[4 * 4 + 0] == 60 && im_rle->bgra[4 * 4 + 3] == 255,
              "8-bit RGBA RLE PSD with negative layer_count preserves merged alpha");
        ximg_free(im_rle);

        /* 12c. 8-bit RGB PSD with positive layer_count + extra user alpha channel -> opaque alpha=255 */
        wchar_t psd_extra[MAX_PATH];
        _snwprintf_s(psd_extra, MAX_PATH, _TRUNCATE, L"%s\\test_user_alpha.psd", dir);
        {
            FILE *f = _wfopen(psd_extra, L"wb");
            wr_psd_hdr(f, 1, 4, 2, 1, 8, 3);
            wr_be32(f, 0);
            wr_be32(f, 0);
            wr_be32(f, 6);
            wr_be32(f, 2);
            wr_be16(f, 1); /* positive layer_count -> 4th channel is user selection, NOT transparency */
            wr_be16(f, 0); /* Raw */
            uint8_t data[8] = { 80, 90, 100, 110, 120, 130, 0, 0 };
            fwrite(data, 1, 8, f);
            fclose(f);
        }
        XImage *im_extra = ximg_load(psd_extra, 0, false);
        CHECK(im_extra != NULL && im_extra->bgra[2] == 80 && im_extra->bgra[1] == 100 &&
              im_extra->bgra[0] == 120 && im_extra->bgra[3] == 255,
              "Positive layer_count treats extra channel as non-transparency (alpha stays 255)");
        ximg_free(im_extra);

        /* 12d. 16-bit RGB PSD (Raw) */
        wchar_t psd_16[MAX_PATH];
        _snwprintf_s(psd_16, MAX_PATH, _TRUNCATE, L"%s\\test_16bit.psd", dir);
        {
            FILE *f = _wfopen(psd_16, L"wb");
            wr_psd_hdr(f, 1, 3, 2, 1, 16, 3);
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 0);
            wr_be16(f, 65535); wr_be16(f, 0);      /* R */
            wr_be16(f, 32768); wr_be16(f, 65535);  /* G */
            wr_be16(f, 0);     wr_be16(f, 32768);  /* B */
            fclose(f);
        }
        XImage *im_16 = ximg_load(psd_16, 0, false);
        CHECK(im_16 != NULL && im_16->bgra[2] == 255 && im_16->bgra[1] == 128 && im_16->bgra[0] == 0 &&
              im_16->bgra[6] == 0 && im_16->bgra[5] == 255 && im_16->bgra[4] == 128,
              "16-bit RGB PSD converts big-endian 16-bit channels cleanly");
        ximg_free(im_16);

        /* 12e. 32-bit HDR float RGB PSD (ZIP with prediction = 3, TIFF Tech Note 3) */
        wchar_t psd_32[MAX_PATH];
        _snwprintf_s(psd_32, MAX_PATH, _TRUNCATE, L"%s\\test_32bit_zip_pred.psd", dir);
        {
            FILE *f = _wfopen(psd_32, L"wb");
            wr_psd_hdr(f, 1, 3, 2, 1, 32, 3);
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 3); /* ZIP with prediction */
            float vals[3][2] = { { 1.0f, 0.0f }, { 0.0f, 1.0f }, { 0.214041f, 0.0f } };
            uint8_t raw[3 * 8];
            for (int c = 0; c < 3; c++) {
                uint8_t be[8];
                for (int x = 0; x < 2; x++) {
                    uint32_t bits = 0;
                    memcpy(&bits, &vals[c][x], 4);
                    be[x * 4 + 0] = (uint8_t)(bits >> 24);
                    be[x * 4 + 1] = (uint8_t)(bits >> 16);
                    be[x * 4 + 2] = (uint8_t)(bits >> 8);
                    be[x * 4 + 3] = (uint8_t)(bits & 0xFF);
                }
                /* Interleave into 4 byte planes then apply horizontal byte differencing */
                uint8_t planes[8] = {
                    be[0], be[4], be[1], be[5], be[2], be[6], be[3], be[7]
                };
                raw[c * 8 + 0] = planes[0];
                for (int i = 1; i < 8; i++) raw[c * 8 + i] = (uint8_t)(planes[i] - planes[i - 1]);
            }
            wr_zlib_stored(f, raw, sizeof(raw));
            fclose(f);
        }
        XImage *im_32 = ximg_load(psd_32, 0, false);
        CHECK(im_32 != NULL && im_32->bgra[2] == 255 && im_32->bgra[1] == 0 &&
              im_32->bgra[0] >= 125 && im_32->bgra[0] <= 130 &&
              im_32->bgra[6] == 0 && im_32->bgra[5] == 255 && im_32->bgra[4] == 0,
              "32-bit float HDR RGB PSD with ZIP+prediction decodes & gamma-maps cleanly");
        ximg_free(im_32);

        /* 12f. 8-bit CMYK PSD (Raw) */
        wchar_t psd_cmyk[MAX_PATH];
        _snwprintf_s(psd_cmyk, MAX_PATH, _TRUNCATE, L"%s\\test_cmyk.psd", dir);
        {
            FILE *f = _wfopen(psd_cmyk, L"wb");
            wr_psd_hdr(f, 1, 4, 4, 1, 8, 4);
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 0);
            /* Pixels: [0]=White, [1]=Black, [2]=Cyan, [3]=Red (PSD CMYK is inverted) */
            uint8_t c_ch[4] = { 255, 255, 0,   255 };
            uint8_t m_ch[4] = { 255, 255, 255, 0   };
            uint8_t y_ch[4] = { 255, 255, 255, 0   };
            uint8_t k_ch[4] = { 255, 0,   255, 255 };
            fwrite(c_ch, 1, 4, f); fwrite(m_ch, 1, 4, f); fwrite(y_ch, 1, 4, f); fwrite(k_ch, 1, 4, f);
            fclose(f);
        }
        XImage *im_cmyk = ximg_load(psd_cmyk, 0, false);
        CHECK(im_cmyk != NULL &&
              im_cmyk->bgra[0] == 255 && im_cmyk->bgra[1] == 255 && im_cmyk->bgra[2] == 255 &&
              im_cmyk->bgra[4] == 0   && im_cmyk->bgra[5] == 0   && im_cmyk->bgra[6] == 0   &&
              im_cmyk->bgra[8] == 255 && im_cmyk->bgra[9] == 255 && im_cmyk->bgra[10] == 0  &&
              im_cmyk->bgra[12] == 0  && im_cmyk->bgra[13] == 0  && im_cmyk->bgra[14] == 255,
              "8-bit CMYK PSD converts inverted CMYK channels to exact RGB");
        ximg_free(im_cmyk);

        /* 12g. 8-bit Grayscale, Indexed (with Resource 1047 transparency), 1-bit Bitmap, and Lab PSD */
        wchar_t psd_idx[MAX_PATH], psd_bmp[MAX_PATH], psd_lab[MAX_PATH];
        _snwprintf_s(psd_idx, MAX_PATH, _TRUNCATE, L"%s\\test_idx.psd", dir);
        _snwprintf_s(psd_bmp, MAX_PATH, _TRUNCATE, L"%s\\test_bmp.psd", dir);
        _snwprintf_s(psd_lab, MAX_PATH, _TRUNCATE, L"%s\\test_lab.psd", dir);
        {
            FILE *f = _wfopen(psd_idx, L"wb");
            wr_psd_hdr(f, 1, 1, 2, 1, 8, 2);
            wr_be32(f, 768);
            uint8_t pal[768] = {0};
            pal[1] = 10; pal[256 + 1] = 20; pal[512 + 1] = 30;
            pal[2] = 40; pal[256 + 2] = 50; pal[512 + 2] = 60;
            fwrite(pal, 1, 768, f);
            /* Image Resource 1047: Transparency Index = 2 */
            wr_be32(f, 14);
            fwrite("8BIM", 1, 4, f);
            wr_be16(f, 1047);
            wr_be16(f, 0); /* empty Pascal name */
            wr_be32(f, 2);
            wr_be16(f, 2);
            wr_be32(f, 0); /* Layer & Mask */
            wr_be16(f, 0); /* Raw */
            uint8_t idx_px[2] = { 1, 2 };
            fwrite(idx_px, 1, 2, f);
            fclose(f);
        }
        XImage *im_idx = ximg_load(psd_idx, 0, false);
        CHECK(im_idx != NULL && im_idx->bgra[2] == 10 && im_idx->bgra[1] == 20 && im_idx->bgra[0] == 30 &&
              im_idx->bgra[3] == 255 && im_idx->bgra[7] == 0,
              "Indexed PSD decodes 768-byte palette and Resource 1047 transparency index");
        ximg_free(im_idx);

        {
            FILE *f = _wfopen(psd_bmp, L"wb");
            wr_psd_hdr(f, 1, 1, 4, 1, 1, 0);
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 0);
            uint8_t b1 = 0xA0; /* bits 1010 -> black, white, black, white */
            fwrite(&b1, 1, 1, f);
            fclose(f);
        }
        XImage *im_bmp = ximg_load(psd_bmp, 0, false);
        CHECK(im_bmp != NULL && im_bmp->bgra[0] == 0 && im_bmp->bgra[4] == 255 &&
              im_bmp->bgra[8] == 0 && im_bmp->bgra[12] == 255,
              "1-bit Bitmap PSD unpacks MSB-first monochrome pixels");
        ximg_free(im_bmp);

        {
            FILE *f = _wfopen(psd_lab, L"wb");
            wr_psd_hdr(f, 1, 3, 2, 1, 8, 9);
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 0);
            uint8_t lp[2] = { 255, 0 }, ap[2] = { 128, 128 }, bp[2] = { 128, 128 };
            fwrite(lp, 1, 2, f); fwrite(ap, 1, 2, f); fwrite(bp, 1, 2, f);
            fclose(f);
        }
        XImage *im_lab = ximg_load(psd_lab, 0, false);
        CHECK(im_lab != NULL && im_lab->bgra[0] >= 253 && im_lab->bgra[1] >= 253 && im_lab->bgra[2] >= 253 &&
              im_lab->bgra[4] == 0 && im_lab->bgra[5] == 0 && im_lab->bgra[6] == 0,
              "8-bit CIE Lab PSD converts white and black accurately");
        ximg_free(im_lab);

        /* 12h. PSB (version 2, 64-bit Layer & Mask length + 32-bit RLE row lengths) */
        wchar_t psb_p[MAX_PATH];
        _snwprintf_s(psb_p, MAX_PATH, _TRUNCATE, L"%s\\test_big.psb", dir);
        {
            FILE *f = _wfopen(psb_p, L"wb");
            wr_psd_hdr(f, 2, 1, 3, 1, 8, 1); /* Grayscale PSB */
            wr_be32(f, 0); /* Color Mode */
            wr_be32(f, 0); /* Resources */
            wr_be64(f, 0); /* 64-bit Layer & Mask len for PSB */
            wr_be16(f, 1); /* RLE */
            wr_be32(f, 2); /* 32-bit row byte count for PSB */
            uint8_t run[2] = { (uint8_t)(int8_t)-2, 177 }; /* 3 copies of 177 */
            fwrite(run, 1, 2, f);
            fclose(f);
        }
        CHECK(ximg_get_dimensions(psb_p, &pw, &ph) && pw == 3 && ph == 1, "Fast PSB header dimensions");
        XImage *im_psb = ximg_load(psb_p, 0, false);
        CHECK(im_psb != NULL && im_psb->bgra[0] == 177 && im_psb->bgra[1] == 177 && im_psb->bgra[2] == 177,
              "PSB v2 with 64-bit lengths and 32-bit RLE row counts decodes cleanly");
        ximg_free(im_psb);

        /* 12i. Maximize Compatibility OFF (Resource 1057 hasRealMergedData=0) -> layer compositing fallback */
        wchar_t psd_nocmp[MAX_PATH];
        _snwprintf_s(psd_nocmp, MAX_PATH, _TRUNCATE, L"%s\\test_nocompat.psd", dir);
        {
            FILE *f = _wfopen(psd_nocmp, L"wb");
            wr_psd_hdr(f, 1, 3, 2, 2, 8, 3);
            wr_be32(f, 0); /* Color Mode */
            /* Image Resource 1057 (Version Info): version=1, hasRealMergedData=0 (5 bytes, padded to 6) */
            wr_be32(f, 18);
            fwrite("8BIM", 1, 4, f);
            wr_be16(f, 1057);
            wr_be16(f, 0);
            wr_be32(f, 5);
            wr_be32(f, 1);
            uint8_t hrmd[2] = { 0, 0 }; /* hasRealMergedData=0 + 1 pad byte */
            fwrite(hrmd, 1, 2, f);

            /* Section 4: 2 layers (Layer 0 visible green 2x2, Layer 1 hidden red 2x2) */
            /* Each layer record: 18 (bounds+nch) + 3*6 (3 chans) + 16 (sig/blend/op/clip/flag/fill/extra_len=12) + 12 (extra) = 64 bytes */
            /* Each layer channel data: 3 * (2 comp + 4 raw) = 18 bytes */
            uint32_t li_len = 2 + 2 * 64 + 2 * 18;
            wr_be32(f, 4 + li_len);
            wr_be32(f, li_len);
            wr_be16(f, 2); /* 2 layers */

            for (int l = 0; l < 2; l++) {
                wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 2); wr_be32(f, 2);
                wr_be16(f, 3); /* R, G, B */
                for (int c = 0; c < 3; c++) { wr_be16(f, (uint16_t)c); wr_be32(f, 6); }
                fwrite("8BIMnorm", 1, 8, f);
                uint8_t meta[4] = { 255, 0, (uint8_t)(l == 1 ? 0x02 : 0x00), 0 }; /* layer 1 hidden! */
                fwrite(meta, 1, 4, f);
                wr_be32(f, 12); /* extra_len: 4 mask + 4 blend + 4 padded name */
                wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            }
            /* Layer 0 pixels: Green (0, 200, 50) */
            uint8_t l0[3][4] = { {0,0,0,0}, {200,200,200,200}, {50,50,50,50} };
            for (int c = 0; c < 3; c++) { wr_be16(f, 0); fwrite(l0[c], 1, 4, f); }
            /* Layer 1 pixels (hidden!): Red (255, 0, 0) */
            uint8_t l1[3][4] = { {255,255,255,255}, {0,0,0,0}, {0,0,0,0} };
            for (int c = 0; c < 3; c++) { wr_be16(f, 0); fwrite(l1[c], 1, 4, f); }

            /* Section 5: white placeholder composite (should be bypassed because hasRealMergedData=0) */
            wr_be16(f, 0);
            uint8_t white[12]; memset(white, 255, sizeof(white));
            fwrite(white, 1, 12, f);
            fclose(f);
        }
        XImage *im_nc = ximg_load(psd_nocmp, 0, false);
        CHECK(im_nc != NULL && im_nc->bgra[2] == 0 && im_nc->bgra[1] == 200 && im_nc->bgra[0] == 50,
              "Maximize Compatibility OFF PSD falls back to compositing visible layers and skips hidden layers");
        ximg_free(im_nc);

        /* 12j. Embedded JPEG Thumbnail (Resource 1036) + PSD Thumbnail Generation */
        wchar_t psd_thumb[MAX_PATH];
        _snwprintf_s(psd_thumb, MAX_PATH, _TRUNCATE, L"%s\\test_thumb.psd", dir);
        {
            XImage *tj = make_pattern(160, 120);
            size_t jsz = 0;
            uint8_t *jbytes = ximg_encode_memory(tj, L".jpg", 85, &jsz);
            ximg_free(tj);
            FILE *f = _wfopen(psd_thumb, L"wb");
            wr_psd_hdr(f, 1, 3, 640, 480, 8, 3);
            wr_be32(f, 0); /* Color Mode */
            uint32_t dlen = (uint32_t)(28 + jsz);
            uint32_t dpad = dlen & 1u;
            wr_be32(f, 12 + dlen + dpad);
            fwrite("8BIM", 1, 4, f);
            wr_be16(f, 1036);
            wr_be16(f, 0);
            wr_be32(f, dlen);
            wr_be32(f, 1); /* kJpegRGB */
            wr_be32(f, 160);
            wr_be32(f, 120);
            wr_be32(f, 160 * 3);
            wr_be32(f, 160 * 120 * 3);
            wr_be32(f, (uint32_t)jsz);
            wr_be16(f, 24);
            wr_be16(f, 1);
            fwrite(jbytes, 1, jsz, f);
            if (dpad) fputc(0, f);
            wr_be32(f, 0); /* Layer & Mask */
            fclose(f);
            free(jbytes);
        }
        int tow = 0, toh = 0;
        XImage *th_psd = ximg_generate_thumbnail(psd_thumb, 160, &tow, &toh);
        CHECK(th_psd != NULL && tow == 640 && toh == 480 && th_psd->width == 160 && th_psd->height == 120,
              "PSD fast thumbnail extraction uses embedded JPEG resource 1036");
        ximg_free(th_psd);

        /* Also verify thumbnail generation for PSD without embedded thumbnail */
        tow = 0; toh = 0;
        XImage *th_raw = ximg_generate_thumbnail(psd_rgb, 160, &tow, &toh);
        CHECK(th_raw != NULL && tow == 2 && toh == 2 && th_raw->width == 2 && th_raw->height == 2,
              "PSD without embedded thumbnail generates thumbnail from native decoder");
        ximg_free(th_raw);

        /* 12k. Real DEFLATE Fixed-Huffman (btype=1) and Dynamic-Huffman (btype=2) ZIP PSD */
        wchar_t psd_zfix[MAX_PATH], psd_zdyn[MAX_PATH];
        _snwprintf_s(psd_zfix, MAX_PATH, _TRUNCATE, L"%s\\test_zip_fixed.psd", dir);
        _snwprintf_s(psd_zdyn, MAX_PATH, _TRUNCATE, L"%s\\test_zip_dyn.psd", dir);
        {
            static const uint8_t defl_fixed[9] = {
                0xE3,0x12,0x91,0xD3,0xE0,0xA2,0x00,0x03,0x00
            };
            FILE *f = _wfopen(psd_zfix, L"wb");
            wr_psd_hdr(f, 1, 1, 8, 8, 8, 1); /* 8x8 Grayscale = 64 bytes = {10,20,30,40}*16 */
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 2); /* ZIP without prediction */
            uint8_t zhdr[2] = { 0x78, 0x9C };
            fwrite(zhdr, 1, 2, f);
            fwrite(defl_fixed, 1, sizeof(defl_fixed), f);
            wr_be32(f, 0); /* trailing adler placeholder */
            fclose(f);
        }
        XImage *im_zfix = ximg_load(psd_zfix, 0, false);
        CHECK(im_zfix != NULL && im_zfix->width == 8 && im_zfix->height == 8 &&
              im_zfix->bgra[0] == 10 && im_zfix->bgra[4] == 20 &&
              im_zfix->bgra[8] == 30 && im_zfix->bgra[12] == 40 &&
              im_zfix->bgra[63 * 4] == 40,
              "Fixed-Huffman (btype=1) + LZ77 ZIP PSD inflates exact pixels");
        ximg_free(im_zfix);

        {
            static const uint8_t defl_dyn[337] = {
                0x1D,0x92,0x09,0x15,0x44,0x31,0x08,0x03,0x2B,0x27,0x72,0x90,0x83,0x1C,0xE4,0x20,
                0xAB,0x33,0xBC,0xBD,0xFE,0x16,0x08,0x39,0x3A,0xEF,0x75,0x32,0x9D,0x49,0x3A,0x95,
                0x7E,0xD3,0xF5,0xDE,0x0C,0x0F,0x6F,0x39,0x7F,0xE9,0x79,0x3D,0xC3,0x21,0xA5,0x47,
                0x5F,0x33,0xD2,0xAF,0xAC,0x55,0xE8,0xAA,0x37,0xC5,0xCC,0xD0,0xD0,0x6F,0xB7,0x8A,
                0xA2,0xE5,0xCA,0x32,0xBA,0x1B,0x2A,0xE5,0x57,0xBA,0x77,0x06,0x80,0xA5,0x63,0x5F,
                0xC4,0xAE,0xB7,0x14,0x32,0x94,0xE9,0xE4,0xDD,0x0D,0x1F,0x2A,0xBB,0xCC,0xC2,0xC9,
                0xED,0x05,0xE8,0x16,0xC3,0xAC,0xC8,0xDE,0xB6,0xA5,0xB5,0x0E,0x8F,0x9F,0x61,0x13,
                0x43,0xC2,0xCE,0x0E,0x14,0x76,0x51,0xE5,0xE8,0x58,0x6C,0xA8,0xDE,0x16,0x7B,0xAA,
                0xA0,0x46,0x87,0xED,0x00,0x43,0x84,0x55,0x90,0x81,0xBA,0x05,0xE0,0x5F,0x9D,0x09,
                0x75,0x54,0x10,0xCB,0x59,0xC1,0xE1,0x5A,0x22,0x2C,0x54,0xA8,0x0E,0xF8,0x72,0x82,
                0xA3,0x9A,0xA6,0xB6,0x41,0xBB,0xCE,0xAD,0x14,0x86,0x85,0x33,0x88,0xF1,0x41,0x71,
                0x00,0x3A,0xE1,0xBC,0xF0,0x89,0x3D,0xE3,0x9E,0x73,0x13,0x7F,0x5B,0xE2,0xA8,0x84,
                0xBD,0xD6,0xEB,0x9A,0x1D,0xD0,0x74,0xC9,0x02,0xB9,0x5A,0xE5,0x8E,0x36,0x14,0x3D,
                0xBD,0xED,0x90,0x11,0x4D,0x3F,0x58,0xBA,0x28,0x06,0x23,0x76,0x41,0x01,0x73,0xB0,
                0x4C,0xBA,0x66,0x48,0xB9,0x68,0x52,0x92,0xF1,0xF0,0x65,0x2E,0x2B,0x4F,0x9D,0x20,
                0x7E,0xD4,0xC5,0x91,0xB8,0x16,0x35,0x86,0x03,0x33,0x6A,0x7C,0x50,0xFF,0x50,0x11,
                0xA1,0x3D,0x6D,0x93,0xDE,0x5C,0xE6,0xE8,0x50,0xA1,0x11,0xB8,0xFD,0xE4,0x9F,0x0D,
                0xBA,0x70,0x6B,0xCA,0x04,0xE0,0xAC,0xB2,0xF6,0x19,0x4E,0xF1,0x5A,0x11,0x73,0x5F,
                0x44,0x0C,0x5E,0x38,0xEF,0x52,0x65,0x0B,0x76,0xC9,0x48,0xF7,0x0D,0x5D,0xE3,0xF4,
                0x87,0x5B,0x25,0xEE,0xE8,0x18,0x09,0xDF,0x85,0xE5,0x2F,0xE0,0x52,0xE0,0x82,0xD1,
                0x70,0x58,0x86,0xAE,0x70,0x9E,0x21,0xC6,0xDC,0x55,0xB1,0x2C,0x5E,0xE4,0x75,0x26,
                0x1F
            };
            FILE *f = _wfopen(psd_zdyn, L"wb");
            wr_psd_hdr(f, 1, 3, 16, 16, 8, 3); /* 16x16 RGB = 768 bytes */
            wr_be32(f, 0); wr_be32(f, 0); wr_be32(f, 0);
            wr_be16(f, 2); /* ZIP without prediction */
            uint8_t zhdr[2] = { 0x78, 0x9C };
            fwrite(zhdr, 1, 2, f);
            fwrite(defl_dyn, 1, sizeof(defl_dyn), f);
            wr_be32(f, 0);
            fclose(f);
        }
        XImage *im_zdyn = ximg_load(psd_zdyn, 0, false);
        CHECK(im_zdyn != NULL && im_zdyn->width == 16 && im_zdyn->height == 16 &&
              im_zdyn->bgra[2] == 160 && im_zdyn->bgra[1] == 0 && im_zdyn->bgra[0] == 40 &&
              im_zdyn->bgra[255 * 4 + 2] == 200 && im_zdyn->bgra[255 * 4 + 1] == 80 && im_zdyn->bgra[255 * 4 + 0] == 40,
              "Dynamic-Huffman (btype=2) + LZ77 ZIP PSD inflates exact pixels");
        ximg_free(im_zdyn);

        /* 12l. Malformed / truncated PSD fails gracefully */
        wchar_t psd_bad[MAX_PATH];
        _snwprintf_s(psd_bad, MAX_PATH, _TRUNCATE, L"%s\\test_bad.psd", dir);
        {
            FILE *f = _wfopen(psd_bad, L"wb");
            fwrite("8BPS\x00\x01\x00\x00\x00\x00\x00\x00\x00\x03", 1, 14, f);
            fclose(f);
        }
        CHECK(!ximg_get_dimensions(psd_bad, &pw, &ph), "Truncated PSD dimensions fails safely");
        CHECK(ximg_load(psd_bad, 0, false) == NULL, "Truncated PSD load returns NULL safely");
    }

    /* 13. Alpha-Blended Transparency Rendering & Checkerboard Contrast (Dark Mode Black-on-Transparent Logo) */
    {
        CHECK(!ximg_has_alpha(pat), "Opaque image reports ximg_has_alpha == false");

        /* Create a 64x32 image with transparent (0,0,0,0) background and opaque black (0,0,0,255) bar on the right */
        XImage *logo = ximg_create(64, 32);
        CHECK(ximg_has_alpha(logo), "Transparent image reports ximg_has_alpha == true");
        for (int y = 8; y < 24; y++) {
            for (int x = 40; x < 56; x++) {
                uint8_t *p = logo->bgra + y * logo->stride + x * 4;
                p[0] = 0; p[1] = 0; p[2] = 0; p[3] = 255;
            }
        }

        HDC scr = GetDC(NULL);
        HDC mdc = CreateCompatibleDC(scr);
        BITMAPINFO bi;
        memset(&bi, 0, sizeof(bi));
        bi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
        bi.bmiHeader.biWidth = 128;
        bi.bmiHeader.biHeight = -64;
        bi.bmiHeader.biPlanes = 1;
        bi.bmiHeader.biBitCount = 32;
        bi.bmiHeader.biCompression = BI_RGB;
        void *mbits = NULL;
        HBITMAP mbm = CreateDIBSection(mdc, &bi, DIB_RGB_COLORS, &mbits, NULL, 0);
        HGDIOBJ oldbm = SelectObject(mdc, mbm);

        /* 13a. Screen draw (checkerboard = true) over dark canvas RGB(17,19,24): 1:1 */
        HBRUSH dark = CreateSolidBrush(RGB(17, 19, 24));
        RECT full_rc = { 0, 0, 128, 64 };
        FillRect(mdc, &full_rc, dark);
        DeleteObject(dark);

        ximg_draw_to_hdc(mdc, logo, 0, 0, 64, 32, true);
        COLORREF c_bg0 = GetPixel(mdc, 2, 2);     /* transparent tile (0,0) -> #FFFFFF */
        COLORREF c_bg1 = GetPixel(mdc, 10, 2);    /* transparent tile (1,0) -> #D4D4D4 */
        COLORREF c_ink = GetPixel(mdc, 48, 16);   /* opaque black bar on right -> #000000 */
        CHECK(GetRValue(c_bg0) == 255 && GetGValue(c_bg0) == 255 && GetBValue(c_bg0) == 255 &&
              GetRValue(c_bg1) == 0xD4 && GetGValue(c_bg1) == 0xD4 && GetBValue(c_bg1) == 0xD4 &&
              GetRValue(c_ink) == 0 && GetGValue(c_ink) == 0 && GetBValue(c_ink) == 0,
              "1:1 transparent draw renders checkerboard behind transparent pixels and preserves black artwork");

        /* 13b. Downscaled 2x draw (area averaging) over dark canvas */
        ximg_draw_to_hdc(mdc, logo, 64, 0, 32, 16, true);
        COLORREF d_bg = GetPixel(mdc, 66, 2);
        COLORREF d_ink = GetPixel(mdc, 64 + 24, 8);
        CHECK(GetRValue(d_bg) >= 200 && GetRValue(d_ink) == 0,
              "Downscaled transparent draw preserves black artwork on light checkerboard");

        /* 13c. Upscaled 2x draw over dark canvas */
        ximg_draw_to_hdc(mdc, logo, 0, 0, 128, 64, true);
        COLORREF u_bg = GetPixel(mdc, 4, 4);
        COLORREF u_ink = GetPixel(mdc, 96, 32);
        CHECK(GetRValue(u_bg) >= 200 && GetRValue(u_ink) == 0,
              "Upscaled transparent draw preserves black artwork on light checkerboard");

        /* 13d. Contact sheet / non-checkerboard alpha blend over colored background */
        HBRUSH peach = CreateSolidBrush(RGB(240, 200, 180));
        FillRect(mdc, &full_rc, peach);
        DeleteObject(peach);
        ximg_draw_to_hdc_ex(mdc, logo, 0, 0, 64, 32, true, false);
        COLORREF p_bg = GetPixel(mdc, 2, 2);
        COLORREF p_ink = GetPixel(mdc, 48, 16);
        CHECK(GetRValue(p_bg) == 240 && GetGValue(p_bg) == 200 && GetBValue(p_bg) == 180 &&
              GetRValue(p_ink) == 0 && GetGValue(p_ink) == 0 && GetBValue(p_ink) == 0,
              "Non-checkerboard alpha draw blends cleanly over page background");

        SelectObject(mdc, oldbm);
        DeleteObject(mbm);
        DeleteDC(mdc);
        ReleaseDC(NULL, scr);
        ximg_free(logo);
    }

    /* 14. Clipboard Copy Image (PNG + 24-bit CF_DIB), Copy File (CF_HDROP) & Copy Path */
    if (argc < 2 || strcmp(argv[1], "--preserve-clipboard") != 0) {
        XImage *clip_img = ximg_create(4, 2);
        /* Top-left pixel (0,0): opaque red; top-right (3,0): fully transparent (0,0,0,0) */
        clip_img->bgra[0] = 10; clip_img->bgra[1] = 20; clip_img->bgra[2] = 200; clip_img->bgra[3] = 255;
        clip_img->bgra[3 * 4 + 3] = 0;

        CHECK(ximg_copy_to_clipboard(NULL, clip_img), "Copy image to clipboard succeeds");
        if (OpenClipboard(NULL)) {
            UINT cf_png = RegisterClipboardFormatW(L"PNG");
            HANDLE hPng = cf_png ? GetClipboardData(cf_png) : NULL;
            HANDLE hDib = GetClipboardData(CF_DIB);
            CHECK(hPng != NULL && GlobalSize(hPng) > 16, "Clipboard contains PNG format with alpha");
            bool dib_ok = false;
            if (hDib) {
                const uint8_t *d = (const uint8_t *)GlobalLock(hDib);
                if (d) {
                    const BITMAPINFOHEADER *bh = (const BITMAPINFOHEADER *)d;
                    /* Bottom-up 24-bit DIB: top row (sy=0) is row dy=1 at stride=12 */
                    const uint8_t *top_row = d + sizeof(BITMAPINFOHEADER) + 12;
                    dib_ok = (bh->biWidth == 4 && bh->biHeight == 2 && bh->biBitCount == 24 &&
                              top_row[0] == 10 && top_row[1] == 20 && top_row[2] == 200 &&
                              top_row[9] == 255 && top_row[10] == 255 && top_row[11] == 255);
                    GlobalUnlock(hDib);
                }
            }
            CHECK(dib_ok, "Clipboard CF_DIB is valid 24-bit bottom-up DIB with white-composited transparency");
            CloseClipboard();
        }
        ximg_free(clip_img);

        CHECK(ximg_copy_file_to_clipboard(NULL, jpg_p), "Copy file (CF_HDROP) to clipboard succeeds");
        if (OpenClipboard(NULL)) {
            HANDLE hDrop = GetClipboardData(CF_HDROP);
            bool drop_ok = false;
            if (hDrop) {
                const DROPFILES *df = (const DROPFILES *)GlobalLock(hDrop);
                if (df && df->fWide) {
                    const wchar_t *fp = (const wchar_t *)((const uint8_t *)df + df->pFiles);
                    drop_ok = (_wcsicmp(fp, jpg_p) == 0);
                }
                if (df) GlobalUnlock(hDrop);
            }
            CHECK(drop_ok, "Clipboard CF_HDROP holds exact wide file path");
            CloseClipboard();
        }

        CHECK(ximg_copy_text_to_clipboard(NULL, jpg_p), "Copy file path (CF_UNICODETEXT) succeeds");
        if (OpenClipboard(NULL)) {
            HANDLE hTxt = GetClipboardData(CF_UNICODETEXT);
            bool txt_ok = false;
            if (hTxt) {
                const wchar_t *s = (const wchar_t *)GlobalLock(hTxt);
                if (s) {
                    txt_ok = (wcscmp(s, jpg_p) == 0);
                    GlobalUnlock(hTxt);
                }
            }
            CHECK(txt_ok, "Clipboard CF_UNICODETEXT matches copied path");
            CloseClipboard();
        }
    }

    ximg_free(pat);
    CoUninitialize();

    printf("xImage Test Suite: %d checks run, %d failed.\n", g_tests_run, g_tests_failed);
    return g_tests_failed == 0 ? 0 : 1;
}
