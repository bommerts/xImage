using System.IO;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Shapes;
using ImageMagick;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

/// <summary>
/// Configurable Contact Sheet builder.
/// </summary>
public sealed class ContactSheetWindow : Window
{
    private readonly List<string> _files;
    private readonly string _defaultDir;
    private readonly System.Windows.Controls.TextBox _txtCols, _txtRows, _txtHeader, _txtFooter;
    private readonly System.Windows.Controls.CheckBox _chkNames, _chkDims, _chkShadow;
    private readonly System.Windows.Controls.Image _previewImg;

    public ContactSheetWindow(List<string> files, string defaultDir)
    {
        _files = files;
        _defaultDir = defaultDir;
        Title = "Contact Sheet Builder";
        Width = 980;
        Height = 700;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var grid = new Grid { Margin = new Thickness(12) };
        grid.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(280) });
        grid.ColumnDefinitions.Add(new ColumnDefinition { Width = new GridLength(1, GridUnitType.Star) });

        var left = new StackPanel { Margin = new Thickness(0, 0, 12, 0) };
        left.Children.Add(new TextBlock { Text = $"{files.Count} image(s) queued", FontWeight = FontWeights.SemiBold, Margin = new Thickness(0, 0, 0, 10) });

        left.Children.Add(new TextBlock { Text = "Columns:" });
        _txtCols = new System.Windows.Controls.TextBox { Text = "4", Margin = new Thickness(0, 2, 0, 8) };
        left.Children.Add(_txtCols);

        left.Children.Add(new TextBlock { Text = "Rows:" });
        _txtRows = new System.Windows.Controls.TextBox { Text = "5", Margin = new Thickness(0, 2, 0, 8) };
        left.Children.Add(_txtRows);

        left.Children.Add(new TextBlock { Text = "Header Text:" });
        _txtHeader = new System.Windows.Controls.TextBox { Text = "Contact Sheet", Margin = new Thickness(0, 2, 0, 8) };
        left.Children.Add(_txtHeader);

        left.Children.Add(new TextBlock { Text = "Footer Text:" });
        _txtFooter = new System.Windows.Controls.TextBox { Text = "Created with xImage", Margin = new Thickness(0, 2, 0, 8) };
        left.Children.Add(_txtFooter);

        _chkNames = new System.Windows.Controls.CheckBox { Content = "Show Filenames", IsChecked = true, Margin = new Thickness(0, 4, 0, 4) };
        _chkDims = new System.Windows.Controls.CheckBox { Content = "Show Dimensions", IsChecked = true, Margin = new Thickness(0, 4, 0, 4) };
        _chkShadow = new System.Windows.Controls.CheckBox { Content = "Drop Shadow", IsChecked = true, Margin = new Thickness(0, 4, 0, 12) };
        left.Children.Add(_chkNames);
        left.Children.Add(_chkDims);
        left.Children.Add(_chkShadow);

        var btnPrev = new System.Windows.Controls.Button { Content = "Generate Preview", Margin = new Thickness(0, 4, 0, 8) };
        btnPrev.Click += (_, _) => UpdatePreview();
        left.Children.Add(btnPrev);

        var btnSave = new System.Windows.Controls.Button { Content = "💾 Save Contact Sheet (PNG/JPG/PDF)..." };
        btnSave.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        btnSave.Click += (_, _) => SaveSheet();
        left.Children.Add(btnSave);

        Grid.SetColumn(left, 0);
        grid.Children.Add(left);

        var previewBorder = new Border { BorderThickness = new Thickness(1), CornerRadius = new CornerRadius(6) };
        previewBorder.SetResourceReference(Border.BorderBrushProperty, "BorderBrush");
        _previewImg = new System.Windows.Controls.Image { Stretch = Stretch.Uniform, Margin = new Thickness(8) };
        previewBorder.Child = _previewImg;
        Grid.SetColumn(previewBorder, 1);
        grid.Children.Add(previewBorder);

        Content = grid;
        UpdatePreview();
    }

    private ContactSheetOptions BuildOptions(int w, int h)
    {
        int.TryParse(_txtCols.Text, out int cols);
        int.TryParse(_txtRows.Text, out int rows);
        return new ContactSheetOptions
        {
            ImagePaths = _files,
            Columns = Math.Clamp(cols, 1, 12),
            Rows = Math.Clamp(rows, 1, 16),
            PageWidthPx = w,
            PageHeightPx = h,
            HeaderText = _txtHeader.Text,
            FooterText = _txtFooter.Text,
            ShowFilenames = _chkNames.IsChecked == true,
            ShowDimensions = _chkDims.IsChecked == true,
            DropShadow = _chkShadow.IsChecked == true
        };
    }

    private void UpdatePreview()
    {
        var pages = App.Services.ContactSheet.GeneratePages(BuildOptions(900, 1272));
        if (pages.Count > 0)
        {
            _previewImg.Source = ImageLoaderService.MagickImageToBitmapSource(pages[0]);
            foreach (var p in pages) p.Dispose();
        }
    }

    private void SaveSheet()
    {
        var dlg = new Microsoft.Win32.SaveFileDialog
        {
            InitialDirectory = _defaultDir,
            FileName = "ContactSheet.png",
            Filter = "PNG Image|*.png|JPEG Image|*.jpg|Multi-Page PDF|*.pdf|Multi-Page TIFF|*.tif"
        };
        if (dlg.ShowDialog() == true)
        {
            App.Services.ContactSheet.SaveContactSheet(BuildOptions(2480, 3508), dlg.FileName);
            System.Windows.MessageBox.Show($"Saved contact sheet to:\n{dlg.FileName}", "Contact Sheet");
            DialogResult = true;
        }
    }
}

