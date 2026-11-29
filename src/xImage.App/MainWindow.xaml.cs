using System.Collections.ObjectModel;
using System.ComponentModel;
using System.Diagnostics;
using System.IO;
using System.Runtime.CompilerServices;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using ImageMagick;
using xImage.App.Controls;
using xImage.App.Views;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App;

public partial class MainWindow : Window, INotifyPropertyChanged
{
    private readonly List<ImageItem> _allFolderItems = new();
    private readonly ObservableCollection<ImageItem> _visibleItems = new();
    private CancellationTokenSource? _thumbLoadCts;
    private ImageEditSession? _currentSession;
    private int _currentFrameIndex;
    private int _currentFrameCount = 1;
    private string _currentFolder = string.Empty;
    private string? _customTreeRoot;
    private double _thumbCardWidth = 176;
    private double _thumbImageHeight = 148;
    private System.Windows.Point _dragStartPoint;
    private UpdateReleaseInfo? _pendingUpdate;
    private FullScreenWindow? _secondaryMonitorWindow;

    public double ThumbCardWidth
    {
        get => _thumbCardWidth;
        set { if (Math.Abs(_thumbCardWidth - value) > 0.1) { _thumbCardWidth = value; OnPropertyChanged(); } }
    }

    public double ThumbImageHeight
    {
        get => _thumbImageHeight;
        set { if (Math.Abs(_thumbImageHeight - value) > 0.1) { _thumbImageHeight = value; OnPropertyChanged(); } }
    }

    public MainWindow(string? startupPath = null)
    {
        InitializeComponent();
        DataContext = this;
        App.AttachWindowTheme(this);

        ThumbnailList.ItemsSource = _visibleItems;

        PreviewCanvas.RequestNextImage += (_, _) => SelectRelativeImage(1);
        PreviewCanvas.RequestPreviousImage += (_, _) => SelectRelativeImage(-1);
        PreviewCanvas.CloneOrHealApplied += PreviewCanvas_CloneOrHealApplied;
        PreviewCanvas.RedEyeRegionSelected += PreviewCanvas_RedEyeRegionSelected;

        var settings = App.Services.SettingsService.Settings;
        ThumbSizeSlider.Value = Math.Clamp(settings.ThumbnailSize, 96, 300);
        UpdateThumbDimensions(ThumbSizeSlider.Value);
        MenuShowFolders.IsChecked = settings.ShowFoldersInBrowser;
        MenuDualMonitor.IsChecked = settings.DualMonitorMode == DualMonitorMode.SecondaryFullScreenPreview;
        BtnSortDesc.IsChecked = settings.SortDescending;
        BtnSortDesc.Content = settings.SortDescending ? "↓ Desc" : "↑ Asc";

        SyncThemeMenuAndBadges();
        RebuildFavoritesMenu();
        RebuildFolderTree(null);
        StatusPortableBadge.Text = App.Services.SettingsService.IsPortableActive ? "PORTABLE" : "";

        App.Services.ThemeService.EffectiveThemeChanged += (_, _) =>
        {
            Dispatcher.Invoke(SyncThemeMenuAndBadges);
        };

        // Determine startup directory/file
        string initialFolder = settings.LastFolder;
        string? fileToSelect = null;

        if (!string.IsNullOrWhiteSpace(startupPath))
        {
            if (File.Exists(startupPath))
            {
                initialFolder = Path.GetDirectoryName(startupPath) ?? initialFolder;
                fileToSelect = startupPath;
            }
            else if (Directory.Exists(startupPath))
            {
                initialFolder = startupPath;
            }
        }

        if (!Directory.Exists(initialFolder))
        {
            initialFolder = Environment.GetFolderPath(Environment.SpecialFolder.MyPictures);
        }

        NavigateToFolder(initialFolder, fileToSelect);
    }

    private void UpdateThumbDimensions(double size)
    {
        ThumbCardWidth = size + 18;
        ThumbImageHeight = Math.Max(72, size - 14);
    }

    private void SyncThemeMenuAndBadges()
    {
        var mode = App.Services.ThemeService.CurrentMode;
        var eff = App.Services.ThemeService.CurrentEffectiveTheme;
        MenuThemeSystem.IsChecked = mode == ThemeMode.System;
        MenuThemeLight.IsChecked = mode == ThemeMode.Light;
        MenuThemeDark.IsChecked = mode == ThemeMode.Dark;

        BtnThemeCycle.Content = mode switch
        {
            ThemeMode.Light => "☀ Light",
            ThemeMode.Dark => "🌙 Dark",
            _ => "🌗 System"
        };

        StatusThemeBadge.Text = mode == ThemeMode.System
            ? $"Theme: Follow System ({eff})"
            : $"Theme: {mode}";
    }

    #region Folder Tree & Navigation

