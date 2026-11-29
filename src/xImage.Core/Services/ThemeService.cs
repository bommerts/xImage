using System.Runtime.InteropServices;
using System.Windows;
using System.Windows.Interop;
using Microsoft.Win32;
using xImage.Core.Models;

namespace xImage.Core.Services;

public sealed class ThemeService : IDisposable
{
    private const string PersonalizeKeyPath = @"Software\Microsoft\Windows\CurrentVersion\Themes\Personalize";
    private const string AppsUseLightThemeValue = "AppsUseLightTheme";
    private const int DwmwaUseImmersiveDarkMode = 20;
    private const int DwmwaUseImmersiveDarkModeBefore20H1 = 19;

    private ThemeMode _mode = ThemeMode.System;
    private EffectiveTheme _effectiveTheme;
    private readonly Func<EffectiveTheme> _systemThemeDetector;
    private bool _disposed;

    public ThemeMode CurrentMode => _mode;
    public EffectiveTheme CurrentEffectiveTheme => _effectiveTheme;

    public event EventHandler<EffectiveTheme>? EffectiveThemeChanged;

    public ThemeService(ThemeMode initialMode = ThemeMode.System, Func<EffectiveTheme>? systemThemeDetector = null)
    {
        _systemThemeDetector = systemThemeDetector ?? DetectWindowsSystemTheme;
        _mode = initialMode;
        _effectiveTheme = ResolveEffectiveTheme(_mode);
        SystemEvents.UserPreferenceChanged += OnSystemUserPreferenceChanged;
    }

    public static EffectiveTheme DetectWindowsSystemTheme()
    {
        try
        {
            using var key = Registry.CurrentUser.OpenSubKey(PersonalizeKeyPath);
            if (key?.GetValue(AppsUseLightThemeValue) is int value)
            {
                return value == 0 ? EffectiveTheme.Dark : EffectiveTheme.Light;
            }
        }
        catch
        {
            // Default to Light if registry is inaccessible
        }

        return EffectiveTheme.Light;
    }

    public EffectiveTheme ResolveEffectiveTheme(ThemeMode mode) => mode switch
    {
        ThemeMode.Light => EffectiveTheme.Light,
        ThemeMode.Dark => EffectiveTheme.Dark,
        _ => _systemThemeDetector()
    };

    public void SetThemeMode(ThemeMode mode)
    {
        _mode = mode;
        var resolved = ResolveEffectiveTheme(mode);
        if (resolved != _effectiveTheme)
        {
            _effectiveTheme = resolved;
            EffectiveThemeChanged?.Invoke(this, _effectiveTheme);
        }
        else
        {
            // Still notify listeners so UI radio buttons/menus stay in sync
            EffectiveThemeChanged?.Invoke(this, _effectiveTheme);
        }
    }

    public void RefreshSystemTheme()
    {
        if (_mode != ThemeMode.System) return;
        var resolved = ResolveEffectiveTheme(ThemeMode.System);
        if (resolved != _effectiveTheme)
        {
            _effectiveTheme = resolved;
            EffectiveThemeChanged?.Invoke(this, _effectiveTheme);
        }
    }

    private void OnSystemUserPreferenceChanged(object? sender, UserPreferenceChangedEventArgs e)
    {
        if (e.Category is UserPreferenceCategory.General or UserPreferenceCategory.Color or UserPreferenceCategory.VisualStyle)
        {
            RefreshSystemTheme();
        }
    }

    /// <summary>
    /// Applies native Windows 10/11 dark or light titlebar styling via DWM.
    /// </summary>
    public static void ApplyWindowTitleBarTheme(Window window, EffectiveTheme theme)
    {
        try
        {
            var helper = new WindowInteropHelper(window);
            var hwnd = helper.Handle;
            if (hwnd == IntPtr.Zero) return;

            int useDark = theme == EffectiveTheme.Dark ? 1 : 0;
            if (DwmSetWindowAttribute(hwnd, DwmwaUseImmersiveDarkMode, ref useDark, sizeof(int)) != 0)
            {
                DwmSetWindowAttribute(hwnd, DwmwaUseImmersiveDarkModeBefore20H1, ref useDark, sizeof(int));
            }
        }
        catch
        {
            // Ignore on older OS versions
        }
    }

    [DllImport("dwmapi.dll", PreserveSig = true)]
    private static extern int DwmSetWindowAttribute(IntPtr hwnd, int attr, ref int attrValue, int attrSize);

    public void Dispose()
    {
        if (_disposed) return;
        _disposed = true;
        SystemEvents.UserPreferenceChanged -= OnSystemUserPreferenceChanged;
    }
}
