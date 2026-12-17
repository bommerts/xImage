use std::{env, fs, path::PathBuf, process::Command};

fn main() {
    assert!(matches!(
        env::var("TARGET").unwrap().as_str(),
        "x86_64-pc-windows-msvc" | "aarch64-pc-windows-msvc"
    ));
    for lib in "user32 gdi32 comctl32 comdlg32 shell32 ole32 oleaut32 uuid windowscodecs dwmapi winhttp winmm msimg32 shlwapi advapi32 winsqlite3 bcrypt uxtheme legacy_stdio_definitions".split_whitespace() {
        println!("cargo:rustc-link-lib={lib}");
    }
    for file in ["ximage.rc", "resource.h", "ximage.ico"] {
        println!("cargo:rerun-if-changed=../src/{file}");
    }
    let out = PathBuf::from(env::var_os("OUT_DIR").unwrap());
    let input = out.join("app.rc");
    let resource = out.join("app.res");
    let version = env!("CARGO_PKG_VERSION");
    let numbers = version.replace('.', ",");
    // Share the original menus and icon without changing the legacy C build.
    let rc = fs::read_to_string("../src/ximage.rc")
        .unwrap()
        .replace("1.5.0", version)
        .replace("1,5,0,0", &format!("{numbers},0"));
    let constants = format!(
        r#"
        const APP_VERSION: *const u16 = windows_sys::w!("{version}");
        const APP_VERSION_BYTES: u32 = {bytes};
        const UPDATE_AGENT: *const u16 = windows_sys::w!("xImage/{version}");
        const APP_SEMVER: (i32,i32,i32) = ({numbers});
    "#,
        bytes = (version.len() + 1) * 2
    );
    fs::write(out.join("version.rs"), constants).unwrap();
    fs::write(&input, rc).unwrap();
    let local =
        PathBuf::from(env::var_os("LOCALAPPDATA").unwrap()).join("Programs/LLVM/bin/llvm-rc.exe");
    let compiler = if local.exists() && env::var_os("VCToolsInstallDir").is_none() {
        local
    } else {
        PathBuf::from("rc.exe")
    };
    let status = Command::new(compiler)
        .current_dir("../src")
        .arg("/I")
        .arg(".")
        .arg("/fo")
        .arg(&resource)
        .arg(input)
        .status()
        .expect("Windows SDK rc.exe or local LLVM resource compiler required");
    assert!(status.success());
    println!("cargo:rustc-link-arg={}", resource.display());
    println!("cargo:rustc-link-arg=/MANIFEST:NO");
    println!("cargo:rustc-link-arg=/STACK:16777216");
}
