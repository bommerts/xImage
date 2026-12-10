#include "ximage.h"
#include <commdlg.h>
#include <shellapi.h>
#include <shlwapi.h>
#include <oleauto.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/* ==================== Versatile Screen Capture ==================== */

XImage *xcapture_rect(int x, int y, int w, int h) {
    if (w <= 0 || h <= 0) return NULL;
    HDC screen = GetDC(NULL);
    HDC memdc = CreateCompatibleDC(screen);

    BITMAPINFO bmi;
    memset(&bmi, 0, sizeof(bmi));
    bmi.bmiHeader.biSize = sizeof(BITMAPINFOHEADER);
    bmi.bmiHeader.biWidth = w;
    bmi.bmiHeader.biHeight = -h;
    bmi.bmiHeader.biPlanes = 1;
    bmi.bmiHeader.biBitCount = 32;
    bmi.bmiHeader.biCompression = BI_RGB;

    void *bits = NULL;
    HBITMAP hbm = CreateDIBSection(memdc, &bmi, DIB_RGB_COLORS, &bits, NULL, 0);
    XImage *img = NULL;

    if (hbm && bits) {
        HGDIOBJ old = SelectObject(memdc, hbm);
        BitBlt(memdc, 0, 0, w, h, screen, x, y, SRCCOPY | CAPTUREBLT);
        GdiFlush();

        img = ximg_create(w, h);
        if (img) {
            memcpy(img->bgra, bits, (size_t)img->stride * (size_t)h);
            for (int i = 0; i < w * h; i++) img->bgra[i * 4 + 3] = 255;
        }
        SelectObject(memdc, old);
        DeleteObject(hbm);
    }

    DeleteDC(memdc);
    ReleaseDC(NULL, screen);
    return img;
}

XImage *xcapture_primary_screen(void) {
    return xcapture_rect(0, 0, GetSystemMetrics(SM_CXSCREEN), GetSystemMetrics(SM_CYSCREEN));
}

XImage *xcapture_all_monitors(void) {
    return xcapture_rect(
        GetSystemMetrics(SM_XVIRTUALSCREEN),
        GetSystemMetrics(SM_YVIRTUALSCREEN),
        GetSystemMetrics(SM_CXVIRTUALSCREEN),
        GetSystemMetrics(SM_CYVIRTUALSCREEN));
}

XImage *xcapture_active_window(void) {
    HWND fg = GetForegroundWindow();
    RECT rc;
    if (fg && GetWindowRect(fg, &rc) && rc.right > rc.left && rc.bottom > rc.top) {
        return xcapture_rect(rc.left, rc.top, rc.right - rc.left, rc.bottom - rc.top);
    }
    return xcapture_primary_screen();
}

XImage *xcapture_freehand_polygon(const XImage *screen_img, const POINT *pts, int count) {
    if (!screen_img || !pts || count < 3) return ximg_clone(screen_img);

    LONG minX = pts[0].x, maxX = pts[0].x, minY = pts[0].y, maxY = pts[0].y;
    for (int i = 1; i < count; i++) {
        if (pts[i].x < minX) minX = pts[i].x;
        if (pts[i].x > maxX) maxX = pts[i].x;
        if (pts[i].y < minY) minY = pts[i].y;
        if (pts[i].y > maxY) maxY = pts[i].y;
    }
    if (minX < 0) minX = 0; if (minY < 0) minY = 0;
    if (maxX >= screen_img->width) maxX = screen_img->width - 1;
    if (maxY >= screen_img->height) maxY = screen_img->height - 1;
    int bw = (int)(maxX - minX + 1), bh = (int)(maxY - minY + 1);
    if (bw < 2 || bh < 2) return ximg_clone(screen_img);

    POINT *shifted = (POINT *)malloc(sizeof(POINT) * (size_t)count);
    if (!shifted) return NULL;
    for (int i = 0; i < count; i++) {
        shifted[i].x = pts[i].x - minX;
        shifted[i].y = pts[i].y - minY;
    }

    HRGN rgn = CreatePolygonRgn(shifted, count, ALTERNATE);
    free(shifted);
    if (!rgn) return NULL;

    XImage *dst = ximg_create(bw, bh);
    if (dst) {
        for (int y = 0; y < bh; y++) {
            for (int x = 0; x < bw; x++) {
                if (PtInRegion(rgn, x, y)) {
                    memcpy(dst->bgra + y * dst->stride + x * 4,
                           screen_img->bgra + (minY + y) * screen_img->stride + (minX + x) * 4, 4);
                }
            }
        }
    }
    DeleteObject(rgn);
    return dst;
}

