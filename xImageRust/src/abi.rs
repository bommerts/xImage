use super::*;
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IShellLinkW {
    pub lpVtbl: *mut IShellLinkWVtbl,
}
const _: () = {
    assert!(size_of::<IShellLinkW>() == 8);
    assert!(align_of::<IShellLinkW>() == 8);
    assert!(std::mem::offset_of!(IShellLinkW, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _GUID {
    pub Data1: u32,
    pub Data2: u16,
    pub Data3: u16,
    pub Data4: [u8; 8],
}
const _: () = {
    assert!(size_of::<_GUID>() == 16);
    assert!(align_of::<_GUID>() == 4);
    assert!(std::mem::offset_of!(_GUID, Data1) == 0);
    assert!(std::mem::offset_of!(_GUID, Data2) == 4);
    assert!(std::mem::offset_of!(_GUID, Data3) == 6);
    assert!(std::mem::offset_of!(_GUID, Data4) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IUnknown {
    pub lpVtbl: *mut IUnknownVtbl,
}
const _: () = {
    assert!(size_of::<IUnknown>() == 8);
    assert!(align_of::<IUnknown>() == 8);
    assert!(std::mem::offset_of!(IUnknown, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IShellLinkWVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetPath: *mut c_void,
    pub GetIDList: *mut c_void,
    pub SetIDList: *mut c_void,
    pub GetDescription: *mut c_void,
    pub SetDescription: *mut c_void,
    pub GetWorkingDirectory: *mut c_void,
    pub SetWorkingDirectory: *mut c_void,
    pub GetArguments: *mut c_void,
    pub SetArguments: *mut c_void,
    pub GetHotkey: *mut c_void,
    pub SetHotkey: *mut c_void,
    pub GetShowCmd: *mut c_void,
    pub SetShowCmd: *mut c_void,
    pub GetIconLocation: *mut c_void,
    pub SetIconLocation: *mut c_void,
    pub SetRelativePath: *mut c_void,
    pub Resolve: *mut c_void,
    pub SetPath: *mut c_void,
}
const _: () = {
    assert!(size_of::<IShellLinkWVtbl>() == 168);
    assert!(align_of::<IShellLinkWVtbl>() == 8);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetPath) == 24);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetIDList) == 32);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetIDList) == 40);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetDescription) == 48);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetDescription) == 56);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetWorkingDirectory) == 64);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetWorkingDirectory) == 72);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetArguments) == 80);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetArguments) == 88);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetHotkey) == 96);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetHotkey) == 104);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetShowCmd) == 112);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetShowCmd) == 120);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, GetIconLocation) == 128);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetIconLocation) == 136);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetRelativePath) == 144);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, Resolve) == 152);
    assert!(std::mem::offset_of!(IShellLinkWVtbl, SetPath) == 160);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IPersistFile {
    pub lpVtbl: *mut IPersistFileVtbl,
}
const _: () = {
    assert!(size_of::<IPersistFile>() == 8);
    assert!(align_of::<IPersistFile>() == 8);
    assert!(std::mem::offset_of!(IPersistFile, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IPersistFileVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetClassID: *mut c_void,
    pub IsDirty: *mut c_void,
    pub Load: *mut c_void,
    pub Save: *mut c_void,
    pub SaveCompleted: *mut c_void,
    pub GetCurFile: *mut c_void,
}
const _: () = {
    assert!(size_of::<IPersistFileVtbl>() == 72);
    assert!(align_of::<IPersistFileVtbl>() == 8);
    assert!(std::mem::offset_of!(IPersistFileVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IPersistFileVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IPersistFileVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IPersistFileVtbl, GetClassID) == 24);
    assert!(std::mem::offset_of!(IPersistFileVtbl, IsDirty) == 32);
    assert!(std::mem::offset_of!(IPersistFileVtbl, Load) == 40);
    assert!(std::mem::offset_of!(IPersistFileVtbl, Save) == 48);
    assert!(std::mem::offset_of!(IPersistFileVtbl, SaveCompleted) == 56);
    assert!(std::mem::offset_of!(IPersistFileVtbl, GetCurFile) == 64);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HKEY__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HKEY__>() == 4);
    assert!(align_of::<HKEY__>() == 4);
    assert!(std::mem::offset_of!(HKEY__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _SECURITY_ATTRIBUTES {
    pub nLength: u32,
    pub lpSecurityDescriptor: *mut c_void,
    pub bInheritHandle: i32,
}
const _: () = {
    assert!(size_of::<_SECURITY_ATTRIBUTES>() == 24);
    assert!(align_of::<_SECURITY_ATTRIBUTES>() == 8);
    assert!(std::mem::offset_of!(_SECURITY_ATTRIBUTES, nLength) == 0);
    assert!(std::mem::offset_of!(_SECURITY_ATTRIBUTES, lpSecurityDescriptor) == 8);
    assert!(std::mem::offset_of!(_SECURITY_ATTRIBUTES, bInheritHandle) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HINSTANCE__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HINSTANCE__>() == 4);
    assert!(align_of::<HINSTANCE__>() == 4);
    assert!(std::mem::offset_of!(HINSTANCE__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HWND__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HWND__>() == 4);
    assert!(align_of::<HWND__>() == 4);
    assert!(std::mem::offset_of!(HWND__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XSettings {
    pub theme_mode: i32,
    pub auto_update_enabled: bool,
    pub github_owner: [u16; 64],
    pub github_repo: [u16; 64],
    pub update_check_interval_hours: i32,
    pub last_update_check_unix: i64,
    pub thumb_size: i32,
    pub show_folders: bool,
    pub show_hidden: bool,
    pub sort_field: i32,
    pub sort_desc: bool,
    pub last_folder: [u16; 260],
    pub wheel_action: i32,
    pub single_click_actual_size: bool,
    pub auto_rotate_exif: bool,
    pub smooth_scaling: bool,
    pub fs_show_filename: bool,
    pub wrap_navigation: bool,
    pub magnifier_enabled: bool,
    pub magnifier_size: i32,
    pub magnifier_zoom: f64,
    pub magnifier_shape: i32,
    pub dual_monitor_preview: bool,
    pub allow_dual_instances: bool,
    pub esc_to_exit: bool,
    pub default_jpeg_quality: i32,
    pub preserve_exif: bool,
    pub default_resample: i32,
    pub portable_mode: bool,
    pub fav_count: i32,
    pub favorites: [[u16; 260]; 16],
    pub editor_count: i32,
    pub editors: [XExternalEditor; 8],
    pub has_win_placement: bool,
    pub win_x: i32,
    pub win_y: i32,
    pub win_w: i32,
    pub win_h: i32,
    pub win_maximized: bool,
}
const _: () = {
    assert!(size_of::<XSettings>() == 16448);
    assert!(align_of::<XSettings>() == 8);
    assert!(std::mem::offset_of!(XSettings, theme_mode) == 0);
    assert!(std::mem::offset_of!(XSettings, auto_update_enabled) == 4);
    assert!(std::mem::offset_of!(XSettings, github_owner) == 6);
    assert!(std::mem::offset_of!(XSettings, github_repo) == 134);
    assert!(std::mem::offset_of!(XSettings, update_check_interval_hours) == 264);
    assert!(std::mem::offset_of!(XSettings, last_update_check_unix) == 272);
    assert!(std::mem::offset_of!(XSettings, thumb_size) == 280);
    assert!(std::mem::offset_of!(XSettings, show_folders) == 284);
    assert!(std::mem::offset_of!(XSettings, show_hidden) == 285);
    assert!(std::mem::offset_of!(XSettings, sort_field) == 288);
    assert!(std::mem::offset_of!(XSettings, sort_desc) == 292);
    assert!(std::mem::offset_of!(XSettings, last_folder) == 294);
    assert!(std::mem::offset_of!(XSettings, wheel_action) == 816);
    assert!(std::mem::offset_of!(XSettings, single_click_actual_size) == 820);
    assert!(std::mem::offset_of!(XSettings, auto_rotate_exif) == 821);
    assert!(std::mem::offset_of!(XSettings, smooth_scaling) == 822);
    assert!(std::mem::offset_of!(XSettings, fs_show_filename) == 823);
    assert!(std::mem::offset_of!(XSettings, wrap_navigation) == 824);
    assert!(std::mem::offset_of!(XSettings, magnifier_enabled) == 825);
    assert!(std::mem::offset_of!(XSettings, magnifier_size) == 828);
    assert!(std::mem::offset_of!(XSettings, magnifier_zoom) == 832);
    assert!(std::mem::offset_of!(XSettings, magnifier_shape) == 840);
    assert!(std::mem::offset_of!(XSettings, dual_monitor_preview) == 844);
    assert!(std::mem::offset_of!(XSettings, allow_dual_instances) == 845);
    assert!(std::mem::offset_of!(XSettings, esc_to_exit) == 846);
    assert!(std::mem::offset_of!(XSettings, default_jpeg_quality) == 848);
    assert!(std::mem::offset_of!(XSettings, preserve_exif) == 852);
    assert!(std::mem::offset_of!(XSettings, default_resample) == 856);
    assert!(std::mem::offset_of!(XSettings, portable_mode) == 860);
    assert!(std::mem::offset_of!(XSettings, fav_count) == 864);
    assert!(std::mem::offset_of!(XSettings, favorites) == 868);
    assert!(std::mem::offset_of!(XSettings, editor_count) == 9188);
    assert!(std::mem::offset_of!(XSettings, editors) == 9192);
    assert!(std::mem::offset_of!(XSettings, has_win_placement) == 16424);
    assert!(std::mem::offset_of!(XSettings, win_x) == 16428);
    assert!(std::mem::offset_of!(XSettings, win_y) == 16432);
    assert!(std::mem::offset_of!(XSettings, win_w) == 16436);
    assert!(std::mem::offset_of!(XSettings, win_h) == 16440);
    assert!(std::mem::offset_of!(XSettings, win_maximized) == 16444);
};
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct sqlite3(pub [u8; 0]);
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct sqlite3_stmt(pub [u8; 0]);
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XExternalEditor {
    pub name: [u16; 64],
    pub exe_path: [u16; 260],
    pub args: [u16; 128],
}
const _: () = {
    assert!(size_of::<XExternalEditor>() == 904);
    assert!(align_of::<XExternalEditor>() == 2);
    assert!(std::mem::offset_of!(XExternalEditor, name) == 0);
    assert!(std::mem::offset_of!(XExternalEditor, exe_path) == 128);
    assert!(std::mem::offset_of!(XExternalEditor, args) == 648);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct WBuf {
    pub data: *mut u16,
    pub len: u64,
    pub cap: u64,
}
const _: () = {
    assert!(size_of::<WBuf>() == 24);
    assert!(align_of::<WBuf>() == 8);
    assert!(std::mem::offset_of!(WBuf, data) == 0);
    assert!(std::mem::offset_of!(WBuf, len) == 8);
    assert!(std::mem::offset_of!(WBuf, cap) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _OVERLAPPED {
    pub Internal: u64,
    pub InternalHigh: u64,
    pub inner2: Layout9306,
    pub hEvent: *mut c_void,
}
const _: () = {
    assert!(size_of::<_OVERLAPPED>() == 32);
    assert!(align_of::<_OVERLAPPED>() == 8);
    assert!(std::mem::offset_of!(_OVERLAPPED, Internal) == 0);
    assert!(std::mem::offset_of!(_OVERLAPPED, InternalHigh) == 8);
    assert!(std::mem::offset_of!(_OVERLAPPED, inner2) == 16);
    assert!(std::mem::offset_of!(_OVERLAPPED, hEvent) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _iobuf {
    pub _Placeholder: *mut c_void,
}
const _: () = {
    assert!(size_of::<_iobuf>() == 8);
    assert!(align_of::<_iobuf>() == 8);
    assert!(std::mem::offset_of!(_iobuf, _Placeholder) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XFileMeta {
    pub file_path: [u16; 260],
    pub is_tagged: bool,
    pub rating: i32,
    pub custom_order: i32,
}
const _: () = {
    assert!(size_of::<XFileMeta>() == 532);
    assert!(align_of::<XFileMeta>() == 4);
    assert!(std::mem::offset_of!(XFileMeta, file_path) == 0);
    assert!(std::mem::offset_of!(XFileMeta, is_tagged) == 520);
    assert!(std::mem::offset_of!(XFileMeta, rating) == 524);
    assert!(std::mem::offset_of!(XFileMeta, custom_order) == 528);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XThumbCache {
    pub lock: _RTL_SRWLOCK,
    pub initialized: bool,
    pub cache_dir: [u16; 260],
    pub dat_path: [u16; 260],
    pub idx_path: [u16; 260],
    pub dat_handle: *mut c_void,
    pub dat_size: u64,
    pub recs: *mut XThumbIdxRec,
    pub count: i32,
    pub cap: i32,
    pub ht_slots: *mut i32,
    pub ht_cap: i32,
    pub dirty_writes: i32,
    pub idx_dirty: bool,
    pub max_bytes: u64,
    pub max_entries: i32,
}
const _: () = {
    assert!(size_of::<XThumbCache>() == 1648);
    assert!(align_of::<XThumbCache>() == 8);
    assert!(std::mem::offset_of!(XThumbCache, lock) == 0);
    assert!(std::mem::offset_of!(XThumbCache, initialized) == 8);
    assert!(std::mem::offset_of!(XThumbCache, cache_dir) == 10);
    assert!(std::mem::offset_of!(XThumbCache, dat_path) == 530);
    assert!(std::mem::offset_of!(XThumbCache, idx_path) == 1050);
    assert!(std::mem::offset_of!(XThumbCache, dat_handle) == 1576);
    assert!(std::mem::offset_of!(XThumbCache, dat_size) == 1584);
    assert!(std::mem::offset_of!(XThumbCache, recs) == 1592);
    assert!(std::mem::offset_of!(XThumbCache, count) == 1600);
    assert!(std::mem::offset_of!(XThumbCache, cap) == 1604);
    assert!(std::mem::offset_of!(XThumbCache, ht_slots) == 1608);
    assert!(std::mem::offset_of!(XThumbCache, ht_cap) == 1616);
    assert!(std::mem::offset_of!(XThumbCache, dirty_writes) == 1620);
    assert!(std::mem::offset_of!(XThumbCache, idx_dirty) == 1624);
    assert!(std::mem::offset_of!(XThumbCache, max_bytes) == 1632);
    assert!(std::mem::offset_of!(XThumbCache, max_entries) == 1640);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _RTL_SRWLOCK {
    pub Ptr: *mut c_void,
}
const _: () = {
    assert!(size_of::<_RTL_SRWLOCK>() == 8);
    assert!(align_of::<_RTL_SRWLOCK>() == 8);
    assert!(std::mem::offset_of!(_RTL_SRWLOCK, Ptr) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XThumbIdxRec {
    pub hash1: u64,
    pub hash2: u64,
    pub file_size: i64,
    pub mtime: u64,
    pub data_offset: u64,
    pub data_size: u32,
    pub orig_w: i32,
    pub orig_h: i32,
    pub last_used: u32,
    pub flags: u16,
    pub max_px: u16,
}
const _: () = {
    assert!(size_of::<XThumbIdxRec>() == 64);
    assert!(align_of::<XThumbIdxRec>() == 8);
    assert!(std::mem::offset_of!(XThumbIdxRec, hash1) == 0);
    assert!(std::mem::offset_of!(XThumbIdxRec, hash2) == 8);
    assert!(std::mem::offset_of!(XThumbIdxRec, file_size) == 16);
    assert!(std::mem::offset_of!(XThumbIdxRec, mtime) == 24);
    assert!(std::mem::offset_of!(XThumbIdxRec, data_offset) == 32);
    assert!(std::mem::offset_of!(XThumbIdxRec, data_size) == 40);
    assert!(std::mem::offset_of!(XThumbIdxRec, orig_w) == 44);
    assert!(std::mem::offset_of!(XThumbIdxRec, orig_h) == 48);
    assert!(std::mem::offset_of!(XThumbIdxRec, last_used) == 52);
    assert!(std::mem::offset_of!(XThumbIdxRec, flags) == 56);
    assert!(std::mem::offset_of!(XThumbIdxRec, max_px) == 58);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout9306 {
    pub inner0: Layout9307,
    pub Pointer: *mut c_void,
}
const _: () = {
    assert!(size_of::<Layout9306>() == 8);
    assert!(align_of::<Layout9306>() == 8);
    assert!(std::mem::offset_of!(Layout9306, inner0) == 0);
    assert!(std::mem::offset_of!(Layout9306, Pointer) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XThumbIdxHeader {
    pub magic: u32,
    pub version: u32,
    pub count: u32,
    pub reserved: u32,
}
const _: () = {
    assert!(size_of::<XThumbIdxHeader>() == 16);
    assert!(align_of::<XThumbIdxHeader>() == 4);
    assert!(std::mem::offset_of!(XThumbIdxHeader, magic) == 0);
    assert!(std::mem::offset_of!(XThumbIdxHeader, version) == 4);
    assert!(std::mem::offset_of!(XThumbIdxHeader, count) == 8);
    assert!(std::mem::offset_of!(XThumbIdxHeader, reserved) == 12);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union _LARGE_INTEGER {
    pub inner0: Layout616,
    pub u: Layout620,
    pub QuadPart: i64,
}
const _: () = {
    assert!(size_of::<_LARGE_INTEGER>() == 8);
    assert!(align_of::<_LARGE_INTEGER>() == 8);
    assert!(std::mem::offset_of!(_LARGE_INTEGER, inner0) == 0);
    assert!(std::mem::offset_of!(_LARGE_INTEGER, u) == 0);
    assert!(std::mem::offset_of!(_LARGE_INTEGER, QuadPart) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _WIN32_FIND_DATAW {
    pub dwFileAttributes: u32,
    pub ftCreationTime: _FILETIME,
    pub ftLastAccessTime: _FILETIME,
    pub ftLastWriteTime: _FILETIME,
    pub nFileSizeHigh: u32,
    pub nFileSizeLow: u32,
    pub dwReserved0: u32,
    pub dwReserved1: u32,
    pub cFileName: [u16; 260],
    pub cAlternateFileName: [u16; 14],
}
const _: () = {
    assert!(size_of::<_WIN32_FIND_DATAW>() == 592);
    assert!(align_of::<_WIN32_FIND_DATAW>() == 4);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, dwFileAttributes) == 0);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, ftCreationTime) == 4);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, ftLastAccessTime) == 12);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, ftLastWriteTime) == 20);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, nFileSizeHigh) == 28);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, nFileSizeLow) == 32);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, dwReserved0) == 36);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, dwReserved1) == 40);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, cFileName) == 44);
    assert!(std::mem::offset_of!(_WIN32_FIND_DATAW, cAlternateFileName) == 564);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XTheme {
    pub win_bg: u32,
    pub surface_bg: u32,
    pub panel_bg: u32,
    pub canvas_bg: u32,
    pub toolbar_bg: u32,
    pub border: u32,
    pub text_primary: u32,
    pub text_secondary: u32,
    pub accent: u32,
    pub selection_bg: u32,
    pub hover_bg: u32,
    pub input_bg: u32,
    pub tag_badge: u32,
    pub danger: u32,
    pub br_win_bg: *mut HBRUSH__,
    pub br_surface_bg: *mut HBRUSH__,
    pub br_panel_bg: *mut HBRUSH__,
    pub br_toolbar_bg: *mut HBRUSH__,
    pub br_input_bg: *mut HBRUSH__,
    pub br_selection_bg: *mut HBRUSH__,
    pub br_border: *mut HBRUSH__,
    pub font_ui: *mut HFONT__,
    pub font_bold: *mut HFONT__,
    pub font_small: *mut HFONT__,
}
const _: () = {
    assert!(size_of::<XTheme>() == 136);
    assert!(align_of::<XTheme>() == 8);
    assert!(std::mem::offset_of!(XTheme, win_bg) == 0);
    assert!(std::mem::offset_of!(XTheme, surface_bg) == 4);
    assert!(std::mem::offset_of!(XTheme, panel_bg) == 8);
    assert!(std::mem::offset_of!(XTheme, canvas_bg) == 12);
    assert!(std::mem::offset_of!(XTheme, toolbar_bg) == 16);
    assert!(std::mem::offset_of!(XTheme, border) == 20);
    assert!(std::mem::offset_of!(XTheme, text_primary) == 24);
    assert!(std::mem::offset_of!(XTheme, text_secondary) == 28);
    assert!(std::mem::offset_of!(XTheme, accent) == 32);
    assert!(std::mem::offset_of!(XTheme, selection_bg) == 36);
    assert!(std::mem::offset_of!(XTheme, hover_bg) == 40);
    assert!(std::mem::offset_of!(XTheme, input_bg) == 44);
    assert!(std::mem::offset_of!(XTheme, tag_badge) == 48);
    assert!(std::mem::offset_of!(XTheme, danger) == 52);
    assert!(std::mem::offset_of!(XTheme, br_win_bg) == 56);
    assert!(std::mem::offset_of!(XTheme, br_surface_bg) == 64);
    assert!(std::mem::offset_of!(XTheme, br_panel_bg) == 72);
    assert!(std::mem::offset_of!(XTheme, br_toolbar_bg) == 80);
    assert!(std::mem::offset_of!(XTheme, br_input_bg) == 88);
    assert!(std::mem::offset_of!(XTheme, br_selection_bg) == 96);
    assert!(std::mem::offset_of!(XTheme, br_border) == 104);
    assert!(std::mem::offset_of!(XTheme, font_ui) == 112);
    assert!(std::mem::offset_of!(XTheme, font_bold) == 120);
    assert!(std::mem::offset_of!(XTheme, font_small) == 128);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HBRUSH__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HBRUSH__>() == 4);
    assert!(align_of::<HBRUSH__>() == 4);
    assert!(std::mem::offset_of!(HBRUSH__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HFONT__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HFONT__>() == 4);
    assert!(align_of::<HFONT__>() == 4);
    assert!(std::mem::offset_of!(HFONT__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagRECT {
    pub left: i32,
    pub top: i32,
    pub right: i32,
    pub bottom: i32,
}
const _: () = {
    assert!(size_of::<tagRECT>() == 16);
    assert!(align_of::<tagRECT>() == 4);
    assert!(std::mem::offset_of!(tagRECT, left) == 0);
    assert!(std::mem::offset_of!(tagRECT, top) == 4);
    assert!(std::mem::offset_of!(tagRECT, right) == 8);
    assert!(std::mem::offset_of!(tagRECT, bottom) == 12);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagMENUBARINFO {
    pub cbSize: u32,
    pub rcBar: tagRECT,
    pub hMenu: *mut c_void,
    pub hwndMenu: *mut c_void,
    pub focus: u32,
}
const _: () = assert!(size_of::<tagMENUBARINFO>() == 48);
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HDC__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HDC__>() == 4);
    assert!(align_of::<HDC__>() == 4);
    assert!(std::mem::offset_of!(HDC__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UAHMENU {
    pub hmenu: *mut HMENU__,
    pub hdc: *mut HDC__,
    pub dwFlags: u32,
}
const _: () = {
    assert!(size_of::<UAHMENU>() == 24);
    assert!(align_of::<UAHMENU>() == 8);
    assert!(std::mem::offset_of!(UAHMENU, hmenu) == 0);
    assert!(std::mem::offset_of!(UAHMENU, hdc) == 8);
    assert!(std::mem::offset_of!(UAHMENU, dwFlags) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UAHDRAWMENUITEM {
    pub dis: tagDRAWITEMSTRUCT,
    pub um: UAHMENU,
    pub umi: UAHMENUITEM,
}
const _: () = {
    assert!(size_of::<UAHDRAWMENUITEM>() == 144);
    assert!(align_of::<UAHDRAWMENUITEM>() == 8);
    assert!(std::mem::offset_of!(UAHDRAWMENUITEM, dis) == 0);
    assert!(std::mem::offset_of!(UAHDRAWMENUITEM, um) == 64);
    assert!(std::mem::offset_of!(UAHDRAWMENUITEM, umi) == 88);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagMENUITEMINFOW {
    pub cbSize: u32,
    pub fMask: u32,
    pub fType: u32,
    pub fState: u32,
    pub wID: u32,
    pub hSubMenu: *mut HMENU__,
    pub hbmpChecked: *mut HBITMAP__,
    pub hbmpUnchecked: *mut HBITMAP__,
    pub dwItemData: u64,
    pub dwTypeData: *mut u16,
    pub cch: u32,
    pub hbmpItem: *mut HBITMAP__,
}
const _: () = {
    assert!(size_of::<tagMENUITEMINFOW>() == 80);
    assert!(align_of::<tagMENUITEMINFOW>() == 8);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, cbSize) == 0);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, fMask) == 4);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, fType) == 8);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, fState) == 12);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, wID) == 16);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, hSubMenu) == 24);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, hbmpChecked) == 32);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, hbmpUnchecked) == 40);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, dwItemData) == 48);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, dwTypeData) == 56);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, cch) == 64);
    assert!(std::mem::offset_of!(tagMENUITEMINFOW, hbmpItem) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HMENU__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HMENU__>() == 4);
    assert!(align_of::<HMENU__>() == 4);
    assert!(std::mem::offset_of!(HMENU__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UAHMENUITEM {
    pub iPosition: i32,
    pub umim: UAHMENUITEMMETRICS,
    pub umpm: UAHMENUPOPUPMETRICS,
}
const _: () = {
    assert!(size_of::<UAHMENUITEM>() == 52);
    assert!(align_of::<UAHMENUITEM>() == 4);
    assert!(std::mem::offset_of!(UAHMENUITEM, iPosition) == 0);
    assert!(std::mem::offset_of!(UAHMENUITEM, umim) == 4);
    assert!(std::mem::offset_of!(UAHMENUITEM, umpm) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagDRAWITEMSTRUCT {
    pub CtlType: u32,
    pub CtlID: u32,
    pub itemID: u32,
    pub itemAction: u32,
    pub itemState: u32,
    pub hwndItem: *mut HWND__,
    pub hDC: *mut HDC__,
    pub rcItem: tagRECT,
    pub itemData: u64,
}
const _: () = {
    assert!(size_of::<tagDRAWITEMSTRUCT>() == 64);
    assert!(align_of::<tagDRAWITEMSTRUCT>() == 8);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, CtlType) == 0);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, CtlID) == 4);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, itemID) == 8);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, itemAction) == 12);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, itemState) == 16);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, hwndItem) == 24);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, hDC) == 32);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, rcItem) == 40);
    assert!(std::mem::offset_of!(tagDRAWITEMSTRUCT, itemData) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HPEN__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HPEN__>() == 4);
    assert!(align_of::<HPEN__>() == 4);
    assert!(std::mem::offset_of!(HPEN__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone, Default)]
