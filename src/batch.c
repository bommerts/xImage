#include "ximage.h"
#include <shlwapi.h>
#include <shellapi.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <wctype.h>

static void get_stem(const wchar_t *path, wchar_t *out, size_t cap) {
    const wchar_t *fn = PathFindFileNameW(path);
    wcscpy_s(out, cap, fn ? fn : L"image");
    PathRemoveExtensionW(out);
}

void xbatch_expand_template(const wchar_t *tmpl, const wchar_t *file_path, int seq, wchar_t *out_stem, size_t cap) {
    wchar_t orig[MAX_PATH];
    get_stem(file_path, orig, MAX_PATH);

    SYSTEMTIME st;
    WIN32_FILE_ATTRIBUTE_DATA fad;
    if (GetFileAttributesExW(file_path, GetFileExInfoStandard, &fad)) {
        FILETIME lft;
        FileTimeToLocalFileTime(&fad.ftLastWriteTime, &lft);
        FileTimeToSystemTime(&lft, &st);
    } else {
        GetLocalTime(&st);
    }

    size_t pos = 0;
    for (size_t i = 0; tmpl[i] && pos + 1 < cap; ) {
        if (tmpl[i] == L'$' && tmpl[i + 1]) {
            wchar_t c = towupper(tmpl[i + 1]);
            wchar_t tok[MAX_PATH] = {0};
            if (c == L'N') wcscpy_s(tok, MAX_PATH, orig);
            else if (c == L'Y') _snwprintf_s(tok, MAX_PATH, _TRUNCATE, L"%04d", st.wYear);
            else if (c == L'M') _snwprintf_s(tok, MAX_PATH, _TRUNCATE, L"%02d", st.wMonth);
            else if (c == L'D') _snwprintf_s(tok, MAX_PATH, _TRUNCATE, L"%02d", st.wDay);
            else { tok[0] = tmpl[i]; tok[1] = tmpl[i + 1]; tok[2] = 0; }
            for (size_t k = 0; tok[k] && pos + 1 < cap; k++) out_stem[pos++] = tok[k];
            i += 2;
        } else if (tmpl[i] == L'#') {
            int hashes = 0;
            while (tmpl[i] == L'#') { hashes++; i++; }
            wchar_t num[32];
            _snwprintf_s(num, 32, _TRUNCATE, L"%0*d", hashes, seq);
            for (size_t k = 0; num[k] && pos + 1 < cap; k++) out_stem[pos++] = num[k];
        } else {
            out_stem[pos++] = tmpl[i++];
        }
    }
    out_stem[pos] = 0;
}

