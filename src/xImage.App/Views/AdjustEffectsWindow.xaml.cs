using System.Windows;
using System.Windows.Controls;
using System.Windows.Threading;
using ImageMagick;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App.Views;

public partial class AdjustEffectsWindow : Window
{
    private readonly MagickImage _fullSource;
    private readonly MagickImage _previewSource;
    private readonly DispatcherTimer _debounce = new() { Interval = TimeSpan.FromMilliseconds(90) };
    private bool _ready;

    public MagickImage? ResultImage { get; private set; }

    public AdjustEffectsWindow(MagickImage source, int initialTabIndex = 0, SpecialEffectType initialEffect = SpecialEffectType.DropShadow)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);

        _fullSource = new MagickImage(source);
        _previewSource = new MagickImage(source);
        if (_previewSource.Width > 720 || _previewSource.Height > 720)
        {
            _previewSource.Thumbnail(720, 720);
        }

        OrigImg.Source = ImageLoaderService.MagickImageToBitmapSource(_previewSource);
        MainTabs.SelectedIndex = Math.Clamp(initialTabIndex, 0, MainTabs.Items.Count - 1);
        CmbEffectType.SelectedIndex = (int)initialEffect;

        _debounce.Tick += (_, _) =>
        {
            _debounce.Stop();
            UpdatePreview();
        };

        _ready = true;
        UpdatePreview();
    }

    private void ParamChanged(object sender, RoutedPropertyChangedEventArgs<double> e)
    {
        if (!_ready) return;
        _debounce.Stop();
        _debounce.Start();
    }

    private void ComboParamChanged(object sender, RoutedEventArgs e)
    {
        if (!_ready) return;
        UpdatePreview();
    }

    private void MainTabs_SelectionChanged(object sender, SelectionChangedEventArgs e)
    {
        if (!_ready) return;
        UpdatePreview();
    }

    private MagickImage ProcessImage(IMagickImage<byte> input)
    {
        var ed = App.Services.ImageEditor;
        return MainTabs.SelectedIndex switch
        {
            0 => ed.ApplyLighting(input, new LightingOptions
            {
                Shadows = SlShadows.Value,
                Highlights = SlHighlights.Value,
                Contrast = SlLightContrast.Value,
                Saturation = SlLightSat.Value
            }),
            1 => ed.ApplyColorAdjustments(input, new ColorAdjustOptions
            {
                Brightness = SlBright.Value,
                Contrast = SlContrast.Value,
                Gamma = SlGamma.Value,
                Hue = SlHue.Value,
                Saturation = SlSat.Value,
                Lightness = SlLightness.Value,
                Red = SlRed.Value,
                Green = SlGreen.Value,
                Blue = SlBlue.Value
            }),
            2 => ed.ApplyLevels(input, new LevelsOptions
            {
                Channel = (CmbLevelChan.SelectedItem as ComboBoxItem)?.Content?.ToString() ?? "RGB",
                InputBlack = (int)SlInBlack.Value,
                MidtoneGamma = SlMidGamma.Value,
                InputWhite = (int)SlInWhite.Value,
                OutputBlack = (int)SlOutBlack.Value,
                OutputWhite = (int)SlOutWhite.Value
            }),
            3 => ed.ApplyCurves(input, new CurvesOptions
            {
                RgbPoints = new List<CurvePoint>
                {
                    new(0, SlCurve0.Value),
                    new(64, SlCurve64.Value),
                    new(128, SlCurve128.Value),
                    new(192, SlCurve192.Value),
                    new(255, SlCurve255.Value)
                }
            }),
            4 => RbBlur.IsChecked == true
                ? ed.Blur(input, SlSbRadius.Value, SlSbAmount.Value)
                : ed.Sharpen(input, SlSbRadius.Value, SlSbAmount.Value),
            _ => ed.ApplySpecialEffect(input, BuildSpecialEffectOptions())
        };
    }

    private SpecialEffectOptions BuildSpecialEffectOptions()
    {
        var tag = (CmbEffectType.SelectedItem as ComboBoxItem)?.Tag?.ToString() ?? "DropShadow";
        Enum.TryParse<SpecialEffectType>(tag, out var fxType);
        double p1 = SlFxParam1.Value;
        double p2 = SlFxParam2.Value;

        return new SpecialEffectOptions
        {
            EffectType = fxType,
            ShadowBlur = p1,
            ShadowOffsetX = (int)(p2 / 4),
            ShadowOffsetY = (int)(p2 / 4),
            OuterBorderWidth = (int)p1 * 2,
            InnerBorderWidth = Math.Max(2, (int)p1 / 3),
            BumpDepth = Math.Max(1, p1 / 5),
            BumpAngle = 135 + p2,
            SketchRadius = Math.Max(1, p1 / 4),
            SketchIntensity = 1.0 + p2 / 100.0,
            OilRadius = Math.Clamp(p1 / 3.0, 1.0, 8.0),
            LensStrength = Math.Clamp(p2 / 100.0, -1.0, 1.0)
        };
    }

    private void UpdatePreview()
    {
        try
        {
            using var preview = ProcessImage(_previewSource);
            AfterImg.Source = ImageLoaderService.MagickImageToBitmapSource(preview);
        }
        catch { }
    }

    private void Reset_Click(object sender, RoutedEventArgs e)
    {
        _ready = false;
        SlShadows.Value = SlHighlights.Value = SlLightContrast.Value = SlLightSat.Value = 0;
        SlBright.Value = SlContrast.Value = SlHue.Value = SlSat.Value = SlLightness.Value = SlRed.Value = SlGreen.Value = SlBlue.Value = 0;
        SlGamma.Value = SlMidGamma.Value = 1.0;
        SlInBlack.Value = SlOutBlack.Value = 0;
        SlInWhite.Value = SlOutWhite.Value = 255;
        SlCurve0.Value = 0; SlCurve64.Value = 64; SlCurve128.Value = 128; SlCurve192.Value = 192; SlCurve255.Value = 255;
        _ready = true;
        UpdatePreview();
    }

    private void Apply_Click(object sender, RoutedEventArgs e)
    {
        ResultImage = ProcessImage(_fullSource);
        DialogResult = true;
    }

    private void Cancel_Click(object sender, RoutedEventArgs e) => DialogResult = false;

    protected override void OnClosed(EventArgs e)
    {
        _fullSource.Dispose();
        _previewSource.Dispose();
        base.OnClosed(e);
    }
}
