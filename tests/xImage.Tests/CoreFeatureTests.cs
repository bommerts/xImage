using System.IO;
using System.Net;
using System.Net.Http;
using System.Text;
using ImageMagick;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.Tests;

public sealed class CoreFeatureTests : IDisposable
{
    private readonly string _tempDir;

    public CoreFeatureTests()
    {
        _tempDir = Path.Combine(Path.GetTempPath(), "xImage_Tests_" + Guid.NewGuid().ToString("N"));
        Directory.CreateDirectory(_tempDir);
    }

    private MagickImage CreateTestPatternImage(int w = 120, int h = 90)
    {
        var img = new MagickImage(MagickColors.Navy, (uint)w, (uint)h);
        img.Alpha(AlphaAction.On);
        var data = new byte[w * h * 4];
        for (int y = 0; y < h; y++)
        {
            for (int x = 0; x < w; x++)
            {
                int i = (y * w + x) * 4;
                data[i] = (byte)(x * 2 % 256);         // B
                data[i + 1] = (byte)(y * 2 % 256);     // G
                data[i + 2] = (byte)((x + y) % 256);   // R
                data[i + 3] = 255;                     // A
            }
        }
        img.ReadPixels(data, new PixelReadSettings((uint)w, (uint)h, StorageType.Char, PixelMapping.BGRA));
        return img;
    }

    [Fact]
    public void ThemeService_DefaultsToFollowSystem_AndSwitchesCleanly()
    {
        var simulatedSystem = EffectiveTheme.Dark;
        using var theme = new ThemeService(ThemeMode.System, () => simulatedSystem);

        Assert.Equal(ThemeMode.System, theme.CurrentMode);
        Assert.Equal(EffectiveTheme.Dark, theme.CurrentEffectiveTheme);

        // Simulate Windows switching to Light
        EffectiveTheme? notified = null;
        theme.EffectiveThemeChanged += (_, eff) => notified = eff;
        simulatedSystem = EffectiveTheme.Light;
        theme.RefreshSystemTheme();
        Assert.Equal(EffectiveTheme.Light, theme.CurrentEffectiveTheme);
        Assert.Equal(EffectiveTheme.Light, notified);

        // Explicit Dark override ignores system theme
        theme.SetThemeMode(ThemeMode.Dark);
        Assert.Equal(ThemeMode.Dark, theme.CurrentMode);
        Assert.Equal(EffectiveTheme.Dark, theme.CurrentEffectiveTheme);

        // Explicit Light override
        theme.SetThemeMode(ThemeMode.Light);
        Assert.Equal(EffectiveTheme.Light, theme.CurrentEffectiveTheme);
    }

    [Fact]
    public void AppSettings_DefaultValues_FollowSystemAndAutoUpdateEnabled()
    {
        var defaults = new AppSettings();
        Assert.Equal(ThemeMode.System, defaults.ThemeMode);
        Assert.True(defaults.AutoUpdateEnabled);
        Assert.Equal("bommerts", defaults.GitHubOwner);
        Assert.Equal("xImage", defaults.GitHubRepo);
    }

    [Fact]
    public void SettingsService_PortableMode_CreatesMarkerAndPersistsConfig()
    {
        string appDir = Path.Combine(_tempDir, "AppPortable");
        Directory.CreateDirectory(appDir);
        var svc = new SettingsService(appBaseDirectory: appDir);
        Assert.False(svc.IsPortableActive);

        svc.SetPortableMode(true);
        Assert.True(svc.IsPortableActive);
        Assert.True(File.Exists(Path.Combine(appDir, "portable.txt")));
        Assert.StartsWith(appDir, svc.DataDirectory, StringComparison.OrdinalIgnoreCase);

        svc.Settings.ThemeMode = ThemeMode.Dark;
        svc.Save();

        var reloaded = new SettingsService(appBaseDirectory: appDir);
        Assert.True(reloaded.IsPortableActive);
        Assert.Equal(ThemeMode.Dark, reloaded.Settings.ThemeMode);
    }

