#include "ximage.h"
#include "resource.h"
#include <windowsx.h>
#include <shlobj.h>
#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define CANVAS_CLASS L"xImageCanvasClass"
#define ANIM_TIMER_ID 77

typedef struct {
    XImage *img;
    XImage *fast_mip; /* pre-downscaled preview copy for ultra-fast resizing */
    XAnimFrame *anim_frames;
    int anim_count;
    int anim_idx;

    HDC buf_dc;
    HBITMAP buf_bm;
    HGDIOBJ buf_old;
    int buf_w, buf_h;

    double zoom;
    double offset_x;
    double offset_y;
    bool fit_mode;

    bool dragging;
    bool panning;
    bool magnifying;
    bool clicked_view;
    bool did_move;
    POINT down_pt;
    POINT cur_pt;
    double start_ox, start_oy;

    XCanvasTool tool;
    bool has_clone_src;
    POINT clone_src_img;
    bool selecting_redeye;
    POINT redeye_start;

    ULONGLONG last_gesture_dist;
    int gesture_pan_x;
    bool suppress_sync;
} CanvasState;

static void canvas_recalc_fit(HWND hwnd, CanvasState *st) {
    if (!st->img) return;
    RECT rc;
    GetClientRect(hwnd, &rc);
    int cw = rc.right - rc.left, ch = rc.bottom - rc.top;
    if (cw <= 4 || ch <= 4) return;
    double sx = (double)cw / st->img->width;
    double sy = (double)ch / st->img->height;
    st->zoom = sx < sy ? sx : sy;
    if (st->zoom <= 0.01) st->zoom = 0.01;
    st->offset_x = 0.0;
    st->offset_y = 0.0;
    st->fit_mode = true;
}

static void canvas_notify_sync(HWND hwnd, CanvasState *st) {
    if (st->suppress_sync) return;
    HWND parent = GetParent(hwnd);
    if (parent) SendMessageW(parent, WM_APP_VIEW_SYNC, (WPARAM)hwnd, 0);
}

static POINT view_to_img(HWND hwnd, CanvasState *st, POINT vp) {
    POINT out = {0, 0};
    if (!st->img) return out;
    RECT rc;
    GetClientRect(hwnd, &rc);
    double cx = (rc.right - rc.left) * 0.5 + st->offset_x;
    double cy = (rc.bottom - rc.top) * 0.5 + st->offset_y;
    int ix = (int)((vp.x - cx) / st->zoom + st->img->width * 0.5);
    int iy = (int)((vp.y - cy) / st->zoom + st->img->height * 0.5);
    if (ix < 0) ix = 0; if (ix >= st->img->width) ix = st->img->width - 1;
    if (iy < 0) iy = 0; if (iy >= st->img->height) iy = st->img->height - 1;
    out.x = ix; out.y = iy;
    return out;
}

static void canvas_ensure_backbuf(CanvasState *st, HDC hdc, int w, int h) {
    if (st->buf_dc && st->buf_bm && st->buf_w >= w && st->buf_h >= h) return;
    if (st->buf_dc && st->buf_old) SelectObject(st->buf_dc, st->buf_old);
    if (st->buf_bm) { DeleteObject(st->buf_bm); st->buf_bm = NULL; }
    if (!st->buf_dc) st->buf_dc = CreateCompatibleDC(hdc);
    int nw = w + 128, nh = h + 128;
    st->buf_bm = CreateCompatibleBitmap(hdc, nw, nh);
    st->buf_old = SelectObject(st->buf_dc, st->buf_bm);
    st->buf_w = nw;
    st->buf_h = nh;
}

static void canvas_rebuild_mip(CanvasState *st) {
    ximg_free(st->fast_mip);
    st->fast_mip = NULL;
    if (!st->img || !st->img->bgra) return;
    if (st->img->width <= 960 && st->img->height <= 960) return;
    double sc = 768.0 / (double)(st->img->width > st->img->height ? st->img->width : st->img->height);
    int mw = (int)(st->img->width * sc); if (mw < 1) mw = 1;
    int mh = (int)(st->img->height * sc); if (mh < 1) mh = 1;
    st->fast_mip = ximg_downscale_fast(st->img, mw, mh);
}

