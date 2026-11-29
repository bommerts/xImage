using System.Diagnostics;
using System.IO;
using System.IO.Compression;
using System.Runtime.InteropServices;
using ImageMagick;
using Microsoft.Win32;
using SkiaSharp;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class ContactSheetService
{
    private readonly ImageLoaderService _loader;

    public ContactSheetService(ImageLoaderService loader)
    {
        _loader = loader;
    }

    public List<MagickImage> GeneratePages(ContactSheetOptions options)
    {
        var pages = new List<MagickImage>();
        int perPage = Math.Max(1, options.Columns * options.Rows);
        int totalPages = Math.Max(1, (int)Math.Ceiling(options.ImagePaths.Count / (double)perPage));

        SKColor bgColor = SKColor.TryParse(options.BackgroundColorHex, out var bg) ? bg : SKColors.White;
        SKColor txtColor = SKColor.TryParse(options.TextColorHex, out var tc) ? tc : new SKColor(34, 34, 34);

        using var headerTypeface = SKTypeface.FromFamilyName("Segoe UI", SKFontStyle.Bold);
        using var bodyTypeface = SKTypeface.FromFamilyName("Segoe UI", SKFontStyle.Normal);
        using var headerFont = new SKFont(headerTypeface, Math.Max(24, options.PageWidthPx * 0.018f));
        using var captionFont = new SKFont(bodyTypeface, Math.Max(14, options.PageWidthPx * 0.0095f));
        using var textPaint = new SKPaint { Color = txtColor, IsAntialias = true };

        int headerArea = string.IsNullOrWhiteSpace(options.HeaderText) ? 0 : (int)(headerFont.Size * 2.2f);
        int footerArea = string.IsNullOrWhiteSpace(options.FooterText) ? 0 : (int)(captionFont.Size * 2.4f);

        int gridX = options.MarginPx;
        int gridY = options.MarginPx + headerArea;
        int gridW = Math.Max(100, options.PageWidthPx - options.MarginPx * 2);
        int gridH = Math.Max(100, options.PageHeightPx - options.MarginPx * 2 - headerArea - footerArea);

        float cellW = (gridW - options.SpacingPx * (options.Columns - 1)) / (float)options.Columns;
        float cellH = (gridH - options.SpacingPx * (options.Rows - 1)) / (float)options.Rows;
        float captionH = (options.ShowFilenames || options.ShowDimensions) ? captionFont.Size * 2.6f : 0;

        for (int p = 0; p < totalPages; p++)
        {
            using var surface = SKSurface.Create(new SKImageInfo(options.PageWidthPx, options.PageHeightPx));
            var canvas = surface.Canvas;
            canvas.Clear(bgColor);

            if (!string.IsNullOrWhiteSpace(options.HeaderText))
            {
                string hdr = totalPages > 1 ? $"{options.HeaderText}  (Page {p + 1}/{totalPages})" : options.HeaderText;
                canvas.DrawText(hdr, options.MarginPx, options.MarginPx + headerFont.Size, headerFont, textPaint);
            }

            int startIdx = p * perPage;
            int endIdx = Math.Min(options.ImagePaths.Count, startIdx + perPage);

            for (int idx = startIdx; idx < endIdx; idx++)
            {
                int slot = idx - startIdx;
                int col = slot % options.Columns;
                int row = slot / options.Columns;

                float cx = gridX + col * (cellW + options.SpacingPx);
                float cy = gridY + row * (cellH + options.SpacingPx);
                float imgBoxH = Math.Max(20, cellH - captionH);

                string path = options.ImagePaths[idx];
                try
                {
                    using var magick = _loader.LoadMagickImage(path);
                    int origW = (int)magick.Width;
                    int origH = (int)magick.Height;

                    float scale = Math.Min(cellW / Math.Max(1, origW), imgBoxH / Math.Max(1, origH));
                    float drawW = origW * scale;
                    float drawH = origH * scale;
                    float drawX = cx + (cellW - drawW) * 0.5f;
                    float drawY = cy + (imgBoxH - drawH) * 0.5f;

                    var dstRect = SKRect.Create(drawX, drawY, drawW, drawH);

                    if (options.DropShadow)
                    {
                        using var shadowPaint = new SKPaint
                        {
                            Color = new SKColor(0, 0, 0, 65),
                            ImageFilter = SKImageFilter.CreateBlur(6, 6)
                        };
                        canvas.DrawRect(SKRect.Create(drawX + 5, drawY + 6, drawW, drawH), shadowPaint);
                    }

                    using var skBmp = ImageLoaderService.MagickImageToSkBitmap(magick);
                    using var imgPaint = new SKPaint { IsAntialias = true };
                    canvas.DrawBitmap(skBmp, dstRect, imgPaint);

                    if (options.ShowFilenames || options.ShowDimensions)
                    {
                        float textY = cy + imgBoxH + captionFont.Size + 4;
                        if (options.ShowFilenames)
                        {
                            string name = Path.GetFileName(path);
                            if (name.Length > 28) name = name[..25] + "...";
                            canvas.DrawText(name, cx + 2, textY, captionFont, textPaint);
                            textY += captionFont.Size * 1.15f;
                        }
                        if (options.ShowDimensions)
                        {
                            canvas.DrawText($"{origW} × {origH}", cx + 2, textY, captionFont, textPaint);
                        }
                    }
                }
                catch
                {
                    // Skip unreadable file on contact sheet
                }
            }

            if (!string.IsNullOrWhiteSpace(options.FooterText))
            {
                canvas.DrawText(options.FooterText, options.MarginPx, options.PageHeightPx - options.MarginPx * 0.45f, captionFont, textPaint);
            }

            using var snap = surface.Snapshot();
            using var png = snap.Encode(SKEncodedImageFormat.Png, 100);
            pages.Add(new MagickImage(png.ToArray()));
        }

        return pages;
    }

    public void SaveContactSheet(ContactSheetOptions options, string outputPath)
    {
        var pages = GeneratePages(options);
        try
        {
            var ext = Path.GetExtension(outputPath).ToLowerInvariant();
            if (ext == ".pdf" || ext is ".tif" or ".tiff")
            {
                using var collection = new MagickImageCollection();
                foreach (var page in pages) collection.Add(page);
                collection.Write(outputPath);
            }
            else if (pages.Count == 1)
            {
                ImageLoaderService.SaveMagickImage(pages[0], outputPath, 92);
            }
            else
            {
                string dir = Path.GetDirectoryName(outputPath) ?? string.Empty;
                string stem = Path.GetFileNameWithoutExtension(outputPath);
                for (int i = 0; i < pages.Count; i++)
                {
                    string pagePath = Path.Combine(dir, $"{stem}_page{i + 1}{ext}");
                    ImageLoaderService.SaveMagickImage(pages[i], pagePath, 92);
                }
            }
        }
        finally
        {
            foreach (var p in pages) p.Dispose();
        }
    }
}

