using ImageMagick;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class HistogramService
{
    /// <summary>
    /// Computes RGB + Luminance histograms and exact unique 24-bit color count in O(N) time.
    /// </summary>
    public HistogramData Compute(IMagickImage<byte> image)
    {
        var r = new int[256];
        var g = new int[256];
        var b = new int[256];
        var lum = new int[256];

        // 2^24 bits = 2 MB exact bitset for unique 24-bit RGB colors
        var seenColors = new byte[1 << 21];
        int uniqueColors = 0;

        using var clone = image.Clone();
        clone.Alpha(AlphaAction.Off);
        var bytes = clone.GetPixelsUnsafe().ToByteArray(PixelMapping.RGB)
            ?? Array.Empty<byte>();

        long totalPixels = bytes.Length / 3;
        long lumSum = 0;

        for (int i = 0; i + 2 < bytes.Length; i += 3)
        {
            byte rv = bytes[i];
            byte gv = bytes[i + 1];
            byte bv = bytes[i + 2];

            r[rv]++;
            g[gv]++;
            b[bv]++;

            int y = (int)(0.299 * rv + 0.587 * gv + 0.114 * bv);
            if (y > 255) y = 255;
            lum[y]++;
            lumSum += y;

            int rgbKey = (rv << 16) | (gv << 8) | bv;
            int byteIdx = rgbKey >> 3;
            byte mask = (byte)(1 << (rgbKey & 7));
            if ((seenColors[byteIdx] & mask) == 0)
            {
                seenColors[byteIdx] |= mask;
                uniqueColors++;
            }
        }

        int maxCount = 1;
        for (int i = 0; i < 256; i++)
        {
            if (r[i] > maxCount) maxCount = r[i];
            if (g[i] > maxCount) maxCount = g[i];
            if (b[i] > maxCount) maxCount = b[i];
            if (lum[i] > maxCount) maxCount = lum[i];
        }

        return new HistogramData
        {
            Red = r,
            Green = g,
            Blue = b,
            Luminance = lum,
            MaxCount = maxCount,
            UniqueColorCount = uniqueColors,
            TotalPixels = totalPixels,
            MeanLuminance = totalPixels > 0 ? lumSum / (double)totalPixels : 0
        };
    }
}
