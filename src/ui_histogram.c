#include "ximage.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define HIST_CLASS L"xImageHistogramClass"

typedef struct {
    XHistogram data;
    bool has_data;
} HistState;

static void draw_curve(HDC dc, const int bins[256], int max_cnt, int x0, int y0, int w, int h, COLORREF col) {
    HPEN pen = CreatePen(PS_SOLID, 1, col);
    HGDIOBJ op = SelectObject(dc, pen);
    for (int i = 0; i < 256; i++) {
        int px = x0 + (i * (w - 1)) / 255;
        int py = y0 + h - 1 - (int)((double)bins[i] / (max_cnt > 0 ? max_cnt : 1) * (h - 2));
        if (i == 0) MoveToEx(dc, px, py, NULL);
        else LineTo(dc, px, py);
    }
    SelectObject(dc, op);
    DeleteObject(pen);
}

static LRESULT CALLBACK hist_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    HistState *st = (HistState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    switch (msg) {
        case WM_CREATE:
            st = (HistState *)calloc(1, sizeof(HistState));
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, (LONG_PTR)st);
            return 0;
        case WM_DESTROY:
            free(st);
            return 0;
        case WM_ERASEBKGND:
            return 1;
        case WM_PAINT: {
            PAINTSTRUCT ps;
            HDC hdc = BeginPaint(hwnd, &ps);
            RECT rc;
            GetClientRect(hwnd, &rc);
            int w = rc.right - rc.left, h = rc.bottom - rc.top;
            HDC mem = CreateCompatibleDC(hdc);
            HBITMAP bm = CreateCompatibleBitmap(hdc, w > 0 ? w : 1, h > 0 ? h : 1);
            HGDIOBJ ob = SelectObject(mem, bm);

            FillRect(mem, &rc, g_theme.br_surface_bg);
            FrameRect(mem, &rc, g_theme.br_border);

            SetBkMode(mem, TRANSPARENT);
            SelectObject(mem, g_theme.font_bold);
            SetTextColor(mem, g_theme.text_primary);
            TextOutW(mem, 8, 5, L"Histogram (RGB + L)", 19);

            RECT plot = { 8, 24, w - 8, h - 22 };
            if (plot.right > plot.left + 8 && plot.bottom > plot.top + 8) {
                HBRUSH cbg = CreateSolidBrush(g_theme.canvas_bg);
                FillRect(mem, &plot, cbg);
                DeleteObject(cbg);

                if (st && st->has_data) {
                    int pw = plot.right - plot.left, ph = plot.bottom - plot.top;
                    draw_curve(mem, st->data.lum,   st->data.max_count, plot.left, plot.top, pw, ph, RGB(170, 175, 185));
                    draw_curve(mem, st->data.red,   st->data.max_count, plot.left, plot.top, pw, ph, RGB(239, 68, 68));
                    draw_curve(mem, st->data.green, st->data.max_count, plot.left, plot.top, pw, ph, RGB(34, 197, 94));
                    draw_curve(mem, st->data.blue,  st->data.max_count, plot.left, plot.top, pw, ph, RGB(59, 130, 246));
                }
            }

            SelectObject(mem, g_theme.font_small);
            SetTextColor(mem, g_theme.text_secondary);
            wchar_t footer[128];
            if (st && st->has_data) {
                _snwprintf_s(footer, 128, _TRUNCATE, L"Unique Colors: %d  |  Mean L: %.1f", st->data.unique_colors, st->data.mean_lum);
            } else {
                wcscpy_s(footer, 128, L"Unique Colors: -");
            }
            TextOutW(mem, 8, h - 18, footer, (int)wcslen(footer));

            BitBlt(hdc, 0, 0, w, h, mem, 0, 0, SRCCOPY);
            SelectObject(mem, ob);
            DeleteObject(bm);
            DeleteDC(mem);
            EndPaint(hwnd, &ps);
            return 0;
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_hist_register(HINSTANCE hInst) {
    WNDCLASSEXW wc;
    memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.style = CS_HREDRAW | CS_VREDRAW;
    wc.lpfnWndProc = hist_wndproc;
    wc.hInstance = hInst;
    wc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    wc.lpszClassName = HIST_CLASS;
    RegisterClassExW(&wc);
}

HWND xui_hist_create(HWND parent, HINSTANCE hInst, int id) {
    return CreateWindowExW(0, HIST_CLASS, L"", WS_CHILD | WS_VISIBLE,
                           0, 0, 200, 140, parent, (HMENU)(INT_PTR)id, hInst, NULL);
}

void xui_hist_set_data(HWND hwnd, const XHistogram *hist) {
    HistState *st = (HistState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    if (hist) { st->data = *hist; st->has_data = true; }
    else { st->has_data = false; }
    InvalidateRect(hwnd, NULL, FALSE);
}
