#include "linux/ximage_linux_core.h"
#include <stdio.h>
#include <unistd.h>
#include <stdlib.h>
#include <string.h>

static int g_run = 0, g_fail = 0;
#define CHECK(c, m) do { g_run++; if (!(c)) { fprintf(stderr, "FAIL: %s\n", m); g_fail++; } } while (0)

int main(void) {
    XLSettings s;
    xl_settings_defaults(&s);
    CHECK(s.theme_mode == XTHEME_SYSTEM, "Linux defaults to Follow System theme");
    CHECK(s.auto_update_enabled, "Linux defaults to Auto-Update enabled");
    CHECK(s.update_check_interval_hours == 24, "Linux defaults to 24h update interval");
    CHECK(s.esc_to_exit, "Linux defaults to Esc-to-exit enabled");

    char dir[] = "/tmp/ximage_test_XXXXXX";
    if (!mkdtemp(dir)) return 1;
    char original[256], tmp[300];
    snprintf(original, sizeof(original), "%s/photo.jpg", dir);
    FILE *f = fopen(original, "wb");
    if (!f) return 1;
    fputs("A", f);
    fclose(f);
    for (int success = 0; success <= 1; success++) {
        if (!xl_stage_file(original, tmp, sizeof(tmp))) return 1;
        f = fopen(tmp, "wb");
        if (!f) return 1;
        fputs("B", f);
        fclose(f);
        CHECK(xl_finish_file(tmp, original, success) == success, "Finish reports write status");
        CHECK(access(tmp, F_OK) != 0, "Temporary file removed");
        f = fopen(original, "rb");
        CHECK(f && fgetc(f) == (success ? 'B' : 'A'), "Only successful saves replace original");
        if (f) fclose(f);
    }
    unlink(original);
    s.theme_mode = XTHEME_DARK;
    s.esc_to_exit = false;
    s.update_check_interval_hours = 168;
    s.last_update_check_unix = 1700000456;
    s.has_win_placement = true;
    s.win_x = 100; s.win_y = 60; s.win_w = 1440; s.win_h = 900; s.win_maximized = true;
    memset(s.last_folder, 'x', sizeof(s.last_folder) - 1);
    s.last_folder[sizeof(s.last_folder) - 1] = 0;
    xl_settings_save(&s, dir);
    XLSettings r;
    xl_settings_load(&r, dir);
    CHECK(!strcmp(r.last_folder, s.last_folder), "Long folder names survive a settings round trip");
    CHECK(r.theme_mode == XTHEME_DARK && !r.esc_to_exit && r.update_check_interval_hours == 168 &&
          r.last_update_check_unix == 1700000456 &&
          r.has_win_placement && r.win_w == 1440 && r.win_h == 900 && r.win_maximized,
          "Linux settings & window placement persist cleanly");
    CHECK(!xl_update_should_check(false, 24, 0, 1000000, true), "Linux disabled skips check");
    CHECK(xl_update_should_check(true, 0, 1000000, 1000001, true), "Linux Every Launch checks on startup");
    CHECK(!xl_update_should_check(true, 0, 1000000, 1005000, false), "Linux Every Launch skips timer");
    CHECK(!xl_update_should_check(true, 6, 1000000, 1000000 + 5 * 3600, false), "Linux interval not elapsed");
    CHECK(xl_update_should_check(true, 6, 1000000, 1000000 + 6 * 3600, false), "Linux interval elapsed");

    XLImage *im = xl_img_create(80, 60);
    for (int i = 0; i < 80 * 60; i++) { im->rgba[i*4+0]=220; im->rgba[i*4+1]=30; im->rgba[i*4+2]=30; im->rgba[i*4+3]=255; }

    CHECK(XRESAMPLE_COUNT == 11, "11 resampling algorithms present");
    for (int a = 0; a < XRESAMPLE_COUNT; a++) {
        XLImage *rs = xl_resize(im, 40, 30, (XResampleAlg)a);
        CHECK(rs && rs->width == 40 && rs->height == 30, "Resample works");
        xl_img_free(rs);
    }

    XLHistogram h; xl_histogram(im, &h);
    CHECK(h.unique_colors == 1 && h.total_pixels == 4800, "Exact unique color count");

    XLImage *eye = xl_redeye_remove(im, 10, 10, 40, 40);
    CHECK(eye && eye->rgba[(30*80 + 30)*4] < 140, "Red-eye removal works");
    xl_img_free(eye);

    for (int fx = 0; fx < XFX_COUNT; fx++) {
        XLImage *fi = xl_special_fx(im, (XSpecialFx)fx, 6, 30);
        CHECK(fi != NULL, "Special effect works");
        xl_img_free(fi);
    }

    CHECK(xl_transition_count() >= 150, "150+ slideshow transitions");

    const char *json = "{\"tag_name\":\"v2.0.0\",\"html_url\":\"https://github.com/bommerts/xImage/releases/tag/v2.0.0\","
                       "\"assets\":["
                       "{\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.0.0/xImage-2.0.0-macos-universal.dmg\"},"
                       "{\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.0.0/ximage_2.0_amd64.deb\"}"
                       "]}";
    XLUpdateRelease rel;
    CHECK(xl_parse_github_release(json, 1, 0, 0, &rel) && rel.update_available &&
          strcmp(rel.deb_name, "ximage_2.0_amd64.deb") == 0 &&
          strcmp(rel.dmg_name, "xImage-2.0.0-macos-universal.dmg") == 0,
          "GitHub release .deb and .dmg parser works");

    snprintf(original, sizeof(original), "%s/xImage.ini", dir);
    unlink(original);
    rmdir(dir);
    xl_img_free(im);
    printf("xImage Linux Tests: %d checks run, %d failed.\n", g_run, g_fail);
    return g_fail == 0 ? 0 : 1;
}