/* ==================== WIA Scanner Acquisition (C COM IDispatch) ==================== */

XImage *xscanner_acquire_page(HWND owner) {
    (void)owner;
    CLSID clsid;
    if (FAILED(CLSIDFromProgID(L"WIA.CommonDialog", &clsid))) return NULL;

    IDispatch *dlg = NULL;
    if (FAILED(CoCreateInstance(&clsid, NULL, CLSCTX_INPROC_SERVER, &IID_IDispatch, (void **)&dlg)) || !dlg) {
        return NULL;
    }

    DISPID dispid = 0;
    LPOLESTR method = L"ShowAcquireImage";
    XImage *result = NULL;

    if (SUCCEEDED(IDispatch_GetIDsOfNames(dlg, &IID_NULL, &method, 1, LOCALE_USER_DEFAULT, &dispid))) {
        /* Args passed in reverse order for IDispatch::Invoke */
        VARIANT args[7];
        for (int i = 0; i < 7; i++) VariantInit(&args[i]);
        args[6].vt = VT_I4; args[6].lVal = 1;      /* ScannerDeviceType */
        args[5].vt = VT_I4; args[5].lVal = 1;      /* ColorIntent */
        args[4].vt = VT_I4; args[4].lVal = 131072; /* MaximizeQuality */
        args[3].vt = VT_BSTR; args[3].bstrVal = SysAllocString(L"{B96B3CAF-0728-11D3-9D7B-0000F81EF32E}"); /* PNG */
        args[2].vt = VT_BOOL; args[2].boolVal = VARIANT_FALSE;
        args[1].vt = VT_BOOL; args[1].boolVal = VARIANT_TRUE;
        args[0].vt = VT_BOOL; args[0].boolVal = VARIANT_FALSE;

        DISPPARAMS dp = { args, NULL, 7, 0 };
        VARIANT ret;
        VariantInit(&ret);

        if (SUCCEEDED(IDispatch_Invoke(dlg, dispid, &IID_NULL, LOCALE_USER_DEFAULT, DISPATCH_METHOD, &dp, &ret, NULL, NULL)) &&
            ret.vt == VT_DISPATCH && ret.pdispVal) {
            /* SaveFile to temp path and load via WIC */
            wchar_t tmp[MAX_PATH], scan_file[MAX_PATH];
            GetTempPathW(MAX_PATH, tmp);
            _snwprintf_s(scan_file, MAX_PATH, _TRUNCATE, L"%sxImage_scan_%u.png", tmp, GetTickCount());
            DeleteFileW(scan_file);

            DISPID save_id = 0;
            LPOLESTR save_name = L"SaveFile";
            if (SUCCEEDED(IDispatch_GetIDsOfNames(ret.pdispVal, &IID_NULL, &save_name, 1, LOCALE_USER_DEFAULT, &save_id))) {
                VARIANT sarg;
                VariantInit(&sarg);
                sarg.vt = VT_BSTR;
                sarg.bstrVal = SysAllocString(scan_file);
                DISPPARAMS sdp = { &sarg, NULL, 1, 0 };
                if (SUCCEEDED(IDispatch_Invoke(ret.pdispVal, save_id, &IID_NULL, LOCALE_USER_DEFAULT, DISPATCH_METHOD, &sdp, NULL, NULL, NULL))) {
                    result = ximg_load(scan_file, 0, false);
                }
                VariantClear(&sarg);
                DeleteFileW(scan_file);
            }
            VariantClear(&ret);
        }
        VariantClear(&args[3]);
    }

    IDispatch_Release(dlg);
    return result;
}

/* ==================== Win32 Page-Layout Printing ==================== */