/// <summary>
/// Artistic Image Montage / "Wallpaper Anywhere" builder.
/// </summary>
public sealed class MontageWindow : Window
{
    private readonly List<string> _files;
    private readonly string _defaultDir;
    private readonly System.Windows.Controls.TextBox _txtW, _txtH, _txtBg;
    private readonly System.Windows.Controls.CheckBox _chkTilt, _chkShadow;
    private readonly System.Windows.Controls.Image _preview;
    private int _seed = 42;
    private MagickImage? _rendered;

    public MontageWindow(List<string> files, string defaultDir)
    {
        _files = files;
        _defaultDir = defaultDir;
        Title = "Artistic Photo Montage (Wallpaper Anywhere)";
        Width = 1040;
        Height = 680;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var dock = new DockPanel { Margin = new Thickness(12) };
        var top = new WrapPanel { Margin = new Thickness(0, 0, 0, 10) };

        var screen = System.Windows.Forms.Screen.PrimaryScreen?.Bounds ?? new System.Drawing.Rectangle(0, 0, 1920, 1080);
        top.Children.Add(new TextBlock { Text = "Canvas W:", VerticalAlignment = VerticalAlignment.Center });
        _txtW = new System.Windows.Controls.TextBox { Text = screen.Width.ToString(), Width = 70, Margin = new Thickness(4, 0, 10, 0) };
        top.Children.Add(_txtW);
        top.Children.Add(new TextBlock { Text = "H:", VerticalAlignment = VerticalAlignment.Center });
        _txtH = new System.Windows.Controls.TextBox { Text = screen.Height.ToString(), Width = 70, Margin = new Thickness(4, 0, 10, 0) };
        top.Children.Add(_txtH);
        top.Children.Add(new TextBlock { Text = "BG Hex:", VerticalAlignment = VerticalAlignment.Center });
        _txtBg = new System.Windows.Controls.TextBox { Text = "#1B1E26", Width = 78, Margin = new Thickness(4, 0, 12, 0) };
        top.Children.Add(_txtBg);

        _chkTilt = new System.Windows.Controls.CheckBox { Content = "Artistic Tilt", IsChecked = true, Margin = new Thickness(0, 0, 10, 0) };
        _chkShadow = new System.Windows.Controls.CheckBox { Content = "Drop Shadow", IsChecked = true, Margin = new Thickness(0, 0, 12, 0) };
        top.Children.Add(_chkTilt);
        top.Children.Add(_chkShadow);

        var btnShuffle = new System.Windows.Controls.Button { Content = "🎲 Shuffle Layout", Margin = new Thickness(0, 0, 8, 0) };
        btnShuffle.Click += (_, _) => { _seed = Random.Shared.Next(1, 99999); RenderPreview(); };
        top.Children.Add(btnShuffle);

        var btnSave = new System.Windows.Controls.Button { Content = "💾 Save Montage...", Margin = new Thickness(0, 0, 8, 0) };
        btnSave.Click += (_, _) => SaveMontage();
        top.Children.Add(btnSave);

        var btnWall = new System.Windows.Controls.Button { Content = "🖥 Set as Desktop Wallpaper" };
        btnWall.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        btnWall.Click += (_, _) => ApplyWallpaper();
        top.Children.Add(btnWall);

        DockPanel.SetDock(top, Dock.Top);
        dock.Children.Add(top);

        _preview = new System.Windows.Controls.Image { Stretch = Stretch.Uniform };
        dock.Children.Add(_preview);
        Content = dock;

        RenderPreview();
    }

    private MontageOptions BuildOptions()
    {
        int.TryParse(_txtW.Text, out int w);
        int.TryParse(_txtH.Text, out int h);
        return new MontageOptions
        {
            ImagePaths = _files.Take(24).ToList(),
            CanvasWidth = Math.Clamp(w, 640, 7680),
            CanvasHeight = Math.Clamp(h, 480, 4320),
            BackgroundColorHex = _txtBg.Text.Trim(),
            RandomTilt = _chkTilt.IsChecked == true,
            DropShadow = _chkShadow.IsChecked == true,
            Seed = _seed
        };
    }

    private void RenderPreview()
    {
        _rendered?.Dispose();
        var opts = BuildOptions();
        // Fast preview scale
        var prevOpts = new MontageOptions
        {
            ImagePaths = opts.ImagePaths,
            CanvasWidth = 1280,
            CanvasHeight = Math.Max(480, (int)(1280.0 * opts.CanvasHeight / opts.CanvasWidth)),
            BackgroundColorHex = opts.BackgroundColorHex,
            RandomTilt = opts.RandomTilt,
            DropShadow = opts.DropShadow,
            Seed = opts.Seed
        };
        _rendered = App.Services.Montage.GenerateMontage(prevOpts);
        _preview.Source = ImageLoaderService.MagickImageToBitmapSource(_rendered);
    }

