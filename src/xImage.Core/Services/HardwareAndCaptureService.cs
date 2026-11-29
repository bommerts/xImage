using System.Diagnostics;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Printing;
using System.IO;
using System.Runtime.InteropServices;
using System.Windows.Forms;
using ImageMagick;
using SkiaSharp;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class ScreenCaptureService
{
    public MagickImage CapturePrimaryScreen()
    {
        var bounds = Screen.PrimaryScreen?.Bounds ?? new Rectangle(0, 0, 1920, 1080);
        return CaptureRectangle(bounds);
    }

    public MagickImage CaptureAllMonitors()
    {
        var bounds = SystemInformation.VirtualScreen;
        return CaptureRectangle(bounds);
    }

    public MagickImage CaptureActiveWindow()
    {
        IntPtr hwnd = GetForegroundWindow();
        if (hwnd != IntPtr.Zero && GetWindowRect(hwnd, out var rect))
        {
            int w = Math.Max(1, rect.Right - rect.Left);
            int h = Math.Max(1, rect.Bottom - rect.Top);
            return CaptureRectangle(new Rectangle(rect.Left, rect.Top, w, h));
        }
        return CapturePrimaryScreen();
    }

    public MagickImage CaptureRectangle(Rectangle bounds)
    {
        int w = Math.Max(1, bounds.Width);
        int h = Math.Max(1, bounds.Height);
        using var bmp = new Bitmap(w, h, PixelFormat.Format32bppArgb);
        using (var g = Graphics.FromImage(bmp))
        {
            g.CopyFromScreen(bounds.Left, bounds.Top, 0, 0, new Size(w, h), CopyPixelOperation.SourceCopy);
        }

        using var ms = new MemoryStream();
        bmp.Save(ms, ImageFormat.Png);
        return new MagickImage(ms.ToArray());
    }

    public MagickImage CaptureFreehandPolygon(MagickImage fullScreenImage, IList<(double X, double Y)> polygonPoints)
    {
        if (polygonPoints.Count < 3) return new MagickImage(fullScreenImage);

        double minX = polygonPoints.Min(p => p.X);
        double minY = polygonPoints.Min(p => p.Y);
        double maxX = polygonPoints.Max(p => p.X);
        double maxY = polygonPoints.Max(p => p.Y);

        int bx = Math.Clamp((int)Math.Floor(minX), 0, (int)fullScreenImage.Width - 1);
        int by = Math.Clamp((int)Math.Floor(minY), 0, (int)fullScreenImage.Height - 1);
        int bw = Math.Clamp((int)Math.Ceiling(maxX - minX), 1, (int)fullScreenImage.Width - bx);
        int bh = Math.Clamp((int)Math.Ceiling(maxY - minY), 1, (int)fullScreenImage.Height - by);

        using var skSrc = ImageLoaderService.MagickImageToSkBitmap(fullScreenImage);
        using var surface = SKSurface.Create(new SKImageInfo(bw, bh));
        var canvas = surface.Canvas;
        canvas.Clear(SKColors.Transparent);

        using var path = new SKPath();
        path.MoveTo((float)(polygonPoints[0].X - bx), (float)(polygonPoints[0].Y - by));
        for (int i = 1; i < polygonPoints.Count; i++)
        {
            path.LineTo((float)(polygonPoints[i].X - bx), (float)(polygonPoints[i].Y - by));
        }
        path.Close();

        canvas.ClipPath(path, antialias: true);
        canvas.DrawBitmap(skSrc, -bx, -by);

        using var snap = surface.Snapshot();
        using var png = snap.Encode(SKEncodedImageFormat.Png, 100);
        return new MagickImage(png.ToArray());
    }

    [DllImport("user32.dll")]
    private static extern IntPtr GetForegroundWindow();

    [DllImport("user32.dll")]
    private static extern bool GetWindowRect(IntPtr hWnd, out RECT lpRect);

    [StructLayout(LayoutKind.Sequential)]
    private struct RECT { public int Left, Top, Right, Bottom; }
}

