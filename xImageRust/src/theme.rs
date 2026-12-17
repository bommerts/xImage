use super::*;
pub static mut g_theme: XTheme = unsafe { std::mem::zeroed::<XTheme>() };

pub static mut g_effective_theme: i32 = EFF_THEME_LIGHT;

pub unsafe extern "C" fn apply_uxtheme_app_mode(eff: i32) {
    let mut hUx: *mut HINSTANCE__ = GetModuleHandleW((windows_sys::w!("uxtheme.dll") as *mut u16));
    if (hUx).is_null() {
        hUx = LoadLibraryW((windows_sys::w!("uxtheme.dll") as *mut u16));
    }
    if (hUx).is_null() {
        return;
    }
    let fnSet: *mut c_void = GetProcAddress(hUx, (135u64) as *mut i8);
    let fnFlush: *mut c_void = GetProcAddress(hUx, (136u64) as *mut i8);
    if !(fnSet).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(i32) -> i32>(fnSet))(
            if eff == EFF_THEME_DARK { 2i32 } else { 3i32 },
        );
    }
    if !(fnFlush).is_null() {
        (std::mem::transmute::<*mut c_void, unsafe extern "C" fn()>(fnFlush))();
    }
}

pub unsafe extern "C" fn xtheme_detect_windows_system() -> i32 {
    let mut hKey: *mut HKEY__ = std::ptr::null_mut::<HKEY__>();
    let mut val: u32 = 1u32;
    let mut sz: u32 = 4u32;
    if RegOpenKeyExW(
        ((2147483649u32 as i32) as u64) as *mut HKEY__,
        (windows_sys::w!("Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize")
            as *mut u16),
        0u32,
        ((((131072i32 | 1i32) | 8i32) | 16i32) & (!1048576i32)) as u32,
        std::ptr::addr_of_mut!(hKey),
    ) == 0i32
    {
        if RegQueryValueExW(
            hKey,
            (windows_sys::w!("AppsUseLightTheme") as *mut u16),
            std::ptr::null_mut::<u32>(),
            std::ptr::null_mut::<u32>(),
            (std::ptr::addr_of_mut!(val)) as *mut u8,
            std::ptr::addr_of_mut!(sz),
        ) == 0i32
        {
            RegCloseKey(hKey);
            return if val == 0u32 {
                EFF_THEME_DARK
            } else {
                EFF_THEME_LIGHT
            };
        }
        RegCloseKey(hKey);
    }
    return EFF_THEME_LIGHT;
}

pub unsafe extern "C" fn xtheme_resolve(mode: i32) -> i32 {
    if mode == THEME_LIGHT {
        return EFF_THEME_LIGHT;
    }
    if mode == THEME_DARK {
        return EFF_THEME_DARK;
    }
    return xtheme_detect_windows_system();
}

pub unsafe extern "C" fn destroy_brushes() {
    if !(g_theme.br_win_bg).is_null() {
        DeleteObject((g_theme.br_win_bg) as *mut c_void);
        g_theme.br_win_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_surface_bg).is_null() {
        DeleteObject((g_theme.br_surface_bg) as *mut c_void);
        g_theme.br_surface_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_panel_bg).is_null() {
        DeleteObject((g_theme.br_panel_bg) as *mut c_void);
        g_theme.br_panel_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_toolbar_bg).is_null() {
        DeleteObject((g_theme.br_toolbar_bg) as *mut c_void);
        g_theme.br_toolbar_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_input_bg).is_null() {
        DeleteObject((g_theme.br_input_bg) as *mut c_void);
        g_theme.br_input_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_selection_bg).is_null() {
        DeleteObject((g_theme.br_selection_bg) as *mut c_void);
        g_theme.br_selection_bg = std::ptr::null_mut::<HBRUSH__>();
    }
    if !(g_theme.br_border).is_null() {
        DeleteObject((g_theme.br_border) as *mut c_void);
        g_theme.br_border = std::ptr::null_mut::<HBRUSH__>();
    }
}