    private void SaveMontage()
    {
        var dlg = new Microsoft.Win32.SaveFileDialog { InitialDirectory = _defaultDir, FileName = "xImage_Montage.png", Filter = "PNG|*.png|JPEG|*.jpg" };
        if (dlg.ShowDialog() == true)
        {
            using var full = App.Services.Montage.GenerateMontage(BuildOptions());
            ImageLoaderService.SaveMagickImage(full, dlg.FileName, 94);
            System.Windows.MessageBox.Show($"Montage saved to {dlg.FileName}", "Montage");
        }
    }

    private void ApplyWallpaper()
    {
        string path = System.IO.Path.Combine(System.IO.Path.GetTempPath(), "xImage_montage_wallpaper.png");
        using var full = App.Services.Montage.GenerateMontage(BuildOptions());
        ImageLoaderService.SaveMagickImage(full, path, 96);
        MontageService.SetAsDesktopWallpaper(path, "Fill");
        System.Windows.MessageBox.Show("Montage set as your desktop wallpaper!", "Wallpaper Anywhere");
    }

    protected override void OnClosed(EventArgs e)
    {
        _rendered?.Dispose();
        base.OnClosed(e);
    }
}

/// <summary>
/// Full page-layout Print dialog.
/// </summary>
public sealed class PrintWindow : Window
{
    public PrintWindow(List<string> imagePaths)
    {
        Title = "Print Images — Full Page-Layout Control";
        Width = 480;
        Height = 400;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var sp = new StackPanel { Margin = new Thickness(16) };
        sp.Children.Add(new TextBlock { Text = $"Printing {imagePaths.Count} selected image(s)", FontWeight = FontWeights.SemiBold, Margin = new Thickness(0, 0, 0, 12) });

        var chkLand = new System.Windows.Controls.CheckBox { Content = "Landscape orientation", Margin = new Thickness(0, 4, 0, 8) };
        var chkFit = new System.Windows.Controls.CheckBox { Content = "Fit entire image inside cell (no cropping)", IsChecked = true, Margin = new Thickness(0, 4, 0, 8) };
        var chkNames = new System.Windows.Controls.CheckBox { Content = "Print filename under each image", Margin = new Thickness(0, 4, 0, 12) };
        sp.Children.Add(chkLand);
        sp.Children.Add(chkFit);
        sp.Children.Add(chkNames);

        var gridRow = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, Margin = new Thickness(0, 0, 0, 10) };
        gridRow.Children.Add(new TextBlock { Text = "Cols:", VerticalAlignment = VerticalAlignment.Center });
        var txtCols = new System.Windows.Controls.TextBox { Text = "1", Width = 50, Margin = new Thickness(6, 0, 12, 0) };
        gridRow.Children.Add(txtCols);
        gridRow.Children.Add(new TextBlock { Text = "Rows:", VerticalAlignment = VerticalAlignment.Center });
        var txtRows = new System.Windows.Controls.TextBox { Text = "1", Width = 50, Margin = new Thickness(6, 0, 12, 0) };
        gridRow.Children.Add(txtRows);
        gridRow.Children.Add(new TextBlock { Text = "Margin (in):", VerticalAlignment = VerticalAlignment.Center });
        var txtMargin = new System.Windows.Controls.TextBox { Text = "0.5", Width = 55, Margin = new Thickness(6, 0, 0, 0) };
        gridRow.Children.Add(txtMargin);
        sp.Children.Add(gridRow);

        sp.Children.Add(new TextBlock { Text = "Header Text:" });
        var txtHeader = new System.Windows.Controls.TextBox { Margin = new Thickness(0, 2, 0, 8) };
        sp.Children.Add(txtHeader);

        sp.Children.Add(new TextBlock { Text = "Footer Text:" });
        var txtFooter = new System.Windows.Controls.TextBox { Margin = new Thickness(0, 2, 0, 16) };
        sp.Children.Add(txtFooter);

        var btns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
        var cancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0) };
        cancel.Click += (_, _) => DialogResult = false;
        var print = new System.Windows.Controls.Button { Content = "🖨 Print..." };
        print.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        print.Click += (_, _) =>
        {
            int.TryParse(txtCols.Text, out int c);
            int.TryParse(txtRows.Text, out int r);
            double.TryParse(txtMargin.Text, out double m);
            var opts = new PrintLayoutOptions
            {
                ImagePaths = imagePaths,
                Landscape = chkLand.IsChecked == true,
                Columns = Math.Clamp(c, 1, 6),
                Rows = Math.Clamp(r, 1, 8),
                MarginInches = Math.Clamp(m, 0, 2.5),
                FitToCell = chkFit.IsChecked == true,
                PrintFilename = chkNames.IsChecked == true,
                HeaderText = txtHeader.Text,
                FooterText = txtFooter.Text
            };
            if (App.Services.Print.PrintWithDialog(opts)) DialogResult = true;
        };
        btns.Children.Add(cancel);
        btns.Children.Add(print);
        sp.Children.Add(btns);
        Content = sp;
    }
}

/// <summary>
/// WIA Scanner acquisition & batch scan to PDF/TIFF/JPEG/PNG dialog.
/// </summary>
public sealed class ScannerWindow : Window
{
    private readonly List<MagickImage> _scannedPages = new();
    private readonly string _defaultDir;