bool xprint_images(HWND owner, const wchar_t **files, int count, const XPrintOpts *opts) {
    if (!files || count <= 0 || !opts) return false;

    PRINTDLGW pd;
    memset(&pd, 0, sizeof(pd));
    pd.lStructSize = sizeof(pd);
    pd.hwndOwner = owner;
    pd.Flags = PD_RETURNDC | PD_USEDEVMODECOPIESANDCOLLATE | PD_NOPAGENUMS;
    pd.nCopies = 1;

    if (!PrintDlgW(&pd) || !pd.hDC) return false;

    HDC hdc = pd.hDC;
    int dpiX = GetDeviceCaps(hdc, LOGPIXELSX);
    int dpiY = GetDeviceCaps(hdc, LOGPIXELSY);
    int pageW = GetDeviceCaps(hdc, HORZRES);
    int pageH = GetDeviceCaps(hdc, VERTRES);
    int mx = (int)(opts->margin_in * dpiX);
    int my = (int)(opts->margin_in * dpiY);

    DOCINFOW di;
    memset(&di, 0, sizeof(di));
    di.cbSize = sizeof(di);
    di.lpszDocName = L"xImage Print Job";

    bool ok = false;
    if (StartDocW(hdc, &di) > 0) {
        int cols = opts->cols < 1 ? 1 : opts->cols;
        int rows = opts->rows < 1 ? 1 : opts->rows;
        int per_page = cols * rows;
        int idx = 0;

        HFONT fnt = CreateFontW(-(dpiY / 7), 0, 0, 0, FW_NORMAL, FALSE, FALSE, FALSE,
            DEFAULT_CHARSET, OUT_DEFAULT_PRECIS, CLIP_DEFAULT_PRECIS, DEFAULT_QUALITY, DEFAULT_PITCH, L"Segoe UI");

        while (idx < count) {
            if (StartPage(hdc) <= 0) break;
            HGDIOBJ oldf = SelectObject(hdc, fnt);
            SetBkMode(hdc, TRANSPARENT);
            SetTextColor(hdc, RGB(0, 0, 0));

            int top_pad = opts->header[0] ? (dpiY / 3) : 0;
            int bot_pad = opts->footer[0] ? (dpiY / 3) : 0;
            if (opts->header[0]) TextOutW(hdc, mx, my, opts->header, (int)wcslen(opts->header));
            if (opts->footer[0]) TextOutW(hdc, mx, pageH - my - (dpiY / 5), opts->footer, (int)wcslen(opts->footer));

            int availW = pageW - mx * 2;
            int availH = pageH - my * 2 - top_pad - bot_pad;
            int cellW = availW / cols;
            int cellH = availH / rows;

            for (int slot = 0; slot < per_page && idx < count; slot++, idx++) {
                int c = slot % cols, r = slot / cols;
                int cx = mx + c * cellW + 10;
                int cy = my + top_pad + r * cellH + 10;
                int cw = cellW - 20;
                int ch = cellH - 20 - (opts->print_filename ? (dpiY / 4) : 0);

                XImage *im = ximg_load(files[idx], 0, g_settings.auto_rotate_exif);
                if (im) {
                    double sx = (double)cw / im->width;
                    double sy = (double)ch / im->height;
                    double sc = opts->fit_to_cell ? (sx < sy ? sx : sy) : (sx > sy ? sx : sy);
                    int dw = (int)(im->width * sc), dh = (int)(im->height * sc);
                    int dx = cx + (cw - dw) / 2, dy = cy + (ch - dh) / 2;
                    ximg_draw_to_hdc_ex(hdc, im, dx, dy, dw, dh, true, false);
                    if (opts->print_filename) {
                        const wchar_t *fn = PathFindFileNameW(files[idx]);
                        TextOutW(hdc, cx, cy + ch + 4, fn, (int)wcslen(fn));
                    }
                    ximg_free(im);
                }
            }
            SelectObject(hdc, oldf);
            EndPage(hdc);
        }
        DeleteObject(fnt);
        EndDoc(hdc);
        ok = true;
    }

    DeleteDC(hdc);
    if (pd.hDevMode) GlobalFree(pd.hDevMode);
    if (pd.hDevNames) GlobalFree(pd.hDevNames);
    return ok;
}

/* ==================== External Editor Launcher ==================== */

bool xexternal_launch(const XExternalEditor *ed, const wchar_t *file_path) {
    if (!ed || !ed->exe_path[0] || !file_path || !file_path[0]) return false;

    wchar_t dir[MAX_PATH];
    wcscpy_s(dir, MAX_PATH, file_path);
    PathRemoveFileSpecW(dir);

    wchar_t args[1024] = {0};
    const wchar_t *tmpl = ed->args[0] ? ed->args : L"\"{file}\"";
    size_t pos = 0;
    for (size_t i = 0; tmpl[i] && pos + 1 < 1024; ) {
        if (_wcsnicmp(tmpl + i, L"{file}", 6) == 0) {
            for (size_t k = 0; file_path[k] && pos + 1 < 1024; k++) args[pos++] = file_path[k];
            i += 6;
        } else if (_wcsnicmp(tmpl + i, L"{dir}", 5) == 0) {
            for (size_t k = 0; dir[k] && pos + 1 < 1024; k++) args[pos++] = dir[k];
            i += 5;
        } else {
            args[pos++] = tmpl[i++];
        }
    }
    args[pos] = 0;

    HINSTANCE res = ShellExecuteW(NULL, L"open", ed->exe_path, args, NULL, SW_SHOWNORMAL);
    return ((INT_PTR)res > 32);
}
