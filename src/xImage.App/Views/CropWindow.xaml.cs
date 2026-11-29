using System.Globalization;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using ImageMagick;
using xImage.Core.Services;

namespace xImage.App.Views;

public partial class CropWindow : Window
{
    private readonly MagickImage _source;
    private bool _dragging;
    private System.Windows.Point _startPt;
    private Rect _selectionViewRect;
    private double _lockedAspect;

    public MagickImage? CroppedImage { get; private set; }

    public CropWindow(MagickImage source)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);
        _source = new MagickImage(source);
        ImgView.Source = ImageLoaderService.MagickImageToBitmapSource(_source);
    }

    private void CmbRatio_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (CmbRatio.SelectedItem is ComboBoxItem cbi &&
            double.TryParse(cbi.Tag?.ToString(), CultureInfo.InvariantCulture, out var r))
        {
            _lockedAspect = r;
        }
    }

    private void Stage_MouseDown(object sender, MouseButtonEventArgs e)
    {
        _dragging = true;
        _startPt = e.GetPosition(Stage);
        Stage.CaptureMouse();
        CropBox.Visibility = Visibility.Visible;
    }

    private void Stage_MouseMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        if (!_dragging) return;
        var cur = e.GetPosition(Stage);
        double dx = cur.X - _startPt.X;
        double dy = cur.Y - _startPt.Y;

        if (_lockedAspect > 0)
        {
            double absW = Math.Abs(dx);
            double targetH = absW / _lockedAspect;
            dy = Math.Sign(dy == 0 ? 1 : dy) * targetH;
        }

        double x = dx >= 0 ? _startPt.X : _startPt.X + dx;
        double y = dy >= 0 ? _startPt.Y : _startPt.Y + dy;
        double w = Math.Abs(dx);
        double h = Math.Abs(dy);

        _selectionViewRect = new Rect(x, y, w, h);
        Canvas.SetLeft(CropBox, x);
        Canvas.SetTop(CropBox, y);
        CropBox.Width = w;
        CropBox.Height = h;

        var imgRect = MapViewRectToImageRect(_selectionViewRect);
        CropInfoText.Text = $"Selection: {(int)imgRect.Width} × {(int)imgRect.Height} px  (X={(int)imgRect.X}, Y={(int)imgRect.Y})";
    }

    private void Stage_MouseUp(object sender, MouseButtonEventArgs e)
    {
        _dragging = false;
        Stage.ReleaseMouseCapture();
    }

    private Rect MapViewRectToImageRect(Rect viewRect)
    {
        var origin = ImgView.TranslatePoint(new System.Windows.Point(0, 0), Stage);
        double scaleX = _source.Width / Math.Max(1, ImgView.ActualWidth);
        double scaleY = _source.Height / Math.Max(1, ImgView.ActualHeight);

        double ix = Math.Clamp((viewRect.X - origin.X) * scaleX, 0, _source.Width - 1);
        double iy = Math.Clamp((viewRect.Y - origin.Y) * scaleY, 0, _source.Height - 1);
        double iw = Math.Clamp(viewRect.Width * scaleX, 1, _source.Width - ix);
        double ih = Math.Clamp(viewRect.Height * scaleY, 1, _source.Height - iy);
        return new Rect(ix, iy, iw, ih);
    }

    private void Reset_Click(object sender, RoutedEventArgs e)
    {
        CropBox.Visibility = Visibility.Collapsed;
        _selectionViewRect = Rect.Empty;
        CropInfoText.Text = "Drag on image to select crop region";
    }

    private void Apply_Click(object sender, RoutedEventArgs e)
    {
        if (_selectionViewRect.IsEmpty || _selectionViewRect.Width < 4 || _selectionViewRect.Height < 4)
        {
            System.Windows.MessageBox.Show("Please drag a crop rectangle on the image first.", "Crop Board");
            return;
        }
        var r = MapViewRectToImageRect(_selectionViewRect);
        CroppedImage = App.Services.ImageEditor.Crop(_source, (int)r.X, (int)r.Y, (int)r.Width, (int)r.Height);
        DialogResult = true;
    }

    private void Cancel_Click(object sender, RoutedEventArgs e) => DialogResult = false;

    protected override void OnClosed(EventArgs e)
    {
        _source.Dispose();
        base.OnClosed(e);
    }
}