int xbatch_convert(const wchar_t **files, int count, const XBatchConvertOpts *opts, int *out_failed) {
    int ok = 0, fail = 0;
    if (!files || count <= 0 || !opts) { if (out_failed) *out_failed = 0; return 0; }
    CreateDirectoryW(opts->out_dir, NULL);

    for (int i = 0; i < count; i++) {
        XImage *img = ximg_load(files[i], 0, g_settings.auto_rotate_exif);
        if (!img) { fail++; continue; }

        if (opts->rotate_deg % 360 != 0) {
            XImage *r = xedit_rotate90(img, (opts->rotate_deg / 90) % 4);
            if (r) { ximg_free(img); img = r; }
        }
        if (opts->enable_resize && opts->resize_w > 0 && opts->resize_h > 0) {
            int dw = opts->resize_w, dh = opts->resize_h;
            if (opts->keep_aspect) {
                double sc = (double)dw / img->width;
                double sc2 = (double)dh / img->height;
                if (sc2 < sc) sc = sc2;
                dw = (int)(img->width * sc); if (dw < 1) dw = 1;
                dh = (int)(img->height * sc); if (dh < 1) dh = 1;
            }
            XImage *r = xedit_resize(img, dw, dh, opts->resample_alg);
            if (r) { ximg_free(img); img = r; }
        }
        if (opts->grayscale) {
            XImage *r = xedit_color_effect(img, COLOR_FX_GRAYSCALE);
            if (r) { ximg_free(img); img = r; }
        } else if (opts->sepia) {
            XImage *r = xedit_color_effect(img, COLOR_FX_SEPIA);
            if (r) { ximg_free(img); img = r; }
        }
        if (opts->enable_watermark && opts->watermark_text[0]) {
            XAnnotation wm;
            memset(&wm, 0, sizeof(wm));
            wm.tool = ANNOT_TEXT;
            wm.x1 = img->width / 25 + 8;
            wm.y1 = img->height - (img->height / 12 + 24);
            if (wm.y1 < 8) wm.y1 = 8;
            wm.color = RGB(255, 255, 255);
            wm.shadow = true;
            wcscpy_s(wm.text, 128, opts->watermark_text);
            XImage *r = xedit_render_annotations(img, &wm, 1);
            if (r) { ximg_free(img); img = r; }
        }

        wchar_t stem[MAX_PATH], out_path[MAX_PATH];
        get_stem(files[i], stem, MAX_PATH);
        const wchar_t *fmt = opts->format[0] == L'.' ? opts->format + 1 : opts->format;
        int n = _snwprintf_s(out_path, MAX_PATH, _TRUNCATE, L"%s\\%s.%s", opts->out_dir, stem, fmt);
        if (n > 0 && _wcsicmp(files[i], out_path) != 0 && ximg_save_ex(img, out_path, opts->quality, opts->overwrite)) ok++;
        else fail++;
        ximg_free(img);
    }

    if (out_failed) *out_failed = fail;
    return ok;
}

static void replace_substr_inplace(wchar_t *str, size_t cap, const wchar_t *find, const wchar_t *repl) {
    if (!find || !find[0]) return;
    wchar_t out[MAX_PATH] = {0};
    size_t flen = wcslen(find), rlen = repl ? wcslen(repl) : 0;
    size_t opos = 0;
    for (size_t i = 0; str[i] && opos + 1 < cap; ) {
        if (_wcsnicmp(str + i, find, flen) == 0) {
            for (size_t k = 0; k < rlen && opos + 1 < cap; k++) out[opos++] = repl[k];
            i += flen;
        } else {
            out[opos++] = str[i++];
        }
    }
    out[opos] = 0;
    wcscpy_s(str, cap, out);
}

int xbatch_rename(const wchar_t **files, int count, const XBatchRenameOpts *opts, int *out_failed) {
    int ok = 0, fail = 0;
    if (!files || count <= 0 || !opts) { if (out_failed) *out_failed = 0; return 0; }

    typedef struct { wchar_t orig[MAX_PATH], temp[MAX_PATH], dest[MAX_PATH]; bool moved, placed; } RenPlan;
    RenPlan *plans = (RenPlan *)calloc((size_t)count, sizeof(RenPlan));
    if (!plans) { if (out_failed) *out_failed = count; return 0; }

    int step = opts->step < 1 ? 1 : opts->step;
    if (!xdb_begin()) {
        free(plans);
        if (out_failed) *out_failed = count;
        return 0;
    }
    for (int i = 0; i < count; i++) {
        wcscpy_s(plans[i].orig, MAX_PATH, files[i]);
        wchar_t dir[MAX_PATH];
        wcscpy_s(dir, MAX_PATH, files[i]);
        PathRemoveFileSpecW(dir);
        const wchar_t *ext = PathFindExtensionW(files[i]);

        wchar_t stem[MAX_PATH];
        xbatch_expand_template(opts->tmpl, files[i], opts->start_num + i * step, stem, MAX_PATH);
        if (opts->search[0]) replace_substr_inplace(stem, MAX_PATH, opts->search, opts->replace);
        if (opts->case_mode == 1) _wcslwr_s(stem, MAX_PATH);
        else if (opts->case_mode == 2) _wcsupr_s(stem, MAX_PATH);

        if (!stem[0] || wcspbrk(stem, L"\\/:*?\"<>|") ||
            _snwprintf_s(plans[i].dest, MAX_PATH, _TRUNCATE, L"%s\\%s%s", dir, stem, ext ? ext : L"") < 0 ||
            _snwprintf_s(plans[i].temp, MAX_PATH, _TRUNCATE, L"%s\\.ximg_ren_%u_%d%s", dir, GetTickCount(), i, ext ? ext : L"") < 0) {
            fail++;
            break;
        }
        if (!wcscmp(plans[i].orig, plans[i].dest)) continue;
        if (!MoveFileW(plans[i].orig, plans[i].temp)) { fail++; break; }
        plans[i].moved = true;
        xdb_rename_entry(plans[i].orig, plans[i].temp);
    }

    for (int i = 0; !fail && i < count; i++) {
        if (!plans[i].moved) continue;
        if (!MoveFileW(plans[i].temp, plans[i].dest)) { fail++; break; }
        plans[i].placed = true;
        xdb_rename_entry(plans[i].temp, plans[i].dest);
        ok++;
    }

    /* Restore via temporary names too. A destination can be another source. */
    if (fail) xdb_cancel();
    if (fail || !xdb_end()) {
        for (int i = 0; i < count; i++)
            if (plans[i].placed) MoveFileW(plans[i].dest, plans[i].temp);
        for (int i = 0; i < count; i++)
            if (plans[i].moved) MoveFileW(plans[i].temp, plans[i].orig);
        fail = count;
        ok = 0;
    }

    free(plans);
    if (out_failed) *out_failed = fail;
    return ok;
}

