using System.Diagnostics;
using System.IO;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Reflection;
using System.Text.Json;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class AutoUpdateService : IDisposable
{
    private readonly HttpClient _http;
    private readonly bool _ownsHttpClient;

    public Version CurrentVersion { get; }

    public AutoUpdateService(Version? currentVersion = null, HttpMessageHandler? handler = null)
    {
        CurrentVersion = currentVersion ?? ResolveCurrentVersion();
        _ownsHttpClient = handler == null;
        _http = handler != null ? new HttpClient(handler) : new HttpClient();
        _http.DefaultRequestHeaders.UserAgent.Add(new ProductInfoHeaderValue("xImage", CurrentVersion.ToString(3)));
        _http.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/vnd.github+json"));
        _http.Timeout = TimeSpan.FromSeconds(25);

        // Optional GitHub token for private repo release checks
        var token = Environment.GetEnvironmentVariable("XIMAGE_GITHUB_TOKEN")
                    ?? Environment.GetEnvironmentVariable("GITHUB_TOKEN");
        if (!string.IsNullOrWhiteSpace(token))
        {
            _http.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue("Bearer", token.Trim());
        }
    }

    public static Version ResolveCurrentVersion()
    {
        var asm = Assembly.GetEntryAssembly() ?? Assembly.GetExecutingAssembly();
        var v = asm.GetName().Version;
        return v != null ? new Version(v.Major, v.Minor, Math.Max(0, v.Build)) : new Version(1, 0, 0);
    }

    public static Version ParseTagVersion(string tagName)
    {
        if (string.IsNullOrWhiteSpace(tagName)) return new Version(0, 0, 0);
        string cleaned = tagName.Trim().TrimStart('v', 'V');
        int dash = cleaned.IndexOf('-');
        if (dash >= 0) cleaned = cleaned[..dash];
        var parts = cleaned.Split('.');
        int major = parts.Length > 0 && int.TryParse(parts[0], out var m) ? m : 0;
        int minor = parts.Length > 1 && int.TryParse(parts[1], out var mi) ? mi : 0;
        int patch = parts.Length > 2 && int.TryParse(parts[2], out var p) ? p : 0;
        return new Version(major, minor, patch);
    }

    public bool ShouldRunScheduledCheck(AppSettings settings)
    {
        if (!settings.AutoUpdateEnabled) return false;
        if (string.IsNullOrWhiteSpace(settings.GitHubOwner) || string.IsNullOrWhiteSpace(settings.GitHubRepo)) return false;
        if (settings.LastUpdateCheckUtc == null) return true;
        return (DateTime.UtcNow - settings.LastUpdateCheckUtc.Value).TotalHours >= Math.Max(1, settings.AutoUpdateCheckIntervalHours);
    }

    public async Task<UpdateReleaseInfo?> CheckForUpdateAsync(string owner, string repo, CancellationToken ct = default)
    {
        if (string.IsNullOrWhiteSpace(owner) || string.IsNullOrWhiteSpace(repo)) return null;

        string url = $"https://api.github.com/repos/{owner.Trim()}/{repo.Trim()}/releases/latest";
        using var resp = await _http.GetAsync(url, ct);
        if (!resp.IsSuccessStatusCode) return null;

        string json = await resp.Content.ReadAsStringAsync(ct);
        using var doc = JsonDocument.Parse(json);
        var root = doc.RootElement;

        string tagName = root.TryGetProperty("tag_name", out var tn) ? tn.GetString() ?? "" : "";
        string title = root.TryGetProperty("name", out var nm) ? nm.GetString() ?? tagName : tagName;
        string body = root.TryGetProperty("body", out var bd) ? bd.GetString() ?? "" : "";
        string htmlUrl = root.TryGetProperty("html_url", out var hu) ? hu.GetString() ?? "" : "";
        DateTime publishedAt = root.TryGetProperty("published_at", out var pa) && pa.TryGetDateTime(out var dt)
            ? dt.ToUniversalTime()
            : DateTime.UtcNow;

        string? assetUrl = null;
        string? assetName = null;
        long assetSize = 0;

        if (root.TryGetProperty("assets", out var assets) && assets.ValueKind == JsonValueKind.Array)
        {
            foreach (var asset in assets.EnumerateArray())
            {
                string name = asset.TryGetProperty("name", out var an) ? an.GetString() ?? "" : "";
                string dl = asset.TryGetProperty("browser_download_url", out var du) ? du.GetString() ?? "" : "";
                long sz = asset.TryGetProperty("size", out var szEl) ? szEl.GetInt64() : 0;

                if (name.EndsWith(".zip", StringComparison.OrdinalIgnoreCase) ||
                    name.EndsWith(".exe", StringComparison.OrdinalIgnoreCase))
                {
                    assetName = name;
                    assetUrl = dl;
                    assetSize = sz;
                    // Prefer win-x64 zip if multiple exist
                    if (name.Contains("win", StringComparison.OrdinalIgnoreCase) &&
                        name.EndsWith(".zip", StringComparison.OrdinalIgnoreCase))
                    {
                        break;
                    }
                }
            }
        }

        Version latestVersion = ParseTagVersion(tagName);
        return new UpdateReleaseInfo
        {
            TagName = tagName,
            Version = latestVersion,
            Title = title,
            ReleaseNotes = body,
            HtmlUrl = htmlUrl,
            AssetDownloadUrl = assetUrl,
            AssetFileName = assetName,
            AssetSizeBytes = assetSize,
            PublishedAtUtc = publishedAt,
            IsUpdateAvailable = latestVersion > CurrentVersion
        };
    }

    public async Task<string> DownloadUpdateAssetAsync(
        UpdateReleaseInfo release,
        IProgress<double>? progress = null,
        CancellationToken ct = default)
    {
        if (string.IsNullOrWhiteSpace(release.AssetDownloadUrl))
            throw new InvalidOperationException("No downloadable release asset found for this version.");

        string updateDir = Path.Combine(Path.GetTempPath(), "xImage_Updates", release.TagName.TrimStart('v', 'V'));
        Directory.CreateDirectory(updateDir);
        string fileName = string.IsNullOrWhiteSpace(release.AssetFileName) ? "xImage-update.zip" : release.AssetFileName;
        string destPath = Path.Combine(updateDir, fileName);

        using var resp = await _http.GetAsync(release.AssetDownloadUrl, HttpCompletionOption.ResponseHeadersRead, ct);
        resp.EnsureSuccessStatusCode();

        long totalBytes = resp.Content.Headers.ContentLength ?? release.AssetSizeBytes;
        await using var src = await resp.Content.ReadAsStreamAsync(ct);
        await using var dst = File.Create(destPath);

        var buffer = new byte[81920];
        long readTotal = 0;
        int bytesRead;
        while ((bytesRead = await src.ReadAsync(buffer, ct)) > 0)
        {
            await dst.WriteAsync(buffer.AsMemory(0, bytesRead), ct);
            readTotal += bytesRead;
            if (totalBytes > 0)
            {
                progress?.Report(Math.Clamp(readTotal * 100.0 / totalBytes, 0, 100));
            }
        }

        progress?.Report(100.0);
        return destPath;
    }

    /// <summary>
    /// Stages a detached updater script that waits for the current process to exit, installs the downloaded ZIP/EXE, and restarts xImage.
    /// </summary>
    public string CreateApplyUpdateScript(string downloadedAssetPath, string installDirectory, string executablePath, int currentPid)
    {
        string scriptPath = Path.Combine(Path.GetTempPath(), $"xImage_apply_update_{Guid.NewGuid():N}.ps1");
        bool isZip = downloadedAssetPath.EndsWith(".zip", StringComparison.OrdinalIgnoreCase);

        string script = isZip
            ? $$"""
              $ErrorActionPreference = 'Stop'
              try { Wait-Process -Id {{currentPid}} -Timeout 15 -ErrorAction SilentlyContinue } catch {}
              Start-Sleep -Milliseconds 600
              Expand-Archive -Path '{{downloadedAssetPath.Replace("'", "''")}}' -DestinationPath '{{installDirectory.Replace("'", "''")}}' -Force
              Start-Process -FilePath '{{executablePath.Replace("'", "''")}}'
              """
            : $$"""
              $ErrorActionPreference = 'Stop'
              try { Wait-Process -Id {{currentPid}} -Timeout 15 -ErrorAction SilentlyContinue } catch {}
              Start-Sleep -Milliseconds 600
              Start-Process -FilePath '{{downloadedAssetPath.Replace("'", "''")}}'
              """;

        File.WriteAllText(scriptPath, script);
        return scriptPath;
    }

    public void LaunchUpdateInstallerAndPrepareExit(string downloadedAssetPath)
    {
        string exePath = Environment.ProcessPath ?? Path.Combine(AppContext.BaseDirectory, "xImage.exe");
        string installDir = Path.GetDirectoryName(exePath) ?? AppContext.BaseDirectory;
        string scriptPath = CreateApplyUpdateScript(downloadedAssetPath, installDir, exePath, Environment.ProcessId);

        Process.Start(new ProcessStartInfo
        {
            FileName = "powershell.exe",
            Arguments = $"-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File \"{scriptPath}\"",
            UseShellExecute = false,
            CreateNoWindow = true
        });
    }

    public void Dispose()
    {
        if (_ownsHttpClient) _http.Dispose();
    }
}
