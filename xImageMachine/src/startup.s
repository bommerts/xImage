# xImageMachine | Windows x64
# The Unicode Windows entry point and message loop. All branch displacements
# and imported addresses are relative to the end of their instruction.

    .text
    .globl wWinMain
# wWinMain(instance, previous, command_line, show)
    .def wWinMain; .scl 2; .type 32; .endef
    .p2align 2
wWinMain:
    .seh_proc wWinMain
    .byte 0x48,0x83,0xec,0x48                   # sub rsp,72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x89,0x4c,0x24,0x28              # save instance
    .byte 0x4c,0x89,0x44,0x24,0x30              # save command line
    .byte 0x44,0x89,0x4c,0x24,0x38              # save show command
    .byte 0x31,0xc9                            # xor ecx,ecx
    .byte 0xba,0x02,0x00,0x00,0x00              # COINIT_APARTMENTTHREADED
    .byte 0xff,0x15 ; .long __imp_CoInitializeEx-.-4
    .byte 0x85,0xc0                            # test eax,eax
    js .Lexit
    .byte 0xc7,0x44,0x24,0x20,8,0,0,0          # sizeof(INITCOMMONCONTROLSEX)
    .byte 0xc7,0x44,0x24,0x24,0xff,0,0,0       # ICC_WIN95_CLASSES
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx,[rsp+32]
    .byte 0xff,0x15 ; .long __imp_InitCommonControlsEx-.-4
    .byte 0x85,0xc0                            # test eax,eax
    .byte 0xb8,1,0,0,0                         # exit status if controls failed
    je .Lcleanup
    .byte 0x48,0x8b,0x4c,0x24,0x28             # restore instance
    .byte 0x31,0xd2                            # previous instance is null
    .byte 0x4c,0x8b,0x44,0x24,0x30             # restore command line
    .byte 0x44,0x8b,0x4c,0x24,0x38             # restore show command
    .byte 0xe8 ; .long machine_browser-.-4
.Lcleanup:
    .byte 0x89,0x44,0x24,0x3c                  # save result
    .byte 0xff,0x15 ; .long __imp_CoUninitialize-.-4
    .byte 0x8b,0x44,0x24,0x3c                  # restore result
.Lexit:
    .byte 0x48,0x83,0xc4,0x48                   # add rsp,72
    .byte 0xc3                                 # ret
    .seh_endproc

# RBX holds the browser HWND. MSG starts at rsp+32 after Windows' call space.
# Route keyboard shortcuts only for the browser and its child windows.
    .globl machine_dispatch
# machine_dispatch(browser)
    .def machine_dispatch; .scl 2; .type 32; .endef
    .p2align 2
machine_dispatch:
    .seh_proc machine_dispatch
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x50                   # sub rsp,80
    .seh_stackalloc 80
    .seh_endprologue
    .byte 0x48,0x89,0xcb                       # mov rbx,rcx
    .byte 0x48,0x85,0xdb                       # test rbx,rbx
    je .Lerror
.Lnext:
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx,[rsp+32]
    .byte 0x31,0xd2                            # xor edx,edx
    .byte 0x45,0x31,0xc0                       # xor r8d,r8d
    .byte 0x45,0x31,0xc9                       # xor r9d,r9d
    .byte 0xff,0x15 ; .long __imp_GetMessageW-.-4
    .byte 0x85,0xc0                            # test eax,eax
    js .Lerror
    je .Lquit
    .byte 0x81,0x7c,0x24,0x28,0x00,0x01,0,0    # cmp MSG.message,WM_KEYDOWN
    jne .Ldispatch
    .byte 0x48,0x8b,0x54,0x24,0x20             # mov rdx,MSG.hwnd
    .byte 0x48,0x39,0xda                       # cmp rdx,rbx
    je .Lshortcut
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xff,0x15 ; .long __imp_IsChild-.-4
    .byte 0x85,0xc0                            # test eax,eax
    je .Ldispatch
.Lshortcut:
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0x48,0x8b,0x54,0x24,0x30             # mov rdx,MSG.wParam
    .byte 0x4c,0x8b,0x44,0x24,0x38             # mov r8,MSG.lParam
    .byte 0xe8 ; .long handle_global_keydown-.-4
    .byte 0x84,0xc0                            # test al,al
    jne .Lnext
.Ldispatch:
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx,[rsp+32]
    .byte 0xff,0x15 ; .long __imp_TranslateMessage-.-4
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx,[rsp+32]
    .byte 0xff,0x15 ; .long __imp_DispatchMessageW-.-4
    jmp .Lnext
.Lerror:
    .byte 0xb8,1,0,0,0                         # mov eax,1
    jmp .Lreturn
.Lquit:
    .byte 0x8b,0x44,0x24,0x30                  # mov eax,MSG.wParam
.Lreturn:
    .byte 0x48,0x83,0xc4,0x50                   # add rsp,80
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