    [Fact]
    public void DatabaseService_StoresTagsRatingsCustomOrderAndThumbnailCache()
    {
        string dbPath = Path.Combine(_tempDir, "test.db");
        using var db = new DatabaseService(dbPath);
        string imgPath = Path.Combine(_tempDir, "sample.jpg");

        db.SetTagged(imgPath, true);
        db.SetRating(imgPath, 4);
        db.SetCustomOrder(imgPath, 7);

        var meta = db.GetFileMeta(imgPath);
        Assert.True(meta.IsTagged);
        Assert.Equal(4, meta.Rating);
        Assert.Equal(7, meta.CustomOrder);

        byte[] thumbData = { 1, 2, 3, 4, 5 };
        db.SaveCachedThumbnail(imgPath, 123456L, 999L, 160, 1920, 1080, thumbData);
        var cached = db.GetCachedThumbnail(imgPath, 123456L, 999L, 160);
        Assert.NotNull(cached);
        Assert.Equal(1920, cached!.ImageWidth);
        Assert.Equal(1080, cached.ImageHeight);
        Assert.Equal(thumbData, cached.JpegBytes);

        // Rename updates DB entry
        string renamedPath = Path.Combine(_tempDir, "renamed.jpg");
        db.RenameFileEntry(imgPath, renamedPath);
        var afterRename = db.GetFileMeta(renamedPath);
        Assert.True(afterRename.IsTagged);
        Assert.Equal(4, afterRename.Rating);
    }

    [Fact]
    public void ImageEditor_All11ResamplingAlgorithms_Work()
    {
        var editor = new ImageEditorService();
        using var src = CreateTestPatternImage(100, 80);

        var algorithms = Enum.GetValues<ResampleAlgorithm>();
        Assert.Equal(11, algorithms.Length);

        foreach (var alg in algorithms)
        {
            using var resized = editor.Resize(src, 50, 40, alg);
            Assert.Equal(50u, resized.Width);
            Assert.Equal(40u, resized.Height);
        }
    }

    [Fact]
    public void ImageEditor_UndoRedo_RotateCropColorsEffectsRetouchAndAnnotations()
    {
        var editor = new ImageEditorService();
        using var src = CreateTestPatternImage(120, 90);
        using var session = new ImageEditSession(src);

        // Rotate + Undo/Redo
        session.CommitEdit(editor.Rotate(session.Current, 90));
        Assert.Equal(90u, session.Current.Width);
        Assert.Equal(120u, session.Current.Height);
        Assert.True(session.CanUndo);
        Assert.True(session.Undo());
        Assert.Equal(120u, session.Current.Width);
        Assert.True(session.CanRedo);
        Assert.True(session.Redo());
        Assert.Equal(90u, session.Current.Width);

        // Crop
        using var cropped = editor.Crop(src, 10, 10, 60, 50);
        Assert.Equal(60u, cropped.Width);
        Assert.Equal(50u, cropped.Height);

        // Lighting, Colors, Levels, Curves
        using var lit = editor.ApplyLighting(src, new LightingOptions { Shadows = 30, Highlights = -20, Contrast = 15, Saturation = 10 });
        using var col = editor.ApplyColorAdjustments(src, new ColorAdjustOptions { Brightness = 10, Contrast = 10, Gamma = 1.2, Red = 15, Green = -5, Blue = 5 });
        using var lvl = editor.ApplyLevels(src, new LevelsOptions { InputBlack = 10, InputWhite = 240, MidtoneGamma = 1.1 });
        using var crv = editor.ApplyCurves(src, new CurvesOptions
        {
            RgbPoints = new List<CurvePoint> { new(0, 0), new(64, 55), new(128, 140), new(192, 205), new(255, 255) }
        });
        Assert.Equal(src.Width, crv.Width);

        // All Special Effects
        foreach (var fx in Enum.GetValues<SpecialEffectType>())
        {
            using var applied = editor.ApplySpecialEffect(src, new SpecialEffectOptions { EffectType = fx });
            Assert.True(applied.Width >= src.Width);
        }

        // Clone Stamp & Healing Brush
        using var cloned = editor.ApplyCloneOrHealStroke(src, new CloneHealStroke { SourceX = 20, SourceY = 20, TargetX = 60, TargetY = 45, Radius = 12, IsHealing = false });
        using var healed = editor.ApplyCloneOrHealStroke(src, new CloneHealStroke { SourceX = 20, SourceY = 20, TargetX = 60, TargetY = 45, Radius = 12, IsHealing = true });
        Assert.Equal(src.Width, healed.Width);

        // Red-Eye Removal reduces bright red pixels in ellipse
        using var redPatch = new MagickImage(new MagickColor(220, 30, 30), 40, 40);
        using var redRemoved = editor.ApplyRedEyeRemoval(redPatch, 5, 5, 30, 30);
        var centerPx = redRemoved.GetPixelsUnsafe().GetPixel(20, 20).ToColor()!;
        Assert.True(centerPx.R < 150, $"Expected red channel to be significantly reduced, got R={centerPx.R}");

        // Draw Board Annotations (Text, Line, Arrow, Highlight, Rect, Oval, Callout)
        var anns = new List<AnnotationObject>
        {
            new() { ToolType = AnnotationToolType.Arrow, X1 = 5, Y1 = 5, X2 = 50, Y2 = 40 },
            new() { ToolType = AnnotationToolType.Highlight, X1 = 10, Y1 = 50, X2 = 100, Y2 = 70 },
            new() { ToolType = AnnotationToolType.Rectangle, X1 = 20, Y1 = 15, X2 = 80, Y2 = 60 },
            new() { ToolType = AnnotationToolType.Oval, X1 = 30, Y1 = 20, X2 = 70, Y2 = 50 },
            new() { ToolType = AnnotationToolType.Callout, X1 = 15, Y1 = 10, X2 = 100, Y2 = 45, Text = "Hello" },
            new() { ToolType = AnnotationToolType.Text, X1 = 10, Y1 = 10, Text = "xImage" }
        };
        using var annotated = editor.RenderAnnotations(src, anns);
        Assert.Equal(src.Width, annotated.Width);
    }