    public ScannerWindow(string defaultDir)
    {
        _defaultDir = defaultDir;
        Title = "Acquire from Scanner (Batch Scan to PDF / TIFF / JPEG / PNG)";
        Width = 540;
        Height = 420;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var sp = new StackPanel { Margin = new Thickness(16) };
        var scanners = App.Services.Scanner.EnumerateScanners();
        sp.Children.Add(new TextBlock
        {
            Text = scanners.Count > 0 ? $"Detected {scanners.Count} WIA scanner(s): {string.Join(", ", scanners.Select(s => s.Name))}" : "No active WIA scanners detected (Windows WIA dialog will still allow device selection).",
            TextWrapping = TextWrapping.Wrap,
            Margin = new Thickness(0, 0, 0, 12)
        });

        var pageList = new System.Windows.Controls.ListBox { Height = 150, Margin = new Thickness(0, 0, 0, 10) };
        sp.Children.Add(pageList);

        var scanRow = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, Margin = new Thickness(0, 0, 0, 12) };
        var btnScan = new System.Windows.Controls.Button { Content = "📄 Scan Page...", Margin = new Thickness(0, 0, 8, 0) };
        btnScan.Click += (_, _) =>
        {
            try
            {
                var page = App.Services.Scanner.AcquireSinglePageInteractive();
                if (page != null)
                {
                    _scannedPages.Add(page);
                    pageList.Items.Add($"Page {_scannedPages.Count} ({page.Width} × {page.Height})");
                }
            }
            catch (Exception ex)
            {
                System.Windows.MessageBox.Show($"Scanner acquisition message: {ex.Message}", "Scanner");
            }
        };
        scanRow.Children.Add(btnScan);

        scanRow.Children.Add(new TextBlock { Text = "Save Format:", VerticalAlignment = VerticalAlignment.Center, Margin = new Thickness(10, 0, 6, 0) });
        var cmbFmt = new System.Windows.Controls.ComboBox { Width = 90 };
        foreach (var f in new[] { "pdf", "tif", "jpg", "png" }) cmbFmt.Items.Add(f);
        cmbFmt.SelectedIndex = 0;
        scanRow.Children.Add(cmbFmt);
        sp.Children.Add(scanRow);

        var btns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
        var btnCancel = new System.Windows.Controls.Button { Content = "Close", Margin = new Thickness(0, 0, 8, 0) };
        btnCancel.Click += (_, _) => DialogResult = false;
        var btnSave = new System.Windows.Controls.Button { Content = "💾 Save Scanned Batch..." };
        btnSave.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        btnSave.Click += (_, _) =>
        {
            if (_scannedPages.Count == 0) { System.Windows.MessageBox.Show("Scan at least one page first.", "Scanner"); return; }
            string fmt = cmbFmt.SelectedItem?.ToString() ?? "pdf";
            var dlg = new Microsoft.Win32.SaveFileDialog { InitialDirectory = _defaultDir, FileName = $"Scan_{DateTime.Now:yyyyMMdd_HHmm}.{fmt}", DefaultExt = "." + fmt };
            if (dlg.ShowDialog() == true)
            {
                App.Services.Scanner.SaveScannedBatch(_scannedPages, dlg.FileName, fmt);
                DialogResult = true;
            }
        };
        btns.Children.Add(btnCancel);
        btns.Children.Add(btnSave);
        sp.Children.Add(btns);
        Content = sp;
    }

    protected override void OnClosed(EventArgs e)
    {
        foreach (var p in _scannedPages) p.Dispose();
        base.OnClosed(e);
    }
}

/// <summary>
/// Full-screen interactive rectangular or freehand region capture overlay.
/// </summary>
public sealed class ScreenCaptureOverlayWindow : Window
{
    private readonly MagickImage _screenImg;
    private readonly bool _freehand;
    private readonly Canvas _canvas = new();
    private readonly System.Windows.Shapes.Rectangle _rectShape = new()
    {
        Stroke = new SolidColorBrush(Colors.DeepSkyBlue),
        StrokeThickness = 2,
        Fill = new SolidColorBrush(System.Windows.Media.Color.FromArgb(45, 56, 189, 248)),
        Visibility = Visibility.Collapsed
    };
    private readonly Polyline _polyShape = new()
    {
        Stroke = new SolidColorBrush(Colors.OrangeRed),
        StrokeThickness = 2.5
    };
    private readonly List<(double X, double Y)> _points = new();
    private bool _capturing;
    private System.Windows.Point _start;

    public MagickImage? CapturedImage { get; private set; }

    public ScreenCaptureOverlayWindow(MagickImage fullScreenImage, bool freehand)
    {
        _screenImg = new MagickImage(fullScreenImage);
        _freehand = freehand;
        WindowStyle = WindowStyle.None;
        ResizeMode = ResizeMode.NoResize;
        Topmost = true;
        Cursor = System.Windows.Input.Cursors.Cross;

        var vs = System.Windows.Forms.SystemInformation.VirtualScreen;
        Left = vs.Left;
        Top = vs.Top;
        Width = vs.Width;
        Height = vs.Height;

        var grid = new Grid();
        grid.Children.Add(new System.Windows.Controls.Image { Source = ImageLoaderService.MagickImageToBitmapSource(_screenImg), Stretch = Stretch.Fill });
        _canvas.Children.Add(_rectShape);
        _canvas.Children.Add(_polyShape);
        grid.Children.Add(_canvas);

        var hint = new Border
        {
            Background = new SolidColorBrush(System.Windows.Media.Color.FromArgb(180, 0, 0, 0)),
            CornerRadius = new CornerRadius(6),
            Padding = new Thickness(12, 6, 12, 6),
            HorizontalAlignment = System.Windows.HorizontalAlignment.Center,
            VerticalAlignment = VerticalAlignment.Top,
            Margin = new Thickness(0, 18, 0, 0),
            IsHitTestVisible = false,
            Child = new TextBlock
            {
                Text = freehand ? "Drag to draw a freehand capture region (Esc to cancel)" : "Drag to select a rectangular capture region (Esc to cancel)",
                Foreground = System.Windows.Media.Brushes.White
            }
        };
        grid.Children.Add(hint);
        Content = grid;

        KeyDown += (_, e) => { if (e.Key == Key.Escape) DialogResult = false; };
        MouseLeftButtonDown += OnDown;
        MouseMove += OnMove;
        MouseLeftButtonUp += OnUp;
    }

