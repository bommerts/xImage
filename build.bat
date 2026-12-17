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
pwsh -NoProfile -File "%~dp0xImageRust\build.ps1"
if errorlevel 1 exit /b 1
pwsh -NoProfile -File "%~dp0installer\package.ps1" -Architecture x64
if errorlevel 1 exit /b 1
endlocal