pub struct tagPOINT {
    pub x: i32,
    pub y: i32,
}
const _: () = {
    assert!(size_of::<tagPOINT>() == 8);
    assert!(align_of::<tagPOINT>() == 4);
    assert!(std::mem::offset_of!(tagPOINT, x) == 0);
    assert!(std::mem::offset_of!(tagPOINT, y) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct PsdHeader {
    pub version: u16,
    pub channels: u16,
    pub width: i32,
    pub height: i32,
    pub depth: u16,
    pub color_mode: u16,
}
const _: () = {
    assert!(size_of::<PsdHeader>() == 16);
    assert!(align_of::<PsdHeader>() == 4);
    assert!(std::mem::offset_of!(PsdHeader, version) == 0);
    assert!(std::mem::offset_of!(PsdHeader, channels) == 2);
    assert!(std::mem::offset_of!(PsdHeader, width) == 4);
    assert!(std::mem::offset_of!(PsdHeader, height) == 8);
    assert!(std::mem::offset_of!(PsdHeader, depth) == 12);
    assert!(std::mem::offset_of!(PsdHeader, color_mode) == 14);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct PsdResources {
    pub has_version_info: bool,
    pub has_real_merged_data: bool,
    pub transparent_index: i32,
    pub thumb_jpeg_off: i64,
    pub thumb_jpeg_len: u64,
    pub thumb_w: i32,
    pub thumb_h: i32,
    pub thumb_bgr_swap: bool,
}
const _: () = {
    assert!(size_of::<PsdResources>() == 40);
    assert!(align_of::<PsdResources>() == 8);
    assert!(std::mem::offset_of!(PsdResources, has_version_info) == 0);
    assert!(std::mem::offset_of!(PsdResources, has_real_merged_data) == 1);
    assert!(std::mem::offset_of!(PsdResources, transparent_index) == 4);
    assert!(std::mem::offset_of!(PsdResources, thumb_jpeg_off) == 8);
    assert!(std::mem::offset_of!(PsdResources, thumb_jpeg_len) == 16);
    assert!(std::mem::offset_of!(PsdResources, thumb_w) == 24);
    assert!(std::mem::offset_of!(PsdResources, thumb_h) == 28);
    assert!(std::mem::offset_of!(PsdResources, thumb_bgr_swap) == 32);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct PsdLayerRec {
    pub top: i32,
    pub left: i32,
    pub bottom: i32,
    pub right: i32,
    pub num_chans: u16,
    pub chans: *mut PsdLayerChan,
    pub opacity: u8,
    pub flags: u8,
    pub divider_type: i32,
    pub visible: bool,
}
const _: () = {
    assert!(size_of::<PsdLayerRec>() == 48);
    assert!(align_of::<PsdLayerRec>() == 8);
    assert!(std::mem::offset_of!(PsdLayerRec, top) == 0);
    assert!(std::mem::offset_of!(PsdLayerRec, left) == 4);
    assert!(std::mem::offset_of!(PsdLayerRec, bottom) == 8);
    assert!(std::mem::offset_of!(PsdLayerRec, right) == 12);
    assert!(std::mem::offset_of!(PsdLayerRec, num_chans) == 16);
    assert!(std::mem::offset_of!(PsdLayerRec, chans) == 24);
    assert!(std::mem::offset_of!(PsdLayerRec, opacity) == 32);
    assert!(std::mem::offset_of!(PsdLayerRec, flags) == 33);
    assert!(std::mem::offset_of!(PsdLayerRec, divider_type) == 36);
    assert!(std::mem::offset_of!(PsdLayerRec, visible) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct PsdLayerChan {
    pub id: i16,
    pub data_len: u64,
}
const _: () = {
    assert!(size_of::<PsdLayerChan>() == 16);
    assert!(align_of::<PsdLayerChan>() == 8);
    assert!(std::mem::offset_of!(PsdLayerChan, id) == 0);
    assert!(std::mem::offset_of!(PsdLayerChan, data_len) == 8);
};
pub use super::image::XImage;
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICImagingFactory {
    pub lpVtbl: *mut IWICImagingFactoryVtbl,
}
const _: () = {
    assert!(size_of::<IWICImagingFactory>() == 8);
    assert!(align_of::<IWICImagingFactory>() == 8);
    assert!(std::mem::offset_of!(IWICImagingFactory, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapDecoder {
    pub lpVtbl: *mut IWICBitmapDecoderVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapDecoder>() == 8);
    assert!(align_of::<IWICBitmapDecoder>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapDecoder, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICImagingFactoryVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub CreateDecoderFromFilename: *mut c_void,
    pub CreateDecoderFromStream: *mut c_void,
    pub CreateDecoderFromFileHandle: *mut c_void,
    pub CreateComponentInfo: *mut c_void,
    pub CreateDecoder: *mut c_void,
    pub CreateEncoder: *mut c_void,
    pub CreatePalette: *mut c_void,
    pub CreateFormatConverter: *mut c_void,
    pub CreateBitmapScaler: *mut c_void,
    pub CreateBitmapClipper: *mut c_void,
    pub CreateBitmapFlipRotator: *mut c_void,
    pub CreateStream: *mut c_void,
    pub CreateColorContext: *mut c_void,
    pub CreateColorTransformer: *mut c_void,
    pub CreateBitmap: *mut c_void,
    pub CreateBitmapFromSource: *mut c_void,
    pub CreateBitmapFromSourceRect: *mut c_void,
    pub CreateBitmapFromMemory: *mut c_void,
    pub CreateBitmapFromHBITMAP: *mut c_void,
    pub CreateBitmapFromHICON: *mut c_void,
    pub CreateComponentEnumerator: *mut c_void,
    pub CreateFastMetadataEncoderFromDecoder: *mut c_void,
    pub CreateFastMetadataEncoderFromFrameDecode: *mut c_void,
    pub CreateQueryWriter: *mut c_void,
    pub CreateQueryWriterFromReader: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICImagingFactoryVtbl>() == 224);
    assert!(align_of::<IWICImagingFactoryVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateDecoderFromFilename) == 24);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateDecoderFromStream) == 32);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateDecoderFromFileHandle) == 40);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateComponentInfo) == 48);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateDecoder) == 56);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateEncoder) == 64);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreatePalette) == 72);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateFormatConverter) == 80);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapScaler) == 88);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapClipper) == 96);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFlipRotator) == 104);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateStream) == 112);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateColorContext) == 120);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateColorTransformer) == 128);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmap) == 136);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFromSource) == 144);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFromSourceRect) == 152);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFromMemory) == 160);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFromHBITMAP) == 168);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateBitmapFromHICON) == 176);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateComponentEnumerator) == 184);
    assert!(
        std::mem::offset_of!(IWICImagingFactoryVtbl, CreateFastMetadataEncoderFromDecoder) == 192
    );
    assert!(
        std::mem::offset_of!(
            IWICImagingFactoryVtbl,
            CreateFastMetadataEncoderFromFrameDecode
        ) == 200
    );
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateQueryWriter) == 208);
    assert!(std::mem::offset_of!(IWICImagingFactoryVtbl, CreateQueryWriterFromReader) == 216);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapDecoderVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub QueryCapability: *mut c_void,
    pub Initialize: *mut c_void,
    pub GetContainerFormat: *mut c_void,
    pub GetDecoderInfo: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub GetMetadataQueryReader: *mut c_void,
    pub GetPreview: *mut c_void,
    pub GetColorContexts: *mut c_void,
    pub GetThumbnail: *mut c_void,
    pub GetFrameCount: *mut c_void,
    pub GetFrame: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapDecoderVtbl>() == 112);
    assert!(align_of::<IWICBitmapDecoderVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, QueryCapability) == 24);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, Initialize) == 32);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetContainerFormat) == 40);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetDecoderInfo) == 48);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, CopyPalette) == 56);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetMetadataQueryReader) == 64);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetPreview) == 72);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetColorContexts) == 80);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetThumbnail) == 88);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetFrameCount) == 96);
    assert!(std::mem::offset_of!(IWICBitmapDecoderVtbl, GetFrame) == 104);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapFrameDecode {
    pub lpVtbl: *mut IWICBitmapFrameDecodeVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapFrameDecode>() == 8);
    assert!(align_of::<IWICBitmapFrameDecode>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecode, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapFrameDecodeVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetPixelFormat: *mut c_void,
    pub GetResolution: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub CopyPixels: *mut c_void,
    pub GetMetadataQueryReader: *mut c_void,
    pub GetColorContexts: *mut c_void,
    pub GetThumbnail: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapFrameDecodeVtbl>() == 88);
    assert!(align_of::<IWICBitmapFrameDecodeVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetSize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetPixelFormat) == 32);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetResolution) == 40);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, CopyPalette) == 48);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, CopyPixels) == 56);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetMetadataQueryReader) == 64);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetColorContexts) == 72);
    assert!(std::mem::offset_of!(IWICBitmapFrameDecodeVtbl, GetThumbnail) == 80);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICFormatConverter {
    pub lpVtbl: *mut IWICFormatConverterVtbl,
}
const _: () = {
    assert!(size_of::<IWICFormatConverter>() == 8);
    assert!(align_of::<IWICFormatConverter>() == 8);
    assert!(std::mem::offset_of!(IWICFormatConverter, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapSource {
    pub lpVtbl: *mut IWICBitmapSourceVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapSource>() == 8);
    assert!(align_of::<IWICBitmapSource>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapSource, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICPalette {
    pub lpVtbl: *mut IWICPaletteVtbl,
}
const _: () = {
    assert!(size_of::<IWICPalette>() == 8);
    assert!(align_of::<IWICPalette>() == 8);
    assert!(std::mem::offset_of!(IWICPalette, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICFormatConverterVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetPixelFormat: *mut c_void,
    pub GetResolution: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub CopyPixels: *mut c_void,
    pub Initialize: *mut c_void,
    pub CanConvert: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICFormatConverterVtbl>() == 80);
    assert!(align_of::<IWICFormatConverterVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, GetSize) == 24);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, GetPixelFormat) == 32);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, GetResolution) == 40);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, CopyPalette) == 48);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, CopyPixels) == 56);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, Initialize) == 64);
    assert!(std::mem::offset_of!(IWICFormatConverterVtbl, CanConvert) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct WICRect {
    pub X: i32,
    pub Y: i32,
    pub Width: i32,
    pub Height: i32,
}
const _: () = {
    assert!(size_of::<WICRect>() == 16);
    assert!(align_of::<WICRect>() == 4);
    assert!(std::mem::offset_of!(WICRect, X) == 0);
    assert!(std::mem::offset_of!(WICRect, Y) == 4);
    assert!(std::mem::offset_of!(WICRect, Width) == 8);
    assert!(std::mem::offset_of!(WICRect, Height) == 12);
};
#[repr(C)]
#[derive(Copy, Clone, Default)]
pub struct JpegHeaderInfo {
    pub orig_w: i32,
    pub orig_h: i32,
    pub orient: i32,
    pub thumb_orient: i32,
    pub thumb_off: u64,
    pub thumb_len: u64,
    pub has_sof: bool,
}
const _: () = {
    assert!(size_of::<JpegHeaderInfo>() == 40);
    assert!(align_of::<JpegHeaderInfo>() == 8);
    assert!(std::mem::offset_of!(JpegHeaderInfo, orig_w) == 0);
    assert!(std::mem::offset_of!(JpegHeaderInfo, orig_h) == 4);
    assert!(std::mem::offset_of!(JpegHeaderInfo, orient) == 8);
    assert!(std::mem::offset_of!(JpegHeaderInfo, thumb_orient) == 12);
    assert!(std::mem::offset_of!(JpegHeaderInfo, thumb_off) == 16);
    assert!(std::mem::offset_of!(JpegHeaderInfo, thumb_len) == 24);
    assert!(std::mem::offset_of!(JpegHeaderInfo, has_sof) == 32);
};
pub struct XAnimFrame {
    pub image: std::sync::Arc<XImage>,
    pub delay_ms: i32,
}
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICMetadataQueryReader {
    pub lpVtbl: *mut IWICMetadataQueryReaderVtbl,
}
const _: () = {
    assert!(size_of::<IWICMetadataQueryReader>() == 8);
    assert!(align_of::<IWICMetadataQueryReader>() == 8);
    assert!(std::mem::offset_of!(IWICMetadataQueryReader, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagPROPVARIANT {
    pub inner0: Layout52612,
}
const _: () = {
    assert!(size_of::<tagPROPVARIANT>() == 24);
    assert!(align_of::<tagPROPVARIANT>() == 8);
    assert!(std::mem::offset_of!(tagPROPVARIANT, inner0) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICMetadataQueryReaderVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetContainerFormat: *mut c_void,
    pub GetLocation: *mut c_void,
    pub GetMetadataByName: *mut c_void,
    pub GetEnumerator: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICMetadataQueryReaderVtbl>() == 56);
    assert!(align_of::<IWICMetadataQueryReaderVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, GetContainerFormat) == 24);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, GetLocation) == 32);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, GetMetadataByName) == 40);
    assert!(std::mem::offset_of!(IWICMetadataQueryReaderVtbl, GetEnumerator) == 48);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout52612 {
    pub inner0: Layout52613,
    pub decVal: tagDEC,
}
const _: () = {
    assert!(size_of::<Layout52612>() == 24);
    assert!(align_of::<Layout52612>() == 8);
    assert!(std::mem::offset_of!(Layout52612, inner0) == 0);
    assert!(std::mem::offset_of!(Layout52612, decVal) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout52613 {
    pub vt: u16,
    pub wReserved1: u16,
    pub wReserved2: u16,
    pub wReserved3: u16,
    pub inner4: Layout52619,
}
const _: () = {
    assert!(size_of::<Layout52613>() == 24);
    assert!(align_of::<Layout52613>() == 8);
    assert!(std::mem::offset_of!(Layout52613, vt) == 0);
    assert!(std::mem::offset_of!(Layout52613, wReserved1) == 2);
    assert!(std::mem::offset_of!(Layout52613, wReserved2) == 4);
    assert!(std::mem::offset_of!(Layout52613, wReserved3) == 6);
    assert!(std::mem::offset_of!(Layout52613, inner4) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IStream {
    pub lpVtbl: *mut IStreamVtbl,
}
const _: () = {
    assert!(size_of::<IStream>() == 8);
    assert!(align_of::<IStream>() == 8);
    assert!(std::mem::offset_of!(IStream, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapEncoder {
    pub lpVtbl: *mut IWICBitmapEncoderVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapEncoder>() == 8);
    assert!(align_of::<IWICBitmapEncoder>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapEncoder, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapFrameEncode {
    pub lpVtbl: *mut IWICBitmapFrameEncodeVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapFrameEncode>() == 8);
    assert!(align_of::<IWICBitmapFrameEncode>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncode, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmap {
    pub lpVtbl: *mut IWICBitmapVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmap>() == 8);
    assert!(align_of::<IWICBitmap>() == 8);
    assert!(std::mem::offset_of!(IWICBitmap, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IPropertyBag2 {
    pub lpVtbl: *mut IPropertyBag2Vtbl,
}
const _: () = {
    assert!(size_of::<IPropertyBag2>() == 8);
    assert!(align_of::<IPropertyBag2>() == 8);
    assert!(std::mem::offset_of!(IPropertyBag2, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapEncoderVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub Initialize: *mut c_void,
    pub GetContainerFormat: *mut c_void,
    pub GetEncoderInfo: *mut c_void,
    pub SetColorContexts: *mut c_void,
    pub SetPalette: *mut c_void,
    pub SetThumbnail: *mut c_void,
    pub SetPreview: *mut c_void,
    pub CreateNewFrame: *mut c_void,
    pub Commit: *mut c_void,
    pub GetMetadataQueryWriter: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapEncoderVtbl>() == 104);
    assert!(align_of::<IWICBitmapEncoderVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, Initialize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, GetContainerFormat) == 32);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, GetEncoderInfo) == 40);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, SetColorContexts) == 48);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, SetPalette) == 56);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, SetThumbnail) == 64);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, SetPreview) == 72);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, CreateNewFrame) == 80);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, Commit) == 88);
    assert!(std::mem::offset_of!(IWICBitmapEncoderVtbl, GetMetadataQueryWriter) == 96);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagPROPBAG2 {
    pub dwType: u32,
    pub vt: u16,
    pub cfType: u16,
    pub dwHint: u32,
    pub pstrName: *mut u16,
    pub clsid: _GUID,
}
const _: () = {
    assert!(size_of::<tagPROPBAG2>() == 40);
    assert!(align_of::<tagPROPBAG2>() == 8);
    assert!(std::mem::offset_of!(tagPROPBAG2, dwType) == 0);
    assert!(std::mem::offset_of!(tagPROPBAG2, vt) == 4);
    assert!(std::mem::offset_of!(tagPROPBAG2, cfType) == 6);
    assert!(std::mem::offset_of!(tagPROPBAG2, dwHint) == 8);
    assert!(std::mem::offset_of!(tagPROPBAG2, pstrName) == 16);
    assert!(std::mem::offset_of!(tagPROPBAG2, clsid) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagVARIANT {
    pub inner0: Layout50199,
}
const _: () = {
    assert!(size_of::<tagVARIANT>() == 24);
    assert!(align_of::<tagVARIANT>() == 8);
    assert!(std::mem::offset_of!(tagVARIANT, inner0) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout50199 {
    pub inner0: Layout50201,
    pub decVal: tagDEC,
}
const _: () = {
    assert!(size_of::<Layout50199>() == 24);
    assert!(align_of::<Layout50199>() == 8);
    assert!(std::mem::offset_of!(Layout50199, inner0) == 0);
    assert!(std::mem::offset_of!(Layout50199, decVal) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout50201 {
    pub vt: u16,
    pub wReserved1: u16,
    pub wReserved2: u16,
    pub wReserved3: u16,
    pub inner4: Layout50207,
}
const _: () = {
    assert!(size_of::<Layout50201>() == 24);
    assert!(align_of::<Layout50201>() == 8);
    assert!(std::mem::offset_of!(Layout50201, vt) == 0);
    assert!(std::mem::offset_of!(Layout50201, wReserved1) == 2);
    assert!(std::mem::offset_of!(Layout50201, wReserved2) == 4);
    assert!(std::mem::offset_of!(Layout50201, wReserved3) == 6);
    assert!(std::mem::offset_of!(Layout50201, inner4) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IPropertyBag2Vtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub Read: *mut c_void,
    pub Write: *mut c_void,
    pub CountProperties: *mut c_void,
    pub GetPropertyInfo: *mut c_void,
    pub LoadObject: *mut c_void,
}
const _: () = {
    assert!(size_of::<IPropertyBag2Vtbl>() == 64);
    assert!(align_of::<IPropertyBag2Vtbl>() == 8);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, Release) == 16);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, Read) == 24);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, Write) == 32);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, CountProperties) == 40);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, GetPropertyInfo) == 48);
    assert!(std::mem::offset_of!(IPropertyBag2Vtbl, LoadObject) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapFrameEncodeVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub Initialize: *mut c_void,
    pub SetSize: *mut c_void,
    pub SetResolution: *mut c_void,
    pub SetPixelFormat: *mut c_void,
    pub SetColorContexts: *mut c_void,
    pub SetPalette: *mut c_void,
    pub SetThumbnail: *mut c_void,
    pub WritePixels: *mut c_void,
    pub WriteSource: *mut c_void,
    pub Commit: *mut c_void,
    pub GetMetadataQueryWriter: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapFrameEncodeVtbl>() == 112);
    assert!(align_of::<IWICBitmapFrameEncodeVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, Initialize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetSize) == 32);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetResolution) == 40);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetPixelFormat) == 48);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetColorContexts) == 56);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetPalette) == 64);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, SetThumbnail) == 72);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, WritePixels) == 80);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, WriteSource) == 88);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, Commit) == 96);
    assert!(std::mem::offset_of!(IWICBitmapFrameEncodeVtbl, GetMetadataQueryWriter) == 104);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagSTATSTG {
    pub pwcsName: *mut u16,
    pub type_: u32,
    pub cbSize: _ULARGE_INTEGER,
    pub mtime: _FILETIME,
    pub ctime: _FILETIME,
    pub atime: _FILETIME,
    pub grfMode: u32,
    pub grfLocksSupported: u32,
    pub clsid: _GUID,
    pub grfStateBits: u32,
    pub reserved: u32,
}
const _: () = {
    assert!(size_of::<tagSTATSTG>() == 80);
    assert!(align_of::<tagSTATSTG>() == 8);
    assert!(std::mem::offset_of!(tagSTATSTG, pwcsName) == 0);
    assert!(std::mem::offset_of!(tagSTATSTG, type_) == 8);
    assert!(std::mem::offset_of!(tagSTATSTG, cbSize) == 16);
    assert!(std::mem::offset_of!(tagSTATSTG, mtime) == 24);
    assert!(std::mem::offset_of!(tagSTATSTG, ctime) == 32);
    assert!(std::mem::offset_of!(tagSTATSTG, atime) == 40);
    assert!(std::mem::offset_of!(tagSTATSTG, grfMode) == 48);
    assert!(std::mem::offset_of!(tagSTATSTG, grfLocksSupported) == 52);
    assert!(std::mem::offset_of!(tagSTATSTG, clsid) == 56);
    assert!(std::mem::offset_of!(tagSTATSTG, grfStateBits) == 72);
    assert!(std::mem::offset_of!(tagSTATSTG, reserved) == 76);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IStreamVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub Read: *mut c_void,
    pub Write: *mut c_void,
    pub Seek: *mut c_void,
    pub SetSize: *mut c_void,
    pub CopyTo: *mut c_void,
    pub Commit: *mut c_void,
    pub Revert: *mut c_void,
    pub LockRegion: *mut c_void,
    pub UnlockRegion: *mut c_void,
    pub Stat: *mut c_void,
    pub Clone: *mut c_void,
}
const _: () = {
    assert!(size_of::<IStreamVtbl>() == 112);
    assert!(align_of::<IStreamVtbl>() == 8);
    assert!(std::mem::offset_of!(IStreamVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IStreamVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IStreamVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IStreamVtbl, Read) == 24);
    assert!(std::mem::offset_of!(IStreamVtbl, Write) == 32);
    assert!(std::mem::offset_of!(IStreamVtbl, Seek) == 40);
    assert!(std::mem::offset_of!(IStreamVtbl, SetSize) == 48);
    assert!(std::mem::offset_of!(IStreamVtbl, CopyTo) == 56);
    assert!(std::mem::offset_of!(IStreamVtbl, Commit) == 64);
    assert!(std::mem::offset_of!(IStreamVtbl, Revert) == 72);
    assert!(std::mem::offset_of!(IStreamVtbl, LockRegion) == 80);
    assert!(std::mem::offset_of!(IStreamVtbl, UnlockRegion) == 88);
    assert!(std::mem::offset_of!(IStreamVtbl, Stat) == 96);
    assert!(std::mem::offset_of!(IStreamVtbl, Clone) == 104);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union _ULARGE_INTEGER {
    pub inner0: Layout628,
    pub u: Layout632,
    pub QuadPart: u64,
}
const _: () = {
    assert!(size_of::<_ULARGE_INTEGER>() == 8);
    assert!(align_of::<_ULARGE_INTEGER>() == 8);
    assert!(std::mem::offset_of!(_ULARGE_INTEGER, inner0) == 0);
    assert!(std::mem::offset_of!(_ULARGE_INTEGER, u) == 0);
    assert!(std::mem::offset_of!(_ULARGE_INTEGER, QuadPart) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapSourceVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetPixelFormat: *mut c_void,
    pub GetResolution: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub CopyPixels: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapSourceVtbl>() == 64);
    assert!(align_of::<IWICBitmapSourceVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, GetSize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, GetPixelFormat) == 32);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, GetResolution) == 40);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, CopyPalette) == 48);
    assert!(std::mem::offset_of!(IWICBitmapSourceVtbl, CopyPixels) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetPixelFormat: *mut c_void,
    pub GetResolution: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub CopyPixels: *mut c_void,
    pub Lock: *mut c_void,
    pub SetPalette: *mut c_void,
    pub SetResolution: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapVtbl>() == 88);
    assert!(align_of::<IWICBitmapVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, GetSize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, GetPixelFormat) == 32);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, GetResolution) == 40);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, CopyPalette) == 48);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, CopyPixels) == 56);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, Lock) == 64);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, SetPalette) == 72);
    assert!(std::mem::offset_of!(IWICBitmapVtbl, SetResolution) == 80);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapScaler {
    pub lpVtbl: *mut IWICBitmapScalerVtbl,
}
const _: () = {
    assert!(size_of::<IWICBitmapScaler>() == 8);
    assert!(align_of::<IWICBitmapScaler>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapScaler, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICBitmapScalerVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetPixelFormat: *mut c_void,
    pub GetResolution: *mut c_void,
    pub CopyPalette: *mut c_void,
    pub CopyPixels: *mut c_void,
    pub Initialize: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICBitmapScalerVtbl>() == 72);
    assert!(align_of::<IWICBitmapScalerVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, GetSize) == 24);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, GetPixelFormat) == 32);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, GetResolution) == 40);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, CopyPalette) == 48);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, CopyPixels) == 56);
    assert!(std::mem::offset_of!(IWICBitmapScalerVtbl, Initialize) == 64);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICStream {
    pub lpVtbl: *mut IWICStreamVtbl,
}
const _: () = {
    assert!(size_of::<IWICStream>() == 8);
    assert!(align_of::<IWICStream>() == 8);
    assert!(std::mem::offset_of!(IWICStream, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICStreamVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub Read: *mut c_void,
    pub Write: *mut c_void,
    pub Seek: *mut c_void,
    pub SetSize: *mut c_void,
    pub CopyTo: *mut c_void,
    pub Commit: *mut c_void,
    pub Revert: *mut c_void,
    pub LockRegion: *mut c_void,
    pub UnlockRegion: *mut c_void,
    pub Stat: *mut c_void,
    pub Clone: *mut c_void,
    pub InitializeFromIStream: *mut c_void,
    pub InitializeFromFilename: *mut c_void,
    pub InitializeFromMemory: *mut c_void,
    pub InitializeFromIStreamRegion: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICStreamVtbl>() == 144);
    assert!(align_of::<IWICStreamVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICStreamVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICStreamVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Read) == 24);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Write) == 32);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Seek) == 40);
    assert!(std::mem::offset_of!(IWICStreamVtbl, SetSize) == 48);
    assert!(std::mem::offset_of!(IWICStreamVtbl, CopyTo) == 56);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Commit) == 64);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Revert) == 72);
    assert!(std::mem::offset_of!(IWICStreamVtbl, LockRegion) == 80);
    assert!(std::mem::offset_of!(IWICStreamVtbl, UnlockRegion) == 88);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Stat) == 96);
    assert!(std::mem::offset_of!(IWICStreamVtbl, Clone) == 104);
    assert!(std::mem::offset_of!(IWICStreamVtbl, InitializeFromIStream) == 112);
    assert!(std::mem::offset_of!(IWICStreamVtbl, InitializeFromFilename) == 120);
    assert!(std::mem::offset_of!(IWICStreamVtbl, InitializeFromMemory) == 128);
    assert!(std::mem::offset_of!(IWICStreamVtbl, InitializeFromIStreamRegion) == 136);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _WIN32_FILE_ATTRIBUTE_DATA {
    pub dwFileAttributes: u32,
    pub ftCreationTime: _FILETIME,
    pub ftLastAccessTime: _FILETIME,
    pub ftLastWriteTime: _FILETIME,
    pub nFileSizeHigh: u32,
    pub nFileSizeLow: u32,
}
const _: () = {
    assert!(size_of::<_WIN32_FILE_ATTRIBUTE_DATA>() == 36);
    assert!(align_of::<_WIN32_FILE_ATTRIBUTE_DATA>() == 4);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, dwFileAttributes) == 0);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, ftCreationTime) == 4);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, ftLastAccessTime) == 12);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, ftLastWriteTime) == 20);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, nFileSizeHigh) == 28);
    assert!(std::mem::offset_of!(_WIN32_FILE_ATTRIBUTE_DATA, nFileSizeLow) == 32);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _FILETIME {
    pub dwLowDateTime: u32,
    pub dwHighDateTime: u32,
}
const _: () = {
    assert!(size_of::<_FILETIME>() == 8);
    assert!(align_of::<_FILETIME>() == 4);
    assert!(std::mem::offset_of!(_FILETIME, dwLowDateTime) == 0);
    assert!(std::mem::offset_of!(_FILETIME, dwHighDateTime) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout140867 {
    pub bih: tagBITMAPINFOHEADER,
    pub pixels: [u32; 256],
}
const _: () = {
    assert!(size_of::<Layout140867>() == 1064);
    assert!(align_of::<Layout140867>() == 4);
    assert!(std::mem::offset_of!(Layout140867, bih) == 0);
    assert!(std::mem::offset_of!(Layout140867, pixels) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagBITMAPINFOHEADER {
    pub biSize: u32,
    pub biWidth: i32,
    pub biHeight: i32,
    pub biPlanes: u16,
    pub biBitCount: u16,
    pub biCompression: u32,
    pub biSizeImage: u32,
    pub biXPelsPerMeter: i32,
    pub biYPelsPerMeter: i32,
    pub biClrUsed: u32,
    pub biClrImportant: u32,
}
const _: () = {
    assert!(size_of::<tagBITMAPINFOHEADER>() == 40);
    assert!(align_of::<tagBITMAPINFOHEADER>() == 4);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biSize) == 0);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biWidth) == 4);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biHeight) == 8);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biPlanes) == 12);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biBitCount) == 14);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biCompression) == 16);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biSizeImage) == 20);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biXPelsPerMeter) == 24);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biYPelsPerMeter) == 28);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biClrUsed) == 32);
    assert!(std::mem::offset_of!(tagBITMAPINFOHEADER, biClrImportant) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagBITMAPINFO {
    pub bmiHeader: tagBITMAPINFOHEADER,
    pub bmiColors: [tagRGBQUAD; 1],
}
const _: () = {
    assert!(size_of::<tagBITMAPINFO>() == 44);
    assert!(align_of::<tagBITMAPINFO>() == 4);
    assert!(std::mem::offset_of!(tagBITMAPINFO, bmiHeader) == 0);
    assert!(std::mem::offset_of!(tagBITMAPINFO, bmiColors) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HBITMAP__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HBITMAP__>() == 4);
    assert!(align_of::<HBITMAP__>() == 4);
    assert!(std::mem::offset_of!(HBITMAP__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _BLENDFUNCTION {
    pub BlendOp: u8,
    pub BlendFlags: u8,
    pub SourceConstantAlpha: u8,
    pub AlphaFormat: u8,
}
const _: () = {
    assert!(size_of::<_BLENDFUNCTION>() == 4);
    assert!(align_of::<_BLENDFUNCTION>() == 1);
    assert!(std::mem::offset_of!(_BLENDFUNCTION, BlendOp) == 0);
    assert!(std::mem::offset_of!(_BLENDFUNCTION, BlendFlags) == 1);
    assert!(std::mem::offset_of!(_BLENDFUNCTION, SourceConstantAlpha) == 2);
    assert!(std::mem::offset_of!(_BLENDFUNCTION, AlphaFormat) == 3);
};
#[repr(C, packed(1))]
#[derive(Copy, Clone)]
pub struct _DROPFILES {
    pub pFiles: u32,
    pub pt: tagPOINT,
    pub fNC: i32,
    pub fWide: i32,
}
const _: () = {
    assert!(size_of::<_DROPFILES>() == 20);
    assert!(align_of::<_DROPFILES>() == 1);
    assert!(std::mem::offset_of!(_DROPFILES, pFiles) == 0);
    assert!(std::mem::offset_of!(_DROPFILES, pt) == 4);
    assert!(std::mem::offset_of!(_DROPFILES, fNC) == 12);
    assert!(std::mem::offset_of!(_DROPFILES, fWide) == 16);
};
#[repr(C)]
pub struct XEditSession {
    pub current: Option<std::sync::Arc<XImage>>,
    pub undo_stack: [Option<std::sync::Arc<XImage>>; 30],
    pub undo_count: i32,
    pub redo_stack: [Option<std::sync::Arc<XImage>>; 30],
    pub redo_count: i32,
    pub source_path: [u16; 260],
    pub is_dirty: bool,
    pub saved_copy: bool,
    pub saved_depth: i32,
}
const _: () = {
    assert!(size_of::<XEditSession>() == 1032);
    assert!(align_of::<XEditSession>() == 8);
    assert!(std::mem::offset_of!(XEditSession, current) == 0);
    assert!(std::mem::offset_of!(XEditSession, undo_stack) == 8);
    assert!(std::mem::offset_of!(XEditSession, undo_count) == 248);
    assert!(std::mem::offset_of!(XEditSession, redo_stack) == 256);
    assert!(std::mem::offset_of!(XEditSession, redo_count) == 496);
    assert!(std::mem::offset_of!(XEditSession, source_path) == 500);
    assert!(std::mem::offset_of!(XEditSession, is_dirty) == 1020);
    assert!(std::mem::offset_of!(XEditSession, saved_copy) == 1021);
    assert!(std::mem::offset_of!(XEditSession, saved_depth) == 1024);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _SYSTEM_INFO {
    pub inner0: Layout12781,
    pub dwPageSize: u32,
    pub lpMinimumApplicationAddress: *mut c_void,
    pub lpMaximumApplicationAddress: *mut c_void,
    pub dwActiveProcessorMask: u64,
    pub dwNumberOfProcessors: u32,
    pub dwProcessorType: u32,
    pub dwAllocationGranularity: u32,
    pub wProcessorLevel: u16,
    pub wProcessorRevision: u16,
}
const _: () = {
    assert!(size_of::<_SYSTEM_INFO>() == 48);
    assert!(align_of::<_SYSTEM_INFO>() == 8);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, inner0) == 0);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, dwPageSize) == 4);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, lpMinimumApplicationAddress) == 8);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, lpMaximumApplicationAddress) == 16);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, dwActiveProcessorMask) == 24);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, dwNumberOfProcessors) == 32);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, dwProcessorType) == 36);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, dwAllocationGranularity) == 40);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, wProcessorLevel) == 44);
    assert!(std::mem::offset_of!(_SYSTEM_INFO, wProcessorRevision) == 46);
};
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _TP_CALLBACK_INSTANCE(pub [u8; 0]);
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _TP_WORK(pub [u8; 0]);
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _TP_CALLBACK_ENVIRON_V3 {
    pub Version: u32,
    pub Pool: *mut _TP_POOL,
    pub CleanupGroup: *mut _TP_CLEANUP_GROUP,
    pub CleanupGroupCancelCallback: *mut c_void,
    pub RaceDll: *mut c_void,
    pub ActivationContext: *mut _ACTIVATION_CONTEXT,
    pub FinalizationCallback: *mut c_void,
    pub u: Layout8952,
    pub CallbackPriority: i32,
    pub Size: u32,
}
const _: () = {
    assert!(size_of::<_TP_CALLBACK_ENVIRON_V3>() == 72);
    assert!(align_of::<_TP_CALLBACK_ENVIRON_V3>() == 8);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, Version) == 0);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, Pool) == 8);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, CleanupGroup) == 16);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, CleanupGroupCancelCallback) == 24);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, RaceDll) == 32);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, ActivationContext) == 40);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, FinalizationCallback) == 48);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, u) == 56);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, CallbackPriority) == 60);
    assert!(std::mem::offset_of!(_TP_CALLBACK_ENVIRON_V3, Size) == 64);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XLightingOpts {
    pub shadows: f64,
    pub highlights: f64,
    pub contrast: f64,
    pub saturation: f64,
}
const _: () = {
    assert!(size_of::<XLightingOpts>() == 32);
    assert!(align_of::<XLightingOpts>() == 8);
    assert!(std::mem::offset_of!(XLightingOpts, shadows) == 0);
    assert!(std::mem::offset_of!(XLightingOpts, highlights) == 8);
    assert!(std::mem::offset_of!(XLightingOpts, contrast) == 16);
    assert!(std::mem::offset_of!(XLightingOpts, saturation) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XColorOpts {
    pub brightness: f64,
    pub contrast: f64,
    pub gamma: f64,
    pub hue: f64,
    pub saturation: f64,
    pub lightness: f64,
    pub red: f64,
    pub green: f64,
    pub blue: f64,
}
const _: () = {
    assert!(size_of::<XColorOpts>() == 72);
    assert!(align_of::<XColorOpts>() == 8);
    assert!(std::mem::offset_of!(XColorOpts, brightness) == 0);
    assert!(std::mem::offset_of!(XColorOpts, contrast) == 8);
    assert!(std::mem::offset_of!(XColorOpts, gamma) == 16);
    assert!(std::mem::offset_of!(XColorOpts, hue) == 24);
    assert!(std::mem::offset_of!(XColorOpts, saturation) == 32);
    assert!(std::mem::offset_of!(XColorOpts, lightness) == 40);
    assert!(std::mem::offset_of!(XColorOpts, red) == 48);
    assert!(std::mem::offset_of!(XColorOpts, green) == 56);
    assert!(std::mem::offset_of!(XColorOpts, blue) == 64);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XLevelsOpts {
    pub in_black: i32,
    pub mid_gamma: f64,
    pub in_white: i32,
    pub out_black: i32,
    pub out_white: i32,
    pub channel: i32,
}
const _: () = {
    assert!(size_of::<XLevelsOpts>() == 32);
    assert!(align_of::<XLevelsOpts>() == 8);
    assert!(std::mem::offset_of!(XLevelsOpts, in_black) == 0);
    assert!(std::mem::offset_of!(XLevelsOpts, mid_gamma) == 8);
    assert!(std::mem::offset_of!(XLevelsOpts, in_white) == 16);
    assert!(std::mem::offset_of!(XLevelsOpts, out_black) == 20);
    assert!(std::mem::offset_of!(XLevelsOpts, out_white) == 24);
    assert!(std::mem::offset_of!(XLevelsOpts, channel) == 28);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XCurvesOpts {
    pub y: [f64; 5],
}
const _: () = {
    assert!(size_of::<XCurvesOpts>() == 40);
    assert!(align_of::<XCurvesOpts>() == 8);
    assert!(std::mem::offset_of!(XCurvesOpts, y) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XSpecialFxOpts {
    pub type_: i32,
    pub param1: i32,
    pub param2: i32,
    pub bg_color: u32,
    pub fg_color: u32,
}
const _: () = {
    assert!(size_of::<XSpecialFxOpts>() == 20);
    assert!(align_of::<XSpecialFxOpts>() == 4);
    assert!(std::mem::offset_of!(XSpecialFxOpts, type_) == 0);
    assert!(std::mem::offset_of!(XSpecialFxOpts, param1) == 4);
    assert!(std::mem::offset_of!(XSpecialFxOpts, param2) == 8);
    assert!(std::mem::offset_of!(XSpecialFxOpts, bg_color) == 12);
    assert!(std::mem::offset_of!(XSpecialFxOpts, fg_color) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XRetouchStroke {
    pub src_x: i32,
    pub src_y: i32,
    pub dst_x: i32,
    pub dst_y: i32,
    pub radius: i32,
    pub hardness: f64,
    pub opacity: f64,
    pub is_healing: bool,
}
const _: () = {
    assert!(size_of::<XRetouchStroke>() == 48);
    assert!(align_of::<XRetouchStroke>() == 8);
    assert!(std::mem::offset_of!(XRetouchStroke, src_x) == 0);
    assert!(std::mem::offset_of!(XRetouchStroke, src_y) == 4);
    assert!(std::mem::offset_of!(XRetouchStroke, dst_x) == 8);
    assert!(std::mem::offset_of!(XRetouchStroke, dst_y) == 12);
    assert!(std::mem::offset_of!(XRetouchStroke, radius) == 16);
    assert!(std::mem::offset_of!(XRetouchStroke, hardness) == 24);
    assert!(std::mem::offset_of!(XRetouchStroke, opacity) == 32);
    assert!(std::mem::offset_of!(XRetouchStroke, is_healing) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XAnnotation {
    pub tool: i32,
    pub x1: i32,
    pub y1: i32,
    pub x2: i32,
    pub y2: i32,
    pub color: u32,
    pub stroke_width: i32,
    pub shadow: bool,
    pub text: [u16; 128],
    pub pts: *mut tagPOINT,
    pub pt_count: i32,
}
const _: () = {
    assert!(size_of::<XAnnotation>() == 304);
    assert!(align_of::<XAnnotation>() == 8);
    assert!(std::mem::offset_of!(XAnnotation, tool) == 0);
    assert!(std::mem::offset_of!(XAnnotation, x1) == 4);
    assert!(std::mem::offset_of!(XAnnotation, y1) == 8);
    assert!(std::mem::offset_of!(XAnnotation, x2) == 12);
    assert!(std::mem::offset_of!(XAnnotation, y2) == 16);
    assert!(std::mem::offset_of!(XAnnotation, color) == 20);
    assert!(std::mem::offset_of!(XAnnotation, stroke_width) == 24);
    assert!(std::mem::offset_of!(XAnnotation, shadow) == 28);
    assert!(std::mem::offset_of!(XAnnotation, text) == 30);
    assert!(std::mem::offset_of!(XAnnotation, pts) == 288);
    assert!(std::mem::offset_of!(XAnnotation, pt_count) == 296);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XHistogram {
    pub red: [i32; 256],
    pub green: [i32; 256],
    pub blue: [i32; 256],
    pub lum: [i32; 256],
    pub max_count: i32,
    pub unique_colors: i32,
    pub total_pixels: i64,
    pub mean_lum: f64,
}
const _: () = {
    assert!(size_of::<XHistogram>() == 4120);
    assert!(align_of::<XHistogram>() == 8);
    assert!(std::mem::offset_of!(XHistogram, red) == 0);
    assert!(std::mem::offset_of!(XHistogram, green) == 1024);
    assert!(std::mem::offset_of!(XHistogram, blue) == 2048);
    assert!(std::mem::offset_of!(XHistogram, lum) == 3072);
    assert!(std::mem::offset_of!(XHistogram, max_count) == 4096);
    assert!(std::mem::offset_of!(XHistogram, unique_colors) == 4100);
    assert!(std::mem::offset_of!(XHistogram, total_pixels) == 4104);
    assert!(std::mem::offset_of!(XHistogram, mean_lum) == 4112);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XMetadata {
    pub file_path: [u16; 260],
    pub width: i32,
    pub height: i32,
    pub file_size: i64,
    pub format: [u16; 32],
    pub camera_make: [u16; 64],
    pub camera_model: [u16; 64],
    pub date_taken: [u16; 64],
    pub exposure: [u16; 64],
    pub fnumber: [u16; 32],
    pub iso: [u16; 32],
    pub focal_length: [u16; 32],
    pub orientation: i32,
    pub jpeg_comment: [i8; 1024],
}
const _: () = {
    assert!(size_of::<XMetadata>() == 2336);
    assert!(align_of::<XMetadata>() == 8);
    assert!(std::mem::offset_of!(XMetadata, file_path) == 0);
    assert!(std::mem::offset_of!(XMetadata, width) == 520);
    assert!(std::mem::offset_of!(XMetadata, height) == 524);
    assert!(std::mem::offset_of!(XMetadata, file_size) == 528);
    assert!(std::mem::offset_of!(XMetadata, format) == 536);
    assert!(std::mem::offset_of!(XMetadata, camera_make) == 600);
    assert!(std::mem::offset_of!(XMetadata, camera_model) == 728);
    assert!(std::mem::offset_of!(XMetadata, date_taken) == 856);
    assert!(std::mem::offset_of!(XMetadata, exposure) == 984);
    assert!(std::mem::offset_of!(XMetadata, fnumber) == 1112);
    assert!(std::mem::offset_of!(XMetadata, iso) == 1176);
    assert!(std::mem::offset_of!(XMetadata, focal_length) == 1240);
    assert!(std::mem::offset_of!(XMetadata, orientation) == 1304);
    assert!(std::mem::offset_of!(XMetadata, jpeg_comment) == 1308);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _SYSTEMTIME {
    pub wYear: u16,
    pub wMonth: u16,
    pub wDayOfWeek: u16,
    pub wDay: u16,
    pub wHour: u16,
    pub wMinute: u16,
    pub wSecond: u16,
    pub wMilliseconds: u16,
}
const _: () = {
    assert!(size_of::<_SYSTEMTIME>() == 16);
    assert!(align_of::<_SYSTEMTIME>() == 2);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wYear) == 0);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wMonth) == 2);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wDayOfWeek) == 4);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wDay) == 6);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wHour) == 8);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wMinute) == 10);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wSecond) == 12);
    assert!(std::mem::offset_of!(_SYSTEMTIME, wMilliseconds) == 14);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XBatchConvertOpts {
    pub out_dir: [u16; 260],
    pub format: [u16; 16],
    pub quality: i32,
    pub overwrite: bool,
    pub enable_resize: bool,
    pub resize_w: i32,
    pub resize_h: i32,
    pub keep_aspect: bool,
    pub resample_alg: i32,
    pub rotate_deg: i32,
    pub grayscale: bool,
    pub sepia: bool,
    pub enable_watermark: bool,
    pub watermark_text: [u16; 128],
}
const _: () = {
    assert!(size_of::<XBatchConvertOpts>() == 840);
    assert!(align_of::<XBatchConvertOpts>() == 4);
    assert!(std::mem::offset_of!(XBatchConvertOpts, out_dir) == 0);
    assert!(std::mem::offset_of!(XBatchConvertOpts, format) == 520);
    assert!(std::mem::offset_of!(XBatchConvertOpts, quality) == 552);
    assert!(std::mem::offset_of!(XBatchConvertOpts, overwrite) == 556);
    assert!(std::mem::offset_of!(XBatchConvertOpts, enable_resize) == 557);
    assert!(std::mem::offset_of!(XBatchConvertOpts, resize_w) == 560);
    assert!(std::mem::offset_of!(XBatchConvertOpts, resize_h) == 564);
    assert!(std::mem::offset_of!(XBatchConvertOpts, keep_aspect) == 568);
    assert!(std::mem::offset_of!(XBatchConvertOpts, resample_alg) == 572);
    assert!(std::mem::offset_of!(XBatchConvertOpts, rotate_deg) == 576);
    assert!(std::mem::offset_of!(XBatchConvertOpts, grayscale) == 580);
    assert!(std::mem::offset_of!(XBatchConvertOpts, sepia) == 581);
    assert!(std::mem::offset_of!(XBatchConvertOpts, enable_watermark) == 582);
    assert!(std::mem::offset_of!(XBatchConvertOpts, watermark_text) == 584);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XBatchRenameOpts {
    pub tmpl: [u16; 128],
    pub start_num: i32,
    pub step: i32,
    pub search: [u16; 64],
    pub replace: [u16; 64],
    pub case_mode: i32,
}
const _: () = {
    assert!(size_of::<XBatchRenameOpts>() == 524);
    assert!(align_of::<XBatchRenameOpts>() == 4);
    assert!(std::mem::offset_of!(XBatchRenameOpts, tmpl) == 0);
    assert!(std::mem::offset_of!(XBatchRenameOpts, start_num) == 256);
    assert!(std::mem::offset_of!(XBatchRenameOpts, step) == 260);
    assert!(std::mem::offset_of!(XBatchRenameOpts, search) == 264);
    assert!(std::mem::offset_of!(XBatchRenameOpts, replace) == 392);
    assert!(std::mem::offset_of!(XBatchRenameOpts, case_mode) == 520);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct RenPlan {
    pub orig: [u16; 260],
    pub temp: [u16; 260],
    pub dest: [u16; 260],
    pub moved: bool,
    pub placed: bool,
}
const _: () = {
    assert!(size_of::<RenPlan>() == 1562);
    assert!(align_of::<RenPlan>() == 2);
    assert!(std::mem::offset_of!(RenPlan, orig) == 0);
    assert!(std::mem::offset_of!(RenPlan, temp) == 520);
    assert!(std::mem::offset_of!(RenPlan, dest) == 1040);
    assert!(std::mem::offset_of!(RenPlan, moved) == 1560);
    assert!(std::mem::offset_of!(RenPlan, placed) == 1561);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XContactSheetOpts {
    pub cols: i32,
    pub rows: i32,
    pub page_w: i32,
    pub page_h: i32,
    pub margin: i32,
    pub spacing: i32,
    pub bg_color: u32,
    pub text_color: u32,
    pub header: [u16; 128],
    pub footer: [u16; 128],
    pub show_names: bool,
    pub show_dims: bool,
    pub drop_shadow: bool,
}
const _: () = {
    assert!(size_of::<XContactSheetOpts>() == 548);
    assert!(align_of::<XContactSheetOpts>() == 4);
    assert!(std::mem::offset_of!(XContactSheetOpts, cols) == 0);
    assert!(std::mem::offset_of!(XContactSheetOpts, rows) == 4);
    assert!(std::mem::offset_of!(XContactSheetOpts, page_w) == 8);
    assert!(std::mem::offset_of!(XContactSheetOpts, page_h) == 12);
    assert!(std::mem::offset_of!(XContactSheetOpts, margin) == 16);
    assert!(std::mem::offset_of!(XContactSheetOpts, spacing) == 20);
    assert!(std::mem::offset_of!(XContactSheetOpts, bg_color) == 24);
    assert!(std::mem::offset_of!(XContactSheetOpts, text_color) == 28);
    assert!(std::mem::offset_of!(XContactSheetOpts, header) == 32);
    assert!(std::mem::offset_of!(XContactSheetOpts, footer) == 288);
    assert!(std::mem::offset_of!(XContactSheetOpts, show_names) == 544);
    assert!(std::mem::offset_of!(XContactSheetOpts, show_dims) == 545);
    assert!(std::mem::offset_of!(XContactSheetOpts, drop_shadow) == 546);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XMontageOpts {
    pub canvas_w: i32,
    pub canvas_h: i32,
    pub bg_color: u32,
    pub frame_color: u32,
    pub frame_width: i32,
    pub random_tilt: bool,
    pub drop_shadow: bool,
    pub seed: u32,
}
const _: () = {
    assert!(size_of::<XMontageOpts>() == 28);
    assert!(align_of::<XMontageOpts>() == 4);
    assert!(std::mem::offset_of!(XMontageOpts, canvas_w) == 0);
    assert!(std::mem::offset_of!(XMontageOpts, canvas_h) == 4);
    assert!(std::mem::offset_of!(XMontageOpts, bg_color) == 8);
    assert!(std::mem::offset_of!(XMontageOpts, frame_color) == 12);
    assert!(std::mem::offset_of!(XMontageOpts, frame_width) == 16);
    assert!(std::mem::offset_of!(XMontageOpts, random_tilt) == 20);
    assert!(std::mem::offset_of!(XMontageOpts, drop_shadow) == 21);
    assert!(std::mem::offset_of!(XMontageOpts, seed) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XSlideshowTransition {
    pub id: i32,
    pub name: *mut u16,
    pub category: *mut u16,
    pub kind: i32,
    pub angle_deg: i32,
    pub segments: i32,
    pub reverse: bool,
}
const _: () = {
    assert!(size_of::<XSlideshowTransition>() == 40);
    assert!(align_of::<XSlideshowTransition>() == 8);
    assert!(std::mem::offset_of!(XSlideshowTransition, id) == 0);
    assert!(std::mem::offset_of!(XSlideshowTransition, name) == 8);
    assert!(std::mem::offset_of!(XSlideshowTransition, category) == 16);
    assert!(std::mem::offset_of!(XSlideshowTransition, kind) == 24);
    assert!(std::mem::offset_of!(XSlideshowTransition, angle_deg) == 28);
    assert!(std::mem::offset_of!(XSlideshowTransition, segments) == 32);
    assert!(std::mem::offset_of!(XSlideshowTransition, reverse) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HRGN__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HRGN__>() == 4);
    assert!(align_of::<HRGN__>() == 4);
    assert!(std::mem::offset_of!(HRGN__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IDispatch {
    pub lpVtbl: *mut IDispatchVtbl,
}
const _: () = {
    assert!(size_of::<IDispatch>() == 8);
    assert!(align_of::<IDispatch>() == 8);
    assert!(std::mem::offset_of!(IDispatch, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IDispatchVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub GetTypeInfoCount: *mut c_void,
    pub GetTypeInfo: *mut c_void,
    pub GetIDsOfNames: *mut c_void,
    pub Invoke: *mut c_void,
}
const _: () = {
    assert!(size_of::<IDispatchVtbl>() == 56);
    assert!(align_of::<IDispatchVtbl>() == 8);
    assert!(std::mem::offset_of!(IDispatchVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IDispatchVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IDispatchVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IDispatchVtbl, GetTypeInfoCount) == 24);
    assert!(std::mem::offset_of!(IDispatchVtbl, GetTypeInfo) == 32);
    assert!(std::mem::offset_of!(IDispatchVtbl, GetIDsOfNames) == 40);
    assert!(std::mem::offset_of!(IDispatchVtbl, Invoke) == 48);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagDISPPARAMS {
    pub rgvarg: *mut tagVARIANT,
    pub rgdispidNamedArgs: *mut i32,
    pub cArgs: u32,
    pub cNamedArgs: u32,
}
const _: () = {
    assert!(size_of::<tagDISPPARAMS>() == 24);
    assert!(align_of::<tagDISPPARAMS>() == 8);
    assert!(std::mem::offset_of!(tagDISPPARAMS, rgvarg) == 0);
    assert!(std::mem::offset_of!(tagDISPPARAMS, rgdispidNamedArgs) == 8);
    assert!(std::mem::offset_of!(tagDISPPARAMS, cArgs) == 16);
    assert!(std::mem::offset_of!(tagDISPPARAMS, cNamedArgs) == 20);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagEXCEPINFO {
    pub wCode: u16,
    pub wReserved: u16,
    pub bstrSource: *mut u16,
    pub bstrDescription: *mut u16,
    pub bstrHelpFile: *mut u16,
    pub dwHelpContext: u32,
    pub pvReserved: *mut c_void,
    pub pfnDeferredFillIn: *mut c_void,
    pub scode: i32,
}
const _: () = {
    assert!(size_of::<tagEXCEPINFO>() == 64);
    assert!(align_of::<tagEXCEPINFO>() == 8);
    assert!(std::mem::offset_of!(tagEXCEPINFO, wCode) == 0);
    assert!(std::mem::offset_of!(tagEXCEPINFO, wReserved) == 2);
    assert!(std::mem::offset_of!(tagEXCEPINFO, bstrSource) == 8);
    assert!(std::mem::offset_of!(tagEXCEPINFO, bstrDescription) == 16);
    assert!(std::mem::offset_of!(tagEXCEPINFO, bstrHelpFile) == 24);
    assert!(std::mem::offset_of!(tagEXCEPINFO, dwHelpContext) == 32);
    assert!(std::mem::offset_of!(tagEXCEPINFO, pvReserved) == 40);
    assert!(std::mem::offset_of!(tagEXCEPINFO, pfnDeferredFillIn) == 48);
    assert!(std::mem::offset_of!(tagEXCEPINFO, scode) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XPrintOpts {
    pub landscape: bool,
    pub cols: i32,
    pub rows: i32,
    pub margin_in: f64,
    pub fit_to_cell: bool,
    pub print_filename: bool,
    pub header: [u16; 128],
    pub footer: [u16; 128],
}
const _: () = {
    assert!(size_of::<XPrintOpts>() == 544);
    assert!(align_of::<XPrintOpts>() == 8);
    assert!(std::mem::offset_of!(XPrintOpts, landscape) == 0);
    assert!(std::mem::offset_of!(XPrintOpts, cols) == 4);
    assert!(std::mem::offset_of!(XPrintOpts, rows) == 8);
    assert!(std::mem::offset_of!(XPrintOpts, margin_in) == 16);
    assert!(std::mem::offset_of!(XPrintOpts, fit_to_cell) == 24);
    assert!(std::mem::offset_of!(XPrintOpts, print_filename) == 25);
    assert!(std::mem::offset_of!(XPrintOpts, header) == 26);
    assert!(std::mem::offset_of!(XPrintOpts, footer) == 282);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagPDW {
    pub lStructSize: u32,
    pub hwndOwner: *mut HWND__,
    pub hDevMode: *mut c_void,
    pub hDevNames: *mut c_void,
    pub hDC: *mut HDC__,
    pub Flags: u32,
    pub nFromPage: u16,
    pub nToPage: u16,
    pub nMinPage: u16,
    pub nMaxPage: u16,
    pub nCopies: u16,
    pub hInstance: *mut HINSTANCE__,
    pub lCustData: i64,
    pub lpfnPrintHook: *mut c_void,
    pub lpfnSetupHook: *mut c_void,
    pub lpPrintTemplateName: *mut u16,
    pub lpSetupTemplateName: *mut u16,
    pub hPrintTemplate: *mut c_void,
    pub hSetupTemplate: *mut c_void,
}
const _: () = {
    assert!(size_of::<tagPDW>() == 120);
    assert!(align_of::<tagPDW>() == 8);
    assert!(std::mem::offset_of!(tagPDW, lStructSize) == 0);
    assert!(std::mem::offset_of!(tagPDW, hwndOwner) == 8);
    assert!(std::mem::offset_of!(tagPDW, hDevMode) == 16);
    assert!(std::mem::offset_of!(tagPDW, hDevNames) == 24);
    assert!(std::mem::offset_of!(tagPDW, hDC) == 32);
    assert!(std::mem::offset_of!(tagPDW, Flags) == 40);
    assert!(std::mem::offset_of!(tagPDW, nFromPage) == 44);
    assert!(std::mem::offset_of!(tagPDW, nToPage) == 46);
    assert!(std::mem::offset_of!(tagPDW, nMinPage) == 48);
    assert!(std::mem::offset_of!(tagPDW, nMaxPage) == 50);
    assert!(std::mem::offset_of!(tagPDW, nCopies) == 52);
    assert!(std::mem::offset_of!(tagPDW, hInstance) == 56);
    assert!(std::mem::offset_of!(tagPDW, lCustData) == 64);
    assert!(std::mem::offset_of!(tagPDW, lpfnPrintHook) == 72);
    assert!(std::mem::offset_of!(tagPDW, lpfnSetupHook) == 80);
    assert!(std::mem::offset_of!(tagPDW, lpPrintTemplateName) == 88);
    assert!(std::mem::offset_of!(tagPDW, lpSetupTemplateName) == 96);
    assert!(std::mem::offset_of!(tagPDW, hPrintTemplate) == 104);
    assert!(std::mem::offset_of!(tagPDW, hSetupTemplate) == 112);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _DOCINFOW {
    pub cbSize: i32,
    pub lpszDocName: *mut u16,
    pub lpszOutput: *mut u16,
    pub lpszDatatype: *mut u16,
    pub fwType: u32,
}
const _: () = {
    assert!(size_of::<_DOCINFOW>() == 40);
    assert!(align_of::<_DOCINFOW>() == 8);
    assert!(std::mem::offset_of!(_DOCINFOW, cbSize) == 0);
    assert!(std::mem::offset_of!(_DOCINFOW, lpszDocName) == 8);
    assert!(std::mem::offset_of!(_DOCINFOW, lpszOutput) == 16);
    assert!(std::mem::offset_of!(_DOCINFOW, lpszDatatype) == 24);
    assert!(std::mem::offset_of!(_DOCINFOW, fwType) == 32);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XUpdateRelease {
    pub tag_name: [i8; 64],
    pub major: i32,
    pub minor: i32,
    pub patch: i32,
    pub title: [i8; 128],
    pub notes: [i8; 4096],
    pub html_url: [i8; 256],
    pub asset_url: [i8; 512],
    pub asset_name: [i8; 128],
    pub asset_size: i64,
    pub sha256: [i8; 65],
    pub update_available: bool,
}
const _: () = {
    assert!(size_of::<XUpdateRelease>() == 5280);
    assert!(align_of::<XUpdateRelease>() == 8);
    assert!(std::mem::offset_of!(XUpdateRelease, tag_name) == 0);
    assert!(std::mem::offset_of!(XUpdateRelease, major) == 64);
    assert!(std::mem::offset_of!(XUpdateRelease, minor) == 68);
    assert!(std::mem::offset_of!(XUpdateRelease, patch) == 72);
    assert!(std::mem::offset_of!(XUpdateRelease, title) == 76);
    assert!(std::mem::offset_of!(XUpdateRelease, notes) == 204);
    assert!(std::mem::offset_of!(XUpdateRelease, html_url) == 4300);
    assert!(std::mem::offset_of!(XUpdateRelease, asset_url) == 4556);
    assert!(std::mem::offset_of!(XUpdateRelease, asset_name) == 5068);
    assert!(std::mem::offset_of!(XUpdateRelease, asset_size) == 5200);
    assert!(std::mem::offset_of!(XUpdateRelease, sha256) == 5208);
    assert!(std::mem::offset_of!(XUpdateRelease, update_available) == 5273);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _STARTUPINFOW {
    pub cb: u32,
    pub lpReserved: *mut u16,
    pub lpDesktop: *mut u16,
    pub lpTitle: *mut u16,
    pub dwX: u32,
    pub dwY: u32,
    pub dwXSize: u32,
    pub dwYSize: u32,
    pub dwXCountChars: u32,
    pub dwYCountChars: u32,
    pub dwFillAttribute: u32,
    pub dwFlags: u32,
    pub wShowWindow: u16,
    pub cbReserved2: u16,
    pub lpReserved2: *mut u8,
    pub hStdInput: *mut c_void,
    pub hStdOutput: *mut c_void,
    pub hStdError: *mut c_void,
}
const _: () = {
    assert!(size_of::<_STARTUPINFOW>() == 104);
    assert!(align_of::<_STARTUPINFOW>() == 8);
    assert!(std::mem::offset_of!(_STARTUPINFOW, cb) == 0);
    assert!(std::mem::offset_of!(_STARTUPINFOW, lpReserved) == 8);
    assert!(std::mem::offset_of!(_STARTUPINFOW, lpDesktop) == 16);
    assert!(std::mem::offset_of!(_STARTUPINFOW, lpTitle) == 24);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwX) == 32);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwY) == 36);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwXSize) == 40);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwYSize) == 44);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwXCountChars) == 48);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwYCountChars) == 52);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwFillAttribute) == 56);
    assert!(std::mem::offset_of!(_STARTUPINFOW, dwFlags) == 60);
    assert!(std::mem::offset_of!(_STARTUPINFOW, wShowWindow) == 64);
    assert!(std::mem::offset_of!(_STARTUPINFOW, cbReserved2) == 66);
    assert!(std::mem::offset_of!(_STARTUPINFOW, lpReserved2) == 72);
    assert!(std::mem::offset_of!(_STARTUPINFOW, hStdInput) == 80);
    assert!(std::mem::offset_of!(_STARTUPINFOW, hStdOutput) == 88);
    assert!(std::mem::offset_of!(_STARTUPINFOW, hStdError) == 96);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _PROCESS_INFORMATION {
    pub hProcess: *mut c_void,
    pub hThread: *mut c_void,
    pub dwProcessId: u32,
    pub dwThreadId: u32,
}
const _: () = {
    assert!(size_of::<_PROCESS_INFORMATION>() == 24);
    assert!(align_of::<_PROCESS_INFORMATION>() == 8);
    assert!(std::mem::offset_of!(_PROCESS_INFORMATION, hProcess) == 0);
    assert!(std::mem::offset_of!(_PROCESS_INFORMATION, hThread) == 8);
    assert!(std::mem::offset_of!(_PROCESS_INFORMATION, dwProcessId) == 16);
    assert!(std::mem::offset_of!(_PROCESS_INFORMATION, dwThreadId) == 20);
};
#[derive(Default)]
pub struct CanvasState {
    pub img: Option<std::sync::Arc<XImage>>,
    pub fast_mip: Option<Box<XImage>>,
    pub anim_frames: Vec<XAnimFrame>,
    pub anim_idx: usize,
    pub buf_dc: *mut HDC__,
    pub buf_bm: *mut HBITMAP__,
    pub buf_old: *mut c_void,
    pub buf_w: i32,
    pub buf_h: i32,
    pub zoom: f64,
    pub offset_x: f64,
    pub offset_y: f64,
    pub fit_mode: bool,
    pub dragging: bool,
    pub panning: bool,
    pub magnifying: bool,
    pub clicked_view: bool,
    pub did_move: bool,
    pub down_pt: tagPOINT,
    pub cur_pt: tagPOINT,
    pub start_ox: f64,
    pub start_oy: f64,
    pub tool: i32,
    pub has_clone_src: bool,
    pub clone_src_img: tagPOINT,
    pub selecting_redeye: bool,
    pub redeye_start: tagPOINT,
    pub last_gesture_dist: u64,
    pub gesture_pan_x: i32,
    pub suppress_sync: bool,
}
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagPAINTSTRUCT {
    pub hdc: *mut HDC__,
    pub fErase: i32,
    pub rcPaint: tagRECT,
    pub fRestore: i32,
    pub fIncUpdate: i32,
    pub rgbReserved: [u8; 32],
}
const _: () = {
    assert!(size_of::<tagPAINTSTRUCT>() == 72);
    assert!(align_of::<tagPAINTSTRUCT>() == 8);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, hdc) == 0);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, fErase) == 8);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, rcPaint) == 12);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, fRestore) == 28);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, fIncUpdate) == 32);
    assert!(std::mem::offset_of!(tagPAINTSTRUCT, rgbReserved) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagGESTUREINFO {
    pub cbSize: u32,
    pub dwFlags: u32,
    pub dwID: u32,
    pub hwndTarget: *mut HWND__,
    pub ptsLocation: tagPOINTS,
    pub dwInstanceID: u32,
    pub dwSequenceID: u32,
    pub ullArguments: u64,
    pub cbExtraArgs: u32,
}
const _: () = {
    assert!(size_of::<tagGESTUREINFO>() == 56);
    assert!(align_of::<tagGESTUREINFO>() == 8);
    assert!(std::mem::offset_of!(tagGESTUREINFO, cbSize) == 0);
    assert!(std::mem::offset_of!(tagGESTUREINFO, dwFlags) == 4);
    assert!(std::mem::offset_of!(tagGESTUREINFO, dwID) == 8);
    assert!(std::mem::offset_of!(tagGESTUREINFO, hwndTarget) == 16);
    assert!(std::mem::offset_of!(tagGESTUREINFO, ptsLocation) == 24);
    assert!(std::mem::offset_of!(tagGESTUREINFO, dwInstanceID) == 28);
    assert!(std::mem::offset_of!(tagGESTUREINFO, dwSequenceID) == 32);
    assert!(std::mem::offset_of!(tagGESTUREINFO, ullArguments) == 40);
    assert!(std::mem::offset_of!(tagGESTUREINFO, cbExtraArgs) == 48);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HGESTUREINFO__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HGESTUREINFO__>() == 4);
    assert!(align_of::<HGESTUREINFO__>() == 4);
    assert!(std::mem::offset_of!(HGESTUREINFO__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagPOINTS {
    pub x: i16,
    pub y: i16,
}
const _: () = {
    assert!(size_of::<tagPOINTS>() == 4);
    assert!(align_of::<tagPOINTS>() == 2);
    assert!(std::mem::offset_of!(tagPOINTS, x) == 0);
    assert!(std::mem::offset_of!(tagPOINTS, y) == 2);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagWNDCLASSEXW {
    pub cbSize: u32,
    pub style: u32,
    pub lpfnWndProc: *mut c_void,
    pub cbClsExtra: i32,
    pub cbWndExtra: i32,
    pub hInstance: *mut HINSTANCE__,
    pub hIcon: *mut HICON__,
    pub hCursor: *mut HICON__,
    pub hbrBackground: *mut HBRUSH__,
    pub lpszMenuName: *mut u16,
    pub lpszClassName: *mut u16,
    pub hIconSm: *mut HICON__,
}
const _: () = {
    assert!(size_of::<tagWNDCLASSEXW>() == 80);
    assert!(align_of::<tagWNDCLASSEXW>() == 8);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, cbSize) == 0);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, style) == 4);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, lpfnWndProc) == 8);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, cbClsExtra) == 16);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, cbWndExtra) == 20);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, hInstance) == 24);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, hIcon) == 32);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, hCursor) == 40);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, hbrBackground) == 48);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, lpszMenuName) == 56);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, lpszClassName) == 64);
    assert!(std::mem::offset_of!(tagWNDCLASSEXW, hIconSm) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HICON__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HICON__>() == 4);
    assert!(align_of::<HICON__>() == 4);
    assert!(std::mem::offset_of!(HICON__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _browseinfoW {
    pub hwndOwner: *mut HWND__,
    pub pidlRoot: *mut _ITEMIDLIST,
    pub pszDisplayName: *mut u16,
    pub lpszTitle: *mut u16,
    pub ulFlags: u32,
    pub lpfn: *mut c_void,
    pub lParam: i64,
    pub iImage: i32,
}
const _: () = {
    assert!(size_of::<_browseinfoW>() == 64);
    assert!(align_of::<_browseinfoW>() == 8);
    assert!(std::mem::offset_of!(_browseinfoW, hwndOwner) == 0);
    assert!(std::mem::offset_of!(_browseinfoW, pidlRoot) == 8);
    assert!(std::mem::offset_of!(_browseinfoW, pszDisplayName) == 16);
    assert!(std::mem::offset_of!(_browseinfoW, lpszTitle) == 24);
    assert!(std::mem::offset_of!(_browseinfoW, ulFlags) == 32);
    assert!(std::mem::offset_of!(_browseinfoW, lpfn) == 40);
    assert!(std::mem::offset_of!(_browseinfoW, lParam) == 48);
    assert!(std::mem::offset_of!(_browseinfoW, iImage) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _ITEMIDLIST {
    pub mkid: _SHITEMID,
}
const _: () = {
    assert!(size_of::<_ITEMIDLIST>() == 3);
    assert!(align_of::<_ITEMIDLIST>() == 1);
    assert!(std::mem::offset_of!(_ITEMIDLIST, mkid) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HistState {
    pub data: XHistogram,
    pub has_data: bool,
}
const _: () = {
    assert!(size_of::<HistState>() == 4128);
    assert!(align_of::<HistState>() == 8);
    assert!(std::mem::offset_of!(HistState, data) == 0);
    assert!(std::mem::offset_of!(HistState, has_data) == 4120);
};
#[repr(C)]
pub struct FsState {
    pub paths: *mut *mut u16,
    pub count: i32,
    pub idx: i32,
    pub nav_dir: i32,
    pub folder: [u16; 260],
    pub session: XEditSession,
    pub frame_idx: i32,
    pub frame_cnt: i32,
    pub is_mirror: bool,
    pub canvas: *mut HWND__,
    pub top_panel: *mut HWND__,
    pub left_panel: *mut HWND__,
    pub right_panel: *mut HWND__,
    pub bottom_panel: *mut HWND__,
    pub top_list: *mut HWND__,
    pub right_exif: *mut HWND__,
    pub right_hist: *mut HWND__,
    pub right_comment: *mut HWND__,
    pub hud_label: *mut HWND__,
    pub top_vis: bool,
    pub left_vis: bool,
    pub right_vis: bool,
    pub bottom_vis: bool,
    pub menu_open: bool,
    pub top_list_populated: bool,
    pub right_loaded_idx: i32,
    pub right_dirty: bool,
    pub pf_cs: _RTL_CRITICAL_SECTION,
    pub pf_cv: _RTL_CONDITION_VARIABLE,
    pub pf_ready: bool,
    pub pf_stop: bool,
    pub pf_gen: i32,
    pub pf_center_idx: i32,
    pub pf_dir: i32,
    pub pf_slots: [FsPrefetchSlot; 2],
    pub pf_thread: *mut c_void,
}
const _: () = {
    assert!(size_of::<FsState>() == 1792);
    assert!(align_of::<FsState>() == 8);
    assert!(std::mem::offset_of!(FsState, paths) == 0);
    assert!(std::mem::offset_of!(FsState, count) == 8);
    assert!(std::mem::offset_of!(FsState, idx) == 12);
    assert!(std::mem::offset_of!(FsState, nav_dir) == 16);
    assert!(std::mem::offset_of!(FsState, folder) == 20);
    assert!(std::mem::offset_of!(FsState, session) == 544);
    assert!(std::mem::offset_of!(FsState, frame_idx) == 1576);
    assert!(std::mem::offset_of!(FsState, frame_cnt) == 1580);
    assert!(std::mem::offset_of!(FsState, is_mirror) == 1584);
    assert!(std::mem::offset_of!(FsState, canvas) == 1592);
    assert!(std::mem::offset_of!(FsState, top_panel) == 1600);
    assert!(std::mem::offset_of!(FsState, left_panel) == 1608);
    assert!(std::mem::offset_of!(FsState, right_panel) == 1616);
    assert!(std::mem::offset_of!(FsState, bottom_panel) == 1624);
    assert!(std::mem::offset_of!(FsState, top_list) == 1632);
    assert!(std::mem::offset_of!(FsState, right_exif) == 1640);
    assert!(std::mem::offset_of!(FsState, right_hist) == 1648);
    assert!(std::mem::offset_of!(FsState, right_comment) == 1656);
    assert!(std::mem::offset_of!(FsState, hud_label) == 1664);
    assert!(std::mem::offset_of!(FsState, top_vis) == 1672);
    assert!(std::mem::offset_of!(FsState, left_vis) == 1673);
    assert!(std::mem::offset_of!(FsState, right_vis) == 1674);
    assert!(std::mem::offset_of!(FsState, bottom_vis) == 1675);
    assert!(std::mem::offset_of!(FsState, menu_open) == 1676);
    assert!(std::mem::offset_of!(FsState, top_list_populated) == 1677);
    assert!(std::mem::offset_of!(FsState, right_loaded_idx) == 1680);
    assert!(std::mem::offset_of!(FsState, right_dirty) == 1684);
    assert!(std::mem::offset_of!(FsState, pf_cs) == 1688);
    assert!(std::mem::offset_of!(FsState, pf_cv) == 1728);
    assert!(std::mem::offset_of!(FsState, pf_ready) == 1736);
    assert!(std::mem::offset_of!(FsState, pf_stop) == 1737);
    assert!(std::mem::offset_of!(FsState, pf_gen) == 1740);
    assert!(std::mem::offset_of!(FsState, pf_center_idx) == 1744);
    assert!(std::mem::offset_of!(FsState, pf_dir) == 1748);
    assert!(std::mem::offset_of!(FsState, pf_slots) == 1752);
    assert!(std::mem::offset_of!(FsState, pf_thread) == 1784);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _RTL_CRITICAL_SECTION {
    pub DebugInfo: *mut _RTL_CRITICAL_SECTION_DEBUG,
    pub LockCount: i32,
    pub RecursionCount: i32,
    pub OwningThread: *mut c_void,
    pub LockSemaphore: *mut c_void,
    pub SpinCount: u64,
}
const _: () = {
    assert!(size_of::<_RTL_CRITICAL_SECTION>() == 40);
    assert!(align_of::<_RTL_CRITICAL_SECTION>() == 8);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, DebugInfo) == 0);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, LockCount) == 8);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, RecursionCount) == 12);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, OwningThread) == 16);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, LockSemaphore) == 24);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION, SpinCount) == 32);
};
#[repr(C)]
pub struct FsPrefetchSlot {
    pub idx: i32,
    pub img: Option<Box<XImage>>,
}
const _: () = {
    assert!(size_of::<FsPrefetchSlot>() == 16);
    assert!(align_of::<FsPrefetchSlot>() == 8);
    assert!(std::mem::offset_of!(FsPrefetchSlot, idx) == 0);
    assert!(std::mem::offset_of!(FsPrefetchSlot, img) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _RTL_CONDITION_VARIABLE {
    pub Ptr: *mut c_void,
}
const _: () = {
    assert!(size_of::<_RTL_CONDITION_VARIABLE>() == 8);
    assert!(align_of::<_RTL_CONDITION_VARIABLE>() == 8);
    assert!(std::mem::offset_of!(_RTL_CONDITION_VARIABLE, Ptr) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCREATESTRUCTW {
    pub lpCreateParams: *mut c_void,
    pub hInstance: *mut HINSTANCE__,
    pub hMenu: *mut HMENU__,
    pub hwndParent: *mut HWND__,
    pub cy: i32,
    pub cx: i32,
    pub y: i32,
    pub x: i32,
    pub style: i32,
    pub lpszName: *mut u16,
    pub lpszClass: *mut u16,
    pub dwExStyle: u32,
}
const _: () = {
    assert!(size_of::<tagCREATESTRUCTW>() == 80);
    assert!(align_of::<tagCREATESTRUCTW>() == 8);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, lpCreateParams) == 0);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, hInstance) == 8);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, hMenu) == 16);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, hwndParent) == 24);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, cy) == 32);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, cx) == 36);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, y) == 40);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, x) == 44);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, style) == 48);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, lpszName) == 56);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, lpszClass) == 64);
    assert!(std::mem::offset_of!(tagCREATESTRUCTW, dwExStyle) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout145133 {
    pub t: *mut u16,
    pub id: i32,
}
const _: () = {
    assert!(size_of::<Layout145133>() == 16);
    assert!(align_of::<Layout145133>() == 8);
    assert!(std::mem::offset_of!(Layout145133, t) == 0);
    assert!(std::mem::offset_of!(Layout145133, id) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout145161 {
    pub t: *mut u16,
    pub id: i32,
    pub w: i32,
}
const _: () = {
    assert!(size_of::<Layout145161>() == 16);
    assert!(align_of::<Layout145161>() == 8);
    assert!(std::mem::offset_of!(Layout145161, t) == 0);
    assert!(std::mem::offset_of!(Layout145161, id) == 8);
    assert!(std::mem::offset_of!(Layout145161, w) == 12);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagMSG {
    pub hwnd: *mut HWND__,
    pub message: u32,
    pub wParam: u64,
    pub lParam: i64,
    pub time: u32,
    pub pt: tagPOINT,
}
const _: () = {
    assert!(size_of::<tagMSG>() == 48);
    assert!(align_of::<tagMSG>() == 8);
    assert!(std::mem::offset_of!(tagMSG, hwnd) == 0);
    assert!(std::mem::offset_of!(tagMSG, message) == 8);
    assert!(std::mem::offset_of!(tagMSG, wParam) == 16);
    assert!(std::mem::offset_of!(tagMSG, lParam) == 24);
    assert!(std::mem::offset_of!(tagMSG, time) == 32);
    assert!(std::mem::offset_of!(tagMSG, pt) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagNMHDR {
    pub hwndFrom: *mut HWND__,
    pub idFrom: u64,
    pub code: u32,
}
const _: () = {
    assert!(size_of::<tagNMHDR>() == 24);
    assert!(align_of::<tagNMHDR>() == 8);
    assert!(std::mem::offset_of!(tagNMHDR, hwndFrom) == 0);
    assert!(std::mem::offset_of!(tagNMHDR, idFrom) == 8);
    assert!(std::mem::offset_of!(tagNMHDR, code) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagNMCUSTOMDRAWINFO {
    pub hdr: tagNMHDR,
    pub dwDrawStage: u32,
    pub hdc: *mut HDC__,
    pub rc: tagRECT,
    pub dwItemSpec: u64,
    pub uItemState: u32,
    pub lItemlParam: i64,
}
const _: () = {
    assert!(size_of::<tagNMCUSTOMDRAWINFO>() == 80);
    assert!(align_of::<tagNMCUSTOMDRAWINFO>() == 8);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, hdr) == 0);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, dwDrawStage) == 24);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, hdc) == 32);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, rc) == 40);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, dwItemSpec) == 56);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, uItemState) == 64);
    assert!(std::mem::offset_of!(tagNMCUSTOMDRAWINFO, lItemlParam) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HMONITOR__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HMONITOR__>() == 4);
    assert!(align_of::<HMONITOR__>() == 4);
    assert!(std::mem::offset_of!(HMONITOR__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagMONITORINFO {
    pub cbSize: u32,
    pub rcMonitor: tagRECT,
    pub rcWork: tagRECT,
    pub dwFlags: u32,
}
const _: () = {
    assert!(size_of::<tagMONITORINFO>() == 40);
    assert!(align_of::<tagMONITORINFO>() == 4);
    assert!(std::mem::offset_of!(tagMONITORINFO, cbSize) == 0);
    assert!(std::mem::offset_of!(tagMONITORINFO, rcMonitor) == 4);
    assert!(std::mem::offset_of!(tagMONITORINFO, rcWork) == 20);
    assert!(std::mem::offset_of!(tagMONITORINFO, dwFlags) == 36);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct InputState {
    pub buf: *mut u16,
    pub cap: u64,
    pub ok: bool,
    pub edit: *mut HWND__,
}
const _: () = {
    assert!(size_of::<InputState>() == 32);
    assert!(align_of::<InputState>() == 8);
    assert!(std::mem::offset_of!(InputState, buf) == 0);
    assert!(std::mem::offset_of!(InputState, cap) == 8);
    assert!(std::mem::offset_of!(InputState, ok) == 16);
    assert!(std::mem::offset_of!(InputState, edit) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct MsgBoxState {
    pub text: *mut u16,
    pub flags: u32,
    pub result: i32,
    pub cancel_result: i32,
    pub default_result: i32,
    pub text_rc: tagRECT,
    pub footer_y: i32,
}
const _: () = {
    assert!(size_of::<MsgBoxState>() == 48);
    assert!(align_of::<MsgBoxState>() == 8);
    assert!(std::mem::offset_of!(MsgBoxState, text) == 0);
    assert!(std::mem::offset_of!(MsgBoxState, flags) == 8);
    assert!(std::mem::offset_of!(MsgBoxState, result) == 12);
    assert!(std::mem::offset_of!(MsgBoxState, cancel_result) == 16);
    assert!(std::mem::offset_of!(MsgBoxState, default_result) == 20);
    assert!(std::mem::offset_of!(MsgBoxState, text_rc) == 24);
    assert!(std::mem::offset_of!(MsgBoxState, footer_y) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct ResizeState {
    pub src: *mut XImage,
    pub result: *mut XImage,
    pub edW: *mut HWND__,
    pub edH: *mut HWND__,
    pub chkAsp: *mut HWND__,
    pub cmbAlg: *mut HWND__,
    pub updating: bool,
}
const _: () = {
    assert!(size_of::<ResizeState>() == 56);
    assert!(align_of::<ResizeState>() == 8);
    assert!(std::mem::offset_of!(ResizeState, src) == 0);
    assert!(std::mem::offset_of!(ResizeState, result) == 8);
    assert!(std::mem::offset_of!(ResizeState, edW) == 16);
    assert!(std::mem::offset_of!(ResizeState, edH) == 24);
    assert!(std::mem::offset_of!(ResizeState, chkAsp) == 32);
    assert!(std::mem::offset_of!(ResizeState, cmbAlg) == 40);
    assert!(std::mem::offset_of!(ResizeState, updating) == 48);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct CropState {
    pub src: *mut XImage,
    pub result: *mut XImage,
    pub cmb_ratio: *mut HWND__,
    pub lbl_info: *mut HWND__,
    pub drag: bool,
    pub p1: tagPOINT,
    pub p2: tagPOINT,
    pub aspect: f64,
    pub img_rect: tagRECT,
}
const _: () = {
    assert!(size_of::<CropState>() == 80);
    assert!(align_of::<CropState>() == 8);
    assert!(std::mem::offset_of!(CropState, src) == 0);
    assert!(std::mem::offset_of!(CropState, result) == 8);
    assert!(std::mem::offset_of!(CropState, cmb_ratio) == 16);
    assert!(std::mem::offset_of!(CropState, lbl_info) == 24);
    assert!(std::mem::offset_of!(CropState, drag) == 32);
    assert!(std::mem::offset_of!(CropState, p1) == 36);
    assert!(std::mem::offset_of!(CropState, p2) == 44);
    assert!(std::mem::offset_of!(CropState, aspect) == 56);
    assert!(std::mem::offset_of!(CropState, img_rect) == 64);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct DrawBoardState {
    pub src: *mut XImage,
    pub preview: *mut XImage,
    pub result: *mut XImage,
    pub annots: [XAnnotation; 256],
    pub count: i32,
    pub draft: XAnnotation,
    pub drawing: bool,
    pub cmb_tool: *mut HWND__,
    pub cmb_col: *mut HWND__,
    pub ed_text: *mut HWND__,
    pub chk_shadow: *mut HWND__,
    pub img_rect: tagRECT,
}
const _: () = {
    assert!(size_of::<DrawBoardState>() == 78216);
    assert!(align_of::<DrawBoardState>() == 8);
    assert!(std::mem::offset_of!(DrawBoardState, src) == 0);
    assert!(std::mem::offset_of!(DrawBoardState, preview) == 8);
    assert!(std::mem::offset_of!(DrawBoardState, result) == 16);
    assert!(std::mem::offset_of!(DrawBoardState, annots) == 24);
    assert!(std::mem::offset_of!(DrawBoardState, count) == 77848);
    assert!(std::mem::offset_of!(DrawBoardState, draft) == 77856);
    assert!(std::mem::offset_of!(DrawBoardState, drawing) == 78160);
    assert!(std::mem::offset_of!(DrawBoardState, cmb_tool) == 78168);
    assert!(std::mem::offset_of!(DrawBoardState, cmb_col) == 78176);
    assert!(std::mem::offset_of!(DrawBoardState, ed_text) == 78184);
    assert!(std::mem::offset_of!(DrawBoardState, chk_shadow) == 78192);
    assert!(std::mem::offset_of!(DrawBoardState, img_rect) == 78200);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct AdjustState {
    pub full_src: *mut XImage,
    pub prev_src: *mut XImage,
    pub prev_out: *mut XImage,
    pub result: *mut XImage,
    pub mode: i32,
    pub fx: i32,
    pub cmb_mode: *mut HWND__,
    pub cmb_fx: *mut HWND__,
    pub sl: [*mut HWND__; 6],
}
const _: () = {
    assert!(size_of::<AdjustState>() == 104);
    assert!(align_of::<AdjustState>() == 8);
    assert!(std::mem::offset_of!(AdjustState, full_src) == 0);
    assert!(std::mem::offset_of!(AdjustState, prev_src) == 8);
    assert!(std::mem::offset_of!(AdjustState, prev_out) == 16);
    assert!(std::mem::offset_of!(AdjustState, result) == 24);
    assert!(std::mem::offset_of!(AdjustState, mode) == 32);
    assert!(std::mem::offset_of!(AdjustState, fx) == 36);
    assert!(std::mem::offset_of!(AdjustState, cmb_mode) == 40);
    assert!(std::mem::offset_of!(AdjustState, cmb_fx) == 48);
    assert!(std::mem::offset_of!(AdjustState, sl) == 56);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct SaveAsState {
    pub src: *mut XImage,
    pub src_path: *mut u16,
    pub out_saved: *mut u16,
    pub ok: bool,
    pub cmb_fmt: *mut HWND__,
    pub sl_qual: *mut HWND__,
    pub lbl_size: *mut HWND__,
    pub encoded: *mut u8,
    pub encoded_sz: u64,
    pub comp_prev: *mut XImage,
}
const _: () = {
    assert!(size_of::<SaveAsState>() == 80);
    assert!(align_of::<SaveAsState>() == 8);
    assert!(std::mem::offset_of!(SaveAsState, src) == 0);
    assert!(std::mem::offset_of!(SaveAsState, src_path) == 8);
    assert!(std::mem::offset_of!(SaveAsState, out_saved) == 16);
    assert!(std::mem::offset_of!(SaveAsState, ok) == 24);
    assert!(std::mem::offset_of!(SaveAsState, cmb_fmt) == 32);
    assert!(std::mem::offset_of!(SaveAsState, sl_qual) == 40);
    assert!(std::mem::offset_of!(SaveAsState, lbl_size) == 48);
    assert!(std::mem::offset_of!(SaveAsState, encoded) == 56);
    assert!(std::mem::offset_of!(SaveAsState, encoded_sz) == 64);
    assert!(std::mem::offset_of!(SaveAsState, comp_prev) == 72);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagOFNW {
    pub lStructSize: u32,
    pub hwndOwner: *mut HWND__,
    pub hInstance: *mut HINSTANCE__,
    pub lpstrFilter: *mut u16,
    pub lpstrCustomFilter: *mut u16,
    pub nMaxCustFilter: u32,
    pub nFilterIndex: u32,
    pub lpstrFile: *mut u16,
    pub nMaxFile: u32,
    pub lpstrFileTitle: *mut u16,
    pub nMaxFileTitle: u32,
    pub lpstrInitialDir: *mut u16,
    pub lpstrTitle: *mut u16,
    pub Flags: u32,
    pub nFileOffset: u16,
    pub nFileExtension: u16,
    pub lpstrDefExt: *mut u16,
    pub lCustData: i64,
    pub lpfnHook: *mut c_void,
    pub lpTemplateName: *mut u16,
    pub pvReserved: *mut c_void,
    pub dwReserved: u32,
    pub FlagsEx: u32,
}
const _: () = {
    assert!(size_of::<tagOFNW>() == 152);
    assert!(align_of::<tagOFNW>() == 8);
    assert!(std::mem::offset_of!(tagOFNW, lStructSize) == 0);
    assert!(std::mem::offset_of!(tagOFNW, hwndOwner) == 8);
    assert!(std::mem::offset_of!(tagOFNW, hInstance) == 16);
    assert!(std::mem::offset_of!(tagOFNW, lpstrFilter) == 24);
    assert!(std::mem::offset_of!(tagOFNW, lpstrCustomFilter) == 32);
    assert!(std::mem::offset_of!(tagOFNW, nMaxCustFilter) == 40);
    assert!(std::mem::offset_of!(tagOFNW, nFilterIndex) == 44);
    assert!(std::mem::offset_of!(tagOFNW, lpstrFile) == 48);
    assert!(std::mem::offset_of!(tagOFNW, nMaxFile) == 56);
    assert!(std::mem::offset_of!(tagOFNW, lpstrFileTitle) == 64);
    assert!(std::mem::offset_of!(tagOFNW, nMaxFileTitle) == 72);
    assert!(std::mem::offset_of!(tagOFNW, lpstrInitialDir) == 80);
    assert!(std::mem::offset_of!(tagOFNW, lpstrTitle) == 88);
    assert!(std::mem::offset_of!(tagOFNW, Flags) == 96);
    assert!(std::mem::offset_of!(tagOFNW, nFileOffset) == 100);
    assert!(std::mem::offset_of!(tagOFNW, nFileExtension) == 102);
    assert!(std::mem::offset_of!(tagOFNW, lpstrDefExt) == 104);
    assert!(std::mem::offset_of!(tagOFNW, lCustData) == 112);
    assert!(std::mem::offset_of!(tagOFNW, lpfnHook) == 120);
    assert!(std::mem::offset_of!(tagOFNW, lpTemplateName) == 128);
    assert!(std::mem::offset_of!(tagOFNW, pvReserved) == 136);
    assert!(std::mem::offset_of!(tagOFNW, dwReserved) == 144);
    assert!(std::mem::offset_of!(tagOFNW, FlagsEx) == 148);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct CompareState {
    pub canvases: [*mut HWND__; 4],
    pub labels: [*mut HWND__; 4],
    pub del_btns: [*mut HWND__; 4],
    pub count: i32,
    pub chk_sync: *mut HWND__,
    pub syncing: bool,
    pub paths: [*mut u16; 4],
}
const _: () = {
    assert!(size_of::<CompareState>() == 152);
    assert!(align_of::<CompareState>() == 8);
    assert!(std::mem::offset_of!(CompareState, canvases) == 0);
    assert!(std::mem::offset_of!(CompareState, labels) == 32);
    assert!(std::mem::offset_of!(CompareState, del_btns) == 64);
    assert!(std::mem::offset_of!(CompareState, count) == 96);
    assert!(std::mem::offset_of!(CompareState, chk_sync) == 104);
    assert!(std::mem::offset_of!(CompareState, syncing) == 112);
    assert!(std::mem::offset_of!(CompareState, paths) == 120);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct SlideState {
    pub paths: *mut *mut u16,
    pub count: i32,
    pub idx: i32,
    pub prev_img: *mut XImage,
    pub cur_img: *mut XImage,
    pub frames: [*mut HBITMAP__; 3],
    pub pixels: [*mut u32; 3],
    pub frame_w: i32,
    pub frame_h: i32,
    pub transition_start: u64,
    pub trans_id: i32,
    pub random_trans: bool,
    pub progress: f64,
    pub playing: bool,
    pub paused: bool,
    pub music_path: [u16; 260],
    pub cmb_trans: *mut HWND__,
    pub chk_rand: *mut HWND__,
    pub ed_sec: *mut HWND__,
    pub ed_music: *mut HWND__,
}
const _: () = {
    assert!(size_of::<SlideState>() == 672);
    assert!(align_of::<SlideState>() == 8);
    assert!(std::mem::offset_of!(SlideState, paths) == 0);
    assert!(std::mem::offset_of!(SlideState, count) == 8);
    assert!(std::mem::offset_of!(SlideState, idx) == 12);
    assert!(std::mem::offset_of!(SlideState, prev_img) == 16);
    assert!(std::mem::offset_of!(SlideState, cur_img) == 24);
    assert!(std::mem::offset_of!(SlideState, frames) == 32);
    assert!(std::mem::offset_of!(SlideState, pixels) == 56);
    assert!(std::mem::offset_of!(SlideState, frame_w) == 80);
    assert!(std::mem::offset_of!(SlideState, frame_h) == 84);
    assert!(std::mem::offset_of!(SlideState, transition_start) == 88);
    assert!(std::mem::offset_of!(SlideState, trans_id) == 96);
    assert!(std::mem::offset_of!(SlideState, random_trans) == 100);
    assert!(std::mem::offset_of!(SlideState, progress) == 104);
    assert!(std::mem::offset_of!(SlideState, playing) == 112);
    assert!(std::mem::offset_of!(SlideState, paused) == 113);
    assert!(std::mem::offset_of!(SlideState, music_path) == 114);
    assert!(std::mem::offset_of!(SlideState, cmb_trans) == 640);
    assert!(std::mem::offset_of!(SlideState, chk_rand) == 648);
    assert!(std::mem::offset_of!(SlideState, ed_sec) == 656);
    assert!(std::mem::offset_of!(SlideState, ed_music) == 664);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct BatchDlgState {
    pub files: *mut *mut u16,
    pub count: i32,
    pub ed_out: *mut HWND__,
    pub cmb_fmt: *mut HWND__,
    pub ed_q: *mut HWND__,
    pub chk_res: *mut HWND__,
    pub ed_w: *mut HWND__,
    pub ed_h: *mut HWND__,
    pub cmb_alg: *mut HWND__,
    pub chk_gray: *mut HWND__,
    pub ed_wm: *mut HWND__,
    pub ed_tmpl: *mut HWND__,
    pub ed_start: *mut HWND__,
    pub ed_srch: *mut HWND__,
    pub ed_repl: *mut HWND__,
    pub cmb_case: *mut HWND__,
}
const _: () = {
    assert!(size_of::<BatchDlgState>() == 128);
    assert!(align_of::<BatchDlgState>() == 8);
    assert!(std::mem::offset_of!(BatchDlgState, files) == 0);
    assert!(std::mem::offset_of!(BatchDlgState, count) == 8);
    assert!(std::mem::offset_of!(BatchDlgState, ed_out) == 16);
    assert!(std::mem::offset_of!(BatchDlgState, cmb_fmt) == 24);
    assert!(std::mem::offset_of!(BatchDlgState, ed_q) == 32);
    assert!(std::mem::offset_of!(BatchDlgState, chk_res) == 40);
    assert!(std::mem::offset_of!(BatchDlgState, ed_w) == 48);
    assert!(std::mem::offset_of!(BatchDlgState, ed_h) == 56);
    assert!(std::mem::offset_of!(BatchDlgState, cmb_alg) == 64);
    assert!(std::mem::offset_of!(BatchDlgState, chk_gray) == 72);
    assert!(std::mem::offset_of!(BatchDlgState, ed_wm) == 80);
    assert!(std::mem::offset_of!(BatchDlgState, ed_tmpl) == 88);
    assert!(std::mem::offset_of!(BatchDlgState, ed_start) == 96);
    assert!(std::mem::offset_of!(BatchDlgState, ed_srch) == 104);
    assert!(std::mem::offset_of!(BatchDlgState, ed_repl) == 112);
    assert!(std::mem::offset_of!(BatchDlgState, cmb_case) == 120);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct ExifDlgState {
    pub path: *mut u16,
    pub ed_com: *mut HWND__,
}
const _: () = {
    assert!(size_of::<ExifDlgState>() == 16);
    assert!(align_of::<ExifDlgState>() == 8);
    assert!(std::mem::offset_of!(ExifDlgState, path) == 0);
    assert!(std::mem::offset_of!(ExifDlgState, ed_com) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct SetDlgState {
    pub saved: bool,
    pub prev_theme: i32,
    pub custom_upd_hours: i32,
    pub has_custom_upd_hours: bool,
    pub cmb_theme: *mut HWND__,
    pub chk_upd: *mut HWND__,
    pub cmb_upd_freq: *mut HWND__,
    pub ed_owner: *mut HWND__,
    pub ed_repo: *mut HWND__,
    pub chk_port: *mut HWND__,
    pub chk_dual: *mut HWND__,
    pub chk_esc_exit: *mut HWND__,
    pub cmb_wheel: *mut HWND__,
    pub chk_click: *mut HWND__,
    pub chk_rot: *mut HWND__,
    pub chk_smooth: *mut HWND__,
    pub chk_mag: *mut HWND__,
    pub ed_msz: *mut HWND__,
    pub ed_mzm: *mut HWND__,
    pub cmb_mshp: *mut HWND__,
    pub ed_ext_exe: *mut HWND__,
}
const _: () = {
    assert!(size_of::<SetDlgState>() == 152);
    assert!(align_of::<SetDlgState>() == 8);
    assert!(std::mem::offset_of!(SetDlgState, saved) == 0);
    assert!(std::mem::offset_of!(SetDlgState, prev_theme) == 4);
    assert!(std::mem::offset_of!(SetDlgState, custom_upd_hours) == 8);
    assert!(std::mem::offset_of!(SetDlgState, has_custom_upd_hours) == 12);
    assert!(std::mem::offset_of!(SetDlgState, cmb_theme) == 16);
    assert!(std::mem::offset_of!(SetDlgState, chk_upd) == 24);
    assert!(std::mem::offset_of!(SetDlgState, cmb_upd_freq) == 32);
    assert!(std::mem::offset_of!(SetDlgState, ed_owner) == 40);
    assert!(std::mem::offset_of!(SetDlgState, ed_repo) == 48);
    assert!(std::mem::offset_of!(SetDlgState, chk_port) == 56);
    assert!(std::mem::offset_of!(SetDlgState, chk_dual) == 64);
    assert!(std::mem::offset_of!(SetDlgState, chk_esc_exit) == 72);
    assert!(std::mem::offset_of!(SetDlgState, cmb_wheel) == 80);
    assert!(std::mem::offset_of!(SetDlgState, chk_click) == 88);
    assert!(std::mem::offset_of!(SetDlgState, chk_rot) == 96);
    assert!(std::mem::offset_of!(SetDlgState, chk_smooth) == 104);
    assert!(std::mem::offset_of!(SetDlgState, chk_mag) == 112);
    assert!(std::mem::offset_of!(SetDlgState, ed_msz) == 120);
    assert!(std::mem::offset_of!(SetDlgState, ed_mzm) == 128);
    assert!(std::mem::offset_of!(SetDlgState, cmb_mshp) == 136);
    assert!(std::mem::offset_of!(SetDlgState, ed_ext_exe) == 144);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UpdateDlgState {
    pub heading: [u16; 160],
    pub subline: [u16; 160],
    pub ed_notes: *mut HWND__,
    pub footer_y: i32,
    pub action: i32,
    pub default_action: i32,
}
const _: () = {
    assert!(size_of::<UpdateDlgState>() == 664);
    assert!(align_of::<UpdateDlgState>() == 8);
    assert!(std::mem::offset_of!(UpdateDlgState, heading) == 0);
    assert!(std::mem::offset_of!(UpdateDlgState, subline) == 320);
    assert!(std::mem::offset_of!(UpdateDlgState, ed_notes) == 640);
    assert!(std::mem::offset_of!(UpdateDlgState, footer_y) == 648);
    assert!(std::mem::offset_of!(UpdateDlgState, action) == 652);
    assert!(std::mem::offset_of!(UpdateDlgState, default_action) == 656);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct CapState {
    pub full: *mut XImage,
    pub freehand: bool,
    pub result: *mut XImage,
    pub drag: bool,
    pub p1: tagPOINT,
    pub p2: tagPOINT,
    pub pts: *mut tagPOINT,
    pub pt_cnt: i32,
}
const _: () = {
    assert!(size_of::<CapState>() == 64);
    assert!(align_of::<CapState>() == 8);
    assert!(std::mem::offset_of!(CapState, full) == 0);
    assert!(std::mem::offset_of!(CapState, freehand) == 8);
    assert!(std::mem::offset_of!(CapState, result) == 16);
    assert!(std::mem::offset_of!(CapState, drag) == 24);
    assert!(std::mem::offset_of!(CapState, p1) == 28);
    assert!(std::mem::offset_of!(CapState, p2) == 36);
    assert!(std::mem::offset_of!(CapState, pts) == 48);
    assert!(std::mem::offset_of!(CapState, pt_cnt) == 56);
};
#[repr(C)]
pub struct AppState {
    pub hwnd: *mut HWND__,
    pub hInst: *mut HINSTANCE__,
    pub addr_edit: *mut HWND__,
    pub filter_edit: *mut HWND__,
    pub chk_tagged: *mut HWND__,
    pub cmb_rating: *mut HWND__,
    pub cmb_sort: *mut HWND__,
    pub btn_sortdir: *mut HWND__,
    pub thumb_slider: *mut HWND__,
    pub btn_theme: *mut HWND__,
    pub tree: *mut HWND__,
    pub preview_canvas: *mut HWND__,
    pub histogram: *mut HWND__,
    pub thumb_grid: *mut HWND__,
    pub statusbar: *mut HWND__,
    pub mirror_fs: *mut HWND__,
    pub current_folder: [u16; 260],
    pub tree_root: [u16; 260],
    pub tree_syncing: bool,
    pub tree_user_nav: bool,
    pub all_items: *mut XBrowserItem,
    pub all_count: i32,
    pub vis_indices: *mut i32,
    pub vis_count: i32,
    pub selected_vis: i32,
    pub selected_flags: *mut bool,
    pub scroll_y: i32,
    pub session: XEditSession,
    // Keep the original AppState layout. The preview is now a local value.
    pub reserved_preview: usize,
    pub frame_idx: i32,
    pub frame_cnt: i32,
    pub pending_update: XUpdateRelease,
    pub has_pending_update: bool,
    pub update_check_inflight: bool,
    pub update_prompt_open: bool,
    pub deferred_update: XUpdateRelease,
    pub has_deferred_update: bool,
    pub status_parts: [[u16; 256]; 4],
    pub thumb_cs: _RTL_CRITICAL_SECTION,
    pub thumb_cv: _RTL_CONDITION_VARIABLE,
    pub thumb_cs_ready: bool,
    pub thumb_threads: [*mut c_void; 12],
    pub thumb_worker_count: i32,
    pub thumb_gen: i32,
    pub thumb_stop: i32,
    pub thumb_repaint_pending: i32,
    pub thumb_repaint_timer_active: bool,
    pub thumb_repaint_dirty: bool,
    pub thumb_active_workers: i32,
    pub vis_first_hint: i32,
    pub vis_last_hint: i32,
    pub ring_down: i32,
    pub ring_up: i32,
    pub thumb_mem_bytes: u64,
    pub retired_thumbs: *mut *mut XImage,
    pub retired_count: i32,
    pub retired_cap: i32,
    pub in_live_resize: i32,
    pub last_was_maximized: bool,
    pub prev_cs: _RTL_CRITICAL_SECTION,
    pub prev_cv: _RTL_CONDITION_VARIABLE,
    pub prev_cs_ready: bool,
    pub prev_thread: *mut c_void,
    pub prev_stop: bool,
    pub prev_gen: i32,
    pub prev_pending: bool,
    pub prev_req_path: [u16; 260],
    pub prev_req_frame: i32,
    pub prev_req_vis_idx: i32,
    pub thumb_buf_dc: *mut HDC__,
    pub thumb_buf_bm: *mut HBITMAP__,
    pub thumb_buf_old: *mut c_void,
    pub thumb_buf_w: i32,
    pub thumb_buf_h: i32,
    pub last_sb_max: i32,
    pub last_sb_page: i32,
    pub last_sb_pos: i32,
    pub grid_pen_sel: *mut HPEN__,
    pub grid_pen_norm: *mut HPEN__,
    pub grid_br_cbg: *mut HBRUSH__,
    pub grid_br_tag1: *mut HBRUSH__,
    pub grid_br_tag0: *mut HBRUSH__,
    pub grid_br_star: *mut HBRUSH__,
    pub grid_br_ftab: *mut HBRUSH__,
    pub grid_br_fbod: *mut HBRUSH__,
    pub grid_br_fhi: *mut HBRUSH__,
    pub pending_open_path: [u16; 260],
    pub pending_show_cmd: i32,
}
const _: () = {
    assert!(size_of::<AppState>() == 16376);
    assert!(align_of::<AppState>() == 8);
    assert!(std::mem::offset_of!(AppState, hwnd) == 0);
    assert!(std::mem::offset_of!(AppState, hInst) == 8);
    assert!(std::mem::offset_of!(AppState, addr_edit) == 16);
    assert!(std::mem::offset_of!(AppState, filter_edit) == 24);
    assert!(std::mem::offset_of!(AppState, chk_tagged) == 32);
    assert!(std::mem::offset_of!(AppState, cmb_rating) == 40);
    assert!(std::mem::offset_of!(AppState, cmb_sort) == 48);
    assert!(std::mem::offset_of!(AppState, btn_sortdir) == 56);
    assert!(std::mem::offset_of!(AppState, thumb_slider) == 64);
    assert!(std::mem::offset_of!(AppState, btn_theme) == 72);
    assert!(std::mem::offset_of!(AppState, tree) == 80);
    assert!(std::mem::offset_of!(AppState, preview_canvas) == 88);
    assert!(std::mem::offset_of!(AppState, histogram) == 96);
    assert!(std::mem::offset_of!(AppState, thumb_grid) == 104);
    assert!(std::mem::offset_of!(AppState, statusbar) == 112);
    assert!(std::mem::offset_of!(AppState, mirror_fs) == 120);
    assert!(std::mem::offset_of!(AppState, current_folder) == 128);
    assert!(std::mem::offset_of!(AppState, tree_root) == 648);
    assert!(std::mem::offset_of!(AppState, tree_syncing) == 1168);
    assert!(std::mem::offset_of!(AppState, tree_user_nav) == 1169);
    assert!(std::mem::offset_of!(AppState, all_items) == 1176);
    assert!(std::mem::offset_of!(AppState, all_count) == 1184);
    assert!(std::mem::offset_of!(AppState, vis_indices) == 1192);
    assert!(std::mem::offset_of!(AppState, vis_count) == 1200);
    assert!(std::mem::offset_of!(AppState, selected_vis) == 1204);
    assert!(std::mem::offset_of!(AppState, selected_flags) == 1208);
    assert!(std::mem::offset_of!(AppState, scroll_y) == 1216);
    assert!(std::mem::offset_of!(AppState, session) == 1224);
    assert!(std::mem::offset_of!(AppState, reserved_preview) == 2256);
    assert!(std::mem::offset_of!(AppState, frame_idx) == 2264);
    assert!(std::mem::offset_of!(AppState, frame_cnt) == 2268);
    assert!(std::mem::offset_of!(AppState, pending_update) == 2272);
    assert!(std::mem::offset_of!(AppState, has_pending_update) == 7552);
    assert!(std::mem::offset_of!(AppState, update_check_inflight) == 7553);
    assert!(std::mem::offset_of!(AppState, update_prompt_open) == 7554);
    assert!(std::mem::offset_of!(AppState, deferred_update) == 7560);
    assert!(std::mem::offset_of!(AppState, has_deferred_update) == 12840);
    assert!(std::mem::offset_of!(AppState, status_parts) == 12842);
    assert!(std::mem::offset_of!(AppState, thumb_cs) == 14896);
    assert!(std::mem::offset_of!(AppState, thumb_cv) == 14936);
    assert!(std::mem::offset_of!(AppState, thumb_cs_ready) == 14944);
    assert!(std::mem::offset_of!(AppState, thumb_threads) == 14952);
    assert!(std::mem::offset_of!(AppState, thumb_worker_count) == 15048);
    assert!(std::mem::offset_of!(AppState, thumb_gen) == 15052);
    assert!(std::mem::offset_of!(AppState, thumb_stop) == 15056);
    assert!(std::mem::offset_of!(AppState, thumb_repaint_pending) == 15060);
    assert!(std::mem::offset_of!(AppState, thumb_repaint_timer_active) == 15064);
    assert!(std::mem::offset_of!(AppState, thumb_repaint_dirty) == 15065);
    assert!(std::mem::offset_of!(AppState, thumb_active_workers) == 15068);
    assert!(std::mem::offset_of!(AppState, vis_first_hint) == 15072);
    assert!(std::mem::offset_of!(AppState, vis_last_hint) == 15076);
    assert!(std::mem::offset_of!(AppState, ring_down) == 15080);
    assert!(std::mem::offset_of!(AppState, ring_up) == 15084);
    assert!(std::mem::offset_of!(AppState, thumb_mem_bytes) == 15088);
    assert!(std::mem::offset_of!(AppState, retired_thumbs) == 15096);
    assert!(std::mem::offset_of!(AppState, retired_count) == 15104);
    assert!(std::mem::offset_of!(AppState, retired_cap) == 15108);
    assert!(std::mem::offset_of!(AppState, in_live_resize) == 15112);
    assert!(std::mem::offset_of!(AppState, last_was_maximized) == 15116);
    assert!(std::mem::offset_of!(AppState, prev_cs) == 15120);
    assert!(std::mem::offset_of!(AppState, prev_cv) == 15160);
    assert!(std::mem::offset_of!(AppState, prev_cs_ready) == 15168);
    assert!(std::mem::offset_of!(AppState, prev_thread) == 15176);
    assert!(std::mem::offset_of!(AppState, prev_stop) == 15184);
    assert!(std::mem::offset_of!(AppState, prev_gen) == 15188);
    assert!(std::mem::offset_of!(AppState, prev_pending) == 15192);
    assert!(std::mem::offset_of!(AppState, prev_req_path) == 15194);
    assert!(std::mem::offset_of!(AppState, prev_req_frame) == 15716);
    assert!(std::mem::offset_of!(AppState, prev_req_vis_idx) == 15720);
    assert!(std::mem::offset_of!(AppState, thumb_buf_dc) == 15728);
    assert!(std::mem::offset_of!(AppState, thumb_buf_bm) == 15736);
    assert!(std::mem::offset_of!(AppState, thumb_buf_old) == 15744);
    assert!(std::mem::offset_of!(AppState, thumb_buf_w) == 15752);
    assert!(std::mem::offset_of!(AppState, thumb_buf_h) == 15756);
    assert!(std::mem::offset_of!(AppState, last_sb_max) == 15760);
    assert!(std::mem::offset_of!(AppState, last_sb_page) == 15764);
    assert!(std::mem::offset_of!(AppState, last_sb_pos) == 15768);
    assert!(std::mem::offset_of!(AppState, grid_pen_sel) == 15776);
    assert!(std::mem::offset_of!(AppState, grid_pen_norm) == 15784);
    assert!(std::mem::offset_of!(AppState, grid_br_cbg) == 15792);
    assert!(std::mem::offset_of!(AppState, grid_br_tag1) == 15800);
    assert!(std::mem::offset_of!(AppState, grid_br_tag0) == 15808);
    assert!(std::mem::offset_of!(AppState, grid_br_star) == 15816);
    assert!(std::mem::offset_of!(AppState, grid_br_ftab) == 15824);
    assert!(std::mem::offset_of!(AppState, grid_br_fbod) == 15832);
    assert!(std::mem::offset_of!(AppState, grid_br_fhi) == 15840);
    assert!(std::mem::offset_of!(AppState, pending_open_path) == 15848);
    assert!(std::mem::offset_of!(AppState, pending_show_cmd) == 16368);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct XBrowserItem {
    pub file_path: [u16; 260],
    pub file_name: [u16; 260],
    pub is_folder: bool,
    pub file_size: i64,
    pub modified: _FILETIME,
    pub width: i32,
    pub height: i32,
    pub is_tagged: bool,
    pub rating: i32,
    pub custom_order: i32,
    pub thumb: *mut XImage,
    pub thumb_state: i32,
    pub thumb_target_w: i32,
    pub thumb_target_h: i32,
    pub thumb_loaded: bool,
}
const _: () = {
    assert!(size_of::<XBrowserItem>() == 1112);
    assert!(align_of::<XBrowserItem>() == 8);
    assert!(std::mem::offset_of!(XBrowserItem, file_path) == 0);
    assert!(std::mem::offset_of!(XBrowserItem, file_name) == 520);
    assert!(std::mem::offset_of!(XBrowserItem, is_folder) == 1040);
    assert!(std::mem::offset_of!(XBrowserItem, file_size) == 1048);
    assert!(std::mem::offset_of!(XBrowserItem, modified) == 1056);
    assert!(std::mem::offset_of!(XBrowserItem, width) == 1064);
    assert!(std::mem::offset_of!(XBrowserItem, height) == 1068);
    assert!(std::mem::offset_of!(XBrowserItem, is_tagged) == 1072);
    assert!(std::mem::offset_of!(XBrowserItem, rating) == 1076);
    assert!(std::mem::offset_of!(XBrowserItem, custom_order) == 1080);
    assert!(std::mem::offset_of!(XBrowserItem, thumb) == 1088);
    assert!(std::mem::offset_of!(XBrowserItem, thumb_state) == 1096);
    assert!(std::mem::offset_of!(XBrowserItem, thumb_target_w) == 1100);
    assert!(std::mem::offset_of!(XBrowserItem, thumb_target_h) == 1104);
    assert!(std::mem::offset_of!(XBrowserItem, thumb_loaded) == 1108);
};
pub struct PreviewLoadResult {
    pub gen_: i32,
    pub vis_idx: i32,
    pub frame_idx: i32,
    pub frame_cnt: i32,
    pub path: [u16; 260],
    pub img: Box<XImage>,
    pub hist: XHistogram,
    pub anim: Vec<XAnimFrame>,
}
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _TREEITEM(pub [u8; 0]);
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagTVINSERTSTRUCTW {
    pub hParent: *mut _TREEITEM,
    pub hInsertAfter: *mut _TREEITEM,
    pub inner2: Layout63906,
}
const _: () = {
    assert!(size_of::<tagTVINSERTSTRUCTW>() == 96);
    assert!(align_of::<tagTVINSERTSTRUCTW>() == 8);
    assert!(std::mem::offset_of!(tagTVINSERTSTRUCTW, hParent) == 0);
    assert!(std::mem::offset_of!(tagTVINSERTSTRUCTW, hInsertAfter) == 8);
    assert!(std::mem::offset_of!(tagTVINSERTSTRUCTW, inner2) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagTVITEMW {
    pub mask: u32,
    pub hItem: *mut _TREEITEM,
    pub state: u32,
    pub stateMask: u32,
    pub pszText: *mut u16,
    pub cchTextMax: i32,
    pub iImage: i32,
    pub iSelectedImage: i32,
    pub cChildren: i32,
    pub lParam: i64,
}
const _: () = {
    assert!(size_of::<tagTVITEMW>() == 56);
    assert!(align_of::<tagTVITEMW>() == 8);
    assert!(std::mem::offset_of!(tagTVITEMW, mask) == 0);
    assert!(std::mem::offset_of!(tagTVITEMW, hItem) == 8);
    assert!(std::mem::offset_of!(tagTVITEMW, state) == 16);
    assert!(std::mem::offset_of!(tagTVITEMW, stateMask) == 20);
    assert!(std::mem::offset_of!(tagTVITEMW, pszText) == 24);
    assert!(std::mem::offset_of!(tagTVITEMW, cchTextMax) == 32);
    assert!(std::mem::offset_of!(tagTVITEMW, iImage) == 36);
    assert!(std::mem::offset_of!(tagTVITEMW, iSelectedImage) == 40);
    assert!(std::mem::offset_of!(tagTVITEMW, cChildren) == 44);
    assert!(std::mem::offset_of!(tagTVITEMW, lParam) == 48);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagSCROLLINFO {
    pub cbSize: u32,
    pub fMask: u32,
    pub nMin: i32,
    pub nMax: i32,
    pub nPage: u32,
    pub nPos: i32,
    pub nTrackPos: i32,
}
const _: () = {
    assert!(size_of::<tagSCROLLINFO>() == 28);
    assert!(align_of::<tagSCROLLINFO>() == 4);
    assert!(std::mem::offset_of!(tagSCROLLINFO, cbSize) == 0);
    assert!(std::mem::offset_of!(tagSCROLLINFO, fMask) == 4);
    assert!(std::mem::offset_of!(tagSCROLLINFO, nMin) == 8);
    assert!(std::mem::offset_of!(tagSCROLLINFO, nMax) == 12);
    assert!(std::mem::offset_of!(tagSCROLLINFO, nPage) == 16);
    assert!(std::mem::offset_of!(tagSCROLLINFO, nPos) == 20);
    assert!(std::mem::offset_of!(tagSCROLLINFO, nTrackPos) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct ThumbPaintSnap {
    pub vi: i32,
    pub row: i32,
    pub col: i32,
    pub it: *mut XBrowserItem,
    pub thumb: *mut XImage,
    pub thumb_state: i32,
    pub width: i32,
    pub height: i32,
}
const _: () = {
    assert!(size_of::<ThumbPaintSnap>() == 48);
    assert!(align_of::<ThumbPaintSnap>() == 8);
    assert!(std::mem::offset_of!(ThumbPaintSnap, vi) == 0);
    assert!(std::mem::offset_of!(ThumbPaintSnap, row) == 4);
    assert!(std::mem::offset_of!(ThumbPaintSnap, col) == 8);
    assert!(std::mem::offset_of!(ThumbPaintSnap, it) == 16);
    assert!(std::mem::offset_of!(ThumbPaintSnap, thumb) == 24);
    assert!(std::mem::offset_of!(ThumbPaintSnap, thumb_state) == 32);
    assert!(std::mem::offset_of!(ThumbPaintSnap, width) == 36);
    assert!(std::mem::offset_of!(ThumbPaintSnap, height) == 40);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UpdateCheckReq {
    pub target: *mut HWND__,
    pub owner: [u16; 64],
    pub repo: [u16; 64],
}
const _: () = {
    assert!(size_of::<UpdateCheckReq>() == 264);
    assert!(align_of::<UpdateCheckReq>() == 8);
    assert!(std::mem::offset_of!(UpdateCheckReq, target) == 0);
    assert!(std::mem::offset_of!(UpdateCheckReq, owner) == 8);
    assert!(std::mem::offset_of!(UpdateCheckReq, repo) == 136);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagWINDOWPLACEMENT {
    pub length: u32,
    pub flags: u32,
    pub showCmd: u32,
    pub ptMinPosition: tagPOINT,
    pub ptMaxPosition: tagPOINT,
    pub rcNormalPosition: tagRECT,
}
const _: () = {
    assert!(size_of::<tagWINDOWPLACEMENT>() == 44);
    assert!(align_of::<tagWINDOWPLACEMENT>() == 4);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, length) == 0);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, flags) == 4);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, showCmd) == 8);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, ptMinPosition) == 12);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, ptMaxPosition) == 20);
    assert!(std::mem::offset_of!(tagWINDOWPLACEMENT, rcNormalPosition) == 28);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout149498 {
    pub t: *mut u16,
    pub id: i32,
    pub w: i32,
}
const _: () = {
    assert!(size_of::<Layout149498>() == 16);
    assert!(align_of::<Layout149498>() == 8);
    assert!(std::mem::offset_of!(Layout149498, t) == 0);
    assert!(std::mem::offset_of!(Layout149498, id) == 8);
    assert!(std::mem::offset_of!(Layout149498, w) == 12);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct HDROP__ {
    pub unused: i32,
}
const _: () = {
    assert!(size_of::<HDROP__>() == 4);
    assert!(align_of::<HDROP__>() == 4);
    assert!(std::mem::offset_of!(HDROP__, unused) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagNMTREEVIEWW {
    pub hdr: tagNMHDR,
    pub action: u32,
    pub itemOld: tagTVITEMW,
    pub itemNew: tagTVITEMW,
    pub ptDrag: tagPOINT,
}
const _: () = {
    assert!(size_of::<tagNMTREEVIEWW>() == 152);
    assert!(align_of::<tagNMTREEVIEWW>() == 8);
    assert!(std::mem::offset_of!(tagNMTREEVIEWW, hdr) == 0);
    assert!(std::mem::offset_of!(tagNMTREEVIEWW, action) == 24);
    assert!(std::mem::offset_of!(tagNMTREEVIEWW, itemOld) == 32);
    assert!(std::mem::offset_of!(tagNMTREEVIEWW, itemNew) == 88);
    assert!(std::mem::offset_of!(tagNMTREEVIEWW, ptDrag) == 144);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCOPYDATASTRUCT {
    pub dwData: u64,
    pub cbData: u32,
    pub lpData: *mut c_void,
}
const _: () = {
    assert!(size_of::<tagCOPYDATASTRUCT>() == 24);
    assert!(align_of::<tagCOPYDATASTRUCT>() == 8);
    assert!(std::mem::offset_of!(tagCOPYDATASTRUCT, dwData) == 0);
    assert!(std::mem::offset_of!(tagCOPYDATASTRUCT, cbData) == 8);
    assert!(std::mem::offset_of!(tagCOPYDATASTRUCT, lpData) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagINITCOMMONCONTROLSEX {
    pub dwSize: u32,
    pub dwICC: u32,
}
const _: () = {
    assert!(size_of::<tagINITCOMMONCONTROLSEX>() == 8);
    assert!(align_of::<tagINITCOMMONCONTROLSEX>() == 4);
    assert!(std::mem::offset_of!(tagINITCOMMONCONTROLSEX, dwSize) == 0);
    assert!(std::mem::offset_of!(tagINITCOMMONCONTROLSEX, dwICC) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IUnknownVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
}
const _: () = {
    assert!(size_of::<IUnknownVtbl>() == 24);
    assert!(align_of::<IUnknownVtbl>() == 8);
    assert!(std::mem::offset_of!(IUnknownVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IUnknownVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IUnknownVtbl, Release) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout9307 {
    pub Offset: u32,
    pub OffsetHigh: u32,
}
const _: () = {
    assert!(size_of::<Layout9307>() == 8);
    assert!(align_of::<Layout9307>() == 4);
    assert!(std::mem::offset_of!(Layout9307, Offset) == 0);
    assert!(std::mem::offset_of!(Layout9307, OffsetHigh) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout616 {
    pub LowPart: u32,
    pub HighPart: i32,
}
const _: () = {
    assert!(size_of::<Layout616>() == 8);
    assert!(align_of::<Layout616>() == 4);
    assert!(std::mem::offset_of!(Layout616, LowPart) == 0);
    assert!(std::mem::offset_of!(Layout616, HighPart) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout620 {
    pub LowPart: u32,
    pub HighPart: i32,
}
const _: () = {
    assert!(size_of::<Layout620>() == 8);
    assert!(align_of::<Layout620>() == 4);
    assert!(std::mem::offset_of!(Layout620, LowPart) == 0);
    assert!(std::mem::offset_of!(Layout620, HighPart) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union UAHMENUITEMMETRICS {
    pub rgsizeBar: [Layout138090; 2],
    pub rgsizePopup: [Layout138094; 4],
}
const _: () = {
    assert!(size_of::<UAHMENUITEMMETRICS>() == 32);
    assert!(align_of::<UAHMENUITEMMETRICS>() == 4);
    assert!(std::mem::offset_of!(UAHMENUITEMMETRICS, rgsizeBar) == 0);
    assert!(std::mem::offset_of!(UAHMENUITEMMETRICS, rgsizePopup) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct UAHMENUPOPUPMETRICS {
    pub rgcx: [u32; 4],
}
const _: () = {
    assert!(size_of::<UAHMENUPOPUPMETRICS>() == 16);
    assert!(align_of::<UAHMENUPOPUPMETRICS>() == 4);
    assert!(std::mem::offset_of!(UAHMENUPOPUPMETRICS, rgcx) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IWICPaletteVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub InitializePredefined: *mut c_void,
    pub InitializeCustom: *mut c_void,
    pub InitializeFromBitmap: *mut c_void,
    pub InitializeFromPalette: *mut c_void,
    pub GetType: *mut c_void,
    pub GetColorCount: *mut c_void,
    pub GetColors: *mut c_void,
    pub IsBlackWhite: *mut c_void,
    pub IsGrayscale: *mut c_void,
    pub HasAlpha: *mut c_void,
}
const _: () = {
    assert!(size_of::<IWICPaletteVtbl>() == 104);
    assert!(align_of::<IWICPaletteVtbl>() == 8);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, InitializePredefined) == 24);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, InitializeCustom) == 32);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, InitializeFromBitmap) == 40);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, InitializeFromPalette) == 48);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, GetType) == 56);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, GetColorCount) == 64);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, GetColors) == 72);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, IsBlackWhite) == 80);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, IsGrayscale) == 88);
    assert!(std::mem::offset_of!(IWICPaletteVtbl, HasAlpha) == 96);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagDEC {
    pub wReserved: u16,
    pub inner1: Layout47453,
    pub Hi32: u32,
    pub inner3: Layout47461,
}
const _: () = {
    assert!(size_of::<tagDEC>() == 16);
    assert!(align_of::<tagDEC>() == 8);
    assert!(std::mem::offset_of!(tagDEC, wReserved) == 0);
    assert!(std::mem::offset_of!(tagDEC, inner1) == 2);
    assert!(std::mem::offset_of!(tagDEC, Hi32) == 4);
    assert!(std::mem::offset_of!(tagDEC, inner3) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout52619 {
    pub cVal: i8,
    pub bVal: u8,
    pub iVal: i16,
    pub uiVal: u16,
    pub lVal: i32,
    pub ulVal: u32,
    pub intVal: i32,
    pub uintVal: u32,
    pub hVal: _LARGE_INTEGER,
    pub uhVal: _ULARGE_INTEGER,
    pub fltVal: f32,
    pub dblVal: f64,
    pub boolVal: i16,
    pub __OBSOLETE__VARIANT_BOOL: i16,
    pub scode: i32,
    pub cyVal: tagCY,
    pub date: f64,
    pub filetime: _FILETIME,
    pub puuid: *mut _GUID,
    pub pclipdata: *mut tagCLIPDATA,
    pub bstrVal: *mut u16,
    pub bstrblobVal: tagBSTRBLOB,
    pub blob: tagBLOB,
    pub pszVal: *mut i8,
    pub pwszVal: *mut u16,
    pub punkVal: *mut IUnknown,
    pub pdispVal: *mut IDispatch,
    pub pStream: *mut IStream,
    pub pStorage: *mut IStorage,
    pub pVersionedStream: *mut tagVersionedStream,
    pub parray: *mut tagSAFEARRAY,
    pub cac: tagCAC,
    pub caub: tagCAUB,
    pub cai: tagCAI,
    pub caui: tagCAUI,
    pub cal: tagCAL,
    pub caul: tagCAUL,
    pub cah: tagCAH,
    pub cauh: tagCAUH,
    pub caflt: tagCAFLT,
    pub cadbl: tagCADBL,
    pub cabool: tagCABOOL,
    pub cascode: tagCASCODE,
    pub cacy: tagCACY,
    pub cadate: tagCADATE,
    pub cafiletime: tagCAFILETIME,
    pub cauuid: tagCACLSID,
    pub caclipdata: tagCACLIPDATA,
    pub cabstr: tagCABSTR,
    pub cabstrblob: tagCABSTRBLOB,
    pub calpstr: tagCALPSTR,
    pub calpwstr: tagCALPWSTR,
    pub capropvar: tagCAPROPVARIANT,
    pub pcVal: *mut i8,
    pub pbVal: *mut u8,
    pub piVal: *mut i16,
    pub puiVal: *mut u16,
    pub plVal: *mut i32,
    pub pulVal: *mut u32,
    pub pintVal: *mut i32,
    pub puintVal: *mut u32,
    pub pfltVal: *mut f32,
    pub pdblVal: *mut f64,
    pub pboolVal: *mut i16,
    pub pdecVal: *mut tagDEC,
    pub pscode: *mut i32,
    pub pcyVal: *mut tagCY,
    pub pdate: *mut f64,
    pub pbstrVal: *mut *mut u16,
    pub ppunkVal: *mut *mut IUnknown,
    pub ppdispVal: *mut *mut IDispatch,
    pub pparray: *mut *mut tagSAFEARRAY,
    pub pvarVal: *mut tagPROPVARIANT,
}
const _: () = {
    assert!(size_of::<Layout52619>() == 16);
    assert!(align_of::<Layout52619>() == 8);
    assert!(std::mem::offset_of!(Layout52619, cVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, bVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, iVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, uiVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, lVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, ulVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, intVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, uintVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, hVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, uhVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, fltVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, dblVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, boolVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, __OBSOLETE__VARIANT_BOOL) == 0);
    assert!(std::mem::offset_of!(Layout52619, scode) == 0);
    assert!(std::mem::offset_of!(Layout52619, cyVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, date) == 0);
    assert!(std::mem::offset_of!(Layout52619, filetime) == 0);
    assert!(std::mem::offset_of!(Layout52619, puuid) == 0);
    assert!(std::mem::offset_of!(Layout52619, pclipdata) == 0);
    assert!(std::mem::offset_of!(Layout52619, bstrVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, bstrblobVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, blob) == 0);
    assert!(std::mem::offset_of!(Layout52619, pszVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pwszVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, punkVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pdispVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pStream) == 0);
    assert!(std::mem::offset_of!(Layout52619, pStorage) == 0);
    assert!(std::mem::offset_of!(Layout52619, pVersionedStream) == 0);
    assert!(std::mem::offset_of!(Layout52619, parray) == 0);
    assert!(std::mem::offset_of!(Layout52619, cac) == 0);
    assert!(std::mem::offset_of!(Layout52619, caub) == 0);
    assert!(std::mem::offset_of!(Layout52619, cai) == 0);
    assert!(std::mem::offset_of!(Layout52619, caui) == 0);
    assert!(std::mem::offset_of!(Layout52619, cal) == 0);
    assert!(std::mem::offset_of!(Layout52619, caul) == 0);
    assert!(std::mem::offset_of!(Layout52619, cah) == 0);
    assert!(std::mem::offset_of!(Layout52619, cauh) == 0);
    assert!(std::mem::offset_of!(Layout52619, caflt) == 0);
    assert!(std::mem::offset_of!(Layout52619, cadbl) == 0);
    assert!(std::mem::offset_of!(Layout52619, cabool) == 0);
    assert!(std::mem::offset_of!(Layout52619, cascode) == 0);
    assert!(std::mem::offset_of!(Layout52619, cacy) == 0);
    assert!(std::mem::offset_of!(Layout52619, cadate) == 0);
    assert!(std::mem::offset_of!(Layout52619, cafiletime) == 0);
    assert!(std::mem::offset_of!(Layout52619, cauuid) == 0);
    assert!(std::mem::offset_of!(Layout52619, caclipdata) == 0);
    assert!(std::mem::offset_of!(Layout52619, cabstr) == 0);
    assert!(std::mem::offset_of!(Layout52619, cabstrblob) == 0);
    assert!(std::mem::offset_of!(Layout52619, calpstr) == 0);
    assert!(std::mem::offset_of!(Layout52619, calpwstr) == 0);
    assert!(std::mem::offset_of!(Layout52619, capropvar) == 0);
    assert!(std::mem::offset_of!(Layout52619, pcVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pbVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, piVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, puiVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, plVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pulVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pintVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, puintVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pfltVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pdblVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pboolVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pdecVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pscode) == 0);
    assert!(std::mem::offset_of!(Layout52619, pcyVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pdate) == 0);
    assert!(std::mem::offset_of!(Layout52619, pbstrVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, ppunkVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, ppdispVal) == 0);
    assert!(std::mem::offset_of!(Layout52619, pparray) == 0);
    assert!(std::mem::offset_of!(Layout52619, pvarVal) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout50207 {
    pub llVal: i64,
    pub lVal: i32,
    pub bVal: u8,
    pub iVal: i16,
    pub fltVal: f32,
    pub dblVal: f64,
    pub boolVal: i16,
    pub __OBSOLETE__VARIANT_BOOL: i16,
    pub scode: i32,
    pub cyVal: tagCY,
    pub date: f64,
    pub bstrVal: *mut u16,
    pub punkVal: *mut IUnknown,
    pub pdispVal: *mut IDispatch,
    pub parray: *mut tagSAFEARRAY,
    pub pbVal: *mut u8,
    pub piVal: *mut i16,
    pub plVal: *mut i32,
    pub pllVal: *mut i64,
    pub pfltVal: *mut f32,
    pub pdblVal: *mut f64,
    pub pboolVal: *mut i16,
    pub __OBSOLETE__VARIANT_PBOOL: *mut i16,
    pub pscode: *mut i32,
    pub pcyVal: *mut tagCY,
    pub pdate: *mut f64,
    pub pbstrVal: *mut *mut u16,
    pub ppunkVal: *mut *mut IUnknown,
    pub ppdispVal: *mut *mut IDispatch,
    pub pparray: *mut *mut tagSAFEARRAY,
    pub pvarVal: *mut tagVARIANT,
    pub byref: *mut c_void,
    pub cVal: i8,
    pub uiVal: u16,
    pub ulVal: u32,
    pub ullVal: u64,
    pub intVal: i32,
    pub uintVal: u32,
    pub pdecVal: *mut tagDEC,
    pub pcVal: *mut i8,
    pub puiVal: *mut u16,
    pub pulVal: *mut u32,
    pub pullVal: *mut u64,
    pub pintVal: *mut i32,
    pub puintVal: *mut u32,
    pub inner45: Layout50254,
}
const _: () = {
    assert!(size_of::<Layout50207>() == 16);
    assert!(align_of::<Layout50207>() == 8);
    assert!(std::mem::offset_of!(Layout50207, llVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, lVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, bVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, iVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, fltVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, dblVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, boolVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, __OBSOLETE__VARIANT_BOOL) == 0);
    assert!(std::mem::offset_of!(Layout50207, scode) == 0);
    assert!(std::mem::offset_of!(Layout50207, cyVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, date) == 0);
    assert!(std::mem::offset_of!(Layout50207, bstrVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, punkVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pdispVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, parray) == 0);
    assert!(std::mem::offset_of!(Layout50207, pbVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, piVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, plVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pllVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pfltVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pdblVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pboolVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, __OBSOLETE__VARIANT_PBOOL) == 0);
    assert!(std::mem::offset_of!(Layout50207, pscode) == 0);
    assert!(std::mem::offset_of!(Layout50207, pcyVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pdate) == 0);
    assert!(std::mem::offset_of!(Layout50207, pbstrVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, ppunkVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, ppdispVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pparray) == 0);
    assert!(std::mem::offset_of!(Layout50207, pvarVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, byref) == 0);
    assert!(std::mem::offset_of!(Layout50207, cVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, uiVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, ulVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, ullVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, intVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, uintVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pdecVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pcVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, puiVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pulVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pullVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, pintVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, puintVal) == 0);
    assert!(std::mem::offset_of!(Layout50207, inner45) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout628 {
    pub LowPart: u32,
    pub HighPart: u32,
}
const _: () = {
    assert!(size_of::<Layout628>() == 8);
    assert!(align_of::<Layout628>() == 4);
    assert!(std::mem::offset_of!(Layout628, LowPart) == 0);
    assert!(std::mem::offset_of!(Layout628, HighPart) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout632 {
    pub LowPart: u32,
    pub HighPart: u32,
}
const _: () = {
    assert!(size_of::<Layout632>() == 8);
    assert!(align_of::<Layout632>() == 4);
    assert!(std::mem::offset_of!(Layout632, LowPart) == 0);
    assert!(std::mem::offset_of!(Layout632, HighPart) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagRGBQUAD {
    pub rgbBlue: u8,
    pub rgbGreen: u8,
    pub rgbRed: u8,
    pub rgbReserved: u8,
}
const _: () = {
    assert!(size_of::<tagRGBQUAD>() == 4);
    assert!(align_of::<tagRGBQUAD>() == 1);
    assert!(std::mem::offset_of!(tagRGBQUAD, rgbBlue) == 0);
    assert!(std::mem::offset_of!(tagRGBQUAD, rgbGreen) == 1);
    assert!(std::mem::offset_of!(tagRGBQUAD, rgbRed) == 2);
    assert!(std::mem::offset_of!(tagRGBQUAD, rgbReserved) == 3);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout12781 {
    pub dwOemId: u32,
    pub inner1: Layout12783,
}
const _: () = {
    assert!(size_of::<Layout12781>() == 4);
    assert!(align_of::<Layout12781>() == 4);
    assert!(std::mem::offset_of!(Layout12781, dwOemId) == 0);
    assert!(std::mem::offset_of!(Layout12781, inner1) == 0);
};
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _TP_POOL(pub [u8; 0]);
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _TP_CLEANUP_GROUP(pub [u8; 0]);
#[repr(C, align(1))]
#[derive(Copy, Clone)]
pub struct _ACTIVATION_CONTEXT(pub [u8; 0]);
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout8952 {
    pub Flags: u32,
    pub s: Layout8954,
}
const _: () = {
    assert!(size_of::<Layout8952>() == 4);
    assert!(align_of::<Layout8952>() == 4);
    assert!(std::mem::offset_of!(Layout8952, Flags) == 0);
    assert!(std::mem::offset_of!(Layout8952, s) == 0);
};
#[repr(C, packed(1))]
#[derive(Copy, Clone)]
pub struct _SHITEMID {
    pub cb: u16,
    pub abID: [u8; 1],
}
const _: () = {
    assert!(size_of::<_SHITEMID>() == 3);
    assert!(align_of::<_SHITEMID>() == 1);
    assert!(std::mem::offset_of!(_SHITEMID, cb) == 0);
    assert!(std::mem::offset_of!(_SHITEMID, abID) == 2);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _RTL_CRITICAL_SECTION_DEBUG {
    pub Type: u16,
    pub CreatorBackTraceIndex: u16,
    pub CriticalSection: *mut _RTL_CRITICAL_SECTION,
    pub ProcessLocksList: _LIST_ENTRY,
    pub EntryCount: u32,
    pub ContentionCount: u32,
    pub Flags: u32,
    pub CreatorBackTraceIndexHigh: u16,
    pub Identifier: u16,
}
const _: () = {
    assert!(size_of::<_RTL_CRITICAL_SECTION_DEBUG>() == 48);
    assert!(align_of::<_RTL_CRITICAL_SECTION_DEBUG>() == 8);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, Type) == 0);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, CreatorBackTraceIndex) == 2);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, CriticalSection) == 8);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, ProcessLocksList) == 16);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, EntryCount) == 32);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, ContentionCount) == 36);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, Flags) == 40);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, CreatorBackTraceIndexHigh) == 44);
    assert!(std::mem::offset_of!(_RTL_CRITICAL_SECTION_DEBUG, Identifier) == 46);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout63906 {
    pub itemex: tagTVITEMEXW,
    pub item: tagTVITEMW,
}
const _: () = {
    assert!(size_of::<Layout63906>() == 80);
    assert!(align_of::<Layout63906>() == 8);
    assert!(std::mem::offset_of!(Layout63906, itemex) == 0);
    assert!(std::mem::offset_of!(Layout63906, item) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout138090 {
    pub cx: u32,
    pub cy: u32,
}
const _: () = {
    assert!(size_of::<Layout138090>() == 8);
    assert!(align_of::<Layout138090>() == 4);
    assert!(std::mem::offset_of!(Layout138090, cx) == 0);
    assert!(std::mem::offset_of!(Layout138090, cy) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout138094 {
    pub cx: u32,
    pub cy: u32,
}
const _: () = {
    assert!(size_of::<Layout138094>() == 8);
    assert!(align_of::<Layout138094>() == 4);
    assert!(std::mem::offset_of!(Layout138094, cx) == 0);
    assert!(std::mem::offset_of!(Layout138094, cy) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout47453 {
    pub inner0: Layout47454,
    pub signscale: u16,
}
const _: () = {
    assert!(size_of::<Layout47453>() == 2);
    assert!(align_of::<Layout47453>() == 2);
    assert!(std::mem::offset_of!(Layout47453, inner0) == 0);
    assert!(std::mem::offset_of!(Layout47453, signscale) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union Layout47461 {
    pub inner0: Layout47462,
    pub Lo64: u64,
}
const _: () = {
    assert!(size_of::<Layout47461>() == 8);
    assert!(align_of::<Layout47461>() == 8);
    assert!(std::mem::offset_of!(Layout47461, inner0) == 0);
    assert!(std::mem::offset_of!(Layout47461, Lo64) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub union tagCY {
    pub inner0: Layout47444,
    pub int64: i64,
}
const _: () = {
    assert!(size_of::<tagCY>() == 8);
    assert!(align_of::<tagCY>() == 8);
    assert!(std::mem::offset_of!(tagCY, inner0) == 0);
    assert!(std::mem::offset_of!(tagCY, int64) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCLIPDATA {
    pub cbSize: u32,
    pub ulClipFmt: i32,
    pub pClipData: *mut u8,
}
const _: () = {
    assert!(size_of::<tagCLIPDATA>() == 16);
    assert!(align_of::<tagCLIPDATA>() == 8);
    assert!(std::mem::offset_of!(tagCLIPDATA, cbSize) == 0);
    assert!(std::mem::offset_of!(tagCLIPDATA, ulClipFmt) == 4);
    assert!(std::mem::offset_of!(tagCLIPDATA, pClipData) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagBSTRBLOB {
    pub cbSize: u32,
    pub pData: *mut u8,
}
const _: () = {
    assert!(size_of::<tagBSTRBLOB>() == 16);
    assert!(align_of::<tagBSTRBLOB>() == 8);
    assert!(std::mem::offset_of!(tagBSTRBLOB, cbSize) == 0);
    assert!(std::mem::offset_of!(tagBSTRBLOB, pData) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagBLOB {
    pub cbSize: u32,
    pub pBlobData: *mut u8,
}
const _: () = {
    assert!(size_of::<tagBLOB>() == 16);
    assert!(align_of::<tagBLOB>() == 8);
    assert!(std::mem::offset_of!(tagBLOB, cbSize) == 0);
    assert!(std::mem::offset_of!(tagBLOB, pBlobData) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IStorage {
    pub lpVtbl: *mut IStorageVtbl,
}
const _: () = {
    assert!(size_of::<IStorage>() == 8);
    assert!(align_of::<IStorage>() == 8);
    assert!(std::mem::offset_of!(IStorage, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagVersionedStream {
    pub guidVersion: _GUID,
    pub pStream: *mut IStream,
}
const _: () = {
    assert!(size_of::<tagVersionedStream>() == 24);
    assert!(align_of::<tagVersionedStream>() == 8);
    assert!(std::mem::offset_of!(tagVersionedStream, guidVersion) == 0);
    assert!(std::mem::offset_of!(tagVersionedStream, pStream) == 16);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagSAFEARRAY {
    pub cDims: u16,
    pub fFeatures: u16,
    pub cbElements: u32,
    pub cLocks: u32,
    pub pvData: *mut c_void,
    pub rgsabound: [tagSAFEARRAYBOUND; 1],
}
const _: () = {
    assert!(size_of::<tagSAFEARRAY>() == 32);
    assert!(align_of::<tagSAFEARRAY>() == 8);
    assert!(std::mem::offset_of!(tagSAFEARRAY, cDims) == 0);
    assert!(std::mem::offset_of!(tagSAFEARRAY, fFeatures) == 2);
    assert!(std::mem::offset_of!(tagSAFEARRAY, cbElements) == 4);
    assert!(std::mem::offset_of!(tagSAFEARRAY, cLocks) == 8);
    assert!(std::mem::offset_of!(tagSAFEARRAY, pvData) == 16);
    assert!(std::mem::offset_of!(tagSAFEARRAY, rgsabound) == 24);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAC {
    pub cElems: u32,
    pub pElems: *mut i8,
}
const _: () = {
    assert!(size_of::<tagCAC>() == 16);
    assert!(align_of::<tagCAC>() == 8);
    assert!(std::mem::offset_of!(tagCAC, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAC, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAUB {
    pub cElems: u32,
    pub pElems: *mut u8,
}
const _: () = {
    assert!(size_of::<tagCAUB>() == 16);
    assert!(align_of::<tagCAUB>() == 8);
    assert!(std::mem::offset_of!(tagCAUB, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAUB, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAI {
    pub cElems: u32,
    pub pElems: *mut i16,
}
const _: () = {
    assert!(size_of::<tagCAI>() == 16);
    assert!(align_of::<tagCAI>() == 8);
    assert!(std::mem::offset_of!(tagCAI, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAI, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAUI {
    pub cElems: u32,
    pub pElems: *mut u16,
}
const _: () = {
    assert!(size_of::<tagCAUI>() == 16);
    assert!(align_of::<tagCAUI>() == 8);
    assert!(std::mem::offset_of!(tagCAUI, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAUI, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAL {
    pub cElems: u32,
    pub pElems: *mut i32,
}
const _: () = {
    assert!(size_of::<tagCAL>() == 16);
    assert!(align_of::<tagCAL>() == 8);
    assert!(std::mem::offset_of!(tagCAL, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAL, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAUL {
    pub cElems: u32,
    pub pElems: *mut u32,
}
const _: () = {
    assert!(size_of::<tagCAUL>() == 16);
    assert!(align_of::<tagCAUL>() == 8);
    assert!(std::mem::offset_of!(tagCAUL, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAUL, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAH {
    pub cElems: u32,
    pub pElems: *mut _LARGE_INTEGER,
}
const _: () = {
    assert!(size_of::<tagCAH>() == 16);
    assert!(align_of::<tagCAH>() == 8);
    assert!(std::mem::offset_of!(tagCAH, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAH, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAUH {
    pub cElems: u32,
    pub pElems: *mut _ULARGE_INTEGER,
}
const _: () = {
    assert!(size_of::<tagCAUH>() == 16);
    assert!(align_of::<tagCAUH>() == 8);
    assert!(std::mem::offset_of!(tagCAUH, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAUH, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAFLT {
    pub cElems: u32,
    pub pElems: *mut f32,
}
const _: () = {
    assert!(size_of::<tagCAFLT>() == 16);
    assert!(align_of::<tagCAFLT>() == 8);
    assert!(std::mem::offset_of!(tagCAFLT, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAFLT, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCADBL {
    pub cElems: u32,
    pub pElems: *mut f64,
}
const _: () = {
    assert!(size_of::<tagCADBL>() == 16);
    assert!(align_of::<tagCADBL>() == 8);
    assert!(std::mem::offset_of!(tagCADBL, cElems) == 0);
    assert!(std::mem::offset_of!(tagCADBL, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCABOOL {
    pub cElems: u32,
    pub pElems: *mut i16,
}
const _: () = {
    assert!(size_of::<tagCABOOL>() == 16);
    assert!(align_of::<tagCABOOL>() == 8);
    assert!(std::mem::offset_of!(tagCABOOL, cElems) == 0);
    assert!(std::mem::offset_of!(tagCABOOL, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCASCODE {
    pub cElems: u32,
    pub pElems: *mut i32,
}
const _: () = {
    assert!(size_of::<tagCASCODE>() == 16);
    assert!(align_of::<tagCASCODE>() == 8);
    assert!(std::mem::offset_of!(tagCASCODE, cElems) == 0);
    assert!(std::mem::offset_of!(tagCASCODE, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCACY {
    pub cElems: u32,
    pub pElems: *mut tagCY,
}
const _: () = {
    assert!(size_of::<tagCACY>() == 16);
    assert!(align_of::<tagCACY>() == 8);
    assert!(std::mem::offset_of!(tagCACY, cElems) == 0);
    assert!(std::mem::offset_of!(tagCACY, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCADATE {
    pub cElems: u32,
    pub pElems: *mut f64,
}
const _: () = {
    assert!(size_of::<tagCADATE>() == 16);
    assert!(align_of::<tagCADATE>() == 8);
    assert!(std::mem::offset_of!(tagCADATE, cElems) == 0);
    assert!(std::mem::offset_of!(tagCADATE, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAFILETIME {
    pub cElems: u32,
    pub pElems: *mut _FILETIME,
}
const _: () = {
    assert!(size_of::<tagCAFILETIME>() == 16);
    assert!(align_of::<tagCAFILETIME>() == 8);
    assert!(std::mem::offset_of!(tagCAFILETIME, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAFILETIME, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCACLSID {
    pub cElems: u32,
    pub pElems: *mut _GUID,
}
const _: () = {
    assert!(size_of::<tagCACLSID>() == 16);
    assert!(align_of::<tagCACLSID>() == 8);
    assert!(std::mem::offset_of!(tagCACLSID, cElems) == 0);
    assert!(std::mem::offset_of!(tagCACLSID, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCACLIPDATA {
    pub cElems: u32,
    pub pElems: *mut tagCLIPDATA,
}
const _: () = {
    assert!(size_of::<tagCACLIPDATA>() == 16);
    assert!(align_of::<tagCACLIPDATA>() == 8);
    assert!(std::mem::offset_of!(tagCACLIPDATA, cElems) == 0);
    assert!(std::mem::offset_of!(tagCACLIPDATA, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCABSTR {
    pub cElems: u32,
    pub pElems: *mut *mut u16,
}
const _: () = {
    assert!(size_of::<tagCABSTR>() == 16);
    assert!(align_of::<tagCABSTR>() == 8);
    assert!(std::mem::offset_of!(tagCABSTR, cElems) == 0);
    assert!(std::mem::offset_of!(tagCABSTR, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCABSTRBLOB {
    pub cElems: u32,
    pub pElems: *mut tagBSTRBLOB,
}
const _: () = {
    assert!(size_of::<tagCABSTRBLOB>() == 16);
    assert!(align_of::<tagCABSTRBLOB>() == 8);
    assert!(std::mem::offset_of!(tagCABSTRBLOB, cElems) == 0);
    assert!(std::mem::offset_of!(tagCABSTRBLOB, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCALPSTR {
    pub cElems: u32,
    pub pElems: *mut *mut i8,
}
const _: () = {
    assert!(size_of::<tagCALPSTR>() == 16);
    assert!(align_of::<tagCALPSTR>() == 8);
    assert!(std::mem::offset_of!(tagCALPSTR, cElems) == 0);
    assert!(std::mem::offset_of!(tagCALPSTR, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCALPWSTR {
    pub cElems: u32,
    pub pElems: *mut *mut u16,
}
const _: () = {
    assert!(size_of::<tagCALPWSTR>() == 16);
    assert!(align_of::<tagCALPWSTR>() == 8);
    assert!(std::mem::offset_of!(tagCALPWSTR, cElems) == 0);
    assert!(std::mem::offset_of!(tagCALPWSTR, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagCAPROPVARIANT {
    pub cElems: u32,
    pub pElems: *mut tagPROPVARIANT,
}
const _: () = {
    assert!(size_of::<tagCAPROPVARIANT>() == 16);
    assert!(align_of::<tagCAPROPVARIANT>() == 8);
    assert!(std::mem::offset_of!(tagCAPROPVARIANT, cElems) == 0);
    assert!(std::mem::offset_of!(tagCAPROPVARIANT, pElems) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout50254 {
    pub pvRecord: *mut c_void,
    pub pRecInfo: *mut IRecordInfo,
}
const _: () = {
    assert!(size_of::<Layout50254>() == 16);
    assert!(align_of::<Layout50254>() == 8);
    assert!(std::mem::offset_of!(Layout50254, pvRecord) == 0);
    assert!(std::mem::offset_of!(Layout50254, pRecInfo) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout12783 {
    pub wProcessorArchitecture: u16,
    pub wReserved: u16,
}
const _: () = {
    assert!(size_of::<Layout12783>() == 4);
    assert!(align_of::<Layout12783>() == 2);
    assert!(std::mem::offset_of!(Layout12783, wProcessorArchitecture) == 0);
    assert!(std::mem::offset_of!(Layout12783, wReserved) == 2);
};
#[repr(C, align(4))]
#[derive(Copy, Clone)]
pub struct Layout8954(pub [u8; 4]);
#[repr(C)]
#[derive(Copy, Clone)]
pub struct _LIST_ENTRY {
    pub Flink: *mut _LIST_ENTRY,
    pub Blink: *mut _LIST_ENTRY,
}
const _: () = {
    assert!(size_of::<_LIST_ENTRY>() == 16);
    assert!(align_of::<_LIST_ENTRY>() == 8);
    assert!(std::mem::offset_of!(_LIST_ENTRY, Flink) == 0);
    assert!(std::mem::offset_of!(_LIST_ENTRY, Blink) == 8);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagTVITEMEXW {
    pub mask: u32,
    pub hItem: *mut _TREEITEM,
    pub state: u32,
    pub stateMask: u32,
    pub pszText: *mut u16,
    pub cchTextMax: i32,
    pub iImage: i32,
    pub iSelectedImage: i32,
    pub cChildren: i32,
    pub lParam: i64,
    pub iIntegral: i32,
    pub uStateEx: u32,
    pub hwnd: *mut HWND__,
    pub iExpandedImage: i32,
    pub iReserved: i32,
}
const _: () = {
    assert!(size_of::<tagTVITEMEXW>() == 80);
    assert!(align_of::<tagTVITEMEXW>() == 8);
    assert!(std::mem::offset_of!(tagTVITEMEXW, mask) == 0);
    assert!(std::mem::offset_of!(tagTVITEMEXW, hItem) == 8);
    assert!(std::mem::offset_of!(tagTVITEMEXW, state) == 16);
    assert!(std::mem::offset_of!(tagTVITEMEXW, stateMask) == 20);
    assert!(std::mem::offset_of!(tagTVITEMEXW, pszText) == 24);
    assert!(std::mem::offset_of!(tagTVITEMEXW, cchTextMax) == 32);
    assert!(std::mem::offset_of!(tagTVITEMEXW, iImage) == 36);
    assert!(std::mem::offset_of!(tagTVITEMEXW, iSelectedImage) == 40);
    assert!(std::mem::offset_of!(tagTVITEMEXW, cChildren) == 44);
    assert!(std::mem::offset_of!(tagTVITEMEXW, lParam) == 48);
    assert!(std::mem::offset_of!(tagTVITEMEXW, iIntegral) == 56);
    assert!(std::mem::offset_of!(tagTVITEMEXW, uStateEx) == 60);
    assert!(std::mem::offset_of!(tagTVITEMEXW, hwnd) == 64);
    assert!(std::mem::offset_of!(tagTVITEMEXW, iExpandedImage) == 72);
    assert!(std::mem::offset_of!(tagTVITEMEXW, iReserved) == 76);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout47454 {
    pub scale: u8,
    pub sign: u8,
}
const _: () = {
    assert!(size_of::<Layout47454>() == 2);
    assert!(align_of::<Layout47454>() == 1);
    assert!(std::mem::offset_of!(Layout47454, scale) == 0);
    assert!(std::mem::offset_of!(Layout47454, sign) == 1);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout47462 {
    pub Lo32: u32,
    pub Mid32: u32,
}
const _: () = {
    assert!(size_of::<Layout47462>() == 8);
    assert!(align_of::<Layout47462>() == 4);
    assert!(std::mem::offset_of!(Layout47462, Lo32) == 0);
    assert!(std::mem::offset_of!(Layout47462, Mid32) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct Layout47444 {
    pub Lo: u32,
    pub Hi: i32,
}
const _: () = {
    assert!(size_of::<Layout47444>() == 8);
    assert!(align_of::<Layout47444>() == 4);
    assert!(std::mem::offset_of!(Layout47444, Lo) == 0);
    assert!(std::mem::offset_of!(Layout47444, Hi) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IStorageVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub CreateStream: *mut c_void,
    pub OpenStream: *mut c_void,
    pub CreateStorage: *mut c_void,
    pub OpenStorage: *mut c_void,
    pub CopyTo: *mut c_void,
    pub MoveElementTo: *mut c_void,
    pub Commit: *mut c_void,
    pub Revert: *mut c_void,
    pub EnumElements: *mut c_void,
    pub DestroyElement: *mut c_void,
    pub RenameElement: *mut c_void,
    pub SetElementTimes: *mut c_void,
    pub SetClass: *mut c_void,
    pub SetStateBits: *mut c_void,
    pub Stat: *mut c_void,
}
const _: () = {
    assert!(size_of::<IStorageVtbl>() == 144);
    assert!(align_of::<IStorageVtbl>() == 8);
    assert!(std::mem::offset_of!(IStorageVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IStorageVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IStorageVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IStorageVtbl, CreateStream) == 24);
    assert!(std::mem::offset_of!(IStorageVtbl, OpenStream) == 32);
    assert!(std::mem::offset_of!(IStorageVtbl, CreateStorage) == 40);
    assert!(std::mem::offset_of!(IStorageVtbl, OpenStorage) == 48);
    assert!(std::mem::offset_of!(IStorageVtbl, CopyTo) == 56);
    assert!(std::mem::offset_of!(IStorageVtbl, MoveElementTo) == 64);
    assert!(std::mem::offset_of!(IStorageVtbl, Commit) == 72);
    assert!(std::mem::offset_of!(IStorageVtbl, Revert) == 80);
    assert!(std::mem::offset_of!(IStorageVtbl, EnumElements) == 88);
    assert!(std::mem::offset_of!(IStorageVtbl, DestroyElement) == 96);
    assert!(std::mem::offset_of!(IStorageVtbl, RenameElement) == 104);
    assert!(std::mem::offset_of!(IStorageVtbl, SetElementTimes) == 112);
    assert!(std::mem::offset_of!(IStorageVtbl, SetClass) == 120);
    assert!(std::mem::offset_of!(IStorageVtbl, SetStateBits) == 128);
    assert!(std::mem::offset_of!(IStorageVtbl, Stat) == 136);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct tagSAFEARRAYBOUND {
    pub cElements: u32,
    pub lLbound: i32,
}
const _: () = {
    assert!(size_of::<tagSAFEARRAYBOUND>() == 8);
    assert!(align_of::<tagSAFEARRAYBOUND>() == 4);
    assert!(std::mem::offset_of!(tagSAFEARRAYBOUND, cElements) == 0);
    assert!(std::mem::offset_of!(tagSAFEARRAYBOUND, lLbound) == 4);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IRecordInfo {
    pub lpVtbl: *mut IRecordInfoVtbl,
}
const _: () = {
    assert!(size_of::<IRecordInfo>() == 8);
    assert!(align_of::<IRecordInfo>() == 8);
    assert!(std::mem::offset_of!(IRecordInfo, lpVtbl) == 0);
};
#[repr(C)]
#[derive(Copy, Clone)]
pub struct IRecordInfoVtbl {
    pub QueryInterface: *mut c_void,
    pub AddRef: *mut c_void,
    pub Release: *mut c_void,
    pub RecordInit: *mut c_void,
    pub RecordClear: *mut c_void,
    pub RecordCopy: *mut c_void,
    pub GetGuid: *mut c_void,
    pub GetName: *mut c_void,
    pub GetSize: *mut c_void,
    pub GetTypeInfo: *mut c_void,
    pub GetField: *mut c_void,
    pub GetFieldNoCopy: *mut c_void,
    pub PutField: *mut c_void,
    pub PutFieldNoCopy: *mut c_void,
    pub GetFieldNames: *mut c_void,
    pub IsMatchingType: *mut c_void,
    pub RecordCreate: *mut c_void,
    pub RecordCreateCopy: *mut c_void,
    pub RecordDestroy: *mut c_void,
}
const _: () = {
    assert!(size_of::<IRecordInfoVtbl>() == 152);
    assert!(align_of::<IRecordInfoVtbl>() == 8);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, QueryInterface) == 0);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, AddRef) == 8);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, Release) == 16);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordInit) == 24);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordClear) == 32);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordCopy) == 40);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetGuid) == 48);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetName) == 56);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetSize) == 64);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetTypeInfo) == 72);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetField) == 80);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetFieldNoCopy) == 88);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, PutField) == 96);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, PutFieldNoCopy) == 104);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, GetFieldNames) == 112);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, IsMatchingType) == 120);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordCreate) == 128);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordCreateCopy) == 136);
    assert!(std::mem::offset_of!(IRecordInfoVtbl, RecordDestroy) == 144);
};
extern "C" {
    pub fn AcquireSRWLockExclusive(a0: *mut _RTL_SRWLOCK);
    pub fn AcquireSRWLockShared(a0: *mut _RTL_SRWLOCK);
    pub fn AdjustWindowRectEx(a0: *mut tagRECT, a1: u32, a2: i32, a3: u32) -> i32;
    pub fn AllowSetForegroundWindow(a0: u32) -> i32;
    pub fn AlphaBlend(
        a0: *mut HDC__,
        a1: i32,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: *mut HDC__,
        a6: i32,
        a7: i32,
        a8: i32,
        a9: i32,
        a10: _BLENDFUNCTION,
    ) -> i32;
    pub fn AppendMenuW(a0: *mut HMENU__, a1: u32, a2: u64, a3: *mut u16) -> i32;
    pub fn BCryptCloseAlgorithmProvider(a0: *mut c_void, a1: u32) -> i32;
    pub fn BCryptCreateHash(
        a0: *mut c_void,
        a1: *mut *mut c_void,
        a2: *mut u8,
        a3: u32,
        a4: *mut u8,
        a5: u32,
        a6: u32,
    ) -> i32;
    pub fn BCryptDestroyHash(a0: *mut c_void) -> i32;
    pub fn BCryptFinishHash(a0: *mut c_void, a1: *mut u8, a2: u32, a3: u32) -> i32;
    pub fn BCryptHashData(a0: *mut c_void, a1: *mut u8, a2: u32, a3: u32) -> i32;
    pub fn BCryptOpenAlgorithmProvider(
        a0: *mut *mut c_void,
        a1: *mut u16,
        a2: *mut u16,
        a3: u32,
    ) -> i32;
    pub fn BeginDeferWindowPos(a0: i32) -> *mut c_void;
    pub fn BeginPaint(a0: *mut HWND__, a1: *mut tagPAINTSTRUCT) -> *mut HDC__;
    pub fn BitBlt(
        a0: *mut HDC__,
        a1: i32,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: *mut HDC__,
        a6: i32,
        a7: i32,
        a8: u32,
    ) -> i32;
    pub fn BringWindowToTop(a0: *mut HWND__) -> i32;
    pub fn CLSIDFromProgID(a0: *mut u16, a1: *mut _GUID) -> i32;
    pub static mut CLSID_ShellLink: _GUID;
    pub static mut CLSID_WICImagingFactory2: _GUID;
    pub fn CheckMenuItem(a0: *mut HMENU__, a1: u32, a2: u32) -> u32;
    pub fn CloseClipboard() -> i32;
    pub fn CloseGestureInfoHandle(a0: *mut HGESTUREINFO__) -> i32;
    pub fn CloseHandle(a0: *mut c_void) -> i32;
    pub fn CloseThreadpoolWork(a0: *mut _TP_WORK);
    pub fn CoCreateInstance(
        a0: *mut _GUID,
        a1: *mut IUnknown,
        a2: u32,
        a3: *mut _GUID,
        a4: *mut *mut c_void,
    ) -> i32;
    pub fn CoInitializeEx(a0: *mut c_void, a1: u32) -> i32;
    pub fn CoTaskMemFree(a0: *mut c_void);
    pub fn CoUninitialize();
    pub fn CommandLineToArgvW(a0: *mut u16, a1: *mut i32) -> *mut *mut u16;
    pub fn CompareFileTime(a0: *mut _FILETIME, a1: *mut _FILETIME) -> i32;
    pub fn CompareStringOrdinal(a0: *mut u16, a1: i32, a2: *mut u16, a3: i32, a4: i32) -> i32;
    pub fn CopyFileW(a0: *mut u16, a1: *mut u16, a2: i32) -> i32;
    pub fn CreateCompatibleBitmap(a0: *mut HDC__, a1: i32, a2: i32) -> *mut HBITMAP__;
    pub fn CreateCompatibleDC(a0: *mut HDC__) -> *mut HDC__;
    pub fn CreateDIBPatternBrushPt(a0: *mut c_void, a1: u32) -> *mut HBRUSH__;
    pub fn CreateDIBSection(
        a0: *mut HDC__,
        a1: *mut tagBITMAPINFO,
        a2: u32,
        a3: *mut *mut c_void,
        a4: *mut c_void,
        a5: u32,
    ) -> *mut HBITMAP__;
    pub fn CreateDirectoryW(a0: *mut u16, a1: *mut _SECURITY_ATTRIBUTES) -> i32;
    pub fn CreateEllipticRgn(a0: i32, a1: i32, a2: i32, a3: i32) -> *mut HRGN__;
    pub fn CreateEventW(
        a0: *mut _SECURITY_ATTRIBUTES,
        a1: i32,
        a2: i32,
        a3: *mut u16,
    ) -> *mut c_void;
    pub fn CreateFileW(
        a0: *mut u16,
        a1: u32,
        a2: u32,
        a3: *mut _SECURITY_ATTRIBUTES,
        a4: u32,
        a5: u32,
        a6: *mut c_void,
    ) -> *mut c_void;
    pub fn CreateFontW(
        a0: i32,
        a1: i32,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: u32,
        a6: u32,
        a7: u32,
        a8: u32,
        a9: u32,
        a10: u32,
        a11: u32,
        a12: u32,
        a13: *mut u16,
    ) -> *mut HFONT__;
    pub fn CreateMutexW(a0: *mut _SECURITY_ATTRIBUTES, a1: i32, a2: *mut u16) -> *mut c_void;
    pub fn CreatePen(a0: i32, a1: i32, a2: u32) -> *mut HPEN__;
    pub fn CreatePolygonRgn(a0: *mut tagPOINT, a1: i32, a2: i32) -> *mut HRGN__;
    pub fn CreatePopupMenu() -> *mut HMENU__;
    pub fn CreateProcessW(
        a0: *mut u16,
        a1: *mut u16,
        a2: *mut _SECURITY_ATTRIBUTES,
        a3: *mut _SECURITY_ATTRIBUTES,
        a4: i32,
        a5: u32,
        a6: *mut c_void,
        a7: *mut u16,
        a8: *mut _STARTUPINFOW,
        a9: *mut _PROCESS_INFORMATION,
    ) -> i32;
    pub fn CreateRectRgn(a0: i32, a1: i32, a2: i32, a3: i32) -> *mut HRGN__;
    pub fn CreateSolidBrush(a0: u32) -> *mut HBRUSH__;
    pub fn CreateStreamOnHGlobal(a0: *mut c_void, a1: i32, a2: *mut *mut IStream) -> i32;
    pub fn CreateThread(
        a0: *mut _SECURITY_ATTRIBUTES,
        a1: u64,
        a2: *mut c_void,
        a3: *mut c_void,
        a4: u32,
        a5: *mut u32,
    ) -> *mut c_void;
    pub fn CreateThreadpoolWork(
        a0: *mut c_void,
        a1: *mut c_void,
        a2: *mut _TP_CALLBACK_ENVIRON_V3,
    ) -> *mut _TP_WORK;
    pub fn CreateWindowExW(
        a0: u32,
        a1: *mut u16,
        a2: *mut u16,
        a3: u32,
        a4: i32,
        a5: i32,
        a6: i32,
        a7: i32,
        a8: *mut HWND__,
        a9: *mut HMENU__,
        a10: *mut HINSTANCE__,
        a11: *mut c_void,
    ) -> *mut HWND__;
    pub fn DefWindowProcW(a0: *mut HWND__, a1: u32, a2: u64, a3: i64) -> i64;
    pub fn DeferWindowPos(
        a0: *mut c_void,
        a1: *mut HWND__,
        a2: *mut HWND__,
        a3: i32,
        a4: i32,
        a5: i32,
        a6: i32,
        a7: u32,
    ) -> *mut c_void;
    pub fn DeleteCriticalSection(a0: *mut _RTL_CRITICAL_SECTION);
    pub fn DeleteDC(a0: *mut HDC__) -> i32;
    pub fn DeleteFileW(a0: *mut u16) -> i32;
    pub fn DeleteMenu(a0: *mut HMENU__, a1: u32, a2: u32) -> i32;
    pub fn DeleteObject(a0: *mut c_void) -> i32;
    pub fn DestroyMenu(a0: *mut HMENU__) -> i32;
    pub fn DestroyWindow(a0: *mut HWND__) -> i32;
    pub fn DispatchMessageW(a0: *mut tagMSG) -> i64;
    pub fn DragAcceptFiles(a0: *mut HWND__, a1: i32);
    pub fn DragFinish(a0: *mut HDROP__);
    pub fn DragQueryFileW(a0: *mut HDROP__, a1: u32, a2: *mut u16, a3: u32) -> u32;
    pub fn DrawMenuBar(a0: *mut HWND__) -> i32;
    pub fn DrawTextW(a0: *mut HDC__, a1: *mut u16, a2: i32, a3: *mut tagRECT, a4: u32) -> i32;
    pub fn DwmSetWindowAttribute(a0: *mut HWND__, a1: u32, a2: *mut c_void, a3: u32) -> i32;
    pub fn Ellipse(a0: *mut HDC__, a1: i32, a2: i32, a3: i32, a4: i32) -> i32;
    pub fn EmptyClipboard() -> i32;
    pub fn EnableWindow(a0: *mut HWND__, a1: i32) -> i32;
    pub fn EndDeferWindowPos(a0: *mut c_void) -> i32;
    pub fn EndDoc(a0: *mut HDC__) -> i32;
    pub fn EndPage(a0: *mut HDC__) -> i32;
    pub fn EndPaint(a0: *mut HWND__, a1: *mut tagPAINTSTRUCT) -> i32;
    pub fn EnterCriticalSection(a0: *mut _RTL_CRITICAL_SECTION);
    pub fn EnumDisplayMonitors(a0: *mut HDC__, a1: *mut tagRECT, a2: *mut c_void, a3: i64) -> i32;
    pub fn FileTimeToLocalFileTime(a0: *mut _FILETIME, a1: *mut _FILETIME) -> i32;
    pub fn FileTimeToSystemTime(a0: *mut _FILETIME, a1: *mut _SYSTEMTIME) -> i32;
    pub fn FillRect(a0: *mut HDC__, a1: *mut tagRECT, a2: *mut HBRUSH__) -> i32;
    pub fn FindClose(a0: *mut c_void) -> i32;
    pub fn FindFirstFileExW(
        a0: *mut u16,
        a1: i32,
        a2: *mut c_void,
        a3: i32,
        a4: *mut c_void,
        a5: u32,
    ) -> *mut c_void;
    pub fn FindFirstFileW(a0: *mut u16, a1: *mut _WIN32_FIND_DATAW) -> *mut c_void;
    pub fn FindNextFileW(a0: *mut c_void, a1: *mut _WIN32_FIND_DATAW) -> i32;
    pub fn FindWindowW(a0: *mut u16, a1: *mut u16) -> *mut HWND__;
    pub fn FrameRect(a0: *mut HDC__, a1: *mut tagRECT, a2: *mut HBRUSH__) -> i32;
    pub static mut GUID_ContainerFormatBmp: _GUID;
    pub static mut GUID_ContainerFormatGif: _GUID;
    pub static mut GUID_ContainerFormatJpeg: _GUID;
    pub static mut GUID_ContainerFormatPng: _GUID;
    pub static mut GUID_ContainerFormatTiff: _GUID;
    pub static mut GUID_NULL: _GUID;
    pub static mut GUID_WICPixelFormat24bppBGR: _GUID;
    pub static mut GUID_WICPixelFormat32bppBGRA: _GUID;
    pub fn GdiFlush() -> i32;
    pub fn GetClassNameW(a0: *mut HWND__, a1: *mut u16, a2: i32) -> i32;
    pub fn GetClientRect(a0: *mut HWND__, a1: *mut tagRECT) -> i32;
    pub fn GetClipBox(a0: *mut HDC__, a1: *mut tagRECT) -> i32;
    pub fn GetClipboardData(a0: u32) -> *mut c_void;
    pub fn GetCommandLineW() -> *mut u16;
    pub fn GetCurrentProcessId() -> u32;
    pub fn GetCursorPos(a0: *mut tagPOINT) -> i32;
    pub fn GetDC(a0: *mut HWND__) -> *mut HDC__;
    pub fn GetDeviceCaps(a0: *mut HDC__, a1: i32) -> i32;
    pub fn GetDlgItem(a0: *mut HWND__, a1: i32) -> *mut HWND__;
    pub fn GetDriveTypeW(a0: *mut u16) -> u32;
    pub fn GetEnvironmentVariableW(a0: *mut u16, a1: *mut u16, a2: u32) -> u32;
    pub fn GetFileAttributesExW(a0: *mut u16, a1: i32, a2: *mut c_void) -> i32;
    pub fn GetFileAttributesW(a0: *mut u16) -> u32;
    pub fn GetFileSizeEx(a0: *mut c_void, a1: *mut _LARGE_INTEGER) -> i32;
    pub fn GetFocus() -> *mut HWND__;
    pub fn GetForegroundWindow() -> *mut HWND__;
    pub fn GetFullPathNameW(a0: *mut u16, a1: u32, a2: *mut u16, a3: *mut *mut u16) -> u32;
    pub fn GetGestureInfo(a0: *mut HGESTUREINFO__, a1: *mut tagGESTUREINFO) -> i32;
    pub fn GetHGlobalFromStream(a0: *mut IStream, a1: *mut *mut c_void) -> i32;
    pub fn GetKeyState(a0: i32) -> i16;
    pub fn GetLastError() -> u32;
    pub fn GetLocalTime(a0: *mut _SYSTEMTIME);
    pub fn GetLogicalDrives() -> u32;
    pub fn GetLongPathNameW(a0: *mut u16, a1: *mut u16, a2: u32) -> u32;
    pub fn GetMenu(a0: *mut HWND__) -> *mut HMENU__;
    pub fn GetMenuBarInfo(a0: *mut HWND__, a1: i32, a2: i32, a3: *mut tagMENUBARINFO) -> i32;
    pub fn GetMenuItemCount(a0: *mut HMENU__) -> i32;
    pub fn GetMenuItemInfoW(a0: *mut HMENU__, a1: u32, a2: i32, a3: *mut tagMENUITEMINFOW) -> i32;
    pub fn GetMessageW(a0: *mut tagMSG, a1: *mut HWND__, a2: u32, a3: u32) -> i32;
    pub fn GetModuleFileNameW(a0: *mut HINSTANCE__, a1: *mut u16, a2: u32) -> u32;
    pub fn GetModuleHandleW(a0: *mut u16) -> *mut HINSTANCE__;
    pub fn GetMonitorInfoW(a0: *mut HMONITOR__, a1: *mut tagMONITORINFO) -> i32;
    pub fn GetOpenFileNameW(a0: *mut tagOFNW) -> i32;
    pub fn GetOverlappedResult(a0: *mut c_void, a1: *mut _OVERLAPPED, a2: *mut u32, a3: i32)
        -> i32;
    pub fn GetParent(a0: *mut HWND__) -> *mut HWND__;
    pub fn GetPixel(a0: *mut HDC__, a1: i32, a2: i32) -> u32;
    pub fn GetPrivateProfileIntW(a0: *mut u16, a1: *mut u16, a2: i32, a3: *mut u16) -> u32;
    pub fn GetPrivateProfileStringW(
        a0: *mut u16,
        a1: *mut u16,
        a2: *mut u16,
        a3: *mut u16,
        a4: u32,
        a5: *mut u16,
    ) -> u32;
    pub fn GetProcAddress(a0: *mut HINSTANCE__, a1: *mut i8) -> *mut c_void;
    pub fn GetSaveFileNameW(a0: *mut tagOFNW) -> i32;
    pub fn GetScrollInfo(a0: *mut HWND__, a1: i32, a2: *mut tagSCROLLINFO) -> i32;
    pub fn GetStockObject(a0: i32) -> *mut c_void;
    pub fn GetSubMenu(a0: *mut HMENU__, a1: i32) -> *mut HMENU__;
    pub fn GetSystemInfo(a0: *mut _SYSTEM_INFO);
    pub fn GetSystemMetrics(a0: i32) -> i32;
    pub fn GetTempFileNameW(a0: *mut u16, a1: *mut u16, a2: u32, a3: *mut u16) -> u32;
    pub fn GetTempPathW(a0: u32, a1: *mut u16) -> u32;
    pub fn GetTickCount() -> u32;
    pub fn GetTickCount64() -> u64;
    pub fn GetVolumeInformationW(
        a0: *mut u16,
        a1: *mut u16,
        a2: u32,
        a3: *mut u32,
        a4: *mut u32,
        a5: *mut u32,
        a6: *mut u16,
        a7: u32,
    ) -> i32;
    pub fn GetWindow(a0: *mut HWND__, a1: u32) -> *mut HWND__;
    pub fn GetWindowDC(a0: *mut HWND__) -> *mut HDC__;
    pub fn GetWindowLongPtrW(a0: *mut HWND__, a1: i32) -> i64;
    pub fn GetWindowPlacement(a0: *mut HWND__, a1: *mut tagWINDOWPLACEMENT) -> i32;
    pub fn GetWindowRect(a0: *mut HWND__, a1: *mut tagRECT) -> i32;
    pub fn GetWindowTextLengthW(a0: *mut HWND__) -> i32;
    pub fn GetWindowTextW(a0: *mut HWND__, a1: *mut u16, a2: i32) -> i32;
    pub fn GetWindowThreadProcessId(a0: *mut HWND__, a1: *mut u32) -> u32;
    pub fn GlobalAlloc(a0: u32, a1: u64) -> *mut c_void;
    pub fn GlobalFree(a0: *mut c_void) -> *mut c_void;
    pub fn GlobalLock(a0: *mut c_void) -> *mut c_void;
    pub fn GlobalSize(a0: *mut c_void) -> u64;
    pub fn GlobalUnlock(a0: *mut c_void) -> i32;
    pub static mut IID_IDispatch: _GUID;
    pub static mut IID_IPersistFile: _GUID;
    pub static mut IID_IShellLinkW: _GUID;
    pub static mut IID_IWICImagingFactory: _GUID;
    pub fn InitCommonControlsEx(a0: *mut tagINITCOMMONCONTROLSEX) -> i32;
    pub fn InitializeConditionVariable(a0: *mut _RTL_CONDITION_VARIABLE);
    pub fn InitializeCriticalSection(a0: *mut _RTL_CRITICAL_SECTION);
    pub fn InvalidateRect(a0: *mut HWND__, a1: *mut tagRECT, a2: i32) -> i32;
    pub fn IsChild(a0: *mut HWND__, a1: *mut HWND__) -> i32;
    pub fn IsDialogMessageW(a0: *mut HWND__, a1: *mut tagMSG) -> i32;
    pub fn IsIconic(a0: *mut HWND__) -> i32;
    pub fn IsWindow(a0: *mut HWND__) -> i32;
    pub fn IsWindowEnabled(a0: *mut HWND__) -> i32;
    pub fn IsWindowVisible(a0: *mut HWND__) -> i32;
    pub fn KillTimer(a0: *mut HWND__, a1: u64) -> i32;
    pub fn LeaveCriticalSection(a0: *mut _RTL_CRITICAL_SECTION);
    pub fn LineTo(a0: *mut HDC__, a1: i32, a2: i32) -> i32;
    pub fn LoadCursorW(a0: *mut HINSTANCE__, a1: *mut u16) -> *mut HICON__;
    pub fn LoadImageW(
        a0: *mut HINSTANCE__,
        a1: *mut u16,
        a2: u32,
        a3: i32,
        a4: i32,
        a5: u32,
    ) -> *mut c_void;
    pub fn LoadLibraryW(a0: *mut u16) -> *mut HINSTANCE__;
    pub fn LocalFree(a0: *mut c_void) -> *mut c_void;
    pub fn MonitorFromPoint(a0: tagPOINT, a1: u32) -> *mut HMONITOR__;
    pub fn MonitorFromRect(a0: *mut tagRECT, a1: u32) -> *mut HMONITOR__;
    pub fn MonitorFromWindow(a0: *mut HWND__, a1: u32) -> *mut HMONITOR__;
    pub fn MoveFileExW(a0: *mut u16, a1: *mut u16, a2: u32) -> i32;
    pub fn MoveFileW(a0: *mut u16, a1: *mut u16) -> i32;
    pub fn MoveToEx(a0: *mut HDC__, a1: i32, a2: i32, a3: *mut tagPOINT) -> i32;
    pub fn MoveWindow(a0: *mut HWND__, a1: i32, a2: i32, a3: i32, a4: i32, a5: i32) -> i32;
    pub fn MultiByteToWideChar(
        a0: u32,
        a1: u32,
        a2: *mut i8,
        a3: i32,
        a4: *mut u16,
        a5: i32,
    ) -> i32;
    pub fn OffsetRect(a0: *mut tagRECT, a1: i32, a2: i32) -> i32;
    pub fn OpenClipboard(a0: *mut HWND__) -> i32;
    pub fn PatBlt(a0: *mut HDC__, a1: i32, a2: i32, a3: i32, a4: i32, a5: u32) -> i32;
    pub fn PathFileExistsW(a0: *mut u16) -> i32;
    pub fn PathFindExtensionW(a0: *mut u16) -> *mut u16;
    pub fn PathFindFileNameW(a0: *mut u16) -> *mut u16;
    pub fn PathRemoveExtensionW(a0: *mut u16);
    pub fn PathRemoveFileSpecW(a0: *mut u16) -> i32;
    pub fn PeekMessageW(a0: *mut tagMSG, a1: *mut HWND__, a2: u32, a3: u32, a4: u32) -> i32;
    pub fn Polygon(a0: *mut HDC__, a1: *mut tagPOINT, a2: i32) -> i32;
    pub fn Polyline(a0: *mut HDC__, a1: *mut tagPOINT, a2: i32) -> i32;
    pub fn PostMessageW(a0: *mut HWND__, a1: u32, a2: u64, a3: i64) -> i32;
    pub fn PostQuitMessage(a0: i32);
    pub fn PrintDlgW(a0: *mut tagPDW) -> i32;
    pub fn PropVariantClear(a0: *mut tagPROPVARIANT) -> i32;
    pub fn PtInRect(a0: *mut tagRECT, a1: tagPOINT) -> i32;
    pub fn PtInRegion(a0: *mut HRGN__, a1: i32, a2: i32) -> i32;
    pub fn ReadFile(
        a0: *mut c_void,
        a1: *mut c_void,
        a2: u32,
        a3: *mut u32,
        a4: *mut _OVERLAPPED,
    ) -> i32;
    pub fn Rectangle(a0: *mut HDC__, a1: i32, a2: i32, a3: i32, a4: i32) -> i32;
    pub fn RedrawWindow(a0: *mut HWND__, a1: *mut tagRECT, a2: *mut HRGN__, a3: u32) -> i32;
    pub fn RegCloseKey(a0: *mut HKEY__) -> i32;
    pub fn RegCreateKeyExW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: u32,
        a3: *mut u16,
        a4: u32,
        a5: u32,
        a6: *mut _SECURITY_ATTRIBUTES,
        a7: *mut *mut HKEY__,
        a8: *mut u32,
    ) -> i32;
    pub fn RegDeleteKeyW(a0: *mut HKEY__, a1: *mut u16) -> i32;
    pub fn RegDeleteTreeW(a0: *mut HKEY__, a1: *mut u16) -> i32;
    pub fn RegDeleteValueW(a0: *mut HKEY__, a1: *mut u16) -> i32;
    pub fn RegGetValueW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: *mut u16,
        a3: u32,
        a4: *mut u32,
        a5: *mut c_void,
        a6: *mut u32,
    ) -> i32;
    pub fn RegOpenKeyExW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: u32,
        a3: u32,
        a4: *mut *mut HKEY__,
    ) -> i32;
    pub fn RegQueryValueExW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: *mut u32,
        a3: *mut u32,
        a4: *mut u8,
        a5: *mut u32,
    ) -> i32;
    pub fn RegSetKeyValueW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: *mut u16,
        a3: u32,
        a4: *mut c_void,
        a5: u32,
    ) -> i32;
    pub fn RegSetValueExW(
        a0: *mut HKEY__,
        a1: *mut u16,
        a2: u32,
        a3: u32,
        a4: *mut u8,
        a5: u32,
    ) -> i32;
    pub fn RegisterClassExW(a0: *mut tagWNDCLASSEXW) -> u16;
    pub fn RegisterClipboardFormatW(a0: *mut u16) -> u32;
    pub fn ReleaseCapture() -> i32;
    pub fn ReleaseDC(a0: *mut HWND__, a1: *mut HDC__) -> i32;
    pub fn ReleaseSRWLockExclusive(a0: *mut _RTL_SRWLOCK);
    pub fn ReleaseSRWLockShared(a0: *mut _RTL_SRWLOCK);
    pub fn ResetEvent(a0: *mut c_void) -> i32;
    pub fn RestoreDC(a0: *mut HDC__, a1: i32) -> i32;
    pub fn RoundRect(a0: *mut HDC__, a1: i32, a2: i32, a3: i32, a4: i32, a5: i32, a6: i32) -> i32;
    pub fn SHBrowseForFolderW(a0: *mut _browseinfoW) -> *mut _ITEMIDLIST;
    pub fn SHChangeNotify(a0: i32, a1: u32, a2: *mut c_void, a3: *mut c_void);
    pub fn SHGetFolderPathW(
        a0: *mut HWND__,
        a1: i32,
        a2: *mut c_void,
        a3: u32,
        a4: *mut u16,
    ) -> i32;
    pub fn SHGetPathFromIDListW(a0: *mut _ITEMIDLIST, a1: *mut u16) -> i32;
    pub fn SaveDC(a0: *mut HDC__) -> i32;
    pub fn ScreenToClient(a0: *mut HWND__, a1: *mut tagPOINT) -> i32;
    pub fn SelectClipRgn(a0: *mut HDC__, a1: *mut HRGN__) -> i32;
    pub fn SelectObject(a0: *mut HDC__, a1: *mut c_void) -> *mut c_void;
    pub fn SendMessageW(a0: *mut HWND__, a1: u32, a2: u64, a3: i64) -> i64;
    pub fn SetActiveWindow(a0: *mut HWND__) -> *mut HWND__;
    pub fn SetBkColor(a0: *mut HDC__, a1: u32) -> u32;
    pub fn SetBkMode(a0: *mut HDC__, a1: i32) -> i32;
    pub fn SetBrushOrgEx(a0: *mut HDC__, a1: i32, a2: i32, a3: *mut tagPOINT) -> i32;
    pub fn SetCapture(a0: *mut HWND__) -> *mut HWND__;
    pub fn SetClipboardData(a0: u32, a1: *mut c_void) -> *mut c_void;
    pub fn SetCursor(a0: *mut HICON__) -> *mut HICON__;
    pub fn SetDIBitsToDevice(
        a0: *mut HDC__,
        a1: i32,
        a2: i32,
        a3: u32,
        a4: u32,
        a5: i32,
        a6: i32,
        a7: u32,
        a8: u32,
        a9: *mut c_void,
        a10: *mut tagBITMAPINFO,
        a11: u32,
    ) -> i32;
    pub fn SetFocus(a0: *mut HWND__) -> *mut HWND__;
    pub fn SetForegroundWindow(a0: *mut HWND__) -> i32;
    pub fn SetScrollInfo(a0: *mut HWND__, a1: i32, a2: *mut tagSCROLLINFO, a3: i32) -> i32;
    pub fn SetStretchBltMode(a0: *mut HDC__, a1: i32) -> i32;
    pub fn SetTextColor(a0: *mut HDC__, a1: u32) -> u32;
    pub fn SetThreadErrorMode(a0: u32, a1: *mut u32) -> i32;
    pub fn SetThreadPriority(a0: *mut c_void, a1: i32) -> i32;
    pub fn SetTimer(a0: *mut HWND__, a1: u64, a2: u32, a3: *mut c_void) -> u64;
    pub fn SetWindowLongPtrW(a0: *mut HWND__, a1: i32, a2: i64) -> i64;
    pub fn SetWindowLongW(a0: *mut HWND__, a1: i32, a2: i32) -> i32;
    pub fn SetWindowPos(
        a0: *mut HWND__,
        a1: *mut HWND__,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: i32,
        a6: u32,
    ) -> i32;
    pub fn SetWindowTextW(a0: *mut HWND__, a1: *mut u16) -> i32;
    pub fn SetWindowTheme(a0: *mut HWND__, a1: *mut u16, a2: *mut u16) -> i32;
    pub fn ShellExecuteW(
        a0: *mut HWND__,
        a1: *mut u16,
        a2: *mut u16,
        a3: *mut u16,
        a4: *mut u16,
        a5: i32,
    ) -> *mut HINSTANCE__;
    pub fn ShowWindow(a0: *mut HWND__, a1: i32) -> i32;
    pub fn Sleep(a0: u32);
    pub fn SleepConditionVariableCS(
        a0: *mut _RTL_CONDITION_VARIABLE,
        a1: *mut _RTL_CRITICAL_SECTION,
        a2: u32,
    ) -> i32;
    pub fn StartDocW(a0: *mut HDC__, a1: *mut _DOCINFOW) -> i32;
    pub fn StartPage(a0: *mut HDC__) -> i32;
    pub fn StrStrIW(a0: *mut u16, a1: *mut u16) -> *mut u16;
    pub fn StretchDIBits(
        a0: *mut HDC__,
        a1: i32,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: i32,
        a6: i32,
        a7: i32,
        a8: i32,
        a9: *mut c_void,
        a10: *mut tagBITMAPINFO,
        a11: u32,
        a12: u32,
    ) -> i32;
    pub fn SubmitThreadpoolWork(a0: *mut _TP_WORK);
    pub fn SysAllocString(a0: *mut u16) -> *mut u16;
    pub fn SystemParametersInfoW(a0: u32, a1: u32, a2: *mut c_void, a3: u32) -> i32;
    pub fn TextOutW(a0: *mut HDC__, a1: i32, a2: i32, a3: *mut u16, a4: i32) -> i32;
    pub fn TrackPopupMenu(
        a0: *mut HMENU__,
        a1: u32,
        a2: i32,
        a3: i32,
        a4: i32,
        a5: *mut HWND__,
        a6: *mut tagRECT,
    ) -> i32;
    pub fn TranslateMessage(a0: *mut tagMSG) -> i32;
    pub fn UpdateWindow(a0: *mut HWND__) -> i32;
    pub fn VariantClear(a0: *mut tagVARIANT) -> i32;
    pub fn VariantInit(a0: *mut tagVARIANT);
    pub fn WICConvertBitmapSource(
        a0: *mut _GUID,
        a1: *mut IWICBitmapSource,
        a2: *mut *mut IWICBitmapSource,
    ) -> i32;
    pub fn WaitForSingleObject(a0: *mut c_void, a1: u32) -> u32;
    pub fn WaitForThreadpoolWorkCallbacks(a0: *mut _TP_WORK, a1: i32);
    pub fn WakeAllConditionVariable(a0: *mut _RTL_CONDITION_VARIABLE);
    pub fn WakeConditionVariable(a0: *mut _RTL_CONDITION_VARIABLE);
    pub fn WideCharToMultiByte(
        a0: u32,
        a1: u32,
        a2: *mut u16,
        a3: i32,
        a4: *mut i8,
        a5: i32,
        a6: *mut i8,
        a7: *mut i32,
    ) -> i32;
    pub fn WinHttpAddRequestHeaders(a0: *mut c_void, a1: *mut u16, a2: u32, a3: u32) -> i32;
    pub fn WinHttpCloseHandle(a0: *mut c_void) -> i32;
    pub fn WinHttpConnect(a0: *mut c_void, a1: *mut u16, a2: u16, a3: u32) -> *mut c_void;
    pub fn WinHttpOpen(a0: *mut u16, a1: u32, a2: *mut u16, a3: *mut u16, a4: u32) -> *mut c_void;
    pub fn WinHttpOpenRequest(
        a0: *mut c_void,
        a1: *mut u16,
        a2: *mut u16,
        a3: *mut u16,
        a4: *mut u16,
        a5: *mut *mut u16,
        a6: u32,
    ) -> *mut c_void;
    pub fn WinHttpQueryDataAvailable(a0: *mut c_void, a1: *mut u32) -> i32;
    pub fn WinHttpQueryHeaders(
        a0: *mut c_void,
        a1: u32,
        a2: *mut u16,
        a3: *mut c_void,
        a4: *mut u32,
        a5: *mut u32,
    ) -> i32;
    pub fn WinHttpReadData(a0: *mut c_void, a1: *mut c_void, a2: u32, a3: *mut u32) -> i32;
    pub fn WinHttpReceiveResponse(a0: *mut c_void, a1: *mut c_void) -> i32;
    pub fn WinHttpSendRequest(
        a0: *mut c_void,
        a1: *mut u16,
        a2: u32,
        a3: *mut c_void,
        a4: u32,
        a5: u32,
        a6: u64,
    ) -> i32;
    pub fn WinHttpSetTimeouts(a0: *mut c_void, a1: i32, a2: i32, a3: i32, a4: i32) -> i32;
    pub fn WriteFile(
        a0: *mut c_void,
        a1: *mut c_void,
        a2: u32,
        a3: *mut u32,
        a4: *mut _OVERLAPPED,
    ) -> i32;
    pub fn WritePrivateProfileStringW(
        a0: *mut u16,
        a1: *mut u16,
        a2: *mut u16,
        a3: *mut u16,
    ) -> i32;
    pub fn __acrt_iob_func(a0: u32) -> *mut _iobuf;
    pub fn _commit(a0: i32) -> i32;
    pub fn _errno() -> *mut i32;
    pub fn _fileno(a0: *mut _iobuf) -> i32;
    pub fn _fseeki64(a0: *mut _iobuf, a1: i64, a2: i32) -> i32;
    pub fn _ftelli64(a0: *mut _iobuf) -> i64;
    pub fn _snwprintf_s(a0: *mut u16, a1: u64, a2: u64, a3: *mut u16, ...) -> i32;
    pub fn _stricmp(a0: *mut i8, a1: *mut i8) -> i32;
    pub fn _strnicmp(a0: *mut i8, a1: *mut i8, a2: u64) -> i32;
    pub fn _strtoi64(a0: *mut i8, a1: *mut *mut i8, a2: i32) -> i64;
    pub fn _wcsdup(a0: *mut u16) -> *mut u16;
    pub fn _wcsicmp(a0: *mut u16, a1: *mut u16) -> i32;
    pub fn _wcslwr_s(a0: *mut u16, a1: u64) -> i32;
    pub fn _wcsnicmp(a0: *mut u16, a1: *mut u16, a2: u64) -> i32;
    pub fn _wcstoi64(a0: *mut u16, a1: *mut *mut u16, a2: i32) -> i64;
    pub fn _wcsupr_s(a0: *mut u16, a1: u64) -> i32;
    pub fn _wfopen(a0: *mut u16, a1: *mut u16) -> *mut _iobuf;
    pub fn _wfsopen(a0: *mut u16, a1: *mut u16, a2: i32) -> *mut _iobuf;
    pub fn _wtoi(a0: *mut u16) -> i32;
    pub fn abs(a0: i32) -> i32;
    pub fn atan2(a0: f64, a1: f64) -> f64;
    pub fn calloc(a0: u64, a1: u64) -> *mut c_void;
    pub fn ceil(a0: f64) -> f64;
    pub fn cos(a0: f64) -> f64;
    pub fn exp(a0: f64) -> f64;
    pub fn fabs(a0: f64) -> f64;
    pub fn fclose(a0: *mut _iobuf) -> i32;
    pub fn feof(a0: *mut _iobuf) -> i32;
    pub fn ferror(a0: *mut _iobuf) -> i32;
    pub fn fflush(a0: *mut _iobuf) -> i32;
    pub fn fgetc(a0: *mut _iobuf) -> i32;
    pub fn floor(a0: f64) -> f64;
    pub fn fmax(a0: f64, a1: f64) -> f64;
    pub fn fmin(a0: f64, a1: f64) -> f64;
    pub fn fmod(a0: f64, a1: f64) -> f64;
    pub fn fprintf(a0: *mut _iobuf, a1: *mut i8, ...) -> i32;
    pub fn fputc(a0: i32, a1: *mut _iobuf) -> i32;
    pub fn fputs(a0: *mut i8, a1: *mut _iobuf) -> i32;
    pub fn fread(a0: *mut c_void, a1: u64, a2: u64, a3: *mut _iobuf) -> u64;
    pub fn free(a0: *mut c_void);
    pub fn fseek(a0: *mut _iobuf, a1: i32, a2: i32) -> i32;
    pub fn ftell(a0: *mut _iobuf) -> i32;
    pub fn fwrite(a0: *mut c_void, a1: u64, a2: u64, a3: *mut _iobuf) -> u64;
    pub fn malloc(a0: u64) -> *mut c_void;
    pub fn mciSendStringW(a0: *mut u16, a1: *mut u16, a2: u32, a3: *mut HWND__) -> u32;
    pub fn memcmp(a0: *const c_void, a1: *const c_void, a2: usize) -> i32;
    pub fn memcpy(a0: *mut c_void, a1: *const c_void, a2: usize) -> *mut c_void;
    pub fn memmove(a0: *mut c_void, a1: *const c_void, a2: usize) -> *mut c_void;
    pub fn memset(a0: *mut c_void, a1: i32, a2: usize) -> *mut c_void;
    pub fn pow(a0: f64, a1: f64) -> f64;
    pub fn powf(a0: f32, a1: f32) -> f32;
    pub fn printf(a0: *mut i8, ...) -> i32;
    pub fn qsort(a0: *mut c_void, a1: u64, a2: u64, a3: *mut c_void);
    pub fn rand() -> i32;
    pub fn realloc(a0: *mut c_void, a1: u64) -> *mut c_void;
    pub fn round(a0: f64) -> f64;
    pub fn sin(a0: f64) -> f64;
    pub fn snprintf(a0: *mut i8, a1: u64, a2: *mut i8, ...) -> i32;
    pub fn sqlite3_bind_int(a0: *mut sqlite3_stmt, a1: i32, a2: i32) -> i32;
    pub fn sqlite3_bind_text16(
        a0: *mut sqlite3_stmt,
        a1: i32,
        a2: *mut c_void,
        a3: i32,
        a4: *mut c_void,
    ) -> i32;
    pub fn sqlite3_busy_timeout(a0: *mut sqlite3, a1: i32) -> i32;
    pub fn sqlite3_close(a0: *mut sqlite3) -> i32;
    pub fn sqlite3_column_int(a0: *mut sqlite3_stmt, a1: i32) -> i32;
    pub fn sqlite3_create_collation16(
        a0: *mut sqlite3,
        a1: *mut c_void,
        a2: i32,
        a3: *mut c_void,
        a4: *mut c_void,
    ) -> i32;
    pub fn sqlite3_exec(
        a0: *mut sqlite3,
        a1: *mut i8,
        a2: *mut c_void,
        a3: *mut c_void,
        a4: *mut *mut i8,
    ) -> i32;
    pub fn sqlite3_finalize(a0: *mut sqlite3_stmt) -> i32;
    pub fn sqlite3_open16(a0: *mut c_void, a1: *mut *mut sqlite3) -> i32;
    pub fn sqlite3_prepare_v2(
        a0: *mut sqlite3,
        a1: *mut i8,
        a2: i32,
        a3: *mut *mut sqlite3_stmt,
        a4: *mut *mut i8,
    ) -> i32;
    pub fn sqlite3_reset(a0: *mut sqlite3_stmt) -> i32;
    pub fn sqlite3_step(a0: *mut sqlite3_stmt) -> i32;
    pub fn sqrt(a0: f64) -> f64;
    pub fn sscanf(a0: *mut i8, a1: *mut i8, ...) -> i32;
    pub fn strchr(a0: *mut i8, a1: i32) -> *mut i8;
    pub fn strcmp(a0: *mut i8, a1: *mut i8) -> i32;
    pub fn strcpy_s(a0: *mut i8, a1: u64, a2: *mut i8) -> i32;
    pub fn strlen(a0: *const i8) -> usize;
    pub fn strncmp(a0: *mut i8, a1: *mut i8, a2: u64) -> i32;
    pub fn strrchr(a0: *mut i8, a1: i32) -> *mut i8;
    pub fn strspn(a0: *mut i8, a1: *mut i8) -> u64;
    pub fn strstr(a0: *mut i8, a1: *mut i8) -> *mut i8;
    pub fn towlower(a0: u16) -> u16;
    pub fn towupper(a0: u16) -> u16;
    pub fn wcscat_s(a0: *mut u16, a1: u64, a2: *mut u16) -> i32;
    pub fn wcschr(a0: *mut u16, a1: u16) -> *mut u16;
    pub fn wcscmp(a0: *mut u16, a1: *mut u16) -> i32;
    pub fn wcscpy_s(a0: *mut u16, a1: u64, a2: *mut u16) -> i32;
    pub fn wcslen(a0: *mut u16) -> u64;
    pub fn wcsncpy_s(a0: *mut u16, a1: u64, a2: *mut u16, a3: u64) -> i32;
    pub fn wcspbrk(a0: *mut u16, a1: *mut u16) -> *mut u16;
    pub fn wcsstr(a0: *mut u16, a1: *mut u16) -> *mut u16;
    pub fn wcstod(a0: *mut u16, a1: *mut *mut u16) -> f64;
}
pub const ANNOT_FREEHAND: i32 = 7;
pub const ANNOT_TEXT: i32 = 5;
pub const CANVAS_TOOL_CLONE: i32 = 1;
pub const CANVAS_TOOL_HEAL: i32 = 2;
pub const CANVAS_TOOL_REDEYE: i32 = 3;
pub const CANVAS_TOOL_VIEW: i32 = 0;
pub const CLSCTX_INPROC_SERVER: i32 = 1;
pub const COINIT_APARTMENTTHREADED: i32 = 2;
pub const COINIT_MULTITHREADED: i32 = 0;
pub const COLOR_FX_AUTO_COLOR: i32 = 3;
pub const COLOR_FX_AUTO_CONTRAST: i32 = 4;
pub const COLOR_FX_GRAYSCALE: i32 = 0;
pub const COLOR_FX_NEGATIVE: i32 = 2;
pub const COLOR_FX_SEPIA: i32 = 1;
pub const EFF_THEME_DARK: i32 = 1;
pub const EFF_THEME_LIGHT: i32 = 0;
pub const FS_BTN_100: i32 = 4122;
pub const FS_BTN_ADJUST: i32 = 4111;
pub const FS_BTN_CLONE: i32 = 4114;
pub const FS_BTN_CROP: i32 = 4105;
pub const FS_BTN_DEL: i32 = 4127;
pub const FS_BTN_DRAW: i32 = 4106;
pub const FS_BTN_EXIT: i32 = 4128;
pub const FS_BTN_EXT: i32 = 4116;
pub const FS_BTN_FIRST: i32 = 4117;
pub const FS_BTN_FIT: i32 = 4121;
pub const FS_BTN_FLIPH: i32 = 4109;
pub const FS_BTN_FLIPV: i32 = 4110;
pub const FS_BTN_FX: i32 = 4112;
pub const FS_BTN_HEAL: i32 = 4115;
pub const FS_BTN_LAST: i32 = 4120;
pub const FS_BTN_NEXT: i32 = 4119;
pub const FS_BTN_PREV: i32 = 4118;
pub const FS_BTN_QUIT: i32 = 4129;
pub const FS_BTN_REDEYE: i32 = 4113;
pub const FS_BTN_RESIZE: i32 = 4104;
pub const FS_BTN_ROTL: i32 = 4107;
pub const FS_BTN_ROTR: i32 = 4108;
pub const FS_BTN_SAVE: i32 = 4101;
pub const FS_BTN_SAVEAS: i32 = 4102;
pub const FS_BTN_SAVECOM: i32 = 4130;
pub const FS_BTN_SLIDE: i32 = 4126;
pub const FS_BTN_TAG: i32 = 4125;
pub const FS_BTN_UNDO: i32 = 4103;
pub const FS_BTN_ZIN: i32 = 4123;
pub const FS_BTN_ZOUT: i32 = 4124;
pub const FindExInfoBasic: i32 = 1;
pub const FindExSearchNameMatch: i32 = 0;
pub const GetFileExInfoStandard: i32 = 0;
pub const H: i32 = 55;
pub const IDC_ADDR_EDIT: i32 = 2015;
pub const IDC_ADDR_GO: i32 = 2016;
pub const IDC_BTN_BATCH: i32 = 2010;
pub const IDC_BTN_CAPTURE: i32 = 2011;
pub const IDC_BTN_COMPARE: i32 = 2004;
pub const IDC_BTN_CROP: i32 = 2008;
pub const IDC_BTN_DRAW: i32 = 2009;
pub const IDC_BTN_FS: i32 = 2003;
pub const IDC_BTN_PRINT: i32 = 2012;
pub const IDC_BTN_REFRESH: i32 = 2002;
pub const IDC_BTN_ROTL: i32 = 2006;
pub const IDC_BTN_ROTR: i32 = 2007;
pub const IDC_BTN_SETTINGS: i32 = 2014;
pub const IDC_BTN_SLIDE: i32 = 2005;
pub const IDC_BTN_SORTDIR: i32 = 2021;
pub const IDC_BTN_THEME: i32 = 2013;
pub const IDC_BTN_UP: i32 = 2001;
pub const IDC_CHK_TAGGED: i32 = 2018;
pub const IDC_CMB_RATING: i32 = 2019;
pub const IDC_CMB_SORT: i32 = 2020;
pub const IDC_FILTER_EDIT: i32 = 2017;
pub const IDC_HISTOGRAM: i32 = 2025;
pub const IDC_PREVIEW_CANVAS: i32 = 2024;
pub const IDC_STATUSBAR: i32 = 2027;
pub const IDC_THUMB_GRID: i32 = 2026;
pub const IDC_THUMB_SLIDER: i32 = 2022;
pub const IDC_TREE: i32 = 2023;
pub const MAG_CIRCLE: i32 = 1;
pub const MAG_SQUARE: i32 = 0;
pub const MAX_PIECES: i32 = 8;
pub const N: i32 = 4345;
pub const PSD_COMP_RAW: i32 = 0;
pub const PSD_COMP_RLE: i32 = 1;
pub const PSD_COMP_ZIP: i32 = 2;
pub const PSD_COMP_ZIP_PRED: i32 = 3;
pub const PSD_MODE_BITMAP: i32 = 0;
pub const PSD_MODE_CMYK: i32 = 4;
pub const PSD_MODE_DUOTONE: i32 = 8;
pub const PSD_MODE_GRAYSCALE: i32 = 1;
pub const PSD_MODE_INDEXED: i32 = 2;
pub const PSD_MODE_LAB: i32 = 9;
pub const PSD_MODE_MULTICHANNEL: i32 = 7;
pub const PSD_MODE_RGB: i32 = 3;
pub const RESAMPLE_BILINEAR: i32 = 6;
pub const RESAMPLE_COUNT: i32 = 11;
pub const RESAMPLE_LANCZOS2: i32 = 1;
pub const RESAMPLE_LANCZOS3: i32 = 0;
pub const RESAMPLE_MITCHELL: i32 = 2;
pub const RESAMPLE_NEAREST: i32 = 10;
pub const RGB_WORDS: i32 = 262144;
pub const SORT_CUSTOM: i32 = 5;
pub const SORT_NAME: i32 = 0;
pub const SPECIAL_FX_BUMPMAP: i32 = 2;
pub const SPECIAL_FX_COUNT: i32 = 6;
pub const SPECIAL_FX_DROPSHADOW: i32 = 0;
pub const SPECIAL_FX_FRAMING: i32 = 1;
pub const SPECIAL_FX_LENS: i32 = 5;
pub const SPECIAL_FX_OILPAINT: i32 = 4;
pub const SPECIAL_FX_SKETCH: i32 = 3;
pub const STATFLAG_NONAME: i32 = 1;
pub const THEME_DARK: i32 = 2;
pub const THEME_LIGHT: i32 = 1;
pub const THEME_SYSTEM: i32 = 0;
pub const THUMB_LOADING: i32 = 1;
pub const THUMB_NONE: i32 = 0;
pub const THUMB_READY: i32 = 2;
pub const VT_BOOL: i32 = 11;
pub const VT_BSTR: i32 = 8;
pub const VT_DISPATCH: i32 = 9;
pub const VT_I4: i32 = 3;
pub const VT_R4: i32 = 4;
pub const VT_UI2: i32 = 18;
pub const W: i32 = 79;
pub const WHEEL_NEXT_PREV: i32 = 1;
pub const WHEEL_SCROLL: i32 = 2;
pub const WHEEL_ZOOM: i32 = 0;
pub const WICBitmapDitherTypeNone: i32 = 0;
pub const WICBitmapEncoderNoCache: i32 = 2;
pub const WICBitmapInterpolationModeLinear: i32 = 1;
pub const WICBitmapPaletteTypeCustom: i32 = 0;
pub const WICDecodeMetadataCacheOnDemand: i32 = 0;
pub const XDB_ALL: i32 = 7;
pub const XDB_ORDER: i32 = 4;
pub const XDB_RATING: i32 = 2;
pub const XDB_TAG: i32 = 1;
pub const XUPD_ACT_DOWNLOAD: i32 = 1;
pub const XUPD_ACT_LATER: i32 = 0;
pub const XUPD_ACT_VIEW_PAGE: i32 = 2;