    private void OnDown(object sender, MouseButtonEventArgs e)
    {
        _capturing = true;
        _start = e.GetPosition(_canvas);
        CaptureMouse();
        if (_freehand)
        {
            _points.Clear();
            _polyShape.Points.Clear();
            _points.Add((_start.X, _start.Y));
            _polyShape.Points.Add(_start);
        }
        else
        {
            _rectShape.Visibility = Visibility.Visible;
            Canvas.SetLeft(_rectShape, _start.X);
            Canvas.SetTop(_rectShape, _start.Y);
            _rectShape.Width = 0;
            _rectShape.Height = 0;
        }
    }

    private void OnMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        if (!_capturing) return;
        var p = e.GetPosition(_canvas);
        if (_freehand)
        {
            _points.Add((p.X, p.Y));
            _polyShape.Points.Add(p);
        }
        else
        {
            Canvas.SetLeft(_rectShape, Math.Min(_start.X, p.X));
            Canvas.SetTop(_rectShape, Math.Min(_start.Y, p.Y));
            _rectShape.Width = Math.Abs(p.X - _start.X);
            _rectShape.Height = Math.Abs(p.Y - _start.Y);
        }
    }

    private void OnUp(object sender, MouseButtonEventArgs e)
    {
        if (!_capturing) return;
        _capturing = false;
        ReleaseMouseCapture();

        double scaleX = _screenImg.Width / Math.Max(1, ActualWidth);
        double scaleY = _screenImg.Height / Math.Max(1, ActualHeight);

        if (_freehand && _points.Count >= 3)
        {
            var scaled = _points.Select(pt => (pt.X * scaleX, pt.Y * scaleY)).ToList();
            CapturedImage = App.Services.ScreenCapture.CaptureFreehandPolygon(_screenImg, scaled);
            DialogResult = true;
        }
        else if (!_freehand && _rectShape.Width > 4 && _rectShape.Height > 4)
        {
            int x = (int)(Canvas.GetLeft(_rectShape) * scaleX);
            int y = (int)(Canvas.GetTop(_rectShape) * scaleY);
            int w = (int)(_rectShape.Width * scaleX);
            int h = (int)(_rectShape.Height * scaleY);
            CapturedImage = App.Services.ImageEditor.Crop(_screenImg, x, y, w, h);
            DialogResult = true;
        }
        else
        {
            DialogResult = false;
        }
    }

    protected override void OnClosed(EventArgs e)
    {
        _screenImg.Dispose();
        base.OnClosed(e);
    }
}

/// <summary>
/// Efficient image email attachment preparer.
/// </summary>
public sealed class EmailWindow : Window
{
    public EmailWindow(List<string> files)
    {
        Title = "Email Images — Efficient Attachments";
        Width = 460;
        Height = 300;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var sp = new StackPanel { Margin = new Thickness(16) };
        sp.Children.Add(new TextBlock { Text = $"Preparing {files.Count} image(s) for email", FontWeight = FontWeights.SemiBold, Margin = new Thickness(0, 0, 0, 12) });

        sp.Children.Add(new TextBlock { Text = "Maximum dimension (pixels):" });
        var cmbSize = new System.Windows.Controls.ComboBox { Margin = new Thickness(0, 4, 0, 10) };
        foreach (var s in new[] { "800", "1280", "1600", "1920", "Original" }) cmbSize.Items.Add(s);
        cmbSize.SelectedIndex = 2;
        sp.Children.Add(cmbSize);

        sp.Children.Add(new TextBlock { Text = "JPEG Quality:" });
        var slQ = new Slider { Minimum = 40, Maximum = 95, Value = 82, Margin = new Thickness(0, 2, 0, 10) };
        sp.Children.Add(slQ);

        var chkZip = new System.Windows.Controls.CheckBox { Content = "Bundle attachments into a single ZIP file", IsChecked = true, Margin = new Thickness(0, 4, 0, 16) };
        sp.Children.Add(chkZip);

        var btns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
        var cancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0) };
        cancel.Click += (_, _) => DialogResult = false;
        var go = new System.Windows.Controls.Button { Content = "✉ Prepare & Compose Email" };
        go.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        go.Click += (_, _) =>
        {
            int maxDim = int.TryParse(cmbSize.SelectedItem?.ToString(), out int d) ? d : 0;
            var (outFiles, totalBytes) = App.Services.EmailExport.PrepareAttachments(new EmailExportOptions
            {
                ImagePaths = files,
                MaxDimensionPx = maxDim,
                JpegQuality = (int)slQ.Value,
                CreateZipArchive = chkZip.IsChecked == true
            });
            EmailExportService.LaunchEmailCompose(outFiles);
            System.Windows.MessageBox.Show($"Prepared {outFiles.Count} attachment file(s) ({ImageItem.FormatFileSize(totalBytes)}).", "Email Images");
            DialogResult = true;
        };
        btns.Children.Add(cancel);
        btns.Children.Add(go);
        sp.Children.Add(btns);
        Content = sp;
    }
}

