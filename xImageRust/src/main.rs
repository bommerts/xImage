#![cfg_attr(not(test), windows_subsystem = "windows")]
#![allow(non_snake_case, non_upper_case_globals, non_camel_case_types)]
#![allow(
    unused_imports,
    unused_assignments,
    unused_variables,
    unused_must_use,
    dead_code,
    unreachable_code,
    path_statements
)]
use std::ffi::c_void;
use std::sync::atomic::{AtomicI32, Ordering::SeqCst};
use std::sync::Arc;
include!(concat!(env!("OUT_DIR"), "/version.rs"));
mod abi;
use abi::*;
mod assoc;
use assoc::*;
mod settings;
use settings::*;
mod thumb_cache;
use thumb_cache::*;
mod theme;
use theme::*;
mod psd_codec;
use psd_codec::*;
mod image;
mod img_core;
use img_core::*;
mod img_edit;
use img_edit::*;
mod metadata;
use metadata::*;
mod batch;
use batch::*;
mod slideshow_catalog;
use slideshow_catalog::*;
mod tools_hw;
use tools_hw::*;
mod updater;
use updater::*;
mod ui_canvas;
use ui_canvas::*;
mod ui_histogram;
use ui_histogram::*;
mod ui_fullscreen;
use ui_fullscreen::*;
mod ui_dialogs;
use ui_dialogs::*;
mod browser;
use browser::*;
#[cfg(test)]
mod ximage_tests;
extern "C" {
    fn _time64(t: *mut i64) -> i64;
}

unsafe fn InterlockedExchange(p: *mut i32, x: i32) -> i32 {
    AtomicI32::from_ptr(p).swap(x, SeqCst)
}
unsafe fn InterlockedCompareExchange(p: *mut i32, x: i32, old: i32) -> i32 {
    AtomicI32::from_ptr(p)
        .compare_exchange(old, x, SeqCst, SeqCst)
        .unwrap_or_else(|v| v)
}

unsafe fn wmemchr(p: *mut u16, c: u16, n: u64) -> *mut u16 {
    for i in 0..n as usize {
        if *p.add(i) == c {
            return p.add(i);
        }
    }
    std::ptr::null_mut()
}
fn main() {
    unsafe {
        let module = GetModuleHandleW(std::ptr::null_mut());
        std::process::exit(wWinMain(
            module,
            std::ptr::null_mut(),
            std::ptr::null_mut(),
            1,
        ));
    }
}

#[test]
fn regression_suite() {
    use std::os::windows::ffi::OsStrExt;
    let parent = std::env::temp_dir();
    let path = parent.join(format!("xImage-test-{}", std::process::id()));
    let wide: Vec<u16> = path.as_os_str().encode_wide().collect();
    assert!(wide.len() < 210, "Test folder path is too long");
    let mut dir = [0u16; 260];
    dir[..wide.len()].copy_from_slice(&wide);
    std::fs::create_dir(&path).unwrap();
    let result = std::thread::Builder::new()
        .stack_size(16 * 1024 * 1024)
        .spawn(move || unsafe {
            let mut args = [
                c"xImage".as_ptr().cast_mut(),
                c"--preserve-clipboard".as_ptr().cast_mut(),
                std::ptr::null_mut(),
            ];
            ximage_tests::test_main(2, args.as_mut_ptr(), dir)
        })
        .unwrap()
        .join()
        .unwrap();
    let root = parent.canonicalize().unwrap();
    let owned = path.canonicalize().unwrap();
    assert_eq!(owned, root.join(path.file_name().unwrap()));
    std::fs::remove_dir_all(owned).unwrap();
    assert_eq!(result, 0);
}
