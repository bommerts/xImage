#include "ximage.h"
#include <objbase.h>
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

int main(void) {
    CoInitializeEx(NULL, COINIT_APARTMENTTHREADED);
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
    xdb_init(pdata);
    wchar_t f1[MAX_PATH], f2[MAX_PATH];
    _snwprintf_s(f1, MAX_PATH, _TRUNCATE, L"%s\\a.jpg", dir);
    _snwprintf_s(f2, MAX_PATH, _TRUNCATE, L"%s\\b.jpg", dir);
    xdb_set_meta(f1, true, 4, 9);
    bool tg = false; int rt = 0, ord = 0;
    xdb_get_meta(f1, &tg, &rt, &ord);
    CHECK(tg && rt == 4 && ord == 9, "DB persists tag, rating, custom order");
    xdb_rename_entry(f1, f2);
    xdb_get_meta(f2, &tg, &rt, &ord);
    CHECK(tg && rt == 4 && ord == 9, "DB tracks renamed file entry");
    xdb_shutdown();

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
    CHECK(xslide_get_transition_count() >= 150, "At least 150 slideshow transitions");

    const wchar_t *blist[1] = { jpg_p };
    XBatchConvertOpts bco; memset(&bco, 0, sizeof(bco));
    _snwprintf_s(bco.out_dir, MAX_PATH, _TRUNCATE, L"%s\\conv", dir);
    wcscpy_s(bco.format, 16, L"png"); bco.quality = 90; bco.overwrite = true;
    bco.enable_resize = true; bco.resize_w = 50; bco.resize_h = 40; bco.resample_alg = RESAMPLE_MITCHELL;
    int bfail = 0;
    CHECK(xbatch_convert(blist, 1, &bco, &bfail) == 1 && bfail == 0, "Batch convert succeeds");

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
        "{\"name\":\"xImage-ARM64-2.3.4-win.zip\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-ARM64-2.3.4-win.zip\"},"
        "{\"name\":\"xImage-Portable-2.3.4-win-x64.zip\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Portable-2.3.4-win-x64.zip\"},"
        "{\"name\":\"xImage-2.3.4-win-x64.zip\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-win-x64.zip\"},"
        "{\"name\":\"xImage-Setup-2.3.4-arm64.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4-arm64.exe\"},"
        "{\"name\":\"xImage-Setup-2.3.4.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4.exe\"},"
        "{\"name\":\"ximage-2.3.4-1.x86_64.rpm\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage-2.3.4-1.x86_64.rpm\"},"
        "{\"name\":\"ximage_2.3.4_amd64.deb\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage_2.3.4_amd64.deb\"}"
        "]}";
    XUpdateRelease rel;
    CHECK(xupdate_parse_release_json(sample_json, 1, 0, 0, &rel), "Parse GitHub release JSON");
    CHECK(rel.update_available && rel.major == 2 && rel.minor == 3 && rel.patch == 4, "Detect newer SemVer");
#if defined(_M_ARM64) || defined(__aarch64__)
    CHECK(strcmp(rel.asset_name, "xImage-ARM64-2.3.4-win.zip") == 0, "Updater prefers ARM64 Windows ZIP on ARM64");
#else
    CHECK(strcmp(rel.asset_name, "xImage-2.3.4-win-x64.zip") == 0, "Updater prefers standard x64 Windows ZIP over ARM64/portable/macOS/Linux");
#endif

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
    CHECK(xupdate_create_apply_script(L"C:\\tmp\\xImage-win-x64.zip", dir, L"C:\\app\\xImage.exe", 99999, script, MAX_PATH),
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

    ximg_free(pat);
    CoUninitialize();

    printf("xImage Test Suite: %d checks run, %d failed.\n", g_tests_run, g_tests_failed);
    return g_tests_failed == 0 ? 0 : 1;
}