static void paint_canvas(HWND hwnd, CanvasState *st) {
    PAINTSTRUCT ps;
    HDC hdc = BeginPaint(hwnd, &ps);
    RECT rc;
    GetClientRect(hwnd, &rc);
    int cw = rc.right - rc.left, ch = rc.bottom - rc.top;
    if (cw <= 0 || ch <= 0) { EndPaint(hwnd, &ps); return; }

    canvas_ensure_backbuf(st, hdc, cw, ch);
    HDC mem = st->buf_dc;

    HBRUSH bg = CreateSolidBrush(g_theme.canvas_bg);
    FillRect(mem, &rc, bg);
    DeleteObject(bg);

    if (st->img && st->img->bgra) {
        if (st->fit_mode) canvas_recalc_fit(hwnd, st);
        int dw = (int)(st->img->width * st->zoom);
        int dh = (int)(st->img->height * st->zoom);
        if (dw < 1) dw = 1; if (dh < 1) dh = 1;
        int dx = (int)((cw - dw) * 0.5 + st->offset_x);
        int dy = (int)((ch - dh) * 0.5 + st->offset_y);
        const XImage *draw_src = (st->fast_mip && dw <= st->fast_mip->width && dh <= st->fast_mip->height)
            ? st->fast_mip : st->img;
        ximg_draw_to_hdc(mem, draw_src, dx, dy, dw, dh, g_settings.smooth_scaling);

        /* Magnifier loupe on hold */
        if (st->magnifying && g_settings.magnifier_enabled) {
            int msz = g_settings.magnifier_size;
            if (msz < 140) msz = 140; if (msz > 650) msz = 650;
            double mzoom = g_settings.magnifier_zoom;
            if (mzoom < 1.5) mzoom = 1.5;

            int lx = st->cur_pt.x - msz / 2;
            int ly = st->cur_pt.y - msz / 2;
            if (lx < 4) lx = 4; if (ly < 4) ly = 4;
            if (lx + msz > cw - 4) lx = cw - msz - 4;
            if (ly + msz > ch - 4) ly = ch - msz - 4;

            POINT ip = view_to_img(hwnd, st, st->cur_pt);
            int src_w = (int)(msz / mzoom);
            int src_h = (int)(msz / mzoom);
            if (src_w < 8) src_w = 8; if (src_h < 8) src_h = 8;
            int sx = ip.x - src_w / 2, sy = ip.y - src_h / 2;

            int save = SaveDC(mem);
            HRGN clip = (g_settings.magnifier_shape == MAG_CIRCLE)
                ? CreateEllipticRgn(lx, ly, lx + msz, ly + msz)
                : CreateRectRgn(lx, ly, lx + msz, ly + msz);
            SelectClipRgn(mem, clip);

            HBRUSH darkbg = CreateSolidBrush(RGB(14, 16, 20));
            RECT mrc = { lx, ly, lx + msz, ly + msz };
            FillRect(mem, &mrc, darkbg);
            DeleteObject(darkbg);

            ximg_draw_subrect_to_hdc(mem, st->img, lx, ly, msz, msz, sx, sy, src_w, src_h, false, true);

            /* Crosshair */
            HPEN cp = CreatePen(PS_SOLID, 1, RGB(220, 220, 220));
            HGDIOBJ op = SelectObject(mem, cp);
            MoveToEx(mem, lx + msz / 2 - 10, ly + msz / 2, NULL); LineTo(mem, lx + msz / 2 + 10, ly + msz / 2);
            MoveToEx(mem, lx + msz / 2, ly + msz / 2 - 10, NULL); LineTo(mem, lx + msz / 2, ly + msz / 2 + 10);
            SelectObject(mem, op); DeleteObject(cp);

            /* Zoom badge */
            wchar_t badge[32];
            _snwprintf_s(badge, 32, _TRUNCATE, L"%.1fx", mzoom);
            SetBkColor(mem, RGB(0, 0, 0)); SetBkMode(mem, OPAQUE); SetTextColor(mem, RGB(255, 255, 255));
            SelectObject(mem, g_theme.font_small);
            TextOutW(mem, lx + msz - 38, ly + msz - 18, badge, (int)wcslen(badge));

            RestoreDC(mem, save);
            DeleteObject(clip);

            HPEN border = CreatePen(PS_SOLID, 2, g_theme.accent);
            HGDIOBJ ob = SelectObject(mem, GetStockObject(HOLLOW_BRUSH));
            HGDIOBJ op2 = SelectObject(mem, border);
            if (g_settings.magnifier_shape == MAG_CIRCLE) Ellipse(mem, lx, ly, lx + msz, ly + msz);
            else Rectangle(mem, lx, ly, lx + msz, ly + msz);
            SelectObject(mem, op2); SelectObject(mem, ob);
            DeleteObject(border);
        }

        /* Red-Eye selection box */
        if (st->selecting_redeye) {
            HPEN rp = CreatePen(PS_DASH, 2, RGB(239, 68, 68));
            HGDIOBJ op = SelectObject(mem, rp);
            HGDIOBJ ob = SelectObject(mem, GetStockObject(HOLLOW_BRUSH));
            Rectangle(mem, st->redeye_start.x, st->redeye_start.y, st->cur_pt.x, st->cur_pt.y);
            SelectObject(mem, ob); SelectObject(mem, op);
            DeleteObject(rp);
        }
    } else {
        SetBkMode(mem, TRANSPARENT);
        SetTextColor(mem, g_theme.text_secondary);
        SelectObject(mem, g_theme.font_ui);
        DrawTextW(mem, L"No image selected", -1, &rc, DT_CENTER | DT_VCENTER | DT_SINGLELINE);
    }

    BitBlt(hdc, 0, 0, cw, ch, mem, 0, 0, SRCCOPY);
    EndPaint(hwnd, &ps);
}

