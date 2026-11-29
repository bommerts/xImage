using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Threading;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Controls;

public enum CanvasInteractionTool
{
    View = 0,
    CloneStamp = 1,
    HealingBrush = 2,
    RedEyeRemoval = 3
}

public partial class ImageCanvasControl : System.Windows.Controls.UserControl
{
    private BitmapSource? _source;
    private double _zoom = 1.0;
    private bool _isFitToWindow = true;
    private bool _isPanning;
    private bool _isMagnifying;
    private bool _didDrag;
    private System.Windows.Point _mouseDownPos;
    private System.Windows.Point _panStartTranslate;
    private double _touchSwipeAccumX;

    // Retouching state
    private System.Windows.Point? _cloneSourceImagePoint;
    private System.Windows.Point _redEyeStartViewPos;
    private bool _isSelectingRedEye;

    // Animation support (GIF/WebP)
    private List<AnimatedFrame>? _animatedFrames;
    private int _animatedFrameIndex;
    private readonly DispatcherTimer _animTimer = new();

    public CanvasInteractionTool ActiveTool { get; set; } = CanvasInteractionTool.View;
    public double BrushRadius { get; set; } = 24;
    public double BrushHardness { get; set; } = 0.5;

    public double ZoomFactor => _zoom;
    public bool IsFitToWindow => _isFitToWindow;
    public double TranslateX => ImgTranslate.X;
    public double TranslateY => ImgTranslate.Y;

    public event EventHandler<double>? ZoomChanged;
    public event EventHandler<(double Zoom, double OffsetX, double OffsetY)>? ViewTransformChanged;
    public event EventHandler? RequestNextImage;
    public event EventHandler? RequestPreviousImage;
    public event EventHandler<CloneHealStroke>? CloneOrHealApplied;
    public event EventHandler<Int32Rect>? RedEyeRegionSelected;

    public ImageCanvasControl()
    {
        InitializeComponent();
        _animTimer.Tick += AnimTimer_Tick;
    }

    public void SetImage(BitmapSource? bitmap, bool fitToWindow = true)
    {
        StopAnimation();
        _source = bitmap;
        MainImage.Source = bitmap;
        MagnifierImage.Source = bitmap;

        if (bitmap == null) return;

        var smooth = App.Services?.SettingsService.Settings.SmoothScaling ?? true;
        RenderOptions.SetBitmapScalingMode(MainImage, smooth ? BitmapScalingMode.HighQuality : BitmapScalingMode.NearestNeighbor);

        if (fitToWindow) FitToWindow();
        else ApplyTransform();
    }

    public void StartAnimation(List<AnimatedFrame> frames)
    {
        StopAnimation();
        if (frames.Count <= 1) return;
        _animatedFrames = frames;
        _animatedFrameIndex = 0;
        _animTimer.Interval = TimeSpan.FromMilliseconds(Math.Max(20, frames[0].DelayMs));
        _animTimer.Start();
    }

    public void StopAnimation()
    {
        _animTimer.Stop();
        _animatedFrames = null;
    }

    private void AnimTimer_Tick(object? sender, EventArgs e)
    {
        if (_animatedFrames == null || _animatedFrames.Count == 0) return;
        _animatedFrameIndex = (_animatedFrameIndex + 1) % _animatedFrames.Count;
        var frame = _animatedFrames[_animatedFrameIndex];
        _source = frame.Image;
        MainImage.Source = frame.Image;
        MagnifierImage.Source = frame.Image;
        _animTimer.Interval = TimeSpan.FromMilliseconds(Math.Max(20, frame.DelayMs));
    }

    public void FitToWindow()
    {
        if (_source == null || RootGrid.ActualWidth <= 4 || RootGrid.ActualHeight <= 4)
        {
            _isFitToWindow = true;
            return;
        }

        double scaleX = RootGrid.ActualWidth / _source.PixelWidth;
        double scaleY = RootGrid.ActualHeight / _source.PixelHeight;
        _zoom = Math.Min(1.0, Math.Min(scaleX, scaleY));
        if (scaleX < 1.0 || scaleY < 1.0)
            _zoom = Math.Min(scaleX, scaleY);
        else
            _zoom = Math.Min(scaleX, scaleY); // Fill best-fit smoothly

        _isFitToWindow = true;
        ImgTranslate.X = 0;
        ImgTranslate.Y = 0;
        ApplyTransform();
    }