public sealed record ScannerDeviceInfo(string DeviceId, string Name);

/// <summary>
/// Windows Image Acquisition (WIA 2.0) scanner service supporting single and batch scanning to PDF, TIFF, JPEG, and PNG.
/// </summary>
public sealed class ScannerService
{
    public List<ScannerDeviceInfo> EnumerateScanners()
    {
        var scanners = new List<ScannerDeviceInfo>();
        try
        {
            var mgrType = Type.GetTypeFromProgID("WIA.DeviceManager");
            if (mgrType == null) return scanners;

            dynamic manager = Activator.CreateInstance(mgrType)!;
            foreach (dynamic info in manager.DeviceInfos)
            {
                // WiaDeviceType.ScannerDeviceType == 1
                if ((int)info.Type == 1)
                {
                    string name = "Scanner";
                    try { name = info.Properties["Name"].get_Value()?.ToString() ?? "Scanner"; } catch { }
                    scanners.Add(new ScannerDeviceInfo((string)info.DeviceID, name));
                }
            }
        }
        catch
        {
            // No scanners or WIA service unavailable
        }
        return scanners;
    }

    public MagickImage? AcquireSinglePageInteractive()
    {
        var dlgType = Type.GetTypeFromProgID("WIA.CommonDialog");
        if (dlgType == null)
            throw new PlatformNotSupportedException("Windows Image Acquisition (WIA) is not available on this system.");

        dynamic dialog = Activator.CreateInstance(dlgType)!;
        // WiaDeviceType.ScannerDeviceType = 1, WiaImageIntent.ColorIntent = 1, WiaImageBias.MaximizeQuality = 131072
        const string wiaFormatPng = "{B96B3CAF-0728-11D3-9D7B-0000F81EF32E}";
        dynamic? imageFile = dialog.ShowAcquireImage(1, 1, 131072, wiaFormatPng, false, true, false);
        if (imageFile == null) return null;

        byte[] bytes = (byte[])imageFile.FileData.get_BinaryData();
        return new MagickImage(bytes);
    }

    public void SaveScannedBatch(IList<MagickImage> pages, string outputPath, string format = "pdf", int jpegQuality = 90)
    {
        if (pages.Count == 0) return;
        string fmt = format.TrimStart('.').ToLowerInvariant();
        string dir = Path.GetDirectoryName(outputPath) ?? string.Empty;
        if (!string.IsNullOrWhiteSpace(dir)) Directory.CreateDirectory(dir);

        if (fmt is "pdf" or "tif" or "tiff")
        {
            using var collection = new MagickImageCollection();
            foreach (var page in pages)
            {
                var clone = new MagickImage(page);
                clone.Quality = (uint)jpegQuality;
                collection.Add(clone);
            }
            collection.Write(outputPath, fmt == "pdf" ? MagickFormat.Pdf : MagickFormat.Tiff);
        }
        else
        {
            string stem = Path.GetFileNameWithoutExtension(outputPath);
            for (int i = 0; i < pages.Count; i++)
            {
                string file = pages.Count == 1
                    ? outputPath
                    : Path.Combine(dir, $"{stem}_page{i + 1:000}.{fmt}");
                ImageLoaderService.SaveMagickImage(pages[i], file, jpegQuality);
            }
        }
    }
}

public sealed class PrintService
{
    private readonly ImageLoaderService _loader;

    public PrintService(ImageLoaderService loader)
    {
        _loader = loader;
    }

    public bool PrintWithDialog(PrintLayoutOptions options)
    {
        if (options.ImagePaths.Count == 0) return false;

        using var doc = BuildPrintDocument(options);
        using var dialog = new PrintDialog
        {
            Document = doc,
            UseEXDialog = true,
            AllowSomePages = true
        };

        if (dialog.ShowDialog() == DialogResult.OK)
        {
            doc.Print();
            return true;
        }
        return false;
    }

