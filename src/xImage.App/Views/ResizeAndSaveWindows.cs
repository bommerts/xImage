using System.IO;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Threading;
using ImageMagick;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

/// <summary>
/// Resize / Resample dialog supporting all 11 FastStone resampling algorithms.
/// </summary>
public sealed class ResizeWindow : Window
{
    private readonly MagickImage _source;
    private readonly System.Windows.Controls.TextBox _txtW;
    private readonly System.Windows.Controls.TextBox _txtH;
    private readonly System.Windows.Controls.CheckBox _chkAspect;
    private readonly System.Windows.Controls.ComboBox _cmbFilter;
    private bool _updating;

    public MagickImage? ResultImage { get; private set; }

    public ResizeWindow(MagickImage source)
    {
        _source = new MagickImage(source);
        Title = "Resize / Resample (11 Algorithms)";
        Width = 440;
        Height = 310;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        ResizeMode = ResizeMode.NoResize;
        App.AttachWindowTheme(this);

        var root = new StackPanel { Margin = new Thickness(16) };
        root.Children.Add(new TextBlock
        {
            Text = $"Original Size: {_source.Width} × {_source.Height} px",
            FontWeight = FontWeights.SemiBold,
            Margin = new Thickness(0, 0, 0, 12)
        });

        var dims = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, Margin = new Thickness(0, 4, 0, 8) };
        dims.Children.Add(new TextBlock { Text = "Width:", VerticalAlignment = VerticalAlignment.Center, Width = 54 });
        _txtW = new System.Windows.Controls.TextBox { Text = _source.Width.ToString(), Width = 95, Margin = new Thickness(0, 0, 14, 0) };
        dims.Children.Add(_txtW);
        dims.Children.Add(new TextBlock { Text = "Height:", VerticalAlignment = VerticalAlignment.Center, Width = 54 });
        _txtH = new System.Windows.Controls.TextBox { Text = _source.Height.ToString(), Width = 95 };
        dims.Children.Add(_txtH);
        root.Children.Add(dims);

        _chkAspect = new System.Windows.Controls.CheckBox { Content = "Preserve aspect ratio", IsChecked = true, Margin = new Thickness(0, 4, 0, 12) };
        root.Children.Add(_chkAspect);

        _txtW.TextChanged += (_, _) =>
        {
            if (_updating || _chkAspect.IsChecked != true) return;
            if (int.TryParse(_txtW.Text, out int nw) && nw > 0)
            {
                _updating = true;
                _txtH.Text = Math.Max(1, (int)Math.Round(nw * (_source.Height / (double)_source.Width))).ToString();
                _updating = false;
            }
        };

        _txtH.TextChanged += (_, _) =>
        {
            if (_updating || _chkAspect.IsChecked != true) return;
            if (int.TryParse(_txtH.Text, out int nh) && nh > 0)
            {
                _updating = true;
                _txtW.Text = Math.Max(1, (int)Math.Round(nh * (_source.Width / (double)_source.Height))).ToString();
                _updating = false;
            }
        };

        root.Children.Add(new TextBlock { Text = "Resampling Algorithm (11 options):", Margin = new Thickness(0, 0, 0, 4) });
        _cmbFilter = new System.Windows.Controls.ComboBox { Margin = new Thickness(0, 0, 0, 18) };
        foreach (var alg in Enum.GetValues<ResampleAlgorithm>()) _cmbFilter.Items.Add(alg);
        _cmbFilter.SelectedItem = App.Services.SettingsService.Settings.DefaultResampleAlgorithm;
        root.Children.Add(_cmbFilter);

