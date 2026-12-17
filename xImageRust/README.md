# xImageRust for Windows x64

This is the Rust port of the Windows app at C commit `b277edd`. Run
`xImageRust.exe` in this folder. It accepts a file or folder on the command line.
It uses its own settings under `%APPDATA%\xImageRust`. To use portable mode,
place an empty `portable.txt` beside the executable. Settings then live in
`PortableData`.

## Build and test

Use the 64-bit MSVC Rust toolchain, Visual Studio Build Tools, the Windows SDK
and LLVM. Put `llvm-rc.exe` on PATH or in `%LOCALAPPDATA%\Programs\LLVM\bin`.
From this folder, run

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

The updater looks for Rust packages under `bommerts/xImageRust`. This local
build has no published update feed. The Linux and macOS builds are unchanged.