    public PrintDocument BuildPrintDocument(PrintLayoutOptions options)
    {
        var doc = new PrintDocument();
        doc.DefaultPageSettings.Landscape = options.Landscape;
        int marginHundredths = (int)(options.MarginInches * 100);
        doc.DefaultPageSettings.Margins = new Margins(marginHundredths, marginHundredths, marginHundredths, marginHundredths);
        doc.PrinterSettings.Copies = (short)Math.Clamp(options.Copies, 1, 99);

        int perPage = Math.Max(1, options.Columns * options.Rows);
        int currentIndex = 0;

        doc.PrintPage += (_, e) =>
        {
            var g = e.Graphics;
            if (g == null) { e.HasMorePages = false; return; }

            var bounds = e.MarginBounds;
            using var font = new Font("Segoe UI", 9);
            using var headerFont = new Font("Segoe UI", 11, FontStyle.Bold);
            using var brush = new SolidBrush(Color.Black);

            int topOffset = 0;
            int bottomOffset = 0;

            if (!string.IsNullOrWhiteSpace(options.HeaderText))
            {
                g.DrawString(options.HeaderText, headerFont, brush, bounds.Left, bounds.Top);
                topOffset = 26;
            }
            if (!string.IsNullOrWhiteSpace(options.FooterText))
            {
                g.DrawString(options.FooterText, font, brush, bounds.Left, bounds.Bottom - 18);
                bottomOffset = 22;
            }

            float availW = bounds.Width;
            float availH = Math.Max(40, bounds.Height - topOffset - bottomOffset);
            float cellW = availW / Math.Max(1, options.Columns);
            float cellH = availH / Math.Max(1, options.Rows);

            for (int slot = 0; slot < perPage && currentIndex < options.ImagePaths.Count; slot++, currentIndex++)
            {
                int col = slot % options.Columns;
                int row = slot / options.Columns;
                float cx = bounds.Left + col * cellW + 6;
                float cy = bounds.Top + topOffset + row * cellH + 6;
                float cw = Math.Max(20, cellW - 12);
                float ch = Math.Max(20, cellH - 12 - (options.PrintFilename ? 18 : 0));

                string path = options.ImagePaths[currentIndex];
                try
                {
                    using var magick = _loader.LoadMagickImage(path);
                    using var ms = new MemoryStream();
                    magick.Write(ms, MagickFormat.Png);
                    ms.Position = 0;
                    using var drawingImg = Image.FromStream(ms);

                    float scale = options.FitToCell
                        ? Math.Min(cw / drawingImg.Width, ch / drawingImg.Height)
                        : Math.Max(cw / drawingImg.Width, ch / drawingImg.Height);
                    float dw = drawingImg.Width * scale;
                    float dh = drawingImg.Height * scale;
                    float dx = cx + (cw - dw) * 0.5f;
                    float dy = cy + (ch - dh) * 0.5f;

                    g.DrawImage(drawingImg, dx, dy, dw, dh);
                    if (options.PrintFilename)
                    {
                        g.DrawString(Path.GetFileName(path), font, brush, cx, cy + ch + 2);
                    }
                }
                catch
                {
                    // Skip broken image
                }
            }

            e.HasMorePages = currentIndex < options.ImagePaths.Count;
        };

        return doc;
    }
}

public sealed class ExternalEditorService
{
    public bool LaunchEditor(ExternalEditorEntry editor, string imagePath)
    {
        if (string.IsNullOrWhiteSpace(editor.ExecutablePath) || string.IsNullOrWhiteSpace(imagePath))
            return false;

        string args = (editor.ArgumentsTemplate ?? "\"{file}\"")
            .Replace("{file}", imagePath, StringComparison.OrdinalIgnoreCase)
            .Replace("{dir}", Path.GetDirectoryName(imagePath) ?? string.Empty, StringComparison.OrdinalIgnoreCase);

        Process.Start(new ProcessStartInfo
        {
            FileName = editor.ExecutablePath,
            Arguments = args,
            UseShellExecute = true
        });
        return true;
    }
}
