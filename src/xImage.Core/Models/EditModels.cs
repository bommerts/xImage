namespace xImage.Core.Models;

/// <summary>
/// Eleven resampling algorithms matching FastStone Image Viewer.
/// </summary>
public enum ResampleAlgorithm
{
    Lanczos3 = 0,
    Lanczos2 = 1,
    Mitchell = 2,
    CatmullRom = 3,
    Bicubic = 4,
    Spline = 5,
    Bilinear = 6,
    Hermite = 7,
    Bell = 8,
    Box = 9,
    NearestNeighbor = 10
}

public enum ColorEffectType
{
    Grayscale,
    Sepia,
    Negative,
    AutoColor,
    AutoContrast
}

public enum SpecialEffectType
{
    DropShadow,
    Framing,
    BumpMap,
    Sketch,
    OilPainting,
    Lens
}

public enum AnnotationToolType
{
    Select,
    Text,
    Line,
    Arrow,
    Highlight,
    Rectangle,
    Oval,
    Callout,
    Freehand
}

public sealed class LightingOptions
{
    public double Shadows { get; set; }       // -100 .. 100
    public double Highlights { get; set; }    // -100 .. 100
    public double Contrast { get; set; }      // -100 .. 100
    public double Saturation { get; set; }    // -100 .. 100
}

public sealed class ColorAdjustOptions
{
    public double Brightness { get; set; }    // -100 .. 100
    public double Contrast { get; set; }      // -100 .. 100
    public double Gamma { get; set; } = 1.0;  // 0.1 .. 5.0
    public double Hue { get; set; }           // -180 .. 180
    public double Saturation { get; set; }    // -100 .. 100
    public double Lightness { get; set; }     // -100 .. 100
    public double Red { get; set; }           // -100 .. 100
    public double Green { get; set; }         // -100 .. 100
    public double Blue { get; set; }          // -100 .. 100
}

public sealed class LevelsOptions
{
    public int InputBlack { get; set; } = 0;      // 0..254
    public double MidtoneGamma { get; set; } = 1.0; // 0.1..9.99
    public int InputWhite { get; set; } = 255;    // 1..255
    public int OutputBlack { get; set; } = 0;     // 0..255
    public int OutputWhite { get; set; } = 255;   // 0..255
    public string Channel { get; set; } = "RGB";  // RGB, Red, Green, Blue
}

public sealed class CurvePoint
{
    public double X { get; set; } // 0..255
    public double Y { get; set; } // 0..255
    public CurvePoint() { }
    public CurvePoint(double x, double y) { X = x; Y = y; }
}

public sealed class CurvesOptions
{
    public List<CurvePoint> RgbPoints { get; set; } = new() { new(0, 0), new(128, 128), new(255, 255) };
    public List<CurvePoint> RedPoints { get; set; } = new() { new(0, 0), new(255, 255) };
    public List<CurvePoint> GreenPoints { get; set; } = new() { new(0, 0), new(255, 255) };
    public List<CurvePoint> BluePoints { get; set; } = new() { new(0, 0), new(255, 255) };
}

public sealed class SpecialEffectOptions
{
    public SpecialEffectType EffectType { get; set; }

    // Drop shadow
    public int ShadowOffsetX { get; set; } = 12;
    public int ShadowOffsetY { get; set; } = 12;
    public double ShadowBlur { get; set; } = 10;
    public string BackgroundColorHex { get; set; } = "#FFFFFF";
    public string ShadowColorHex { get; set; } = "#000000";

    // Framing
    public int OuterBorderWidth { get; set; } = 16;
    public int InnerBorderWidth { get; set; } = 4;
    public string OuterBorderColorHex { get; set; } = "#222222";
    public string InnerBorderColorHex { get; set; } = "#F0E6D2";

    // Bump map / Emboss
    public double BumpDepth { get; set; } = 2.0;
    public double BumpAngle { get; set; } = 135.0;

    // Sketch
    public double SketchRadius { get; set; } = 2.5;
    public double SketchIntensity { get; set; } = 1.0;

    // Oil Painting
    public double OilRadius { get; set; } = 3.0;

    // Lens / Spherize
    public double LensStrength { get; set; } = 0.5; // -1.0 .. 1.0
}

public sealed class AnnotationObject
{
    public Guid Id { get; set; } = Guid.NewGuid();
    public AnnotationToolType ToolType { get; set; }
    public double X1 { get; set; }
    public double Y1 { get; set; }
    public double X2 { get; set; }
    public double Y2 { get; set; }
    public string Text { get; set; } = string.Empty;
    public string FontFamily { get; set; } = "Segoe UI";
    public double FontSize { get; set; } = 28;
    public bool Bold { get; set; } = true;
    public string StrokeColorHex { get; set; } = "#FF2D2D";
    public string FillColorHex { get; set; } = "#40FFEB3B";
    public double StrokeWidth { get; set; } = 4.0;
    public double Opacity { get; set; } = 1.0;
    public bool DropShadow { get; set; } = true;
    public List<(double X, double Y)> Points { get; set; } = new();
}

public sealed class CloneHealStroke
{
    public double SourceX { get; set; }
    public double SourceY { get; set; }
    public double TargetX { get; set; }
    public double TargetY { get; set; }
    public double Radius { get; set; } = 24;
    public double Hardness { get; set; } = 0.5;
    public double Opacity { get; set; } = 1.0;
    public bool IsHealing { get; set; }
}