    public void SetActualSize()
    {
        _zoom = 1.0;
        _isFitToWindow = false;
        ImgTranslate.X = 0;
        ImgTranslate.Y = 0;
        ApplyTransform();
    }

    public void ToggleFitAndActualSize()
    {
        if (_isFitToWindow || Math.Abs(_zoom - 1.0) > 0.05)
            SetActualSize();
        else
            FitToWindow();
    }

    public void SetZoom(double newZoom, bool suppressEvent = false)
    {
        _zoom = Math.Clamp(newZoom, 0.05, 16.0);
        _isFitToWindow = false;
        ApplyTransform(suppressEvent);
    }

    public void SetViewTransform(double zoom, double offsetX, double offsetY, bool suppressEvent = true)
    {
        _zoom = Math.Clamp(zoom, 0.05, 16.0);
        _isFitToWindow = false;
        ImgTranslate.X = offsetX;
        ImgTranslate.Y = offsetY;
        ApplyTransform(suppressEvent);
    }

    public void ZoomIn() => SetZoom(_zoom * 1.25);
    public void ZoomOut() => SetZoom(_zoom / 1.25);

    private void ApplyTransform(bool suppressEvent = false)
    {
        ImgScale.ScaleX = _zoom;
        ImgScale.ScaleY = _zoom;
        if (!suppressEvent)
        {
            ZoomChanged?.Invoke(this, _zoom);
            ViewTransformChanged?.Invoke(this, (_zoom, ImgTranslate.X, ImgTranslate.Y));
        }
    }

    private void RootGrid_SizeChanged(object sender, SizeChangedEventArgs e)
    {
        if (_isFitToWindow && _source != null) FitToWindow();
    }

    private void RootGrid_MouseWheel(object sender, MouseWheelEventArgs e)
    {
        var action = App.Services?.SettingsService.Settings.MouseWheelAction ?? MouseWheelAction.Zoom;
        if (Keyboard.Modifiers == ModifierKeys.Control) action = MouseWheelAction.Zoom;

        if (action == MouseWheelAction.NextPreviousImage)
        {
            if (e.Delta > 0) RequestPreviousImage?.Invoke(this, EventArgs.Empty);
            else RequestNextImage?.Invoke(this, EventArgs.Empty);
            e.Handled = true;
            return;
        }

        if (action == MouseWheelAction.Scroll)
        {
            ImgTranslate.Y += e.Delta * 0.5;
            ApplyTransform();
            e.Handled = true;
            return;
        }

        // Default: Zoom around cursor
        double factor = e.Delta > 0 ? 1.18 : (1.0 / 1.18);
        SetZoom(_zoom * factor);
        e.Handled = true;
    }

    private void RootGrid_MouseLeftButtonDown(object sender, MouseButtonEventArgs e)
    {
        if (_source == null) return;
        Focus();
        _mouseDownPos = e.GetPosition(RootGrid);
        _didDrag = false;
        RootGrid.CaptureMouse();

        if (ActiveTool == CanvasInteractionTool.RedEyeRemoval)
        {
            _isSelectingRedEye = true;
            _redEyeStartViewPos = _mouseDownPos;
            SelectionRect.Visibility = Visibility.Visible;
            Canvas.SetLeft(SelectionRect, _mouseDownPos.X);
            Canvas.SetTop(SelectionRect, _mouseDownPos.Y);
            SelectionRect.Width = 0;
            SelectionRect.Height = 0;
            return;
        }

        if (ActiveTool is CanvasInteractionTool.CloneStamp or CanvasInteractionTool.HealingBrush)
        {
            var imgPt = ViewToImagePoint(_mouseDownPos);
            if (Keyboard.Modifiers.HasFlag(ModifierKeys.Alt))
            {
                _cloneSourceImagePoint = imgPt;
                return;
            }

            if (_cloneSourceImagePoint.HasValue)
            {
                CloneOrHealApplied?.Invoke(this, new CloneHealStroke
                {
                    SourceX = _cloneSourceImagePoint.Value.X,
                    SourceY = _cloneSourceImagePoint.Value.Y,
                    TargetX = imgPt.X,
                    TargetY = imgPt.Y,
                    Radius = BrushRadius,
                    Hardness = BrushHardness,
                    IsHealing = ActiveTool == CanvasInteractionTool.HealingBrush
                });
            }
            return;
        }

        var settings = App.Services?.SettingsService.Settings;
        bool canPan = !_isFitToWindow &&
                      (_source.PixelWidth * _zoom > RootGrid.ActualWidth ||
                       _source.PixelHeight * _zoom > RootGrid.ActualHeight);

        if (canPan)
        {
            _isPanning = true;
            _panStartTranslate = new System.Windows.Point(ImgTranslate.X, ImgTranslate.Y);
            Cursor = System.Windows.Input.Cursors.SizeAll;
        }
        else if (settings?.MagnifierEnabled == true)
        {
            _isMagnifying = true;
            ShowMagnifierAt(_mouseDownPos);
        }
    }

