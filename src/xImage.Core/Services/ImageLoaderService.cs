using System.IO;
using System.Windows;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using ImageMagick;
using PDFtoImage;
using SkiaSharp;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed record AnimatedFrame(BitmapSource Image, int DelayMs);

public sealed class ImageLoaderService
{
    public static readonly HashSet<string> SupportedExtensions = new(StringComparer.OrdinalIgnoreCase)
    {
        // Standard & modern formats
        ".bmp", ".dib", ".jpg", ".jpeg", ".jpe", ".jfif",
        ".heic", ".heif", ".webp", ".gif", ".jxl", ".png",
        ".pcx", ".pdf", ".psd", ".eps", ".svg", ".tif", ".tiff",
        ".wmf", ".emf", ".ico", ".cur", ".tga", ".avif", ".jp2",
        // Digital camera RAW formats
        ".cr2", ".cr3", ".crw", ".nef", ".nrw", ".pef", ".raf",
        ".rwl", ".mrw", ".orf", ".srw", ".x3f", ".arw", ".sr2",
        ".srf", ".rw2", ".dng"
    };

    private static readonly HashSet<string> WicFastExtensions = new(StringComparer.OrdinalIgnoreCase)
    {
        ".jpg", ".jpeg", ".jpe", ".jfif", ".png", ".bmp", ".dib", ".gif", ".tif", ".tiff", ".ico", ".heic", ".heif", ".webp"
    };

    public static bool IsSupportedFile(string path)
    {
        if (string.IsNullOrWhiteSpace(path)) return false;
        var ext = Path.GetExtension(path);
        return !string.IsNullOrEmpty(ext) && SupportedExtensions.Contains(ext);
    }

    public int GetFrameCount(string filePath)
    {
        try
        {
            var ext = Path.GetExtension(filePath).ToLowerInvariant();
            if (ext == ".pdf")
            {
                using var stream = File.OpenRead(filePath);
                return Conversion.GetPageCount(stream);
            }

            if (ext is ".gif" or ".tif" or ".tiff" or ".ico" or ".webp")
            {
                using var collection = new MagickImageCollection();
                collection.Ping(filePath);
                return Math.Max(1, collection.Count);
            }

            return 1;
        }
        catch
        {
            return 1;
        }
    }

    public MagickImage LoadMagickImage(string filePath, int frameIndex = 0, bool autoOrient = true)
    {
        var ext = Path.GetExtension(filePath).ToLowerInvariant();

        if (ext == ".pdf")
        {
            using var pdfStream = File.OpenRead(filePath);
            int pageCount = Conversion.GetPageCount(pdfStream);
            int safePage = Math.Clamp(frameIndex, 0, Math.Max(0, pageCount - 1));
            pdfStream.Position = 0;
            using var skBitmap = Conversion.ToImage(pdfStream, page: safePage, options: new PDFtoImage.RenderOptions(Dpi: 150));
            return SkBitmapToMagickImage(skBitmap);
        }

        if (frameIndex > 0 && ext is ".gif" or ".tif" or ".tiff" or ".ico" or ".webp")
        {
            using var collection = new MagickImageCollection(filePath);
            if (ext == ".gif") collection.Coalesce();
            int safeIdx = Math.Clamp(frameIndex, 0, Math.Max(0, collection.Count - 1));
            var clone = new MagickImage(collection[safeIdx]);
            if (autoOrient) clone.AutoOrient();
            return clone;
        }

        try
        {
            var settings = new MagickReadSettings();
            if (ext == ".svg")
            {
                settings.Density = new Density(150);
                settings.BackgroundColor = MagickColors.Transparent;
            }
            var img = new MagickImage(filePath, settings);
            if (autoOrient) img.AutoOrient();
            return img;
        }
        catch
        {
            // Fallback to Windows Imaging Component (WIC) — handles Windows 10/11 HEIC/RAW codecs natively
            var bmp = LoadViaWic(filePath);
            if (bmp != null)
            {
                return BitmapSourceToMagickImage(bmp);
            }
            throw;
        }
    }

    public BitmapSource LoadBitmapSource(string filePath, int frameIndex = 0, bool autoOrient = true)
    {
        using var magick = LoadMagickImage(filePath, frameIndex, autoOrient);
        return MagickImageToBitmapSource(magick);
    }