public sealed class MontageService
{
    private readonly ImageLoaderService _loader;

    public MontageService(ImageLoaderService loader)
    {
        _loader = loader;
    }

    /// <summary>
    /// Creates an artistic framed photo montage suitable for desktop wallpapers ("Wallpaper Anywhere").
    /// </summary>
    public MagickImage GenerateMontage(MontageOptions options)
    {
        int w = Math.Max(320, options.CanvasWidth);
        int h = Math.Max(240, options.CanvasHeight);
        SKColor bgColor = SKColor.TryParse(options.BackgroundColorHex, out var bg) ? bg : new SKColor(27, 30, 38);
        SKColor frameColor = SKColor.TryParse(options.PhotoFrameColorHex, out var fc) ? fc : SKColors.White;

        using var surface = SKSurface.Create(new SKImageInfo(w, h));
        var canvas = surface.Canvas;
        canvas.Clear(bgColor);

        int count = options.ImagePaths.Count;
        if (count > 0)
        {
            int cols = Math.Max(1, (int)Math.Ceiling(Math.Sqrt(count * (w / (double)h))));
            int rows = Math.Max(1, (int)Math.Ceiling(count / (double)cols));
            float cellW = w / (float)cols;
            float cellH = h / (float)rows;
            var rng = new Random(options.Seed);

            for (int i = 0; i < count; i++)
            {
                int col = i % cols;
                int row = i / cols;
                float centerX = (col + 0.5f) * cellW + (float)((rng.NextDouble() - 0.5) * cellW * 0.12);
                float centerY = (row + 0.5f) * cellH + (float)((rng.NextDouble() - 0.5) * cellH * 0.12);
                float targetMaxW = cellW * 0.84f;
                float targetMaxH = cellH * 0.84f;

                try
                {
                    using var magick = _loader.LoadMagickImage(options.ImagePaths[i]);
                    float scale = Math.Min(targetMaxW / Math.Max(1, magick.Width), targetMaxH / Math.Max(1, magick.Height));
                    float drawW = magick.Width * scale;
                    float drawH = magick.Height * scale;

                    canvas.Save();
                    canvas.Translate(centerX, centerY);
                    if (options.RandomTilt)
                    {
                        float angle = (float)((rng.NextDouble() * 2.0 - 1.0) * options.MaxTiltDegrees);
                        canvas.RotateDegrees(angle);
                    }

                    int fw = Math.Max(0, options.PhotoFrameWidth);
                    var frameRect = SKRect.Create(-drawW / 2 - fw, -drawH / 2 - fw, drawW + fw * 2, drawH + fw * 2);

                    if (options.DropShadow)
                    {
                        using var shadowPaint = new SKPaint
                        {
                            Color = new SKColor(0, 0, 0, 120),
                            ImageFilter = SKImageFilter.CreateBlur(12, 12)
                        };
                        var sRect = frameRect;
                        sRect.Offset(8, 10);
                        canvas.DrawRect(sRect, shadowPaint);
                    }

                    if (fw > 0)
                    {
                        using var framePaint = new SKPaint { Color = frameColor, IsAntialias = true };
                        canvas.DrawRect(frameRect, framePaint);
                    }

                    using var skBmp = ImageLoaderService.MagickImageToSkBitmap(magick);
                    using var imgPaint = new SKPaint { IsAntialias = true };
                    canvas.DrawBitmap(skBmp, SKRect.Create(-drawW / 2, -drawH / 2, drawW, drawH), imgPaint);
                    canvas.Restore();
                }
                catch
                {
                    // Skip broken image
                }
            }
        }

        using var snap = surface.Snapshot();
        using var png = snap.Encode(SKEncodedImageFormat.Png, 100);
        return new MagickImage(png.ToArray());
    }