        var btns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
        var cancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0), Padding = new Thickness(16, 6, 16, 6) };
        cancel.Click += (_, _) => DialogResult = false;
        var ok = new System.Windows.Controls.Button { Content = "Apply Resize", Padding = new Thickness(16, 6, 16, 6) };
        ok.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        ok.Click += (_, _) =>
        {
            if (!int.TryParse(_txtW.Text, out int w) || !int.TryParse(_txtH.Text, out int h) || w < 1 || h < 1)
            {
                System.Windows.MessageBox.Show("Enter valid positive dimensions.", "Resize");
                return;
            }
            var alg = _cmbFilter.SelectedItem is ResampleAlgorithm a ? a : ResampleAlgorithm.Lanczos3;
            ResultImage = App.Services.ImageEditor.Resize(_source, w, h, alg, ignoreAspectRatio: true);
            DialogResult = true;
        };
        btns.Children.Add(cancel);
        btns.Children.Add(ok);
        root.Children.Add(btns);

        Content = root;
    }

    protected override void OnClosed(EventArgs e)
    {
        _source.Dispose();
        base.OnClosed(e);
    }
}

/// <summary>
/// FastStone-style Save As Quality Comparison window: shows Original vs Compressed preview with live output file size.
/// </summary>
public sealed class SaveAsPreviewWindow : Window
{
    private readonly MagickImage _source;
    private readonly string? _sourcePath;
    private readonly System.Windows.Controls.ComboBox _cmbFormat;
    private readonly Slider _slQuality;
    private readonly System.Windows.Controls.CheckBox _chkExif;
    private readonly System.Windows.Controls.CheckBox _chk444;
    private readonly TextBlock _sizeLabel;
    private readonly System.Windows.Controls.Image _origImg;
    private readonly System.Windows.Controls.Image _compImg;
    private readonly DispatcherTimer _debounce = new() { Interval = TimeSpan.FromMilliseconds(160) };
    private byte[]? _latestEncoded;

    public string? SavedFilePath { get; private set; }