pub unsafe extern "C" fn rebuild_palette(eff: i32) {
    destroy_brushes();
    g_effective_theme = eff;
    apply_uxtheme_app_mode(eff);
    if eff == EFF_THEME_DARK {
        g_theme.win_bg = ((22i32 | (25i32 << 8i32)) as u32) | (31u32 << 16i32);
        g_theme.surface_bg = ((28i32 | (32i32 << 8i32)) as u32) | (40u32 << 16i32);
        g_theme.panel_bg = ((35i32 | (40i32 << 8i32)) as u32) | (51u32 << 16i32);
        g_theme.canvas_bg = ((17i32 | (19i32 << 8i32)) as u32) | (24u32 << 16i32);
        g_theme.toolbar_bg = ((27i32 | (31i32 << 8i32)) as u32) | (39u32 << 16i32);
        g_theme.border = ((54i32 | (62i32 << 8i32)) as u32) | (76u32 << 16i32);
        g_theme.text_primary = ((230i32 | (237i32 << 8i32)) as u32) | (243u32 << 16i32);
        g_theme.text_secondary = ((154i32 | (164i32 << 8i32)) as u32) | (178u32 << 16i32);
        g_theme.accent = ((68i32 | (147i32 << 8i32)) as u32) | (248u32 << 16i32);
        g_theme.selection_bg = ((36i32 | (59i32 << 8i32)) as u32) | (85u32 << 16i32);
        g_theme.hover_bg = ((48i32 | (56i32 << 8i32)) as u32) | (70u32 << 16i32);
        g_theme.input_bg = ((20i32 | (23i32 << 8i32)) as u32) | (29u32 << 16i32);
        g_theme.tag_badge = ((245i32 | (158i32 << 8i32)) as u32) | (11u32 << 16i32);
        g_theme.danger = ((248i32 | (81i32 << 8i32)) as u32) | (73u32 << 16i32);
    } else {
        g_theme.win_bg = ((245i32 | (246i32 << 8i32)) as u32) | (248u32 << 16i32);
        g_theme.surface_bg = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
        g_theme.panel_bg = ((236i32 | (239i32 << 8i32)) as u32) | (244u32 << 16i32);
        g_theme.canvas_bg = ((228i32 | (231i32 << 8i32)) as u32) | (236u32 << 16i32);
        g_theme.toolbar_bg = ((249i32 | (250i32 << 8i32)) as u32) | (251u32 << 16i32);
        g_theme.border = ((204i32 | (211i32 << 8i32)) as u32) | (219u32 << 16i32);
        g_theme.text_primary = ((26i32 | (31i32 << 8i32)) as u32) | (44u32 << 16i32);
        g_theme.text_secondary = ((87i32 | (96i32 << 8i32)) as u32) | (106u32 << 16i32);
        g_theme.accent = ((9i32 | (105i32 << 8i32)) as u32) | (218u32 << 16i32);
        g_theme.selection_bg = ((220i32 | (235i32 << 8i32)) as u32) | (255u32 << 16i32);
        g_theme.hover_bg = ((226i32 | (232i32 << 8i32)) as u32) | (240u32 << 16i32);
        g_theme.input_bg = ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32);
        g_theme.tag_badge = ((217i32 | (119i32 << 8i32)) as u32) | (6u32 << 16i32);
        g_theme.danger = ((207i32 | (34i32 << 8i32)) as u32) | (46u32 << 16i32);
    }
    g_theme.br_win_bg = CreateSolidBrush(g_theme.win_bg);
    g_theme.br_surface_bg = CreateSolidBrush(g_theme.surface_bg);
    g_theme.br_panel_bg = CreateSolidBrush(g_theme.panel_bg);
    g_theme.br_toolbar_bg = CreateSolidBrush(g_theme.toolbar_bg);
    g_theme.br_input_bg = CreateSolidBrush(g_theme.input_bg);
    g_theme.br_selection_bg = CreateSolidBrush(g_theme.selection_bg);
    g_theme.br_border = CreateSolidBrush(g_theme.border);
    if (g_theme.font_ui).is_null() {
        g_theme.font_ui = CreateFontW(
            -13i32,
            0i32,
            0i32,
            0i32,
            400i32,
            0u32,
            0u32,
            0u32,
            1u32,
            0u32,
            0u32,
            5u32,
            (0i32 | 32i32) as u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
        g_theme.font_bold = CreateFontW(
            -13i32,
            0i32,
            0i32,
            0i32,
            600i32,
            0u32,
            0u32,
            0u32,
            1u32,
            0u32,
            0u32,
            5u32,
            (0i32 | 32i32) as u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
        g_theme.font_small = CreateFontW(
            -12i32,
            0i32,
            0i32,
            0i32,
            400i32,
            0u32,
            0u32,
            0u32,
            1u32,
            0u32,
            0u32,
            5u32,
            (0i32 | 32i32) as u32,
            (windows_sys::w!("Segoe UI") as *mut u16),
        );
    }
}

pub unsafe extern "C" fn xtheme_init(mode: i32) {
    memset(
        (std::ptr::addr_of_mut!(g_theme)) as *mut c_void,
        0i32,
        136u64 as usize,
    );
    g_settings.theme_mode = mode;
    rebuild_palette(xtheme_resolve(mode));
}

pub unsafe extern "C" fn xtheme_set_mode(mode: i32) {
    g_settings.theme_mode = mode;
    rebuild_palette(xtheme_resolve(mode));
}

pub unsafe extern "C" fn xtheme_refresh_system() {
    if g_settings.theme_mode != THEME_SYSTEM {
        return;
    }
    let eff: i32 = xtheme_detect_windows_system();
    if eff != g_effective_theme {
        rebuild_palette(eff);
    }
}

pub unsafe extern "C" fn xtheme_apply_window(hwnd: *mut HWND__) {
    if (hwnd).is_null() {
        return;
    }
    let mut dark: i32 = if g_effective_theme == EFF_THEME_DARK {
        1i32
    } else {
        0i32
    };
    let hUx: *mut HINSTANCE__ = GetModuleHandleW((windows_sys::w!("uxtheme.dll") as *mut u16));
    if !(hUx).is_null() {
        let fnAllow: *mut c_void = GetProcAddress(hUx, (133u64) as *mut i8);
        if !(fnAllow).is_null() {
            (std::mem::transmute::<*mut c_void, unsafe extern "C" fn(*mut HWND__, i32) -> i32>(
                fnAllow,
            ))(hwnd, dark);
        }
    }
    if DwmSetWindowAttribute(
        hwnd,
        20u32,
        (std::ptr::addr_of_mut!(dark)) as *mut c_void,
        4u32,
    ) < 0i32
    {
        DwmSetWindowAttribute(
            hwnd,
            19u32,
            (std::ptr::addr_of_mut!(dark)) as *mut c_void,
            4u32,
        );
    }
    SetWindowPos(
        hwnd,
        std::ptr::null_mut::<HWND__>(),
        0i32,
        0i32,
        0i32,
        0i32,
        (((2i32 | 1i32) | 4i32) | 32i32) as u32,
    );
    InvalidateRect(hwnd, std::ptr::null_mut::<tagRECT>(), 1i32);
}

pub unsafe extern "C" fn xtheme_style_control(ctrl: *mut HWND__, kind: i32) {
    if (ctrl).is_null() {
        return;
    }
    let dark: bool = g_effective_theme == EFF_THEME_DARK;
    if kind == 0i32 {
        SetWindowTheme(
            ctrl,
            if (dark as i32) != 0 {
                (windows_sys::w!("DarkMode_Explorer") as *mut u16)
            } else {
                (windows_sys::w!("Explorer") as *mut u16)
            },
            std::ptr::null_mut::<u16>(),
        );
    } else {
        if kind == 1i32 {
            SetWindowTheme(
                ctrl,
                if (dark as i32) != 0 {
                    (windows_sys::w!("DarkMode_CFD") as *mut u16)
                } else {
                    (windows_sys::w!("CFD") as *mut u16)
                },
                std::ptr::null_mut::<u16>(),
            );
        } else {
            if kind == 2i32 {
                SetWindowTheme(
                    ctrl,
                    (windows_sys::w!("") as *mut u16),
                    (windows_sys::w!("") as *mut u16),
                );
            }
        }
    }
    InvalidateRect(ctrl, std::ptr::null_mut::<tagRECT>(), 1i32);
}

pub unsafe extern "C" fn draw_menubar_bottom_line(hwnd: *mut HWND__) {
    let mut mbi: tagMENUBARINFO = unsafe { std::mem::zeroed::<tagMENUBARINFO>() };
    memset(
        (std::ptr::addr_of_mut!(mbi)) as *mut c_void,
        0i32,
        48u64 as usize,
    );
    mbi.cbSize = 48u32;
    if !(GetMenuBarInfo(
        hwnd,
        4294967293u32 as i32,
        0i32,
        std::ptr::addr_of_mut!(mbi),
    ) != 0)
    {
        return;
    }
    let mut wr: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
    GetWindowRect(hwnd, std::ptr::addr_of_mut!(wr));
    let mut line: tagRECT = mbi.rcBar;
    OffsetRect(std::ptr::addr_of_mut!(line), -wr.left, -wr.top);
    line.top = line.bottom;
    line.bottom = line.top + 1i32;
    let hdc: *mut HDC__ = GetWindowDC(hwnd);
    if !(hdc).is_null() {
        FillRect(hdc, std::ptr::addr_of_mut!(line), g_theme.br_border);
        ReleaseDC(hwnd, hdc);
    }
}

pub unsafe extern "C" fn xtheme_handle_menubar_msg(
    hwnd: *mut HWND__,
    msg: u32,
    wp: u64,
    lp: i64,
    out_res: *mut i64,
) -> bool {
    {
        match msg {
            145 => {
                let pUDM: *mut UAHMENU = (lp) as *mut UAHMENU;
                let mut mbi: tagMENUBARINFO = unsafe { std::mem::zeroed::<tagMENUBARINFO>() };
                memset(
                    (std::ptr::addr_of_mut!(mbi)) as *mut c_void,
                    0i32,
                    48u64 as usize,
                );
                mbi.cbSize = 48u32;
                if (!(pUDM).is_null())
                    && (GetMenuBarInfo(
                        hwnd,
                        4294967293u32 as i32,
                        0i32,
                        std::ptr::addr_of_mut!(mbi),
                    ) != 0)
                {
                    let mut wr: tagRECT = unsafe { std::mem::zeroed::<tagRECT>() };
                    GetWindowRect(hwnd, std::ptr::addr_of_mut!(wr));
                    let mut rc: tagRECT = mbi.rcBar;
                    OffsetRect(std::ptr::addr_of_mut!(rc), -wr.left, -wr.top);
                    FillRect(
                        (*pUDM).hdc,
                        std::ptr::addr_of_mut!(rc),
                        g_theme.br_toolbar_bg,
                    );
                }
                (*out_res) = 0i64;
                return true;
            }
            146 => {
                let pUDMI: *mut UAHDRAWMENUITEM = (lp) as *mut UAHDRAWMENUITEM;
                if (pUDMI).is_null() {
                    (*out_res) = 0i64;
                    return true;
                }
                let mut text: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
                let mut mii: tagMENUITEMINFOW = unsafe { std::mem::zeroed::<tagMENUITEMINFOW>() };
                memset(
                    (std::ptr::addr_of_mut!(mii)) as *mut c_void,
                    0i32,
                    80u64 as usize,
                );
                mii.cbSize = 80u32;
                mii.fMask = 64u32;
                mii.dwTypeData = std::ptr::addr_of_mut!(text) as *mut u16;
                mii.cch = 127u32;
                GetMenuItemInfoW(
                    (*pUDMI).um.hmenu,
                    ((*pUDMI).umi.iPosition) as u32,
                    1i32,
                    std::ptr::addr_of_mut!(mii),
                );
                let st: u32 = (*pUDMI).dis.itemState;
                let mut bg: *mut HBRUSH__ = g_theme.br_toolbar_bg;
                if (st & ((1i32 | 64i32) as u32)) != 0 {
                    bg = g_theme.br_selection_bg;
                }
                FillRect(
                    (*pUDMI).um.hdc,
                    (std::ptr::addr_of_mut!((*pUDMI).dis.rcItem)),
                    bg,
                );
                let tc: u32 = if (st & (((128i32 | 2i32) | 4i32) as u32)) != 0 {
                    g_theme.text_secondary
                } else {
                    g_theme.text_primary
                };
                SetBkMode((*pUDMI).um.hdc, 1i32);
                SetTextColor((*pUDMI).um.hdc, tc);
                let of: *mut c_void =
                    SelectObject((*pUDMI).um.hdc, (g_theme.font_ui) as *mut c_void);
                let mut dt_flags: u32 = ((1i32 | 4i32) | 32i32) as u32;
                if (st & 256u32) != 0 {
                    dt_flags |= 1048576u32;
                }
                DrawTextW(
                    (*pUDMI).um.hdc,
                    std::ptr::addr_of_mut!(text) as *mut u16,
                    -1i32,
                    (std::ptr::addr_of_mut!((*pUDMI).dis.rcItem)),
                    dt_flags,
                );
                SelectObject((*pUDMI).um.hdc, of);
                (*out_res) = 0i64;
                return true;
            }
            133 | 134 => {
                (*out_res) = DefWindowProcW(hwnd, msg, wp, lp);
                draw_menubar_bottom_line(hwnd);
                return true;
            }
            _ => {}
        }
    }
    return false;
}

pub unsafe extern "C" fn xtheme_draw_button(dis: *mut tagDRAWITEMSTRUCT) {
    if ((dis).is_null()) || ((*dis).CtlType != 4u32) {
        return;
    }
    let dc: *mut HDC__ = (*dis).hDC;
    let mut rc: tagRECT = (*dis).rcItem;
    let pressed: bool = ((*dis).itemState & 1u32) != 0u32;
    let disabled: bool = ((*dis).itemState & 4u32) != 0u32;
    let focused: bool = ((*dis).itemState & 16u32) != 0u32;
    let chk_tag: i64 = GetWindowLongPtrW((*dis).hwndItem, -21i32);
    if (chk_tag == 1i64) || (chk_tag == 2i64) {
        let is_checked: bool = chk_tag == 2i64;
        FillRect(dc, std::ptr::addr_of_mut!(rc), g_theme.br_win_bg);
        let by: i32 = rc.top + (((rc.bottom - rc.top) - 15i32) / 2i32);
        let box_: tagRECT = tagRECT {
            left: (rc.left + 1i32),
            top: by,
            right: (rc.left + 16i32),
            bottom: (by + 15i32),
        };
        let fb: *mut HBRUSH__ = CreateSolidBrush(if (is_checked as i32) != 0 {
            g_theme.accent
        } else {
            g_theme.input_bg
        });
        let bp: *mut HPEN__ = CreatePen(
            0i32,
            1i32,
            if (is_checked as i32) != 0 {
                g_theme.accent
            } else {
                g_theme.border
            },
        );
        let ob: *mut c_void = SelectObject(dc, (fb) as *mut c_void);
        let op: *mut c_void = SelectObject(dc, (bp) as *mut c_void);
        RoundRect(dc, box_.left, box_.top, box_.right, box_.bottom, 4i32, 4i32);
        SelectObject(dc, op);
        SelectObject(dc, ob);
        DeleteObject((fb) as *mut c_void);
        DeleteObject((bp) as *mut c_void);
        if is_checked {
            let cp: *mut HPEN__ = CreatePen(
                0i32,
                2i32,
                ((255i32 | (255i32 << 8i32)) as u32) | (255u32 << 16i32),
            );
            let ocp: *mut c_void = SelectObject(dc, (cp) as *mut c_void);
            MoveToEx(
                dc,
                box_.left + 3i32,
                box_.top + 7i32,
                std::ptr::null_mut::<tagPOINT>(),
            );
            LineTo(dc, box_.left + 6i32, box_.top + 11i32);
            LineTo(dc, box_.left + 12i32, box_.top + 4i32);
            SelectObject(dc, ocp);
            DeleteObject((cp) as *mut c_void);
        }
        let mut text: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
        GetWindowTextW(
            (*dis).hwndItem,
            std::ptr::addr_of_mut!(text) as *mut u16,
            128i32,
        );
        SetBkMode(dc, 1i32);
        SetTextColor(
            dc,
            if (disabled as i32) != 0 {
                g_theme.text_secondary
            } else {
                g_theme.text_primary
            },
        );
        let of: *mut c_void = SelectObject(dc, (g_theme.font_small) as *mut c_void);
        let mut tr: tagRECT = tagRECT {
            left: (box_.right + 6i32),
            top: rc.top,
            right: rc.right,
            bottom: rc.bottom,
        };
        DrawTextW(
            dc,
            std::ptr::addr_of_mut!(text) as *mut u16,
            -1i32,
            std::ptr::addr_of_mut!(tr),
            ((0i32 | 4i32) | 32i32) as u32,
        );
        SelectObject(dc, of);
        return;
    }
    let mut pt: tagPOINT = unsafe { std::mem::zeroed::<tagPOINT>() };
    GetCursorPos(std::ptr::addr_of_mut!(pt));
    ScreenToClient((*dis).hwndItem, std::ptr::addr_of_mut!(pt));
    let hot: bool = (!disabled) && (PtInRect(std::ptr::addr_of_mut!(rc), pt) != 0);
    let fill: u32 = if (pressed as i32) != 0 {
        g_theme.selection_bg
    } else {
        if (hot as i32) != 0 {
            g_theme.hover_bg
        } else {
            g_theme.panel_bg
        }
    };
    let border: u32 = if (((pressed as i32) != 0) || ((hot as i32) != 0)) || ((focused as i32) != 0)
    {
        g_theme.accent
    } else {
        g_theme.border
    };
    let txt: u32 = if (disabled as i32) != 0 {
        g_theme.text_secondary
    } else {
        g_theme.text_primary
    };
    let bg: *mut HBRUSH__ = CreateSolidBrush(g_theme.win_bg);
    FillRect(dc, std::ptr::addr_of_mut!(rc), bg);
    DeleteObject((bg) as *mut c_void);
    let fb: *mut HBRUSH__ = CreateSolidBrush(fill);
    let bp: *mut HPEN__ = CreatePen(0i32, 1i32, border);
    let ob: *mut c_void = SelectObject(dc, (fb) as *mut c_void);
    let op: *mut c_void = SelectObject(dc, (bp) as *mut c_void);
    RoundRect(dc, rc.left, rc.top, rc.right, rc.bottom, 6i32, 6i32);
    SelectObject(dc, op);
    SelectObject(dc, ob);
    DeleteObject((fb) as *mut c_void);
    DeleteObject((bp) as *mut c_void);
    let mut text: [u16; 128] = unsafe { std::mem::zeroed::<[u16; 128]>() };
    GetWindowTextW(
        (*dis).hwndItem,
        std::ptr::addr_of_mut!(text) as *mut u16,
        128i32,
    );
    SetBkMode(dc, 1i32);
    SetTextColor(dc, txt);
    let of: *mut c_void = SelectObject(dc, (g_theme.font_small) as *mut c_void);
    DrawTextW(
        dc,
        std::ptr::addr_of_mut!(text) as *mut u16,
        -1i32,
        std::ptr::addr_of_mut!(rc),
        ((1i32 | 4i32) | 32i32) as u32,
    );
    SelectObject(dc, of);
}

pub unsafe extern "C" fn xtheme_cleanup() {
    destroy_brushes();
    if !(g_theme.font_ui).is_null() {
        DeleteObject((g_theme.font_ui) as *mut c_void);
        g_theme.font_ui = std::ptr::null_mut::<HFONT__>();
    }
    if !(g_theme.font_bold).is_null() {
        DeleteObject((g_theme.font_bold) as *mut c_void);
        g_theme.font_bold = std::ptr::null_mut::<HFONT__>();
    }
    if !(g_theme.font_small).is_null() {
        DeleteObject((g_theme.font_small) as *mut c_void);
        g_theme.font_small = std::ptr::null_mut::<HFONT__>();
    }
}
