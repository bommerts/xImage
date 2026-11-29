# xImage

A fast, full-featured Windows image browser, full-screen viewer, editor, batch converter, and slideshow studio inspired by **FastStone Image Viewer**.

## Features

- **Appearance & Theme System**
  - **Follow System (Default)** — automatically tracks Windows Light/Dark mode in real time via Windows Registry & `UserPreferenceChanged`, including native Windows 10/11 DWM dark title bars.
  - Explicit **Light Mode** and **Dark Mode** overrides via menu, toolbar button, or Settings (`F12`).
- **GitHub Auto-Update**
  - Checks GitHub Releases (`bommerts/xImage`) automatically when enabled in Settings (plus manual `Settings → Check for Updates`), downloads release ZIP/EXE assets, and stages an automatic replace-and-restart update.
  - Includes a GitHub Actions workflow (`.github/workflows/release.yml`) that builds, tests, and publishes `xImage-win-x64.zip` and `xImage-portable-win-x64.zip` on `v*` tags.
- **Explorer-Like Browser & Management**
  - Familiar 3-pane layout (Folder Tree, Interactive Preview + Histogram, Virtualized Thumbnail Grid).
  - SQLite-backed thumbnail caching, file tagging (`\`), 1–5 star ratings (`1`–`5`, `0` to clear), drag-and-drop custom ordering and copy/move to folders, favorites, and filter/sort bar.
- **Broad Format Support**
  - Standard & modern: BMP, JPEG, HEIC/HEIF (WIC), WEBP, GIF (animated), JXL, PNG, PCX, PDF (native PDFium multi-page), PSD, EPS, SVG, TIFF (multi-page), WMF/EMF, ICO, CUR, TGA, AVIF, JP2.
  - Camera RAW: CR2, CR3, CRW, NEF, NRW, PEF, RAF, RWL, MRW, ORF, SRW, X3F, ARW, SR2, SRF, RW2, DNG.
- **True Full-Screen Viewer with 4 Edge Fly-Out Panels**
  - Top: Thumbnail strip & folder switcher.
  - Left: Quick file, transform, color, effect, retouch, and external editor actions.
  - Right: EXIF metadata, live RGB/Luminance histogram with unique color counter, and lossless JPEG comment editor.
  - Bottom: Navigation, zoom, tag/rating, slideshow, delete, exit/terminate controls.
- **Magnifier, Touch, Mouse Wheel & Multi-Monitor**
  - Single-click toggle between Best Fit and Actual Size (100%).
  - Customizable one-click Magnifier loupe (square or circle, configurable size & zoom).
  - Configurable mouse wheel (Zoom / Next-Prev / Scroll), touch pinch/pan/swipe gestures, dual-monitor live preview, and dual/multi-instance support.
- **Powerful Image Editing & Retouching**
  - Multi-level Undo/Redo (`Ctrl+Z` / `Ctrl+Y`).
  - **11 Resampling Algorithms**: Lanczos3, Lanczos2, Mitchell, CatmullRom, Bicubic, Spline, Bilinear, Hermite, Bell, Box, NearestNeighbor.
  - Crop Board (aspect & paper ratios), Rotate/Flip, Sharpen/Blur, Lighting (Shadows/Highlights), Colors (RGB/HSL/Brightness/Contrast/Gamma), Levels, Curves.
  - Color Effects: Grayscale, Sepia, Negative, Auto Color, Auto Contrast.
  - Special Effects: Drop Shadow, Framing, Bump Map, Pencil Sketch, Oil Painting, Lens/Spherize.
  - Retouching: Clone Stamp, Healing Brush, natural Red-Eye Removal.
  - Draw Board: Text, Lines, Arrows, Highlights, Rectangles, Ovals, Callouts, Freehand.
- **Side-by-Side Comparison & Musical Slideshow**
  - Compare up to 4 images side-by-side (`P`) with synchronized zoom/pan, EXIF comparison, and quick rating/tagging/deleting.
  - Musical Slideshow (`S`) with **156 transition effects** and background music playlists (MP3, WMA, WAV, FLAC, M4A).
- **Batch Processing, Creative & Acquisition Tools**
  - Batch Convert & Batch Rename (`F3`) with resize, rotation, filters, watermarks, and live rename preview.
  - Side-by-side **Save As Quality Comparison** with real-time estimated output file size.
  - Contact Sheet Builder (PNG/JPG/PDF/TIFF), Artistic Photo Montage (**Wallpaper Anywhere** + Set Desktop Wallpaper), Efficient Email Attachment exporter, Full Page-Layout Printing (`Ctrl+P`), WIA Scanner acquisition (batch scan to PDF/TIFF/JPG/PNG), Versatile Screen Capture (Full Screen, All Monitors, Active Window, Rectangular, Freehand), External Editors (`E` / `Alt+1..9`), and Portable USB Mode (`portable.txt`).

## Building & Testing

```powershell
dotnet restore xImage.slnx
dotnet build xImage.slnx
dotnet test xImage.slnx
dotnet run --project src/xImage.App/xImage.App.csproj
```