    private void RootGrid_MouseMove(object sender, System.Windows.Input.MouseEventArgs e)
    {
        if (_source == null) return;
        var pos = e.GetPosition(RootGrid);

        if (ActiveTool is CanvasInteractionTool.CloneStamp or CanvasInteractionTool.HealingBrush)
        {
            double diameter = Math.Max(8, BrushRadius * 2 * _zoom);
            BrushCursor.Visibility = Visibility.Visible;
            BrushCursor.Width = diameter;
            BrushCursor.Height = diameter;
            Canvas.SetLeft(BrushCursor, pos.X - diameter * 0.5);
            Canvas.SetTop(BrushCursor, pos.Y - diameter * 0.5);
        }
        else
        {
            BrushCursor.Visibility = Visibility.Collapsed;
        }

        if (_isSelectingRedEye)
        {
            double x = Math.Min(_redEyeStartViewPos.X, pos.X);
            double y = Math.Min(_redEyeStartViewPos.Y, pos.Y);
            double w = Math.Abs(pos.X - _redEyeStartViewPos.X);
            double h = Math.Abs(pos.Y - _redEyeStartViewPos.Y);
            Canvas.SetLeft(SelectionRect, x);
            Canvas.SetTop(SelectionRect, y);
            SelectionRect.Width = w;
            SelectionRect.Height = h;
            return;
        }

        if (_isPanning && e.LeftButton == MouseButtonState.Pressed)
        {
            double dx = pos.X - _mouseDownPos.X;
            double dy = pos.Y - _mouseDownPos.Y;
            if (Math.Abs(dx) > 4 || Math.Abs(dy) > 4) _didDrag = true;
            ImgTranslate.X = _panStartTranslate.X + dx;
            ImgTranslate.Y = _panStartTranslate.Y + dy;
            ApplyTransform();
            return;
        }

        if (_isMagnifying && e.LeftButton == MouseButtonState.Pressed)
        {
            if (Math.Abs(pos.X - _mouseDownPos.X) > 4 || Math.Abs(pos.Y - _mouseDownPos.Y) > 4)
                _didDrag = true;
            ShowMagnifierAt(pos);
        }
    }

    private void RootGrid_MouseLeftButtonUp(object sender, MouseButtonEventArgs e)
    {
        RootGrid.ReleaseMouseCapture();
        var pos = e.GetPosition(RootGrid);

        if (_isSelectingRedEye)
        {
            _isSelectingRedEye = false;
            SelectionRect.Visibility = Visibility.Collapsed;
            var p1 = ViewToImagePoint(_redEyeStartViewPos);
            var p2 = ViewToImagePoint(pos);
            int rx = (int)Math.Min(p1.X, p2.X);
            int ry = (int)Math.Min(p1.Y, p2.Y);
            int rw = (int)Math.Abs(p2.X - p1.X);
            int rh = (int)Math.Abs(p2.Y - p1.Y);
            if (rw >= 4 && rh >= 4)
            {
                RedEyeRegionSelected?.Invoke(this, new Int32Rect(rx, ry, rw, rh));
            }
            return;
        }

        bool wasPanningOrMag = _isPanning || _isMagnifying;
        _isPanning = false;
        _isMagnifying = false;
        MagnifierBorder.Visibility = Visibility.Collapsed;
        Cursor = System.Windows.Input.Cursors.Arrow;

        // Single-click toggle between Best Fit and Actual Size (when not dragging or using a retouch tool)
        if (wasPanningOrMag && !_didDrag && ActiveTool == CanvasInteractionTool.View)
        {
            if (App.Services?.SettingsService.Settings.SingleClickActualSizeToggle == true)
            {
                ToggleFitAndActualSize();
            }
        }
    }

