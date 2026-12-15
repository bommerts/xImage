# xImageMachine

Run `xImageMachine.exe` on Windows x64 with the Microsoft Visual C++ x64 runtime installed. You can also drop an image or folder onto it. Press Enter to switch between the browser and full screen.

This is a separate edition of xImage 1.5.0. The first build enables portable mode with `portable.txt`. Settings, tags, ratings and thumbnails stay under `PortableData`. If you turn portable mode off, the app uses `%APPDATA%\xImageMachine`. The metadata database has a 512 MiB limit and reclaims empty pages. The disk thumbnail cache defaults to 128 MiB and 16,000 entries.

Windows file associations are optional and use a separate xImageMachine name. Update checks look for a matching xImageMachine package. A standard xImage download cannot replace this executable.

## Rebuild

Use PowerShell 7 with LLVM for Windows, the MSVC x64 libraries and the Windows SDK. The verified build used LLVM 23.1.6. Run either command from this directory.

```powershell
pwsh -NoProfile -File .\build.ps1
pwsh -NoProfile -File .\build.ps1 -Test
```

The second command runs the regression suite before replacing the executable. It uses temporary files and a test-only in-memory clipboard. Both commands remove their intermediate files. Neither installs or opens the app.

The default build uses the shared Microsoft runtime libraries, like the CMake Release build of xImage. Add `-StaticRuntime` to embed the runtime for PCs without the Visual C++ redistributable. This produces a larger executable in the same location.

## Machine code

The `.s` files contain x86-64 instruction bytes, labels, data and Windows unwind information. For example, `.byte 0xe8 ; .long ximg_clone-.-4` is a call to `ximg_clone`. Local jumps use mnemonics such as `je` so the assembler can select a short displacement when the destination is close. The linker drops unused routines in separate sections. Text following `#` is commentary.

The Windows UI, codecs and other modules were translated once from xImage revision `a631b52` with LLVM. The entry point, message loop, image buffers, transformations, color effects, histogram, undo history and thumbnail reordering were written directly for x64. The build uses only this folder's sources, the assembler, resource tools, linker and platform libraries. It does not compile the original C or load another copy of xImage.

| Start here | Contents |
| --- | --- |
| `src/startup.s`, `src/main.s` | Startup, message loop, browser and keyboard commands |
| `src/pixels.s`, `src/effects.s`, `src/history.s` | Image memory, SSE2 pixel operations, nearest-neighbor sampling, histogram and undo |
| `src/img_core.s`, `src/img_edit.s`, `src/psd_codec.s` | Loading, export, resampling, drawing and filters |
| `src/ui_*.s`, `src/xImageMachine.rc` | Viewer, dialogs, menus and window resources |
| `tests.s` | Windows regressions and exact pixel comparisons |