    [Fact]
    public void HistogramService_CountsExactUniqueColors()
    {
        var histSvc = new HistogramService();
        using var solid = new MagickImage(new MagickColor(10, 120, 230), 20, 20);
        var data = histSvc.Compute(solid);
        Assert.Equal(1, data.UniqueColorCount);
        Assert.Equal(400, data.TotalPixels);
        Assert.Equal(400, data.Red[10]);
        Assert.Equal(400, data.Green[120]);
        Assert.Equal(400, data.Blue[230]);
    }

    [Fact]
    public void MetadataService_ReadsAndWritesLosslessJpegComment()
    {
        string jpgPath = Path.Combine(_tempDir, "comment_test.jpg");
        using (var img = CreateTestPatternImage(80, 60))
        {
            ImageLoaderService.SaveMagickImage(img, jpgPath, 92);
        }

        var metaSvc = new MetadataService();
        metaSvc.WriteJpegCommentLossless(jpgPath, "Shot with xImage lossless comment!");
        string? comment = metaSvc.ReadJpegCommentLossless(jpgPath);
        Assert.Equal("Shot with xImage lossless comment!", comment);

        var fullMeta = metaSvc.ReadMetadata(jpgPath);
        Assert.Equal(80, fullMeta.Width);
        Assert.Equal(60, fullMeta.Height);
        Assert.Equal("Shot with xImage lossless comment!", fullMeta.JpegComment);
    }

    [Fact]
    public async Task BatchService_ConvertsAndRenamesCorrectly()
    {
        var loader = new ImageLoaderService();
        var editor = new ImageEditorService();
        var batch = new BatchService(loader, editor);

        var inputs = new List<string>();
        for (int i = 1; i <= 3; i++)
        {
            string p = Path.Combine(_tempDir, $"orig_{i}.png");
            using var img = CreateTestPatternImage(100, 80);
            ImageLoaderService.SaveMagickImage(img, p);
            inputs.Add(p);
        }

        string outDir = Path.Combine(_tempDir, "batch_out");
        var convRes = await batch.BatchConvertAsync(new BatchConvertOptions
        {
            InputFiles = inputs,
            OutputDirectory = outDir,
            OutputFormat = "jpg",
            Quality = 85,
            EnableResize = true,
            ResizeWidth = 50,
            ResizeHeight = 40,
            ResampleAlgorithm = ResampleAlgorithm.Mitchell,
            EnableWatermark = true,
            WatermarkText = "xImage Test"
        });
        Assert.Equal(3, convRes.Succeeded);
        Assert.Equal(0, convRes.Failed);
        Assert.True(File.Exists(Path.Combine(outDir, "orig_1.jpg")));

        var renRes = batch.ExecuteBatchRename(new BatchRenameOptions
        {
            InputFiles = inputs,
            Template = "Vacation_###",
            StartNumber = 10
        });
        Assert.Equal(3, renRes.Succeeded);
        Assert.True(File.Exists(Path.Combine(_tempDir, "Vacation_010.png")));
        Assert.True(File.Exists(Path.Combine(_tempDir, "Vacation_011.png")));
        Assert.True(File.Exists(Path.Combine(_tempDir, "Vacation_012.png")));
    }