/// <summary>
/// Full EXIF / IPTC / XMP viewer + Lossless JPEG Comment editor (hotkey D).
/// </summary>
public sealed class ExifCommentWindow : Window
{
    public ExifCommentWindow(string filePath)
    {
        Title = $"EXIF Metadata & JPEG Comment — {System.IO.Path.GetFileName(filePath)}";
        Width = 680;
        Height = 560;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var meta = App.Services.Metadata.ReadMetadata(filePath);
        var dock = new DockPanel { Margin = new Thickness(12) };

        var commentGroup = new System.Windows.Controls.GroupBox { Header = "JPEG Comment (Lossless COM Segment)", Margin = new Thickness(0, 8, 0, 0) };
        var cStack = new StackPanel { Margin = new Thickness(6) };
        var txtComment = new System.Windows.Controls.TextBox
        {
            Text = meta.JpegComment ?? string.Empty,
            Height = 68,
            AcceptsReturn = true,
            TextWrapping = TextWrapping.Wrap,
            IsEnabled = MetadataService.IsJpeg(filePath)
        };
        cStack.Children.Add(txtComment);
        var btnSaveComment = new System.Windows.Controls.Button
        {
            Content = "Save JPEG Comment (Lossless)",
            HorizontalAlignment = System.Windows.HorizontalAlignment.Right,
            Margin = new Thickness(0, 6, 0, 0),
            IsEnabled = MetadataService.IsJpeg(filePath)
        };
        btnSaveComment.Click += (_, _) =>
        {
            App.Services.Metadata.WriteJpegCommentLossless(filePath, txtComment.Text);
            System.Windows.MessageBox.Show("JPEG comment saved without re-encoding image.", "xImage");
        };
        cStack.Children.Add(btnSaveComment);
        commentGroup.Content = cStack;
        DockPanel.SetDock(commentGroup, Dock.Bottom);
        dock.Children.Add(commentGroup);

        var lv = new System.Windows.Controls.ListView { ItemsSource = meta.AllEntries };
        var gv = new GridView();
        gv.Columns.Add(new GridViewColumn { Header = "Group", Width = 160, DisplayMemberBinding = new System.Windows.Data.Binding("Group") });
        gv.Columns.Add(new GridViewColumn { Header = "Tag", Width = 190, DisplayMemberBinding = new System.Windows.Data.Binding("Name") });
        gv.Columns.Add(new GridViewColumn { Header = "Value", Width = 280, DisplayMemberBinding = new System.Windows.Data.Binding("Value") });
        lv.View = gv;
        dock.Children.Add(lv);
        Content = dock;
    }
}

/// <summary>
/// Comprehensive Settings dialog: Theme (Follow System/Light/Dark), GitHub Auto-Update, Viewer, Magnifier, Mouse Wheel, External Editors, Portable Mode.
/// </summary>
public sealed class SettingsWindow : Window
{
    public SettingsWindow()
    {
        Title = "xImage Settings";
        Width = 640;
        Height = 540;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        App.AttachWindowTheme(this);

        var s = App.Services.SettingsService.Settings;
        var dock = new DockPanel { Margin = new Thickness(12) };
        var tabs = new System.Windows.Controls.TabControl();

        // Tab 1: Appearance & Auto-Update
        var tabGen = new StackPanel { Margin = new Thickness(12) };
        tabGen.Children.Add(new TextBlock { Text = "Appearance Theme", FontWeight = FontWeights.Bold, Margin = new Thickness(0, 0, 0, 6) });
        var cmbTheme = new System.Windows.Controls.ComboBox { Width = 240, HorizontalAlignment = System.Windows.HorizontalAlignment.Left, Margin = new Thickness(0, 0, 0, 14) };
        cmbTheme.Items.Add("Follow System (Default)");
        cmbTheme.Items.Add("Light Mode");
        cmbTheme.Items.Add("Dark Mode");
        cmbTheme.SelectedIndex = (int)s.ThemeMode;
        tabGen.Children.Add(cmbTheme);

        tabGen.Children.Add(new TextBlock { Text = "Auto-Update (GitHub Releases)", FontWeight = FontWeights.Bold, Margin = new Thickness(0, 4, 0, 6) });
        var chkAutoUpdate = new System.Windows.Controls.CheckBox { Content = "Automatically check GitHub for new releases and offer auto-update", IsChecked = s.AutoUpdateEnabled, Margin = new Thickness(0, 0, 0, 8) };
        tabGen.Children.Add(chkAutoUpdate);

        var ghRow = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, Margin = new Thickness(0, 0, 0, 14) };
        ghRow.Children.Add(new TextBlock { Text = "Owner:", VerticalAlignment = VerticalAlignment.Center });
        var txtOwner = new System.Windows.Controls.TextBox { Text = s.GitHubOwner, Width = 140, Margin = new Thickness(6, 0, 12, 0) };
        ghRow.Children.Add(txtOwner);
        ghRow.Children.Add(new TextBlock { Text = "Repo:", VerticalAlignment = VerticalAlignment.Center });
        var txtRepo = new System.Windows.Controls.TextBox { Text = s.GitHubRepo, Width = 140, Margin = new Thickness(6, 0, 0, 0) };
        ghRow.Children.Add(txtRepo);
        tabGen.Children.Add(ghRow);

