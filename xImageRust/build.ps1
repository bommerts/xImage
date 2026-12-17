# Build the Windows x64 edition and keep only the tested application.
[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$work = New-Item -ItemType Directory -Path (Join-Path $PSScriptRoot ('.build-' + [guid]::NewGuid().ToString('N')))
$app = Join-Path $PSScriptRoot 'xImageRust.exe'
Push-Location -LiteralPath $PSScriptRoot
try {
    $flags = @('--release', '--locked', '--target-dir', $work.FullName)
    cargo test @flags
    if ($LASTEXITCODE) { throw 'Regression tests failed. Previous executable kept.' }
    cargo build @flags
    if ($LASTEXITCODE) { throw 'Build failed. Previous executable kept.' }
    $exe = Join-Path $work.FullName 'release\xImageRust.exe'
    if (Test-Path -LiteralPath $app) {
        [IO.File]::Replace($exe, $app, [NullString]::Value)
    } else {
        [IO.File]::Move($exe, $app)
    }
    Write-Output "Built $app"
} finally {
    Pop-Location
    $dir = Get-Item -LiteralPath $work.FullName
    if ($dir.Parent.FullName -eq $PSScriptRoot -and $dir.Name -match '^\.build-[0-9a-f]{32}$' -and
        !($dir.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
        Remove-Item -LiteralPath $dir.FullName -Recurse -Force
    }
}
