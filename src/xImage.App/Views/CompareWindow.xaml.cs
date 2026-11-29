using System.IO;
using System.Windows;
using System.Windows.Controls;
using xImage.App.Controls;
using xImage.Core.Models;

namespace xImage.App.Views;

public partial class CompareWindow : Window
{
    private readonly List<ImageCanvasControl> _canvases = new();
    private readonly List<string> _paths;
    private bool _syncing;

    public CompareWindow(List<string> imagePaths)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);
        _paths = imagePaths.Take(4).ToList();
        RebuildPanes();
    }

    private void RebuildPanes()
    {
        CompareGrid.Children.Clear();
        _canvases.Clear();

        CompareGrid.Columns = _paths.Count <= 1 ? 1 : 2;
        CompareGrid.Rows = _paths.Count <= 2 ? 1 : 2;

        foreach (var path in _paths.ToList())
        {
            var card = new Border
            {
                Margin = new Thickness(4),
                BorderThickness = new Thickness(1),
                CornerRadius = new CornerRadius(6)
            };
            card.SetResourceReference(Border.BorderBrushProperty, "BorderBrush");
            card.SetResourceReference(Border.BackgroundProperty, "SurfaceBgBrush");

            var dock = new DockPanel();
            var header = new Border { Padding = new Thickness(8, 5, 8, 5) };
            header.SetResourceReference(Border.BackgroundProperty, "PanelBgBrush");

            var meta = App.Services.Metadata.ReadMetadata(path);
            var dbMeta = App.Services.DatabaseService.GetFileMeta(path);

            var headerGrid = new DockPanel();
            headerGrid.Children.Add(new TextBlock
            {
                Text = $"{Path.GetFileName(path)}  ({meta.Width}×{meta.Height}, {ImageItem.FormatFileSize(meta.FileSizeBytes)})",
                FontWeight = FontWeights.SemiBold,
                VerticalAlignment = VerticalAlignment.Center
            });

            var actions = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
            DockPanel.SetDock(actions, Dock.Right);

            var tagCheck = new System.Windows.Controls.CheckBox { Content = "Tag", IsChecked = dbMeta.IsTagged, Margin = new Thickness(0, 0, 8, 0) };
            tagCheck.Click += (_, _) => App.Services.DatabaseService.SetTagged(path, tagCheck.IsChecked == true);

            var rateCombo = new System.Windows.Controls.ComboBox { Width = 66, Margin = new Thickness(0, 0, 8, 0) };
            foreach (var r in new[] { "0★", "1★", "2★", "3★", "4★", "5★" }) rateCombo.Items.Add(r);
            rateCombo.SelectedIndex = Math.Clamp(dbMeta.Rating, 0, 5);
            rateCombo.SelectionChanged += (_, _) => App.Services.DatabaseService.SetRating(path, rateCombo.SelectedIndex);

            var delBtn = new System.Windows.Controls.Button { Content = "🗑 Delete", Padding = new Thickness(6, 2, 6, 2) };
            delBtn.Click += (_, _) =>
            {
                if (System.Windows.MessageBox.Show($"Delete {Path.GetFileName(path)}?", "Cull Shot", MessageBoxButton.YesNo, MessageBoxImage.Warning) == MessageBoxResult.Yes)
                {
                    try { File.Delete(path); } catch { }
                    _paths.Remove(path);
                    RebuildPanes();
                }
            };

            actions.Children.Add(tagCheck);
            actions.Children.Add(rateCombo);
            actions.Children.Add(delBtn);
            headerGrid.Children.Add(actions);
            header.Child = headerGrid;
            DockPanel.SetDock(header, Dock.Top);
            dock.Children.Add(header);

            // EXIF footer
            var footerText = new TextBlock
            {
                Text = $"Camera: {meta.CameraModel ?? "—"} | {meta.ExposureTime ?? "—"} | {meta.FNumber ?? "—"} | ISO {meta.IsoSpeed ?? "—"}",
                FontSize = 11,
                Margin = new Thickness(8, 3, 8, 4)
            };
            footerText.SetResourceReference(TextBlock.ForegroundProperty, "TextSecondaryBrush");
            DockPanel.SetDock(footerText, Dock.Bottom);
            dock.Children.Add(footerText);

            var canvas = new ImageCanvasControl();
            try
            {
                var bmp = App.Services.ImageLoader.LoadBitmapSource(path, 0, true);
                canvas.SetImage(bmp, fitToWindow: true);
            }
            catch { }

            canvas.ViewTransformChanged += (s, t) =>
            {
                if (_syncing || ChkSyncView.IsChecked != true) return;
                _syncing = true;
                foreach (var other in _canvases)
                {
                    if (!ReferenceEquals(other, s))
                        other.SetViewTransform(t.Zoom, t.OffsetX, t.OffsetY, suppressEvent: true);
                }
                _syncing = false;
            };

            _canvases.Add(canvas);
            dock.Children.Add(canvas);
            card.Child = dock;
            CompareGrid.Children.Add(card);
        }
    }

    private void FitAll_Click(object sender, RoutedEventArgs e) { foreach (var c in _canvases) c.FitToWindow(); }
    private void ActualAll_Click(object sender, RoutedEventArgs e) { foreach (var c in _canvases) c.SetActualSize(); }
    private void ZoomInAll_Click(object sender, RoutedEventArgs e) { foreach (var c in _canvases) c.ZoomIn(); }
    private void ZoomOutAll_Click(object sender, RoutedEventArgs e) { foreach (var c in _canvases) c.ZoomOut(); }
}
