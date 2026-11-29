using System.IO;
using System.Text.Json;
using System.Text.Json.Serialization;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class SettingsService
{
    private static readonly JsonSerializerOptions JsonOptions = new()
    {
        WriteIndented = true,
        Converters = { new JsonStringEnumConverter() }
    };

    private readonly string _appBaseDirectory;

    public AppSettings Settings { get; private set; } = new();
    public bool IsPortableActive { get; private set; }
    public string DataDirectory { get; private set; }
    public string SettingsFilePath => Path.Combine(DataDirectory, "settings.json");
    public string DatabaseFilePath =>
        !string.IsNullOrWhiteSpace(Settings.CustomDatabasePath)
            ? Settings.CustomDatabasePath!
            : Path.Combine(DataDirectory, "xImage.db");

    public event EventHandler<AppSettings>? SettingsChanged;

    public SettingsService(string? appBaseDirectory = null, string? overrideDataDirectory = null)
    {
        _appBaseDirectory = appBaseDirectory ?? AppContext.BaseDirectory;

        if (!string.IsNullOrWhiteSpace(overrideDataDirectory))
        {
            DataDirectory = overrideDataDirectory;
            IsPortableActive = false;
        }
        else
        {
            IsPortableActive = DetectPortableMarker(_appBaseDirectory);
            DataDirectory = ResolveDataDirectory(IsPortableActive);
        }

        Directory.CreateDirectory(DataDirectory);
        Load();
    }

    public static bool DetectPortableMarker(string baseDir)
    {
        return File.Exists(Path.Combine(baseDir, "portable.txt")) ||
               File.Exists(Path.Combine(baseDir, "xImage.portable"));
    }

    private string ResolveDataDirectory(bool portable)
    {
        if (portable)
        {
            return Path.Combine(_appBaseDirectory, "PortableData");
        }

        var appData = Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData);
        return Path.Combine(appData, "xImage");
    }

    public AppSettings Load()
    {
        try
        {
            if (File.Exists(SettingsFilePath))
            {
                var json = File.ReadAllText(SettingsFilePath);
                var loaded = JsonSerializer.Deserialize<AppSettings>(json, JsonOptions);
                if (loaded != null)
                {
                    Settings = loaded;
                    Settings.PortableMode = IsPortableActive;
                    return Settings;
                }
            }
        }
        catch
        {
            // Fall back to defaults on corrupted config
        }

        Settings = new AppSettings { PortableMode = IsPortableActive };
        return Settings;
    }

    public void Save()
    {
        Directory.CreateDirectory(DataDirectory);
        var json = JsonSerializer.Serialize(Settings, JsonOptions);
        File.WriteAllText(SettingsFilePath, json);
        SettingsChanged?.Invoke(this, Settings);
    }

    public void SetPortableMode(bool enabled)
    {
        var markerPath = Path.Combine(_appBaseDirectory, "portable.txt");
        if (enabled)
        {
            File.WriteAllText(markerPath, "xImage Portable Mode Enabled\r\n");
        }
        else if (File.Exists(markerPath))
        {
            File.Delete(markerPath);
        }

        IsPortableActive = enabled;
        Settings.PortableMode = enabled;
        DataDirectory = ResolveDataDirectory(enabled);
        Directory.CreateDirectory(DataDirectory);
        Save();
    }
}
