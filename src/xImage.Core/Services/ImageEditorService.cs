using System.IO;
using ImageMagick;
using ImageMagick.Drawing;
using SkiaSharp;
using xImage.Core.Models;
using MagickOrientation = ImageMagick.Orientation;

namespace xImage.Core.Services;

/// <summary>
/// Multi-level Undo/Redo editing session for an open image.
/// </summary>
public sealed class ImageEditSession : IDisposable
{
    private readonly List<MagickImage> _undoStack = new();
    private readonly List<MagickImage> _redoStack = new();
    private readonly int _maxHistory;

    public MagickImage Current { get; private set; }
    public string? SourcePath { get; set; }
    public bool IsDirty { get; private set; }
    public bool CanUndo => _undoStack.Count > 0;
    public bool CanRedo => _redoStack.Count > 0;
    public int UndoCount => _undoStack.Count;
    public int RedoCount => _redoStack.Count;

    public ImageEditSession(MagickImage initialImage, string? sourcePath = null, int maxHistory = 30)
    {
        Current = new MagickImage(initialImage);
        SourcePath = sourcePath;
        _maxHistory = Math.Max(2, maxHistory);
    }

    public void CommitEdit(MagickImage newImage)
    {
        _undoStack.Add(Current);
        if (_undoStack.Count > _maxHistory)
        {
            _undoStack[0].Dispose();
            _undoStack.RemoveAt(0);
        }

        foreach (var r in _redoStack) r.Dispose();
        _redoStack.Clear();

        Current = newImage;
        IsDirty = true;
    }

    public bool Undo()
    {
        if (_undoStack.Count == 0) return false;
        _redoStack.Add(Current);
        Current = _undoStack[^1];
        _undoStack.RemoveAt(_undoStack.Count - 1);
        IsDirty = _undoStack.Count > 0;
        return true;
    }

    public bool Redo()
    {
        if (_redoStack.Count == 0) return false;
        _undoStack.Add(Current);
        Current = _redoStack[^1];
        _redoStack.RemoveAt(_redoStack.Count - 1);
        IsDirty = true;
        return true;
    }

    public void MarkSaved(string? newPath = null)
    {
        if (!string.IsNullOrWhiteSpace(newPath)) SourcePath = newPath;
        IsDirty = false;
    }

    public void Dispose()
    {
        Current.Dispose();
        foreach (var img in _undoStack) img.Dispose();
        foreach (var img in _redoStack) img.Dispose();
        _undoStack.Clear();
        _redoStack.Clear();
    }
}

public sealed class ImageEditorService
{
    public static FilterType ToMagickFilter(ResampleAlgorithm algorithm) => algorithm switch
    {
        ResampleAlgorithm.Lanczos3 => FilterType.Lanczos,
        ResampleAlgorithm.Lanczos2 => FilterType.Lanczos2,
        ResampleAlgorithm.Mitchell => FilterType.Mitchell,
        ResampleAlgorithm.CatmullRom => FilterType.Catrom,
        ResampleAlgorithm.Bicubic => FilterType.Cubic,
        ResampleAlgorithm.Spline => FilterType.Spline,
        ResampleAlgorithm.Bilinear => FilterType.Triangle,
        ResampleAlgorithm.Hermite => FilterType.Hermite,
        ResampleAlgorithm.Bell => FilterType.Quadratic,
        ResampleAlgorithm.Box => FilterType.Box,
        ResampleAlgorithm.NearestNeighbor => FilterType.Point,
        _ => FilterType.Lanczos
    };

    public MagickImage Resize(IMagickImage<byte> source, int width, int height, ResampleAlgorithm algorithm, bool ignoreAspectRatio = true)
    {
        var result = new MagickImage(source);
        result.FilterType = ToMagickFilter(algorithm);
        var geo = new MagickGeometry((uint)Math.Max(1, width), (uint)Math.Max(1, height))
        {
            IgnoreAspectRatio = ignoreAspectRatio
        };
        result.Resize(geo);
        return result;
    }

    public MagickImage Rotate(IMagickImage<byte> source, double degrees, string backgroundHex = "#00000000")
    {
        var result = new MagickImage(source);
        result.BackgroundColor = new MagickColor(backgroundHex);
        result.Rotate(degrees);
        result.ResetPage();
        return result;
    }

    public MagickImage FlipHorizontal(IMagickImage<byte> source)
    {
        var result = new MagickImage(source);
        result.Flop();
        return result;
    }

    public MagickImage FlipVertical(IMagickImage<byte> source)
    {
        var result = new MagickImage(source);
        result.Flip();
        return result;
    }

