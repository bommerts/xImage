# Run from the matching Visual Studio developer shell after building the Rust app.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('x64','arm64')][string]$Architecture,
    [switch]$Archives
)
$ErrorActionPreference = 'Stop'
Push-Location -LiteralPath (Split-Path -Parent $PSScriptRoot)
try {
    $app = Get-Item -LiteralPath xImageRust\xImage.exe
    $version = $app.VersionInfo.ProductVersion
    $manifest = Get-Content -LiteralPath xImageRust\Cargo.toml -Raw
    if ($manifest -notmatch '(?m)^version = "(\d+\.\d+\.\d+)"' -or $Matches[1] -ne $version) {
        throw 'The app version must match Cargo.toml.'
    }
    if ($env:GITHUB_REF_TYPE -eq 'tag' -and $env:GITHUB_REF_NAME -ne "v$version") {
        throw 'The release tag must match the app version.'
    }
    $arm = $Architecture -eq 'arm64'
    $machine = if ($arm) { 0xaa64 } else { 0x8664 }
    function Assert-ReleaseBinary([string]$Path) {
        $file = Get-Item -LiteralPath $Path
        $data = [IO.File]::ReadAllBytes($file.FullName)
        $offset = [BitConverter]::ToInt32($data, 0x3c)
        if ([BitConverter]::ToUInt16($data, $offset + 4) -ne $machine -or
            $file.VersionInfo.ProductVersion -ne $version -or $file.VersionInfo.FileVersion -ne $version) {
            throw "Unexpected architecture or version in $Path"
        }
    }
    Assert-ReleaseBinary $app.FullName
    $output = if ($Archives) { 'build\release-win' } else { 'build' }
    New-Item -ItemType Directory -Path $output -Force | Out-Null
    $suffix = if ($arm) { '-arm64' } else { '' }
    $setup = "$output\xImage-Setup-$version$suffix.exe"
    $defines = if ($arm) { @('/d', 'XIMAGE_ARM64') } else { @() }
    rc.exe /nologo @defines /fo build\setup.res installer\setup.rc
    if ($LASTEXITCODE) { throw 'Setup resource compilation failed.' }
    cl.exe /nologo /TC /std:c17 /W3 /O2 /utf-8 installer\ximage_setup.c /Fo:build\ "/Fe:$setup" /link build\setup.res /SUBSYSTEM:WINDOWS user32.lib gdi32.lib shell32.lib ole32.lib uuid.lib shlwapi.lib advapi32.lib dwmapi.lib
    if ($LASTEXITCODE) { throw 'Setup build failed.' }
    Assert-ReleaseBinary $setup
    Write-Output "Built $setup"
    if ($Archives) {
        $archive = if ($arm) { "xImage-ARM64-$version-win.zip" } else { "xImage-$version-win-x64.zip" }
        Compress-Archive -LiteralPath $app.FullName,README.md -DestinationPath "$output\$archive" -Force
        if (!$arm) {
            New-Item -ItemType Directory -Path build\portable -Force | Out-Null
            Set-Content -LiteralPath build\portable\portable.txt -Value 'xImage Portable Mode Enabled'
            Compress-Archive -LiteralPath $app.FullName,README.md,build\portable\portable.txt -DestinationPath "$output\xImage-Portable-$version-win-x64.zip" -Force
        }
    }
} finally {
    Pop-Location
}
