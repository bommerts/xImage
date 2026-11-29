using System.IO;
using System.Windows;
using System.Windows.Controls;
using xImage.Core.Models;

namespace xImage.App.Views;

public partial class BatchWindow : Window
{
    private readonly List<string> _files;

    public BatchWindow(List<string> inputFiles, string defaultOutDir)
    {
        InitializeComponent();
        App.AttachWindowTheme(this);
        _files = new List<string>(inputFiles);

        foreach (var alg in Enum.GetValues<ResampleAlgorithm>())
            CmbBatchFilter.Items.Add(alg);
        CmbBatchFilter.SelectedItem = App.Services.SettingsService.Settings.DefaultResampleAlgorithm;

        TxtOutDir.Text = Path.Combine(defaultOutDir, "Converted");
        RefreshFileList();
        RefreshRenamePreview();
    }

    private void RefreshFileList()
    {
        ConvertFileList.Items.Clear();
        foreach (var f in _files) ConvertFileList.Items.Add(Path.GetFileName(f));
    }

    private void AddConvertFiles_Click(object sender, RoutedEventArgs e)
    {
        var dlg = new Microsoft.Win32.OpenFileDialog { Multiselect = true, Filter = "Images|*.*" };
        if (dlg.ShowDialog() == true)
        {
            foreach (var f in dlg.FileNames)
                if (!_files.Contains(f, StringComparer.OrdinalIgnoreCase)) _files.Add(f);
            RefreshFileList();
            RefreshRenamePreview();
        }
    }

    private void RemoveConvertFile_Click(object sender, RoutedEventArgs e)
    {
        int idx = ConvertFileList.SelectedIndex;
        if (idx >= 0 && idx < _files.Count)
        {
            _files.RemoveAt(idx);
            RefreshFileList();
            RefreshRenamePreview();
        }
    }

    private void ClearConvertFiles_Click(object sender, RoutedEventArgs e)
    {
        _files.Clear();
        RefreshFileList();
        RefreshRenamePreview();
    }

    private void BrowseOutDir_Click(object sender, RoutedEventArgs e)
    {
        using var dlg = new System.Windows.Forms.FolderBrowserDialog { InitialDirectory = TxtOutDir.Text };
        if (dlg.ShowDialog() == System.Windows.Forms.DialogResult.OK) TxtOutDir.Text = dlg.SelectedPath;
    }

    private async void StartConvert_Click(object sender, RoutedEventArgs e)
    {
        if (_files.Count == 0) return;
        BtnStartConvert.IsEnabled = false;
        BatchProgress.Value = 0;

        int.TryParse(TxtBatchW.Text, out int w);
        int.TryParse(TxtBatchH.Text, out int h);
        int rot = int.TryParse((CmbBatchRotate.SelectedItem as ComboBoxItem)?.Tag?.ToString(), out int r) ? r : 0;

        var opts = new BatchConvertOptions
        {
            InputFiles = new List<string>(_files),
            OutputDirectory = TxtOutDir.Text.Trim(),
            OutputFormat = (CmbOutFormat.SelectedItem as ComboBoxItem)?.Content?.ToString() ?? "jpg",
            Quality = (int)SlBatchQuality.Value,
            PreserveMetadata = ChkBatchExif.IsChecked == true,
            OverwriteExisting = ChkBatchOverwrite.IsChecked == true,
            EnableResize = ChkBatchResize.IsChecked == true,
            ResizeWidth = Math.Max(1, w),
            ResizeHeight = Math.Max(1, h),
            KeepAspectRatio = ChkBatchAspect.IsChecked == true,
            ResampleAlgorithm = CmbBatchFilter.SelectedItem is ResampleAlgorithm alg ? alg : ResampleAlgorithm.Lanczos3,
            RotateDegrees = rot,
            Grayscale = ChkBatchGray.IsChecked == true,
            Sepia = ChkBatchSepia.IsChecked == true,
            EnableWatermark = ChkBatchWatermark.IsChecked == true,
            WatermarkText = TxtBatchWatermark.Text
        };

        var progress = new Progress<BatchProgressReport>(p =>
        {
            BatchProgress.Value = p.Percentage;
            BatchStatusText.Text = $"Converting {p.Current}/{p.Total}: {p.CurrentFile}";
        });

        var result = await App.Services.Batch.BatchConvertAsync(opts, progress);
        BtnStartConvert.IsEnabled = true;
        BatchStatusText.Text = $"Done! Succeeded: {result.Succeeded}, Skipped: {result.Skipped}, Failed: {result.Failed}";
        System.Windows.MessageBox.Show(
            $"Batch convert complete.\nSucceeded: {result.Succeeded}\nSkipped: {result.Skipped}\nFailed: {result.Failed}",
            "Batch Convert");
    }

    private BatchRenameOptions BuildRenameOptions()
    {
        int.TryParse(TxtRenStart?.Text, out int start);
        return new BatchRenameOptions
        {
            InputFiles = new List<string>(_files),
            Template = TxtRenTemplate?.Text ?? "Image_####",
            StartNumber = Math.Max(0, start),
            SearchText = TxtRenSearch?.Text,
            ReplaceText = TxtRenReplace?.Text,
            CaseMode = (RenameCaseMode)(CmbRenCase?.SelectedIndex ?? 0)
        };
    }

    private void RenameParamChanged(object sender, TextChangedEventArgs e)
    {
        if (IsLoaded) RefreshRenamePreview();
    }

    private void RenameComboChanged(object sender, SelectionChangedEventArgs e)
    {
        if (IsLoaded) RefreshRenamePreview();
    }

    private void RefreshRenamePreview_Click(object sender, RoutedEventArgs e) => RefreshRenamePreview();

    private void RefreshRenamePreview()
    {
        if (RenamePreviewList == null) return;
        RenamePreviewList.ItemsSource = App.Services.Batch.BuildRenamePreview(BuildRenameOptions());
    }

    private void ExecuteRename_Click(object sender, RoutedEventArgs e)
    {
        if (_files.Count == 0) return;
        var summary = App.Services.Batch.ExecuteBatchRename(BuildRenameOptions(), App.Services.DatabaseService);
        BatchStatusText.Text = $"Renamed: {summary.Succeeded}, Skipped: {summary.Skipped}, Failed: {summary.Failed}";
        System.Windows.MessageBox.Show(
            $"Batch rename complete.\nRenamed: {summary.Succeeded}\nSkipped: {summary.Skipped}\nFailed: {summary.Failed}",
            "Batch Rename");
        DialogResult = true;
    }
}
