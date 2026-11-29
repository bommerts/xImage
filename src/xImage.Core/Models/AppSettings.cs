namespace xImage.Core.Models;

public enum ThemeMode
{
    System = 0,
    Light = 1,
    Dark = 2
}

public enum EffectiveTheme
{
    Light = 0,
    Dark = 1
}

public enum MouseWheelAction
{
    Zoom = 0,
    NextPreviousImage = 1,
    Scroll = 2
}

public enum MagnifierShape
{
    Square = 0,
    Circle = 1
}

public enum DualMonitorMode
{
    Single = 0,
    SecondaryFullScreenPreview = 1
}

public enum SortField
{
    Name = 0,
    DateModified = 1,
    DateTaken = 2,
    Size = 3,
    Type = 4,
    Rating = 5,
    CustomOrder = 6
}

public sealed class ExternalEditorEntry
{
    public string Name { get; set; } = string.Empty;
    public string ExecutablePath { get; set; } = string.Empty;
    public string ArgumentsTemplate { get; set; } = "\"{file}\"";
}

public sealed class AppSettings
{
    // Appearance: Light, Dark, Follow System (default: Follow System)
    public ThemeMode ThemeMode { get; set; } = ThemeMode.System;

    // Auto-Update via GitHub Releases
    public bool AutoUpdateEnabled { get; set; } = true;
    public string GitHubOwner { get; set; } = "bommerts";
    public string GitHubRepo { get; set; } = "xImage";
    public int AutoUpdateCheckIntervalHours { get; set; } = 24;
    public DateTime? LastUpdateCheckUtc { get; set; }
    public string? SkippedVersion { get; set; }

    // Browser & Thumbnails
    public int ThumbnailSize { get; set; } = 160;
    public bool ShowFoldersInBrowser { get; set; } = true;
    public bool ShowHiddenFiles { get; set; } = false;
    public bool ShowFilenameUnderThumbnail { get; set; } = true;
    public SortField SortField { get; set; } = SortField.Name;
    public bool SortDescending { get; set; } = false;
    public string LastFolder { get; set; } = Environment.GetFolderPath(Environment.SpecialFolder.MyPictures);
    public List<string> FavoriteFolders { get; set; } = new();

    // Viewer & Interaction
    public MouseWheelAction MouseWheelAction { get; set; } = MouseWheelAction.Zoom;
    public bool SingleClickActualSizeToggle { get; set; } = true;
    public bool AutoRotateByExif { get; set; } = true;
    public bool SmoothScaling { get; set; } = true;
    public bool DisplayFilenameInFullScreen { get; set; } = true;
    public bool AlwaysShowTaskbarInFullScreen { get; set; } = false;
    public bool WrapAroundNavigation { get; set; } = true;

    // One-Click Magnifier
    public bool MagnifierEnabled { get; set; } = true;
    public int MagnifierSize { get; set; } = 320;
    public double MagnifierZoom { get; set; } = 2.5;
    public MagnifierShape MagnifierShape { get; set; } = MagnifierShape.Square;

    // Multi-Monitor & Instances
    public DualMonitorMode DualMonitorMode { get; set; } = DualMonitorMode.Single;
    public bool AllowDualInstances { get; set; } = true;

    // Save & JPEG Defaults
    public int DefaultJpegQuality { get; set; } = 90;
    public bool UseOriginalJpegQualityIfPossible { get; set; } = true;
    public bool PreserveExifOnSave { get; set; } = true;
    public ResampleAlgorithm DefaultResampleAlgorithm { get; set; } = ResampleAlgorithm.Lanczos3;

    // External Editors (hotkey E launches index 0, Alt+1..9 launches index 0..8)
    public List<ExternalEditorEntry> ExternalEditors { get; set; } = new()
    {
        new ExternalEditorEntry
        {
            Name = "Microsoft Paint",
            ExecutablePath = "mspaint.exe",
            ArgumentsTemplate = "\"{file}\""
        }
    };

    // Portable mode & database
    public bool PortableMode { get; set; } = false;
    public string? CustomDatabasePath { get; set; }
}
