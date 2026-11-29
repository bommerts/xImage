using System.Globalization;
using System.IO;
using System.Text;
using ImageMagick;
using MetadataExtractor;
using MetadataExtractor.Formats.Exif;
using MetadataExtractor.Formats.Jpeg;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class MetadataService
{
    public ImageMetadataInfo ReadMetadata(string filePath)
    {
        var fi = new FileInfo(filePath);
        int width = 0, height = 0, bpp = 0;
        string format = Path.GetExtension(filePath).TrimStart('.').ToUpperInvariant();
        string colorSpace = string.Empty;
        string? comment = null;

        try
        {
            var info = new MagickImageInfo(filePath);
            width = (int)info.Width;
            height = (int)info.Height;
            format = info.Format.ToString();
            colorSpace = info.ColorSpace.ToString();
        }
        catch
        {
            // Continue with MetadataExtractor
        }

        var entries = new List<MetadataEntry>();
        string? make = null, model = null, lens = null, exposure = null, fNumber = null, iso = null, focal = null, gps = null;
        DateTime? dateTaken = null;

        try
        {
            var directories = ImageMetadataReader.ReadMetadata(filePath);
            foreach (var dir in directories)
            {
                foreach (var tag in dir.Tags)
                {
                    if (!string.IsNullOrWhiteSpace(tag.Description))
                    {
                        entries.Add(new MetadataEntry
                        {
                            Group = dir.Name,
                            Name = tag.Name,
                            Value = tag.Description
                        });
                    }
                }
            }

            var ifd0 = directories.OfType<ExifIfd0Directory>().FirstOrDefault();
            var subIfd = directories.OfType<ExifSubIfdDirectory>().FirstOrDefault();
            var gpsDir = directories.OfType<GpsDirectory>().FirstOrDefault();
            var commentDir = directories.OfType<JpegCommentDirectory>().FirstOrDefault();

            make = ifd0?.GetDescription(ExifDirectoryBase.TagMake);
            model = ifd0?.GetDescription(ExifDirectoryBase.TagModel);
            lens = subIfd?.GetDescription(ExifDirectoryBase.TagLensModel);
            exposure = subIfd?.GetDescription(ExifDirectoryBase.TagExposureTime);
            fNumber = subIfd?.GetDescription(ExifDirectoryBase.TagFNumber);
            iso = subIfd?.GetDescription(ExifDirectoryBase.TagIsoEquivalent);
            focal = subIfd?.GetDescription(ExifDirectoryBase.TagFocalLength);
            comment = commentDir?.GetDescription(JpegCommentDirectory.TagComment);

            if (subIfd?.TryGetDateTime(ExifDirectoryBase.TagDateTimeOriginal, out var dt) == true)
            {
                dateTaken = dt;
            }
            else if (ifd0?.TryGetDateTime(ExifDirectoryBase.TagDateTime, out var dt2) == true)
            {
                dateTaken = dt2;
            }

            var geo = gpsDir?.GetGeoLocation();
            if (geo != null && !geo.IsZero)
            {
                gps = string.Format(CultureInfo.InvariantCulture, "{0:F5}, {1:F5}", geo.Latitude, geo.Longitude);
            }
        }
        catch
        {
            // Non-EXIF or unsupported format metadata is optional
        }

        if (comment == null && IsJpeg(filePath))
        {
            comment = ReadJpegCommentLossless(filePath);
        }

        return new ImageMetadataInfo
        {
            FilePath = filePath,
            Width = width,
            Height = height,
            FileSizeBytes = fi.Exists ? fi.Length : 0,
            Format = format,
            ColorSpace = colorSpace,
            BitsPerPixel = bpp > 0 ? bpp : 24,
            CameraMake = make,
            CameraModel = model,
            LensModel = lens,
            ExposureTime = exposure,
            FNumber = fNumber,
            IsoSpeed = iso,
            FocalLength = focal,
            DateTaken = dateTaken,
            GpsLocation = gps,
            JpegComment = comment,
            AllEntries = entries
        };
    }

    public static bool IsJpeg(string filePath)
    {
        var ext = Path.GetExtension(filePath).ToLowerInvariant();
        return ext is ".jpg" or ".jpeg" or ".jpe" or ".jfif";
    }

    /// <summary>
    /// Reads JPEG COM (0xFFFE) comment marker directly without decoding pixels.
    /// </summary>
    public string? ReadJpegCommentLossless(string jpegPath)
    {
        if (!File.Exists(jpegPath)) return null;
        var bytes = File.ReadAllBytes(jpegPath);
        if (bytes.Length < 4 || bytes[0] != 0xFF || bytes[1] != 0xD8) return null;

        int pos = 2;
        while (pos + 4 <= bytes.Length)
        {
            if (bytes[pos] != 0xFF) break;
            while (pos < bytes.Length && bytes[pos] == 0xFF) pos++;
            if (pos >= bytes.Length) break;

            byte marker = bytes[pos++];
            if (marker == 0xDA || marker == 0xD9) break; // SOS or EOI
            if (marker >= 0xD0 && marker <= 0xD7) continue; // RSTn

            if (pos + 2 > bytes.Length) break;
            int segLen = (bytes[pos] << 8) | bytes[pos + 1];
            if (segLen < 2 || pos + segLen > bytes.Length) break;

            if (marker == 0xFE) // COM marker
            {
                return Encoding.UTF8.GetString(bytes, pos + 2, segLen - 2);
            }

            pos += segLen;
        }
        return null;
    }

    /// <summary>
    /// Writes or updates the JPEG COM (0xFFFE) comment segment losslessly (zero recompression!).
    /// </summary>
    public void WriteJpegCommentLossless(string jpegPath, string comment)
    {
        if (!IsJpeg(jpegPath))
            throw new NotSupportedException("JPEG comments can only be written to JPEG files.");

        var bytes = File.ReadAllBytes(jpegPath);
        if (bytes.Length < 4 || bytes[0] != 0xFF || bytes[1] != 0xD8)
            throw new InvalidDataException("Not a valid JPEG file.");

        using var ms = new MemoryStream(bytes.Length + 256);
        ms.WriteByte(0xFF);
        ms.WriteByte(0xD8);

        int pos = 2;
        bool commentWritten = false;

        void WriteCommentSegment()
        {
            if (commentWritten || string.IsNullOrEmpty(comment)) return;
            var commentBytes = Encoding.UTF8.GetBytes(comment);
            int maxLen = Math.Min(commentBytes.Length, 65533);
            int segLen = maxLen + 2;
            ms.WriteByte(0xFF);
            ms.WriteByte(0xFE);
            ms.WriteByte((byte)((segLen >> 8) & 0xFF));
            ms.WriteByte((byte)(segLen & 0xFF));
            ms.Write(commentBytes, 0, maxLen);
            commentWritten = true;
        }

        while (pos < bytes.Length)
        {
            if (bytes[pos] != 0xFF)
            {
                WriteCommentSegment();
                ms.Write(bytes, pos, bytes.Length - pos);
                break;
            }

            int markerStart = pos;
            while (pos < bytes.Length && bytes[pos] == 0xFF) pos++;
            if (pos >= bytes.Length)
            {
                ms.Write(bytes, markerStart, bytes.Length - markerStart);
                break;
            }

            byte marker = bytes[pos++];
            if (marker == 0xDA || marker == 0xD9) // SOS or EOI: inject comment right before scan data
            {
                WriteCommentSegment();
                ms.Write(bytes, markerStart, bytes.Length - markerStart);
                break;
            }

            if (marker >= 0xD0 && marker <= 0xD7)
            {
                ms.Write(bytes, markerStart, pos - markerStart);
                continue;
            }

            if (pos + 2 > bytes.Length)
            {
                ms.Write(bytes, markerStart, bytes.Length - markerStart);
                break;
            }

            int segLen = (bytes[pos] << 8) | bytes[pos + 1];
            int totalSegEnd = pos + segLen;
            if (segLen < 2 || totalSegEnd > bytes.Length)
            {
                ms.Write(bytes, markerStart, bytes.Length - markerStart);
                break;
            }

            if (marker == 0xFE)
            {
                // Replace existing COM segment
                WriteCommentSegment();
            }
            else
            {
                ms.Write(bytes, markerStart, totalSegEnd - markerStart);
            }

            pos = totalSegEnd;
        }

        File.WriteAllBytes(jpegPath, ms.ToArray());
    }
}