    public static void SetAsDesktopWallpaper(string imagePath, string style = "Fill")
    {
        string bmpPath = Path.Combine(Path.GetTempPath(), "xImage_wallpaper.png");
        if (!string.Equals(imagePath, bmpPath, StringComparison.OrdinalIgnoreCase))
        {
            File.Copy(imagePath, bmpPath, true);
        }

        using (var key = Registry.CurrentUser.OpenSubKey(@"Control Panel\Desktop", true))
        {
            if (key != null)
            {
                switch (style)
                {
                    case "Tile":
                        key.SetValue("WallpaperStyle", "0");
                        key.SetValue("TileWallpaper", "1");
                        break;
                    case "Center":
                        key.SetValue("WallpaperStyle", "0");
                        key.SetValue("TileWallpaper", "0");
                        break;
                    case "Stretch":
                        key.SetValue("WallpaperStyle", "2");
                        key.SetValue("TileWallpaper", "0");
                        break;
                    case "Fit":
                        key.SetValue("WallpaperStyle", "6");
                        key.SetValue("TileWallpaper", "0");
                        break;
                    default: // Fill
                        key.SetValue("WallpaperStyle", "10");
                        key.SetValue("TileWallpaper", "0");
                        break;
                }
            }
        }

        SystemParametersInfo(20, 0, bmpPath, 0x01 | 0x02);
    }

    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    private static extern bool SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}

public sealed class EmailExportService
{
    private readonly ImageLoaderService _loader;
    private readonly ImageEditorService _editor;

    public EmailExportService(ImageLoaderService loader, ImageEditorService editor)
    {
        _loader = loader;
        _editor = editor;
    }

    public (List<string> OutputFiles, long TotalBytes) PrepareAttachments(EmailExportOptions options)
    {
        string outDir = string.IsNullOrWhiteSpace(options.OutputDirectory)
            ? Path.Combine(Path.GetTempPath(), "xImage_Email_" + DateTime.Now.ToString("yyyyMMdd_HHmmss"))
            : options.OutputDirectory;
        Directory.CreateDirectory(outDir);

        var produced = new List<string>();
        long totalBytes = 0;

        foreach (var path in options.ImagePaths)
        {
            using var img = _loader.LoadMagickImage(path);
            MagickImage finalImg = img;
            MagickImage? resized = null;

            if (options.MaxDimensionPx > 0 && (img.Width > options.MaxDimensionPx || img.Height > options.MaxDimensionPx))
            {
                resized = _editor.Resize(img, options.MaxDimensionPx, options.MaxDimensionPx, ResampleAlgorithm.Lanczos3, ignoreAspectRatio: false);
                finalImg = resized;
            }

            string dest = Path.Combine(outDir, Path.GetFileNameWithoutExtension(path) + ".jpg");
            ImageLoaderService.SaveMagickImage(finalImg, dest, options.JpegQuality, preserveMetadata: false);
            resized?.Dispose();

            produced.Add(dest);
            totalBytes += new FileInfo(dest).Length;
        }

        if (options.CreateZipArchive && produced.Count > 0)
        {
            string zipPath = Path.Combine(outDir, $"Photos_{DateTime.Now:yyyyMMdd_HHmm}.zip");
            if (File.Exists(zipPath)) File.Delete(zipPath);
            using (var zip = ZipFile.Open(zipPath, ZipArchiveMode.Create))
            {
                foreach (var f in produced)
                {
                    zip.CreateEntryFromFile(f, Path.GetFileName(f), CompressionLevel.Optimal);
                }
            }
            return (new List<string> { zipPath }, new FileInfo(zipPath).Length);
        }

        return (produced, totalBytes);
    }

    public static void LaunchEmailCompose(List<string> attachmentFiles)
    {
        if (attachmentFiles.Count == 0) return;
        string folder = Path.GetDirectoryName(attachmentFiles[0]) ?? string.Empty;
        string body = Uri.EscapeDataString("Attached images prepared with xImage:\r\n" + string.Join("\r\n", attachmentFiles.Select(Path.GetFileName)));
        Process.Start(new ProcessStartInfo($"mailto:?subject=Shared%20Photos&body={body}") { UseShellExecute = true });
        if (Directory.Exists(folder))
        {
            Process.Start(new ProcessStartInfo("explorer.exe", $"/select,\"{attachmentFiles[0]}\"") { UseShellExecute = true });
        }
    }
}
