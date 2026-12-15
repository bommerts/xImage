# Assemble the Windows x64 sources, link the app and optionally run the tests.
[CmdletBinding()]
param([switch] $Test, [switch] $StaticRuntime)

$ErrorActionPreference = 'Stop'
$clang = Get-Command clang.exe -CommandType Application -ErrorAction SilentlyContinue |
    Select-Object -First 1 -ExpandProperty Source
$tools = @(
    "$env:LOCALAPPDATA\Programs\LLVM\bin"
    "$env:ProgramFiles\LLVM\bin"
    if ($clang) { Split-Path -Parent $clang }
) | Where-Object {
    (Test-Path -LiteralPath "$_\clang.exe") -and
    (Test-Path -LiteralPath "$_\lld-link.exe") -and
    (Test-Path -LiteralPath "$_\llvm-rc.exe")
} | Select-Object -First 1
if (!$tools) { throw 'Install LLVM for Windows with clang, lld-link and llvm-rc.' }

$core = 'pixels','effects','history','img_core','img_edit','psd_codec','metadata',
        'settings','thumb_cache','batch','slideshow_catalog','theme','tools_hw','updater'
$ui = 'startup','main','ui_canvas','ui_histogram','ui_fullscreen','ui_dialogs'
$libs = 'user32','gdi32','comctl32','comdlg32','shell32','ole32','oleaut32','uuid',
        'windowscodecs','dwmapi','winhttp','winmm','msimg32','shlwapi','advapi32',
        'uxtheme','winsqlite3','bcrypt'
$link = @('--target=x86_64-pc-windows-msvc', '-fuse-ld=lld', '-Werror',
          '-Wl,/brepro,/opt:ref,/opt:icf,/wx')
if (!$StaticRuntime) {
    # Assembly inputs have no /MD directive. Match the CMake Release runtime.
    $link += '-Wl,/nodefaultlib:libcmt.lib,msvcrt.lib'
}
$libraries = '-Wl,' + ($libs -join '.lib,') + '.lib'

$app = Join-Path $PSScriptRoot 'xImageMachine.exe'
$marker = Join-Path $PSScriptRoot 'portable.txt'
$work = New-Item -ItemType Directory -Path (Join-Path $PSScriptRoot ('.build-' + [guid]::NewGuid().ToString('N')))
$oldTemp, $oldTmp = $env:TEMP, $env:TMP
try {
    $env:TEMP = $env:TMP = $work.FullName
    $sources = $core | ForEach-Object { Join-Path $PSScriptRoot "src\$_.s" }
    $windows = $ui | ForEach-Object { Join-Path $PSScriptRoot "src\$_.s" }
    $resource = Join-Path $work.FullName 'app.res'
    $output = Join-Path $work.FullName 'xImageMachine.exe'
    & "$tools\llvm-rc.exe" /fo $resource "$PSScriptRoot\src\xImageMachine.rc"
    if ($LASTEXITCODE) { throw 'Could not build Windows resources.' }
    & "$tools\clang.exe" @link '-Wl,/subsystem:windows,/manifest:no' @sources @windows $resource $libraries -o $output
    if ($LASTEXITCODE) { throw 'Could not assemble and link xImageMachine.' }
    if ($Test) {
        $suite = Join-Path $work.FullName 'tests.exe'
        & "$tools\clang.exe" @link '-Wl,/subsystem:console' "$PSScriptRoot\tests.s" @sources $libraries -o $suite
        if ($LASTEXITCODE) { throw 'Could not build tests.' }
        & $suite
        if ($LASTEXITCODE) { throw 'Tests failed. The previous executable was kept.' }
    }
    if (Test-Path -LiteralPath $app) {
        [IO.File]::Replace($output, $app, [NullString]::Value)
    } else {
        if (!(Test-Path -LiteralPath $marker)) {
            [IO.File]::WriteAllText($marker, "xImageMachine portable mode")
        }
        [IO.File]::Move($output, $app)
    }
    Write-Output "Built $app ($((Get-Item -LiteralPath $app).Length) bytes)"
} finally {
    $env:TEMP, $env:TMP = $oldTemp, $oldTmp
    $dir = Get-Item -LiteralPath $work.FullName
    if ($dir.Parent.FullName -eq $PSScriptRoot -and $dir.Name -match '^\.build-[0-9a-f]{32}$' -and
        !($dir.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $dir.FullName -Recurse -Force
    }
}
