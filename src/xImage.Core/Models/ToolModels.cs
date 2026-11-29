namespace xImage.Core.Models;

public sealed class SlideshowTransitionInfo
{
    public int Id { get; init; }
    public string Name { get; init; } = string.Empty;
    public string Category { get; init; } = string.Empty;
    public string EffectKind { get; init; } = string.Empty;
    public double AngleDegrees { get; init; }
    public int Segments { get; init; } = 1;
    public bool Reverse { get; init; }
}

public sealed class SlideshowOptions
{
    public List<string> ImagePaths { get; set; } = new();
    public double IntervalSeconds { get; set; } = 4.0;
    public double TransitionDurationSeconds { get; set; } = 0.75;
    public bool RandomTransition { get; set; } = true;
    public int SelectedTransitionId { get; set; } = 1;
    public bool Loop { get; set; } = true;
    public bool ShuffleOrder { get; set; } = false;
    public bool ShowFilename { get; set; } = true;
    public bool FadeInOutMusic { get; set; } = true;
    public double MusicVolume { get; set; } = 0.75;
    public List<string> MusicFiles { get; set; } = new(); // MP3, WMA, WAV, FLAC, M4A
}

public sealed class HistogramData
{
    public int[] Red { get; init; } = new int[256];
    public int[] Green { get; init; } = new int[256];
    public int[] Blue { get; init; } = new int[256];
    public int[] Luminance { get; init; } = new int[256];
    public int MaxCount { get; init; }
    public int UniqueColorCount { get; init; }
    public long TotalPixels { get; init; }
    public double MeanLuminance { get; init; }
}

public sealed class MetadataEntry
{
    public string Group { get; init; } = string.Empty;
    public string Name { get; init; } = string.Empty;
    public string Value { get; init; } = string.Empty;
}

public sealed class ImageMetadataInfo
{
    public string FilePath { get; init; } = string.Empty;
    public int Width { get; init; }
    public int Height { get; init; }
    public long FileSizeBytes { get; init; }
    public string Format { get; init; } = string.Empty;
    public string ColorSpace { get; init; } = string.Empty;
    public int BitsPerPixel { get; init; }
    public string? CameraMake { get; init; }
    public string? CameraModel { get; init; }
    public string? LensModel { get; init; }
    public string? ExposureTime { get; init; }
    public string? FNumber { get; init; }
    public string? IsoSpeed { get; init; }
    public string? FocalLength { get; init; }
    public DateTime? DateTaken { get; init; }
    public string? GpsLocation { get; init; }
    public string? JpegComment { get; set; }
    public List<MetadataEntry> AllEntries { get; init; } = new();
}

public sealed class ContactSheetOptions
{
    public List<string> ImagePaths { get; set; } = new();
    public int Columns { get; set; } = 4;
    public int Rows { get; set; } = 5;
    public int PageWidthPx { get; set; } = 2480;   // A4 @ 300 DPI
    public int PageHeightPx { get; set; } = 3508;
    public int MarginPx { get; set; } = 80;
    public int SpacingPx { get; set; } = 36;
    public string BackgroundColorHex { get; set; } = "#FFFFFF";
    public string TextColorHex { get; set; } = "#222222";
    public string HeaderText { get; set; } = "Contact Sheet";
    public string FooterText { get; set; } = "Created with xImage";
    public bool ShowFilenames { get; set; } = true;
    public bool ShowDimensions { get; set; } = true;
    public bool DropShadow { get; set; } = true;
}

public sealed class MontageOptions
{
    public List<string> ImagePaths { get; set; } = new();
    public int CanvasWidth { get; set; } = 1920;
    public int CanvasHeight { get; set; } = 1080;
    public string BackgroundColorHex { get; set; } = "#1B1E26";
    public int PhotoFrameWidth { get; set; } = 14;
    public string PhotoFrameColorHex { get; set; } = "#FFFFFF";
    public bool RandomTilt { get; set; } = true;
    public double MaxTiltDegrees { get; set; } = 12.0;
    public bool DropShadow { get; set; } = true;
    public int Seed { get; set; } = 42;
}

public sealed class PrintLayoutOptions
{
    public List<string> ImagePaths { get; set; } = new();
    public bool Landscape { get; set; } = false;
    public int Columns { get; set; } = 1;
    public int Rows { get; set; } = 1;
    public double MarginInches { get; set; } = 0.5;
    public bool FitToCell { get; set; } = true;
    public bool PrintFilename { get; set; } = false;
    public string HeaderText { get; set; } = string.Empty;
    public string FooterText { get; set; } = string.Empty;
    public int Copies { get; set; } = 1;
}

public sealed class EmailExportOptions
{
    public List<string> ImagePaths { get; set; } = new();
    public int MaxDimensionPx { get; set; } = 1600;
    public int JpegQuality { get; set; } = 82;
    public bool CreateZipArchive { get; set; } = false;
    public string OutputDirectory { get; set; } = string.Empty;
}

public enum ScreenCaptureMode
{
    FullScreen,
    ActiveWindow,
    RectangularRegion,
    FreehandRegion,
    AllMonitors
}

public sealed class UpdateReleaseInfo
{
    public string TagName { get; init; } = string.Empty;
    public Version Version { get; init; } = new(0, 0, 0);
    public string Title { get; init; } = string.Empty;
    public string ReleaseNotes { get; init; } = string.Empty;
    public string HtmlUrl { get; init; } = string.Empty;
    public string? AssetDownloadUrl { get; init; }
    public string? AssetFileName { get; init; }
    public long AssetSizeBytes { get; init; }
    public DateTime PublishedAtUtc { get; init; }
    public bool IsUpdateAvailable { get; init; }
}
