#include "ximage.h"
#include <math.h>
#include <string.h>

/* 156 distinct categorized slideshow transitions matching FastStone Image Viewer (150+) */
static const XSlideshowTransition g_transitions[] = {
    /* 1. Fades & Dissolves (10) */
    {  1, L"Crossfade",                  L"Fade", 0, 0, 1, false },
    {  2, L"Smooth Dissolve",            L"Fade", 0, 0, 2, false },
    {  3, L"Fade Through Black",         L"Fade", 0, 0, 3, false },
    {  4, L"Fade Through White",         L"Fade", 0, 0, 4, false },
    {  5, L"Fade Through Dark Gray",     L"Fade", 0, 0, 5, false },
    {  6, L"Soft Flash Fade",            L"Fade", 0, 0, 6, false },
    {  7, L"Fade & Zoom In",             L"Fade", 3, 0, 1, false },
    {  8, L"Fade & Zoom Out",            L"Fade", 3, 0, 1, true  },
    {  9, L"Fade & Pan Left",            L"Fade", 2, 180, 1, false },
    { 10, L"Fade & Pan Right",           L"Fade", 2, 0, 1, false },

    /* 2. Linear & Soft Wipes (24) */
    { 11, L"Hard Wipe Right",            L"Wipe", 1,   0, 1, false },
    { 12, L"Hard Wipe Down-Right",       L"Wipe", 1,  45, 1, false },
    { 13, L"Hard Wipe Down",             L"Wipe", 1,  90, 1, false },
    { 14, L"Hard Wipe Down-Left",        L"Wipe", 1, 135, 1, false },
    { 15, L"Hard Wipe Left",             L"Wipe", 1, 180, 1, false },
    { 16, L"Hard Wipe Up-Left",          L"Wipe", 1, 225, 1, false },
    { 17, L"Hard Wipe Up",               L"Wipe", 1, 270, 1, false },
    { 18, L"Hard Wipe Up-Right",         L"Wipe", 1, 315, 1, false },
    { 19, L"Soft Wipe Right",            L"Wipe", 1,   0, 2, false },
    { 20, L"Soft Wipe Down-Right",       L"Wipe", 1,  45, 2, false },
    { 21, L"Soft Wipe Down",             L"Wipe", 1,  90, 2, false },
    { 22, L"Soft Wipe Down-Left",        L"Wipe", 1, 135, 2, false },
    { 23, L"Soft Wipe Left",             L"Wipe", 1, 180, 2, false },
    { 24, L"Soft Wipe Up-Left",          L"Wipe", 1, 225, 2, false },
    { 25, L"Soft Wipe Up",               L"Wipe", 1, 270, 2, false },
    { 26, L"Soft Wipe Up-Right",         L"Wipe", 1, 315, 2, false },
    { 27, L"Double Band Wipe Right",     L"Wipe", 1,   0, 4, false },
    { 28, L"Double Band Wipe Down-Right",L"Wipe", 1,  45, 4, false },
    { 29, L"Double Band Wipe Down",      L"Wipe", 1,  90, 4, false },
    { 30, L"Double Band Wipe Down-Left", L"Wipe", 1, 135, 4, false },
    { 31, L"Double Band Wipe Left",      L"Wipe", 1, 180, 4, false },
    { 32, L"Double Band Wipe Up-Left",   L"Wipe", 1, 225, 4, false },
    { 33, L"Double Band Wipe Up",        L"Wipe", 1, 270, 4, false },
    { 34, L"Double Band Wipe Up-Right",  L"Wipe", 1, 315, 4, false },

    /* 3. Slide, Push, Cover & Uncover (32) */
    { 35, L"Slide In Right",             L"Slide",   2,   0, 1, false },
    { 36, L"Slide In Down-Right",        L"Slide",   2,  45, 1, false },
    { 37, L"Slide In Down",              L"Slide",   2,  90, 1, false },
    { 38, L"Slide In Down-Left",         L"Slide",   2, 135, 1, false },
    { 39, L"Slide In Left",              L"Slide",   2, 180, 1, false },
    { 40, L"Slide In Up-Left",           L"Slide",   2, 225, 1, false },
    { 41, L"Slide In Up",                L"Slide",   2, 270, 1, false },
    { 42, L"Slide In Up-Right",          L"Slide",   2, 315, 1, false },
    { 43, L"Push Right",                 L"Push",    2,   0, 2, false },
    { 44, L"Push Down-Right",            L"Push",    2,  45, 2, false },
    { 45, L"Push Down",                  L"Push",    2,  90, 2, false },
    { 46, L"Push Down-Left",             L"Push",    2, 135, 2, false },
    { 47, L"Push Left",                  L"Push",    2, 180, 2, false },
    { 48, L"Push Up-Left",               L"Push",    2, 225, 2, false },
    { 49, L"Push Up",                    L"Push",    2, 270, 2, false },
    { 50, L"Push Up-Right",              L"Push",    2, 315, 2, false },
    { 51, L"Cover Right",                L"Cover",   2,   0, 3, false },
    { 52, L"Cover Down-Right",           L"Cover",   2,  45, 3, false },
    { 53, L"Cover Down",                 L"Cover",   2,  90, 3, false },
    { 54, L"Cover Down-Left",            L"Cover",   2, 135, 3, false },
    { 55, L"Cover Left",                 L"Cover",   2, 180, 3, false },
    { 56, L"Cover Up-Left",              L"Cover",   2, 225, 3, false },
    { 57, L"Cover Up",                   L"Cover",   2, 270, 3, false },
    { 58, L"Cover Up-Right",             L"Cover",   2, 315, 3, false },
    { 59, L"Uncover Right",              L"Uncover", 2,   0, 4, true  },
    { 60, L"Uncover Down-Right",         L"Uncover", 2,  45, 4, true  },
    { 61, L"Uncover Down",               L"Uncover", 2,  90, 4, true  },
    { 62, L"Uncover Down-Left",          L"Uncover", 2, 135, 4, true  },
    { 63, L"Uncover Left",               L"Uncover", 2, 180, 4, true  },
    { 64, L"Uncover Up-Left",            L"Uncover", 2, 225, 4, true  },
    { 65, L"Uncover Up",                 L"Uncover", 2, 270, 4, true  },
    { 66, L"Uncover Up-Right",           L"Uncover", 2, 315, 4, true  },

    /* 4. Zoom & Scale (16) */
    { 67, L"Zoom In Center",             L"Zoom", 3,   0, 1, false },
    { 68, L"Zoom Out Center",            L"Zoom", 3,   0, 1, true  },
    { 69, L"Zoom In Top-Left",           L"Zoom", 3, 315, 2, false },
    { 70, L"Zoom In Top-Right",          L"Zoom", 3,  45, 2, false },
    { 71, L"Zoom In Bottom-Left",        L"Zoom", 3, 225, 2, false },
    { 72, L"Zoom In Bottom-Right",       L"Zoom", 3, 135, 2, false },
    { 73, L"Zoom Out Top-Left",          L"Zoom", 3, 315, 2, true  },
    { 74, L"Zoom Out Top-Right",         L"Zoom", 3,  45, 2, true  },
    { 75, L"Zoom Out Bottom-Left",       L"Zoom", 3, 225, 2, true  },
    { 76, L"Zoom Out Bottom-Right",      L"Zoom", 3, 135, 2, true  },
    { 77, L"Horizontal Stretch In",      L"Zoom", 3,   0, 3, false },
    { 78, L"Vertical Stretch In",        L"Zoom", 3,  90, 3, false },
    { 79, L"Horizontal Squeeze Out",     L"Zoom", 3,   0, 3, true  },
    { 80, L"Vertical Squeeze Out",       L"Zoom", 3,  90, 3, true  },
    { 81, L"Elastic Pop In",             L"Zoom", 3,   0, 4, false },
    { 82, L"Ken Burns Cross-Zoom",       L"Zoom", 3,   0, 5, false },

    /* 5. Blinds & Venetians (16) */
    { 83, L"Horizontal Blinds (4)",      L"Blinds", 4,  90,  4, false },
    { 84, L"Horizontal Blinds (6)",      L"Blinds", 4,  90,  6, false },
    { 85, L"Horizontal Blinds (8)",      L"Blinds", 4,  90,  8, false },
    { 86, L"Horizontal Blinds (12)",     L"Blinds", 4,  90, 12, false },
    { 87, L"Vertical Blinds (4)",        L"Blinds", 4,   0,  4, false },
    { 88, L"Vertical Blinds (6)",        L"Blinds", 4,   0,  6, false },
    { 89, L"Vertical Blinds (8)",        L"Blinds", 4,   0,  8, false },
    { 90, L"Vertical Blinds (12)",       L"Blinds", 4,   0, 12, false },
    { 91, L"Rev Horizontal Blinds (4)",  L"Blinds", 4, 270,  4, true  },
    { 92, L"Rev Horizontal Blinds (6)",  L"Blinds", 4, 270,  6, true  },
    { 93, L"Rev Horizontal Blinds (8)",  L"Blinds", 4, 270,  8, true  },
    { 94, L"Rev Horizontal Blinds (12)", L"Blinds", 4, 270, 12, true  },
    { 95, L"Rev Vertical Blinds (4)",    L"Blinds", 4, 180,  4, true  },
    { 96, L"Rev Vertical Blinds (6)",    L"Blinds", 4, 180,  6, true  },
    { 97, L"Rev Vertical Blinds (8)",    L"Blinds", 4, 180,  8, true  },
    { 98, L"Rev Vertical Blinds (12)",   L"Blinds", 4, 180, 12, true  },

    /* 6. Iris & Geometric Shapes (20) */
    {  99, L"Circle Iris Open",          L"Iris", 5, 0,  1, false },
    { 100, L"Ellipse Iris Open",         L"Iris", 5, 0,  2, false },
    { 101, L"Box Iris Open",             L"Iris", 5, 0,  3, false },
    { 102, L"Diamond Iris Open",         L"Iris", 5, 0,  4, false },
    { 103, L"Cross Iris Open",           L"Iris", 5, 0,  5, false },
    { 104, L"Star Iris Open",            L"Iris", 5, 0,  6, false },
    { 105, L"Rounded Box Open",          L"Iris", 5, 0,  7, false },
    { 106, L"Octagon Iris Open",         L"Iris", 5, 0,  8, false },
    { 107, L"Triangle Up Open",          L"Iris", 5, 0,  9, false },
    { 108, L"Triangle Down Open",        L"Iris", 5, 0, 10, false },
    { 109, L"Circle Iris Close",         L"Iris", 5, 0,  1, true  },
    { 110, L"Ellipse Iris Close",        L"Iris", 5, 0,  2, true  },
    { 111, L"Box Iris Close",            L"Iris", 5, 0,  3, true  },
    { 112, L"Diamond Iris Close",        L"Iris", 5, 0,  4, true  },
    { 113, L"Cross Iris Close",          L"Iris", 5, 0,  5, true  },
    { 114, L"Star Iris Close",           L"Iris", 5, 0,  6, true  },
    { 115, L"Rounded Box Close",         L"Iris", 5, 0,  7, true  },
    { 116, L"Octagon Iris Close",        L"Iris", 5, 0,  8, true  },
    { 117, L"Triangle Up Close",         L"Iris", 5, 0,  9, true  },
    { 118, L"Triangle Down Close",       L"Iris", 5, 0, 10, true  },

    /* 7. Split, Barn Doors & Curtains (16) */
    { 119, L"Horizontal Split Out",      L"Split", 6,  90, 2, false },
    { 120, L"Horizontal Split In",       L"Split", 6,  90, 2, true  },
    { 121, L"Vertical Split Out",        L"Split", 6,   0, 2, false },
    { 122, L"Vertical Split In",         L"Split", 6,   0, 2, true  },
    { 123, L"Barn Doors Open Horiz",     L"Split", 6,   0, 3, false },
    { 124, L"Barn Doors Close Horiz",    L"Split", 6,   0, 3, true  },
    { 125, L"Barn Doors Open Vert",      L"Split", 6,  90, 3, false },
    { 126, L"Barn Doors Close Vert",     L"Split", 6,  90, 3, true  },
    { 127, L"Curtain Open Left-Right",   L"Split", 6,   0, 4, false },
    { 128, L"Curtain Close Left-Right",  L"Split", 6,   0, 4, true  },
    { 129, L"Curtain Open Top-Bottom",   L"Split", 6,  90, 4, false },
    { 130, L"Curtain Close Top-Bottom",  L"Split", 6,  90, 4, true  },
    { 131, L"Quad Split Open",           L"Split", 6,  45, 4, false },
    { 132, L"Quad Split Close",          L"Split", 6,  45, 4, true  },
    { 133, L"Diagonal Split NE-SW",      L"Split", 6,  45, 2, false },
    { 134, L"Diagonal Split NW-SE",      L"Split", 6, 135, 2, false },

    /* 8. Checkerboard, Tiles & Bars (10) */
    { 135, L"Checkerboard 4x4",          L"Mosaic", 7,  0,  4, false },
    { 136, L"Checkerboard 6x6",          L"Mosaic", 7,  0,  6, false },
    { 137, L"Checkerboard 8x8",          L"Mosaic", 7,  0,  8, false },
    { 138, L"Checkerboard 12x12",        L"Mosaic", 7,  0, 12, false },
    { 139, L"Diagonal Tiles 4x4",        L"Mosaic", 7, 45,  4, false },
    { 140, L"Diagonal Tiles 8x8",        L"Mosaic", 7, 45,  8, false },
    { 141, L"Horizontal Comb 6",         L"Mosaic", 7,  0,  6, true  },
    { 142, L"Vertical Comb 6",           L"Mosaic", 7, 90,  6, true  },
    { 143, L"Random Horizontal Bars",    L"Mosaic", 7,  0, 16, false },
    { 144, L"Random Vertical Bars",      L"Mosaic", 7, 90, 16, false },

    /* 9. Clock, Radial & Rotate/Spin (12) */
    { 145, L"Clock Sweep CW",            L"Radial", 8,   0, 1, false },
    { 146, L"Clock Sweep CCW",           L"Radial", 8,   0, 1, true  },
    { 147, L"Double Wedge Sweep",        L"Radial", 8,   0, 2, false },
    { 148, L"Quad Wheel Sweep",          L"Radial", 8,   0, 4, false },
    { 149, L"Eight-Spoke Wheel",         L"Radial", 8,   0, 8, false },
    { 150, L"Fan Open Top",              L"Radial", 8, 270, 2, false },
    { 151, L"Spin In CW 90",             L"Rotate", 9,  90, 1, false },
    { 152, L"Spin In CCW 90",            L"Rotate", 9, -90, 1, false },
    { 153, L"Spin In 180",               L"Rotate", 9, 180, 1, false },
    { 154, L"Spin In 360",               L"Rotate", 9, 360, 1, false },
    { 155, L"Flip Horizontal",           L"Rotate", 9,   0, 2, false },
    { 156, L"Flip Vertical",             L"Rotate", 9,  90, 2, false }
};

