use std::{env, fs, path::PathBuf, process::Command};

fn main() {
    assert_eq!(env::var("TARGET").unwrap(), "x86_64-pc-windows-msvc");
    for lib in "user32 gdi32 comctl32 comdlg32 shell32 ole32 oleaut32 uuid windowscodecs dwmapi winhttp winmm msimg32 shlwapi advapi32 winsqlite3 bcrypt uxtheme legacy_stdio_definitions".split_whitespace() {
        println!("cargo:rustc-link-lib={lib}");
    }
    for file in ["ximage.rc", "resource.h", "ximage.ico"] {
        println!("cargo:rerun-if-changed=../src/{file}");
    }
    let out = PathBuf::from(env::var_os("OUT_DIR").unwrap());
    let input = out.join("app.rc");
    let resource = out.join("app.res");
    let rc = fs::read_to_string("../src/ximage.rc")
        .unwrap()
        .replace("xImage", "xImageRust");
    fs::write(&input, rc).unwrap();
    let local =
        PathBuf::from(env::var_os("LOCALAPPDATA").unwrap()).join("Programs/LLVM/bin/llvm-rc.exe");
    let compiler = if local.exists() {
        local
    } else {
        PathBuf::from("llvm-rc.exe")
    };
    let status = Command::new(compiler)
        .current_dir("../src")
        .arg("/I")
        .arg(".")
        .arg("/fo")
        .arg(&resource)
        .arg(input)
        .status()
        .expect("LLVM resource compiler required");
    assert!(status.success());
    println!("cargo:rustc-link-arg={}", resource.display());
    println!("cargo:rustc-link-arg=/MANIFEST:NO");
    println!("cargo:rustc-link-arg=/STACK:16777216");
}