static LRESULT CALLBACK canvas_wndproc(HWND hwnd, UINT msg, WPARAM wp, LPARAM lp) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);

    switch (msg) {
        case WM_CREATE:
            st = (CanvasState *)calloc(1, sizeof(CanvasState));
            st->zoom = 1.0;
            st->fit_mode = true;
            SetWindowLongPtrW(hwnd, GWLP_USERDATA, (LONG_PTR)st);
            return 0;

        case WM_DESTROY:
            if (st) {
                KillTimer(hwnd, ANIM_TIMER_ID);
                if (st->buf_dc && st->buf_old) SelectObject(st->buf_dc, st->buf_old);
                if (st->buf_bm) DeleteObject(st->buf_bm);
                if (st->buf_dc) DeleteDC(st->buf_dc);
                ximg_free(st->fast_mip);
                ximg_free(st->img);
                ximg_free_animation(st->anim_frames, st->anim_count);
                free(st);
                SetWindowLongPtrW(hwnd, GWLP_USERDATA, 0);
            }
            return 0;

        case WM_ERASEBKGND:
            return 1;

        case WM_PAINT:
            if (st) paint_canvas(hwnd, st);
            return 0;

        case WM_SIZE:
            if (st && st->fit_mode) canvas_recalc_fit(hwnd, st);
            InvalidateRect(hwnd, NULL, FALSE);
            return 0;

        case WM_TIMER:
            if (wp == ANIM_TIMER_ID && st && st->anim_frames && st->anim_count > 1) {
                st->anim_idx = (st->anim_idx + 1) % st->anim_count;
                ximg_free(st->img);
                st->img = ximg_clone(st->anim_frames[st->anim_idx].image);
                SetTimer(hwnd, ANIM_TIMER_ID, (UINT)st->anim_frames[st->anim_idx].delay_ms, NULL);
                InvalidateRect(hwnd, NULL, FALSE);
            }
            return 0;

        case WM_KEYDOWN: {
            HWND parent = GetParent(hwnd);
            if (parent) return SendMessageW(parent, msg, wp, lp);
            break;
        }

        case WM_MOUSEWHEEL: {
            if (!st || !st->img) return 0;
            int delta = GET_WHEEL_DELTA_WPARAM(wp);
            XWheelAction act = g_settings.wheel_action;
            if (GetKeyState(VK_CONTROL) & 0x8000) act = WHEEL_ZOOM;

            if (act == WHEEL_NEXT_PREV) {
                HWND p = GetParent(hwnd);
                if (p) PostMessageW(p, delta > 0 ? WM_APP_NAV_PREV : WM_APP_NAV_NEXT, 0, 0);
            } else if (act == WHEEL_SCROLL) {
                st->offset_y += delta * 0.5;
                st->fit_mode = false;
                InvalidateRect(hwnd, NULL, FALSE);
                canvas_notify_sync(hwnd, st);
            } else {
                double f = delta > 0 ? 1.18 : (1.0 / 1.18);
                st->zoom *= f;
                if (st->zoom < 0.05) st->zoom = 0.05;
                if (st->zoom > 16.0) st->zoom = 16.0;
                st->fit_mode = false;
                InvalidateRect(hwnd, NULL, FALSE);
                canvas_notify_sync(hwnd, st);
            }
            return 0;
        }

        case WM_LBUTTONDOWN: {
            if (!st || !st->img) return 0;
            SetFocus(hwnd);
            SetCapture(hwnd);
            st->down_pt.x = GET_X_LPARAM(lp);
            st->down_pt.y = GET_Y_LPARAM(lp);
            st->cur_pt = st->down_pt;
            st->did_move = false;

            if (st->tool == CANVAS_TOOL_REDEYE) {
                st->selecting_redeye = true;
                st->redeye_start = st->down_pt;
                return 0;
            }
            if (st->tool == CANVAS_TOOL_CLONE || st->tool == CANVAS_TOOL_HEAL) {
                POINT ip = view_to_img(hwnd, st, st->down_pt);
                if (GetKeyState(VK_MENU) & 0x8000) {
                    st->clone_src_img = ip;
                    st->has_clone_src = true;
                } else if (st->has_clone_src) {
                    XRetouchStroke *stroke = (XRetouchStroke *)calloc(1, sizeof(XRetouchStroke));
                    stroke->src_x = st->clone_src_img.x;
                    stroke->src_y = st->clone_src_img.y;
                    stroke->dst_x = ip.x;
                    stroke->dst_y = ip.y;
                    stroke->radius = 24;
                    stroke->hardness = 0.5;
                    stroke->opacity = 1.0;
                    stroke->is_healing = (st->tool == CANVAS_TOOL_HEAL);
                    SendMessageW(GetParent(hwnd), WM_APP_RETOUCH_STROKE, 0, (LPARAM)stroke);
                }
                return 0;
            }

            st->clicked_view = true;
            RECT rc;
            GetClientRect(hwnd, &rc);
            bool overflow = (!st->fit_mode) &&
                (st->img->width * st->zoom > (rc.right - rc.left) ||
                 st->img->height * st->zoom > (rc.bottom - rc.top));
            if (overflow) {
                st->panning = true;
                st->start_ox = st->offset_x;
                st->start_oy = st->offset_y;
            } else if (g_settings.magnifier_enabled) {
                st->magnifying = true;
                InvalidateRect(hwnd, NULL, FALSE);
            }
            return 0;
        }

        case WM_MOUSEMOVE: {
            if (!st) return 0;
            st->cur_pt.x = GET_X_LPARAM(lp);
            st->cur_pt.y = GET_Y_LPARAM(lp);
            if (st->selecting_redeye) {
                InvalidateRect(hwnd, NULL, FALSE);
                return 0;
            }
            if (st->panning) {
                int dx = st->cur_pt.x - st->down_pt.x;
                int dy = st->cur_pt.y - st->down_pt.y;
                if (abs(dx) > 4 || abs(dy) > 4) st->did_move = true;
                st->offset_x = st->start_ox + dx;
                st->offset_y = st->start_oy + dy;
                InvalidateRect(hwnd, NULL, FALSE);
                canvas_notify_sync(hwnd, st);
            } else if (st->magnifying) {
                if (abs(st->cur_pt.x - st->down_pt.x) > 4 || abs(st->cur_pt.y - st->down_pt.y) > 4)
                    st->did_move = true;
                InvalidateRect(hwnd, NULL, FALSE);
            }
            return 0;
        }

        case WM_LBUTTONUP: {
            if (!st) return 0;
            ReleaseCapture();
            if (st->selecting_redeye) {
                st->selecting_redeye = false;
                POINT p1 = view_to_img(hwnd, st, st->redeye_start);
                POINT p2 = view_to_img(hwnd, st, st->cur_pt);
                RECT *rr = (RECT *)malloc(sizeof(RECT));
                rr->left = p1.x < p2.x ? p1.x : p2.x;
                rr->top = p1.y < p2.y ? p1.y : p2.y;
                rr->right = p1.x > p2.x ? p1.x : p2.x;
                rr->bottom = p1.y > p2.y ? p1.y : p2.y;
                if (rr->right - rr->left >= 4 && rr->bottom - rr->top >= 4) {
                    SendMessageW(GetParent(hwnd), WM_APP_REDEYE_RECT, 0, (LPARAM)rr);
                } else {
                    free(rr);
                }
                InvalidateRect(hwnd, NULL, FALSE);
                return 0;
            }
            bool was_view = st->panning || st->magnifying || st->clicked_view;
            st->panning = false;
            st->magnifying = false;
            st->clicked_view = false;
            if (was_view && !st->did_move && st->tool == CANVAS_TOOL_VIEW && g_settings.single_click_actual_size) {
                xui_canvas_toggle_fit_actual(hwnd);
            } else {
                InvalidateRect(hwnd, NULL, FALSE);
            }
            return 0;
        }

        case WM_RBUTTONUP: {
            if (!st || !st->img) return 0;
            SetFocus(hwnd);
            POINT pt;
            GetCursorPos(&pt);
            HWND parent = GetParent(hwnd);
            if (parent) {
                SendMessageW(parent, WM_APP_CANVAS_CONTEXT, (WPARAM)hwnd, MAKELPARAM(pt.x, pt.y));
            }
            return 0;
        }

        case WM_CONTEXTMENU: {
            /* Handle keyboard Shift+F10 / Menu key (mouse right-click already handled in WM_RBUTTONUP) */
            if (!st || !st->img) return 0;
            if (GET_X_LPARAM(lp) == -1 && GET_Y_LPARAM(lp) == -1) {
                RECT rc;
                GetWindowRect(hwnd, &rc);
                POINT pt = { (rc.left + rc.right) / 2, (rc.top + rc.bottom) / 2 };
                HWND parent = GetParent(hwnd);
                if (parent) {
                    SendMessageW(parent, WM_APP_CANVAS_CONTEXT, (WPARAM)hwnd, MAKELPARAM(pt.x, pt.y));
                }
            }
            return 0;
        }

        case WM_GESTURE: {
            /* Touch pinch-to-zoom & pan/swipe support */
            GESTUREINFO gi;
            memset(&gi, 0, sizeof(gi));
            gi.cbSize = sizeof(gi);
            if (st && GetGestureInfo((HGESTUREINFO)lp, &gi)) {
                if (gi.dwID == GID_ZOOM) {
                    if (gi.dwFlags & GF_BEGIN) {
                        st->last_gesture_dist = gi.ullArguments;
                    } else if (st->last_gesture_dist > 0 && gi.ullArguments > 0) {
                        double ratio = (double)gi.ullArguments / (double)st->last_gesture_dist;
                        st->zoom *= ratio;
                        if (st->zoom < 0.05) st->zoom = 0.05;
                        if (st->zoom > 16.0) st->zoom = 16.0;
                        st->fit_mode = false;
                        st->last_gesture_dist = gi.ullArguments;
                        InvalidateRect(hwnd, NULL, FALSE);
                    }
                    CloseGestureInfoHandle((HGESTUREINFO)lp);
                    return 0;
                } else if (gi.dwID == GID_PAN) {
                    if (gi.dwFlags & GF_BEGIN) st->gesture_pan_x = gi.ptsLocation.x;
                    else if (gi.dwFlags & GF_END) {
                        int dx = gi.ptsLocation.x - st->gesture_pan_x;
                        if (st->fit_mode && abs(dx) > 80) {
                            PostMessageW(GetParent(hwnd), dx < 0 ? WM_APP_NAV_NEXT : WM_APP_NAV_PREV, 0, 0);
                        }
                    }
                    CloseGestureInfoHandle((HGESTUREINFO)lp);
                    return 0;
                }
                CloseGestureInfoHandle((HGESTUREINFO)lp);
            }
            break;
        }
    }
    return DefWindowProcW(hwnd, msg, wp, lp);
}