/* ==================== Contact Sheet Builder ==================== */

XImage *xcreate_contact_sheet_page(const wchar_t **files, int count, int page_idx, const XContactSheetOpts *opts) {
    if (!opts || opts->page_w <= 0 || opts->page_h <= 0) return NULL;
    int cols = opts->cols < 1 ? 4 : opts->cols;
    int rows = opts->rows < 1 ? 5 : opts->rows;
    int per_page = cols * rows;

    HDC screen = GetDC(NULL);
    HDC dc = CreateCompatibleDC(screen);
    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = opts->page_w;
    bmi.bmiHeader.biHeight = -opts->page_h;
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void *bits = NULL;
    HBITMAP hbm = CreateDIBSection(dc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
    if (!hbm || !bits) { DeleteDC(dc); ReleaseDC(NULL, screen); return NULL; }

    HGDIOBJ oldbm = SelectObject(dc, hbm);
    HBRUSH bg = CreateSolidBrush(opts->bg_color);
    RECT full = { 0, 0, opts->page_w, opts->page_h };
    FillRect(dc, &full, bg);
    DeleteObject(bg);

    SetBkMode(dc, TRANSPARENT);
    SetTextColor(dc, opts->text_color);

    int hdr_h = opts->header[0] ? (opts->page_h / 28 + 16) : 0;
    int ftr_h = opts->footer[0] ? (opts->page_h / 36 + 12) : 0;

    if (opts->header[0]) {
        HFONT hf = CreateFontW(-(opts->page_w / 46), 0, 0, 0, FW_BOLD, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, L"Segoe UI");
        HGDIOBJ of = SelectObject(dc, hf);
        TextOutW(dc, opts->margin, opts->margin / 2, opts->header, (int)wcslen(opts->header));
        SelectObject(dc, of); DeleteObject(hf);
    }

    HFONT cf = CreateFontW(-(opts->page_w / 85 > 11 ? opts->page_w / 85 : 11), 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
        DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, CLEARTYPE_QUALITY, DEFAULT_PITCH, L"Segoe UI");
    HGDIOBJ oldcf = SelectObject(dc, cf);

    int gx = opts->margin, gy = opts->margin + hdr_h;
    int gw = opts->page_w - opts->margin * 2;
    int gh = opts->page_h - opts->margin * 2 - hdr_h - ftr_h;
    int cell_w = (gw - opts->spacing * (cols - 1)) / cols;
    int cell_h = (gh - opts->spacing * (rows - 1)) / rows;
    int cap_h = (opts->show_names || opts->show_dims) ? 32 : 0;

    int start = page_idx * per_page;
    int end = start + per_page;
    if (end > count) end = count;

    for (int idx = start; idx < end; idx++) {
        int slot = idx - start;
        int col = slot % cols, row = slot / cols;
        int cx = gx + col * (cell_w + opts->spacing);
        int cy = gy + row * (cell_h + opts->spacing);
        int box_h = cell_h - cap_h;
        if (box_h < 20) box_h = 20;

        XImage *im = ximg_load(files[idx], 0, g_settings.auto_rotate_exif);
        if (im) {
            double sc = (double)cell_w / im->width;
            double sc2 = (double)box_h / im->height;
            if (sc2 < sc) sc = sc2;
            int dw = (int)(im->width * sc), dh = (int)(im->height * sc);
            int dx = cx + (cell_w - dw) / 2, dy = cy + (box_h - dh) / 2;

            if (opts->drop_shadow) {
                HBRUSH sh = CreateSolidBrush(RGB(170, 175, 185));
                RECT sr = { dx + 4, dy + 5, dx + dw + 4, dy + dh + 5 };
                FillRect(dc, &sr, sh);
                DeleteObject(sh);
            }
            ximg_draw_to_hdc_ex(dc, im, dx, dy, dw, dh, true, false);

            if (opts->show_names || opts->show_dims) {
                wchar_t cap[256];
                const wchar_t *fn = PathFindFileNameW(files[idx]);
                if (opts->show_names && opts->show_dims)
                    _snwprintf_s(cap, 256, _TRUNCATE, L"%s\n%dx%d", fn, im->width, im->height);
                else if (opts->show_names)
                    wcscpy_s(cap, 256, fn);
                else
                    _snwprintf_s(cap, 256, _TRUNCATE, L"%dx%d", im->width, im->height);
                RECT tr = { cx, cy + box_h + 2, cx + cell_w, cy + cell_h };
                DrawTextW(dc, cap, -1, &tr, DT_CENTER | DT_WORDBREAK | DT_END_ELLIPSIS);
            }
            ximg_free(im);
        }
    }

    if (opts->footer[0]) {
        TextOutW(dc, opts->margin, opts->page_h - opts->margin / 2 - 14, opts->footer, (int)wcslen(opts->footer));
    }

    SelectObject(dc, oldcf);
    DeleteObject(cf);
    GdiFlush();

    XImage *res = ximg_create(opts->page_w, opts->page_h);
    if (res) memcpy(res->bgra, bits, (size_t)res->stride * (size_t)res->height);

    SelectObject(dc, oldbm);
    DeleteObject(hbm);
    DeleteDC(dc);
    ReleaseDC(NULL, screen);
    return res;
}

bool xcreate_save_contact_sheet(const wchar_t **files, int count, const XContactSheetOpts *opts, const wchar_t *out_path) {
    int per_page = (opts->cols < 1 ? 4 : opts->cols) * (opts->rows < 1 ? 5 : opts->rows);
    int pages_cnt = (count + per_page - 1) / per_page;
    if (pages_cnt < 1) pages_cnt = 1;

    XImage **pages = (XImage **)calloc((size_t)pages_cnt, sizeof(XImage *));
    if (!pages) return false;
    for (int p = 0; p < pages_cnt; p++) {
        pages[p] = xcreate_contact_sheet_page(files, count, p, opts);
    }

    const wchar_t *ext = PathFindExtensionW(out_path);
    bool ok = false;
    if (ext && _wcsicmp(ext, L".pdf") == 0) {
        ok = ximg_save_pdf_pages(pages, pages_cnt, out_path, 92);
    } else if (pages_cnt == 1) {
        ok = ximg_save(pages[0], out_path, 92);
    } else {
        wchar_t dir[MAX_PATH], stem[MAX_PATH];
        wcscpy_s(dir, MAX_PATH, out_path); PathRemoveFileSpecW(dir);
        get_stem(out_path, stem, MAX_PATH);
        ok = true;
        for (int p = 0; p < pages_cnt; p++) {
            wchar_t pp[MAX_PATH];
            _snwprintf_s(pp, MAX_PATH, _TRUNCATE, L"%s\\%s_page%d%s", dir, stem, p + 1, ext ? ext : L".png");
            if (!ximg_save_ex(pages[p], pp, 92, false)) ok = false;
        }
    }

    for (int p = 0; p < pages_cnt; p++) ximg_free(pages[p]);
    free(pages);
    return ok;
}

/* ==================== Artistic Montage (Wallpaper Anywhere) ==================== */

static unsigned int next_lcg(unsigned int *state) {
    *state = (*state) * 1664525u + 1013904223u;
    return *state;
}

XImage *xcreate_montage(const wchar_t **files, int count, const XMontageOpts *opts) {
    if (!opts) return NULL;
    int w = opts->canvas_w < 320 ? 1280 : opts->canvas_w;
    int h = opts->canvas_h < 240 ? 720 : opts->canvas_h;
    XImage *canvas = ximg_create(w, h);
    if (!canvas) return NULL;

    uint8_t br = GetRValue(opts->bg_color), bg = GetGValue(opts->bg_color), bb = GetBValue(opts->bg_color);
    for (int i = 0; i < w * h; i++) {
        canvas->bgra[i*4+0] = bb; canvas->bgra[i*4+1] = bg;
        canvas->bgra[i*4+2] = br; canvas->bgra[i*4+3] = 255;
    }

    if (count <= 0) return canvas;
    int use_cnt = count > 24 ? 24 : count;
    int cols = (int)ceil(sqrt((double)use_cnt * ((double)w / h)));
    if (cols < 1) cols = 1;
    int rows = (use_cnt + cols - 1) / cols;
    double cw = (double)w / cols, ch = (double)h / rows;
    unsigned int rng = opts->seed ? opts->seed : 42u;

    for (int i = 0; i < use_cnt; i++) {
        XImage *src = ximg_load(files[i], 0, g_settings.auto_rotate_exif);
        if (!src) continue;

        double maxw = cw * 0.80, maxh = ch * 0.80;
        double sc = maxw / src->width;
        if (maxh / src->height < sc) sc = maxh / src->height;
        int dw = (int)(src->width * sc), dh = (int)(src->height * sc);
        if (dw < 16) dw = 16; if (dh < 16) dh = 16;

        XImage *resized = xedit_resize(src, dw, dh, RESAMPLE_LANCZOS2);
        ximg_free(src);
        if (!resized) continue;

        /* Add white Polaroid-style frame */
        int fw = opts->frame_width > 0 ? opts->frame_width : 10;
        XImage *framed = ximg_create(dw + fw * 2, dh + fw * 2);
        uint8_t fr = GetRValue(opts->frame_color), fg = GetGValue(opts->frame_color), fb = GetBValue(opts->frame_color);
        for (int p = 0; p < framed->width * framed->height; p++) {
            framed->bgra[p*4+0] = fb; framed->bgra[p*4+1] = fg;
            framed->bgra[p*4+2] = fr; framed->bgra[p*4+3] = 255;
        }
        for (int y = 0; y < dh; y++) {
            memcpy(framed->bgra + (y + fw) * framed->stride + fw * 4, resized->bgra + y * resized->stride, (size_t)resized->stride);
        }
        ximg_free(resized);

        XImage *placed = framed;
        if (opts->random_tilt) {
            double ang = (((next_lcg(&rng) % 1000) / 500.0) - 1.0) * 11.0;
            /* Use alpha=0 sentinel for outside pixels during blit */
            XImage *rot = xedit_rotate_arbitrary(framed, ang, RGB(1, 2, 3));
            if (rot) {
                for (int p = 0; p < rot->width * rot->height; p++) {
                    uint8_t *px = rot->bgra + p * 4;
                    if (px[2] == 1 && px[1] == 2 && px[0] == 3) px[3] = 0;
                }
                ximg_free(framed);
                placed = rot;
            }
        }

        int col = i % cols, row = i / cols;
        int cx = (int)((col + 0.5) * cw) - placed->width / 2;
        int cy = (int)((row + 0.5) * ch) - placed->height / 2;

        /* Drop shadow + composite onto canvas */
        for (int y = 0; y < placed->height; y++) {
            for (int x = 0; x < placed->width; x++) {
                const uint8_t *sp = placed->bgra + y * placed->stride + x * 4;
                if (sp[3] < 128) continue;
                if (opts->drop_shadow) {
                    int sx = cx + x + 7, sy = cy + y + 8;
                    if (sx >= 0 && sx < w && sy >= 0 && sy < h) {
                        uint8_t *dp = canvas->bgra + sy * canvas->stride + sx * 4;
                        dp[0] = (uint8_t)(dp[0] * 0.55);
                        dp[1] = (uint8_t)(dp[1] * 0.55);
                        dp[2] = (uint8_t)(dp[2] * 0.55);
                    }
                }
            }
        }
        for (int y = 0; y < placed->height; y++) {
            int dy = cy + y;
            if (dy < 0 || dy >= h) continue;
            for (int x = 0; x < placed->width; x++) {
                int dx = cx + x;
                if (dx < 0 || dx >= w) continue;
                const uint8_t *sp = placed->bgra + y * placed->stride + x * 4;
                if (sp[3] < 128) continue;
                memcpy(canvas->bgra + dy * canvas->stride + dx * 4, sp, 4);
            }
        }
        ximg_free(placed);
    }
    return canvas;
}

bool xcreate_set_wallpaper(const wchar_t *image_path, int style_mode) {
    wchar_t tmp[MAX_PATH], wall[MAX_PATH];
    GetTempPathW(MAX_PATH, tmp);
    _snwprintf_s(wall, MAX_PATH, _TRUNCATE, L"%sxImage_wallpaper.bmp", tmp);

    XImage *img = ximg_load(image_path, 0, true);
    if (!img) return false;
    bool saved = ximg_save(img, wall, 95);
    ximg_free(img);
    if (!saved) return false;

    HKEY hKey = NULL;
    if (RegOpenKeyExW(HKEY_CURRENT_USER, L"Control Panel\\Desktop", 0, KEY_SET_VALUE, &hKey) == ERROR_SUCCESS) {
        const wchar_t *style = (style_mode == 1) ? L"6" : (style_mode == 2 ? L"0" : L"10");
        RegSetValueExW(hKey, L"WallpaperStyle", 0, REG_SZ, (const BYTE *)style, (DWORD)((wcslen(style) + 1) * sizeof(wchar_t)));
        RegSetValueExW(hKey, L"TileWallpaper", 0, REG_SZ, (const BYTE *)L"0", 4);
        RegCloseKey(hKey);
    }
    return SystemParametersInfoW(SPI_SETDESKWALLPAPER, 0, wall, SPIF_UPDATEINIFILE | SPIF_SENDCHANGE) != FALSE;
}

int xcreate_export_email(const wchar_t **files, int count, int max_dim, int quality, const wchar_t *out_dir, wchar_t *first_out_file) {
    CreateDirectoryW(out_dir, NULL);
    int produced = 0;
    if (first_out_file) first_out_file[0] = 0;

    for (int i = 0; i < count; i++) {
        XImage *im = ximg_load(files[i], 0, g_settings.auto_rotate_exif);
        if (!im) continue;
        if (max_dim > 0 && (im->width > max_dim || im->height > max_dim)) {
            double sc = (double)max_dim / (im->width > im->height ? im->width : im->height);
            XImage *r = xedit_resize(im, (int)(im->width * sc), (int)(im->height * sc), RESAMPLE_LANCZOS3);
            if (r) { ximg_free(im); im = r; }
        }
        wchar_t stem[MAX_PATH], dest[MAX_PATH];
        get_stem(files[i], stem, MAX_PATH);
        _snwprintf_s(dest, MAX_PATH, _TRUNCATE, L"%s\\%s_email.jpg", out_dir, stem);
        if (ximg_save(im, dest, quality)) {
            if (produced == 0 && first_out_file) wcscpy_s(first_out_file, MAX_PATH, dest);
            produced++;
        }
        ximg_free(im);
    }
    return produced;
}