    public SaveAsPreviewWindow(MagickImage source, string? sourcePath)
    {
        _source = new MagickImage(source);
        _sourcePath = sourcePath;
        Title = "Save As — Side-by-Side Quality & File Size Comparison";
        Width = 1060;
        Height = 700;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var dock = new DockPanel { Margin = new Thickness(10) };

        var top = new WrapPanel { Margin = new Thickness(0, 0, 0, 8) };
        top.Children.Add(new TextBlock { Text = "Format:", VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(0, 0, 6, 0) });
        _cmbFormat = new System.Windows.Controls.ComboBox { Width = 90, Margin = new Thickness(0, 0, 14, 0) };
        foreach (var fmt in new[] { "jpg", "webp", "png", "tif", "bmp", "gif", "jxl", "avif", "pdf" }) _cmbFormat.Items.Add(fmt);
        _cmbFormat.SelectedIndex = 0;
        top.Children.Add(_cmbFormat);

        top.Children.Add(new TextBlock { Text = "Quality:", VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(0, 0, 6, 0) });
        _slQuality = new Slider { Width = 160, Minimum = 5, Maximum = 100, Value = App.Services.SettingsService.Settings.DefaultJpegQuality, VerticalAlignment = VerticalAlignment.Center };
        top.Children.Add(_slQuality);

        _chkExif = new System.Windows.Controls.CheckBox { Content = "Preserve EXIF", IsChecked = App.Services.SettingsService.Settings.PreserveExifOnSave, Margin = new Thickness(14, 0, 10, 0) };
        _chk444 = new System.Windows.Controls.CheckBox { Content = "4:4:4 Chroma", IsChecked = false, Margin = new Thickness(0, 0, 14, 0) };
        top.Children.Add(_chkExif);
        top.Children.Add(_chk444);

        _sizeLabel = new TextBlock { Text = "Estimated size: calculating...", FontWeight = FontWeights.Bold, VerticalAlignment = VerticalAlignment.Center };
        top.Children.Add(_sizeLabel);

        DockPanel.SetDock(top, Dock.Top);
        dock.Children.Add(top);

        var bottom = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right, Margin = new Thickness(0, 8, 0, 0) };
        var btnCancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0), Padding = new Thickness(16, 6, 16, 6) };
        btnCancel.Click += (_, _) => DialogResult = false;
        var btnSave = new System.Windows.Controls.Button { Content = "💾 Save File...", Padding = new Thickness(16, 6, 16, 6) };
        btnSave.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        btnSave.Click += SaveFile_Click;
        bottom.Children.Add(btnCancel);
        bottom.Children.Add(btnSave);
        DockPanel.SetDock(bottom, Dock.Bottom);
        dock.Children.Add(bottom);

        var grid = new System.Windows.Controls.Primitives.UniformGrid { Columns = 2 };
        _origImg = new System.Windows.Controls.Image { Stretch = System.Windows.Media.Stretch.Uniform, Source = ImageLoaderService.MagickImageToBitmapSource(_source) };
        _compImg = new System.Windows.Controls.Image { Stretch = System.Windows.Media.Stretch.Uniform };

        grid.Children.Add(WrapPane("Original", _origImg));
        grid.Children.Add(WrapPane("Compressed Output Preview", _compImg));
        dock.Children.Add(grid);
        Content = dock;

        _debounce.Tick += (_, _) => { _debounce.Stop(); RecomputePreview(); };
        _cmbFormat.SelectionChanged += (_, _) => TriggerRecompute();
        _slQuality.ValueChanged += (_, _) => TriggerRecompute();
        _chkExif.Click += (_, _) => TriggerRecompute();
        _chk444.Click += (_, _) => TriggerRecompute();

        RecomputePreview();
    }

    private static Border WrapPane(string title, UIElement child)
    {
        var b = new Border { Margin = new Thickness(4), BorderThickness = new Thickness(1), CornerRadius = new CornerRadius(6) };
        b.SetResourceReference(Border.BorderBrushProperty, "BorderBrush");
        var dp = new DockPanel();
        var tb = new TextBlock { Text = title, FontWeight = FontWeights.SemiBold, HorizontalAlignment = System.Windows.HorizontalAlignment.Center, Margin = new Thickness(4) };
        DockPanel.SetDock(tb, Dock.Top);
        dp.Children.Add(tb);
        dp.Children.Add(child);
        b.Child = dp;
        return b;
    }

    private void TriggerRecompute() { _debounce.Stop(); _debounce.Start(); }

    private void RecomputePreview()
    {
        try
        {
            string fmt = _cmbFormat.SelectedItem?.ToString() ?? "jpg";
            int q = (int)_slQuality.Value;
            _latestEncoded = ImageLoaderService.EncodeMagickImage(_source, fmt, q, _chkExif.IsChecked == true, _chk444.IsChecked == true);
            _sizeLabel.Text = $"Quality {q}%  ·  Output Size: {ImageItem.FormatFileSize(_latestEncoded.Length)}";

            if (fmt != "pdf")
            {
                using var decoded = new MagickImage(_latestEncoded);
                _compImg.Source = ImageLoaderService.MagickImageToBitmapSource(decoded);
            }
            else
            {
                _compImg.Source = _origImg.Source;
            }
        }
        catch (Exception ex)
        {
            _sizeLabel.Text = $"Preview error: {ex.Message}";
        }
    }

    private void SaveFile_Click(object sender, RoutedEventArgs e)
    {
        string fmt = _cmbFormat.SelectedItem?.ToString() ?? "jpg";
        var dlg = new Microsoft.Win32.SaveFileDialog
        {
            FileName = Path.GetFileNameWithoutExtension(_sourcePath ?? "image") + "." + fmt,
            DefaultExt = "." + fmt,
            Filter = $"{fmt.ToUpperInvariant()} File|*.{fmt}|All Files|*.*"
        };
        if (dlg.ShowDialog() == true)
        {
            if (_latestEncoded != null) File.WriteAllBytes(dlg.FileName, _latestEncoded);
            else ImageLoaderService.SaveMagickImage(_source, dlg.FileName, (int)_slQuality.Value, _chkExif.IsChecked == true, _chk444.IsChecked == true);
            SavedFilePath = dlg.FileName;
            DialogResult = true;
        }
    }

    protected override void OnClosed(EventArgs e)
    {
        _source.Dispose();
        base.OnClosed(e);
    }
}
