<p align="center">
  <img src="assets/ximage-logo.png" alt="xImage logo" width="128" height="128" />
</p>

# xImage

A lightning-fast desktop image browser, full-screen viewer, editor, batch converter, and slideshow studio inspired by **FastStone Image Viewer**, with native **Windows**, **macOS**, and **Debian / Ubuntu Linux** installers.

![xImage 3-pane browser showing folder tree, image preview, live RGB histogram, and thumbnail grid in dark mode](docs/screenshot.png)

- **Native apps**. xImage 2.0 for Windows is written in Rust. It shares image data between the editor and preview and processes large edits on multiple CPU cores. The macOS and Linux editions remain on the C codebase.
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

## Download and install

### Windows 2.0.0

Download the [x64 installer](https://github.com/bommerts/xImage/releases/download/v2.0.0/xImage-Setup-2.0.0.exe) for Intel and AMD PCs or the [ARM64 installer](https://github.com/bommerts/xImage/releases/download/v2.0.0/xImage-Setup-2.0.0-arm64.exe) for Windows on Arm.

Version 2.0 uses the existing xImage installation, settings and photo catalog. The installer supports silent installation with `/S`. The [Windows release](https://github.com/bommerts/xImage/releases/tag/v2.0.0) also includes standalone ZIPs, an x64 portable ZIP, checksums and a WinGet manifest.

### macOS and Linux 1.5.0

Download the [macOS and Linux packages](https://github.com/bommerts/xImage/releases/tag/v1.5.0).

#### macOS (Apple Silicon & Intel)
- **`xImage-1.5.0-macos-universal.dmg`**: Universal 2 macOS disk image (`arm64` + `x86_64`). Open the `.dmg` and drag `xImage.app` into `Applications`.
- **`ximage.rb`**: Homebrew Cask manifest: `brew install --cask ./ximage.rb`.

#### Linux (Debian/Ubuntu, Fedora/RHEL/openSUSE, Universal AppImage)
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

Run `build.bat` for the official Rust x64 app, tests and installer. See the [Windows build instructions](xImageRust/README.md) for prerequisites. The app is written to `xImageRust\xImage.exe`.

The legacy C version remains available for comparison through CMake.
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