int xslide_get_transition_count(void) {
    return (int)(sizeof(g_transitions) / sizeof(g_transitions[0]));
}

const XSlideshowTransition *xslide_get_transition(int index) {
    int cnt = xslide_get_transition_count();
    if (index < 0 || index >= cnt) index = 0;
    return &g_transitions[index];
}

/* Frames are already fitted to the display, including the letterbox bars. */
static uint32_t slide_mix(uint32_t a, uint32_t b, double t) {
    if (t <= 0) return a;
    if (t >= 1) return b;
    unsigned k = (unsigned)(t * 256), j = 256 - k;
    unsigned rb = ((a & 0xff00ff) * j + (b & 0xff00ff) * k) >> 8;
    unsigned g = ((a & 0xff00) * j + (b & 0xff00) * k) >> 8;
    return (rb & 0xff00ff) | (g & 0xff00) | 0xff000000u;
}

static uint32_t slide_sample(const uint32_t *frame, int w, int h, double x, double y, uint32_t outside) {
    if (x < 0 || x >= 1 || y < 0 || y >= 1) return outside;
    return frame[(size_t)(y * h) * w + (int)(x * w)];
}

static double slide_noise(uint32_t seed) {
    /* Stable for each pixel or bar throughout a transition. */
    seed = (seed ^ (seed >> 16)) * 0x7feb352du;
    seed = (seed ^ (seed >> 15)) * 0x846ca68bu;
    return (seed ^ (seed >> 16)) / 4294967296.0;
}