        tabGen.Children.Add(new TextBlock { Text = "Portable Mode & Instances", FontWeight = FontWeights.Bold, Margin = new Thickness(0, 4, 0, 6) });
        var chkPortable = new System.Windows.Controls.CheckBox { Content = "Portable Mode (store settings & thumbnail DB in app folder for USB drives)", IsChecked = App.Services.SettingsService.IsPortableActive, Margin = new Thickness(0, 2, 0, 6) };
        var chkDualInst = new System.Windows.Controls.CheckBox { Content = "Allow Dual / Multiple Instances", IsChecked = s.AllowDualInstances, Margin = new Thickness(0, 2, 0, 6) };
        tabGen.Children.Add(chkPortable);
        tabGen.Children.Add(chkDualInst);
        tabs.Items.Add(new TabItem { Header = "General & Updates", Content = tabGen });

        // Tab 2: Viewer, Mouse Wheel & Magnifier
        var tabView = new StackPanel { Margin = new Thickness(12) };
        tabView.Children.Add(new TextBlock { Text = "Mouse Wheel Action:", Margin = new Thickness(0, 0, 0, 4) });
        var cmbWheel = new System.Windows.Controls.ComboBox { Width = 240, HorizontalAlignment = System.Windows.HorizontalAlignment.Left, Margin = new Thickness(0, 0, 0, 10) };
        cmbWheel.Items.Add("Zoom In / Out");
        cmbWheel.Items.Add("Previous / Next Image");
        cmbWheel.Items.Add("Scroll Vertically");
        cmbWheel.SelectedIndex = (int)s.MouseWheelAction;
        tabView.Children.Add(cmbWheel);

        var chkClickActual = new System.Windows.Controls.CheckBox { Content = "Single-click toggles Best Fit / Actual Size (100%)", IsChecked = s.SingleClickActualSizeToggle, Margin = new Thickness(0, 3, 0, 3) };
        var chkAutoRot = new System.Windows.Controls.CheckBox { Content = "Auto-rotate images using EXIF orientation", IsChecked = s.AutoRotateByExif, Margin = new Thickness(0, 3, 0, 3) };
        var chkSmooth = new System.Windows.Controls.CheckBox { Content = "High-quality smooth scaling", IsChecked = s.SmoothScaling, Margin = new Thickness(0, 3, 0, 3) };
        var chkFsName = new System.Windows.Controls.CheckBox { Content = "Display filename overlay in Full Screen", IsChecked = s.DisplayFilenameInFullScreen, Margin = new Thickness(0, 3, 0, 10) };
        tabView.Children.Add(chkClickActual);
        tabView.Children.Add(chkAutoRot);
        tabView.Children.Add(chkSmooth);
        tabView.Children.Add(chkFsName);