void xui_canvas_register(HINSTANCE hInst) {
    WNDCLASSEXW wc;
    memset(&wc, 0, sizeof(wc));
    wc.cbSize = sizeof(wc);
    wc.style = CS_HREDRAW | CS_VREDRAW | CS_DBLCLKS;
    wc.lpfnWndProc = canvas_wndproc;
    wc.hInstance = hInst;
    wc.hCursor = LoadCursorW(NULL, IDC_ARROW);
    wc.lpszClassName = CANVAS_CLASS;
    RegisterClassExW(&wc);
}

HWND xui_canvas_create(HWND parent, HINSTANCE hInst, int id) {
    return CreateWindowExW(0, CANVAS_CLASS, L"", WS_CHILD | WS_VISIBLE | WS_TABSTOP,
                           0, 0, 100, 100, parent, (HMENU)(INT_PTR)id, hInst, NULL);
}

void xui_canvas_set_image(HWND hwnd, const XImage *img, bool fit) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    KillTimer(hwnd, ANIM_TIMER_ID);
    ximg_free_animation(st->anim_frames, st->anim_count);
    st->anim_frames = NULL; st->anim_count = 0;

    /* Reuse the canvas's private buffer for same-size edits and rotations. */
    if (img && img->bgra && st->img &&
        (size_t)st->img->stride * st->img->height == (size_t)img->stride * img->height) {
        st->img->width = img->width;
        st->img->height = img->height;
        st->img->stride = img->stride;
        memcpy(st->img->bgra, img->bgra, (size_t)img->stride * img->height);
    } else {
        ximg_free(st->img);
        st->img = img ? ximg_clone(img) : NULL;
    }
    canvas_rebuild_mip(st);
    if (fit) canvas_recalc_fit(hwnd, st);
    InvalidateRect(hwnd, NULL, FALSE);
}

