using System.Globalization;
using System.IO;
using System.Text.RegularExpressions;
using ImageMagick;
using SkiaSharp;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class BatchService
{
    private readonly ImageLoaderService _loader;
    private readonly ImageEditorService _editor;

    public BatchService(ImageLoaderService loader, ImageEditorService editor)
    {
        _loader = loader;
        _editor = editor;
    }

    public async Task<BatchSummaryResult> BatchConvertAsync(
        BatchConvertOptions options,
        IProgress<BatchProgressReport>? progress = null,
        CancellationToken ct = default)
    {
        var summary = new BatchSummaryResult();
        if (options.InputFiles.Count == 0) return summary;

        Directory.CreateDirectory(options.OutputDirectory);
        int total = options.InputFiles.Count;

        await Task.Run(() =>
        {
            for (int i = 0; i < total; i++)
            {
                ct.ThrowIfCancellationRequested();
                string inputPath = options.InputFiles[i];
                string fileName = Path.GetFileName(inputPath);

                progress?.Report(new BatchProgressReport
                {
                    Current = i + 1,
                    Total = total,
                    CurrentFile = fileName
                });

                try
                {
                    using var loaded = _loader.LoadMagickImage(inputPath);
                    MagickImage working = loaded;
                    MagickImage? toDispose = null;

                    if (options.RotateDegrees % 360 != 0)
                    {
                        var next = _editor.Rotate(working, options.RotateDegrees);
                        toDispose?.Dispose();
                        working = toDispose = next;
                    }

                    if (options.EnableResize && options.ResizeWidth > 0 && options.ResizeHeight > 0)
                    {
                        var next = _editor.Resize(
                            working,
                            options.ResizeWidth,
                            options.ResizeHeight,
                            options.ResampleAlgorithm,
                            ignoreAspectRatio: !options.KeepAspectRatio);
                        toDispose?.Dispose();
                        working = toDispose = next;
                    }

                    if (options.Grayscale)
                    {
                        var next = _editor.ApplyColorEffect(working, ColorEffectType.Grayscale);
                        toDispose?.Dispose();
                        working = toDispose = next;
                    }
                    else if (options.Sepia)
                    {
                        var next = _editor.ApplyColorEffect(working, ColorEffectType.Sepia);
                        toDispose?.Dispose();
                        working = toDispose = next;
                    }

                    if (options.EnableWatermark && !string.IsNullOrWhiteSpace(options.WatermarkText))
                    {
                        var ann = new AnnotationObject
                        {
                            ToolType = AnnotationToolType.Text,
                            Text = options.WatermarkText,
                            X1 = Math.Max(16, working.Width * 0.04),
                            Y1 = Math.Max(16, working.Height - Math.Max(40, working.Height * 0.09)),
                            FontSize = Math.Clamp(working.Width * 0.035, 16, 72),
                            StrokeColorHex = "#FFFFFF",
                            Opacity = Math.Clamp(options.WatermarkOpacity, 0.1, 1.0),
                            DropShadow = true
                        };
                        var next = _editor.RenderAnnotations(working, new[] { ann });
                        toDispose?.Dispose();
                        working = toDispose = next;
                    }

                    string ext = "." + options.OutputFormat.TrimStart('.').ToLowerInvariant();
                    string baseName = options.EnableRename
                        ? ExpandRenameTemplate(options.RenameTemplate, inputPath, options.StartNumber + i, (int)working.Width, (int)working.Height)
                        : Path.GetFileNameWithoutExtension(inputPath);

                    string outPath = Path.Combine(options.OutputDirectory, baseName + ext);
                    if (File.Exists(outPath) && !options.OverwriteExisting)
                    {
                        summary.Skipped++;
                        toDispose?.Dispose();
                        continue;
                    }

                    ImageLoaderService.SaveMagickImage(working, outPath, options.Quality, options.PreserveMetadata);
                    toDispose?.Dispose();
                    summary.Succeeded++;
                }
                catch (Exception ex)
                {
                    summary.Failed++;
                    summary.Errors.Add($"{fileName}: {ex.Message}");
                }
            }
        }, ct);

        return summary;
    }

    public List<BatchRenamePreviewItem> BuildRenamePreview(BatchRenameOptions options)
    {
        var items = new List<BatchRenamePreviewItem>();
        var usedTargets = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

        for (int i = 0; i < options.InputFiles.Count; i++)
        {
            string origPath = options.InputFiles[i];
            string dir = Path.GetDirectoryName(origPath) ?? string.Empty;
            string origName = Path.GetFileName(origPath);
            string ext = Path.GetExtension(origPath);

            int seq = options.StartNumber + i * Math.Max(1, options.Step);
            string newBase = ExpandRenameTemplate(options.Template, origPath, seq, 0, 0);

            if (!string.IsNullOrEmpty(options.SearchText))
            {
                var comparison = options.CaseSensitiveSearch ? StringComparison.Ordinal : StringComparison.OrdinalIgnoreCase;
                newBase = newBase.Replace(options.SearchText, options.ReplaceText ?? string.Empty, comparison);
            }

            newBase = options.CaseMode switch
            {
                RenameCaseMode.Lowercase => newBase.ToLowerInvariant(),
                RenameCaseMode.Uppercase => newBase.ToUpperInvariant(),
                RenameCaseMode.TitleCase => CultureInfo.CurrentCulture.TextInfo.ToTitleCase(newBase.ToLowerInvariant()),
                _ => newBase
            };

            // Sanitize invalid filename chars
            foreach (char invalid in Path.GetInvalidFileNameChars())
            {
                newBase = newBase.Replace(invalid, '_');
            }

            string newName = newBase + ext;
            string newPath = Path.Combine(dir, newName);

            string status = "Ready";
            if (string.Equals(origPath, newPath, StringComparison.OrdinalIgnoreCase))
            {
                status = "Unchanged";
            }
            else if (!usedTargets.Add(newPath))
            {
                status = "Conflict (duplicate target)";
            }

            items.Add(new BatchRenamePreviewItem
            {
                OriginalPath = origPath,
                OriginalName = origName,
                NewName = newName,
                NewPath = newPath,
                Status = status
            });
        }

        return items;
    }

    public BatchSummaryResult ExecuteBatchRename(BatchRenameOptions options, DatabaseService? db = null)
    {
        var preview = BuildRenamePreview(options);
        var summary = new BatchSummaryResult();

        // Two-phase rename via temp filenames to safely avoid collisions during swaps/re-numbering
        var planned = new List<(BatchRenamePreviewItem Item, string TempPath)>();
        foreach (var item in preview)
        {
            if (item.Status == "Unchanged")
            {
                summary.Skipped++;
                continue;
            }
            if (item.Status.StartsWith("Conflict", StringComparison.Ordinal))
            {
                summary.Failed++;
                summary.Errors.Add($"{item.OriginalName}: {item.Status}");
                continue;
            }

            try
            {
                string tempPath = Path.Combine(
                    Path.GetDirectoryName(item.OriginalPath) ?? string.Empty,
                    $".ximage_ren_{Guid.NewGuid():N}{Path.GetExtension(item.OriginalPath)}");
                File.Move(item.OriginalPath, tempPath);
                planned.Add((item, tempPath));
            }
            catch (Exception ex)
            {
                summary.Failed++;
                summary.Errors.Add($"{item.OriginalName}: {ex.Message}");
            }
        }

        foreach (var (item, tempPath) in planned)
        {
            try
            {
                if (File.Exists(item.NewPath))
                {
                    // Roll back this file
                    File.Move(tempPath, item.OriginalPath);
                    summary.Failed++;
                    summary.Errors.Add($"{item.OriginalName}: Target '{item.NewName}' already exists.");
                    continue;
                }

                File.Move(tempPath, item.NewPath);
                db?.RenameFileEntry(item.OriginalPath, item.NewPath);
                summary.Succeeded++;
            }
            catch (Exception ex)
            {
                if (File.Exists(tempPath) && !File.Exists(item.OriginalPath))
                {
                    try { File.Move(tempPath, item.OriginalPath); } catch { }
                }
                summary.Failed++;
                summary.Errors.Add($"{item.OriginalName}: {ex.Message}");
            }
        }

        return summary;
    }

    public static string ExpandRenameTemplate(string template, string filePath, int sequenceNumber, int width, int height)
    {
        var fi = new FileInfo(filePath);
        DateTime dt = fi.Exists ? fi.LastWriteTime : DateTime.Now;
        string origBase = Path.GetFileNameWithoutExtension(filePath);

        string result = template
            .Replace("$N", origBase, StringComparison.OrdinalIgnoreCase)
            .Replace("$Y", dt.ToString("yyyy"), StringComparison.OrdinalIgnoreCase)
            .Replace("$M", dt.ToString("MM"), StringComparison.OrdinalIgnoreCase)
            .Replace("$D", dt.ToString("dd"), StringComparison.OrdinalIgnoreCase)
            .Replace("$W", width.ToString(CultureInfo.InvariantCulture), StringComparison.OrdinalIgnoreCase)
            .Replace("$H", height.ToString(CultureInfo.InvariantCulture), StringComparison.OrdinalIgnoreCase);

        // Replace consecutive '#' runs with zero-padded sequence number
        result = Regex.Replace(result, "#+", m => sequenceNumber.ToString(new string('0', m.Length), CultureInfo.InvariantCulture));
        return result;
    }
}
