using System.Collections.ObjectModel;
using System.IO;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using ImageMagick;
using xImage.App.Controls;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

public partial class FullScreenWindow : Window
{
    private List<string> _imagePaths;
    private int _currentIndex;
    private string _currentFolder;
    private ImageEditSession? _session;
    private int _frameIndex;
    private int _frameCount = 1;
    private readonly ObservableCollection<ImageItem> _stripItems = new();
    private bool _suppressStripSync;

    public event EventHandler<string>? FolderSwitched;
    public event EventHandler? ImageDeletedOrModified;

    public FullScreenWindow(
        List<string> imagePaths,
        int startIndex,
        string currentFolder,
        System.Drawing.Rectangle? targetMonitorBounds = null)
    {
        InitializeComponent();
        _imagePaths = new List<string>(imagePaths);
        _currentIndex = Math.Clamp(startIndex, 0, Math.Max(0, _imagePaths.Count - 1));
        _currentFolder = currentFolder;

        if (targetMonitorBounds.HasValue)
        {
            var b = targetMonitorBounds.Value;
            WindowStartupLocation = WindowStartupLocation.Manual;
            Left = b.Left;
            Top = b.Top;
            Width = b.Width;
            Height = b.Height;
            WindowState = WindowState.Normal;
        }
        else
        {
            if (App.Services.SettingsService.Settings.AlwaysShowTaskbarInFullScreen)
            {
                MaxHeight = SystemParameters.MaximizedPrimaryScreenHeight;
                MaxWidth = SystemParameters.MaximizedPrimaryScreenWidth;
            }
            WindowState = WindowState.Maximized;
        }

        StripList.ItemsSource = _stripItems;
        FsFolderBox.Text = _currentFolder;

        ViewerCanvas.RequestNextImage += (_, _) => NavigateRelative(1);
        ViewerCanvas.RequestPreviousImage += (_, _) => NavigateRelative(-1);
        ViewerCanvas.CloneOrHealApplied += (_, stroke) =>
        {
            if (_session == null) return;
            _session.CommitEdit(App.Services.ImageEditor.ApplyCloneOrHealStroke(_session.Current, stroke));
            RefreshSessionView();
        };
        ViewerCanvas.RedEyeRegionSelected += (_, rect) =>
        {
            if (_session == null) return;
            _session.CommitEdit(App.Services.ImageEditor.ApplyRedEyeRemoval(_session.Current, rect.X, rect.Y, rect.Width, rect.Height));
            RefreshSessionView();
        };

        PopulateThumbnailStrip();
        if (_imagePaths.Count > 0) LoadIndex(_currentIndex);
    }

    public void ShowImageByPath(string path)
    {
        int idx = _imagePaths.FindIndex(p => string.Equals(p, path, StringComparison.OrdinalIgnoreCase));
        if (idx >= 0) LoadIndex(idx);
        else
        {
            _imagePaths.Add(path);
            LoadIndex(_imagePaths.Count - 1);
        }
    }

    private void PopulateThumbnailStrip()
    {
        _stripItems.Clear();
        foreach (var path in _imagePaths)
        {
            _stripItems.Add(new ImageItem { FilePath = path });
        }

        _ = Task.Run(() =>
        {
            foreach (var item in _stripItems.ToList())
            {
                try
                {
                    var (thumb, _, _, _) = App.Services.ImageLoader.GenerateThumbnail(item.FilePath, 84, true);
                    Dispatcher.InvokeAsync(() => item.Thumbnail = thumb, System.Windows.Threading.DispatcherPriority.Background);
                }
                catch { }
            }
        });
    }

