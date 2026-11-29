using System.IO;
using System.Windows;
using xImage.Core.Models;
using xImage.Core.Services;

namespace xImage.App;

public sealed class AppServices : IDisposable
{
    public SettingsService SettingsService { get; }
    public ThemeService ThemeService { get; }
    public DatabaseService DatabaseService { get; }
    public ImageLoaderService ImageLoader { get; }
    public ImageEditorService ImageEditor { get; }
    public HistogramService Histogram { get; }
    public MetadataService Metadata { get; }
    public BatchService Batch { get; }
    public ContactSheetService ContactSheet { get; }
    public MontageService Montage { get; }
    public EmailExportService EmailExport { get; }
    public ScreenCaptureService ScreenCapture { get; }
    public ScannerService Scanner { get; }
    public PrintService Print { get; }
    public ExternalEditorService ExternalEditor { get; }
    public AutoUpdateService AutoUpdate { get; }

    public AppServices()
    {
        SettingsService = new SettingsService();
        ThemeService = new ThemeService(SettingsService.Settings.ThemeMode);
        DatabaseService = new DatabaseService(SettingsService.DatabaseFilePath);
        ImageLoader = new ImageLoaderService();
        ImageEditor = new ImageEditorService();
        Histogram = new HistogramService();
        Metadata = new MetadataService();
        Batch = new BatchService(ImageLoader, ImageEditor);
        ContactSheet = new ContactSheetService(ImageLoader);
        Montage = new MontageService(ImageLoader);
        EmailExport = new EmailExportService(ImageLoader, ImageEditor);
        ScreenCapture = new ScreenCaptureService();
        Scanner = new ScannerService();
        Print = new PrintService(ImageLoader);
        ExternalEditor = new ExternalEditorService();
        AutoUpdate = new AutoUpdateService();
    }

    public void Dispose()
    {
        ThemeService.Dispose();
        DatabaseService.Dispose();
        AutoUpdate.Dispose();
    }
}

public partial class App : System.Windows.Application
{
    private Mutex? _singleInstanceMutex;

    public static AppServices Services { get; private set; } = null!;

    protected override void OnStartup(StartupEventArgs e)
    {
        base.OnStartup(e);

        Services = new AppServices();

        if (!Services.SettingsService.Settings.AllowDualInstances)
        {
            _singleInstanceMutex = new Mutex(true, "xImage_SingleInstance_Mutex", out bool createdNew);
            if (!createdNew)
            {
                System.Windows.MessageBox.Show(
                    "xImage is already running. Enable 'Allow dual instances' in Settings to open multiple windows.",
                    "xImage", MessageBoxButton.OK, MessageBoxImage.Information);
                Shutdown();
                return;
            }
        }

        Services.ThemeService.EffectiveThemeChanged += (_, theme) =>
        {
            Dispatcher.Invoke(() => ApplyTheme(theme));
        };

        ApplyTheme(Services.ThemeService.CurrentEffectiveTheme);

        string? startupPath = e.Args.Length > 0 ? e.Args[0] : null;
        var mainWindow = new MainWindow(startupPath);
        MainWindow = mainWindow;
        mainWindow.Show();

        if (Services.AutoUpdate.ShouldRunScheduledCheck(Services.SettingsService.Settings))
        {
            _ = CheckAutoUpdateInBackgroundAsync(mainWindow);
        }
    }

    public void ApplyTheme(EffectiveTheme theme)
    {
        var themeUri = new Uri(
            theme == EffectiveTheme.Dark ? "Themes/DarkTheme.xaml" : "Themes/LightTheme.xaml",
            UriKind.Relative);

        var merged = Resources.MergedDictionaries;
        if (merged.Count > 0)
        {
            merged[0] = new ResourceDictionary { Source = themeUri };
        }
        else
        {
            merged.Add(new ResourceDictionary { Source = themeUri });
        }

        foreach (Window win in Windows)
        {
            ThemeService.ApplyWindowTitleBarTheme(win, theme);
        }
    }

    public static void AttachWindowTheme(Window window)
    {
        window.SourceInitialized += (_, _) =>
        {
            ThemeService.ApplyWindowTitleBarTheme(window, Services.ThemeService.CurrentEffectiveTheme);
        };
    }

    private static async Task CheckAutoUpdateInBackgroundAsync(MainWindow mainWindow)
    {
        try
        {
            var settings = Services.SettingsService.Settings;
            var release = await Services.AutoUpdate.CheckForUpdateAsync(settings.GitHubOwner, settings.GitHubRepo);
            settings.LastUpdateCheckUtc = DateTime.UtcNow;
            Services.SettingsService.Save();

            if (release != null && release.IsUpdateAvailable && release.TagName != settings.SkippedVersion)
            {
                await Current.Dispatcher.InvokeAsync(() => mainWindow.PromptForAutoUpdate(release));
            }
        }
        catch
        {
            // Silently ignore network errors during background update checks
        }
    }

    protected override void OnExit(ExitEventArgs e)
    {
        Services?.Dispose();
        _singleInstanceMutex?.Dispose();
        base.OnExit(e);
    }
}
