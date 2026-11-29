namespace xImage.Core.Models;

public sealed class BatchConvertOptions
{
    public List<string> InputFiles { get; set; } = new();
    public string OutputDirectory { get; set; } = string.Empty;
    public string OutputFormat { get; set; } = "jpg"; // jpg, png, webp, bmp, tif, gif, pdf, jxl
    public int Quality { get; set; } = 90;
    public bool PreserveMetadata { get; set; } = true;
    public bool OverwriteExisting { get; set; } = false;

    // Optional resize
    public bool EnableResize { get; set; }
    public int ResizeWidth { get; set; } = 1920;
    public int ResizeHeight { get; set; } = 1080;
    public bool KeepAspectRatio { get; set; } = true;
    public ResampleAlgorithm ResampleAlgorithm { get; set; } = ResampleAlgorithm.Lanczos3;

    // Optional rotation / color / watermark
    public int RotateDegrees { get; set; } = 0; // 0, 90, 180, 270
    public bool Grayscale { get; set; }
    public bool Sepia { get; set; }
    public bool EnableWatermark { get; set; }
    public string WatermarkText { get; set; } = string.Empty;
    public double WatermarkOpacity { get; set; } = 0.5;

    // Optional rename template during conversion
    public bool EnableRename { get; set; }
    public string RenameTemplate { get; set; } = "$N";
    public int StartNumber { get; set; } = 1;
}

public sealed class BatchRenameOptions
{
    public List<string> InputFiles { get; set; } = new();
    public string Template { get; set; } = "Image_####"; // Supports #, $N (orig name), $Y/$M/$D (date), $W/$H
    public int StartNumber { get; set; } = 1;
    public int Step { get; set; } = 1;
    public string? SearchText { get; set; }
    public string? ReplaceText { get; set; }
    public bool CaseSensitiveSearch { get; set; }
    public RenameCaseMode CaseMode { get; set; } = RenameCaseMode.KeepOriginal;
}

public enum RenameCaseMode
{
    KeepOriginal = 0,
    Lowercase = 1,
    Uppercase = 2,
    TitleCase = 3
}

public sealed class BatchRenamePreviewItem
{
    public string OriginalPath { get; set; } = string.Empty;
    public string OriginalName { get; set; } = string.Empty;
    public string NewName { get; set; } = string.Empty;
    public string NewPath { get; set; } = string.Empty;
    public string Status { get; set; } = "Pending";
}

public sealed class BatchProgressReport
{
    public int Current { get; set; }
    public int Total { get; set; }
    public string CurrentFile { get; set; } = string.Empty;
    public string? ErrorMessage { get; set; }
    public double Percentage => Total <= 0 ? 0 : (Current * 100.0 / Total);
}

public sealed class BatchSummaryResult
{
    public int Succeeded { get; set; }
    public int Failed { get; set; }
    public int Skipped { get; set; }
    public List<string> Errors { get; set; } = new();
}