    private void LoadIndex(int index, int frameIndex = 0)
    {
        if (_imagePaths.Count == 0) return;
        _currentIndex = Math.Clamp(index, 0, _imagePaths.Count - 1);
        string path = _imagePaths[_currentIndex];

        try
        {
            _session?.Dispose();
            _frameCount = App.Services.ImageLoader.GetFrameCount(path);
            _frameIndex = Math.Clamp(frameIndex, 0, Math.Max(0, _frameCount - 1));

            using var loaded = App.Services.ImageLoader.LoadMagickImage(path, _frameIndex, App.Services.SettingsService.Settings.AutoRotateByExif);
            _session = new ImageEditSession(loaded, path);
            ViewerCanvas.ActiveTool = CanvasInteractionTool.View;

            RefreshSessionView();

            var ext = Path.GetExtension(path).ToLowerInvariant();
            if (_frameIndex == 0 && ext is ".gif" or ".webp" && _frameCount > 1)
            {
                var frames = App.Services.ImageLoader.LoadAnimatedFrames(path);
                if (frames.Count > 1) ViewerCanvas.StartAnimation(frames);
            }

            // Metadata & DB state
            var dbMeta = App.Services.DatabaseService.GetFileMeta(path);
            BtnFsTag.IsChecked = dbMeta.IsTagged;
            CmbFsRating.SelectedIndex = Math.Clamp(dbMeta.Rating, 0, 5);

            var meta = App.Services.Metadata.ReadMetadata(path);
            var lines = new List<string>
            {
                $"File: {Path.GetFileName(path)}",
                $"Dimensions: {meta.Width} × {meta.Height} ({meta.Format})",
                $"Size: {ImageItem.FormatFileSize(meta.FileSizeBytes)}"
            };
            if (!string.IsNullOrWhiteSpace(meta.CameraModel)) lines.Add($"Camera: {meta.CameraMake} {meta.CameraModel}".Trim());
            if (!string.IsNullOrWhiteSpace(meta.LensModel)) lines.Add($"Lens: {meta.LensModel}");
            if (!string.IsNullOrWhiteSpace(meta.ExposureTime) || !string.IsNullOrWhiteSpace(meta.FNumber))
                lines.Add($"Exposure: {meta.ExposureTime ?? "-"}  {meta.FNumber ?? ""}  ISO {meta.IsoSpeed ?? "-"}");
            if (!string.IsNullOrWhiteSpace(meta.FocalLength)) lines.Add($"Focal Length: {meta.FocalLength}");
            if (meta.DateTaken.HasValue) lines.Add($"Taken: {meta.DateTaken:yyyy-MM-dd HH:mm:ss}");
            if (!string.IsNullOrWhiteSpace(meta.GpsLocation)) lines.Add($"GPS: {meta.GpsLocation}");
            ExifSummaryText.Text = string.Join("\n", lines);
            FsCommentBox.Text = meta.JpegComment ?? string.Empty;
            FsCommentBox.IsEnabled = MetadataService.IsJpeg(path);

            _suppressStripSync = true;
            if (_currentIndex < _stripItems.Count)
            {
                StripList.SelectedIndex = _currentIndex;
                StripList.ScrollIntoView(_stripItems[_currentIndex]);
            }
            _suppressStripSync = false;
        }
        catch (Exception ex)
        {
            HudFilenameText.Text = $"Error loading {Path.GetFileName(path)}: {ex.Message}";
        }
    }

    private void RefreshSessionView()
    {
        if (_session == null) return;
        var bmp = ImageLoaderService.MagickImageToBitmapSource(_session.Current);
        ViewerCanvas.SetImage(bmp, fitToWindow: true);

        var hist = App.Services.Histogram.Compute(_session.Current);
        FsHistogram.SetHistogram(hist);

        string name = Path.GetFileName(_session.SourcePath ?? "");
        string dirty = _session.IsDirty ? " *" : "";
        string frameSuffix = _frameCount > 1 ? $"  [Page {_frameIndex + 1}/{_frameCount}]" : "";
        HudFilenameText.Text = $"[{_currentIndex + 1}/{_imagePaths.Count}]  {name}{dirty}  ({bmp.PixelWidth}×{bmp.PixelHeight}){frameSuffix}";
        FilenameHud.Visibility = App.Services.SettingsService.Settings.DisplayFilenameInFullScreen ? Visibility.Visible : Visibility.Collapsed;
        FsCounterText.Text = $"{_currentIndex + 1} / {_imagePaths.Count}";
    }

    private void NavigateRelative(int delta)
    {
        if (_imagePaths.Count == 0) return;
        int next = _currentIndex + delta;
        if (App.Services.SettingsService.Settings.WrapAroundNavigation)
            next = (next % _imagePaths.Count + _imagePaths.Count) % _imagePaths.Count;
        else
            next = Math.Clamp(next, 0, _imagePaths.Count - 1);
        LoadIndex(next);
    }

    // Four-edge fly-out panels (FastStone signature feature!)
    private void Window_MouseMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        var p = e.GetPosition(RootGrid);
        double w = RootGrid.ActualWidth;
        double h = RootGrid.ActualHeight;
        if (w <= 0 || h <= 0) return;

