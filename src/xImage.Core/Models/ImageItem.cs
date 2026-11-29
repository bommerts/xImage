using System.ComponentModel;
using System.IO;
using System.Runtime.CompilerServices;
using System.Windows.Media.Imaging;

namespace xImage.Core.Models;

public sealed class ImageItem : INotifyPropertyChanged
{
    private bool _isTagged;
    private int _rating;
    private int _width;
    private int _height;
    private int _frameCount = 1;
    private BitmapSource? _thumbnail;
    private string? _cameraModel;
    private DateTime? _dateTaken;
    private string? _jpegComment;
    private int _customOrder;

    public string FilePath { get; set; } = string.Empty;
    public string FileName => Path.GetFileName(FilePath);
    public string Extension => Path.GetExtension(FilePath).ToLowerInvariant();
    public string DirectoryPath => Path.GetDirectoryName(FilePath) ?? string.Empty;
    public bool IsFolder { get; set; }
    public long FileSizeBytes { get; set; }
    public DateTime CreatedUtc { get; set; }
    public DateTime ModifiedUtc { get; set; }

    public int Width
    {
        get => _width;
        set { if (_width != value) { _width = value; OnPropertyChanged(); OnPropertyChanged(nameof(DimensionsText)); } }
    }

    public int Height
    {
        get => _height;
        set { if (_height != value) { _height = value; OnPropertyChanged(); OnPropertyChanged(nameof(DimensionsText)); } }
    }

    public int FrameCount
    {
        get => _frameCount;
        set { if (_frameCount != value) { _frameCount = value; OnPropertyChanged(); } }
    }

    public bool IsTagged
    {
        get => _isTagged;
        set { if (_isTagged != value) { _isTagged = value; OnPropertyChanged(); } }
    }

    public int Rating
    {
        get => _rating;
        set
        {
            var clamped = Math.Clamp(value, 0, 5);
            if (_rating != clamped)
            {
                _rating = clamped;
                OnPropertyChanged();
                OnPropertyChanged(nameof(RatingStars));
            }
        }
    }

    public string RatingStars => _rating <= 0 ? string.Empty : new string('★', _rating);

    public BitmapSource? Thumbnail
    {
        get => _thumbnail;
        set { if (!ReferenceEquals(_thumbnail, value)) { _thumbnail = value; OnPropertyChanged(); } }
    }

    public string? CameraModel
    {
        get => _cameraModel;
        set { if (_cameraModel != value) { _cameraModel = value; OnPropertyChanged(); } }
    }

    public DateTime? DateTaken
    {
        get => _dateTaken;
        set { if (_dateTaken != value) { _dateTaken = value; OnPropertyChanged(); } }
    }

    public string? JpegComment
    {
        get => _jpegComment;
        set { if (_jpegComment != value) { _jpegComment = value; OnPropertyChanged(); } }
    }

    public int CustomOrder
    {
        get => _customOrder;
        set { if (_customOrder != value) { _customOrder = value; OnPropertyChanged(); } }
    }

    public string DimensionsText => Width > 0 && Height > 0 ? $"{Width} × {Height}" : string.Empty;

    public string FileSizeText => FormatFileSize(FileSizeBytes);

    public static string FormatFileSize(long bytes)
    {
        if (bytes < 1024) return $"{bytes} B";
        if (bytes < 1024 * 1024) return $"{bytes / 1024.0:0.0} KB";
        if (bytes < 1024L * 1024 * 1024) return $"{bytes / (1024.0 * 1024.0):0.00} MB";
        return $"{bytes / (1024.0 * 1024.0 * 1024.0):0.00} GB";
    }

    public event PropertyChangedEventHandler? PropertyChanged;

    private void OnPropertyChanged([CallerMemberName] string? propertyName = null) =>
        PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
}
