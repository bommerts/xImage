using System.IO;
using System.Windows;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Animation;
using System.Windows.Media.Imaging;
using System.Windows.Threading;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

public partial class SlideshowWindow : Window
{
    private readonly List<string> _originalPaths;
    private List<string> _playlist = new();
    private readonly List<string> _musicFiles = new();
    private readonly DispatcherTimer _slideTimer = new();
    private readonly MediaPlayer _musicPlayer = new();
    private int _currentIndex = -1;
    private int _musicIndex;
    private bool _isPlaying;
    private bool _isPaused;

    public SlideshowWindow(List<string> imagePaths)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);
        _originalPaths = new List<string>(imagePaths);

        foreach (var t in SlideshowTransitionCatalog.All)
        {
            CmbTransitions.Items.Add($"#{t.Id:000} [{t.Category}] {t.Name}");
        }
        CmbTransitions.SelectedIndex = 0;

        _slideTimer.Tick += (_, _) => ShowNextSlide(1);
        _musicPlayer.MediaEnded += (_, _) => PlayNextMusicTrack();
    }

    private void AddMusic_Click(object sender, RoutedEventArgs e)
    {
        var dlg = new Microsoft.Win32.OpenFileDialog
        {
            Title = "Select Background Music",
            Multiselect = true,
            Filter = "Audio Files|*.mp3;*.wma;*.wav;*.flac;*.m4a;*.aac|All Files|*.*"
        };
        if (dlg.ShowDialog() == true)
        {
            foreach (var f in dlg.FileNames)
            {
                _musicFiles.Add(f);
                MusicList.Items.Add(Path.GetFileName(f));
            }
        }
    }

    private void ClearMusic_Click(object sender, RoutedEventArgs e)
    {
        _musicFiles.Clear();
        MusicList.Items.Clear();
    }

    private void StartPlay_Click(object sender, RoutedEventArgs e)
    {
        _playlist = new List<string>(_originalPaths);
        if (ChkShuffle.IsChecked == true)
        {
            _playlist = _playlist.OrderBy(_ => Random.Shared.Next()).ToList();
        }
        if (_playlist.Count == 0) return;

        SetupPanel.Visibility = Visibility.Collapsed;
        WindowStyle = WindowStyle.None;
        WindowState = WindowState.Maximized;

        _isPlaying = true;
        _isPaused = false;
        _currentIndex = -1;
        _slideTimer.Interval = TimeSpan.FromSeconds(SliderInterval.Value);

        if (_musicFiles.Count > 0)
        {
            _musicIndex = 0;
            StartCurrentMusicTrack();
        }

        ShowNextSlide(1);
        _slideTimer.Start();
    }

    private void StartCurrentMusicTrack()
    {
        if (_musicFiles.Count == 0) return;
        try
        {
            _musicPlayer.Open(new Uri(_musicFiles[_musicIndex], UriKind.Absolute));
            _musicPlayer.Volume = SliderVolume.Value;
            _musicPlayer.Play();
        }
        catch { }
    }

    private void PlayNextMusicTrack()
    {
        if (_musicFiles.Count == 0 || !_isPlaying) return;
        _musicIndex = (_musicIndex + 1) % _musicFiles.Count;
        StartCurrentMusicTrack();
    }

    private void ShowNextSlide(int delta)
    {
        if (_playlist.Count == 0) return;
        int next = _currentIndex + delta;
        if (next >= _playlist.Count)
        {
            if (ChkLoop.IsChecked == true) next = 0;
            else { StopSlideshow(); return; }
        }
        if (next < 0) next = _playlist.Count - 1;
        _currentIndex = next;

        string path = _playlist[_currentIndex];
        BitmapSource? nextBmp;
        try
        {
            nextBmp = App.Services.ImageLoader.LoadBitmapSource(path, 0, true);
        }
        catch
        {
            return;
        }

        var trans = ChkRandomTrans.IsChecked == true
            ? SlideshowTransitionCatalog.PickRandom()
            : SlideshowTransitionCatalog.GetById(Math.Max(1, CmbTransitions.SelectedIndex + 1));

        BackImage.Source = FrontImage.Source;
        FrontImage.Source = nextBmp;
        RunTransitionAnimation(trans, TimeSpan.FromSeconds(SliderDuration.Value));

        CaptionBar.Visibility = ChkShowCaption.IsChecked == true ? Visibility.Visible : Visibility.Collapsed;
        SlideCaptionText.Text = $"[{_currentIndex + 1}/{_playlist.Count}]  {Path.GetFileName(path)}   ·   {trans.Name}";
    }

    private void RunTransitionAnimation(SlideshowTransitionInfo trans, TimeSpan duration)
    {
        double w = Math.Max(640, StageGrid.ActualWidth);
        double h = Math.Max(480, StageGrid.ActualHeight);

        FrontImage.Opacity = 1.0;
        FrontImage.Clip = null;
        var tg = new TransformGroup();
        var scale = new ScaleTransform(1, 1);
        var rotate = new RotateTransform(0);
        var translate = new TranslateTransform(0, 0);
        tg.Children.Add(scale);
        tg.Children.Add(rotate);
        tg.Children.Add(translate);
        FrontImage.RenderTransform = tg;

        var ease = new CubicEase { EasingMode = EasingMode.EaseInOut };

        switch (trans.EffectKind)
        {
            case "Slide":
            case "Push":
            case "Cover":
            case "Uncover":
                double rad = trans.AngleDegrees * Math.PI / 180.0;
                double startX = -Math.Cos(rad) * w;
                double startY = -Math.Sin(rad) * h;
                translate.X = startX;
                translate.Y = startY;
                translate.BeginAnimation(TranslateTransform.XProperty, new DoubleAnimation(startX, 0, duration) { EasingFunction = ease });
                translate.BeginAnimation(TranslateTransform.YProperty, new DoubleAnimation(startY, 0, duration) { EasingFunction = ease });
                break;

            case "Zoom":
            case "FadeZoom":
                double s0 = trans.Reverse ? 1.35 : 0.35;
                scale.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(s0, 1.0, duration) { EasingFunction = ease });
                scale.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(s0, 1.0, duration) { EasingFunction = ease });
                FrontImage.BeginAnimation(OpacityProperty, new DoubleAnimation(0.0, 1.0, duration));
                break;

            case "Stretch":
                if (Math.Abs(trans.AngleDegrees) < 45)
                    scale.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(0.05, 1.0, duration) { EasingFunction = ease });
                else
                    scale.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(0.05, 1.0, duration) { EasingFunction = ease });
                break;

            case "Rotate":
                rotate.BeginAnimation(RotateTransform.AngleProperty, new DoubleAnimation(trans.AngleDegrees, 0, duration) { EasingFunction = ease });
                scale.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(0.2, 1.0, duration) { EasingFunction = ease });
                scale.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(0.2, 1.0, duration) { EasingFunction = ease });
                FrontImage.BeginAnimation(OpacityProperty, new DoubleAnimation(0.0, 1.0, duration));
                break;

            case "Flip":
                if (Math.Abs(trans.AngleDegrees) < 45)
                    scale.BeginAnimation(ScaleTransform.ScaleXProperty, new DoubleAnimation(-1.0, 1.0, duration) { EasingFunction = ease });
                else
                    scale.BeginAnimation(ScaleTransform.ScaleYProperty, new DoubleAnimation(-1.0, 1.0, duration) { EasingFunction = ease });
                break;

            case "Iris":
                var ellipse = new EllipseGeometry(new System.Windows.Point(w * 0.5, h * 0.5), 1, 1);
                FrontImage.Clip = ellipse;
                double maxR = Math.Sqrt(w * w + h * h) * 0.6;
                ellipse.BeginAnimation(EllipseGeometry.RadiusXProperty, new DoubleAnimation(1, maxR, duration) { EasingFunction = ease });
                ellipse.BeginAnimation(EllipseGeometry.RadiusYProperty, new DoubleAnimation(1, maxR, duration) { EasingFunction = ease });
                break;

            case "Wipe":
            case "SoftWipe":
            case "Blinds":
            case "Split":
            case "BarnDoor":
            case "Curtain":
            case "Checkerboard":
            case "Comb":
            case "Bars":
            case "Clock":
                var clipRect = new RectangleGeometry(new Rect(0, 0, w, h));
                FrontImage.Clip = clipRect;
                Rect startRect = trans.AngleDegrees switch
                {
                    >= 45 and < 135 => new Rect(0, 0, w, 0),
                    >= 135 and < 225 => new Rect(w, 0, 0, h),
                    >= 225 and < 315 => new Rect(0, h, w, 0),
                    _ => new Rect(0, 0, 0, h)
                };
                if (trans.EffectKind is "Split" or "BarnDoor" or "Curtain")
                    startRect = new Rect(w * 0.5, h * 0.5, 0, 0);

                clipRect.BeginAnimation(RectangleGeometry.RectProperty, new RectAnimation(startRect, new Rect(0, 0, w, h), duration) { EasingFunction = ease });
                FrontImage.BeginAnimation(OpacityProperty, new DoubleAnimation(0.25, 1.0, duration));
                break;

            default: // Fade / FadeColor / FadePan
                FrontImage.BeginAnimation(OpacityProperty, new DoubleAnimation(0.0, 1.0, duration));
                break;
        }
    }

    private void TogglePause_Click(object sender, RoutedEventArgs e)
    {
        _isPaused = !_isPaused;
        BtnPausePlay.Content = _isPaused ? "▶ Resume" : "⏸ Pause";
        if (_isPaused) { _slideTimer.Stop(); _musicPlayer.Pause(); }
        else { _slideTimer.Start(); if (_musicFiles.Count > 0) _musicPlayer.Play(); }
    }

    private void PrevSlide_Click(object sender, RoutedEventArgs e) => ShowNextSlide(-1);
    private void NextSlide_Click(object sender, RoutedEventArgs e) => ShowNextSlide(1);
    private void StopSlideshow_Click(object sender, RoutedEventArgs e) => StopSlideshow();
    private void Cancel_Click(object sender, RoutedEventArgs e) => Close();

    private void StopSlideshow()
    {
        _isPlaying = false;
        _slideTimer.Stop();
        _musicPlayer.Stop();
        Close();
    }

    private void Window_PreviewKeyDown(object sender, System.Windows.Input.KeyEventArgs e)
    {
        if (!_isPlaying) return;
        switch (e.Key)
        {
            case Key.Escape: StopSlideshow(); e.Handled = true; break;
            case Key.Space: TogglePause_Click(sender, e); e.Handled = true; break;
            case Key.Right: ShowNextSlide(1); e.Handled = true; break;
            case Key.Left: ShowNextSlide(-1); e.Handled = true; break;
        }
    }

    private void Window_Closing(object? sender, System.ComponentModel.CancelEventArgs e)
    {
        _slideTimer.Stop();
        _musicPlayer.Stop();
        _musicPlayer.Close();
    }
}