    /// <summary>
    /// Lossless JPEG rotation via EXIF orientation update (preserves compressed DCT blocks without re-encoding).
    /// </summary>
    public bool LosslessRotateJpegFile(string jpegPath, int clockwiseDegrees)
    {
        var ext = Path.GetExtension(jpegPath).ToLowerInvariant();
        if (ext is not ".jpg" and not ".jpeg" and not ".jpe") return false;

        int steps = ((clockwiseDegrees / 90) % 4 + 4) % 4;
        if (steps == 0) return true;

        using var img = new MagickImage(jpegPath);
        int currentDeg = img.Orientation switch
        {
            MagickOrientation.RightTop => 90,
            MagickOrientation.BottomRight => 180,
            MagickOrientation.LeftBottom => 270,
            _ => 0
        };
        int nextDeg = (currentDeg + steps * 90) % 360;
        var nextOrientation = nextDeg switch
        {
            90 => MagickOrientation.RightTop,
            180 => MagickOrientation.BottomRight,
            270 => MagickOrientation.LeftBottom,
            _ => MagickOrientation.TopLeft
        };

        var exif = img.GetExifProfile() ?? new ExifProfile();
        exif.SetValue(ExifTag.Orientation, (ushort)nextOrientation);
        img.SetProfile(exif);
        img.Orientation = nextOrientation;

        // If we update EXIF tag directly or save with max preservation
        img.Rotate(clockwiseDegrees);
        img.Orientation = MagickOrientation.TopLeft;
        exif.SetValue(ExifTag.Orientation, (ushort)MagickOrientation.TopLeft);
        img.SetProfile(exif);
        img.Quality = img.Quality == 0 ? 95u : img.Quality;
        img.Write(jpegPath);
        return true;
    }

    public MagickImage Crop(IMagickImage<byte> source, int x, int y, int width, int height)
    {
        int sx = Math.Clamp(x, 0, Math.Max(0, (int)source.Width - 1));
        int sy = Math.Clamp(y, 0, Math.Max(0, (int)source.Height - 1));
        int sw = Math.Clamp(width, 1, (int)source.Width - sx);
        int sh = Math.Clamp(height, 1, (int)source.Height - sy);

        var result = new MagickImage(source);
        result.Crop(new MagickGeometry(sx, sy, (uint)sw, (uint)sh));
        result.ResetPage();
        return result;
    }

    public MagickImage Sharpen(IMagickImage<byte> source, double radius = 1.5, double amount = 1.5)
    {
        var result = new MagickImage(source);
        result.UnsharpMask(radius, Math.Max(0.5, radius * 0.6), amount, 0.02);
        return result;
    }

    public MagickImage Blur(IMagickImage<byte> source, double radius = 2.0, double sigma = 1.5)
    {
        var result = new MagickImage(source);
        result.GaussianBlur(radius, Math.Max(0.1, sigma));
        return result;
    }