void xui_canvas_set_animation(HWND hwnd, XAnimFrame *frames, int count) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st || !frames || count <= 1) return;
    KillTimer(hwnd, ANIM_TIMER_ID);
    ximg_free_animation(st->anim_frames, st->anim_count);
    st->anim_frames = frames;
    st->anim_count = count;
    st->anim_idx = 0;
    SetTimer(hwnd, ANIM_TIMER_ID, (UINT)frames[0].delay_ms, NULL);
}

void xui_canvas_fit(HWND hwnd) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    canvas_recalc_fit(hwnd, st);
    InvalidateRect(hwnd, NULL, FALSE);
    canvas_notify_sync(hwnd, st);
}

void xui_canvas_actual_size(HWND hwnd) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    st->zoom = 1.0; st->offset_x = 0; st->offset_y = 0; st->fit_mode = false;
    InvalidateRect(hwnd, NULL, FALSE);
    canvas_notify_sync(hwnd, st);
}

void xui_canvas_toggle_fit_actual(HWND hwnd) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    if (st->fit_mode || fabs(st->zoom - 1.0) > 0.05) xui_canvas_actual_size(hwnd);
    else xui_canvas_fit(hwnd);
}

void xui_canvas_zoom_step(HWND hwnd, double factor) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    st->zoom *= factor;
    if (st->zoom < 0.05) st->zoom = 0.05;
    if (st->zoom > 16.0) st->zoom = 16.0;
    st->fit_mode = false;
    InvalidateRect(hwnd, NULL, FALSE);
    canvas_notify_sync(hwnd, st);
}

