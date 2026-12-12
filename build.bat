@echo off
setlocal enabledelayedexpansion

set "VCVARS="
for %%V in (18 2022 2019) do (
    for %%E in (Enterprise Professional Community BuildTools) do (
        if exist "C:\Program Files\Microsoft Visual Studio\%%V\%%E\VC\Auxiliary\Build\vcvars64.bat" (
            set "VCVARS=C:\Program Files\Microsoft Visual Studio\%%V\%%E\VC\Auxiliary\Build\vcvars64.bat"
            goto :found_vs
        )
    )
)

:found_vs
if "%VCVARS%"=="" (
    echo ERROR: Could not locate Visual Studio vcvars64.bat
    exit /b 1
)

set "PATH=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer;%PATH%"
call "%VCVARS%" >nul
if errorlevel 1 exit /b 1
if not exist build mkdir build

echo [1/4] Compiling Win32 resources...
rc /nologo /fo build\ximage.res src\ximage.rc
if errorlevel 1 exit /b 1

set CFLAGS=/nologo /TC /std:c17 /W3 /O2 /utf-8 /Isrc /DUNICODE /D_UNICODE /DWIN32_LEAN_AND_MEAN /DNOMINMAX /D_CRT_SECURE_NO_WARNINGS /DCOBJMACROS /DCINTERFACE
set LIBS=user32.lib gdi32.lib comctl32.lib comdlg32.lib shell32.lib ole32.lib oleaut32.lib uuid.lib windowscodecs.lib dwmapi.lib winhttp.lib winmm.lib msimg32.lib shlwapi.lib advapi32.lib uxtheme.lib winsqlite3.lib bcrypt.lib
set CORE_SRC=src\settings.c src\thumb_cache.c src\theme.c src\psd_codec.c src\img_core.c src\img_edit.c src\metadata.c src\batch.c src\slideshow_catalog.c src\tools_hw.c src\updater.c
set UI_SRC=src\ui_canvas.c src\ui_histogram.c src\ui_fullscreen.c src\ui_dialogs.c src\main.c

echo [2/4] Building xImage.exe v1.5.0...
cl %CFLAGS% %CORE_SRC% %UI_SRC% /Fo:build\ /Fe:build\xImage.exe /link build\ximage.res /SUBSYSTEM:WINDOWS %LIBS%
if errorlevel 1 exit /b 1

echo [3/4] Building xImage-Setup-1.5.0.exe Installer...
rc /nologo /fo build\setup.res installer\setup.rc
if errorlevel 1 exit /b 1
cl /nologo /TC /std:c17 /W3 /O2 /utf-8 installer\ximage_setup.c /Fo:build\ /Fe:build\xImage-Setup-1.5.0.exe /link build\setup.res /SUBSYSTEM:WINDOWS user32.lib gdi32.lib shell32.lib ole32.lib uuid.lib shlwapi.lib advapi32.lib dwmapi.lib
if errorlevel 1 exit /b 1

echo [4/4] Building ximage_tests.exe...
cl %CFLAGS% %CORE_SRC% tests\ximage_tests.c /Fo:build\ /Fe:build\ximage_tests.exe /link /SUBSYSTEM:CONSOLE %LIBS%
if errorlevel 1 exit /b 1

echo.
echo Build succeeded!
echo   App:       build\xImage.exe
echo   Installer: build\xImage-Setup-1.5.0.exe
echo   Tests:     build\ximage_tests.exe
endlocal
