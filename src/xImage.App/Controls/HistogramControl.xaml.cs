using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Shapes;
using xImage.Core.Models;

namespace xImage.App.Controls;

public partial class HistogramControl : System.Windows.Controls.UserControl
{
    private HistogramData? _data;

    public HistogramControl()
    {
        InitializeComponent();
    }

    public void SetHistogram(HistogramData? data)
    {
        _data = data;
        if (data == null)
        {
            UniqueColorsText.Text = "Colors: —";
            MeanLumText.Text = "Mean: —";
            PlotCanvas.Children.Clear();
            return;
        }

        UniqueColorsText.Text = $"Unique Colors: {data.UniqueColorCount:N0}";
        MeanLumText.Text = $"Mean L: {data.MeanLuminance:0.0}";
        Render();
    }

    private void ChannelChanged(object sender, RoutedEventArgs e) => Render();
    private void PlotCanvas_SizeChanged(object sender, SizeChangedEventArgs e) => Render();

    private void Render()
    {
        if (PlotCanvas == null) return;
        PlotCanvas.Children.Clear();
        if (_data == null || PlotCanvas.ActualWidth <= 4 || PlotCanvas.ActualHeight <= 4) return;

        double w = PlotCanvas.ActualWidth;
        double h = PlotCanvas.ActualHeight;
        double max = Math.Max(1, _data.MaxCount);

        void DrawSeries(int[] bins, System.Windows.Media.Color fillColor, System.Windows.Media.Color strokeColor)
        {
            var pts = new PointCollection(258) { new System.Windows.Point(0, h) };
            for (int i = 0; i < 256; i++)
            {
                double x = (i / 255.0) * w;
                double y = h - Math.Min(1.0, bins[i] / max) * (h - 2);
                pts.Add(new System.Windows.Point(x, y));
            }
            pts.Add(new System.Windows.Point(w, h));

            var poly = new Polygon
            {
                Points = pts,
                Fill = new SolidColorBrush(fillColor),
                Stroke = new SolidColorBrush(strokeColor),
                StrokeThickness = 1
            };
            PlotCanvas.Children.Add(poly);
        }

        if (ChkLum.IsChecked == true)
            DrawSeries(_data.Luminance, System.Windows.Media.Color.FromArgb(70, 160, 160, 160), System.Windows.Media.Color.FromArgb(190, 180, 180, 180));
        if (ChkR.IsChecked == true)
            DrawSeries(_data.Red, System.Windows.Media.Color.FromArgb(55, 239, 68, 68), System.Windows.Media.Color.FromArgb(200, 239, 68, 68));
        if (ChkG.IsChecked == true)
            DrawSeries(_data.Green, System.Windows.Media.Color.FromArgb(55, 34, 197, 94), System.Windows.Media.Color.FromArgb(200, 34, 197, 94));
        if (ChkB.IsChecked == true)
            DrawSeries(_data.Blue, System.Windows.Media.Color.FromArgb(55, 59, 130, 246), System.Windows.Media.Color.FromArgb(200, 59, 130, 246));
    }
}
