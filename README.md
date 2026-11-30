# xImage (Pure C17 Native Win32)

A blazing-fast, zero-dependency, **100% pure C17** Windows image browser, full-screen viewer, editor, batch converter, and slideshow studio inspired by **FastStone Image Viewer**.

- **Zero external runtimes** — compiles directly to a standalone native Win64 `xImage.exe` using only standard Windows C APIs (Win32, WIC, DWM, WinHTTP, WIA, WinMM, GDI).
- **Light, Dark, and Follow System themes** — follows Windows system theme by default (`AppsUseLightTheme` + live `WM_SETTINGCHANGE` + native Windows 10/11 DWM dark title bars).
- **GitHub Releases Auto-Update** — checks `bommerts/xImage` via pure C `WinHTTP` when auto-update is enabled, downloads the latest `.zip`/`.exe` release asset, and seamlessly replaces & restarts `xImage.exe`.

## Feature Highlights

- **Explorer-Like 3-Pane Browser**: Folder tree ("Set Root Here", Favorites), interactive preview canvas, live RGB + Luminance histogram with exact 24-bit unique color counter, and high-speed custom thumbnail grid with tagging (`\`), 1–5 star ratings (`0`–`5`), drag-and-drop custom ordering, filter & sort bar, portable USB mode (`portable.txt`), dual-monitor live preview, and dual instances.
- **Broad Format Support**: WIC native decoding for BMP, JPEG, PNG, animated GIF, multi-page TIFF, ICO, CUR, WEBP, HEIC/HEIF, AVIF, WDP/JXR, DDS, and Camera RAW (CR2, CR3, NEF, ARW, DNG, ORF, RW2, RAF, PEF, SRW, CRW), plus built-in pure C decoders/encoders for TGA, PCX, and multi-page PDF.
- **True Full-Screen Viewer with 4 Edge Fly-Out Panels**: Top image strip, Left quick editing/effects panel, Right EXIF + histogram + lossless JPEG comment editor, Bottom navigation/zoom/tag/slideshow/quit bar.
- **Viewer Interactions**: Single-click Best Fit ↔ Actual Size (100%), customizable one-click Magnifier loupe (square/circle), configurable mouse wheel, and native Win32 touch gestures (`WM_GESTURE` pinch/pan/swipe).
- **Complete Pure C Image Editor**: Multi-level Undo/Redo, **all 11 resampling algorithms** (Lanczos3, Lanczos2, Mitchell, Catmull-Rom, Bicubic, B-Spline, Bilinear, Hermite, Bell, Box, Nearest Neighbor), Crop Board with aspect/paper ratios, Rotate/Flip, Lighting, Colors (RGB/HSL/Brightness/Contrast/Gamma), Levels, 5-point Curves, Sharpen/Blur, Grayscale/Sepia/Negative/Auto Color/Auto Contrast, 6 Special Effects (Drop Shadow, Framing, Bump Map, Pencil Sketch, Oil Painting, Lens/Spherize), Clone Stamp, Healing Brush, Red-Eye Removal, Draw Board (Arrow, Line, Rect, Oval, Highlight, Text, Callout, Freehand), and side-by-side Save As quality & file-size comparison.
- **Compare, Slideshow, Batch & Hardware Tools**: Side-by-side comparison of up to 4 images with synchronized zoom/pan, Musical Slideshow with **156 transition effects** and MP3/WMA/WAV music playback (MCI), Batch Convert & Batch Rename, Contact Sheet Builder (PNG/JPG/PDF), Artistic Photo Montage ("Wallpaper Anywhere" + Desktop Wallpaper setter), Email exporter, Page-Layout Print, WIA Scanner batch acquisition, Versatile Screen Capture (Full Screen, All Monitors, Active Window, Rectangular, Freehand Polygon), and External Editors (`E`).

## Download & Install (v1.0)

Grab the latest release from [GitHub Releases](https://github.com/bommerts/xImage/releases):

- **`xImage-Setup-1.0.exe`** — Native Pure C Windows Installer (creates Start Menu & Desktop shortcuts, registers in Windows Installed Apps with built-in uninstaller; supports `/S` silent install).
- **`xImage-1.0-win-x64.zip`** — Standalone executable archive.
- **`xImage-1.0-portable-win-x64.zip`** — Portable USB edition (pre-configured with `portable.txt`).

## Building from Source (Pure C17)

```bat
build.bat
```

Or with CMake:

```powershell
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
.\build\Release\ximage_tests.exe
.\build\Release\xImage.exe
```