    private void ShowMagnifierAt(System.Windows.Point viewPos)
    {
        if (_source == null) return;
        var settings = App.Services?.SettingsService.Settings;
        int size = Math.Clamp(settings?.MagnifierSize ?? 320, 140, 650);
        double magZoom = Math.Clamp(settings?.MagnifierZoom ?? 2.5, 1.5, 8.0);
        bool circle = settings?.MagnifierShape == MagnifierShape.Circle;

        MagnifierBorder.Width = size;
        MagnifierBorder.Height = size;
        MagnifierBorder.CornerRadius = circle ? new CornerRadius(size * 0.5) : new CornerRadius(8);
        MagnifierBorder.Visibility = Visibility.Visible;
        MagnifierBadge.Text = $"{magZoom:0.0}×";

        CrossV.X1 = CrossV.X2 = size * 0.5;
        CrossV.Y1 = size * 0.5 - 12;
        CrossV.Y2 = size * 0.5 + 12;
        CrossH.Y1 = CrossH.Y2 = size * 0.5;
        CrossH.X1 = size * 0.5 - 12;
        CrossH.X2 = size * 0.5 + 12;

        double left = Math.Clamp(viewPos.X - size * 0.5, 4, Math.Max(4, RootGrid.ActualWidth - size - 4));
        double top = Math.Clamp(viewPos.Y - size * 0.5, 4, Math.Max(4, RootGrid.ActualHeight - size - 4));
        Canvas.SetLeft(MagnifierBorder, left);
        Canvas.SetTop(MagnifierBorder, top);

        var imgPt = ViewToImagePoint(viewPos);
        var tg = new TransformGroup();
        tg.Children.Add(new ScaleTransform(magZoom, magZoom));
        tg.Children.Add(new TranslateTransform(size * 0.5 - imgPt.X * magZoom, size * 0.5 - imgPt.Y * magZoom));
        MagnifierImage.RenderTransform = tg;
        MagnifierImage.HorizontalAlignment = System.Windows.HorizontalAlignment.Left;
        MagnifierImage.VerticalAlignment = VerticalAlignment.Top;
    }

    public System.Windows.Point ViewToImagePoint(System.Windows.Point viewPoint)
    {
        if (_source == null) return new System.Windows.Point(0, 0);
        double cx = RootGrid.ActualWidth * 0.5 + ImgTranslate.X;
        double cy = RootGrid.ActualHeight * 0.5 + ImgTranslate.Y;
        double imgX = (viewPoint.X - cx) / _zoom + _source.PixelWidth * 0.5;
        double imgY = (viewPoint.Y - cy) / _zoom + _source.PixelHeight * 0.5;
        return new System.Windows.Point(
            Math.Clamp(imgX, 0, _source.PixelWidth - 1),
            Math.Clamp(imgY, 0, _source.PixelHeight - 1));
    }

    // Touch support: Pinch to Zoom, Pan, and Swipe Left/Right for Next/Previous image
    private void RootGrid_ManipulationStarting(object sender, ManipulationStartingEventArgs e)
    {
        e.ManipulationContainer = RootGrid;
        e.Mode = ManipulationModes.Scale | ManipulationModes.Translate;
        _touchSwipeAccumX = 0;
    }

    private void RootGrid_ManipulationDelta(object sender, ManipulationDeltaEventArgs e)
    {
        double scaleDelta = e.DeltaManipulation.Scale.X;
        if (Math.Abs(scaleDelta - 1.0) > 0.005)
        {
            SetZoom(_zoom * scaleDelta);
        }

        if (!_isFitToWindow)
        {
            ImgTranslate.X += e.DeltaManipulation.Translation.X;
            ImgTranslate.Y += e.DeltaManipulation.Translation.Y;
            ApplyTransform();
        }
        else
        {
            _touchSwipeAccumX += e.DeltaManipulation.Translation.X;
        }
    }

    private void RootGrid_ManipulationCompleted(object sender, ManipulationCompletedEventArgs e)
    {
        if (_isFitToWindow && Math.Abs(_touchSwipeAccumX) > 90)
        {
            if (_touchSwipeAccumX < 0) RequestNextImage?.Invoke(this, EventArgs.Empty);
            else RequestPreviousImage?.Invoke(this, EventArgs.Empty);
        }
        _touchSwipeAccumX = 0;
    }
}