        tabView.Children.Add(new TextBlock { Text = "One-Click Magnifier", FontWeight = FontWeights.Bold, Margin = new Thickness(0, 4, 0, 6) });
        var chkMag = new System.Windows.Controls.CheckBox { Content = "Enable one-click Magnifier on mouse hold", IsChecked = s.MagnifierEnabled, Margin = new Thickness(0, 2, 0, 6) };
        tabView.Children.Add(chkMag);
        var magRow = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal };
        magRow.Children.Add(new TextBlock { Text = "Size (px):", VerticalAlignment = VerticalAlignment.Center });
        var txtMagSize = new System.Windows.Controls.TextBox { Text = s.MagnifierSize.ToString(), Width = 65, Margin = new Thickness(6, 0, 12, 0) };
        magRow.Children.Add(txtMagSize);
        magRow.Children.Add(new TextBlock { Text = "Zoom:", VerticalAlignment = VerticalAlignment.Center });
        var txtMagZoom = new System.Windows.Controls.TextBox { Text = s.MagnifierZoom.ToString("0.0"), Width = 55, Margin = new Thickness(6, 0, 12, 0) };
        magRow.Children.Add(txtMagZoom);
        var cmbMagShape = new System.Windows.Controls.ComboBox { Width = 100 };
        cmbMagShape.Items.Add("Square");
        cmbMagShape.Items.Add("Circle");
        cmbMagShape.SelectedIndex = (int)s.MagnifierShape;
        magRow.Children.Add(cmbMagShape);
        tabView.Children.Add(magRow);
        tabs.Items.Add(new TabItem { Header = "Viewer & Magnifier", Content = tabView });

        // Tab 3: External Editors
        var tabExt = new StackPanel { Margin = new Thickness(12) };
        tabExt.Children.Add(new TextBlock { Text = "External Editors (Hotkey E launches first; Alt+1..9 launch others)", Margin = new Thickness(0, 0, 0, 8) });
        var extList = new System.Windows.Controls.ListBox { Height = 190, Margin = new Thickness(0, 0, 0, 8) };
        var tempEditors = s.ExternalEditors.Select(e => new ExternalEditorEntry { Name = e.Name, ExecutablePath = e.ExecutablePath, ArgumentsTemplate = e.ArgumentsTemplate }).ToList();
        void RefreshExt()
        {
            extList.Items.Clear();
            for (int i = 0; i < tempEditors.Count; i++)
                extList.Items.Add($"[{i + 1}] {tempEditors[i].Name}  ({tempEditors[i].ExecutablePath})");
        }
        RefreshExt();
        tabExt.Children.Add(extList);

        var extBtns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal };
        var btnAddExt = new System.Windows.Controls.Button { Content = "+ Add External Editor...", Margin = new Thickness(0, 0, 8, 0) };
        btnAddExt.Click += (_, _) =>
        {
            var dlg = new Microsoft.Win32.OpenFileDialog { Filter = "Executables|*.exe|All Files|*.*" };
            if (dlg.ShowDialog() == true)
            {
                tempEditors.Add(new ExternalEditorEntry
                {
                    Name = System.IO.Path.GetFileNameWithoutExtension(dlg.FileName),
                    ExecutablePath = dlg.FileName,
                    ArgumentsTemplate = "\"{file}\""
                });
                RefreshExt();
            }
        };
        var btnRemExt = new System.Windows.Controls.Button { Content = "Remove Selected" };
        btnRemExt.Click += (_, _) =>
        {
            if (extList.SelectedIndex >= 0) { tempEditors.RemoveAt(extList.SelectedIndex); RefreshExt(); }
        };
        extBtns.Children.Add(btnAddExt);
        extBtns.Children.Add(btnRemExt);
        tabExt.Children.Add(extBtns);
        tabs.Items.Add(new TabItem { Header = "External Editors", Content = tabExt });

        var bottom = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right, Margin = new Thickness(0, 10, 0, 0) };
        var btnCancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0), Padding = new Thickness(16, 6, 16, 6) };
        btnCancel.Click += (_, _) => DialogResult = false;
        var btnSave = new System.Windows.Controls.Button { Content = "Save Settings", Padding = new Thickness(16, 6, 16, 6) };
        btnSave.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        btnSave.Click += (_, _) =>
        {
            s.ThemeMode = (ThemeMode)Math.Clamp(cmbTheme.SelectedIndex, 0, 2);
            s.AutoUpdateEnabled = chkAutoUpdate.IsChecked == true;
            s.GitHubOwner = txtOwner.Text.Trim();
            s.GitHubRepo = txtRepo.Text.Trim();
            s.AllowDualInstances = chkDualInst.IsChecked == true;
            s.MouseWheelAction = (MouseWheelAction)Math.Clamp(cmbWheel.SelectedIndex, 0, 2);
            s.SingleClickActualSizeToggle = chkClickActual.IsChecked == true;
            s.AutoRotateByExif = chkAutoRot.IsChecked == true;
            s.SmoothScaling = chkSmooth.IsChecked == true;
            s.DisplayFilenameInFullScreen = chkFsName.IsChecked == true;
            s.MagnifierEnabled = chkMag.IsChecked == true;
            if (int.TryParse(txtMagSize.Text, out int ms)) s.MagnifierSize = Math.Clamp(ms, 140, 650);
            if (double.TryParse(txtMagZoom.Text, out double mz)) s.MagnifierZoom = Math.Clamp(mz, 1.5, 8.0);
            s.MagnifierShape = (MagnifierShape)Math.Clamp(cmbMagShape.SelectedIndex, 0, 1);
            s.ExternalEditors = tempEditors;

            if ((chkPortable.IsChecked == true) != App.Services.SettingsService.IsPortableActive)
            {
                App.Services.SettingsService.SetPortableMode(chkPortable.IsChecked == true);
            }
            else
            {
                App.Services.SettingsService.Save();
            }

            App.Services.ThemeService.SetThemeMode(s.ThemeMode);
            DialogResult = true;
        };
        bottom.Children.Add(btnCancel);
        bottom.Children.Add(btnSave);
        DockPanel.SetDock(bottom, Dock.Bottom);
        dock.Children.Add(bottom);
        dock.Children.Add(tabs);
        Content = dock;
    }
}

public sealed class SimpleInputDialog : Window
{
    private readonly System.Windows.Controls.TextBox _input;

    private SimpleInputDialog(string title, string label, string initialValue)
    {
        Title = title;
        Width = 420;
        Height = 165;
        WindowStartupLocation = WindowStartupLocation.CenterOwner;
        ResizeMode = ResizeMode.NoResize;
        App.AttachWindowTheme(this);

        var sp = new StackPanel { Margin = new Thickness(14) };
        sp.Children.Add(new TextBlock { Text = label, Margin = new Thickness(0, 0, 0, 6) });
        _input = new System.Windows.Controls.TextBox { Text = initialValue, Margin = new Thickness(0, 0, 0, 12) };
        sp.Children.Add(_input);

        var btns = new StackPanel { Orientation = System.Windows.Controls.Orientation.Horizontal, HorizontalAlignment = System.Windows.HorizontalAlignment.Right };
        var cancel = new System.Windows.Controls.Button { Content = "Cancel", Margin = new Thickness(0, 0, 8, 0) };
        cancel.Click += (_, _) => DialogResult = false;
        var ok = new System.Windows.Controls.Button { Content = "OK", IsDefault = true };
        ok.SetResourceReference(StyleProperty, "PrimaryButtonStyle");
        ok.Click += (_, _) => DialogResult = true;
        btns.Children.Add(cancel);
        btns.Children.Add(ok);
        sp.Children.Add(btns);
        Content = sp;
    }

    public static string? Prompt(Window owner, string title, string label, string initialValue)
    {
        var dlg = new SimpleInputDialog(title, label, initialValue) { Owner = owner };
        return dlg.ShowDialog() == true ? dlg._input.Text.Trim() : null;
    }
}