    private void RebuildFolderTree(string? customRoot)
    {
        _customTreeRoot = customRoot;
        FolderTree.Items.Clear();

        if (!string.IsNullOrWhiteSpace(customRoot) && Directory.Exists(customRoot))
        {
            FolderTree.Items.Add(CreateDirectoryTreeNode(customRoot, Path.GetFileName(customRoot) is { Length: > 0 } n ? n : customRoot));
            return;
        }

        // Quick Access folders
        var quickRoots = new (string Label, string Path)[]
        {
            ("🖼 Pictures", Environment.GetFolderPath(Environment.SpecialFolder.MyPictures)),
            ("🖥 Desktop", Environment.GetFolderPath(Environment.SpecialFolder.Desktop)),
            ("📥 Downloads", Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), "Downloads")),
            ("📄 Documents", Environment.GetFolderPath(Environment.SpecialFolder.MyDocuments))
        };

        foreach (var (label, path) in quickRoots)
        {
            if (Directory.Exists(path))
            {
                FolderTree.Items.Add(CreateDirectoryTreeNode(path, label));
            }
        }

        // Drives
        foreach (var drive in DriveInfo.GetDrives().Where(d => d.IsReady))
        {
            string label = string.IsNullOrWhiteSpace(drive.VolumeLabel)
                ? $"💾 {drive.Name}"
                : $"💾 {drive.VolumeLabel} ({drive.Name.TrimEnd('\\')})";
            FolderTree.Items.Add(CreateDirectoryTreeNode(drive.RootDirectory.FullName, label));
        }
    }

    private TreeViewItem CreateDirectoryTreeNode(string path, string displayName)
    {
        var item = new TreeViewItem
        {
            Header = displayName,
            Tag = path
        };
        item.Items.Add(new TreeViewItem { Header = "Loading...", Tag = "__placeholder__" });
        item.Expanded += FolderTreeItem_Expanded;
        return item;
    }

    private void FolderTreeItem_Expanded(object sender, RoutedEventArgs e)
    {
        if (sender is not TreeViewItem item || item.Tag is not string path) return;
        if (item.Items.Count == 1 && item.Items[0] is TreeViewItem ph && ph.Tag as string == "__placeholder__")
        {
            item.Items.Clear();
            try
            {
                var dirs = Directory.EnumerateDirectories(path)
                    .OrderBy(d => d, StringComparer.OrdinalIgnoreCase);
                foreach (var dir in dirs)
                {
                    var di = new DirectoryInfo(dir);
                    if ((di.Attributes & FileAttributes.Hidden) != 0 && !App.Services.SettingsService.Settings.ShowHiddenFiles)
                        continue;
                    item.Items.Add(CreateDirectoryTreeNode(dir, "📁 " + di.Name));
                }
            }
            catch
            {
                // Access denied to system directory
            }
        }
    }

    private void FolderTree_SelectedItemChanged(object sender, RoutedPropertyChangedEventArgs<object> e)
    {
        if (e.NewValue is TreeViewItem tvi && tvi.Tag is string path && Directory.Exists(path))
        {
            if (!string.Equals(_currentFolder, path, StringComparison.OrdinalIgnoreCase))
            {
                NavigateToFolder(path);
            }
        }
    }

    public void NavigateToFolder(string folderPath, string? selectFilePath = null)
    {
        if (!Directory.Exists(folderPath)) return;

        _thumbLoadCts?.Cancel();
        _thumbLoadCts = new CancellationTokenSource();
        var ct = _thumbLoadCts.Token;

        _currentFolder = folderPath;
        AddressBox.Text = folderPath;
        App.Services.SettingsService.Settings.LastFolder = folderPath;
        App.Services.SettingsService.Save();

        _allFolderItems.Clear();
        _visibleItems.Clear();

        var dbMeta = App.Services.DatabaseService.GetFolderMeta(folderPath);
        var settings = App.Services.SettingsService.Settings;
        long totalBytes = 0;

        try
        {
            if (settings.ShowFoldersInBrowser)
            {
                foreach (var dir in Directory.EnumerateDirectories(folderPath))
                {
                    var di = new DirectoryInfo(dir);
                    if ((di.Attributes & FileAttributes.Hidden) != 0 && !settings.ShowHiddenFiles) continue;
                    _allFolderItems.Add(new ImageItem
                    {
                        FilePath = dir,
                        IsFolder = true,
                        CreatedUtc = di.CreationTimeUtc,
                        ModifiedUtc = di.LastWriteTimeUtc,
                        Thumbnail = CreateFolderGlyphBitmap()
                    });
                }
            }

            foreach (var file in Directory.EnumerateFiles(folderPath))
            {
                if (!ImageLoaderService.IsSupportedFile(file)) continue;
                var fi = new FileInfo(file);
                if ((fi.Attributes & FileAttributes.Hidden) != 0 && !settings.ShowHiddenFiles) continue;

                dbMeta.TryGetValue(file, out var meta);
                totalBytes += fi.Length;

                _allFolderItems.Add(new ImageItem
                {
                    FilePath = file,
                    IsFolder = false,
                    FileSizeBytes = fi.Length,
                    CreatedUtc = fi.CreationTimeUtc,
                    ModifiedUtc = fi.LastWriteTimeUtc,
                    IsTagged = meta?.IsTagged ?? false,
                    Rating = meta?.Rating ?? 0,
                    CustomOrder = meta?.CustomOrder ?? 0
                });
            }
        }
        catch (Exception ex)
        {
            StatusFolderInfo.Text = $"Error reading folder: {ex.Message}";
        }

        ApplyFilterAndSort();

        int imageCount = _allFolderItems.Count(i => !i.IsFolder);
        StatusFolderInfo.Text = $"{imageCount} images ({ImageItem.FormatFileSize(totalBytes)})";

        if (!string.IsNullOrWhiteSpace(selectFilePath))
        {
            var match = _visibleItems.FirstOrDefault(i => string.Equals(i.FilePath, selectFilePath, StringComparison.OrdinalIgnoreCase));
            if (match != null) ThumbnailList.SelectedItem = match;
        }
        else if (_visibleItems.FirstOrDefault(i => !i.IsFolder) is { } firstImg)
        {
            ThumbnailList.SelectedItem = firstImg;
        }
        else
        {
            PreviewCanvas.SetImage(null);
            HistogramView.SetHistogram(null);
            PreviewMetaText.Text = "No images in folder";
        }

        int thumbSize = (int)ThumbSizeSlider.Value;
        var itemsToLoad = _allFolderItems.Where(i => !i.IsFolder).ToList();
        _ = LoadThumbnailsAsync(itemsToLoad, thumbSize, ct);
    }

    private async Task LoadThumbnailsAsync(List<ImageItem> items, int thumbSize, CancellationToken ct)
    {
        var sem = new SemaphoreSlim(Math.Max(2, Environment.ProcessorCount / 2));
        var tasks = items.Select(async item =>
        {
            await sem.WaitAsync(ct);
            try
            {
                if (ct.IsCancellationRequested) return;
                long modTicks = item.ModifiedUtc.Ticks;

                var cached = App.Services.DatabaseService.GetCachedThumbnail(item.FilePath, modTicks, item.FileSizeBytes, thumbSize);
                if (cached != null)
                {
                    var bmp = ImageLoaderService.LoadFromJpegBytes(cached.JpegBytes);
                    if (bmp != null)
                    {
                        await Dispatcher.InvokeAsync(() =>
                        {
                            item.Width = cached.ImageWidth;
                            item.Height = cached.ImageHeight;
                            item.Thumbnail = bmp;
                        }, System.Windows.Threading.DispatcherPriority.Background, ct);
                        return;
                    }
                }

                var (thumb, origW, origH, jpegBytes) = await Task.Run(
                    () => App.Services.ImageLoader.GenerateThumbnail(item.FilePath, thumbSize, App.Services.SettingsService.Settings.AutoRotateByExif),
                    ct);

                App.Services.DatabaseService.SaveCachedThumbnail(item.FilePath, modTicks, item.FileSizeBytes, thumbSize, origW, origH, jpegBytes);

                await Dispatcher.InvokeAsync(() =>
                {
                    item.Width = origW;
                    item.Height = origH;
                    item.Thumbnail = thumb;
                }, System.Windows.Threading.DispatcherPriority.Background, ct);
            }
            catch
            {
                // Skip unreadable thumbnail silently
            }
            finally
            {
                sem.Release();
            }
        });

        try { await Task.WhenAll(tasks); } catch (OperationCanceledException) { }
    }

    private static BitmapSource CreateFolderGlyphBitmap()
    {
        var dv = new DrawingVisual();
        using (var dc = dv.RenderOpen())
        {
            var body = new SolidColorBrush(System.Windows.Media.Color.FromRgb(234, 179, 8));
            var tab = new SolidColorBrush(System.Windows.Media.Color.FromRgb(202, 138, 4));
            dc.DrawRoundedRectangle(tab, null, new Rect(14, 24, 38, 16), 4, 4);
            dc.DrawRoundedRectangle(body, null, new Rect(12, 34, 96, 62), 6, 6);
        }
        var rtb = new RenderTargetBitmap(120, 120, 96, 96, PixelFormats.Pbgra32);
        rtb.Render(dv);
        rtb.Freeze();
        return rtb;
    }

    private void ApplyFilterAndSort()
    {
        string query = FilterBox?.Text?.Trim() ?? string.Empty;
        bool taggedOnly = ChkTaggedOnly?.IsChecked == true;
        int minRating = CmbMinRating?.SelectedIndex ?? 0;

        IEnumerable<ImageItem> folders = _allFolderItems.Where(i => i.IsFolder);
        IEnumerable<ImageItem> images = _allFolderItems.Where(i => !i.IsFolder);

        if (!string.IsNullOrEmpty(query))
        {
            folders = folders.Where(f => f.FileName.Contains(query, StringComparison.OrdinalIgnoreCase));
            images = images.Where(f => f.FileName.Contains(query, StringComparison.OrdinalIgnoreCase));
        }

        if (taggedOnly) images = images.Where(i => i.IsTagged);
        if (minRating > 0) images = images.Where(i => i.Rating >= minRating);

        var settings = App.Services.SettingsService.Settings;
        IOrderedEnumerable<ImageItem> sorted = settings.SortField switch
        {
            SortField.DateModified => settings.SortDescending ? images.OrderByDescending(i => i.ModifiedUtc) : images.OrderBy(i => i.ModifiedUtc),
            SortField.DateTaken => settings.SortDescending ? images.OrderByDescending(i => i.DateTaken ?? i.ModifiedUtc) : images.OrderBy(i => i.DateTaken ?? i.ModifiedUtc),
            SortField.Size => settings.SortDescending ? images.OrderByDescending(i => i.FileSizeBytes) : images.OrderBy(i => i.FileSizeBytes),
            SortField.Type => settings.SortDescending ? images.OrderByDescending(i => i.Extension) : images.OrderBy(i => i.Extension),
            SortField.Rating => settings.SortDescending ? images.OrderByDescending(i => i.Rating) : images.OrderBy(i => i.Rating),
            SortField.CustomOrder => settings.SortDescending ? images.OrderByDescending(i => i.CustomOrder) : images.OrderBy(i => i.CustomOrder),
            _ => settings.SortDescending ? images.OrderByDescending(i => i.FileName, StringComparer.OrdinalIgnoreCase) : images.OrderBy(i => i.FileName, StringComparer.OrdinalIgnoreCase)
        };

        _visibleItems.Clear();
        foreach (var f in folders.OrderBy(f => f.FileName, StringComparer.OrdinalIgnoreCase)) _visibleItems.Add(f);
        foreach (var img in sorted) _visibleItems.Add(img);
    }

    #endregion

    #region Selection, Preview, Histogram, Undo/Redo

    private ImageItem? SelectedImageItem =>
        ThumbnailList.SelectedItem is ImageItem item && !item.IsFolder ? item : null;

    private List<string> GetSelectedImagePaths(bool fallbackToAllInFolder = false)
    {
        var selected = ThumbnailList.SelectedItems
            .OfType<ImageItem>()
            .Where(i => !i.IsFolder)
            .Select(i => i.FilePath)
            .ToList();

        if (selected.Count == 0 && fallbackToAllInFolder)
        {
            selected = _visibleItems.Where(i => !i.IsFolder).Select(i => i.FilePath).ToList();
        }
        return selected;
    }

    private List<string> GetAllVisibleImagePaths() =>
        _visibleItems.Where(i => !i.IsFolder).Select(i => i.FilePath).ToList();

    private void ThumbnailList_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        int selCount = ThumbnailList.SelectedItems.Count;
        StatusSelectedInfo.Text = selCount == 0 ? "No selection" : $"{selCount} selected";

        if (SelectedImageItem is { } item)
        {
            LoadPreviewForItem(item, frameIndex: 0);
        }
    }

    private void LoadPreviewForItem(ImageItem item, int frameIndex)
    {
        try
        {
            _currentSession?.Dispose();
            _currentFrameCount = App.Services.ImageLoader.GetFrameCount(item.FilePath);
            _currentFrameIndex = Math.Clamp(frameIndex, 0, Math.Max(0, _currentFrameCount - 1));

            var magick = App.Services.ImageLoader.LoadMagickImage(
                item.FilePath,
                _currentFrameIndex,
                App.Services.SettingsService.Settings.AutoRotateByExif);

            _currentSession = new ImageEditSession(magick, item.FilePath);
            magick.Dispose();

            RefreshCurrentSessionView();

            // Play animated GIF/WebP automatically in preview if frame 0
            if (_currentFrameIndex == 0 && item.Extension is ".gif" or ".webp" && _currentFrameCount > 1)
            {
                var frames = App.Services.ImageLoader.LoadAnimatedFrames(item.FilePath);
                if (frames.Count > 1) PreviewCanvas.StartAnimation(frames);
            }

            // Update dual-monitor mirror if enabled
            if (_secondaryMonitorWindow != null && _secondaryMonitorWindow.IsVisible)
            {
                _secondaryMonitorWindow.ShowImageByPath(item.FilePath);
            }
        }
        catch (Exception ex)
        {
            PreviewMetaText.Text = $"Preview error: {ex.Message}";
        }
    }

    private void RefreshCurrentSessionView()
    {
        if (_currentSession == null) return;
        var bmp = ImageLoaderService.MagickImageToBitmapSource(_currentSession.Current);
        PreviewCanvas.SetImage(bmp, fitToWindow: true);

        var hist = App.Services.Histogram.Compute(_currentSession.Current);
        HistogramView.SetHistogram(hist);

        string name = Path.GetFileName(_currentSession.SourcePath ?? "Untitled");
        string dirty = _currentSession.IsDirty ? " *" : "";
        PreviewMetaText.Text = $"{name}{dirty} — {_currentSession.Current.Width}×{_currentSession.Current.Height}";
        StatusImageInfo.Text = $"{name}{dirty} | {_currentSession.Current.Width}×{_currentSession.Current.Height} | {hist.UniqueColorCount:N0} colors";

        bool multiFrame = _currentFrameCount > 1;
        BtnPrevFrame.Visibility = BtnNextFrame.Visibility = FrameInfoText.Visibility =
            multiFrame ? Visibility.Visible : Visibility.Collapsed;
        FrameInfoText.Text = $"Page {_currentFrameIndex + 1}/{_currentFrameCount}";

        MenuUndo.IsEnabled = _currentSession.CanUndo;
        MenuRedo.IsEnabled = _currentSession.CanRedo;
    }

    private void CommitSessionEdit(MagickImage newImg)
    {
        if (_currentSession == null) return;
        _currentSession.CommitEdit(newImg);
        RefreshCurrentSessionView();
    }

    private void SelectRelativeImage(int delta)
    {
        var imgs = _visibleItems.Where(i => !i.IsFolder).ToList();
        if (imgs.Count == 0) return;
        int idx = SelectedImageItem != null ? imgs.IndexOf(SelectedImageItem) : 0;
        int next = idx + delta;
        if (App.Services.SettingsService.Settings.WrapAroundNavigation)
            next = (next % imgs.Count + imgs.Count) % imgs.Count;
        else
            next = Math.Clamp(next, 0, imgs.Count - 1);

        ThumbnailList.SelectedItem = imgs[next];
        ThumbnailList.ScrollIntoView(imgs[next]);
    }

    #endregion

    #region Mouse, Drag-and-Drop & Keyboard Shortcuts

    private void ThumbnailList_MouseDoubleClick(object sender, MouseButtonEventArgs e)
    {
        if (ThumbnailList.SelectedItem is not ImageItem item) return;
        if (item.IsFolder)
        {
            NavigateToFolder(item.FilePath);
        }
        else
        {
            OpenFullScreen_Click(sender, e);
        }
    }

    private void ThumbnailList_PreviewMouseDown(object sender, MouseButtonEventArgs e)
    {
        _dragStartPoint = e.GetPosition(null);

        // Middle mouse button opens Full Screen (FastStone convention)
        if (e.ChangedButton == MouseButton.Middle && SelectedImageItem != null)
        {
            OpenFullScreen_Click(sender, e);
            e.Handled = true;
        }
    }

    private void ThumbnailList_PreviewMouseMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        if (e.LeftButton != MouseButtonState.Pressed) return;
        var pos = e.GetPosition(null);
        if (Math.Abs(pos.X - _dragStartPoint.X) < SystemParameters.MinimumHorizontalDragDistance &&
            Math.Abs(pos.Y - _dragStartPoint.Y) < SystemParameters.MinimumVerticalDragDistance)
            return;

        var selectedPaths = GetSelectedImagePaths();
        if (selectedPaths.Count == 0) return;

        var data = new System.Windows.DataObject();
        data.SetData(System.Windows.DataFormats.FileDrop, selectedPaths.ToArray());
        data.SetData("xImage_InternalDrag", selectedPaths.ToArray());
        DragDrop.DoDragDrop(ThumbnailList, data, System.Windows.DragDropEffects.Copy | System.Windows.DragDropEffects.Move);
    }

    private void ThumbnailList_Drop(object sender, System.Windows.DragEventArgs e)
    {
        // Re-arrange images inside the current folder via drag-and-drop (Custom Order)
        if (e.Data.GetDataPresent("xImage_InternalDrag") &&
            e.Data.GetData("xImage_InternalDrag") is string[] draggedPaths &&
            draggedPaths.Length == 1)
        {
            var draggedItem = _visibleItems.FirstOrDefault(i => string.Equals(i.FilePath, draggedPaths[0], StringComparison.OrdinalIgnoreCase));
            var targetElement = e.OriginalSource as DependencyObject;
            var targetContainer = FindAncestor<ListBoxItem>(targetElement);
            var targetItem = targetContainer?.DataContext as ImageItem;

            if (draggedItem != null && targetItem != null && !ReferenceEquals(draggedItem, targetItem) && !targetItem.IsFolder)
            {
                int oldIdx = _visibleItems.IndexOf(draggedItem);
                int newIdx = _visibleItems.IndexOf(targetItem);
                if (oldIdx >= 0 && newIdx >= 0)
                {
                    _visibleItems.Move(oldIdx, newIdx);
                    int order = 1;
                    foreach (var img in _visibleItems.Where(i => !i.IsFolder))
                    {
                        img.CustomOrder = order++;
                        App.Services.DatabaseService.SetCustomOrder(img.FilePath, img.CustomOrder);
                    }
                    App.Services.SettingsService.Settings.SortField = SortField.CustomOrder;
                    CmbSortField.SelectedIndex = 6;
                }
            }
            e.Handled = true;
        }
    }

    private void FolderTree_Drop(object sender, System.Windows.DragEventArgs e)
    {
        if (!e.Data.GetDataPresent(System.Windows.DataFormats.FileDrop)) return;
        var files = e.Data.GetData(System.Windows.DataFormats.FileDrop) as string[];
        var tvi = FindAncestor<TreeViewItem>(e.OriginalSource as DependencyObject);
        if (files == null || tvi?.Tag is not string targetDir || !Directory.Exists(targetDir)) return;

        bool copy = Keyboard.Modifiers.HasFlag(ModifierKeys.Control);
        TransferFilesToFolder(files, targetDir, copy);
        e.Handled = true;
    }

    private void Window_Drop(object sender, System.Windows.DragEventArgs e)
    {
        if (e.Data.GetDataPresent("xImage_InternalDrag")) return;
        if (!e.Data.GetDataPresent(System.Windows.DataFormats.FileDrop)) return;
        if (e.Data.GetData(System.Windows.DataFormats.FileDrop) is string[] files && files.Length > 0)
        {
            string first = files[0];
            if (Directory.Exists(first)) NavigateToFolder(first);
            else if (File.Exists(first)) NavigateToFolder(Path.GetDirectoryName(first)!, first);
        }
    }

    private static T? FindAncestor<T>(DependencyObject? current) where T : DependencyObject
    {
        while (current != null)
        {
            if (current is T match) return match;
            current = VisualTreeHelper.GetParent(current);
        }
        return null;
    }

    private void Window_PreviewKeyDown(object sender, System.Windows.Input.KeyEventArgs e)
    {
        if (Keyboard.FocusedElement is System.Windows.Controls.TextBox) return;

        var ctrl = Keyboard.Modifiers.HasFlag(ModifierKeys.Control);
        var shift = Keyboard.Modifiers.HasFlag(ModifierKeys.Shift);

        if (ctrl && e.Key == Key.Z) { Undo_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.Y) { Redo_Click(sender, e); e.Handled = true; return; }
        if (ctrl && shift && e.Key == Key.S) { SaveAsPreview_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.S) { SaveCurrentEdits_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.O) { OpenImage_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.R) { Resize_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.D) { DrawBoard_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.P) { PrintImages_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.PageUp) { PrevFrame_Click(sender, e); e.Handled = true; return; }
        if (ctrl && e.Key == Key.PageDown) { NextFrame_Click(sender, e); e.Handled = true; return; }

        if (Keyboard.Modifiers == ModifierKeys.Alt && e.SystemKey is >= Key.D1 and <= Key.D9)
        {
            LaunchExternalEditorByIndex((int)e.SystemKey - (int)Key.D1);
            e.Handled = true;
            return;
        }

        if (ctrl || Keyboard.Modifiers == ModifierKeys.Alt) return;

        switch (e.Key)
        {
            case Key.Enter:
            case Key.F11:
                OpenFullScreen_Click(sender, e); e.Handled = true; break;
            case Key.F2:
                RenameSelected_Click(sender, e); e.Handled = true; break;
            case Key.F3:
                OpenBatchWindow_Click(sender, e); e.Handled = true; break;
            case Key.F5:
                RefreshFolder_Click(sender, e); e.Handled = true; break;
            case Key.F12:
                OpenSettings_Click(sender, e); e.Handled = true; break;
            case Key.Delete:
                DeleteSelected_Click(sender, e); e.Handled = true; break;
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
            case Key.D:
                ExifComment_Click(sender, e); e.Handled = true; break;
            case Key.E:
                LaunchPrimaryExternalEditor_Click(sender, e); e.Handled = true; break;
            case Key.W:
                OpenInExplorer_Click(sender, e); e.Handled = true; break;
            case Key.P:
                CompareSelected_Click(sender, e); e.Handled = true; break;
            case Key.S:
                StartSlideshow_Click(sender, e); e.Handled = true; break;
            case Key.C:
                CopyToFolder_Click(sender, e); e.Handled = true; break;
            case Key.M:
                MoveToFolder_Click(sender, e); e.Handled = true; break;
            case Key.Oem5: // Backslash '\' toggles tag
                ToggleTagSelected_Click(sender, e); e.Handled = true; break;
            case Key.D0: SetSelectedRating(0); e.Handled = true; break;
            case Key.D1: SetSelectedRating(1); e.Handled = true; break;
            case Key.D2: SetSelectedRating(2); e.Handled = true; break;
            case Key.D3: SetSelectedRating(3); e.Handled = true; break;
            case Key.D4: SetSelectedRating(4); e.Handled = true; break;
            case Key.D5: SetSelectedRating(5); e.Handled = true; break;
            case Key.OemPlus:
            case Key.Add:
                PreviewCanvas.ZoomIn(); e.Handled = true; break;
            case Key.OemMinus:
            case Key.Subtract:
                PreviewCanvas.ZoomOut(); e.Handled = true; break;
        }
    }

    #endregion

    #region File Operations

    private void OpenImage_Click(object sender, RoutedEventArgs e)
    {
        var dlg = new Microsoft.Win32.OpenFileDialog
        {
            Title = "Open Image",
            Filter = "All Supported Images|*.jpg;*.jpeg;*.png;*.bmp;*.gif;*.webp;*.heic;*.heif;*.jxl;*.tif;*.tiff;*.psd;*.svg;*.eps;*.pdf;*.ico;*.tga;*.pcx;*.cr2;*.cr3;*.nef;*.arw;*.dng;*.orf;*.rw2;*.raf|All Files|*.*"
        };
        if (dlg.ShowDialog() == true)
        {
            NavigateToFolder(Path.GetDirectoryName(dlg.FileName)!, dlg.FileName);
        }
    }

    private void OpenNewInstance_Click(object sender, RoutedEventArgs e)
    {
        string? exe = Environment.ProcessPath;
        if (!string.IsNullOrWhiteSpace(exe))
        {
            Process.Start(new ProcessStartInfo(exe, $"\"{_currentFolder}\"") { UseShellExecute = true });
        }
    }

    private void SaveCurrentEdits_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession?.SourcePath == null) return;
        var s = App.Services.SettingsService.Settings;
        ImageLoaderService.SaveMagickImage(_currentSession.Current, _currentSession.SourcePath, s.DefaultJpegQuality, s.PreserveExifOnSave);
        _currentSession.MarkSaved();
        RefreshCurrentSessionView();
        NavigateToFolder(_currentFolder, _currentSession.SourcePath);
    }

    private void SaveAsPreview_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        var win = new SaveAsPreviewWindow(_currentSession.Current, _currentSession.SourcePath) { Owner = this };
        if (win.ShowDialog() == true && !string.IsNullOrWhiteSpace(win.SavedFilePath))
        {
            _currentSession.MarkSaved(win.SavedFilePath);
            NavigateToFolder(Path.GetDirectoryName(win.SavedFilePath) ?? _currentFolder, win.SavedFilePath);
        }
    }

    private void CopyToFolder_Click(object sender, RoutedEventArgs e) => PromptTransferFiles(copy: true);
    private void MoveToFolder_Click(object sender, RoutedEventArgs e) => PromptTransferFiles(copy: false);

    private void PromptTransferFiles(bool copy)
    {
        var files = GetSelectedImagePaths();
        if (files.Count == 0) return;
        using var dlg = new System.Windows.Forms.FolderBrowserDialog
        {
            Description = copy ? "Copy Selected Images To Folder" : "Move Selected Images To Folder",
            InitialDirectory = _currentFolder
        };
        if (dlg.ShowDialog() == System.Windows.Forms.DialogResult.OK)
        {
            TransferFilesToFolder(files, dlg.SelectedPath, copy);
        }
    }

    private void TransferFilesToFolder(IEnumerable<string> files, string destFolder, bool copy)
    {
        int count = 0;
        foreach (var file in files)
        {
            try
            {
                string dest = Path.Combine(destFolder, Path.GetFileName(file));
                if (string.Equals(file, dest, StringComparison.OrdinalIgnoreCase)) continue;
                if (copy) File.Copy(file, dest, overwrite: true);
                else
                {
                    File.Move(file, dest, overwrite: true);
                    App.Services.DatabaseService.RenameFileEntry(file, dest);
                }
                count++;
            }
            catch (Exception ex)
            {
                System.Windows.MessageBox.Show($"Failed on {Path.GetFileName(file)}: {ex.Message}", "xImage");
            }
        }
        if (!copy && count > 0) NavigateToFolder(_currentFolder);
        StatusFolderInfo.Text = $"{(copy ? "Copied" : "Moved")} {count} file(s) to {destFolder}";
    }

    private void RenameSelected_Click(object sender, RoutedEventArgs e)
    {
        if (SelectedImageItem is not { } item) return;
        string? newName = SimpleInputDialog.Prompt(this, "Rename Image", "New filename:", item.FileName);
        if (string.IsNullOrWhiteSpace(newName) || newName == item.FileName) return;

        try
        {
            string newPath = Path.Combine(item.DirectoryPath, newName);
            File.Move(item.FilePath, newPath);
            App.Services.DatabaseService.RenameFileEntry(item.FilePath, newPath);
            NavigateToFolder(_currentFolder, newPath);
        }
        catch (Exception ex)
        {
            System.Windows.MessageBox.Show($"Rename failed: {ex.Message}", "xImage", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private void DeleteSelected_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths();
        if (files.Count == 0) return;

        var res = System.Windows.MessageBox.Show(
            $"Delete {files.Count} selected image(s)?",
            "Confirm Delete", MessageBoxButton.YesNo, MessageBoxImage.Warning);
        if (res != MessageBoxResult.Yes) return;

        foreach (var f in files)
        {
            try { File.Delete(f); } catch { }
        }
        NavigateToFolder(_currentFolder);
    }

    private void OpenInExplorer_Click(object sender, RoutedEventArgs e)
    {
        if (SelectedImageItem != null)
            Process.Start(new ProcessStartInfo("explorer.exe", $"/select,\"{SelectedImageItem.FilePath}\"") { UseShellExecute = true });
        else if (Directory.Exists(_currentFolder))
            Process.Start(new ProcessStartInfo("explorer.exe", $"\"{_currentFolder}\"") { UseShellExecute = true });
    }

    private void Exit_Click(object sender, RoutedEventArgs e) => Close();

    #endregion

    #region Editing, Colors, Effects & Retouching

    private void Undo_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession?.Undo() == true) RefreshCurrentSessionView();
    }

    private void Redo_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession?.Redo() == true) RefreshCurrentSessionView();
    }

    private void RotateLeft_Click(object sender, RoutedEventArgs e) => ApplyQuickRotate(-90);
    private void RotateRight_Click(object sender, RoutedEventArgs e) => ApplyQuickRotate(90);
    private void Rotate180_Click(object sender, RoutedEventArgs e) => ApplyQuickRotate(180);

    private void ApplyQuickRotate(int deg)
    {
        if (_currentSession == null) return;
        var rotated = App.Services.ImageEditor.Rotate(_currentSession.Current, deg);
        CommitSessionEdit(rotated);
    }

    private void FlipH_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        CommitSessionEdit(App.Services.ImageEditor.FlipHorizontal(_currentSession.Current));
    }

    private void FlipV_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        CommitSessionEdit(App.Services.ImageEditor.FlipVertical(_currentSession.Current));
    }

    private void Resize_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        var win = new ResizeWindow(_currentSession.Current) { Owner = this };
        if (win.ShowDialog() == true && win.ResultImage != null)
        {
            CommitSessionEdit(win.ResultImage);
        }
    }

    private void Crop_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        var win = new CropWindow(_currentSession.Current) { Owner = this };
        if (win.ShowDialog() == true && win.CroppedImage != null)
        {
            CommitSessionEdit(win.CroppedImage);
        }
    }

    private void DrawBoard_Click(object sender, RoutedEventArgs e)
    {
        if (_currentSession == null) return;
        var win = new DrawBoardWindow(_currentSession.Current) { Owner = this };
        if (win.ShowDialog() == true && win.RenderedImage != null)
        {
            CommitSessionEdit(win.RenderedImage);
        }
    }

    private void CloneStampTool_Click(object sender, RoutedEventArgs e) => SetRetouchTool(CanvasInteractionTool.CloneStamp, "Clone Stamp: Alt+Click to pick source, then Click to clone");
    private void HealingBrushTool_Click(object sender, RoutedEventArgs e) => SetRetouchTool(CanvasInteractionTool.HealingBrush, "Healing Brush: Alt+Click to sample texture, then Click to heal");
    private void RedEyeTool_Click(object sender, RoutedEventArgs e) => SetRetouchTool(CanvasInteractionTool.RedEyeRemoval, "Red-Eye Removal: Drag a box over the red eye");
    private void ViewPointerTool_Click(object sender, RoutedEventArgs e) => SetRetouchTool(CanvasInteractionTool.View, "");

    private void SetRetouchTool(CanvasInteractionTool tool, string bannerText)
    {
        PreviewCanvas.ActiveTool = tool;
        RetouchBanner.Visibility = tool == CanvasInteractionTool.View ? Visibility.Collapsed : Visibility.Visible;
        RetouchBannerText.Text = bannerText;
    }

    private void PreviewCanvas_CloneOrHealApplied(object? sender, CloneHealStroke stroke)
    {
        if (_currentSession == null) return;
        var updated = App.Services.ImageEditor.ApplyCloneOrHealStroke(_currentSession.Current, stroke);
        CommitSessionEdit(updated);
    }

    private void PreviewCanvas_RedEyeRegionSelected(object? sender, Int32Rect rect)
    {
        if (_currentSession == null) return;
        var updated = App.Services.ImageEditor.ApplyRedEyeRemoval(_currentSession.Current, rect.X, rect.Y, rect.Width, rect.Height);
        CommitSessionEdit(updated);
    }

    private void AdjustLighting_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(0);
    private void AdjustColors_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(1);
    private void AdjustLevels_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(2);
    private void AdjustCurves_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(3);
    private void SharpenBlur_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(4);
    private void EffectDropShadow_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.DropShadow);
    private void EffectFraming_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.Framing);
    private void EffectBumpMap_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.BumpMap);
    private void EffectSketch_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.Sketch);
    private void EffectOilPainting_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.OilPainting);
    private void EffectLens_Click(object sender, RoutedEventArgs e) => OpenAdjustWindow(5, SpecialEffectType.Lens);

    private void OpenAdjustWindow(int initialTabIndex, SpecialEffectType initialEffect = SpecialEffectType.DropShadow)
    {
        if (_currentSession == null) return;
        var win = new AdjustEffectsWindow(_currentSession.Current, initialTabIndex, initialEffect) { Owner = this };
        if (win.ShowDialog() == true && win.ResultImage != null)
        {
            CommitSessionEdit(win.ResultImage);
        }
    }

    private void ColorGrayscale_Click(object sender, RoutedEventArgs e) => ApplyColorEffect(ColorEffectType.Grayscale);
    private void ColorSepia_Click(object sender, RoutedEventArgs e) => ApplyColorEffect(ColorEffectType.Sepia);
    private void ColorNegative_Click(object sender, RoutedEventArgs e) => ApplyColorEffect(ColorEffectType.Negative);
    private void ColorAutoColor_Click(object sender, RoutedEventArgs e) => ApplyColorEffect(ColorEffectType.AutoColor);
    private void ColorAutoContrast_Click(object sender, RoutedEventArgs e) => ApplyColorEffect(ColorEffectType.AutoContrast);

    private void ApplyColorEffect(ColorEffectType effect)
    {
        if (_currentSession == null) return;
        CommitSessionEdit(App.Services.ImageEditor.ApplyColorEffect(_currentSession.Current, effect));
    }

    private void ExifComment_Click(object sender, RoutedEventArgs e)
    {
        if (SelectedImageItem is not { } item) return;
        var win = new ExifCommentWindow(item.FilePath) { Owner = this };
        win.ShowDialog();
    }

    private void LaunchPrimaryExternalEditor_Click(object sender, RoutedEventArgs e) => LaunchExternalEditorByIndex(0);

    private void LaunchExternalEditorByIndex(int idx)
    {
        if (SelectedImageItem is not { } item) return;
        var editors = App.Services.SettingsService.Settings.ExternalEditors;
        if (idx < 0 || idx >= editors.Count)
        {
            System.Windows.MessageBox.Show("Configure external editors in Settings (F12).", "External Editors");
            return;
        }
        try
        {
            App.Services.ExternalEditor.LaunchEditor(editors[idx], item.FilePath);
        }
        catch (Exception ex)
        {
            System.Windows.MessageBox.Show($"Failed to launch editor: {ex.Message}", "External Editor");
        }
    }

    #endregion

    #region Full Screen, Compare, Slideshow, Batch & Creative Tools

    private void OpenFullScreen_Click(object sender, RoutedEventArgs e)
    {
        var images = GetAllVisibleImagePaths();
        if (images.Count == 0) return;
        int startIdx = SelectedImageItem != null ? Math.Max(0, images.IndexOf(SelectedImageItem.FilePath)) : 0;

        var fs = new FullScreenWindow(images, startIdx, _currentFolder);
        fs.FolderSwitched += (_, newFolder) => NavigateToFolder(newFolder);
        fs.ImageDeletedOrModified += (_, _) => NavigateToFolder(_currentFolder);
        fs.ShowDialog();
    }

    private void CompareSelected_Click(object sender, RoutedEventArgs e)
    {
        var paths = GetSelectedImagePaths();
        if (paths.Count < 2)
        {
            paths = GetAllVisibleImagePaths().Take(4).ToList();
        }
        if (paths.Count < 2)
        {
            System.Windows.MessageBox.Show("Select 2 to 4 images to compare side-by-side.", "Compare Images");
            return;
        }
        var win = new CompareWindow(paths.Take(4).ToList()) { Owner = this };
        win.ShowDialog();
        NavigateToFolder(_currentFolder);
    }

    private void StartSlideshow_Click(object sender, RoutedEventArgs e)
    {
        var paths = GetSelectedImagePaths();
        if (paths.Count < 2) paths = GetAllVisibleImagePaths();
        if (paths.Count == 0)
        {
            System.Windows.MessageBox.Show("No images available for slideshow.", "Slideshow");
            return;
        }
        var win = new SlideshowWindow(paths) { Owner = this };
        win.ShowDialog();
    }

    private void OpenBatchWindow_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths(fallbackToAllInFolder: true);
        var win = new BatchWindow(files, _currentFolder) { Owner = this };
        win.ShowDialog();
        NavigateToFolder(_currentFolder);
    }

    private void CreateContactSheet_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths(fallbackToAllInFolder: true);
        if (files.Count == 0) return;
        var win = new ContactSheetWindow(files, _currentFolder) { Owner = this };
        win.ShowDialog();
    }

    private void CreateMontage_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths(fallbackToAllInFolder: true);
        if (files.Count == 0) return;
        var win = new MontageWindow(files, _currentFolder) { Owner = this };
        win.ShowDialog();
    }

    private void EmailImages_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths();
        if (files.Count == 0) return;
        var win = new EmailWindow(files) { Owner = this };
        win.ShowDialog();
    }

    private void PrintImages_Click(object sender, RoutedEventArgs e)
    {
        var files = GetSelectedImagePaths();
        if (files.Count == 0 && SelectedImageItem != null) files.Add(SelectedImageItem.FilePath);
        if (files.Count == 0) return;
        var win = new PrintWindow(files) { Owner = this };
        win.ShowDialog();
    }

    private void AcquireScanner_Click(object sender, RoutedEventArgs e)
    {
        var win = new ScannerWindow(_currentFolder) { Owner = this };
        if (win.ShowDialog() == true)
        {
            NavigateToFolder(_currentFolder);
        }
    }

    private void CapturePrimary_Click(object sender, RoutedEventArgs e) => CaptureDirect(() => App.Services.ScreenCapture.CapturePrimaryScreen());
    private void CaptureAllMonitors_Click(object sender, RoutedEventArgs e) => CaptureDirect(() => App.Services.ScreenCapture.CaptureAllMonitors());

    private async void CaptureActiveWindow_Click(object sender, RoutedEventArgs e)
    {
        WindowState = WindowState.Minimized;
        await Task.Delay(3000);
        var img = App.Services.ScreenCapture.CaptureActiveWindow();
        WindowState = WindowState.Normal;
        OpenCapturedImage(img);
    }

    private async void CaptureRectRegion_Click(object sender, RoutedEventArgs e) => await RunInteractiveCaptureAsync(freehand: false);
    private async void CaptureFreehandRegion_Click(object sender, RoutedEventArgs e) => await RunInteractiveCaptureAsync(freehand: true);

    private async void CaptureDirect(Func<MagickImage> captureFunc)
    {
        WindowState = WindowState.Minimized;
        await Task.Delay(350);
        var img = captureFunc();
        WindowState = WindowState.Normal;
        OpenCapturedImage(img);
    }

    private async Task RunInteractiveCaptureAsync(bool freehand)
    {
        WindowState = WindowState.Minimized;
        await Task.Delay(350);
        using var fullScreen = App.Services.ScreenCapture.CaptureAllMonitors();
        var overlay = new ScreenCaptureOverlayWindow(fullScreen, freehand);
        bool? ok = overlay.ShowDialog();
        WindowState = WindowState.Normal;
        if (ok == true && overlay.CapturedImage != null)
        {
            OpenCapturedImage(overlay.CapturedImage);
        }
    }

    private void OpenCapturedImage(MagickImage captured)
    {
        string saveDir = Directory.Exists(_currentFolder) ? _currentFolder : Environment.GetFolderPath(Environment.SpecialFolder.MyPictures);
        string path = Path.Combine(saveDir, $"Capture_{DateTime.Now:yyyyMMdd_HHmmss}.png");
        ImageLoaderService.SaveMagickImage(captured, path);
        captured.Dispose();
        NavigateToFolder(saveDir, path);
    }

    private void SetWallpaperFill_Click(object sender, RoutedEventArgs e) => SetWallpaper("Fill");
    private void SetWallpaperFit_Click(object sender, RoutedEventArgs e) => SetWallpaper("Fit");
    private void SetWallpaperCenter_Click(object sender, RoutedEventArgs e) => SetWallpaper("Center");

    private void SetWallpaper(string style)
    {
        if (SelectedImageItem is not { } item) return;
        MontageService.SetAsDesktopWallpaper(item.FilePath, style);
        StatusFolderInfo.Text = $"Desktop wallpaper set ({style}): {item.FileName}";
    }

    #endregion

    #region Tags, Ratings, Favorites, Theme, View & Auto-Update

    private void ThumbTagCheck_Click(object sender, RoutedEventArgs e)
    {
        if (sender is System.Windows.Controls.CheckBox cb && cb.DataContext is ImageItem item && !item.IsFolder)
        {
            App.Services.DatabaseService.SetTagged(item.FilePath, item.IsTagged);
        }
    }

    private void ToggleTagSelected_Click(object sender, RoutedEventArgs e)
    {
        foreach (var item in ThumbnailList.SelectedItems.OfType<ImageItem>().Where(i => !i.IsFolder))
        {
            item.IsTagged = !item.IsTagged;
            App.Services.DatabaseService.SetTagged(item.FilePath, item.IsTagged);
        }
    }

    private void Rate0_Click(object sender, RoutedEventArgs e) => SetSelectedRating(0);
    private void Rate1_Click(object sender, RoutedEventArgs e) => SetSelectedRating(1);
    private void Rate2_Click(object sender, RoutedEventArgs e) => SetSelectedRating(2);
    private void Rate3_Click(object sender, RoutedEventArgs e) => SetSelectedRating(3);
    private void Rate4_Click(object sender, RoutedEventArgs e) => SetSelectedRating(4);
    private void Rate5_Click(object sender, RoutedEventArgs e) => SetSelectedRating(5);

    private void SetSelectedRating(int rating)
    {
        foreach (var item in ThumbnailList.SelectedItems.OfType<ImageItem>().Where(i => !i.IsFolder))
        {
            item.Rating = rating;
            App.Services.DatabaseService.SetRating(item.FilePath, rating);
        }
    }

    private void ThemeSystem_Click(object sender, RoutedEventArgs e) => SetTheme(ThemeMode.System);
    private void ThemeLight_Click(object sender, RoutedEventArgs e) => SetTheme(ThemeMode.Light);
    private void ThemeDark_Click(object sender, RoutedEventArgs e) => SetTheme(ThemeMode.Dark);

    private void CycleTheme_Click(object sender, RoutedEventArgs e)
    {
        var next = App.Services.ThemeService.CurrentMode switch
        {
            ThemeMode.System => ThemeMode.Light,
            ThemeMode.Light => ThemeMode.Dark,
            _ => ThemeMode.System
        };
        SetTheme(next);
    }

    private void SetTheme(ThemeMode mode)
    {
        App.Services.SettingsService.Settings.ThemeMode = mode;
        App.Services.SettingsService.Save();
        App.Services.ThemeService.SetThemeMode(mode);
        SyncThemeMenuAndBadges();
    }

    private void ToggleShowFolders_Click(object sender, RoutedEventArgs e)
    {
        App.Services.SettingsService.Settings.ShowFoldersInBrowser = MenuShowFolders.IsChecked;
        App.Services.SettingsService.Save();
        NavigateToFolder(_currentFolder);
    }

    private void ToggleDualMonitor_Click(object sender, RoutedEventArgs e)
    {
        bool enable = MenuDualMonitor.IsChecked;
        App.Services.SettingsService.Settings.DualMonitorMode = enable
            ? DualMonitorMode.SecondaryFullScreenPreview
            : DualMonitorMode.Single;
        App.Services.SettingsService.Save();

        if (enable)
        {
            var screens = System.Windows.Forms.Screen.AllScreens;
            if (screens.Length < 2)
            {
                System.Windows.MessageBox.Show("Only one monitor detected. Connect a second display to use Dual-Monitor Live Preview.", "Dual Monitor");
                MenuDualMonitor.IsChecked = false;
                return;
            }

            var secondary = screens.First(s => !s.Primary);
            _secondaryMonitorWindow?.Close();
            var imgs = GetAllVisibleImagePaths();
            int idx = SelectedImageItem != null ? Math.Max(0, imgs.IndexOf(SelectedImageItem.FilePath)) : 0;
            _secondaryMonitorWindow = new FullScreenWindow(imgs, idx, _currentFolder, secondary.Bounds);
            _secondaryMonitorWindow.Show();
        }
        else
        {
            _secondaryMonitorWindow?.Close();
            _secondaryMonitorWindow = null;
        }
    }

    private void ToggleActualSize_Click(object sender, RoutedEventArgs e) => PreviewCanvas.ToggleFitAndActualSize();
    private void ZoomIn_Click(object sender, RoutedEventArgs e) => PreviewCanvas.ZoomIn();
    private void ZoomOut_Click(object sender, RoutedEventArgs e) => PreviewCanvas.ZoomOut();

    private void PrevFrame_Click(object sender, RoutedEventArgs e)
    {
        if (SelectedImageItem != null && _currentFrameCount > 1)
            LoadPreviewForItem(SelectedImageItem, (_currentFrameIndex - 1 + _currentFrameCount) % _currentFrameCount);
    }

    private void NextFrame_Click(object sender, RoutedEventArgs e)
    {
        if (SelectedImageItem != null && _currentFrameCount > 1)
            LoadPreviewForItem(SelectedImageItem, (_currentFrameIndex + 1) % _currentFrameCount);
    }

    private void NavigateUp_Click(object sender, RoutedEventArgs e)
    {
        var parent = Directory.GetParent(_currentFolder);
        if (parent != null) NavigateToFolder(parent.FullName);
    }

    private void RefreshFolder_Click(object sender, RoutedEventArgs e) => NavigateToFolder(_currentFolder, SelectedImageItem?.FilePath);

    private void AddressGo_Click(object sender, RoutedEventArgs e)
    {
        string target = AddressBox.Text.Trim();
        if (Directory.Exists(target)) NavigateToFolder(target);
        else if (File.Exists(target)) NavigateToFolder(Path.GetDirectoryName(target)!, target);
    }

    private void AddressBox_KeyDown(object sender, System.Windows.Input.KeyEventArgs e)
    {
        if (e.Key == Key.Enter) AddressGo_Click(sender, e);
    }

    private void FilterBox_TextChanged(object sender, TextChangedEventArgs e) { if (IsLoaded) ApplyFilterAndSort(); }
    private void FilterOption_Changed(object sender, RoutedEventArgs e) { if (IsLoaded) ApplyFilterAndSort(); }

    private void SortOption_Changed(object sender, SelectionChangedEventArgs e)
    {
        if (!IsLoaded) return;
        if (CmbSortField?.SelectedItem is ComboBoxItem cbi && Enum.TryParse<SortField>(cbi.Tag?.ToString(), out var sf))
        {
            App.Services.SettingsService.Settings.SortField = sf;
            App.Services.SettingsService.Save();
            ApplyFilterAndSort();
        }
    }

    private void SortOrderToggle_Click(object sender, RoutedEventArgs e)
    {
        bool desc = BtnSortDesc.IsChecked == true;
        BtnSortDesc.Content = desc ? "↓ Desc" : "↑ Asc";
        App.Services.SettingsService.Settings.SortDescending = desc;
        App.Services.SettingsService.Save();
        ApplyFilterAndSort();
    }

    private void ThumbSizeSlider_ValueChanged(object sender, RoutedPropertyChangedEventArgs<double> e)
    {
        if (!IsLoaded) return;
        UpdateThumbDimensions(e.NewValue);
        App.Services.SettingsService.Settings.ThumbnailSize = (int)e.NewValue;
        App.Services.SettingsService.Save();
    }

    private void SetTreeRootHere_Click(object sender, RoutedEventArgs e)
    {
        if (FolderTree.SelectedItem is TreeViewItem tvi && tvi.Tag is string path && Directory.Exists(path))
            RebuildFolderTree(path);
    }

    private void ResetTreeRoot_Click(object sender, RoutedEventArgs e) => RebuildFolderTree(null);

    private void AddFavorite_Click(object sender, RoutedEventArgs e) => AddFolderToFavorites(_currentFolder);

    private void AddSelectedTreeFolderFavorite_Click(object sender, RoutedEventArgs e)
    {
        if (FolderTree.SelectedItem is TreeViewItem tvi && tvi.Tag is string path)
            AddFolderToFavorites(path);
    }

    private void AddFolderToFavorites(string path)
    {
        if (!Directory.Exists(path)) return;
        var favs = App.Services.SettingsService.Settings.FavoriteFolders;
        if (!favs.Contains(path, StringComparer.OrdinalIgnoreCase))
        {
            favs.Add(path);
            App.Services.SettingsService.Save();
            RebuildFavoritesMenu();
        }
    }

    private void RebuildFavoritesMenu()
    {
        while (MenuFavorites.Items.Count > 2) MenuFavorites.Items.RemoveAt(2);
        foreach (var fav in App.Services.SettingsService.Settings.FavoriteFolders)
        {
            var mi = new MenuItem { Header = fav };
            mi.Click += (_, _) => NavigateToFolder(fav);
            MenuFavorites.Items.Add(mi);
        }
    }

    private void OpenSettings_Click(object sender, RoutedEventArgs e)
    {
        var win = new SettingsWindow { Owner = this };
        if (win.ShowDialog() == true)
        {
            SyncThemeMenuAndBadges();
            StatusPortableBadge.Text = App.Services.SettingsService.IsPortableActive ? "PORTABLE" : "";
            NavigateToFolder(_currentFolder, SelectedImageItem?.FilePath);
        }
    }

    private async void CheckUpdatesNow_Click(object sender, RoutedEventArgs e)
    {
        var s = App.Services.SettingsService.Settings;
        StatusUpdateInfo.Text = "Checking GitHub releases...";
        try
        {
            var release = await App.Services.AutoUpdate.CheckForUpdateAsync(s.GitHubOwner, s.GitHubRepo);
            s.LastUpdateCheckUtc = DateTime.UtcNow;
            App.Services.SettingsService.Save();

            if (release == null)
            {
                StatusUpdateInfo.Text = "";
                System.Windows.MessageBox.Show(
                    $"No published GitHub releases found yet at github.com/{s.GitHubOwner}/{s.GitHubRepo} (Current: v{App.Services.AutoUpdate.CurrentVersion.ToString(3)}).",
                    "Check for Updates", MessageBoxButton.OK, MessageBoxImage.Information);
                return;
            }

            if (release.IsUpdateAvailable)
            {
                PromptForAutoUpdate(release);
            }
            else
            {
                StatusUpdateInfo.Text = "";
                System.Windows.MessageBox.Show(
                    $"xImage v{App.Services.AutoUpdate.CurrentVersion.ToString(3)} is up to date! (Latest GitHub release: {release.TagName})",
                    "Check for Updates", MessageBoxButton.OK, MessageBoxImage.Information);
            }
        }
        catch (Exception ex)
        {
            StatusUpdateInfo.Text = "";
            System.Windows.MessageBox.Show($"Update check failed: {ex.Message}", "Check for Updates", MessageBoxButton.OK, MessageBoxImage.Warning);
        }
    }

    public void PromptForAutoUpdate(UpdateReleaseInfo release)
    {
        _pendingUpdate = release;
        StatusUpdateInfo.Text = $"Update available: {release.TagName} (click to install)";

        var res = System.Windows.MessageBox.Show(
            $"A new version of xImage ({release.TagName}) is available on GitHub!\n\nCurrent: v{App.Services.AutoUpdate.CurrentVersion.ToString(3)}\nLatest: {release.TagName}\n\n{release.ReleaseNotes}\n\nDownload and auto-update now?",
            "xImage Auto-Update", MessageBoxButton.YesNo, MessageBoxImage.Information);

        if (res == MessageBoxResult.Yes)
        {
            _ = DownloadAndInstallUpdateAsync(release);
        }
    }

    private void StatusUpdateInfo_Click(object sender, MouseButtonEventArgs e)
    {
        if (_pendingUpdate != null) PromptForAutoUpdate(_pendingUpdate);
    }

    private async Task DownloadAndInstallUpdateAsync(UpdateReleaseInfo release)
    {
        try
        {
            if (string.IsNullOrWhiteSpace(release.AssetDownloadUrl))
            {
                Process.Start(new ProcessStartInfo(release.HtmlUrl) { UseShellExecute = true });
                return;
            }

            var progress = new Progress<double>(pct => StatusUpdateInfo.Text = $"Downloading update {pct:0}%...");
            string assetPath = await App.Services.AutoUpdate.DownloadUpdateAssetAsync(release, progress);
            StatusUpdateInfo.Text = "Installing update and restarting...";
            App.Services.AutoUpdate.LaunchUpdateInstallerAndPrepareExit(assetPath);
            System.Windows.Application.Current.Shutdown();
        }
        catch (Exception ex)
        {
            StatusUpdateInfo.Text = "Update failed";
            System.Windows.MessageBox.Show($"Auto-update failed: {ex.Message}", "xImage Auto-Update", MessageBoxButton.OK, MessageBoxImage.Error);
        }
    }

    private void ClearCache_Click(object sender, RoutedEventArgs e)
    {
        App.Services.DatabaseService.ClearThumbnailCache();
        System.Windows.MessageBox.Show("Thumbnail cache cleared.", "xImage", MessageBoxButton.OK, MessageBoxImage.Information);
    }

    private void About_Click(object sender, RoutedEventArgs e)
    {
        var v = App.Services.AutoUpdate.CurrentVersion.ToString(3);
        System.Windows.MessageBox.Show(
            $"xImage v{v}\n\nFast, full-featured Windows image browser, full-screen viewer, editor, batch converter, and slideshow tool inspired by FastStone Image Viewer.\n\nSupports Light, Dark, and Follow System themes, portable operation, and GitHub Releases auto-update.",
            "About xImage", MessageBoxButton.OK, MessageBoxImage.Information);
    }

    private void Window_Closing(object? sender, CancelEventArgs e)
    {
        _thumbLoadCts?.Cancel();
        _currentSession?.Dispose();
        _secondaryMonitorWindow?.Close();
    }

    #endregion

    public event PropertyChangedEventHandler? PropertyChanged;
    private void OnPropertyChanged([CallerMemberName] string? propertyName = null) =>
        PropertyChanged?.Invoke(this, new PropertyChangedEventArgs(propertyName));
}