    [Fact]
    public void CreativeTools_ContactSheet_Montage_Email_And_Slideshow150PlusTransitions()
    {
        // 150+ Slideshow transitions check
        Assert.True(SlideshowTransitionCatalog.All.Count >= 150,
            $"Expected >= 150 transitions, got {SlideshowTransitionCatalog.All.Count}");

        var loader = new ImageLoaderService();
        var editor = new ImageEditorService();
        var paths = new List<string>();
        for (int i = 1; i <= 4; i++)
        {
            string p = Path.Combine(_tempDir, $"photo_{i}.png");
            using var img = CreateTestPatternImage(160, 120);
            ImageLoaderService.SaveMagickImage(img, p);
            paths.Add(p);
        }

        // Contact Sheet
        var csSvc = new ContactSheetService(loader);
        string csOut = Path.Combine(_tempDir, "sheet.png");
        csSvc.SaveContactSheet(new ContactSheetOptions
        {
            ImagePaths = paths,
            Columns = 2,
            Rows = 2,
            PageWidthPx = 800,
            PageHeightPx = 1000
        }, csOut);
        Assert.True(File.Exists(csOut));

        // Artistic Montage
        var montageSvc = new MontageService(loader);
        using var montage = montageSvc.GenerateMontage(new MontageOptions
        {
            ImagePaths = paths,
            CanvasWidth = 640,
            CanvasHeight = 480
        });
        Assert.Equal(640u, montage.Width);
        Assert.Equal(480u, montage.Height);

        // Email attachment prep (ZIP)
        var emailSvc = new EmailExportService(loader, editor);
        var (files, totalBytes) = emailSvc.PrepareAttachments(new EmailExportOptions
        {
            ImagePaths = paths,
            MaxDimensionPx = 100,
            JpegQuality = 80,
            CreateZipArchive = true,
            OutputDirectory = Path.Combine(_tempDir, "email_out")
        });
        Assert.Single(files);
        Assert.EndsWith(".zip", files[0]);
        Assert.True(totalBytes > 0);
    }

    [Fact]
    public async Task AutoUpdateService_DetectsNewGitHubReleaseAndGeneratesUpdateScript()
    {
        const string fakeJson = """
        {
          "tag_name": "v2.4.1",
          "name": "xImage v2.4.1",
          "body": "Performance improvements and new RAW support.",
          "html_url": "https://github.com/bommerts/xImage/releases/tag/v2.4.1",
          "published_at": "2026-11-29T12:00:00Z",
          "assets": [
            {
              "name": "xImage-win-x64.zip",
              "browser_download_url": "https://github.com/bommerts/xImage/releases/download/v2.4.1/xImage-win-x64.zip",
              "size": 1024
            }
          ]
        }
        """;

        using var handler = new FakeHttpHandler(fakeJson);
        using var updater = new AutoUpdateService(new Version(1, 0, 0), handler);

        var release = await updater.CheckForUpdateAsync("bommerts", "xImage");
        Assert.NotNull(release);
        Assert.True(release!.IsUpdateAvailable);
        Assert.Equal(new Version(2, 4, 1), release.Version);
        Assert.Equal("xImage-win-x64.zip", release.AssetFileName);

        // When current version >= latest, IsUpdateAvailable is false
        using var updaterNewer = new AutoUpdateService(new Version(2, 4, 1), handler);
        var sameRelease = await updaterNewer.CheckForUpdateAsync("bommerts", "xImage");
        Assert.NotNull(sameRelease);
        Assert.False(sameRelease!.IsUpdateAvailable);

        // Script creation works
        string script = updater.CreateApplyUpdateScript(
            Path.Combine(_tempDir, "xImage-win-x64.zip"),
            _tempDir,
            Path.Combine(_tempDir, "xImage.exe"),
            99999);
        Assert.True(File.Exists(script));
        string scriptText = File.ReadAllText(script);
        Assert.Contains("Expand-Archive", scriptText);
        File.Delete(script);
    }

    public void Dispose()
    {
        try { Directory.Delete(_tempDir, recursive: true); } catch { }
    }

    private sealed class FakeHttpHandler : HttpMessageHandler
    {
        private readonly string _json;
        public FakeHttpHandler(string json) => _json = json;

        protected override Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            var resp = new HttpResponseMessage(HttpStatusCode.OK)
            {
                Content = new StringContent(_json, Encoding.UTF8, "application/json")
            };
            return Task.FromResult(resp);
        }
    }
}