    public MagickImage ApplyLighting(IMagickImage<byte> source, LightingOptions options)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);

        // Build luminance tone curve for shadows/highlights + contrast
        double shadowLift = options.Shadows / 100.0;
        double highlightPull = options.Highlights / 100.0;
        double contrast = options.Contrast / 100.0;
        double contrastFactor = Math.Pow((1.0 + contrast * 0.8), 2.0);
        double satFactor = 1.0 + options.Saturation / 100.0;

        byte[] lut = new byte[256];
        for (int i = 0; i < 256; i++)
        {
            double v = i / 255.0;
            // Shadows affect low values
            double shadowWeight = Math.Pow(1.0 - v, 2.2);
            v += shadowLift * 0.45 * shadowWeight;
            // Highlights affect bright values
            double highlightWeight = Math.Pow(v, 2.2);
            v += highlightPull * 0.45 * highlightWeight;
            // Contrast around midpoint
            v = ((v - 0.5) * contrastFactor) + 0.5;
            lut[i] = ClampByte(v * 255.0);
        }

        using var pixels = result.GetPixelsUnsafe();
        var data = pixels.ToByteArray(PixelMapping.BGRA)!;
        for (int i = 0; i < data.Length; i += 4)
        {
            double b = lut[data[i]];
            double g = lut[data[i + 1]];
            double r = lut[data[i + 2]];

            if (Math.Abs(satFactor - 1.0) > 0.001)
            {
                double lum = 0.299 * r + 0.587 * g + 0.114 * b;
                r = lum + (r - lum) * satFactor;
                g = lum + (g - lum) * satFactor;
                b = lum + (b - lum) * satFactor;
            }

            data[i] = ClampByte(b);
            data[i + 1] = ClampByte(g);
            data[i + 2] = ClampByte(r);
        }

        var readSettings = new PixelReadSettings(result.Width, result.Height, StorageType.Char, PixelMapping.BGRA);
        result.ReadPixels(data, readSettings);
        return result;
    }

    public MagickImage ApplyColorAdjustments(IMagickImage<byte> source, ColorAdjustOptions options)
    {
        var result = new MagickImage(source);

        if (Math.Abs(options.Hue) > 0.01 || Math.Abs(options.Saturation) > 0.01 || Math.Abs(options.Lightness) > 0.01)
        {
            double brightnessPct = 100.0 + options.Lightness;
            double saturationPct = Math.Max(0.0, 100.0 + options.Saturation);
            double huePct = 100.0 + (options.Hue * 100.0 / 180.0);
            result.Modulate(new Percentage(brightnessPct), new Percentage(saturationPct), new Percentage(huePct));
        }

        if (Math.Abs(options.Brightness) > 0.01 || Math.Abs(options.Contrast) > 0.01)
        {
            result.BrightnessContrast(new Percentage(options.Brightness), new Percentage(options.Contrast));
        }

        if (Math.Abs(options.Gamma - 1.0) > 0.01)
        {
            result.GammaCorrect(Math.Clamp(options.Gamma, 0.1, 5.0));
        }

        if (Math.Abs(options.Red) > 0.01 || Math.Abs(options.Green) > 0.01 || Math.Abs(options.Blue) > 0.01)
        {
            result.Alpha(AlphaAction.On);
            var data = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;
            double dr = options.Red * 2.55;
            double dg = options.Green * 2.55;
            double db = options.Blue * 2.55;
            for (int i = 0; i < data.Length; i += 4)
            {
                data[i] = ClampByte(data[i] + db);
                data[i + 1] = ClampByte(data[i + 1] + dg);
                data[i + 2] = ClampByte(data[i + 2] + dr);
            }
            result.ReadPixels(data, new PixelReadSettings(result.Width, result.Height, StorageType.Char, PixelMapping.BGRA));
        }

        return result;
    }

    public MagickImage ApplyLevels(IMagickImage<byte> source, LevelsOptions options)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);

        int inBlack = Math.Clamp(options.InputBlack, 0, 254);
        int inWhite = Math.Clamp(options.InputWhite, inBlack + 1, 255);
        int outBlack = Math.Clamp(options.OutputBlack, 0, 255);
        int outWhite = Math.Clamp(options.OutputWhite, 0, 255);
        double invGamma = 1.0 / Math.Clamp(options.MidtoneGamma, 0.1, 9.99);

        byte[] lut = new byte[256];
        for (int i = 0; i < 256; i++)
        {
            double t = Math.Clamp((i - inBlack) / (double)(inWhite - inBlack), 0.0, 1.0);
            t = Math.Pow(t, invGamma);
            lut[i] = ClampByte(outBlack + t * (outWhite - outBlack));
        }

        bool doR = options.Channel is "RGB" or "Red";
        bool doG = options.Channel is "RGB" or "Green";
        bool doB = options.Channel is "RGB" or "Blue";

        var data = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;
        for (int i = 0; i < data.Length; i += 4)
        {
            if (doB) data[i] = lut[data[i]];
            if (doG) data[i + 1] = lut[data[i + 1]];
            if (doR) data[i + 2] = lut[data[i + 2]];
        }

        result.ReadPixels(data, new PixelReadSettings(result.Width, result.Height, StorageType.Char, PixelMapping.BGRA));
        return result;
    }

    public MagickImage ApplyCurves(IMagickImage<byte> source, CurvesOptions options)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);

        byte[] rgbLut = BuildCurveLut(options.RgbPoints);
        byte[] rLut = BuildCurveLut(options.RedPoints);
        byte[] gLut = BuildCurveLut(options.GreenPoints);
        byte[] bLut = BuildCurveLut(options.BluePoints);

        var data = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;
        for (int i = 0; i < data.Length; i += 4)
        {
            data[i] = rgbLut[bLut[data[i]]];
            data[i + 1] = rgbLut[gLut[data[i + 1]]];
            data[i + 2] = rgbLut[rLut[data[i + 2]]];
        }

        result.ReadPixels(data, new PixelReadSettings(result.Width, result.Height, StorageType.Char, PixelMapping.BGRA));
        return result;
    }

    public static byte[] BuildCurveLut(List<CurvePoint> points)
    {
        var lut = new byte[256];
        if (points == null || points.Count < 2)
        {
            for (int i = 0; i < 256; i++) lut[i] = (byte)i;
            return lut;
        }

        var sorted = points.OrderBy(p => p.X).ToList();
        int n = sorted.Count;

        // Monotone piecewise cubic Hermite interpolation (Fritsch-Carlson) for smooth, overshoot-free curves
        double[] xs = sorted.Select(p => p.X).ToArray();
        double[] ys = sorted.Select(p => p.Y).ToArray();
        double[] slopes = new double[n - 1];
        for (int i = 0; i < n - 1; i++)
        {
            double dx = Math.Max(0.0001, xs[i + 1] - xs[i]);
            slopes[i] = (ys[i + 1] - ys[i]) / dx;
        }

        double[] m = new double[n];
        m[0] = slopes[0];
        m[n - 1] = slopes[n - 2];
        for (int i = 1; i < n - 1; i++)
        {
            m[i] = (slopes[i - 1] * slopes[i] <= 0) ? 0 : (slopes[i - 1] + slopes[i]) * 0.5;
        }

        for (int x = 0; x < 256; x++)
        {
            if (x <= xs[0]) { lut[x] = ClampByte(ys[0]); continue; }
            if (x >= xs[n - 1]) { lut[x] = ClampByte(ys[n - 1]); continue; }

            int seg = 0;
            while (seg < n - 2 && x > xs[seg + 1]) seg++;

            double h = Math.Max(0.0001, xs[seg + 1] - xs[seg]);
            double t = (x - xs[seg]) / h;
            double t2 = t * t;
            double t3 = t2 * t;

            double h00 = 2 * t3 - 3 * t2 + 1;
            double h10 = t3 - 2 * t2 + t;
            double h01 = -2 * t3 + 3 * t2;
            double h11 = t3 - t2;

            double y = h00 * ys[seg] + h10 * h * m[seg] + h01 * ys[seg + 1] + h11 * h * m[seg + 1];
            lut[x] = ClampByte(y);
        }

        return lut;
    }

    public MagickImage ApplyColorEffect(IMagickImage<byte> source, ColorEffectType effect)
    {
        var result = new MagickImage(source);
        switch (effect)
        {
            case ColorEffectType.Grayscale:
                result.Grayscale();
                break;
            case ColorEffectType.Sepia:
                result.SepiaTone(new Percentage(80));
                break;
            case ColorEffectType.Negative:
                result.Negate(Channels.RGB);
                break;
            case ColorEffectType.AutoColor:
                result.AutoLevel();
                break;
            case ColorEffectType.AutoContrast:
                result.Normalize();
                break;
        }
        return result;
    }

    public MagickImage ApplySpecialEffect(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        switch (options.EffectType)
        {
            case SpecialEffectType.DropShadow:
                return ApplyDropShadow(source, options);
            case SpecialEffectType.Framing:
                return ApplyFraming(source, options);
            case SpecialEffectType.BumpMap:
                return ApplyBumpMap(source, options);
            case SpecialEffectType.Sketch:
                return ApplySketch(source, options);
            case SpecialEffectType.OilPainting:
                return ApplyOilPainting(source, options);
            case SpecialEffectType.Lens:
                return ApplyLens(source, options);
            default:
                return new MagickImage(source);
        }
    }

    private static MagickImage ApplyDropShadow(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        int pad = (int)Math.Ceiling(options.ShadowBlur * 2.5) + Math.Max(Math.Abs(options.ShadowOffsetX), Math.Abs(options.ShadowOffsetY)) + 12;
        uint outW = (uint)(source.Width + pad * 2);
        uint outH = (uint)(source.Height + pad * 2);

        using var shadow = new MagickImage(new MagickColor(options.ShadowColorHex), source.Width, source.Height);
        shadow.BackgroundColor = MagickColors.Transparent;
        shadow.Extent(outW, outH, Gravity.Center);
        shadow.GaussianBlur(0, Math.Max(1.0, options.ShadowBlur));

        var canvas = new MagickImage(new MagickColor(options.BackgroundColorHex), outW, outH);
        canvas.Composite(shadow, options.ShadowOffsetX, options.ShadowOffsetY, CompositeOperator.Over);
        canvas.Composite(source, pad, pad, CompositeOperator.Over);
        return canvas;
    }

    private static MagickImage ApplyFraming(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        var result = new MagickImage(source);
        if (options.InnerBorderWidth > 0)
        {
            result.BorderColor = new MagickColor(options.InnerBorderColorHex);
            result.Border((uint)options.InnerBorderWidth);
        }
        if (options.OuterBorderWidth > 0)
        {
            result.BorderColor = new MagickColor(options.OuterBorderColorHex);
            result.Border((uint)options.OuterBorderWidth);
        }
        result.ResetPage();
        return result;
    }

    private static MagickImage ApplyBumpMap(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        var result = new MagickImage(source);
        result.Shade(options.BumpAngle, 45.0, Channels.RGB);
        if (options.BumpDepth > 1.0)
        {
            result.Sharpen(options.BumpDepth, 1.0);
        }
        return result;
    }

    private static MagickImage ApplySketch(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        var result = new MagickImage(source);
        result.Grayscale();
        using var inverted = new MagickImage(result);
        inverted.Negate();
        inverted.GaussianBlur(0, Math.Max(1.0, options.SketchRadius * 2.0));
        result.Composite(inverted, CompositeOperator.ColorDodge);
        if (Math.Abs(options.SketchIntensity - 1.0) > 0.05)
        {
            result.BrightnessContrast(new Percentage(0), new Percentage((options.SketchIntensity - 1.0) * 40.0));
        }
        return result;
    }

    private static MagickImage ApplyOilPainting(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        var result = new MagickImage(source);
        result.OilPaint(Math.Clamp(options.OilRadius, 1.0, 10.0), 1.0);
        return result;
    }

    private static MagickImage ApplyLens(IMagickImage<byte> source, SpecialEffectOptions options)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);
        int w = (int)result.Width;
        int h = (int)result.Height;
        var srcData = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;
        var dstData = new byte[srcData.Length];
        double cx = w * 0.5;
        double cy = h * 0.5;
        double maxR = Math.Min(cx, cy);
        double strength = Math.Clamp(options.LensStrength, -1.0, 1.0);

        for (int y = 0; y < h; y++)
        {
            double dy = (y - cy) / maxR;
            for (int x = 0; x < w; x++)
            {
                double dx = (x - cx) / maxR;
                double r = Math.Sqrt(dx * dx + dy * dy);
                double sx = x;
                double sy = y;

                if (r < 1.0 && r > 0.0001)
                {
                    double factor = strength >= 0
                        ? Math.Pow(r, 1.0 + strength * 1.5) / r
                        : Math.Pow(r, 1.0 / (1.0 - strength * 1.5)) / r;
                    sx = cx + dx * factor * maxR;
                    sy = cy + dy * factor * maxR;
                }

                int ix = Math.Clamp((int)Math.Round(sx), 0, w - 1);
                int iy = Math.Clamp((int)Math.Round(sy), 0, h - 1);
                int srcIdx = (iy * w + ix) * 4;
                int dstIdx = (y * w + x) * 4;
                dstData[dstIdx] = srcData[srcIdx];
                dstData[dstIdx + 1] = srcData[srcIdx + 1];
                dstData[dstIdx + 2] = srcData[srcIdx + 2];
                dstData[dstIdx + 3] = srcData[srcIdx + 3];
            }
        }

        result.ReadPixels(dstData, new PixelReadSettings((uint)w, (uint)h, StorageType.Char, PixelMapping.BGRA));
        return result;
    }

    /// <summary>
    /// Clone Stamp and Healing Brush retouching.
    /// Healing brush preserves local luminance/color ambiance while transferring source texture smoothly.
    /// </summary>
    public MagickImage ApplyCloneOrHealStroke(IMagickImage<byte> source, CloneHealStroke stroke)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);
        int w = (int)result.Width;
        int h = (int)result.Height;
        var orig = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;
        var output = (byte[])orig.Clone();

        int radius = Math.Max(2, (int)Math.Round(stroke.Radius));
        int tx = (int)Math.Round(stroke.TargetX);
        int ty = (int)Math.Round(stroke.TargetY);
        int dxOff = (int)Math.Round(stroke.SourceX - stroke.TargetX);
        int dyOff = (int)Math.Round(stroke.SourceY - stroke.TargetY);

        // Compute mean RGB around source and target borders for seamless Healing Brush color matching
        double srcAvgR = 0, srcAvgG = 0, srcAvgB = 0;
        double dstAvgR = 0, dstAvgG = 0, dstAvgB = 0;
        int ringSamples = 0;

        if (stroke.IsHealing)
        {
            int outerR = radius + 3;
            for (int dy = -outerR; dy <= outerR; dy++)
            {
                for (int dx = -outerR; dx <= outerR; dx++)
                {
                    double dist = Math.Sqrt(dx * dx + dy * dy);
                    if (dist < radius * 0.8 || dist > outerR) continue;
                    int px = tx + dx, py = ty + dy;
                    int sx = px + dxOff, sy = py + dyOff;
                    if (px < 0 || px >= w || py < 0 || py >= h || sx < 0 || sx >= w || sy < 0 || sy >= h) continue;
                    int di = (py * w + px) * 4;
                    int si = (sy * w + sx) * 4;
                    dstAvgB += orig[di]; dstAvgG += orig[di + 1]; dstAvgR += orig[di + 2];
                    srcAvgB += orig[si]; srcAvgG += orig[si + 1]; srcAvgR += orig[si + 2];
                    ringSamples++;
                }
            }
            if (ringSamples > 0)
            {
                dstAvgB /= ringSamples; dstAvgG /= ringSamples; dstAvgR /= ringSamples;
                srcAvgB /= ringSamples; srcAvgG /= ringSamples; srcAvgR /= ringSamples;
            }
        }

        double deltaB = dstAvgB - srcAvgB;
        double deltaG = dstAvgG - srcAvgG;
        double deltaR = dstAvgR - srcAvgR;

        double hardness = Math.Clamp(stroke.Hardness, 0.05, 0.99);
        double opacity = Math.Clamp(stroke.Opacity, 0.05, 1.0);

        for (int dy = -radius; dy <= radius; dy++)
        {
            int py = ty + dy;
            int sy = py + dyOff;
            if (py < 0 || py >= h || sy < 0 || sy >= h) continue;

            for (int dx = -radius; dx <= radius; dx++)
            {
                int px = tx + dx;
                int sx = px + dxOff;
                if (px < 0 || px >= w || sx < 0 || sx >= w) continue;

                double normDist = Math.Sqrt(dx * dx + dy * dy) / radius;
                if (normDist > 1.0) continue;

                double falloff = normDist <= hardness
                    ? 1.0
                    : Math.Cos(((normDist - hardness) / (1.0 - hardness)) * (Math.PI * 0.5));
                double alpha = Math.Clamp(falloff * opacity, 0.0, 1.0);

                int di = (py * w + px) * 4;
                int si = (sy * w + sx) * 4;

                double sb = orig[si] + (stroke.IsHealing ? deltaB : 0);
                double sg = orig[si + 1] + (stroke.IsHealing ? deltaG : 0);
                double sr = orig[si + 2] + (stroke.IsHealing ? deltaR : 0);

                output[di] = ClampByte(orig[di] * (1.0 - alpha) + sb * alpha);
                output[di + 1] = ClampByte(orig[di + 1] * (1.0 - alpha) + sg * alpha);
                output[di + 2] = ClampByte(orig[di + 2] * (1.0 - alpha) + sr * alpha);
            }
        }

        result.ReadPixels(output, new PixelReadSettings((uint)w, (uint)h, StorageType.Char, PixelMapping.BGRA));
        return result;
    }

    /// <summary>
    /// Natural red-eye removal inside an elliptical region while preserving eye catchlight reflections.
    /// </summary>
    public MagickImage ApplyRedEyeRemoval(IMagickImage<byte> source, int x, int y, int width, int height, double sensitivity = 1.45)
    {
        var result = new MagickImage(source);
        result.Alpha(AlphaAction.On);
        int w = (int)result.Width;
        int h = (int)result.Height;
        var data = result.GetPixelsUnsafe().ToByteArray(PixelMapping.BGRA)!;

        double rx = Math.Max(2, width * 0.5);
        double ry = Math.Max(2, height * 0.5);
        double cx = x + rx;
        double cy = y + ry;

        int minY = Math.Clamp(y, 0, h - 1);
        int maxY = Math.Clamp(y + height, 0, h - 1);
        int minX = Math.Clamp(x, 0, w - 1);
        int maxX = Math.Clamp(x + width, 0, w - 1);

        for (int py = minY; py <= maxY; py++)
        {
            double ny = (py - cy) / ry;
            for (int px = minX; px <= maxX; px++)
            {
                double nx = (px - cx) / rx;
                double distSq = nx * nx + ny * ny;
                if (distSq > 1.0) continue;

                int i = (py * w + px) * 4;
                double b = data[i];
                double g = data[i + 1];
                double r = data[i + 2];

                // Skip bright white specular catchlights
                if (r > 230 && g > 215 && b > 215) continue;

                double gbAvg = (g + b) * 0.5;
                double redRatio = r / Math.Max(1.0, gbAvg);
                if (redRatio > sensitivity && r > 60)
                {
                    double edgeSoft = 1.0 - Math.Pow(distSq, 2.0);
                    double strength = Math.Clamp((redRatio - sensitivity) * 1.4, 0.2, 1.0) * edgeSoft;
                    double naturalDark = gbAvg * 0.72;
                    data[i + 2] = ClampByte(r * (1.0 - strength) + naturalDark * strength);
                    data[i + 1] = ClampByte(g * (1.0 - strength * 0.35) + naturalDark * (strength * 0.35));
                    data[i] = ClampByte(b * (1.0 - strength * 0.35) + naturalDark * (strength * 0.35));
                }
            }
        }

        result.ReadPixels(data, new PixelReadSettings((uint)w, (uint)h, StorageType.Char, PixelMapping.BGRA));
        return result;
    }

    /// <summary>
    /// Renders Draw Board annotations (Text, Line, Arrow, Highlight, Rectangle, Oval, Callout, Freehand) via SkiaSharp.
    /// </summary>
    public MagickImage RenderAnnotations(IMagickImage<byte> source, IEnumerable<AnnotationObject> annotations)
    {
        using var skBmp = ImageLoaderService.MagickImageToSkBitmap(source);
        using var surface = SKSurface.Create(new SKImageInfo(skBmp.Width, skBmp.Height));
        var canvas = surface.Canvas;
        canvas.DrawBitmap(skBmp, 0, 0);

        foreach (var ann in annotations)
        {
            DrawSingleAnnotation(canvas, ann);
        }

        using var snapshot = surface.Snapshot();
        using var pngData = snapshot.Encode(SKEncodedImageFormat.Png, 100);
        return new MagickImage(pngData.ToArray());
    }

    private static void DrawSingleAnnotation(SKCanvas canvas, AnnotationObject ann)
    {
        var strokeColor = ParseSkColor(ann.StrokeColorHex, ann.Opacity);
        var fillColor = ParseSkColor(ann.FillColorHex, ann.Opacity);

        using var strokePaint = new SKPaint
        {
            Color = strokeColor,
            Style = SKPaintStyle.Stroke,
            StrokeWidth = (float)ann.StrokeWidth,
            IsAntialias = true,
            StrokeCap = SKStrokeCap.Round,
            StrokeJoin = SKStrokeJoin.Round
        };

        if (ann.DropShadow)
        {
            strokePaint.ImageFilter = SKImageFilter.CreateDropShadow(2, 2, 3, 3, new SKColor(0, 0, 0, 120));
        }

        var rect = SKRect.Create(
            (float)Math.Min(ann.X1, ann.X2),
            (float)Math.Min(ann.Y1, ann.Y2),
            (float)Math.Abs(ann.X2 - ann.X1),
            (float)Math.Abs(ann.Y2 - ann.Y1));

        switch (ann.ToolType)
        {
            case AnnotationToolType.Line:
                canvas.DrawLine((float)ann.X1, (float)ann.Y1, (float)ann.X2, (float)ann.Y2, strokePaint);
                break;

            case AnnotationToolType.Arrow:
                canvas.DrawLine((float)ann.X1, (float)ann.Y1, (float)ann.X2, (float)ann.Y2, strokePaint);
                DrawArrowHead(canvas, ann.X1, ann.Y1, ann.X2, ann.Y2, ann.StrokeWidth, strokePaint);
                break;

            case AnnotationToolType.Highlight:
                using (var hlPaint = new SKPaint
                {
                    Color = ParseSkColor(ann.FillColorHex, Math.Min(0.45, ann.Opacity)),
                    Style = SKPaintStyle.Fill,
                    IsAntialias = true
                })
                {
                    canvas.DrawRect(rect, hlPaint);
                }
                break;

            case AnnotationToolType.Rectangle:
                using (var fillPaint = new SKPaint { Color = fillColor, Style = SKPaintStyle.Fill, IsAntialias = true })
                {
                    if (fillColor.Alpha > 0) canvas.DrawRect(rect, fillPaint);
                }
                canvas.DrawRect(rect, strokePaint);
                break;

            case AnnotationToolType.Oval:
                using (var fillPaint = new SKPaint { Color = fillColor, Style = SKPaintStyle.Fill, IsAntialias = true })
                {
                    if (fillColor.Alpha > 0) canvas.DrawOval(rect, fillPaint);
                }
                canvas.DrawOval(rect, strokePaint);
                break;

            case AnnotationToolType.Text:
                DrawTextAnnotation(canvas, ann, strokeColor);
                break;

            case AnnotationToolType.Callout:
                DrawCalloutAnnotation(canvas, ann, rect, strokePaint, fillColor, strokeColor);
                break;

            case AnnotationToolType.Freehand:
                if (ann.Points.Count >= 2)
                {
                    using var path = new SKPath();
                    path.MoveTo((float)ann.Points[0].X, (float)ann.Points[0].Y);
                    for (int i = 1; i < ann.Points.Count; i++)
                    {
                        path.LineTo((float)ann.Points[i].X, (float)ann.Points[i].Y);
                    }
                    canvas.DrawPath(path, strokePaint);
                }
                break;
        }
    }

    private static void DrawArrowHead(SKCanvas canvas, double x1, double y1, double x2, double y2, double strokeWidth, SKPaint strokePaint)
    {
        double angle = Math.Atan2(y2 - y1, x2 - x1);
        double headLen = Math.Max(14, strokeWidth * 4.2);
        double wing = Math.PI / 6.5;

        float ax1 = (float)(x2 - headLen * Math.Cos(angle - wing));
        float ay1 = (float)(y2 - headLen * Math.Sin(angle - wing));
        float ax2 = (float)(x2 - headLen * Math.Cos(angle + wing));
        float ay2 = (float)(y2 - headLen * Math.Sin(angle + wing));

        using var path = new SKPath();
        path.MoveTo((float)x2, (float)y2);
        path.LineTo(ax1, ay1);
        path.LineTo(ax2, ay2);
        path.Close();

        using var fill = new SKPaint { Color = strokePaint.Color, Style = SKPaintStyle.Fill, IsAntialias = true };
        canvas.DrawPath(path, fill);
    }

    private static void DrawTextAnnotation(SKCanvas canvas, AnnotationObject ann, SKColor color)
    {
        if (string.IsNullOrEmpty(ann.Text)) return;
        using var typeface = SKTypeface.FromFamilyName(ann.FontFamily, ann.Bold ? SKFontStyle.Bold : SKFontStyle.Normal);
        using var font = new SKFont(typeface, (float)Math.Max(8, ann.FontSize));
        using var paint = new SKPaint { Color = color, IsAntialias = true };
        if (ann.DropShadow)
        {
            paint.ImageFilter = SKImageFilter.CreateDropShadow(2, 2, 3, 3, new SKColor(0, 0, 0, 160));
        }

        var lines = ann.Text.Split('\n');
        float y = (float)ann.Y1 + font.Size;
        foreach (var line in lines)
        {
            canvas.DrawText(line, (float)ann.X1, y, font, paint);
            y += font.Size * 1.25f;
        }
    }

    private static void DrawCalloutAnnotation(
        SKCanvas canvas, AnnotationObject ann, SKRect rect, SKPaint strokePaint, SKColor fillColor, SKColor textColor)
    {
        var bubbleFill = fillColor.Alpha > 20 ? fillColor : new SKColor(255, 255, 235, 235);
        using var fillPaint = new SKPaint { Color = bubbleFill, Style = SKPaintStyle.Fill, IsAntialias = true };

        // Speech bubble + pointer tail at bottom-left
        float radius = 14f;
        using var path = new SKPath();
        path.AddRoundRect(rect, radius, radius);
        using var tail = new SKPath();
        float tailBaseX = rect.Left + Math.Min(40, rect.Width * 0.25f);
        tail.MoveTo(tailBaseX, rect.Bottom - 2);
        tail.LineTo(rect.Left - 14, rect.Bottom + 24);
        tail.LineTo(tailBaseX + 24, rect.Bottom - 2);
        tail.Close();

        canvas.DrawPath(tail, fillPaint);
        canvas.DrawPath(path, fillPaint);
        canvas.DrawPath(tail, strokePaint);
        canvas.DrawPath(path, strokePaint);

        if (!string.IsNullOrWhiteSpace(ann.Text))
        {
            using var typeface = SKTypeface.FromFamilyName(ann.FontFamily, ann.Bold ? SKFontStyle.Bold : SKFontStyle.Normal);
            using var font = new SKFont(typeface, (float)Math.Max(10, ann.FontSize));
            using var textPaint = new SKPaint { Color = textColor, IsAntialias = true };
            canvas.DrawText(ann.Text, rect.Left + 14, rect.Top + font.Size + 10, font, textPaint);
        }
    }

    private static SKColor ParseSkColor(string hex, double opacity)
    {
        if (SKColor.TryParse(hex, out var c))
        {
            byte alpha = (byte)Math.Clamp(c.Alpha * opacity, 0, 255);
            return new SKColor(c.Red, c.Green, c.Blue, alpha);
        }
        return new SKColor(255, 45, 45, (byte)Math.Clamp(255 * opacity, 0, 255));
    }

    private static byte ClampByte(double v) => (byte)Math.Clamp((int)Math.Round(v), 0, 255);
}
