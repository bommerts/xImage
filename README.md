<p align="center">
  <img src="assets/ximage-logo.png" alt="xImage logo" width="128" height="128" />
</p>

# xImage

A lightning-fast desktop image browser, full-screen viewer, editor, batch converter, and slideshow studio inspired by **FastStone Image Viewer**, with native **Windows**, **macOS**, and **Debian / Ubuntu Linux** installers.

![xImage 3-pane browser showing folder tree, image preview, live RGB histogram, and thumbnail grid in dark mode](docs/screenshot.png)

- **Written in C for Speed**: compiled directly to native machine code (`xImage.exe` on Windows using Win32, WIC, DWM, WinHTTP, WIA, WinMM, and GDI; `xImage.app` on macOS using Cocoa, CoreGraphics, ImageIO, and libcurl; `ximage` on Linux using GTK3, Cairo, GdkPixbuf, and libcurl) for instant startup, low memory usage, and fast image browsing and editing with zero heavy runtime overhead.
- **Light, Dark, and Follow System Themes**: follows your system theme by default (`AppsUseLightTheme` + live `WM_SETTINGCHANGE` + DWM dark chrome on Windows; native `NSAppearance` on macOS; GNOME/GTK dark theme preference on Linux).
- **Remembers Window Size & Position**: automatically restores window dimensions, position, and maximized state across launches.
- **GitHub Releases Auto-Update**: checks `bommerts/xImage` when auto-update is enabled and downloads/notifies on new releases.

## Feature Highlights

- **Explorer-Like 3-Pane Browser**: Folder tree ("Set Root Here", Favorites), interactive preview canvas, live RGB + Luminance histogram with exact 24-bit unique color counter, and high-speed custom thumbnail grid with tagging (`\`), 1–5 star ratings (`0`–`5`), drag-and-drop custom ordering, filter & sort bar, portable USB mode (`portable.txt`), dual-monitor live preview, and dual instances.
- **Image formats** vary by platform and installed codecs. Windows can export JPEG, PNG, BMP, TIFF, GIF, TGA and PDF. For read-only formats and multi-frame images, save edits as a separate copy.
- **Windows tags, ratings and custom order** are imported once from `xImage_meta.db` into `xImage_meta.sqlite` in the same data folder. The old file remains available for recovery. The database frees empty pages on commit and has a 512 MiB limit.
- **True Full-Screen Viewer with 4 Edge Fly-Out Panels**: Top image strip, Left quick editing/effects panel, Right EXIF + histogram + lossless JPEG comment editor, Bottom navigation/zoom/tag/slideshow/quit bar.
- **Viewer Interactions**: Single-click Best Fit ↔ Actual Size (100%), customizable one-click Magnifier loupe (square/circle), configurable mouse wheel, and touch gestures (`WM_GESTURE` pinch/pan/swipe).
- **Complete Image Editor**: Multi-level Undo/Redo, **all 11 resampling algorithms** (Lanczos3, Lanczos2, Mitchell, Catmull-Rom, Bicubic, B-Spline, Bilinear, Hermite, Bell, Box, Nearest Neighbor), Crop Board with aspect/paper ratios, Rotate/Flip, Lighting, Colors (RGB/HSL/Brightness/Contrast/Gamma), Levels, 5-point Curves, Sharpen/Blur, Grayscale/Sepia/Negative/Auto Color/Auto Contrast, 6 Special Effects (Drop Shadow, Framing, Bump Map, Pencil Sketch, Oil Painting, Lens/Spherize), Clone Stamp, Healing Brush, Red-Eye Removal, Draw Board (Arrow, Line, Rect, Oval, Highlight, Text, Callout, Freehand), and side-by-side Save As quality & file-size comparison.
- **Compare, Slideshow, Batch & Hardware Tools**: Side-by-side comparison of up to 4 images with synchronized zoom/pan, Musical Slideshow with **156 transition effects** and MP3/WMA/WAV music playback, Batch Convert & Batch Rename, Contact Sheet Builder (PNG/JPG/PDF), Artistic Photo Montage ("Wallpaper Anywhere" + Desktop Wallpaper setter), Email exporter, Page-Layout Print, WIA Scanner batch acquisition, Versatile Screen Capture (Full Screen, All Monitors, Active Window, Rectangular, Freehand Polygon), and External Editors (`E`).

## Download & Install (v1.5.0)

Grab the latest release from [GitHub Releases](https://github.com/bommerts/xImage/releases):

### Windows (x64 & ARM64)
- **`xImage-Setup-1.5.0.exe`** / **`xImage-Setup-1.5.0-arm64.exe`**: Native Windows Installer (creates Start Menu & Desktop shortcuts, registers image file associations for Explorer "Open with" & Windows Default Apps, registers in Windows Installed Apps with built-in uninstaller; supports `/S` silent install).
- **`xImage-1.5.0-win-x64.zip`** / **`xImage-ARM64-1.5.0-win.zip`**: Standalone executable archives.
- **`xImage-Portable-1.5.0-win-x64.zip`**: Portable USB edition (pre-configured with `portable.txt`).
- **`bommerts.xImage.winget.yaml`**: WinGet manifest (supports x64 and ARM64): `winget install --manifest bommerts.xImage.winget.yaml`.

### macOS (Apple Silicon & Intel)
- **`xImage-1.5.0-macos-universal.dmg`**: Universal 2 macOS disk image (`arm64` + `x86_64`). Open the `.dmg` and drag `xImage.app` into `Applications`.
- **`ximage.rb`**: Homebrew Cask manifest: `brew install --cask ./ximage.rb`.

### Linux (Debian/Ubuntu, Fedora/RHEL/openSUSE, Universal AppImage)
- **Debian / Ubuntu x64 & ARM64 (`ximage_1.5.0_amd64.deb`, `ximage_1.5.0_arm64.deb`)**:
```bash
sudo apt install ./ximage_1.5.0_amd64.deb
```
- **Fedora / RHEL / openSUSE (`ximage-1.5.0-1.x86_64.rpm`)**:
```bash
sudo dnf install ./ximage-1.5.0-1.x86_64.rpm
```
- **Universal Linux (`xImage-1.5.0-x86_64.AppImage`)** (Arch, SteamOS, Mint, Fedora, Ubuntu, etc.):
```bash
chmod +x xImage-1.5.0-x86_64.AppImage
./xImage-1.5.0-x86_64.AppImage
```

## Building from Source

### Windows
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

### macOS
```bash
cmake -B build -DCMAKE_BUILD_TYPE=Release -DCMAKE_OSX_ARCHITECTURES="arm64;x86_64" -DCMAKE_OSX_DEPLOYMENT_TARGET=11.0
cmake --build build -j
./build/ximage_macos_tests
bash packaging/macos/build_dmg.sh 1.5.0 build/xImage dist
```

### Linux
```bash
sudo apt-get install -y build-essential cmake pkg-config libgtk-3-dev libcurl4-openssl-dev dpkg-dev
cmake -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
./build/ximage_linux_tests
bash packaging/debian/build_deb.sh 1.5.0 build/ximage amd64 dist
bash packaging/appimage/build_appimage.sh 1.5.0 build/ximage x86_64 dist
```