void xui_canvas_set_tool(HWND hwnd, XCanvasTool tool) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (st) st->tool = tool;
}

void xui_canvas_sync_view(HWND hwnd, double zoom, double ox, double oy) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    st->suppress_sync = true;
    st->zoom = zoom; st->offset_x = ox; st->offset_y = oy; st->fit_mode = false;
    InvalidateRect(hwnd, NULL, FALSE);
    st->suppress_sync = false;
}

void xui_canvas_get_view(HWND hwnd, double *zoom, double *ox, double *oy) {
    CanvasState *st = (CanvasState *)GetWindowLongPtrW(hwnd, GWLP_USERDATA);
    if (!st) return;
    if (zoom) *zoom = st->zoom;
    if (ox) *ox = st->offset_x;
    if (oy) *oy = st->offset_y;
}

bool xui_browse_folder(HWND owner, const wchar_t *title, wchar_t *out_path) {
    BROWSEINFOW bi;
    memset(&bi, 0, sizeof(bi));
    bi.hwndOwner = owner;
    bi.lpszTitle = title;
    bi.ulFlags = BIF_RETURNONLYFSDIRS | BIF_NEWDIALOGSTYLE;
    PIDLIST_ABSOLUTE pidl = SHBrowseForFolderW(&bi);
    if (!pidl) return false;
    bool ok = SHGetPathFromIDListW(pidl, out_path) != FALSE;
    CoTaskMemFree(pidl);
    return ok;
}

