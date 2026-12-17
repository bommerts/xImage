# xImage for Windows

This folder contains the official Windows x64 and ARM64 app, starting at 2.0.0.
The Rust port is based on the Windows C source at commit `b277edd`.
Run `xImage.exe` in this folder. It accepts a file or folder on the command line.
It shares the settings and photo catalog of installed xImage under
`%APPDATA%\xImage`. To use portable mode, place an empty `portable.txt`
beside the executable. Settings then live in `PortableData`.

## Build and test

Use the stable MSVC Rust toolchain, PowerShell 7, Visual Studio Build Tools
and the Windows SDK. From an x64 machine, run `build.bat` in the repository
root to test and build the app and create the installer under `build`.
For the app alone, run the following command in this folder from a Visual
Studio developer shell with `rc.exe` on PATH or with `llvm-rc.exe` installed
in `%LOCALAPPDATA%\Programs\LLVM\bin`.

```powershell
pwsh -NoProfile -File .\build.ps1
```

The script runs the regression suite and builds the release executable in a
temporary folder. It replaces the local executable only after both steps pass.
The tests check saved pixel results, undo history, image headers, and truncated
data. They exercise clipboard formatting in memory and skip operations that
would change the Windows clipboard.

## Scope

Cargo builds Rust source. The resource compiler reuses the menu, manifest,
resource IDs and icon from `../src`. No C application objects are linked.
The existing Windows setup program is written in C. GitHub Actions packages
the Rust app for both architectures, runs native tests and prepares a draft
Windows release for each version tag.

## Memory safety

`src/image.rs` forbids unsafe code. It owns the BGRA pixels, checks image
dimensions before allocation, and uses slices for edits. A shared Rayon
pool runs larger jobs on up to 16 workers. Small jobs run on the calling
thread, as do all jobs if the pool cannot start. Histogram calculations
reuse up to 16 MiB of scratch space, cleared before each count.
The Windows drawing paths require the decoded image to fit in a signed
32-bit byte count. Larger images are rejected.

The editor and canvas share immutable images through Rust's `Arc` type.
Edit history holds up to 30 earlier images. The preview worker keeps only
the latest pending result and sends a notification to the UI. The canvas
owns its animation frames. The PSD decoder uses the Rust crate `miniz_oxide`
for ZIP compression and checks the stream checksum.

The translated UI, Windows API calls, and parts of the codecs still use
raw pointers and `unsafe`. Keep the Windows structure layout checks in
`src/abi.rs` when editing those interfaces.

The updater checks `bommerts/xImage` for the installer or standalone ZIP
that matches the architecture of the running app.
