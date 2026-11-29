using xImage.Core.Models;

namespace xImage.Core.Services;

/// <summary>
/// Provides 156 categorized slideshow transition effects (exceeding FastStone's 150+ transitions).
/// </summary>
public static class SlideshowTransitionCatalog
{
    private static readonly Lazy<IReadOnlyList<SlideshowTransitionInfo>> _all = new(BuildCatalog);

    public static IReadOnlyList<SlideshowTransitionInfo> All => _all.Value;

    public static SlideshowTransitionInfo GetById(int id) =>
        All.FirstOrDefault(t => t.Id == id) ?? All[0];

    public static SlideshowTransitionInfo PickRandom(Random? rng = null)
    {
        rng ??= Random.Shared;
        return All[rng.Next(All.Count)];
    }

    private static IReadOnlyList<SlideshowTransitionInfo> BuildCatalog()
    {
        var list = new List<SlideshowTransitionInfo>(160);
        int id = 1;

        void Add(string category, string name, string kind, double angle = 0, int segments = 1, bool reverse = false)
        {
            list.Add(new SlideshowTransitionInfo
            {
                Id = id++,
                Category = category,
                Name = name,
                EffectKind = kind,
                AngleDegrees = angle,
                Segments = segments,
                Reverse = reverse
            });
        }

        // 1. Fades & Dissolves (10)
        Add("Fade", "Crossfade", "Fade");
        Add("Fade", "Smooth Dissolve", "Fade", 0, 2);
        Add("Fade", "Fade Through Black", "FadeColor", 0, 1);
        Add("Fade", "Fade Through White", "FadeColor", 0, 2);
        Add("Fade", "Fade Through Dark Gray", "FadeColor", 0, 3);
        Add("Fade", "Soft Flash Fade", "FadeColor", 0, 4);
        Add("Fade", "Fade & Gentle Zoom In", "FadeZoom", 0, 1);
        Add("Fade", "Fade & Gentle Zoom Out", "FadeZoom", 0, 2, true);
        Add("Fade", "Fade & Pan Left", "FadePan", 180);
        Add("Fade", "Fade & Pan Right", "FadePan", 0);

        // 2. Linear & Soft Wipes (24)
        (string Label, double Deg)[] dirs8 =
        {
            ("Right", 0), ("Down-Right", 45), ("Down", 90), ("Down-Left", 135),
            ("Left", 180), ("Up-Left", 225), ("Up", 270), ("Up-Right", 315)
        };
        foreach (var (lbl, deg) in dirs8)
            Add("Wipe", $"Hard Wipe {lbl}", "Wipe", deg, 1);
        foreach (var (lbl, deg) in dirs8)
            Add("Wipe", $"Soft Edge Wipe {lbl}", "SoftWipe", deg, 1);
        foreach (var (lbl, deg) in dirs8)
            Add("Wipe", $"Double Band Wipe {lbl}", "Wipe", deg, 2);

        // 3. Slide, Push, Cover & Uncover (32)
        foreach (var (lbl, deg) in dirs8)
            Add("Slide", $"Slide In {lbl}", "Slide", deg);
        foreach (var (lbl, deg) in dirs8)
            Add("Push", $"Push {lbl}", "Push", deg);
        foreach (var (lbl, deg) in dirs8)
            Add("Cover", $"Cover {lbl}", "Cover", deg);
        foreach (var (lbl, deg) in dirs8)
            Add("Uncover", $"Uncover {lbl}", "Uncover", deg);

        // 4. Zoom & Scale (16)
        Add("Zoom", "Zoom In Center", "Zoom", 0, 1);
        Add("Zoom", "Zoom Out Center", "Zoom", 0, 1, true);
        Add("Zoom", "Zoom In Top-Left", "Zoom", 315, 2);
        Add("Zoom", "Zoom In Top-Right", "Zoom", 45, 2);
        Add("Zoom", "Zoom In Bottom-Left", "Zoom", 225, 2);
        Add("Zoom", "Zoom In Bottom-Right", "Zoom", 135, 2);
        Add("Zoom", "Zoom Out Top-Left", "Zoom", 315, 2, true);
        Add("Zoom", "Zoom Out Top-Right", "Zoom", 45, 2, true);
        Add("Zoom", "Zoom Out Bottom-Left", "Zoom", 225, 2, true);
        Add("Zoom", "Zoom Out Bottom-Right", "Zoom", 135, 2, true);
        Add("Zoom", "Horizontal Stretch In", "Stretch", 0, 1);
        Add("Zoom", "Vertical Stretch In", "Stretch", 90, 1);
        Add("Zoom", "Horizontal Squeeze Out", "Stretch", 0, 1, true);
        Add("Zoom", "Vertical Squeeze Out", "Stretch", 90, 1, true);
        Add("Zoom", "Elastic Pop In", "Zoom", 0, 3);
        Add("Zoom", "Ken Burns Cross-Zoom", "FadeZoom", 0, 3);

        // 5. Blinds & Venetians (16)
        int[] slatCounts = { 4, 6, 8, 12 };
        foreach (int s in slatCounts)
            Add("Blinds", $"Horizontal Blinds ({s} slats)", "Blinds", 90, s);
        foreach (int s in slatCounts)
            Add("Blinds", $"Vertical Blinds ({s} slats)", "Blinds", 0, s);
        foreach (int s in slatCounts)
            Add("Blinds", $"Reverse Horizontal Blinds ({s} slats)", "Blinds", 270, s, true);
        foreach (int s in slatCounts)
            Add("Blinds", $"Reverse Vertical Blinds ({s} slats)", "Blinds", 180, s, true);

        // 6. Iris, Geometric & Mask Shapes (20)
        string[] shapes = { "Circle", "Ellipse", "Box", "Diamond", "Plus Cross", "Star", "Rounded Box", "Octagon", "Triangle Up", "Triangle Down" };
        foreach (var shape in shapes)
            Add("Shape Iris", $"{shape} Open", "Iris", 0, shapes.ToList().IndexOf(shape) + 1, false);
        foreach (var shape in shapes)
            Add("Shape Iris", $"{shape} Close", "Iris", 0, shapes.ToList().IndexOf(shape) + 1, true);

        // 7. Barn Doors, Split & Curtains (16)
        Add("Split", "Horizontal Split Out", "Split", 90, 2, false);
        Add("Split", "Horizontal Split In", "Split", 90, 2, true);
        Add("Split", "Vertical Split Out", "Split", 0, 2, false);
        Add("Split", "Vertical Split In", "Split", 0, 2, true);
        Add("Split", "Barn Doors Open Horizontal", "BarnDoor", 0, 2, false);
        Add("Split", "Barn Doors Close Horizontal", "BarnDoor", 0, 2, true);
        Add("Split", "Barn Doors Open Vertical", "BarnDoor", 90, 2, false);
        Add("Split", "Barn Doors Close Vertical", "BarnDoor", 90, 2, true);
        Add("Split", "Curtain Open Left-Right", "Curtain", 0, 2, false);
        Add("Split", "Curtain Close Left-Right", "Curtain", 0, 2, true);
        Add("Split", "Curtain Open Top-Bottom", "Curtain", 90, 2, false);
        Add("Split", "Curtain Close Top-Bottom", "Curtain", 90, 2, true);
        Add("Split", "Quad Split Open", "Split", 45, 4, false);
        Add("Split", "Quad Split Close", "Split", 45, 4, true);
        Add("Split", "Diagonal Split NE-SW", "Split", 45, 2, false);
        Add("Split", "Diagonal Split NW-SE", "Split", 135, 2, false);

        // 8. Checkerboard, Tiles & Random Bars (12)
        Add("Mosaic", "Checkerboard 4×4", "Checkerboard", 0, 4);
        Add("Mosaic", "Checkerboard 6×6", "Checkerboard", 0, 6);
        Add("Mosaic", "Checkerboard 8×8", "Checkerboard", 0, 8);
        Add("Mosaic", "Checkerboard 12×12", "Checkerboard", 0, 12);
        Add("Mosaic", "Diagonal Tiles 4×4", "Checkerboard", 45, 4);
        Add("Mosaic", "Diagonal Tiles 8×8", "Checkerboard", 45, 8);
        Add("Mosaic", "Horizontal Comb 6", "Comb", 0, 6);
        Add("Mosaic", "Horizontal Comb 10", "Comb", 0, 10);
        Add("Mosaic", "Vertical Comb 6", "Comb", 90, 6);
        Add("Mosaic", "Vertical Comb 10", "Comb", 90, 10);
        Add("Mosaic", "Random Horizontal Bars", "Bars", 0, 16);
        Add("Mosaic", "Random Vertical Bars", "Bars", 90, 16);

        // 9. Clock, Radial & Rotate/Spin (14)
        Add("Radial", "Clock Sweep Clockwise", "Clock", 0, 1, false);
        Add("Radial", "Clock Sweep Counter-Clockwise", "Clock", 0, 1, true);
        Add("Radial", "Double Wedge Sweep", "Clock", 0, 2, false);
        Add("Radial", "Quad Wheel Sweep", "Clock", 0, 4, false);
        Add("Radial", "Eight-Spoke Wheel", "Clock", 0, 8, false);
        Add("Radial", "Fan Open Top", "Clock", 270, 2, false);
        Add("Radial", "Fan Open Bottom", "Clock", 90, 2, false);
        Add("Rotate", "Spin In Clockwise 90°", "Rotate", 90, 1, false);
        Add("Rotate", "Spin In Counter-Clockwise 90°", "Rotate", -90, 1, false);
        Add("Rotate", "Spin In 180°", "Rotate", 180, 1, false);
        Add("Rotate", "Spin In Full 360°", "Rotate", 360, 1, false);
        Add("Rotate", "Flip Horizontal", "Flip", 0, 1, false);
        Add("Rotate", "Flip Vertical", "Flip", 90, 1, false);
        Add("Rotate", "Pinwheel Zoom Spin", "Rotate", 270, 2, false);

        return list.AsReadOnly();
    }
}