HMENU xui_build_image_context_menu(bool is_fullscreen, bool has_path,
                                   bool can_undo, bool can_redo,
                                   bool is_tagged, int rating) {
    HMENU pop = CreatePopupMenu();
    if (!pop) return NULL;

    UINT f_path = has_path ? MF_STRING : (MF_STRING | MF_GRAYED);
    UINT f_undo = can_undo ? MF_STRING : (MF_STRING | MF_GRAYED);
    UINT f_redo = can_redo ? MF_STRING : (MF_STRING | MF_GRAYED);

    AppendMenuW(pop, MF_STRING, IDM_VIEW_FULLSCREEN,
                is_fullscreen ? L"Switch to Browser\tEnter" : L"Open in Full Screen\tEnter");
    AppendMenuW(pop, MF_SEPARATOR, 0, NULL);

    /* FastStone-style top-level Clipboard & Save actions */
    AppendMenuW(pop, MF_STRING, IDM_EDIT_COPY_IMAGE, L"Copy Image\tCtrl+C");
    AppendMenuW(pop, f_path,    IDM_EDIT_COPY_FILE,  L"Copy File\tCtrl+Shift+C");
    AppendMenuW(pop, f_path,    IDM_EDIT_COPY_PATH,  L"Copy File Path");
    AppendMenuW(pop, MF_SEPARATOR, 0, NULL);

    AppendMenuW(pop, f_path,    IDM_FILE_SAVE,       L"Save\tCtrl+S");
    AppendMenuW(pop, MF_STRING, IDM_FILE_SAVE_AS,    L"Save As...\tCtrl+Shift+S");

    /* File submenu */
    HMENU m_file = CreatePopupMenu();
    AppendMenuW(m_file, f_path, IDM_FILE_COPY_TO,  L"Copy to Folder...\tC");
    AppendMenuW(m_file, f_path, IDM_FILE_MOVE_TO,  L"Move to Folder...\tM");
    AppendMenuW(m_file, f_path, IDM_FILE_RENAME,   L"Rename...\tF2");
    AppendMenuW(m_file, f_path, IDM_FILE_DELETE,   L"Delete\tDel");
    AppendMenuW(m_file, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_file, f_path, IDM_FILE_PRINT,    L"Print...\tCtrl+P");
    AppendMenuW(m_file, f_path, IDM_FILE_EMAIL,    L"Email...");
    AppendMenuW(m_file, f_path, IDM_FILE_EXPLORER, L"Open in Explorer\tW");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_file, L"File");
    AppendMenuW(pop, MF_SEPARATOR, 0, NULL);

    /* Edit submenu */
    HMENU m_edit = CreatePopupMenu();
    AppendMenuW(m_edit, f_undo,    IDM_EDIT_UNDO,       L"Undo\tCtrl+Z");
    AppendMenuW(m_edit, f_redo,    IDM_EDIT_REDO,       L"Redo\tCtrl+Y");
    AppendMenuW(m_edit, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_ROT_LEFT,   L"Rotate Left 90\tL");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_ROT_RIGHT,  L"Rotate Right 90\tR");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_ROT_180,    L"Rotate 180");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_FLIP_H,     L"Flip Horizontal\tH");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_FLIP_V,     L"Flip Vertical\tV");
    AppendMenuW(m_edit, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_RESIZE,     L"Resize / Resample...\tCtrl+R");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_CROP,       L"Crop Board...\tX");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_DRAW,       L"Draw Board...\tCtrl+D");
    AppendMenuW(m_edit, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_CLONE,      L"Clone Stamp Tool");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_HEAL,       L"Healing Brush Tool");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_REDEYE,     L"Red-Eye Removal");
    AppendMenuW(m_edit, MF_STRING, IDM_EDIT_POINTER,    L"Pointer / Magnifier");
    AppendMenuW(m_edit, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_edit, f_path,    IDM_EDIT_EXT_EDITOR, L"Edit with External Program\tE");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_edit, L"Edit");

    /* Colors submenu */
    HMENU m_col = CreatePopupMenu();
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_LIGHTING,      L"Adjust Lighting...");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_ADJUST,        L"Adjust Colors...");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_LEVELS,        L"Adjust Levels...");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_CURVES,        L"Adjust Curves...");
    AppendMenuW(m_col, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_GRAYSCALE,     L"Grayscale");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_SEPIA,         L"Sepia");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_NEGATIVE,      L"Negative");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_AUTO_COLOR,    L"Auto Color Level");
    AppendMenuW(m_col, MF_STRING, IDM_COLOR_AUTO_CONTRAST, L"Auto Contrast");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_col, L"Colors");

    /* Effects submenu */
    HMENU m_fx = CreatePopupMenu();
    AppendMenuW(m_fx, MF_STRING, IDM_FX_SHARPEN_BLUR, L"Sharpen / Blur...");
    AppendMenuW(m_fx, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_fx, MF_STRING, IDM_FX_DROPSHADOW,   L"Drop Shadow...");
    AppendMenuW(m_fx, MF_STRING, IDM_FX_FRAMING,      L"Framing / Mat Border...");
    AppendMenuW(m_fx, MF_STRING, IDM_FX_BUMPMAP,      L"Bump Map (Relief)...");
    AppendMenuW(m_fx, MF_STRING, IDM_FX_SKETCH,       L"Pencil Sketch...");
    AppendMenuW(m_fx, MF_STRING, IDM_FX_OILPAINT,     L"Oil Painting...");
    AppendMenuW(m_fx, MF_STRING, IDM_FX_LENS,         L"Lens / Spherize...");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_fx, L"Effects");

    AppendMenuW(pop, MF_SEPARATOR, 0, NULL);

    /* View submenu */
    HMENU m_view = CreatePopupMenu();
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_ACTUAL_SIZE, L"Actual Size (100%)");
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_BEST_FIT,    L"Best Fit");
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_ZOOM_IN,     L"Zoom In\t+");
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_ZOOM_OUT,    L"Zoom Out\t-");
    AppendMenuW(m_view, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_PREV_IMAGE,  L"Previous Image\tLeft");
    AppendMenuW(m_view, MF_STRING, IDM_VIEW_NEXT_IMAGE,  L"Next Image\tRight");
    AppendMenuW(m_view, MF_SEPARATOR, 0, NULL);
    AppendMenuW(m_view, MF_STRING, IDM_TOOLS_SLIDESHOW,  L"Slideshow...\tS");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_view, L"View");

    /* Wallpaper submenu */
    HMENU m_wall = CreatePopupMenu();
    AppendMenuW(m_wall, f_path, IDM_CREATE_WALL_FILL,   L"Fill");
    AppendMenuW(m_wall, f_path, IDM_CREATE_WALL_FIT,    L"Fit");
    AppendMenuW(m_wall, f_path, IDM_CREATE_WALL_CENTER, L"Center");
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_wall, L"Wallpaper");

    /* Tag & Rating */
    UINT f_tag = f_path | (is_tagged ? MF_CHECKED : MF_UNCHECKED);
    AppendMenuW(pop, f_tag, IDM_VIEW_TAG_TOGGLE, L"Tag / Untag\t\\");

    HMENU m_rate = CreatePopupMenu();
    for (int r = 0; r <= 5; r++) {
        wchar_t lbl[32];
        if (r == 0) wcscpy_s(lbl, 32, L"Clear (0)");
        else _snwprintf_s(lbl, 32, _TRUNCATE, L"%d %s", r, r == 1 ? L"Star" : L"Stars");
        UINT fr = f_path | (rating == r ? MF_CHECKED : MF_UNCHECKED);
        AppendMenuW(m_rate, fr, IDM_VIEW_RATE_0 + r, lbl);
    }
    AppendMenuW(pop, MF_POPUP, (UINT_PTR)m_rate, L"Rating");

    AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
    AppendMenuW(pop, f_path, IDM_EDIT_EXIF, L"File Properties / EXIF...\tD");

    if (is_fullscreen) {
        AppendMenuW(pop, MF_SEPARATOR, 0, NULL);
        AppendMenuW(pop, MF_STRING, IDM_FILE_EXIT, L"Exit xImage\tEsc");
    }

    return pop;
}
