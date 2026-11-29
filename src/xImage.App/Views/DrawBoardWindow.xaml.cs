using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using ImageMagick;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

public partial class DrawBoardWindow : Window
{
    private readonly MagickImage _baseImage;
    private readonly List<AnnotationObject> _annotations = new();
    private AnnotationObject? _activeDraft;
    private bool _drawing;

    public MagickImage? RenderedImage { get; private set; }

    public DrawBoardWindow(MagickImage source)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);
        _baseImage = new MagickImage(source);
        Redraw();
    }

    private AnnotationToolType SelectedTool()
    {
        if (ToolLine.IsChecked == true) return AnnotationToolType.Line;
        if (ToolRect.IsChecked == true) return AnnotationToolType.Rectangle;
        if (ToolOval.IsChecked == true) return AnnotationToolType.Oval;
        if (ToolHighlight.IsChecked == true) return AnnotationToolType.Highlight;
        if (ToolText.IsChecked == true) return AnnotationToolType.Text;
        if (ToolCallout.IsChecked == true) return AnnotationToolType.Callout;
        if (ToolFreehand.IsChecked == true) return AnnotationToolType.Freehand;
        return AnnotationToolType.Arrow;
    }

    private string SelectedColorHex() =>
        (CmbStrokeColor.SelectedItem as ComboBoxItem)?.Tag?.ToString() ?? "#FF2D2D";

    private System.Windows.Point ToImagePoint(System.Windows.Point stagePt)
    {
        var origin = PreviewImg.TranslatePoint(new System.Windows.Point(0, 0), Stage);
        double scaleX = _baseImage.Width / Math.Max(1, PreviewImg.ActualWidth);
        double scaleY = _baseImage.Height / Math.Max(1, PreviewImg.ActualHeight);
        return new System.Windows.Point(
            Math.Clamp((stagePt.X - origin.X) * scaleX, 0, _baseImage.Width - 1),
            Math.Clamp((stagePt.Y - origin.Y) * scaleY, 0, _baseImage.Height - 1));
    }

    private void Stage_MouseDown(object sender, MouseButtonEventArgs e)
    {
        var pt = ToImagePoint(e.GetPosition(Stage));
        var tool = SelectedTool();
        string colorHex = SelectedColorHex();

        _activeDraft = new AnnotationObject
        {
            ToolType = tool,
            X1 = pt.X,
            Y1 = pt.Y,
            X2 = pt.X + (tool == AnnotationToolType.Text ? 120 : 1),
            Y2 = pt.Y + (tool == AnnotationToolType.Text ? 40 : 1),
            Text = TxtAnnotation.Text,
            FontSize = Math.Max(18, _baseImage.Width * 0.032),
            StrokeColorHex = colorHex,
            FillColorHex = tool == AnnotationToolType.Highlight ? "#70FACC15" : (tool == AnnotationToolType.Callout ? "#F0FFFBEB" : "#00000000"),
            StrokeWidth = SliderWidth.Value * Math.Max(1.0, _baseImage.Width / 900.0),
            DropShadow = ChkShadow.IsChecked == true
        };
        if (tool == AnnotationToolType.Freehand) _activeDraft.Points.Add((pt.X, pt.Y));

        _drawing = true;
        Stage.CaptureMouse();

        if (tool == AnnotationToolType.Text)
        {
            _annotations.Add(_activeDraft);
            _activeDraft = null;
            _drawing = false;
            Stage.ReleaseMouseCapture();
            Redraw();
        }
    }

    private void Stage_MouseMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        if (!_drawing || _activeDraft == null) return;
        var pt = ToImagePoint(e.GetPosition(Stage));
        _activeDraft.X2 = pt.X;
        _activeDraft.Y2 = pt.Y;
        if (_activeDraft.ToolType == AnnotationToolType.Freehand) _activeDraft.Points.Add((pt.X, pt.Y));
        Redraw();
    }

    private void Stage_MouseUp(object sender, MouseButtonEventArgs e)
    {
        if (!_drawing) return;
        _drawing = false;
        Stage.ReleaseMouseCapture();
        if (_activeDraft != null)
        {
            _annotations.Add(_activeDraft);
            _activeDraft = null;
            Redraw();
        }
    }

    private void Redraw()
    {
        var all = _activeDraft != null ? _annotations.Append(_activeDraft) : _annotations;
        using var rendered = App.Services.ImageEditor.RenderAnnotations(_baseImage, all);
        PreviewImg.Source = ImageLoaderService.MagickImageToBitmapSource(rendered);
    }

    private void Undo_Click(object sender, RoutedEventArgs e)
    {
        if (_annotations.Count == 0) return;
        _annotations.RemoveAt(_annotations.Count - 1);
        Redraw();
    }

    private void Clear_Click(object sender, RoutedEventArgs e)
    {
        _annotations.Clear();
        Redraw();
    }

    private void Apply_Click(object sender, RoutedEventArgs e)
    {
        RenderedImage = App.Services.ImageEditor.RenderAnnotations(_baseImage, _annotations);
        DialogResult = true;
    }

    private void Cancel_Click(object sender, RoutedEventArgs e) => DialogResult = false;

    protected override void OnClosed(EventArgs e)
    {
        _baseImage.Dispose();
        base.OnClosed(e);
    }
}