    public List<AnimatedFrame> LoadAnimatedFrames(string filePath)
    {
        var frames = new List<AnimatedFrame>();
        var ext = Path.GetExtension(filePath).ToLowerInvariant();
        if (ext != ".gif" && ext != ".webp") return frames;

        using var collection = new MagickImageCollection(filePath);
        if (collection.Count <= 1) return frames;
        collection.Coalesce();
        foreach (var frame in collection)
        {
            int delayMs = (int)frame.AnimationDelay * 10;
            if (delayMs <= 0) delayMs = 80;
            frames.Add(new AnimatedFrame(MagickImageToBitmapSource(frame), delayMs));
        }
        return frames;
    }

    public (BitmapSource Thumbnail, int OriginalWidth, int OriginalHeight, byte[] JpegBytes) GenerateThumbnail(
        string filePath, int maxSize, bool autoOrient = true)
    {
        var ext = Path.GetExtension(filePath).ToLowerInvariant();

        if (ext == ".pdf")
        {
            using var stream = File.OpenRead(filePath);
            using var skBmp = Conversion.ToImage(stream, page: 0, options: new PDFtoImage.RenderOptions(Dpi: 72));
            using var magick = SkBitmapToMagickImage(skBmp);
            return BuildThumbnailFromMagick(magick, maxSize);
        }

        // Fast WIC decode for common formats
        if (WicFastExtensions.Contains(ext) && ext != ".heic" && ext != ".heif" && ext != ".webp")
        {
            try
            {
                var info = new MagickImageInfo(filePath);
                int origW = (int)info.Width;
                int origH = (int)info.Height;

                var bi = new BitmapImage();
                bi.BeginInit();
                bi.CacheOption = BitmapCacheOption.OnLoad;
                bi.CreateOptions = BitmapCreateOptions.IgnoreColorProfile;
                bi.DecodePixelWidth = maxSize;
                bi.UriSource = new Uri(filePath, UriKind.Absolute);
                bi.EndInit();
                bi.Freeze();

                byte[] jpegBytes = EncodeBitmapSourceToJpeg(bi, 80);
                return (bi, origW > 0 ? origW : bi.PixelWidth, origH > 0 ? origH : bi.PixelHeight, jpegBytes);
            }
            catch
            {
                // Fall through to Magick.NET
            }
        }

        using var img = LoadMagickImage(filePath, 0, autoOrient);
        return BuildThumbnailFromMagick(img, maxSize);
    }

    private static (BitmapSource Thumbnail, int OriginalWidth, int OriginalHeight, byte[] JpegBytes) BuildThumbnailFromMagick(
        MagickImage img, int maxSize)
    {
        int origW = (int)img.Width;
        int origH = (int)img.Height;
        img.Thumbnail((uint)maxSize, (uint)maxSize);
        var bmp = MagickImageToBitmapSource(img);
        var jpeg = EncodeBitmapSourceToJpeg(bmp, 80);
        return (bmp, origW, origH, jpeg);
    }

    public static BitmapSource? LoadFromJpegBytes(byte[] bytes)
    {
        try
        {
            using var ms = new MemoryStream(bytes);
            var bi = new BitmapImage();
            bi.BeginInit();
            bi.CacheOption = BitmapCacheOption.OnLoad;
            bi.StreamSource = ms;
            bi.EndInit();
            bi.Freeze();
            return bi;
        }
        catch
        {
            return null;
        }
    }

    private static BitmapSource? LoadViaWic(string filePath)
    {
        try
        {
            var bi = new BitmapImage();
            bi.BeginInit();
            bi.CacheOption = BitmapCacheOption.OnLoad;
            bi.UriSource = new Uri(filePath, UriKind.Absolute);
            bi.EndInit();
            bi.Freeze();
            return bi;
        }
        catch
        {
            return null;
        }
    }

    public static BitmapSource MagickImageToBitmapSource(IMagickImage<byte> image)
    {
        int width = (int)image.Width;
        int height = (int)image.Height;
        if (width <= 0 || height <= 0)
            throw new InvalidOperationException("Image has invalid dimensions.");

        using var clone = image.Clone();
        clone.Alpha(AlphaAction.On);
        var pixels = clone.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)
            ?? throw new InvalidOperationException("Failed to extract BGRA pixel data.");