static double iris_distance(int shape, double u, double v, double aspect) {
    double x = fabs(u), y = fabs(v), hi = x > y ? x : y, lo = x < y ? x : y;
    switch (shape) {
    case 1: return sqrt((x*x*aspect*aspect + y*y) / (aspect*aspect + 1));
    case 2: return sqrt((x*x + y*y) * 0.5);
    case 3: return hi;
    case 4: return (x + y) * 0.5;
    case 5: return lo;
    case 6: return (hi + 1.7 * lo) / 2.7;
    case 7: return sqrt(sqrt((x*x*x*x + y*y*y*y) * 0.5));
    case 8: return (hi + 0.414214 * lo) / 1.414214;
    case 9: case 10: {
        double z = shape == 9 ? v : -v;
        return z > 2*x - z ? z / 3 : (2*x - z) / 3;
    }
    default: return hi;
    }
}

void xslide_render(const XSlideshowTransition *tr, const uint32_t *a, const uint32_t *b,
                   uint32_t *dst, int w, int h, double t) {
    if (!tr || !a || !b || !dst || w <= 0 || h <= 0) return;
    if (t <= 0 || t >= 1) {
        memcpy(dst, t <= 0 ? a : b, (size_t)w * h * sizeof(*dst));
        return;
    }
    const double tau = 6.283185307179586, aspect = (double)w / h;
    const int id = tr->id, n = tr->segments;
    const bool rev = tr->reverse;
    const double angle = tr->angle_deg * tau / 360 * (tr->kind == 9 ? 1 - t : 1);
    const double cs = cos(angle), sn = sin(angle), dx = round(cs), dy = round(sn);
    const double scale = id == 81 ? 1 - (1-t)*(1-t)*cos(tau*t) : (rev ? 1-t : t);
    const double flip = fabs(cos(tau * t / 2));
    for (int j = 0; j < h; j++) {
        double y = (j + 0.5) / h, v = 2*y - 1;
        for (int i = 0; i < w; i++) {
            double x = (i + 0.5) / w, u = 2*x - 1;
            size_t k = (size_t)j * w + i;
            uint32_t old = a[k], next = b[k];
            double d = x;
            if (id <= 10 || id == 82) {
                if (id == 2) {
                    dst[k] = slide_mix(old, next, 6*t - 5*slide_noise((uint32_t)k));
                    continue;
                }
                if (id >= 3 && id <= 5) {
                    uint32_t color = id == 3 ? 0 : id == 4 ? 0xffffff : 0x404040;
                    dst[k] = t < 0.5 ? slide_mix(old, color, 2*t) : slide_mix(color, next, 2*t-1);
                    continue;
                }
                if (id == 7 || id == 8 || id == 82) {
                    double z = id == 7 ? 0.7 + 0.3*t : 1.3 - 0.3*t;
                    next = slide_sample(b,w,h,0.5+u/(2*z),0.5+v/(2*z),0);
                    if (id == 82) old = slide_sample(a,w,h,0.5+u/(2+0.8*t),0.5+v/(2+0.8*t),0);
                } else if (id == 9 || id == 10) {
                    old = slide_sample(a,w,h,x-0.25*dx*t,y,0);
                    next = slide_sample(b,w,h,x+0.25*dx*(1-t),y,0);
                }
                dst[k] = slide_mix(old, next, t);
                if (id == 6) dst[k] = slide_mix(dst[k], 0xffffff, 3*t*(1-t));
                continue;
            }
            switch (tr->kind) {
            case 1:
                d = 0.5 + 0.5*(cs*u+sn*v)/(fabs(cs)+fabs(sn));
                if (n == 2) {
                    dst[k] = slide_mix(old, next, 7*t - 6*d);
                    continue;
                }
                if (n == 4) d = 2*d - floor(2*d);
                break;
            case 2:
                if (n == 4) dst[k] = slide_sample(a,w,h,x-dx*t,y-dy*t,next);
                else {
                    if (n == 1) old = slide_mix(old, 0, t);
                    if (n == 2) old = slide_sample(a,w,h,x-dx*t,y-dy*t,0);
                    dst[k] = slide_sample(b,w,h,x+dx*(1-t),y+dy*(1-t),old);
                }
                continue;
            case 3: {
                double cx = n == 2 ? (id-69)%2 : 0.5;
                double cy = n == 2 ? ((id-69)/2)%2 : 0.5;
                double sx = n == 3 && dy ? x : cx + (x-cx)/scale;
                double sy = n == 3 && dx ? y : cy + (y-cy)/scale;
                dst[k] = slide_sample(rev ? a : b,w,h,sx,sy,rev ? next : old);
                continue;
            }
            case 4:
                d = (dy ? y : x) * n;
                d -= floor(d);
                break;
            case 5:
                d = iris_distance(n, u, v, aspect);
                break;
            case 6:
                if (id >= 133) d = fabs(u + (id == 133 ? v : -v)) * 0.5;
                else if (id >= 131) {
                    double gap = (rev ? 1-t : t);
                    double sx = x + (u < 0 ? gap : -gap)*0.5;
                    double sy = y + (v < 0 ? gap : -gap)*0.5;
                    dst[k] = fabs(u) < gap || fabs(v) < gap ? (rev ? old : next) :
                        slide_sample(rev ? b : a,w,h,sx,sy,0);
                    continue;
                }
                else if (n == 2) d = fabs(dx ? u : v);
                else {
                    double z = dx ? u : v;
                    double gap = rev ? 1-t : t;
                    double q = (fabs(z) - gap) / (n == 4 ? 1-gap : 1);
                    double pos = 0.5 + (z < 0 ? -q : q)*0.5;
                    dst[k] = q < 0 ? (rev ? old : next) :
                        slide_sample(rev ? b : a,w,h,dx ? pos : x,dx ? y : pos,0);
                    continue;
                }
                break;
            case 7: {
                int col = (int)(x*n), row = (int)(y*n);
                if (id <= 138) d = (((row+col)&1) + x*n-col) * 0.5;
                else if (id <= 140) d = (row + col + (x*n-col + y*n-row)*0.5) / (2*n-1);
                else if (id <= 142) {
                    double pos = dx ? x : y;
                    d = ((dx ? row : col)&1) ? pos : 1-pos;
                } else d = slide_noise((uint32_t)(dx ? row : col));
                break;
            }
            case 8:
                d = atan2(u*aspect,-v) / tau;
                if (id == 150) d = fabs(d)*2;
                else { d *= n; d -= floor(d); }
                break;
            case 9:
                if (n == 1) {
                    double sx = (cs*u-sn*v/aspect)/(2*t);
                    double sy = (sn*u*aspect+cs*v)/(2*t);
                    dst[k] = slide_sample(b,w,h,0.5+sx,0.5+sy,old);
                } else if (flip < 0.0001) dst[k] = 0;
                else {
                    double sx = tr->angle_deg ? x : 0.5+u/(2*flip);
                    double sy = tr->angle_deg ? 0.5+v/(2*flip) : y;
                    dst[k] = slide_sample(t < 0.5 ? a : b,w,h,sx,sy,0);
                }
                continue;
            }
            dst[k] = (rev ? 1-d : d) < t ? next : old;
        }
    }
}