        bool showTop = p.Y <= 24 || (TopFlyout.Visibility == Visibility.Visible && p.Y <= 138);
        bool showLeft = p.X <= 22 || (LeftFlyout.Visibility == Visibility.Visible && p.X <= 225);
        bool showRight = p.X >= w - 22 || (RightFlyout.Visibility == Visibility.Visible && p.X >= w - 305);
        bool showBottom = p.Y >= h - 24 || (BottomFlyout.Visibility == Visibility.Visible && p.Y >= h - 78);

        TopFlyout.Visibility = showTop ? Visibility.Visible : Visibility.Collapsed;
        LeftFlyout.Visibility = showLeft && !showTop ? Visibility.Visible : Visibility.Collapsed;
        RightFlyout.Visibility = showRight && !showTop ? Visibility.Visible : Visibility.Collapsed;
        BottomFlyout.Visibility = showBottom ? Visibility.Visible : Visibility.Collapsed;
    }

    private void Window_PreviewKeyDown(object sender, System.Windows.Input.KeyEventArgs e)
    {
        if (Keyboard.FocusedElement is System.Windows.Controls.TextBox) return;
        bool ctrl = Keyboard.Modifiers.HasFlag(ModifierKeys.Control);

        if (ctrl && e.Key == Key.Z) { Undo_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.Y) { if (_session?.Redo() == true) RefreshSessionView(); e.Handled = true; return; }
        if (ctrl && e.Key == Key.S) { SaveEdits_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.D) { DrawBoard_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.PageUp && _frameCount > 1) { LoadIndex(_currentIndex, (_frameIndex - 1 + _frameCount) % _frameCount); e.Handled = true; return; }
        if (ctrl && e.Key == Key.PageDown && _frameCount > 1) { LoadIndex(_currentIndex, (_frameIndex + 1) % _frameCount); e.Handled = true; return; }

        switch (e.Key)
        {
            case Key.Escape:
            case Key.Enter:
            case Key.F11:
                Close(); e.Handled = true; break;
            case Key.Right:
            case Key.Space:
            case Key.PageDown:
                NavigateRelative(1); e.Handled = true; break;
            case Key.Left:
            case Key.Back:
            case Key.PageUp:
                NavigateRelative(-1); e.Handled = true; break;
            case Key.Home:
                LoadIndex(0); e.Handled = true; break;
            case Key.End:
                LoadIndex(_imagePaths.Count - 1); e.Handled = true; break;
            case Key.OemPlus:
            case Key.Add:
                ViewerCanvas.ZoomIn(); e.Handled = true; break;
            case Key.OemMinus:
            case Key.Subtract:
                ViewerCanvas.ZoomOut(); e.Handled = true; break;
            case Key.L:
                RotateLeft_Click(sender, e); e.Handled = true; break;
            case Key.R:
                RotateRight_Click(sender, e); e.Handled = true; break;
            case Key.H:
                FlipH_Click(sender, e); e.Handled = true; break;
            case Key.V:
                FlipV_Click(sender, e); e.Handled = true; break;
            case Key.X:
                Crop_Click(sender, e); e.Handled = true; break;
            case Key.E:
                ExternalEditor_Click(sender, e); e.Handled = true; break;
            case Key.S:
                Slideshow_Click(sender, e); e.Handled = true; break;
            case Key.Delete:
                Delete_Click(sender, e); e.Handled = true; break;
            case Key.Oem5:
                BtnFsTag.IsChecked = !(BtnFsTag.IsChecked == true);
                ToggleTag_Click(sender, e); e.Handled = true; break;
        }
    }

    private void StripList_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (_suppressStripSync || StripList.SelectedIndex < 0) return;
        LoadIndex(StripList.SelectedIndex);
    }

    private void FsSwitchFolder_Click(object sender, RoutedEventArgs e)
    {
        string dir = FsFolderBox.Text.Trim();
        if (!Directory.Exists(dir)) return;
        SwitchFolder(dir);
    }

    private void FsBrowseFolder_Click(object sender, RoutedEventArgs e)
    {
        using var dlg = new System.Windows.Forms.FolderBrowserDialog { InitialDirectory = _currentFolder };
        if (dlg.ShowDialog() == System.Windows.Forms.DialogResult.OK) SwitchFolder(dlg.SelectedPath);
    }

    private void SwitchFolder(string newFolder)
    {
        _currentFolder = newFolder;
        FsFolderBox.Text = newFolder;
        _imagePaths = Directory.EnumerateFiles(newFolder).Where(ImageLoaderService.IsSupportedFile).OrderBy(f => f).ToList();
        PopulateThumbnailStrip();
        if (_imagePaths.Count > 0) LoadIndex(0);
        FolderSwitched?.Invoke(this, newFolder);
    }

    private void SaveEdits_Click(object sender, RoutedEventArgs e)
    {
        if (_session?.SourcePath == null) return;
        var s = App.Services.SettingsService.Settings;
        ImageLoaderService.SaveMagickImage(_session.Current, _session.SourcePath, s.DefaultJpegQuality, s.PreserveExifOnSave);
        _session.MarkSaved();
        RefreshSessionView();
        ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
    }

    private void SaveAs_Click(object sender, RoutedEventArgs e)
    {
        if (_session == null) return;
        var win = new SaveAsPreviewWindow(_session.Current, _session.SourcePath) { Owner = this };
        if (win.ShowDialog() == true) ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
    }

    private void Undo_Click(object sender, RoutedEventArgs e) { if (_session?.Undo() == true) RefreshSessionView(); }
    private void Resize_Click(object sender, RoutedEventArgs e) { if (_session == null) return; var w = new ResizeWindow(_session.Current) { Owner = this }; if (w.ShowDialog() == true && w.ResultImage != null) { _session.CommitEdit(w.ResultImage); RefreshSessionView(); } }
    private void Crop_Click(object sender, RoutedEventArgs e) { if (_session == null) return; var w = new CropWindow(_session.Current) { Owner = this }; if (w.ShowDialog() == true && w.CroppedImage != null) { _session.CommitEdit(w.CroppedImage); RefreshSessionView(); } }
    private void DrawBoard_Click(object sender, RoutedEventArgs e) { if (_session == null) return; var w = new DrawBoardWindow(_session.Current) { Owner = this }; if (w.ShowDialog() == true && w.RenderedImage != null) { _session.CommitEdit(w.RenderedImage); RefreshSessionView(); } }
    private void RotateLeft_Click(object sender, RoutedEventArgs e) { if (_session == null) return; _session.CommitEdit(App.Services.ImageEditor.Rotate(_session.Current, -90)); RefreshSessionView(); }
    private void RotateRight_Click(object sender, RoutedEventArgs e) { if (_session == null) return; _session.CommitEdit(App.Services.ImageEditor.Rotate(_session.Current, 90)); RefreshSessionView(); }
    private void FlipH_Click(object sender, RoutedEventArgs e) { if (_session == null) return; _session.CommitEdit(App.Services.ImageEditor.FlipHorizontal(_session.Current)); RefreshSessionView(); }
    private void FlipV_Click(object sender, RoutedEventArgs e) { if (_session == null) return; _session.CommitEdit(App.Services.ImageEditor.FlipVertical(_session.Current)); RefreshSessionView(); }
    private void AdjustColors_Click(object sender, RoutedEventArgs e) { if (_session == null) return; var w = new AdjustEffectsWindow(_session.Current, 0) { Owner = this }; if (w.ShowDialog() == true && w.ResultImage != null) { _session.CommitEdit(w.ResultImage); RefreshSessionView(); } }
    private void SpecialEffects_Click(object sender, RoutedEventArgs e) { if (_session == null) return; var w = new AdjustEffectsWindow(_session.Current, 5) { Owner = this }; if (w.ShowDialog() == true && w.ResultImage != null) { _session.CommitEdit(w.ResultImage); RefreshSessionView(); } }
    private void RedEye_Click(object sender, RoutedEventArgs e) => ViewerCanvas.ActiveTool = CanvasInteractionTool.RedEyeRemoval;
    private void CloneStamp_Click(object sender, RoutedEventArgs e) => ViewerCanvas.ActiveTool = CanvasInteractionTool.CloneStamp;
    private void HealingBrush_Click(object sender, RoutedEventArgs e) => ViewerCanvas.ActiveTool = CanvasInteractionTool.HealingBrush;

    private void ExternalEditor_Click(object sender, RoutedEventArgs e)
    {
        if (_session?.SourcePath == null) return;
        var ed = App.Services.SettingsService.Settings.ExternalEditors.FirstOrDefault();
        if (ed != null) App.Services.ExternalEditor.LaunchEditor(ed, _session.SourcePath);
    }

    private void CopyToFolder_Click(object sender, RoutedEventArgs e) => TransferCurrent(copy: true);
    private void MoveToFolder_Click(object sender, RoutedEventArgs e) => TransferCurrent(copy: false);

    private void TransferCurrent(bool copy)
    {
        if (_session?.SourcePath == null) return;
        using var dlg = new System.Windows.Forms.FolderBrowserDialog { InitialDirectory = _currentFolder };
        if (dlg.ShowDialog() != System.Windows.Forms.DialogResult.OK) return;
        string dest = Path.Combine(dlg.SelectedPath, Path.GetFileName(_session.SourcePath));
        if (copy) File.Copy(_session.SourcePath, dest, true);
        else
        {
            File.Move(_session.SourcePath, dest, true);
            _imagePaths.RemoveAt(_currentIndex);
            ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
            if (_imagePaths.Count == 0) Close();
            else LoadIndex(Math.Min(_currentIndex, _imagePaths.Count - 1));
        }
    }

    private void SaveComment_Click(object sender, RoutedEventArgs e)
    {
        if (_session?.SourcePath == null || !MetadataService.IsJpeg(_session.SourcePath)) return;
        App.Services.Metadata.WriteJpegCommentLossless(_session.SourcePath, FsCommentBox.Text);
        System.Windows.MessageBox.Show("JPEG comment saved losslessly.", "xImage");
    }

    private void First_Click(object sender, RoutedEventArgs e) => LoadIndex(0);
    private void Prev_Click(object sender, RoutedEventArgs e) => NavigateRelative(-1);
    private void Next_Click(object sender, RoutedEventArgs e) => NavigateRelative(1);
    private void Last_Click(object sender, RoutedEventArgs e) => LoadIndex(_imagePaths.Count - 1);
    private void Fit_Click(object sender, RoutedEventArgs e) => ViewerCanvas.FitToWindow();
    private void ActualSize_Click(object sender, RoutedEventArgs e) => ViewerCanvas.SetActualSize();
    private void ZoomIn_Click(object sender, RoutedEventArgs e) => ViewerCanvas.ZoomIn();
    private void ZoomOut_Click(object sender, RoutedEventArgs e) => ViewerCanvas.ZoomOut();

    private void ToggleTag_Click(object sender, RoutedEventArgs e)
    {
        if (_session?.SourcePath == null) return;
        App.Services.DatabaseService.SetTagged(_session.SourcePath, BtnFsTag.IsChecked == true);
        ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
    }

    private void CmbFsRating_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (!IsLoaded || _session?.SourcePath == null || CmbFsRating.SelectedIndex < 0) return;
        App.Services.DatabaseService.SetRating(_session.SourcePath, CmbFsRating.SelectedIndex);
        ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
    }

    private void Slideshow_Click(object sender, RoutedEventArgs e)
    {
        var ss = new SlideshowWindow(_imagePaths) { Owner = this };
        ss.ShowDialog();
    }

    private void Delete_Click(object sender, RoutedEventArgs e)
    {
        if (_session?.SourcePath == null) return;
        if (System.Windows.MessageBox.Show($"Delete {Path.GetFileName(_session.SourcePath)}?", "Confirm Delete", MessageBoxButton.YesNo, MessageBoxImage.Warning) != MessageBoxResult.Yes)
            return;

        string target = _session.SourcePath;
        _session.Dispose();
        _session = null;
        try { File.Delete(target); } catch { }
        _imagePaths.RemoveAt(_currentIndex);
        PopulateThumbnailStrip();
        ImageDeletedOrModified?.Invoke(this, EventArgs.Empty);
        if (_imagePaths.Count == 0) Close();
        else LoadIndex(Math.Min(_currentIndex, _imagePaths.Count - 1));
    }

    private void CloseFs_Click(object sender, RoutedEventArgs e) => Close();
    private void TerminateApp_Click(object sender, RoutedEventArgs e) => System.Windows.Application.Current.Shutdown();

    protected override void OnClosed(EventArgs e)
    {
        _session?.Dispose();
        base.OnClosed(e);
    }
}