        int stride = width * 4;
        var bitmap = BitmapSource.Create(
            width, height, 96, 96,
            PixelFormats.Bgra32, null, pixels, stride);
        bitmap.Freeze();
        return bitmap;
    }

    public static MagickImage BitmapSourceToMagickImage(BitmapSource source)
    {
        var formatted = source.Format == PixelFormats.Bgra32
            ? source
            : new FormatConvertedBitmap(source, PixelFormats.Bgra32, null, 0);

        int width = formatted.PixelWidth;
        int height = formatted.PixelHeight;
        int stride = width * 4;
        var pixels = new byte[stride * height];
        formatted.CopyPixels(pixels, stride, 0);

        var settings = new PixelReadSettings((uint)width, (uint)height, StorageType.Char, PixelMapping.BGRA);
        var magick = new MagickImage();
        magick.ReadPixels(pixels, settings);
        return magick;
    }

    public static MagickImage SkBitmapToMagickImage(SKBitmap skBitmap)
    {
        using var data = skBitmap.Encode(SKEncodedImageFormat.Png, 100);
        return new MagickImage(data.ToArray());
    }

    public static SKBitmap MagickImageToSkBitmap(IMagickImage<byte> image)
    {
        using var ms = new MemoryStream();
        image.Write(ms, MagickFormat.Png);
        ms.Position = 0;
        return SKBitmap.Decode(ms);
    }

    public static byte[] EncodeBitmapSourceToJpeg(BitmapSource source, int quality)
    {
        var encoder = new JpegBitmapEncoder { QualityLevel = Math.Clamp(quality, 1, 100) };
        encoder.Frames.Add(BitmapFrame.Create(source));
        using var ms = new MemoryStream();
        encoder.Save(ms);
        return ms.ToArray();
    }

    public static byte[] EncodeMagickImage(
        IMagickImage<byte> source,
        string formatExtension,
        int quality = 90,
        bool preserveMetadata = true,
        bool chromaSubsampling444 = false)
    {
        using var clone = source.Clone();
        if (!preserveMetadata)
        {
            clone.Strip();
        }

        clone.Quality = (uint)Math.Clamp(quality, 1, 100);
        var fmt = ExtensionToMagickFormat(formatExtension);

        if (fmt is MagickFormat.Jpeg or MagickFormat.Jpg)
        {
            clone.Settings.SetDefine(MagickFormat.Jpeg, "sampling-factor", chromaSubsampling444 ? "4:4:4" : "4:2:0");
        }

        using var ms = new MemoryStream();
        clone.Write(ms, fmt);
        return ms.ToArray();
    }

    public static void SaveMagickImage(
        IMagickImage<byte> source,
        string destinationPath,
        int quality = 90,
        bool preserveMetadata = true,
        bool chromaSubsampling444 = false)
    {
        var ext = Path.GetExtension(destinationPath);
        var bytes = EncodeMagickImage(source, ext, quality, preserveMetadata, chromaSubsampling444);
        var dir = Path.GetDirectoryName(destinationPath);
        if (!string.IsNullOrWhiteSpace(dir)) Directory.CreateDirectory(dir);
        File.WriteAllBytes(destinationPath, bytes);
    }

    public static MagickFormat ExtensionToMagickFormat(string extension)
    {
        var ext = extension.TrimStart('.').ToLowerInvariant();
        return ext switch
        {
            "jpg" or "jpeg" or "jpe" => MagickFormat.Jpeg,
            "png" => MagickFormat.Png,
            "webp" => MagickFormat.WebP,
            "bmp" or "dib" => MagickFormat.Bmp,
            "gif" => MagickFormat.Gif,
            "tif" or "tiff" => MagickFormat.Tiff,
            "ico" => MagickFormat.Ico,
            "tga" => MagickFormat.Tga,
            "pcx" => MagickFormat.Pcx,
            "psd" => MagickFormat.Psd,
            "pdf" => MagickFormat.Pdf,
            "jxl" => MagickFormat.Jxl,
            "avif" => MagickFormat.Avif,
            "heic" or "heif" => MagickFormat.Heic,
            _ => MagickFormat.Png
        };
    }
}
