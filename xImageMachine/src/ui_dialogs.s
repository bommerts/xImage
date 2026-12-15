# xImageMachine | Windows x64
# Editing, comparison, slideshow, printing and settings dialogs.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "ui_dialogs.s"

# xui_dlg_input_text(owner, title, prompt, buf, cap)
    .def xui_dlg_input_text; .scl 2; .type 32; .endef
    .text
    .globl xui_dlg_input_text
    .p2align 2
xui_dlg_input_text:
    .seh_proc xui_dlg_input_text
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xa8,0x00,0x00,0x00   # sub rsp, 168
    .seh_stackalloc 168
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm6
    .seh_savexmm xmm6, 144
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8b,0xa4,0x24,0x00,0x01,0x00,0x00 # mov r12, qword ptr [rsp + 256]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x4c,0x8d,0x3d ; .long W_xImgInputDlg_c7ddbe1d-.-4 # lea r15, [rip + W_xImgInputDlg_c7ddbe1d]
    .byte 0x48,0x8d,0x15 ; .long input_proc-.-4 # lea rdx, [rip + input_proc]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 124
    .byte 0xc7,0x44,0x24,0x28,0x98,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 408
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0x5c,0x24,0x68             # mov qword ptr [rsp + 104], rbx
    .byte 0x4c,0x89,0x64,0x24,0x70             # mov qword ptr [rsp + 112], r12
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm6
    .byte 0x4c,0x8d,0x44,0x24,0x68             # lea r8, [rsp + 104]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 380
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 14
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov r14, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x65,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 101
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 380
    .byte 0xc7,0x44,0x24,0x28,0x26,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 38
    .byte 0xc7,0x44,0x24,0x20,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 14
    .byte 0x48,0x8d,0x15 ; .long W_EDIT_dadb7f0d-.-4 # lea rdx, [rip + W_EDIT_dadb7f0d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rbx
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0xc7,0x44,0x24,0x28,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 80
    .byte 0xc7,0x44,0x24,0x20,0xe0,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 224
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_OK_3eb56497-.-4 # lea r8, [rip + W_OK_3eb56497]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0xc7,0x44,0x24,0x28,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 80
    .byte 0xc7,0x44,0x24,0x20,0x3a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 314
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x0f,0xb6,0x44,0x24,0x78             # movzx eax, byte ptr [rsp + 120]
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB0_2
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 144]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x00,0x00,0x00   # add rsp, 168
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB0_2:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# register_dlg_class(cls, proc)
    .def register_dlg_class; .scl 3; .type 32; .endef
    .p2align 2
register_dlg_class:
    .seh_proc register_dlg_class
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x90,0x00,0x00,0x00   # sub rsp, 144
    .seh_stackalloc 144
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x68             # movups xmmword ptr [rsp + 104], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x58             # movups xmmword ptr [rsp + 88], xmm0
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x03,0x00,0x00,0x00 # movabs rax, 12884901968
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetSystemMetrics-.-4 # mov r14, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0xb9,0x0c,0x00,0x00,0x00             # mov ecx, 12
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0xb9,0x0b,0x00,0x00,0x00             # mov ecx, 11
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x4c,0x8b,0x3d ; .long __imp_LoadImageW-.-4 # mov r15, qword ptr [rip + __imp_LoadImageW]
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0xb9,0x32,0x00,0x00,0x00             # mov ecx, 50
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0xb9,0x31,0x00,0x00,0x00             # mov ecx, 49
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_LoadCursorW-.-4 # call qword ptr [rip + __imp_LoadCursorW]
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x48,0x89,0x74,0x24,0x78             # mov qword ptr [rsp + 120], rsi
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegisterClassExW-.-4 # call qword ptr [rip + __imp_RegisterClassExW]
    .byte 0x48,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB1_2
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x90,0x00,0x00,0x00   # add rsp, 144
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_2:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# input_proc(hwnd, msg, wp, lp)
    .def input_proc; .scl 3; .type 32; .endef
    .p2align 2
input_proc:
    .seh_proc input_proc
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB2_2
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    jmp .LBB2_9
.LBB2_2:
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    je .LBB2_5
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB2_11
    .byte 0x48,0x8d,0x5c,0x24,0x20             # lea rbx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB2_9
.LBB2_5:
    .byte 0x0f,0xb7,0xc7                       # movzx eax, di
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB2_7
    .byte 0x45,0x8b,0x46,0x08                  # mov r8d, dword ptr [r14 + 8]
    .byte 0x49,0x8b,0x16                       # mov rdx, qword ptr [r14]
    .byte 0x49,0x8b,0x4e,0x18                  # mov rcx, qword ptr [r14 + 24]
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x41,0xc6,0x46,0x10,0x01             # mov byte ptr [r14 + 16], 1
    jmp .LBB2_8
.LBB2_7:
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jne .LBB2_11
.LBB2_8:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    .byte 0x31,0xc0                            # xor eax, eax
.LBB2_9:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB2_13
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB2_11:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB2_13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB2_13:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# create_modal_window(owner, cls, title, style, ex_style, client_w, client_h, min_client_w, min_client_h, clamp_to_work)
    .def create_modal_window; .scl 3; .type 32; .endef
    .p2align 2
create_modal_window:
    .seh_proc create_modal_window
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xb8,0x00,0x00,0x00   # sub rsp, 184
    .seh_stackalloc 184
    .seh_endprologue
    .byte 0x44,0x89,0xcf                       # mov edi, r9d
    .byte 0x4c,0x89,0xc5                       # mov rbp, r8
    .byte 0x48,0x89,0x54,0x24,0x70             # mov qword ptr [rsp + 112], rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x8b,0x9c,0x24,0x20,0x01,0x00,0x00   # mov ebx, dword ptr [rsp + 288]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB3_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xec,0xff,0xff,0xff             # mov edx, -20
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x83,0xe0,0x08                       # and eax, 8
    .byte 0x09,0xd8                            # or eax, ebx
    .byte 0x89,0xc3                            # mov ebx, eax
.LBB3_3:
    .byte 0x44,0x8b,0xac,0x24,0x30,0x01,0x00,0x00 # mov r13d, dword ptr [rsp + 304]
    .byte 0x44,0x8b,0xb4,0x24,0x28,0x01,0x00,0x00 # mov r14d, dword ptr [rsp + 296]
    .byte 0x48,0x8d,0x0d ; .long W_user32_dll_76bd4e7d-.-4 # lea rcx, [rip + W_user32_dll_76bd4e7d]
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB3_7
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_7
    .byte 0x48,0x8d,0x15 ; .long A_GetDpiForWindow_43844dfd-.-4 # lea rdx, [rip + A_GetDpiForWindow_43844dfd]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_GetProcAddress-.-4 # call qword ptr [rip + __imp_GetProcAddress]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_7
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd0                            # call rax
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
    .byte 0x83,0xf8,0x5f                       # cmp eax, 95
    ja .LBB3_10
.LBB3_7:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetDC-.-4    # call qword ptr [rip + __imp_GetDC]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_8
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0xff,0x15 ; .long __imp_GetDeviceCaps-.-4 # call qword ptr [rip + __imp_GetDeviceCaps]
    .byte 0x83,0xf8,0x61                       # cmp eax, 97
    .byte 0x41,0xbf,0x60,0x00,0x00,0x00        # mov r15d, 96
    .byte 0x44,0x0f,0x43,0xf8                  # cmovae r15d, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0x15 ; .long __imp_ReleaseDC-.-4 # call qword ptr [rip + __imp_ReleaseDC]
    jmp .LBB3_10
.LBB3_8:
    .byte 0x41,0xbf,0x60,0x00,0x00,0x00        # mov r15d, 96
.LBB3_10:
    .byte 0x48,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 160], 0
    .byte 0x44,0x89,0xb4,0x24,0xa8,0x00,0x00,0x00 # mov dword ptr [rsp + 168], r14d
    .byte 0x44,0x89,0xac,0x24,0xac,0x00,0x00,0x00 # mov dword ptr [rsp + 172], r13d
    .byte 0x48,0x8d,0x0d ; .long W_user32_dll_76bd4e7d-.-4 # lea rcx, [rip + W_user32_dll_76bd4e7d]
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_13
    .byte 0x48,0x8d,0x15 ; .long A_AdjustWindowRectExForDpi_9f48c454-.-4 # lea rdx, [rip + A_AdjustWindowRectExForDpi_9f48c454]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetProcAddress-.-4 # call qword ptr [rip + __imp_GetProcAddress]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_13
    .byte 0x44,0x89,0x7c,0x24,0x20             # mov dword ptr [rsp + 32], r15d
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xff,0xd0                            # call rax
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB3_14
.LBB3_13:
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xff,0x15 ; .long __imp_AdjustWindowRectEx-.-4 # call qword ptr [rip + __imp_AdjustWindowRectEx]
.LBB3_14:
    .byte 0x8b,0x84,0x24,0xa0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 160]
    .byte 0x44,0x01,0xf0                       # add eax, r14d
    .byte 0x44,0x8b,0xbc,0x24,0xa8,0x00,0x00,0x00 # mov r15d, dword ptr [rsp + 168]
    .byte 0x41,0x29,0xc7                       # sub r15d, eax
    .byte 0x44,0x8b,0xa4,0x24,0xac,0x00,0x00,0x00 # mov r12d, dword ptr [rsp + 172]
    .byte 0x8b,0x84,0x24,0xa4,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 164]
    .byte 0x44,0x01,0xe8                       # add eax, r13d
    .byte 0x41,0x29,0xc4                       # sub r12d, eax
    .byte 0x80,0xbc,0x24,0x48,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 328], 0
    je .LBB3_16
    .byte 0x48,0x89,0x6c,0x24,0x68             # mov qword ptr [rsp + 104], rbp
    .byte 0x89,0xfd                            # mov ebp, edi
    .byte 0x8b,0xbc,0x24,0x38,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 312]
    .byte 0x48,0x8d,0x94,0x24,0x90,0x00,0x00,0x00 # lea rdx, [rsp + 144]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long get_work_area-.-4       # call get_work_area
    .byte 0x8b,0x84,0x24,0x90,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 144]
    .byte 0x44,0x01,0xf8                       # add eax, r15d
    .byte 0x8b,0x8c,0x24,0x98,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 152]
    .byte 0x8b,0x94,0x24,0x9c,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 156]
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x83,0xc0,0xe8                       # add eax, -24
    .byte 0x8b,0x8c,0x24,0x94,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 148]
    .byte 0x44,0x01,0xe1                       # add ecx, r12d
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x41,0x39,0xc6                       # cmp r14d, eax
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x0f,0x4c,0xc6                  # cmovl r8d, r14d
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x83,0xc1,0xe8                       # add ecx, -24
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x45,0x0f,0x4e,0xc6                  # cmovle r8d, r14d
    .byte 0x41,0x39,0xcd                       # cmp r13d, ecx
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x41,0x0f,0x4c,0xc5                  # cmovl eax, r13d
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x4e,0xc5                  # cmovle eax, r13d
    .byte 0x41,0x39,0xf8                       # cmp r8d, edi
    .byte 0x41,0x89,0xfe                       # mov r14d, edi
    .byte 0x45,0x0f,0x4f,0xf0                  # cmovg r14d, r8d
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x89,0xef                            # mov edi, ebp
    .byte 0x48,0x8b,0x6c,0x24,0x68             # mov rbp, qword ptr [rsp + 104]
    .byte 0x45,0x0f,0x44,0xf0                  # cmove r14d, r8d
    .byte 0x8b,0x8c,0x24,0x40,0x01,0x00,0x00   # mov ecx, dword ptr [rsp + 320]
    .byte 0x39,0xc8                            # cmp eax, ecx
    .byte 0x41,0x89,0xcd                       # mov r13d, ecx
    .byte 0x44,0x0f,0x4f,0xe8                  # cmovg r13d, eax
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x44,0x0f,0x44,0xe8                  # cmove r13d, eax
.LBB3_16:
    .byte 0x45,0x01,0xf7                       # add r15d, r14d
    .byte 0x45,0x01,0xec                       # add r12d, r13d
    .byte 0x48,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea rax, [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x8c,0x24,0x8c,0x00,0x00,0x00 # lea r9, [rsp + 140]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x45,0x89,0xe0                       # mov r8d, r12d
    .byte 0xe8 ; .long center_rect-.-4         # call center_rect
    .byte 0x8b,0x84,0x24,0x88,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 136]
    .byte 0x8b,0x8c,0x24,0x8c,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 140]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm0
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x44,0x89,0x64,0x24,0x38             # mov dword ptr [rsp + 56], r12d
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_22
    .byte 0x48,0x8d,0x94,0x24,0x90,0x00,0x00,0x00 # lea rdx, [rsp + 144]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_22
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetWindowRect-.-4 # call qword ptr [rip + __imp_GetWindowRect]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_22
    .byte 0x8b,0x84,0x24,0x9c,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 156]
    .byte 0x44,0x2b,0xb4,0x24,0x98,0x00,0x00,0x00 # sub r14d, dword ptr [rsp + 152]
    jne .LBB3_21
    .byte 0x41,0x39,0xc5                       # cmp r13d, eax
    je .LBB3_22
.LBB3_21:
    .byte 0x41,0x29,0xc5                       # sub r13d, eax
    .byte 0x8b,0x9c,0x24,0x80,0x00,0x00,0x00   # mov ebx, dword ptr [rsp + 128]
    .byte 0x8b,0xac,0x24,0x84,0x00,0x00,0x00   # mov ebp, dword ptr [rsp + 132]
    .byte 0x2b,0x5c,0x24,0x78                  # sub ebx, dword ptr [rsp + 120]
    .byte 0x44,0x01,0xf3                       # add ebx, r14d
    .byte 0x2b,0x6c,0x24,0x7c                  # sub ebp, dword ptr [rsp + 124]
    .byte 0x44,0x01,0xed                       # add ebp, r13d
    .byte 0x48,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea rax, [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x8c,0x24,0x8c,0x00,0x00,0x00 # lea r9, [rsp + 140]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0xe8 ; .long center_rect-.-4         # call center_rect
    .byte 0x44,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 136]
    .byte 0x44,0x8b,0x84,0x24,0x8c,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 140]
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xc7,0x44,0x24,0x30,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 20
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_SetWindowPos-.-4 # call qword ptr [rip + __imp_SetWindowPos]
.LBB3_22:
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB3_24
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x00,0x00,0x00   # add rsp, 184
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_24:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# run_modal(owner, dlg)
    .def run_modal; .scl 3; .type 32; .endef
    .p2align 2
run_modal:
    .seh_proc run_modal
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB4_2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
.LBB4_2:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_8
    .byte 0x48,0x8d,0x5c,0x24,0x20             # lea rbx, [rsp + 32]
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetMessageW-.-4 # mov r14, qword ptr [rip + __imp_GetMessageW]
    .byte 0x4c,0x8b,0x3d ; .long __imp_IsDialogMessageW-.-4 # mov r15, qword ptr [rip + __imp_IsDialogMessageW]
    .byte 0x4c,0x8b,0x25 ; .long __imp_TranslateMessage-.-4 # mov r12, qword ptr [rip + __imp_TranslateMessage]
    .byte 0x4c,0x8b,0x2d ; .long __imp_DispatchMessageW-.-4 # mov r13, qword ptr [rip + __imp_DispatchMessageW]
    .byte 0x48,0x8b,0x2d ; .long __imp_IsWindow-.-4 # mov rbp, qword ptr [rip + __imp_IsWindow]
    jmp .LBB4_4
.LBB4_7:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0xd5                            # call rbp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_8
.LBB4_4:  # inner loop
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_8
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_7
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    jmp .LBB4_7
.LBB4_8:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB4_11
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_11
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
.LBB4_11:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_13
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB4_13:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_msgbox(owner, text, title, flags)
    .def xui_msgbox; .scl 2; .type 32; .endef
    .globl __xmm@00000000000001680000000000000000

    .section .rdata,"dr",discard,__xmm@00000000000001680000000000000000
    .p2align 4, 0x0
__xmm@00000000000001680000000000000000:
    .long 0                               # 0x0
    .long 0                               # 0x0
    .long 360                             # 0x168
    .long 0                               # 0x0
    .text
    .globl xui_msgbox
    .p2align 2
xui_msgbox:
    .seh_proc xui_msgbox
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x00,0x00,0x00   # sub rsp, 200
    .seh_stackalloc 200
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm6
    .seh_savexmm xmm6, 176
    .seh_endprologue
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x4d,0x89,0xc7                       # mov r15, r8
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0x48,0x8d,0x0d ; .long W_xImgMsgBoxDlg_1705acb3-.-4 # lea rcx, [rip + W_xImgMsgBoxDlg_1705acb3]
    .byte 0x48,0x8d,0x15 ; .long msgbox_proc-.-4 # lea rdx, [rip + msgbox_proc]
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0x89,0xdd                            # mov ebp, ebx
    .byte 0x83,0xe5,0x0f                       # and ebp, 15
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetDC-.-4    # call qword ptr [rip + __imp_GetDC]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x48,0x8b,0x35 ; .long __imp_SelectObject-.-4 # mov rsi, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x0f,0x28,0x05 ; .long __xmm@00000000000001680000000000000000-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@00000000000001680000000000000000]
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0x49,0x0f,0x45,0xd6                  # cmovne rdx, r14
    .byte 0xc7,0x44,0x24,0x20,0x10,0x0c,0x00,0x00 # mov dword ptr [rsp + 32], 3088
    .byte 0x4c,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea r9, [rsp + 144]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x49,0x89,0xfd                       # mov r13, rdi
    .byte 0xff,0xd6                            # call rsi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0x15 ; .long __imp_ReleaseDC-.-4 # call qword ptr [rip + __imp_ReleaseDC]
    .byte 0x8b,0x84,0x24,0x9c,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 156]
    .byte 0x2b,0x84,0x24,0x94,0x00,0x00,0x00   # sub eax, dword ptr [rsp + 148]
    .byte 0x83,0xf8,0x29                       # cmp eax, 41
    .byte 0xb9,0x28,0x00,0x00,0x00             # mov ecx, 40
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x81,0xf9,0x68,0x01,0x00,0x00        # cmp ecx, 360
    .byte 0x41,0xbc,0x68,0x01,0x00,0x00        # mov r12d, 360
    .byte 0x44,0x0f,0x4c,0xe1                  # cmovl r12d, ecx
    .byte 0x41,0x8d,0x74,0x24,0x2c             # lea esi, [r12 + 44]
    .byte 0x41,0x8d,0x44,0x24,0x60             # lea eax, [r12 + 96]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4d,0x0f,0x45,0xc7                  # cmovne r8, r15
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x28,0xc6,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 454
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8d,0x15 ; .long W_xImgMsgBoxDlg_1705acb3-.-4 # lea rdx, [rip + W_xImgMsgBoxDlg_1705acb3]
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x68             # movups xmmword ptr [rsp + 104], xmm6
    .byte 0x0f,0x11,0x74,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm6
    .byte 0x48,0xc7,0x84,0x24,0x88,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 136], 0
    .byte 0x4c,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], r14
    .byte 0x89,0x5c,0x24,0x68                  # mov dword ptr [rsp + 104], ebx
    .byte 0x89,0xb4,0x24,0x88,0x00,0x00,0x00   # mov dword ptr [rsp + 136], esi
    .byte 0x48,0xb8,0x46,0x00,0x00,0x00,0x16,0x00,0x00,0x00 # movabs rax, 94489280582
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0xb0,0x01,0x00,0x00 # mov dword ptr [rsp + 128], 432
    .byte 0x41,0x8d,0x44,0x24,0x20             # lea eax, [r12 + 32]
    .byte 0x89,0x84,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], eax
    .byte 0x41,0x83,0xc4,0x37                  # add r12d, 55
    .byte 0x83,0xfd,0x01                       # cmp ebp, 1
    je .LBB5_5
    .byte 0x83,0xfd,0x04                       # cmp ebp, 4
    je .LBB5_4
    .byte 0x83,0xfd,0x03                       # cmp ebp, 3
    jne .LBB5_8
    .byte 0xc7,0x44,0x24,0x74,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 6
    .byte 0x48,0xb8,0x02,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # movabs rax, 8589934594
    .byte 0x48,0x89,0x44,0x24,0x6c             # mov qword ptr [rsp + 108], rax
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x06,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 6
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0xb0,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 176
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Save_0dfc5f36-.-4 # lea r8, [rip + W_Save_0dfc5f36]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x89,0xee                       # mov rsi, r13
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x07,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 7
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 266
    .byte 0x4c,0x8d,0x05 ; .long W_Discard_7438e2d6-.-4 # lea r8, [rip + W_Discard_7438e2d6]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xf5                       # mov r13, rsi
    jmp .LBB5_6
.LBB5_4:
    .byte 0xc7,0x44,0x24,0x74,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 6
    .byte 0x48,0xb8,0x07,0x00,0x00,0x00,0x07,0x00,0x00,0x00 # movabs rax, 30064771079
    .byte 0x48,0x89,0x44,0x24,0x6c             # mov qword ptr [rsp + 108], rax
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x06,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 6
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 266
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Yes_6fd4a1cf-.-4 # lea r8, [rip + W_Yes_6fd4a1cf]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x07,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 7
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x64,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 356
    .byte 0x4c,0x8d,0x05 ; .long W_No_e4d6bedf-.-4 # lea r8, [rip + W_No_e4d6bedf]
    jmp .LBB5_7
.LBB5_5:
    .byte 0xc7,0x44,0x24,0x74,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 1
    .byte 0x48,0xb8,0x02,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # movabs rax, 8589934594
    .byte 0x48,0x89,0x44,0x24,0x6c             # mov qword ptr [rsp + 108], rax
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 266
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_OK_3eb56497-.-4 # lea r8, [rip + W_OK_3eb56497]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB5_6:
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x64,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 356
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
.LBB5_7:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    jmp .LBB5_9
.LBB5_8:
    .byte 0xc7,0x44,0x24,0x74,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 1
    .byte 0x48,0xb8,0x01,0x00,0x00,0x00,0x01,0x00,0x00,0x00 # movabs rax, 4294967297
    .byte 0x48,0x89,0x44,0x24,0x6c             # mov qword ptr [rsp + 108], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x20,0x64,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 356
    .byte 0x48,0x8d,0x15 ; .long W_BUTTON_474b80ab-.-4 # lea rdx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_OK_3eb56497-.-4 # lea r8, [rip + W_OK_3eb56497]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
.LBB5_9:
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x4c,0x8d,0x44,0x24,0x60             # lea r8, [rsp + 96]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x8b,0x44,0x24,0x6c                  # mov eax, dword ptr [rsp + 108]
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB5_11
    .byte 0x0f,0x28,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 176]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB5_11:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# msgbox_proc(hwnd, msg, wp, lp)
    .def msgbox_proc; .scl 3; .type 32; .endef
    .p2align 2
msgbox_proc:
    .seh_proc msgbox_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x18,0x01,0x00,0x00   # sub rsp, 280
    .seh_stackalloc 280
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x10,0x01,0x00,0x00 # mov qword ptr [rsp + 272], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0x4c,0x8d,0x8c,0x24,0xc0,0x00,0x00,0x00 # lea r9, [rsp + 192]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_2
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 192]
    jmp .LBB6_14
.LBB6_2:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB6_14
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_16
    .byte 0x48,0x8d,0x94,0x24,0xc8,0x00,0x00,0x00 # lea rdx, [rsp + 200]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8d,0xb4,0x24,0xb0,0x00,0x00,0x00 # lea r14, [rsp + 176]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x4c,0x8b,0x3d ; .long __imp_FillRect-.-4 # mov r15, qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 160], 0
    .byte 0x8b,0x47,0x28                       # mov eax, dword ptr [rdi + 40]
    .byte 0x89,0x84,0x24,0xa4,0x00,0x00,0x00   # mov dword ptr [rsp + 164], eax
    .byte 0x48,0x8b,0x84,0x24,0xb8,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 184]
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+80-.-4 # mov r8, qword ptr [rip + g_theme+80]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x00,0x00,0x00 # lea rdx, [rsp + 160]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x44,0x8b,0x05 ; .long g_theme+20-.-4 # mov r8d, dword ptr [rip + g_theme+20]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x2d ; .long __imp_SelectObject-.-4 # mov r13, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x44,0x8b,0x47,0x28                  # mov r8d, dword ptr [rdi + 40]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0x44,0x8b,0x47,0x28                  # mov r8d, dword ptr [rdi + 40]
    .byte 0x8b,0x94,0x24,0xb8,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 184]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_LineTo-.-4   # call qword ptr [rip + __imp_LineTo]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x8b,0x47,0x08                       # mov eax, dword ptr [rdi + 8]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x80,0xe1,0xf0                       # and cl, -16
    .byte 0x80,0xf9,0x30                       # cmp cl, 48
    je .LBB6_9
    .byte 0x8b,0x2d ; .long g_theme+32-.-4     # mov ebp, dword ptr [rip + g_theme+32]
    .byte 0x25,0xf0,0x00,0x00,0x00             # and eax, 240
    .byte 0x83,0xf8,0x20                       # cmp eax, 32
    je .LBB6_10
    .byte 0x83,0xf8,0x10                       # cmp eax, 16
    jne .LBB6_7
    .byte 0x48,0x8d,0x05 ; .long W_symbol_bb146fc4-.-4 # lea rax, [rip + W_symbol_bb146fc4]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x8b,0x2d ; .long g_theme+52-.-4     # mov ebp, dword ptr [rip + g_theme+52]
    jmp .LBB6_12
.LBB6_16:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x00,0x01,0x00,0x00        # cmp ebp, 256
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_28
    .byte 0x49,0x83,0xfe,0x20                  # cmp r14, 32
    je .LBB6_20
    .byte 0x49,0x83,0xfe,0x1b                  # cmp r14, 27
    je .LBB6_32
    .byte 0x49,0x83,0xfe,0x0d                  # cmp r14, 13
    jne .LBB6_23
.LBB6_20:
    .byte 0x8b,0x47,0x14                       # mov eax, dword ptr [rdi + 20]
    jmp .LBB6_21
.LBB6_28:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_31
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x8d,0x48,0xfd                       # lea ecx, [rax - 3]
    .byte 0x83,0xf9,0xfe                       # cmp ecx, -2
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x81,0xe2,0xfe,0xff,0x00,0x00        # and edx, 65534
    .byte 0x83,0xfa,0x06                       # cmp edx, 6
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x84,0xca                            # test dl, cl
    jne .LBB6_33
    .byte 0x89,0x47,0x0c                       # mov dword ptr [rdi + 12], eax
    jmp .LBB6_22
.LBB6_10:
    .byte 0x48,0x8d,0x05 ; .long W_symbol_02c82b08-.-4 # lea rax, [rip + W_symbol_02c82b08]
    jmp .LBB6_11
.LBB6_9:
    .byte 0x48,0x8d,0x05 ; .long W_symbol_bb146fc4-.-4 # lea rax, [rip + W_symbol_bb146fc4]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x8b,0x2d ; .long g_theme+48-.-4     # mov ebp, dword ptr [rip + g_theme+48]
    jmp .LBB6_12
.LBB6_31:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0xfd,0x10                       # cmp ebp, 16
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_33
.LBB6_32:
    .byte 0x8b,0x47,0x10                       # mov eax, dword ptr [rdi + 16]
.LBB6_21:
    .byte 0x89,0x47,0x0c                       # mov dword ptr [rdi + 12], eax
.LBB6_22:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB6_13
.LBB6_7:
    .byte 0x48,0x8d,0x05 ; .long W_i_b3dbe6b7-.-4 # lea rax, [rip + W_i_b3dbe6b7]
.LBB6_11:
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
.LBB6_12:
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4d,0x89,0xee                       # mov r14, r13
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0xc7,0x44,0x24,0x20,0x38,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 56
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x14,0x00,0x00,0x00             # mov edx, 20
    .byte 0x41,0xb8,0x16,0x00,0x00,0x00        # mov r8d, 22
    .byte 0x41,0xb9,0x36,0x00,0x00,0x00        # mov r9d, 54
    .byte 0xff,0x15 ; .long __imp_Ellipse-.-4  # call qword ptr [rip + __imp_Ellipse]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x4c,0x89,0xf5                       # mov rbp, r14
    .byte 0x4c,0x8b,0x2d ; .long __imp_DeleteObject-.-4 # mov r13, qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0xff,0xff,0xff,0x00             # mov edx, 16777215
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8d,0x05 ; .long W_Segoe_UI_41019747-.-4 # lea rax, [rip + W_Segoe_UI_41019747]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xc7,0x44,0x24,0x60,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 32
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0xbc,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 700
    .byte 0xb9,0xec,0xff,0xff,0xff             # mov ecx, -20
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFontW-.-4 # call qword ptr [rip + __imp_CreateFontW]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x0f,0x10,0x05 ; .long .L__const.msgbox_proc.grc-.-4 # movups xmm0, xmmword ptr [rip + .L__const.msgbox_proc.grc]
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x4c,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea r9, [rsp + 144]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x54,0x24,0x78             # mov rdx, qword ptr [rsp + 120]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x0f,0x10,0x47,0x18                  # movups xmm0, xmmword ptr [rdi + 24]
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0x48,0x0f,0x45,0xd0                  # cmovne rdx, rax
    .byte 0xc7,0x44,0x24,0x20,0x10,0x08,0x00,0x00 # mov dword ptr [rsp + 32], 2064
    .byte 0x4c,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea r9, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8d,0x94,0x24,0xc8,0x00,0x00,0x00 # lea rdx, [rsp + 200]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
.LBB6_13:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB6_14:
    .byte 0x48,0x8b,0x8c,0x24,0x10,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 272]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB6_35
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x01,0x00,0x00   # add rsp, 280
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB6_23:
    .byte 0x8b,0x47,0x08                       # mov eax, dword ptr [rdi + 8]
    .byte 0x83,0xe0,0x0f                       # and eax, 15
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    jne .LBB6_33
    .byte 0x49,0x83,0xfe,0x4e                  # cmp r14, 78
    je .LBB6_27
    .byte 0x49,0x83,0xfe,0x59                  # cmp r14, 89
    jne .LBB6_33
    .byte 0xc7,0x47,0x0c,0x06,0x00,0x00,0x00   # mov dword ptr [rdi + 12], 6
    jmp .LBB6_22
.LBB6_33:
    .byte 0x48,0x8b,0x84,0x24,0x10,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 272]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB6_35
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x01,0x00,0x00   # add rsp, 280
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB6_27:
    .byte 0xc7,0x47,0x0c,0x07,0x00,0x00,0x00   # mov dword ptr [rdi + 12], 7
    jmp .LBB6_22
.LBB6_35:
    .byte 0x48,0x8b,0x8c,0x24,0x10,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 272]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_confirm_edits(owner, s)
    .def xui_confirm_edits; .scl 2; .type 32; .endef
    .globl xui_confirm_edits
    .p2align 2
xui_confirm_edits:
    .seh_proc xui_confirm_edits
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xe8,0x04,0x00,0x00   # sub rsp, 1256
    .seh_stackalloc 1256
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xe0,0x04,0x00,0x00 # mov qword ptr [rsp + 1248], rax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x80,0xba,0xfc,0x03,0x00,0x00,0x01   # cmp byte ptr [rdx + 1020], 1
    jne .LBB7_11
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8d,0xba,0xf4,0x01,0x00,0x00   # lea rdi, [rdx + 500]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_Save_changes_to_s_before_continu_76c1d135-.-4 # lea r9, [rip + W_Save_changes_to_s_before_continu_76c1d135]
    .byte 0x4c,0x8d,0xb4,0x24,0x38,0x02,0x00,0x00 # lea r14, [rsp + 568]
    .byte 0xba,0x54,0x01,0x00,0x00             # mov edx, 340
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x05 ; .long W_Unsaved_changes_6893d622-.-4 # lea r8, [rip + W_Unsaved_changes_6893d622]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x33,0x00,0x00,0x00        # mov r9d, 51
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    je .LBB7_4
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x83,0xf9,0x07                       # cmp ecx, 7
    je .LBB7_11
    jmp .LBB7_10
.LBB7_4:
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x44,0x8b,0x05 ; .long g_settings+848-.-4 # mov r8d, dword ptr [rip + g_settings+848 (default_jpeg_quality)]
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    jne .LBB7_6
    .byte 0x48,0x8b,0x16                       # mov rdx, qword ptr [rsi]
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long xui_dlg_save_as_compare-.-4 # call xui_dlg_save_as_compare
    .byte 0x84,0xc0                            # test al, al
    je .LBB7_10
.LBB7_6:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    .byte 0x66,0x83,0x7c,0x24,0x30,0x00        # cmp word ptr [rsp + 48], 0
    je .LBB7_8
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    jmp .LBB7_9
.LBB7_10:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB7_11
.LBB7_8:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB7_9:
    .byte 0x88,0x86,0xfd,0x03,0x00,0x00        # mov byte ptr [rsi + 1021], al
    .byte 0xb0,0x01                            # mov al, 1
.LBB7_11:
    .byte 0x48,0x8b,0x8c,0x24,0xe0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1248]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB7_13
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xe8,0x04,0x00,0x00   # add rsp, 1256
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_13:
    .byte 0x48,0x8b,0x8c,0x24,0xe0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1248]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# _snwprintf_s
    .def _snwprintf_s; .scl 2; .type 32; .endef

    .section .text,"xr",discard,_snwprintf_s
    .globl _snwprintf_s
    .p2align 2
_snwprintf_s:
    .seh_proc _snwprintf_s
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x50                  # sub rsp, 80
    .seh_stackalloc 80
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x4c,0x8d,0xbc,0x24,0xa0,0x00,0x00,0x00 # lea r15, [rsp + 160]
    .byte 0x4c,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], r15
    .byte 0xe8 ; .long __local_stdio_printf_options-.-4 # call __local_stdio_printf_options
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x4c,0x89,0x7c,0x24,0x30             # mov qword ptr [rsp + 48], r15
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long __stdio_common_vsnwprintf_s-.-4 # call __stdio_common_vsnwprintf_s
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB8_2
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xf9,0x1f                       # sar ecx, 31
    .byte 0x09,0xc1                            # or ecx, eax
    .byte 0x89,0xc8                            # mov eax, ecx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x50                  # add rsp, 80
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB8_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_save_as_compare(owner, src, src_path, out_saved_path)
    .def xui_dlg_save_as_compare; .scl 2; .type 32; .endef
    .text
    .globl xui_dlg_save_as_compare
    .p2align 2
xui_dlg_save_as_compare:
    .seh_proc xui_dlg_save_as_compare
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xe8,0x00,0x00,0x00   # sub rsp, 232
    .seh_stackalloc 232
    .byte 0x0f,0x29,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm6
    .seh_savexmm xmm6, 208
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x49,0x89,0xd7                       # mov r15, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgSaveAsDlg_2de5545e-.-4 # lea rdi, [rip + W_xImgSaveAsDlg_2de5545e]
    .byte 0x48,0x8d,0x15 ; .long saveas_proc-.-4 # lea rdx, [rip + saveas_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x01             # mov byte ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x40,0x68,0x01,0x00,0x00 # mov dword ptr [rsp + 64], 360
    .byte 0xc7,0x44,0x24,0x38,0x80,0x02,0x00,0x00 # mov dword ptr [rsp + 56], 640
    .byte 0xc7,0x44,0x24,0x30,0x44,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 580
    .byte 0xc7,0x44,0x24,0x28,0xb0,0x03,0x00,0x00 # mov dword ptr [rsp + 40], 944
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Save_As_Quality_File_Size_Compar_fd178a45-.-4 # lea r8, [rip + W_Save_As_Quality_File_Size_Compar_fd178a45]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xb0,0x00,0x00,0x00 # movups xmmword ptr [rsp + 176], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xa0,0x00,0x00,0x00 # movups xmmword ptr [rsp + 160], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x90,0x00,0x00,0x00 # movups xmmword ptr [rsp + 144], xmm6
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0x4c,0x89,0x7c,0x24,0x78             # mov qword ptr [rsp + 120], r15
    .byte 0x4c,0x89,0xb4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r14
    .byte 0x48,0x89,0x9c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rbx
    .byte 0x48,0x8d,0x5c,0x24,0x78             # lea rbx, [rsp + 120]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 52
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x4c,0x8d,0x35 ; .long W_STATIC_65e68c48-.-4 # lea r14, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Format_0504ac45-.-4 # lea r8, [rip + W_Format_0504ac45]
    .byte 0x48,0x8b,0x2d ; .long __imp_CreateWindowExW-.-4 # mov rbp, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0xc7,0x44,0x24,0x28,0x0b,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 11
    .byte 0xc7,0x44,0x24,0x20,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 68
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x3d ; .long A_data_66d982d3-.-4 # lea r15, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xa4,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], r12
    .byte 0x4c,0x8d,0x0d ; .long W_JPG_687e5d38-.-4 # lea r9, [rip + W_JPG_687e5d38]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_PNG_fc46f528-.-4 # lea r9, [rip + W_PNG_fc46f528]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_BMP_079d4ea6-.-4 # lea r9, [rip + W_BMP_079d4ea6]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_TIFF_cdbac6f1-.-4 # lea r9, [rip + W_TIFF_cdbac6f1]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_GIF_77301115-.-4 # lea r9, [rip + W_GIF_77301115]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_TGA_1c5502c0-.-4 # lea r9, [rip + W_TGA_1c5502c0]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x4c,0x8d,0x0d ; .long W_PDF_4ce5fca6-.-4 # lea r9, [rip + W_PDF_4ce5fca6]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 52
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0xa2,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 162
    .byte 0x4c,0x8d,0x05 ; .long W_Quality_740e422b-.-4 # lea r8, [rip + W_Quality_740e422b]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x63,0x25 ; .long g_settings+848-.-4 # movsxd r12, dword ptr [rip + g_settings+848 (default_jpeg_quality)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xca,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 202
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 160
    .byte 0xc7,0x44,0x24,0x28,0x0b,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 11
    .byte 0xc7,0x44,0x24,0x20,0xda,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 218
    .byte 0x48,0x8d,0x15 ; .long W_msctls_trackbar32_5860ba6e-.-4 # lea rdx, [rip + W_msctls_trackbar32_5860ba6e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x10,0x00,0x00,0x50        # mov r9d, 1342177296
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x05,0x00,0x64,0x00        # mov r9d, 6553605
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xbc,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], r15
    .byte 0xb8,0x6e,0xfe,0xff,0xff             # mov eax, -402
    .byte 0x03,0x44,0x24,0x70                  # add eax, dword ptr [rsp + 112]
    .byte 0x3d,0xb5,0x00,0x00,0x00             # cmp eax, 181
    .byte 0xb9,0xb4,0x00,0x00,0x00             # mov ecx, 180
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x4c,0x24,0x30                  # mov dword ptr [rsp + 48], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0x86,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 390
    .byte 0x4c,0x8d,0x05 ; .long W_Calculating_44685244-.-4 # lea r8, [rip + W_Calculating_44685244]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xb4,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], r14
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    .byte 0xb9,0x33,0xff,0xff,0xff             # mov ecx, -205
    .byte 0x03,0x4c,0x24,0x70                  # add ecx, dword ptr [rsp + 112]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x69,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 105
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Save_File_c1fbcd2c-.-4 # lea r8, [rip + W_Save_File_c1fbcd2c]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x44,0x24,0x70                  # mov eax, dword ptr [rsp + 112]
    .byte 0x8b,0x4c,0x24,0x74                  # mov ecx, dword ptr [rsp + 116]
    .byte 0x83,0xc1,0xd8                       # add ecx, -40
    .byte 0x83,0xc0,0xa4                       # add eax, -92
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long saveas_recompute-.-4    # call saveas_recompute
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x0f,0xb6,0x84,0x24,0x90,0x00,0x00,0x00 # movzx eax, byte ptr [rsp + 144]
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB9_2
    .byte 0x0f,0x28,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 208]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xe8,0x00,0x00,0x00   # add rsp, 232
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB9_2:
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_transfer_file(owner, source, target, move)
    .def xui_transfer_file; .scl 2; .type 32; .endef
    .globl xui_transfer_file
    .p2align 2
xui_transfer_file:
    .seh_proc xui_transfer_file
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xb8,0x02,0x00,0x00   # sub rsp, 696
    .seh_stackalloc 696
    .seh_endprologue
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x02,0x00,0x00 # mov qword ptr [rsp + 688], rax
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0x4c,0x89,0xc2                       # mov rdx, r8
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB10_8
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x41,0x89,0xc6                       # mov r14d, eax
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB10_3
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Replace_this_existing_file_s_970c0848-.-4 # lea r9, [rip + W_Replace_this_existing_file_s_970c0848]
    .byte 0x4c,0x8d,0x7c,0x24,0x28             # lea r15, [rsp + 40]
    .byte 0xba,0x44,0x01,0x00,0x00             # mov edx, 324
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x05 ; .long W_File_already_exists_af5c74af-.-4 # lea r8, [rip + W_File_already_exists_af5c74af]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x34,0x00,0x00,0x00        # mov r9d, 52
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB10_8
.LBB10_3:
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB10_6
    .byte 0x41,0x83,0xfe,0xff                  # cmp r14d, -1
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x83,0xc8,0x02                  # or r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_MoveFileExW-.-4 # call qword ptr [rip + __imp_MoveFileExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB10_7
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB10_9
.LBB10_6:
    .byte 0x41,0x83,0xfe,0xff                  # cmp r14d, -1
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_CopyFileW-.-4 # call qword ptr [rip + __imp_CopyFileW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB10_9
.LBB10_7:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_transfer_the_file_Chec_e169e5a0-.-4 # lea rdx, [rip + W_Could_not_transfer_the_file_Chec_e169e5a0]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB10_8:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB10_9:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 688]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB10_11
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x02,0x00,0x00   # add rsp, 696
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB10_11:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 688]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_resize(owner, src)
    .def xui_dlg_resize; .scl 2; .type 32; .endef
    .globl xui_dlg_resize
    .p2align 2
xui_dlg_resize:
    .seh_proc xui_dlg_resize
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x01,0x00,0x00   # sub rsp, 456
    .seh_stackalloc 456
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 432], xmm6
    .seh_savexmm xmm6, 432
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0x4c,0x24,0x68             # mov qword ptr [rsp + 104], rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa8,0x01,0x00,0x00 # mov qword ptr [rsp + 424], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgResizeDlg_94836c91-.-4 # lea rdi, [rip + W_xImgResizeDlg_94836c91]
    .byte 0x48,0x8d,0x15 ; .long resize_proc-.-4 # lea rdx, [rip + resize_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0xe4,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 228
    .byte 0xc7,0x44,0x24,0x28,0x9c,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 412
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Resize_Resample_11_Algorithms_fbbefcc7-.-4 # lea r8, [rip + W_Resize_Resample_11_Algorithms_fbbefcc7]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x98,0x00,0x00,0x00 # movups xmmword ptr [rsp + 152], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x88,0x00,0x00,0x00 # movups xmmword ptr [rsp + 136], xmm6
    .byte 0x0f,0x11,0x74,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x70             # mov qword ptr [rsp + 112], rbx
    .byte 0x48,0x8b,0x35 ; .long __imp_SetWindowLongPtrW-.-4 # mov rsi, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x8d,0x44,0x24,0x70             # lea r8, [rsp + 112]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0xd6                            # call rsi
    .byte 0x8b,0x03                            # mov eax, dword ptr [rbx]
    .byte 0x8b,0x4b,0x04                       # mov ecx, dword ptr [rbx + 4]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Original_Dimensions_d_x_d_px_ffe1d061-.-4 # lea r9, [rip + W_Original_Dimensions_d_x_d_px_ffe1d061]
    .byte 0x4c,0x8d,0xa4,0x24,0x28,0x01,0x00,0x00 # lea r12, [rsp + 296]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x8b,0x03                            # mov eax, dword ptr [rbx]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x35 ; .long W_d_97d93a4e-.-4 # lea r14, [rip + W_d_97d93a4e]
    .byte 0x4c,0x8d,0xbc,0x24,0xe8,0x00,0x00,0x00 # lea r15, [rsp + 232]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x8b,0x43,0x04                       # mov eax, dword ptr [rbx + 4]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x8d,0x9c,0x24,0xa8,0x00,0x00,0x00 # lea rbx, [rsp + 168]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 380
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x35 ; .long W_STATIC_65e68c48-.-4 # lea r14, [rip + W_STATIC_65e68c48]
    .byte 0x48,0x8b,0x2d ; .long __imp_CreateWindowExW-.-4 # mov rbp, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x32,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 50
    .byte 0xc7,0x44,0x24,0x28,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 48
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Width_1599f8ae-.-4 # lea r8, [rip + W_Width_1599f8ae]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x65,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 101
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 45
    .byte 0xc7,0x44,0x24,0x20,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 70
    .byte 0x4c,0x8d,0x25 ; .long W_EDIT_dadb7f0d-.-4 # lea r12, [rip + W_EDIT_dadb7f0d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xbc,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r15
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x32,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 50
    .byte 0xc7,0x44,0x24,0x28,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 48
    .byte 0xc7,0x44,0x24,0x20,0xb9,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 185
    .byte 0x4c,0x8d,0x05 ; .long W_Height_5cfb5494-.-4 # lea r8, [rip + W_Height_5cfb5494]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x66,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 102
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 45
    .byte 0xc7,0x44,0x24,0x20,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 240
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rbx
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x67,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 103
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0xdc,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 220
    .byte 0xc7,0x44,0x24,0x28,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 82
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Preserve_aspect_ratio_a1bf4493-.-4 # lea r8, [rip + W_Preserve_aspect_ratio_a1bf4493]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x89,0xbc,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r15
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x2c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 300
    .byte 0xc7,0x44,0x24,0x28,0x72,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 114
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Resampling_Algorithm_11_options_f1f2914e-.-4 # lea r8, [rip + W_Resampling_Algorithm_11_options_f1f2914e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x68,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 104
    .byte 0xc7,0x44,0x24,0x38,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 240
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 380
    .byte 0xc7,0x44,0x24,0x28,0x8a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 138
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xb4,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], r14
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x03,0x00,0x00,0x00             # mov ecx, 3
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x06,0x00,0x00,0x00             # mov ecx, 6
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x07,0x00,0x00,0x00             # mov ecx, 7
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x09,0x00,0x00,0x00             # mov ecx, 9
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xb9,0x0a,0x00,0x00,0x00             # mov ecx, 10
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x63,0x05 ; .long g_settings+856-.-4 # movsxd r8, dword ptr [rip + g_settings+856 (default_resample)]
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x69,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 105
    .byte 0xc7,0x44,0x24,0x28,0xb6,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 182
    .byte 0xc7,0x44,0x24,0x20,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 200
    .byte 0x4c,0x8d,0x05 ; .long W_Apply_Resize_e38c6835-.-4 # lea r8, [rip + W_Apply_Resize_e38c6835]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0xc7,0x44,0x24,0x28,0xb6,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 182
    .byte 0xc7,0x44,0x24,0x20,0x3c,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 316
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 424]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB11_2
    .byte 0x0f,0x28,0xb4,0x24,0xb0,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 432]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x01,0x00,0x00   # add rsp, 456
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB11_2:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 424]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# resize_proc(hwnd, msg, wp, lp)
    .def resize_proc; .scl 3; .type 32; .endef
    .globl __real@3fe0000000000000

    .section .rdata,"dr",discard,__real@3fe0000000000000
    .p2align 3, 0x0
__real@3fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .text
    .p2align 2
resize_proc:
    .seh_proc resize_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xb8,0x00,0x00,0x00   # sub rsp, 184
    .seh_stackalloc 184
    .seh_endprologue
    .byte 0x4d,0x89,0xce                       # mov r14, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x28             # lea r9, [rsp + 40]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB12_2
    .byte 0x48,0x8b,0x44,0x24,0x28             # mov rax, qword ptr [rsp + 40]
    jmp .LBB12_17
.LBB12_2:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB12_4
    .byte 0x48,0x8d,0x7c,0x24,0x70             # lea rdi, [rsp + 112]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB12_17
.LBB12_4:
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB12_16
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x25,0x00,0x00,0xff,0xff             # and eax, -65536
    .byte 0x3d,0x00,0x00,0x00,0x03             # cmp eax, 50331648
    jne .LBB12_11
    .byte 0x80,0x7f,0x30,0x00                  # cmp byte ptr [rdi + 48], 0
    jne .LBB12_11
    .byte 0x44,0x0f,0xb7,0xe3                  # movzx r12d, bx
    .byte 0x41,0x8d,0x44,0x24,0x9b             # lea eax, [r12 - 101]
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    ja .LBB12_11
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    jne .LBB12_11
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x41,0x83,0xfc,0x65                  # cmp r12d, 101
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x4c,0xc7,0x10             # mov rcx, qword ptr [rdi + 8*rax + 16]
    .byte 0x4c,0x8d,0x7c,0x24,0x70             # lea r15, [rsp + 112]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB12_11
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0x83,0xfc,0x65                  # cmp r12d, 101
    .byte 0x41,0x0f,0x94,0xc5                  # sete r13b
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xc6,0x47,0x30,0x01                  # mov byte ptr [rdi + 48], 1
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf2,0x42,0x0f,0x2a,0x0c,0xa8        # cvtsi2sd xmm1, dword ptr [rax + 4*r13]
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0x04,0x88             # cvtsi2sd xmm0, dword ptr [rax + 4*rcx]
    .byte 0xf2,0x0f,0x5e,0xc8                  # divsd xmm1, xmm0
    .byte 0xf2,0x0f,0x58,0x0d ; .long __real@3fe0000000000000-.-4 # addsd xmm1, qword ptr [rip + 0.5]
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x4c,0x8d,0x0d ; .long W_d_97d93a4e-.-4 # lea r9, [rip + W_d_97d93a4e]
    .byte 0x4c,0x8d,0x7c,0x24,0x70             # lea r15, [rsp + 112]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4a,0x8b,0x4c,0xef,0x10             # mov rcx, qword ptr [rdi + 8*r13 + 16]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0xc6,0x47,0x30,0x00                  # mov byte ptr [rdi + 48], 0
.LBB12_11:
    .byte 0x66,0x83,0xfb,0x02                  # cmp bx, 2
    je .LBB12_15
    .byte 0x0f,0xb7,0xc3                       # movzx eax, bx
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB12_16
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetWindowTextW-.-4 # mov r15, qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x48,0x8d,0x5c,0x24,0x70             # lea rbx, [rsp + 112]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0x4c,0x8d,0x74,0x24,0x30             # lea r14, [rsp + 48]
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB12_15
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
    .byte 0x48,0x89,0x47,0x08                  # mov qword ptr [rdi + 8], rax
.LBB12_15:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB12_17
.LBB12_16:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
.LBB12_17:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB12_19
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x00,0x00,0x00   # add rsp, 184
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB12_19:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_crop(owner, src)
    .def xui_dlg_crop; .scl 2; .type 32; .endef
    .globl xui_dlg_crop
    .p2align 2
xui_dlg_crop:
    .seh_proc xui_dlg_crop
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xe0,0x00,0x00,0x00   # sub rsp, 224
    .seh_stackalloc 224
    .byte 0x0f,0x29,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm6
    .seh_savexmm xmm6, 208
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgCropDlg_5e51802f-.-4 # lea rdi, [rip + W_xImgCropDlg_5e51802f]
    .byte 0x48,0x8d,0x15 ; .long crop_proc-.-4 # lea rdx, [rip + crop_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x01             # mov byte ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x40,0x40,0x01,0x00,0x00 # mov dword ptr [rsp + 64], 320
    .byte 0xc7,0x44,0x24,0x38,0xe0,0x01,0x00,0x00 # mov dword ptr [rsp + 56], 480
    .byte 0xc7,0x44,0x24,0x30,0x6c,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 620
    .byte 0xc7,0x44,0x24,0x28,0x84,0x03,0x00,0x00 # mov dword ptr [rsp + 40], 900
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Crop_Board_Drag_to_select_region_1b916c7d-.-4 # lea r8, [rip + W_Crop_Board_Drag_to_select_region_1b916c7d]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xb0,0x00,0x00,0x00 # movups xmmword ptr [rsp + 176], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xa0,0x00,0x00,0x00 # movups xmmword ptr [rsp + 160], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x90,0x00,0x00,0x00 # movups xmmword ptr [rsp + 144], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x80,0x00,0x00,0x00 # movups xmmword ptr [rsp + 128], xmm6
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0x48,0x89,0x5c,0x24,0x78             # mov qword ptr [rsp + 120], rbx
    .byte 0x4c,0x8d,0x44,0x24,0x78             # lea r8, [rsp + 120]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x83,0xc0,0xdc                       # add eax, -36
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x55,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 85
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Aspect_Ratio_55ff59f2-.-4 # lea r8, [rip + W_Aspect_Ratio_55ff59f2]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov r14, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x83,0xc0,0xda                       # add eax, -38
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0xaa,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 170
    .byte 0xc7,0x44,0x24,0x20,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 100
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Freeform_4a58a11a-.-4 # lea r9, [rip + W_Freeform_4a58a11a]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_1_1_Square_15ea7b5a-.-4 # lea r9, [rip + W_1_1_Square_15ea7b5a]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_4_3_50dc16b7-.-4 # lea r9, [rip + W_4_3_50dc16b7]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_3_2_Photo_0593a4bc-.-4 # lea r9, [rip + W_3_2_Photo_0593a4bc]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_16_9_Wide_e2c50c2a-.-4 # lea r9, [rip + W_16_9_Wide_e2c50c2a]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_5_4_6dbab4b3-.-4 # lea r9, [rip + W_5_4_6dbab4b3]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_Paper_A4_43ef02d7-.-4 # lea r9, [rip + W_Paper_A4_43ef02d7]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_Paper_Letter_42e5c36b-.-4 # lea r9, [rip + W_Paper_Letter_42e5c36b]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    .byte 0xb9,0x33,0xff,0xff,0xff             # mov ecx, -205
    .byte 0x03,0x4c,0x24,0x70                  # add ecx, dword ptr [rsp + 112]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Apply_Crop_31735cd7-.-4 # lea r8, [rip + W_Apply_Crop_31735cd7]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x8b,0x44,0x24,0x70                  # mov eax, dword ptr [rsp + 112]
    .byte 0x8b,0x4c,0x24,0x74                  # mov ecx, dword ptr [rsp + 116]
    .byte 0x83,0xc1,0xd8                       # add ecx, -40
    .byte 0x83,0xc0,0xa1                       # add eax, -95
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB13_2
    .byte 0x0f,0x28,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 208]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xe0,0x00,0x00,0x00   # add rsp, 224
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB13_2:
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 200]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# crop_proc(hwnd, msg, wp, lp)
    .def crop_proc; .scl 3; .type 32; .endef
    .globl __xmm@0000000000000000ffffffccfffffff6

    .section .rdata,"dr",discard,__xmm@0000000000000000ffffffccfffffff6
    .p2align 4, 0x0
__xmm@0000000000000000ffffffccfffffff6:
    .long 4294967286                      # 0xfffffff6
    .long 4294967244                      # 0xffffffcc
    .zero 4
    .zero 4
    .text
    .p2align 2
crop_proc:
    .seh_proc crop_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x00,0x00,0x00   # sub rsp, 200
    .seh_stackalloc 200
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB14_2
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    jmp .LBB14_19
.LBB14_2:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB14_19
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB14_8
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x6c,0x24,0x60             # lea r13, [rsp + 96]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x8b,0x54,0x24,0x68                  # mov edx, dword ptr [rsp + 104]
    .byte 0x44,0x8b,0x44,0x24,0x6c             # mov r8d, dword ptr [rsp + 108]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x4c,0x8b,0x25 ; .long __imp_FillRect-.-4 # mov r12, qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0xb8,0x0a,0x00,0x00,0x00,0x0a,0x00,0x00,0x00 # movabs rax, 42949672970
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x68        # movq xmm0, qword ptr [rsp + 104]
    .byte 0x66,0x0f,0xfe,0x05 ; .long __xmm@0000000000000000ffffffccfffffff6-.-4 # paddd xmm0, xmmword ptr [rip + __xmm@0000000000000000ffffffccfffffff6]
    .byte 0x66,0x0f,0xd6,0x44,0x24,0x58        # movq qword ptr [rsp + 88], xmm0
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8d,0x54,0x24,0x50             # lea rdx, [rsp + 80]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x58        # movq xmm0, qword ptr [rsp + 88]
    .byte 0xf3,0x0f,0xe6,0x0a                  # cvtdq2pd xmm1, qword ptr [rdx]
    .byte 0xf3,0x0f,0x7e,0x54,0x24,0x50        # movq xmm2, qword ptr [rsp + 80]
    .byte 0x66,0x0f,0xfa,0xc2                  # psubd xmm0, xmm2
    .byte 0xf3,0x0f,0xe6,0xd8                  # cvtdq2pd xmm3, xmm0
    .byte 0x66,0x0f,0x5e,0xd9                  # divpd xmm3, xmm1
    .byte 0x66,0x0f,0x28,0xe3                  # movapd xmm4, xmm3
    .byte 0x66,0x0f,0x15,0xe3                  # unpckhpd xmm4, xmm3
    .byte 0xf2,0x0f,0x5d,0xe3                  # minsd xmm4, xmm3
    .byte 0x66,0x0f,0x14,0xe4                  # unpcklpd xmm4, xmm4
    .byte 0x66,0x0f,0x59,0xe1                  # mulpd xmm4, xmm1
    .byte 0x66,0x0f,0xe6,0xcc                  # cvttpd2dq xmm1, xmm4
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0xd8                  # movdqa xmm3, xmm0
    .byte 0x66,0x0f,0x72,0xd3,0x1f             # psrld xmm3, 31
    .byte 0x66,0x0f,0xfe,0xd8                  # paddd xmm3, xmm0
    .byte 0x66,0x0f,0x72,0xe3,0x01             # psrad xmm3, 1
    .byte 0x66,0x0f,0xfe,0xda                  # paddd xmm3, xmm2
    .byte 0x66,0x0f,0x6f,0xc3                  # movdqa xmm0, xmm3
    .byte 0x66,0x41,0x0f,0x7e,0xd8             # movd r8d, xmm3
    .byte 0x66,0x0f,0x70,0xd3,0x55             # pshufd xmm2, xmm3, 85
    .byte 0x66,0x0f,0xfe,0xd9                  # paddd xmm3, xmm1
    .byte 0x66,0x0f,0x6c,0xc3                  # punpcklqdq xmm0, xmm3
    .byte 0xf3,0x0f,0x7f,0x47,0x40             # movdqu xmmword ptr [rdi + 64], xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xd1             # movd r9d, xmm2
    .byte 0x66,0x0f,0x70,0xc1,0x55             # pshufd xmm0, xmm1, 85
    .byte 0x66,0x0f,0x7e,0x44,0x24,0x28        # movd dword ptr [rsp + 40], xmm0
    .byte 0x66,0x0f,0x7e,0x4c,0x24,0x20        # movd dword ptr [rsp + 32], xmm1
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x8b,0x47,0x2c                       # mov eax, dword ptr [rdi + 44]
    .byte 0x2b,0x47,0x24                       # sub eax, dword ptr [rdi + 36]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x0f,0x48,0xc8                       # cmovs ecx, eax
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    jl .LBB14_7
    .byte 0x8b,0x47,0x30                       # mov eax, dword ptr [rdi + 48]
    .byte 0x2b,0x47,0x28                       # sub eax, dword ptr [rdi + 40]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x0f,0x48,0xc8                       # cmovs ecx, eax
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    jl .LBB14_7
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0x38,0xbd,0xf8,0x00        # mov r8d, 16301368
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x8b,0x25 ; .long __imp_SelectObject-.-4 # mov r12, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xec                       # mov r12, rbp
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x8b,0x47,0x30                       # mov eax, dword ptr [rdi + 48]
    .byte 0x44,0x8b,0x4f,0x2c                  # mov r9d, dword ptr [rdi + 44]
    .byte 0x8b,0x57,0x24                       # mov edx, dword ptr [rdi + 36]
    .byte 0x44,0x8b,0x47,0x28                  # mov r8d, dword ptr [rdi + 40]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_Rectangle-.-4 # call qword ptr [rip + __imp_Rectangle]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x4c,0x89,0xe5                       # mov rbp, r12
    .byte 0x48,0x8b,0x3d ; .long __imp_SelectObject-.-4 # mov rdi, qword ptr [rip + __imp_SelectObject]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x54,0x24,0x48             # mov rdx, qword ptr [rsp + 72]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB14_7:
    .byte 0x44,0x8b,0x4c,0x24,0x68             # mov r9d, dword ptr [rsp + 104]
    .byte 0x8b,0x44,0x24,0x6c                  # mov eax, dword ptr [rsp + 108]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB14_18
.LBB14_8:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x01,0x02,0x00,0x00        # cmp ebp, 513
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB14_10
    .byte 0xc6,0x47,0x20,0x01                  # mov byte ptr [rdi + 32], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetCapture-.-4 # call qword ptr [rip + __imp_SetCapture]
    .byte 0x66,0x0f,0x6e,0xc3                  # movd xmm0, ebx
    .byte 0x66,0x0f,0x70,0xc0,0x00             # pshufd xmm0, xmm0, 0
    .byte 0x66,0x0f,0x61,0xc0                  # punpcklwd xmm0, xmm0
    .byte 0x66,0x0f,0x72,0xe0,0x10             # psrad xmm0, 16
    .byte 0xf3,0x0f,0x7f,0x47,0x24             # movdqu xmmword ptr [rdi + 36], xmm0
.LBB14_18:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB14_19:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB14_35
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB14_10:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x00,0x02,0x00,0x00        # cmp ebp, 512
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB14_15
    .byte 0x80,0x7f,0x20,0x01                  # cmp byte ptr [rdi + 32], 1
    jne .LBB14_33
    .byte 0x0f,0xbf,0xc3                       # movsx eax, bx
    .byte 0xc1,0xfb,0x10                       # sar ebx, 16
    .byte 0xf2,0x0f,0x10,0x47,0x38             # movsd xmm0, qword ptr [rdi + 56]
    .byte 0x66,0x0f,0x57,0xc9                  # xorpd xmm1, xmm1
    .byte 0x66,0x0f,0x2e,0xc1                  # ucomisd xmm0, xmm1
    jbe .LBB14_14
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x2b,0x4f,0x24                       # sub ecx, dword ptr [rdi + 36]
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0xf7,0xda                            # neg edx
    .byte 0x0f,0x48,0xd1                       # cmovs edx, ecx
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xca                  # cvtsi2sd xmm1, edx
    .byte 0xf2,0x0f,0x5e,0xc8                  # divsd xmm1, xmm0
    .byte 0xf2,0x0f,0x2c,0xc9                  # cvttsd2si ecx, xmm1
    .byte 0x8b,0x57,0x28                       # mov edx, dword ptr [rdi + 40]
    .byte 0x41,0x89,0xc8                       # mov r8d, ecx
    .byte 0x41,0xf7,0xd8                       # neg r8d
    .byte 0x39,0xda                            # cmp edx, ebx
    .byte 0x44,0x0f,0x4e,0xc1                  # cmovle r8d, ecx
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
.LBB14_14:
    .byte 0x89,0x47,0x2c                       # mov dword ptr [rdi + 44], eax
    .byte 0x89,0x5f,0x30                       # mov dword ptr [rdi + 48], ebx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB14_18
.LBB14_15:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x02,0x02,0x00,0x00        # cmp ebp, 514
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB14_21
    .byte 0x80,0x7f,0x20,0x01                  # cmp byte ptr [rdi + 32], 1
    jne .LBB14_33
    .byte 0xc6,0x47,0x20,0x00                  # mov byte ptr [rdi + 32], 0
    .byte 0xff,0x15 ; .long __imp_ReleaseCapture-.-4 # call qword ptr [rip + __imp_ReleaseCapture]
    jmp .LBB14_18
.LBB14_21:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB14_33
    .byte 0x41,0x81,0xfe,0xc9,0x00,0x01,0x00   # cmp r14d, 65737
    jne .LBB14_26
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0xa9,0xf8,0xff,0xff,0xff             # test eax, -8
    jne .LBB14_25
    .byte 0x83,0xe0,0x07                       # and eax, 7
    .byte 0x48,0x8d,0x0d ; .long crop_proc.ratios-.-4 # lea rcx, [rip + crop_proc.ratios]
    .byte 0xf2,0x0f,0x10,0x04,0xc1             # movsd xmm0, qword ptr [rcx + 8*rax]
.LBB14_25:
    .byte 0xf2,0x0f,0x11,0x47,0x38             # movsd qword ptr [rdi + 56], xmm0
    jmp .LBB14_33
.LBB14_26:
    .byte 0x66,0x41,0x83,0xfe,0x02             # cmp r14w, 2
    je .LBB14_32
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB14_33
    .byte 0xf3,0x0f,0x7e,0x4f,0x48             # movq xmm1, qword ptr [rdi + 72]
    .byte 0xf3,0x0f,0x7e,0x47,0x40             # movq xmm0, qword ptr [rdi + 64]
    .byte 0x66,0x0f,0xfa,0xc8                  # psubd xmm1, xmm0
    .byte 0x66,0x0f,0x70,0xd1,0x50             # pshufd xmm2, xmm1, 80
    .byte 0x66,0x0f,0xef,0xdb                  # pxor xmm3, xmm3
    .byte 0x66,0x0f,0x66,0xd3                  # pcmpgtd xmm2, xmm3
    .byte 0x66,0x0f,0x50,0xc2                  # movmskpd eax, xmm2
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    jne .LBB14_32
    .byte 0x8b,0x4f,0x24                       # mov ecx, dword ptr [rdi + 36]
    .byte 0x8b,0x47,0x2c                       # mov eax, dword ptr [rdi + 44]
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x29,0xca                            # sub edx, ecx
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0xf7,0xd8                       # neg r8d
    .byte 0x44,0x0f,0x48,0xc2                  # cmovs r8d, edx
    .byte 0x41,0x83,0xf8,0x05                  # cmp r8d, 5
    jl .LBB14_32
    .byte 0x44,0x8b,0x47,0x28                  # mov r8d, dword ptr [rdi + 40]
    .byte 0x8b,0x57,0x30                       # mov edx, dword ptr [rdi + 48]
    .byte 0x41,0x89,0xd1                       # mov r9d, edx
    .byte 0x45,0x29,0xc1                       # sub r9d, r8d
    .byte 0x45,0x89,0xca                       # mov r10d, r9d
    .byte 0x41,0xf7,0xda                       # neg r10d
    .byte 0x45,0x0f,0x48,0xd1                  # cmovs r10d, r9d
    .byte 0x41,0x83,0xfa,0x05                  # cmp r10d, 5
    jl .LBB14_32
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x44,0x0f,0x4c,0xc9                  # cmovl r9d, ecx
    .byte 0x0f,0x4f,0xc1                       # cmovg eax, ecx
    .byte 0x41,0x39,0xd0                       # cmp r8d, edx
    .byte 0x41,0x89,0xd2                       # mov r10d, edx
    .byte 0x45,0x0f,0x4c,0xd0                  # cmovl r10d, r8d
    .byte 0x41,0x0f,0x4f,0xd0                  # cmovg edx, r8d
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x66,0x41,0x0f,0x7e,0xc8             # movd r8d, xmm1
    .byte 0x0f,0x57,0xd2                       # xorps xmm2, xmm2
    .byte 0xf2,0x41,0x0f,0x2a,0xd0             # cvtsi2sd xmm2, r8d
    .byte 0x66,0x0f,0x70,0xc9,0x55             # pshufd xmm1, xmm1, 85
    .byte 0x66,0x41,0x0f,0x7e,0xc8             # movd r8d, xmm1
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x41,0x0f,0x2a,0xc8             # cvtsi2sd xmm1, r8d
    .byte 0x66,0x41,0x0f,0x6e,0xda             # movd xmm3, r10d
    .byte 0x66,0x41,0x0f,0x6e,0xe1             # movd xmm4, r9d
    .byte 0x66,0x0f,0x62,0xe3                  # punpckldq xmm4, xmm3
    .byte 0x66,0x0f,0x6e,0xd8                  # movd xmm3, eax
    .byte 0x66,0x0f,0x6e,0xea                  # movd xmm5, edx
    .byte 0x66,0x0f,0x6c,0xeb                  # punpcklqdq xmm5, xmm3
    .byte 0xf3,0x0f,0xe6,0x19                  # cvtdq2pd xmm3, qword ptr [rcx]
    .byte 0x66,0x0f,0x6c,0xc4                  # punpcklqdq xmm0, xmm4
    .byte 0x0f,0xc6,0xe5,0x24                  # shufps xmm4, xmm5, 36
    .byte 0x66,0x0f,0xfa,0xe0                  # psubd xmm4, xmm0
    .byte 0x66,0x0f,0x70,0xc4,0xee             # pshufd xmm0, xmm4, 238
    .byte 0xf3,0x0f,0xe6,0xc0                  # cvtdq2pd xmm0, xmm0
    .byte 0xf3,0x0f,0xe6,0xe4                  # cvtdq2pd xmm4, xmm4
    .byte 0x66,0x0f,0x14,0xd1                  # unpcklpd xmm2, xmm1
    .byte 0x66,0x0f,0x59,0xe3                  # mulpd xmm4, xmm3
    .byte 0x66,0x0f,0x59,0xc3                  # mulpd xmm0, xmm3
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x5e,0xe2                  # divpd xmm4, xmm2
    .byte 0xf2,0x0f,0x2c,0xd4                  # cvttsd2si edx, xmm4
    .byte 0x66,0x0f,0x15,0xe4                  # unpckhpd xmm4, xmm4
    .byte 0xf2,0x44,0x0f,0x2c,0xc4             # cvttsd2si r8d, xmm4
    .byte 0xf2,0x44,0x0f,0x2c,0xc8             # cvttsd2si r9d, xmm0
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xe8 ; .long xedit_crop-.-4          # call xedit_crop
    .byte 0x48,0x89,0x47,0x08                  # mov qword ptr [rdi + 8], rax
.LBB14_32:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB14_33:
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB14_35
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB14_35:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_draw(owner, src)
    .def xui_dlg_draw; .scl 2; .type 32; .endef
    .globl xui_dlg_draw
    .p2align 2
xui_dlg_draw:
    .seh_proc xui_dlg_draw
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0xb8,0x18,0x32,0x01,0x00             # mov eax, 78360
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 78360
    .byte 0x0f,0x29,0xb4,0x24,0x00,0x32,0x01,0x00 # movaps xmmword ptr [rsp + 78336], xmm6
    .seh_savexmm xmm6, 78336
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf8,0x31,0x01,0x00 # mov qword ptr [rsp + 78328], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgDrawDlg_9e23730a-.-4 # lea rdi, [rip + W_xImgDrawDlg_9e23730a]
    .byte 0x48,0x8d,0x15 ; .long draw_proc-.-4 # lea rdx, [rip + draw_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x01             # mov byte ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x40,0x68,0x01,0x00,0x00 # mov dword ptr [rsp + 64], 360
    .byte 0xc7,0x44,0x24,0x38,0xc6,0x02,0x00,0x00 # mov dword ptr [rsp + 56], 710
    .byte 0xc7,0x44,0x24,0x30,0x80,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 640
    .byte 0xc7,0x44,0x24,0x28,0xc0,0x03,0x00,0x00 # mov dword ptr [rsp + 40], 960
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Draw_Board_Annotate_Image_65f12fd1-.-4 # lea r8, [rip + W_Draw_Board_Annotate_Image_65f12fd1]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x4c,0x24,0x78             # lea rcx, [rsp + 120]
    .byte 0x41,0xb8,0x80,0x31,0x01,0x00        # mov r8d, 78208
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x5c,0x24,0x70             # mov qword ptr [rsp + 112], rbx
    .byte 0x48,0x8b,0x2d ; .long __imp_SetWindowLongPtrW-.-4 # mov rbp, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x8d,0x44,0x24,0x70             # lea r8, [rsp + 112]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8d,0x54,0x24,0x60             # lea rdx, [rsp + 96]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 120
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 10
    .byte 0x48,0x8d,0x1d ; .long W_COMBOBOX_64185edf-.-4 # lea rbx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x35 ; .long A_data_66d982d3-.-4 # lea r14, [rip + A_data_66d982d3]
    .byte 0x4c,0x8b,0x2d ; .long __imp_CreateWindowExW-.-4 # mov r13, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SendMessageW-.-4 # mov r12, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xbc,0x24,0xc8,0x31,0x01,0x00 # mov qword ptr [rsp + 78280], r15
    .byte 0x4c,0x8d,0x0d ; .long W_Arrow_c1f0d1fb-.-4 # lea r9, [rip + W_Arrow_c1f0d1fb]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Line_ef7bf0dd-.-4 # lea r9, [rip + W_Line_ef7bf0dd]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Rectangle_548c6aa5-.-4 # lea r9, [rip + W_Rectangle_548c6aa5]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Oval_facbb771-.-4 # lea r9, [rip + W_Oval_facbb771]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Highlight_347eaa4e-.-4 # lea r9, [rip + W_Highlight_347eaa4e]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Text_08894c78-.-4 # lea r9, [rip + W_Text_08894c78]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Callout_a982e9e8-.-4 # lea r9, [rip + W_Callout_a982e9e8]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0x4c,0x8d,0x0d ; .long W_Freehand_da98b48a-.-4 # lea r9, [rip + W_Freehand_da98b48a]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xc8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78280]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xca,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 202
    .byte 0xc7,0x44,0x24,0x38,0xb4,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 180
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x8a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 138
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0xd0,0x31,0x01,0x00 # mov qword ptr [rsp + 78288], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Red_d8260df0-.-4 # lea r9, [rip + W_Red_d8260df0]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0x4c,0x8d,0x0d ; .long W_Yellow_303c768a-.-4 # lea r9, [rip + W_Yellow_303c768a]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0x4c,0x8d,0x0d ; .long W_Blue_1638e72d-.-4 # lea r9, [rip + W_Blue_1638e72d]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0x4c,0x8d,0x0d ; .long W_Green_e27dc77f-.-4 # lea r9, [rip + W_Green_e27dc77f]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0x4c,0x8d,0x0d ; .long W_White_b8f82156-.-4 # lea r9, [rip + W_White_b8f82156]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0x4c,0x8d,0x0d ; .long W_Black_0ae9828e-.-4 # lea r9, [rip + W_Black_0ae9828e]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78288]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 36
    .byte 0xc7,0x44,0x24,0x28,0x0b,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 11
    .byte 0xc7,0x44,0x24,0x20,0xf4,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 244
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Text_e24e5236-.-4 # lea r8, [rip + W_Text_e24e5236]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcb,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 203
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xaa,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 170
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x1a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 282
    .byte 0x48,0x8d,0x15 ; .long W_EDIT_dadb7f0d-.-4 # lea rdx, [rip + W_EDIT_dadb7f0d]
    .byte 0x4c,0x8d,0x05 ; .long W_Annotation_844dd25d-.-4 # lea r8, [rip + W_Annotation_844dd25d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0xd8,0x31,0x01,0x00 # mov qword ptr [rsp + 78296], rbx
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcc,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 204
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x09,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 9
    .byte 0xc7,0x44,0x24,0x20,0xd0,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 464
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Shadow_94700308-.-4 # lea r8, [rip + W_Shadow_94700308]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xb4,0x24,0xe0,0x31,0x01,0x00 # mov qword ptr [rsp + 78304], r14
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2d,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 301
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0x2a,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 554
    .byte 0x4c,0x8d,0x05 ; .long W_Undo_73cbd84e-.-4 # lea r8, [rip + W_Undo_73cbd84e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2e,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 302
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0x72,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 626
    .byte 0x4c,0x8d,0x05 ; .long W_Clear_4e77fa9e-.-4 # lea r8, [rip + W_Clear_4e77fa9e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x44,0x24,0x6c                  # mov eax, dword ptr [rsp + 108]
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    .byte 0xb9,0x1a,0xff,0xff,0xff             # mov ecx, -230
    .byte 0x03,0x4c,0x24,0x68                  # add ecx, dword ptr [rsp + 104]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x82,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 130
    .byte 0x4c,0x8d,0x05 ; .long W_Apply_Annotations_a2d7afc9-.-4 # lea r8, [rip + W_Apply_Annotations_a2d7afc9]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x44,0x24,0x68                  # mov eax, dword ptr [rsp + 104]
    .byte 0x8b,0x4c,0x24,0x6c                  # mov ecx, dword ptr [rsp + 108]
    .byte 0x83,0xc1,0xd8                       # add ecx, -40
    .byte 0x83,0xc0,0xa4                       # add eax, -92
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x83,0xbc,0x24,0x88,0x30,0x01,0x00,0x00 # cmp dword ptr [rsp + 77960], 0
    jle .LBB15_3
    .byte 0x48,0x8d,0xb4,0x24,0xa8,0x01,0x00,0x00 # lea rsi, [rsp + 424]
    .byte 0x31,0xff                            # xor edi, edi
.LBB15_2:  # inner loop
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x63,0x84,0x24,0x88,0x30,0x01,0x00 # movsxd rax, dword ptr [rsp + 77960]
    .byte 0x48,0x81,0xc6,0x30,0x01,0x00,0x00   # add rsi, 304
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jl .LBB15_2
.LBB15_3:
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78328]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB15_5
    .byte 0x0f,0x28,0xb4,0x24,0x00,0x32,0x01,0x00 # movaps xmm6, xmmword ptr [rsp + 78336]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x32,0x01,0x00   # add rsp, 78360
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB15_5:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78328]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# draw_proc(hwnd, msg, wp, lp)
    .def draw_proc; .scl 3; .type 32; .endef
    .globl __xmm@43300000000000004330000000000000

    .section .rdata,"dr",discard,__xmm@43300000000000004330000000000000
    .p2align 4, 0x0
__xmm@43300000000000004330000000000000:
    .quad 0x4330000000000000              # double 4503599627370496
    .quad 0x4330000000000000              # double 4503599627370496
    .globl __xmm@0000000000000000ffffffcefffffff6

    .section .rdata,"dr",discard,__xmm@0000000000000000ffffffcefffffff6
    .p2align 4, 0x0
__xmm@0000000000000000ffffffcefffffff6:
    .long 4294967286                      # 0xfffffff6
    .long 4294967246                      # 0xffffffce
    .zero 4
    .zero 4
    .text
    .p2align 2
draw_proc:
    .seh_proc draw_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x00,0x00,0x00   # sub rsp, 200
    .seh_stackalloc 200
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB16_2
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    jmp .LBB16_47
.LBB16_2:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB16_47
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_7
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x6c,0x24,0x60             # lea r13, [rsp + 96]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x8b,0x54,0x24,0x68                  # mov edx, dword ptr [rsp + 104]
    .byte 0x44,0x8b,0x44,0x24,0x6c             # mov r8d, dword ptr [rsp + 108]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x8b,0x2d ; .long __imp_FillRect-.-4 # mov rbp, qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0xb8,0x0a,0x00,0x00,0x00,0x2c,0x00,0x00,0x00 # movabs rax, 188978561034
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x68        # movq xmm0, qword ptr [rsp + 104]
    .byte 0x66,0x0f,0xfe,0x05 ; .long __xmm@0000000000000000ffffffcefffffff6-.-4 # paddd xmm0, xmmword ptr [rip + __xmm@0000000000000000ffffffcefffffff6]
    .byte 0x66,0x0f,0xd6,0x44,0x24,0x58        # movq qword ptr [rsp + 88], xmm0
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8d,0x54,0x24,0x50             # lea rdx, [rsp + 80]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x8b,0x57,0x08                  # mov rdx, qword ptr [rdi + 8]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    jne .LBB16_6
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
.LBB16_6:
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x58        # movq xmm0, qword ptr [rsp + 88]
    .byte 0xf3,0x0f,0xe6,0x0a                  # cvtdq2pd xmm1, qword ptr [rdx]
    .byte 0xf3,0x0f,0x7e,0x54,0x24,0x50        # movq xmm2, qword ptr [rsp + 80]
    .byte 0x66,0x0f,0xfa,0xc2                  # psubd xmm0, xmm2
    .byte 0xf3,0x0f,0xe6,0xd8                  # cvtdq2pd xmm3, xmm0
    .byte 0x66,0x0f,0x5e,0xd9                  # divpd xmm3, xmm1
    .byte 0x66,0x0f,0x28,0xe3                  # movapd xmm4, xmm3
    .byte 0x66,0x0f,0x15,0xe3                  # unpckhpd xmm4, xmm3
    .byte 0xf2,0x0f,0x5d,0xe3                  # minsd xmm4, xmm3
    .byte 0x66,0x0f,0x14,0xe4                  # unpcklpd xmm4, xmm4
    .byte 0x66,0x0f,0x59,0xe1                  # mulpd xmm4, xmm1
    .byte 0x66,0x0f,0xe6,0xcc                  # cvttpd2dq xmm1, xmm4
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0xd8                  # movdqa xmm3, xmm0
    .byte 0x66,0x0f,0x72,0xd3,0x1f             # psrld xmm3, 31
    .byte 0x66,0x0f,0xfe,0xd8                  # paddd xmm3, xmm0
    .byte 0x66,0x0f,0x72,0xe3,0x01             # psrad xmm3, 1
    .byte 0x66,0x0f,0xfe,0xda                  # paddd xmm3, xmm2
    .byte 0x66,0x0f,0x6f,0xc3                  # movdqa xmm0, xmm3
    .byte 0x66,0x41,0x0f,0x7e,0xd8             # movd r8d, xmm3
    .byte 0x66,0x0f,0x70,0xd3,0x55             # pshufd xmm2, xmm3, 85
    .byte 0x66,0x0f,0xfe,0xd9                  # paddd xmm3, xmm1
    .byte 0x66,0x0f,0x6c,0xc3                  # punpcklqdq xmm0, xmm3
    .byte 0xf3,0x0f,0x7f,0x87,0x78,0x31,0x01,0x00 # movdqu xmmword ptr [rdi + 78200], xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xd1             # movd r9d, xmm2
    .byte 0x66,0x0f,0x70,0xc1,0x55             # pshufd xmm0, xmm1, 85
    .byte 0x66,0x0f,0x7e,0x44,0x24,0x28        # movd dword ptr [rsp + 40], xmm0
    .byte 0x66,0x0f,0x7e,0x4c,0x24,0x20        # movd dword ptr [rsp + 32], xmm1
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x44,0x8b,0x4c,0x24,0x68             # mov r9d, dword ptr [rsp + 104]
    .byte 0x8b,0x44,0x24,0x6c                  # mov eax, dword ptr [rsp + 108]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB16_46
.LBB16_7:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x01,0x02,0x00,0x00        # cmp ebp, 513
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_19
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .byte 0x48,0xc1,0xe8,0x10                  # shr rax, 16
    .byte 0x66,0x83,0xf8,0x2c                  # cmp ax, 44
    jl .LBB16_46
    .byte 0xf3,0x0f,0x7e,0x87,0x80,0x31,0x01,0x00 # movq xmm0, qword ptr [rdi + 78208]
    .byte 0xf3,0x0f,0x7e,0x8f,0x78,0x31,0x01,0x00 # movq xmm1, qword ptr [rdi + 78200]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xd8,0x50             # pshufd xmm3, xmm0, 80
    .byte 0x66,0x0f,0xef,0xd2                  # pxor xmm2, xmm2
    .byte 0x66,0x0f,0x66,0xda                  # pcmpgtd xmm3, xmm2
    .byte 0x66,0x0f,0x50,0xcb                  # movmskpd ecx, xmm3
    .byte 0x83,0xf1,0x03                       # xor ecx, 3
    je .LBB16_11
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB16_12
.LBB16_19:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x00,0x02,0x00,0x00        # cmp ebp, 512
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_23
    .byte 0x80,0xbf,0x50,0x31,0x01,0x00,0x01   # cmp byte ptr [rdi + 78160], 1
    jne .LBB16_43
    .byte 0x41,0x89,0xd8                       # mov r8d, ebx
    .byte 0x41,0xc1,0xf8,0x10                  # sar r8d, 16
    .byte 0x0f,0xbf,0xd3                       # movsx edx, bx
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long draw_to_img-.-4         # call draw_to_img
    .byte 0x48,0x89,0x87,0x2c,0x30,0x01,0x00   # mov qword ptr [rdi + 77868], rax
    .byte 0x83,0xbf,0x20,0x30,0x01,0x00,0x07   # cmp dword ptr [rdi + 77856], 7
    jne .LBB16_18
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x8b,0x87,0x48,0x31,0x01,0x00        # mov eax, dword ptr [rdi + 78152]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x63,0xd0                       # movsxd rdx, eax
    .byte 0x48,0xc1,0xe2,0x03                  # shl rdx, 3
    .byte 0x48,0x8b,0x8f,0x40,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78144]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x89,0x87,0x40,0x31,0x01,0x00   # mov qword ptr [rdi + 78144], rax
    .byte 0x48,0x63,0x8f,0x48,0x31,0x01,0x00   # movsxd rcx, dword ptr [rdi + 78152]
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x97,0x48,0x31,0x01,0x00        # mov dword ptr [rdi + 78152], edx
    .byte 0x48,0x89,0x1c,0xc8                  # mov qword ptr [rax + 8*rcx], rbx
    jmp .LBB16_18
.LBB16_23:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x02,0x02,0x00,0x00        # cmp ebp, 514
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_28
    .byte 0x80,0xbf,0x50,0x31,0x01,0x00,0x01   # cmp byte ptr [rdi + 78160], 1
    jne .LBB16_43
    .byte 0xc6,0x87,0x50,0x31,0x01,0x00,0x00   # mov byte ptr [rdi + 78160], 0
    .byte 0xff,0x15 ; .long __imp_ReleaseCapture-.-4 # call qword ptr [rip + __imp_ReleaseCapture]
    .byte 0x48,0x63,0x87,0x18,0x30,0x01,0x00   # movsxd rax, dword ptr [rdi + 77848]
    .byte 0x48,0x3d,0xff,0x00,0x00,0x00        # cmp rax, 255
    jg .LBB16_27
    .byte 0x8d,0x48,0x01                       # lea ecx, [rax + 1]
    .byte 0x89,0x8f,0x18,0x30,0x01,0x00        # mov dword ptr [rdi + 77848], ecx
    .byte 0x48,0x69,0xc0,0x30,0x01,0x00,0x00   # imul rax, rax, 304
    .byte 0x48,0x8d,0x0c,0x07                  # lea rcx, [rdi + rax]
    .byte 0x48,0x83,0xc1,0x18                  # add rcx, 24
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x48,0x81,0xc2,0x20,0x30,0x01,0x00   # add rdx, 77856
    .byte 0x41,0xb8,0x30,0x01,0x00,0x00        # mov r8d, 304
    jmp .LBB16_17
.LBB16_11:
    .byte 0x0f,0xbf,0xcb                       # movsx ecx, bx
    .byte 0x25,0xff,0x7f,0x00,0x00             # and eax, 32767
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
    .byte 0x66,0x0f,0x62,0xc2                  # punpckldq xmm0, xmm2
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x66,0x0f,0x6e,0xd0                  # movd xmm2, eax
    .byte 0x66,0x0f,0x6e,0xd9                  # movd xmm3, ecx
    .byte 0x66,0x0f,0x62,0xda                  # punpckldq xmm3, xmm2
    .byte 0x66,0x0f,0xfa,0xd9                  # psubd xmm3, xmm1
    .byte 0xf3,0x0f,0xe6,0xcb                  # cvtdq2pd xmm1, xmm3
    .byte 0xf3,0x0f,0xe6,0x12                  # cvtdq2pd xmm2, qword ptr [rdx]
    .byte 0x66,0x0f,0x59,0xd1                  # mulpd xmm2, xmm1
    .byte 0x66,0x0f,0x5e,0xd0                  # divpd xmm2, xmm0
    .byte 0xf2,0x44,0x0f,0x2c,0xf2             # cvttsd2si r14d, xmm2
    .byte 0x66,0x0f,0x15,0xd2                  # unpckhpd xmm2, xmm2
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x48,0xc1,0xe0,0x20                  # shl rax, 32
    .byte 0x49,0x09,0xc6                       # or r14, rax
.LBB16_12:
    .byte 0x48,0x8d,0x9f,0x20,0x30,0x01,0x00   # lea rbx, [rdi + 77856]
    .byte 0x41,0xb8,0x30,0x01,0x00,0x00        # mov r8d, 304
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x8f,0x58,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78168]
    .byte 0x4c,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov r15, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x89,0x87,0x20,0x30,0x01,0x00        # mov dword ptr [rdi + 77856], eax
    .byte 0x48,0x8b,0x8f,0x60,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78176]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0xb9,0xff,0x2d,0x2d,0x00             # mov ecx, 2960895
    .byte 0x83,0xf8,0x05                       # cmp eax, 5
    ja .LBB16_14
    .byte 0x83,0xe0,0x07                       # and eax, 7
    .byte 0x48,0x8d,0x0d ; .long draw_pick_color.cols-.-4 # lea rcx, [rip + draw_pick_color.cols]
    .byte 0x8b,0x0c,0x81                       # mov ecx, dword ptr [rcx + 4*rax]
.LBB16_14:
    .byte 0x89,0x8f,0x34,0x30,0x01,0x00        # mov dword ptr [rdi + 77876], ecx
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x63,0x00                       # movsxd rax, dword ptr [rax]
    .byte 0x48,0x69,0xc0,0xd3,0x4d,0x62,0x10   # imul rax, rax, 274877907
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x24                  # sar rcx, 36
    .byte 0x48,0xc1,0xe8,0x3f                  # shr rax, 63
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x83,0xc0,0x03                       # add eax, 3
    .byte 0x89,0x87,0x38,0x30,0x01,0x00        # mov dword ptr [rdi + 77880], eax
    .byte 0x48,0x8b,0x8f,0x70,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78192]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x87,0x3c,0x30,0x01,0x00   # sete byte ptr [rdi + 77884]
    .byte 0x48,0x8d,0x97,0x3e,0x30,0x01,0x00   # lea rdx, [rdi + 77886]
    .byte 0x48,0x8b,0x8f,0x68,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78184]
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x4c,0x89,0xb7,0x2c,0x30,0x01,0x00   # mov qword ptr [rdi + 77868], r14
    .byte 0x4c,0x89,0xb7,0x24,0x30,0x01,0x00   # mov qword ptr [rdi + 77860], r14
    .byte 0x83,0xbf,0x20,0x30,0x01,0x00,0x05   # cmp dword ptr [rdi + 77856], 5
    jne .LBB16_45
    .byte 0x48,0x63,0x87,0x18,0x30,0x01,0x00   # movsxd rax, dword ptr [rdi + 77848]
    .byte 0x48,0x3d,0xff,0x00,0x00,0x00        # cmp rax, 255
    jg .LBB16_18
    .byte 0x8d,0x48,0x01                       # lea ecx, [rax + 1]
    .byte 0x89,0x8f,0x18,0x30,0x01,0x00        # mov dword ptr [rdi + 77848], ecx
    .byte 0x48,0x69,0xc0,0x30,0x01,0x00,0x00   # imul rax, rax, 304
    .byte 0x48,0x8d,0x0c,0x07                  # lea rcx, [rdi + rax]
    .byte 0x48,0x83,0xc1,0x18                  # add rcx, 24
    .byte 0x41,0xb8,0x30,0x01,0x00,0x00        # mov r8d, 304
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
.LBB16_17:
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    jmp .LBB16_18
.LBB16_28:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB16_43
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x3d,0x2c,0x01,0x00,0x00             # cmp eax, 300
    jg .LBB16_32
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    je .LBB16_41
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB16_42
    jmp .LBB16_43
.LBB16_45:
    .byte 0xc6,0x87,0x50,0x31,0x01,0x00,0x01   # mov byte ptr [rdi + 78160], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetCapture-.-4 # call qword ptr [rip + __imp_SetCapture]
    jmp .LBB16_46
.LBB16_27:
    .byte 0x48,0x8b,0x8f,0x40,0x31,0x01,0x00   # mov rcx, qword ptr [rdi + 78144]
    .byte 0xe8 ; .long free-.-4                # call free
.LBB16_18:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long draw_rebuild_preview-.-4 # call draw_rebuild_preview
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB16_46:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB16_47:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB16_49
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB16_32:
    .byte 0x3d,0x2d,0x01,0x00,0x00             # cmp eax, 301
    je .LBB16_38
    .byte 0x3d,0x2e,0x01,0x00,0x00             # cmp eax, 302
    jne .LBB16_43
    .byte 0x83,0xbf,0x18,0x30,0x01,0x00,0x00   # cmp dword ptr [rdi + 77848], 0
    jle .LBB16_37
    .byte 0x49,0x89,0xff                       # mov r15, rdi
    .byte 0x49,0x81,0xc7,0x38,0x01,0x00,0x00   # add r15, 312
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB16_36:  # inner loop
    .byte 0x49,0x8b,0x0f                       # mov rcx, qword ptr [r15]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x48,0x63,0x87,0x18,0x30,0x01,0x00   # movsxd rax, dword ptr [rdi + 77848]
    .byte 0x49,0x81,0xc7,0x30,0x01,0x00,0x00   # add r15, 304
    .byte 0x49,0x39,0xc4                       # cmp r12, rax
    jl .LBB16_36
.LBB16_37:
    .byte 0xc7,0x87,0x18,0x30,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rdi + 77848], 0
    jmp .LBB16_40
.LBB16_41:
    .byte 0x44,0x8b,0x87,0x18,0x30,0x01,0x00   # mov r8d, dword ptr [rdi + 77848]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x48,0x83,0xc2,0x18                  # add rdx, 24
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0xe8 ; .long xedit_render_annotations-.-4 # call xedit_render_annotations
    .byte 0x48,0x89,0x47,0x10                  # mov qword ptr [rdi + 16], rax
.LBB16_42:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB16_43
.LBB16_38:
    .byte 0x8b,0x87,0x18,0x30,0x01,0x00        # mov eax, dword ptr [rdi + 77848]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB16_43
    .byte 0xff,0xc8                            # dec eax
    .byte 0x89,0x87,0x18,0x30,0x01,0x00        # mov dword ptr [rdi + 77848], eax
    .byte 0x48,0x69,0xc0,0x30,0x01,0x00,0x00   # imul rax, rax, 304
    .byte 0x48,0x8b,0x8c,0x07,0x38,0x01,0x00,0x00 # mov rcx, qword ptr [rdi + rax + 312]
    .byte 0xe8 ; .long free-.-4                # call free
.LBB16_40:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long draw_rebuild_preview-.-4 # call draw_rebuild_preview
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB16_43:
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB16_49
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB16_49:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_adjust_effects(owner, src, initial_tab, initial_fx)
    .def xui_dlg_adjust_effects; .scl 2; .type 32; .endef
    .globl __real@407e000000000000

    .section .rdata,"dr",discard,__real@407e000000000000
    .p2align 3, 0x0
__real@407e000000000000:
    .quad 0x407e000000000000              # double 480
    .text
    .globl xui_dlg_adjust_effects
    .p2align 2
xui_dlg_adjust_effects:
    .seh_proc xui_dlg_adjust_effects
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x08,0x01,0x00,0x00   # sub rsp, 264
    .seh_stackalloc 264
    .byte 0x0f,0x29,0xb4,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm6
    .seh_savexmm xmm6, 240
    .seh_endprologue
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgAdjustDlg_91c63674-.-4 # lea rdi, [rip + W_xImgAdjustDlg_91c63674]
    .byte 0x48,0x8d,0x15 ; .long adjust_proc-.-4 # lea rdx, [rip + adjust_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x01             # mov byte ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x40,0x20,0x02,0x00,0x00 # mov dword ptr [rsp + 64], 544
    .byte 0xc7,0x44,0x24,0x38,0x80,0x02,0x00,0x00 # mov dword ptr [rsp + 56], 640
    .byte 0xc7,0x44,0x24,0x30,0x44,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 580
    .byte 0xc7,0x44,0x24,0x28,0x10,0x04,0x00,0x00 # mov dword ptr [rsp + 40], 1040
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Adjustments_Special_Effects_72becf3b-.-4 # lea r8, [rip + W_Adjustments_Special_Effects_72becf3b]
    .byte 0x48,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], rsi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0xa0,0x00,0x00,0x00 # movupd xmmword ptr [rsp + 160], xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0xd0,0x00,0x00,0x00 # movupd xmmword ptr [rsp + 208], xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0xc0,0x00,0x00,0x00 # movupd xmmword ptr [rsp + 192], xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0xb0,0x00,0x00,0x00 # movupd xmmword ptr [rsp + 176], xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x90,0x00,0x00,0x00 # movupd xmmword ptr [rsp + 144], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xe0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 224], 0
    .byte 0x4c,0x89,0xb4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r14
    .byte 0x89,0x9c,0x24,0xa0,0x00,0x00,0x00   # mov dword ptr [rsp + 160], ebx
    .byte 0x89,0x6c,0x24,0x64                  # mov dword ptr [rsp + 100], ebp
    .byte 0x89,0xac,0x24,0xa4,0x00,0x00,0x00   # mov dword ptr [rsp + 164], ebp
    .byte 0x41,0x8b,0x06                       # mov eax, dword ptr [r14]
    .byte 0x41,0x8b,0x4e,0x04                  # mov ecx, dword ptr [r14 + 4]
    .byte 0x3d,0xe1,0x01,0x00,0x00             # cmp eax, 481
    .byte 0x0f,0x9d,0xc2                       # setge dl
    .byte 0x81,0xf9,0xe1,0x01,0x00,0x00        # cmp ecx, 481
    .byte 0x41,0x0f,0x9d,0xc0                  # setge r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB17_5
    .byte 0x39,0xc1                            # cmp ecx, eax
    jge .LBB17_3
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@407e000000000000-.-4 # mulsd xmm0, qword ptr [rip + 480]
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1, eax
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0, xmm1
    .byte 0xf2,0x44,0x0f,0x2c,0xc0             # cvttsd2si r8d, xmm0
    .byte 0xba,0xe0,0x01,0x00,0x00             # mov edx, 480
    jmp .LBB17_4
.LBB17_5:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    jmp .LBB17_6
.LBB17_3:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@407e000000000000-.-4 # mulsd xmm0, qword ptr [rip + 480]
    .byte 0xf2,0x0f,0x2a,0xc9                  # cvtsi2sd xmm1, ecx
    .byte 0xf2,0x0f,0x5e,0xc1                  # divsd xmm0, xmm1
    .byte 0xf2,0x0f,0x2c,0xd0                  # cvttsd2si edx, xmm0
    .byte 0x41,0xb8,0xe0,0x01,0x00,0x00        # mov r8d, 480
.LBB17_4:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb9,0x06,0x00,0x00,0x00        # mov r9d, 6
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
.LBB17_6:
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea r8, [rsp + 128]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 286
    .byte 0xc7,0x44,0x24,0x28,0x0a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 10
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x4c,0x8d,0x35 ; .long W_STATIC_65e68c48-.-4 # lea r14, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Adjustment_Mode_6595d731-.-4 # lea r8, [rip + W_Adjustment_Mode_6595d731]
    .byte 0x4c,0x8b,0x25 ; .long __imp_CreateWindowExW-.-4 # mov r12, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x48,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov rbp, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 286
    .byte 0xc7,0x44,0x24,0x28,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 32
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x48,0x8d,0x35 ; .long W_COMBOBOX_64185edf-.-4 # lea rsi, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x3d ; .long A_data_66d982d3-.-4 # lea r15, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xac,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], r13
    .byte 0x4c,0x8d,0x0d ; .long W_Lighting_Shadows_Highlights_b3ba9912-.-4 # lea r9, [rip + W_Lighting_Shadows_Highlights_b3ba9912]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x4c,0x8d,0x0d ; .long W_Colors_Bright_Contrast_Gamma_RGB_1cd16127-.-4 # lea r9, [rip + W_Colors_Bright_Contrast_Gamma_RGB_1cd16127]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x4c,0x8d,0x0d ; .long W_Levels_Black_Mid_White_b9910fca-.-4 # lea r9, [rip + W_Levels_Black_Mid_White_b9910fca]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x4c,0x8d,0x0d ; .long W_Curves_5_Point_Tone_ca1b821b-.-4 # lea r9, [rip + W_Curves_5_Point_Tone_ca1b821b]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x4c,0x8d,0x0d ; .long W_Sharpen_Gaussian_Blur_9ed7a214-.-4 # lea r9, [rip + W_Sharpen_Gaussian_Blur_9ed7a214]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x4c,0x8d,0x0d ; .long W_Special_Effects_6_Effects_aa457799-.-4 # lea r9, [rip + W_Special_Effects_6_Effects_aa457799]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x63,0xc3                       # movsxd r8, ebx
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 286
    .byte 0xc7,0x44,0x24,0x28,0x42,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 66
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x4c,0x8d,0x05 ; .long W_Special_Effect_80e9bb87-.-4 # lea r8, [rip + W_Special_Effect_80e9bb87]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xca,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 202
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 286
    .byte 0xc7,0x44,0x24,0x28,0x58,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 88
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x4c,0x89,0xfe                       # mov rsi, r15
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xa4,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], r12
    .byte 0x4c,0x8d,0x0d ; .long W_Drop_Shadow_44ede285-.-4 # lea r9, [rip + W_Drop_Shadow_44ede285]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x4c,0x8d,0x0d ; .long W_Framing_Mat_Border_73ca736b-.-4 # lea r9, [rip + W_Framing_Mat_Border_73ca736b]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x4c,0x8d,0x0d ; .long W_Bump_Map_Relief_37e04693-.-4 # lea r9, [rip + W_Bump_Map_Relief_37e04693]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x4c,0x8d,0x0d ; .long W_Pencil_Sketch_770e6acd-.-4 # lea r9, [rip + W_Pencil_Sketch_770e6acd]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x4c,0x8d,0x0d ; .long W_Oil_Painting_ff9b3bb5-.-4 # lea r9, [rip + W_Oil_Painting_ff9b3bb5]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x4c,0x8d,0x0d ; .long W_Lens_Spherize_1a7fc2fa-.-4 # lea r9, [rip + W_Lens_Spherize_1a7fc2fa]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x63,0x44,0x24,0x64             # movsxd r8, dword ptr [rsp + 100]
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x41,0xbd,0x94,0x00,0x00,0x00        # mov r13d, 148
    .byte 0x4c,0x8d,0x35 ; .long .L__const.xui_dlg_adjust_effects.sl_lbls-.-4 # lea r14, [rip + .L__const.xui_dlg_adjust_effects.sl_lbls]
    .byte 0x41,0xbf,0x90,0x01,0x00,0x00        # mov r15d, 400
    .byte 0x48,0x8d,0x1d ; .long W_msctls_trackbar32_5860ba6e-.-4 # lea rbx, [rip + W_msctls_trackbar32_5860ba6e]
.LBB17_7:  # inner loop
    .byte 0x4d,0x8b,0x06                       # mov r8, qword ptr [r14]
    .byte 0x41,0x8d,0x45,0xec                  # lea eax, [r13 - 20]
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x22,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 290
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x4c,0x8b,0x25 ; .long __imp_CreateWindowExW-.-4 # mov r12, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x4c,0x89,0x7c,0x24,0x48             # mov qword ptr [rsp + 72], r15
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x44,0x89,0x6c,0x24,0x28             # mov dword ptr [rsp + 40], r13d
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 286
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xb9,0x10,0x00,0x00,0x50        # mov r9d, 1342177296
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd5                            # call rbp
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4e,0x89,0xa4,0xfc,0x38,0xf4,0xff,0xff # mov qword ptr [rsp + 8*r15 - 3016], r12
    .byte 0x41,0x83,0xc5,0x3e                  # add r13d, 62
    .byte 0x49,0x83,0xc6,0x08                  # add r14, 8
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x49,0x81,0xff,0x96,0x01,0x00,0x00   # cmp r15, 406
    jne .LBB17_7
    .byte 0x48,0x8d,0x9c,0x24,0x80,0x00,0x00,0x00 # lea rbx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long adjust_reset_sliders-.-4 # call adjust_reset_sliders
    .byte 0x48,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 136]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long adjust_apply_to-.-4     # call adjust_apply_to
    .byte 0x48,0x89,0x84,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rax
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x44,0x24,0x7c                  # mov eax, dword ptr [rsp + 124]
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2d,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 301
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Reset_482e41d0-.-4 # lea r8, [rip + W_Reset_482e41d0]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateWindowExW-.-4 # mov rsi, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x8b,0x44,0x24,0x7c                  # mov eax, dword ptr [rsp + 124]
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    .byte 0xb9,0x24,0xff,0xff,0xff             # mov ecx, -220
    .byte 0x03,0x4c,0x24,0x78                  # add ecx, dword ptr [rsp + 120]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 120
    .byte 0x4c,0x8d,0x05 ; .long W_Apply_Changes_6b617440-.-4 # lea r8, [rip + W_Apply_Changes_6b617440]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x8b,0x44,0x24,0x78                  # mov eax, dword ptr [rsp + 120]
    .byte 0x8b,0x4c,0x24,0x7c                  # mov ecx, dword ptr [rsp + 124]
    .byte 0x83,0xc1,0xd8                       # add ecx, -40
    .byte 0x83,0xc0,0xa4                       # add eax, -92
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 152]
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB17_10
    .byte 0x0f,0x28,0xb4,0x24,0xf0,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 240]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x08,0x01,0x00,0x00   # add rsp, 264
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB17_10:
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# adjust_proc(hwnd, msg, wp, lp)
    .def adjust_proc; .scl 3; .type 32; .endef
    .p2align 2
adjust_proc:
    .seh_proc adjust_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x18,0x01,0x00,0x00   # sub rsp, 280
    .seh_stackalloc 280
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x00,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 256], xmm6
    .seh_savexmm xmm6, 256
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x84,0x24,0xa8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 168], 0
    .byte 0x4c,0x8d,0x8c,0x24,0xa8,0x00,0x00,0x00 # lea r9, [rsp + 168]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB18_2
    .byte 0x48,0x8b,0x84,0x24,0xa8,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 168]
    jmp .LBB18_10
.LBB18_2:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB18_10
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB18_7
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x00,0x00,0x00 # lea rdx, [rsp + 176]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0xac,0x24,0x98,0x00,0x00,0x00 # lea r13, [rsp + 152]
    .byte 0x48,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], rsi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x8b,0x94,0x24,0xa0,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 160]
    .byte 0x44,0x8b,0x84,0x24,0xa4,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 164]
    .byte 0x4c,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], r14
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x8b,0x84,0x24,0xa0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 160]
    .byte 0x8b,0xac,0x24,0xa4,0x00,0x00,0x00   # mov ebp, dword ptr [rsp + 164]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x05,0xb4,0xfe,0xff,0xff             # add eax, -332
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0x44,0x8d,0x24,0x01                  # lea r12d, [rcx + rax]
    .byte 0x41,0x81,0xc4,0xb4,0xfe,0xff,0xff   # add r12d, -332
    .byte 0x41,0xd1,0xfc                       # sar r12d
    .byte 0x83,0xc5,0xb4                       # add ebp, -76
    .byte 0x41,0x83,0xfc,0x29                  # cmp r12d, 41
    .byte 0xb8,0x28,0x00,0x00,0x00             # mov eax, 40
    .byte 0x44,0x0f,0x4c,0xe0                  # cmovl r12d, eax
    .byte 0x83,0xfd,0x29                       # cmp ebp, 41
    .byte 0x0f,0x4c,0xe8                       # cmovl ebp, eax
    .byte 0x48,0x8b,0x47,0x08                  # mov rax, qword ptr [rdi + 8]
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x44,0xc8                  # cmove rcx, rax
    .byte 0x48,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], rcx
    .byte 0x41,0x8d,0x44,0x24,0x08             # lea eax, [r12 + 8]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x44,0x8d,0x75,0x1c                  # lea r14d, [rbp + 28]
    .byte 0xf2,0x41,0x0f,0x2a,0xf4             # cvtsi2sd xmm6, r12d
    .byte 0xf2,0x0f,0x2a,0xc5                  # cvtsi2sd xmm0, ebp
    .byte 0x66,0x0f,0x14,0xf0                  # unpcklpd xmm6, xmm0
    .byte 0x48,0x8d,0xb4,0x24,0x80,0x00,0x00,0x00 # lea rsi, [rsp + 128]
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB18_5:  # inner loop
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x44,0x89,0xf8                       # mov eax, r15d
    .byte 0x0f,0xaf,0x44,0x24,0x70             # imul eax, dword ptr [rsp + 112]
    .byte 0x8d,0x88,0x38,0x01,0x00,0x00        # lea ecx, [rax + 312]
    .byte 0x89,0x8c,0x24,0x88,0x00,0x00,0x00   # mov dword ptr [rsp + 136], ecx
    .byte 0xc7,0x84,0x24,0x8c,0x00,0x00,0x00,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 140], 28
    .byte 0x44,0x01,0xe0                       # add eax, r12d
    .byte 0x05,0x38,0x01,0x00,0x00             # add eax, 312
    .byte 0x89,0x84,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], eax
    .byte 0x44,0x89,0xb4,0x24,0x94,0x00,0x00,0x00 # mov dword ptr [rsp + 148], r14d
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8d,0x94,0x24,0x88,0x00,0x00,0x00 # lea rdx, [rsp + 136]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+120-.-4 # mov rdx, qword ptr [rip + g_theme+120]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8d,0x05 ; .long .L__const.adjust_proc.titles-.-4 # lea rax, [rip + .L__const.adjust_proc.titles]
    .byte 0x4e,0x8b,0x2c,0xf8                  # mov r13, qword ptr [rax + 8*r15]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8b,0x94,0x24,0x88,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 136]
    .byte 0x83,0xc2,0x06                       # add edx, 6
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x08,0x00,0x00,0x00        # mov r8d, 8
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x48,0x8b,0x16                       # mov rdx, qword ptr [rsi]
    .byte 0xf3,0x0f,0xe6,0x02                  # cvtdq2pd xmm0, qword ptr [rdx]
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x5d,0xd1                  # minsd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xc1                       # add r9d, r8d
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x44,0x03,0x8c,0x24,0x8c,0x00,0x00,0x00 # add r9d, dword ptr [rsp + 140]
    .byte 0x45,0x89,0xe2                       # mov r10d, r12d
    .byte 0x41,0x29,0xc2                       # sub r10d, eax
    .byte 0x45,0x89,0xd0                       # mov r8d, r10d
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x45,0x01,0xd0                       # add r8d, r10d
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x44,0x03,0x84,0x24,0x88,0x00,0x00,0x00 # add r8d, dword ptr [rsp + 136]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x41,0xbf,0x01,0x00,0x00,0x00        # mov r15d, 1
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x8d,0x74,0x24,0x78             # lea rsi, [rsp + 120]
    .byte 0x40,0xf6,0xc7,0x01                  # test dil, 1
    jne .LBB18_5
    .byte 0x44,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 160]
    .byte 0x8b,0x84,0x24,0xa4,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 164]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x00,0x00,0x00 # lea rdx, [rsp + 176]
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB18_9
.LBB18_7:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x14,0x01,0x00,0x00        # cmp ebp, 276
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB18_12
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x57,0x08                  # mov rdx, qword ptr [rdi + 8]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long adjust_apply_to-.-4     # call adjust_apply_to
    .byte 0x48,0x89,0x47,0x10                  # mov qword ptr [rdi + 16], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB18_9:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB18_10:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB18_26
    .byte 0x0f,0x28,0xb4,0x24,0x00,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 256]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x01,0x00,0x00   # add rsp, 280
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB18_12:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB18_24
    .byte 0x41,0x81,0xfe,0xca,0x00,0x01,0x00   # cmp r14d, 65738
    je .LBB18_16
    .byte 0x41,0x81,0xfe,0xc9,0x00,0x01,0x00   # cmp r14d, 65737
    jne .LBB18_17
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x47,0x20                       # mov dword ptr [rdi + 32], eax
.LBB18_20:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long adjust_reset_sliders-.-4 # call adjust_reset_sliders
    jmp .LBB18_21
.LBB18_16:
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x47,0x24                       # mov dword ptr [rdi + 36], eax
.LBB18_21:
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x57,0x08                  # mov rdx, qword ptr [rdi + 8]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long adjust_apply_to-.-4     # call adjust_apply_to
    .byte 0x48,0x89,0x47,0x10                  # mov qword ptr [rdi + 16], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB18_24:
    .byte 0x48,0x8b,0x84,0x24,0xf8,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 248]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB18_26
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x0f,0x28,0xb4,0x24,0x00,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 256]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x01,0x00,0x00   # add rsp, 280
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB18_17:
    .byte 0x66,0x41,0x83,0xfe,0x01             # cmp r14w, 1
    je .LBB18_22
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB18_23
    .byte 0x3d,0x2d,0x01,0x00,0x00             # cmp eax, 301
    je .LBB18_20
    jmp .LBB18_24
.LBB18_22:
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long adjust_apply_to-.-4     # call adjust_apply_to
    .byte 0x48,0x89,0x47,0x18                  # mov qword ptr [rdi + 24], rax
.LBB18_23:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB18_24
.LBB18_26:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# adjust_reset_sliders(st)
    .def adjust_reset_sliders; .scl 3; .type 32; .endef
    .p2align 2
adjust_reset_sliders:
    .seh_proc adjust_reset_sliders
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x49,0x38                  # mov rcx, qword ptr [rcx + 56]
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x4e,0x60                  # mov rcx, qword ptr [rsi + 96]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x00        # mov r9d, 13107200
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0x48,0x89,0xfb                       # mov rbx, rdi
    .byte 0xff,0xd7                            # call rdi
    .byte 0x8b,0x46,0x20                       # mov eax, dword ptr [rsi + 32]
    .byte 0x48,0x8b,0x4e,0x38                  # mov rcx, qword ptr [rsi + 56]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    ja .LBB19_7
    .byte 0x48,0x8d,0x15 ; .long .LJTI19_0-.-4 # lea rdx, [rip + .LJTI19_0]
    .byte 0x48,0x63,0x04,0x82                  # movsxd rax, dword ptr [rdx + 4*rax]
    .byte 0x48,0x01,0xd0                       # add rax, rdx
    .byte 0xff,0xe0                            # jmp rax
.LBB19_2:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x32,0x00,0x00,0x00        # mov r9d, 50
    jmp .LBB19_3
.LBB19_6:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x38                  # mov rcx, qword ptr [rsi + 56]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x80,0x00,0x00,0x00        # mov r9d, 128
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0xc0,0x00,0x00,0x00        # mov r9d, 192
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0xff,0x00,0x00,0x00        # mov r9d, 255
    jmp .LBB19_5
.LBB19_8:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xf0,0x00        # mov r9d, 15728640
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x38                  # mov rcx, qword ptr [rsi + 56]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x32,0x00,0x00,0x00        # mov r9d, 50
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x0f,0x00,0xff,0x00        # mov r9d, 16711695
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0xff,0x00,0x00,0x00        # mov r9d, 255
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x00,0x00,0xff,0x00        # mov r9d, 16711680
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0xff,0x00,0x00,0x00        # mov r9d, 255
    jmp .LBB19_4
.LBB19_9:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x8c,0x00,0x00,0x00        # mov r9d, 140
    jmp .LBB19_5
.LBB19_7:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x40                  # mov rcx, qword ptr [rsi + 64]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
.LBB19_3:
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x50                  # mov rcx, qword ptr [rsi + 80]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x58                  # mov rcx, qword ptr [rsi + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
.LBB19_4:
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x4e,0x60                  # mov rcx, qword ptr [rsi + 96]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x64,0x00,0x00,0x00        # mov r9d, 100
.LBB19_5:
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0xe0                       # rex64 jmp rax
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI19_0:
    .long .LBB19_2-.LJTI19_0
    .long .LBB19_8-.LJTI19_0
    .long .LBB19_6-.LJTI19_0
    .long .LBB19_7-.LJTI19_0
    .long .LBB19_9-.LJTI19_0
    .text
    .seh_endproc

# adjust_apply_to(st, in)
    .def adjust_apply_to; .scl 3; .type 32; .endef
    .globl __real@4044000000000000

    .section .rdata,"dr",discard,__real@4044000000000000
    .p2align 3, 0x0
__real@4044000000000000:
    .quad 0x4044000000000000              # double 40
    .globl __real@4059000000000000

    .section .rdata,"dr",discard,__real@4059000000000000
    .p2align 3, 0x0
__real@4059000000000000:
    .quad 0x4059000000000000              # double 100
    .globl __real@3ff999999999999a

    .section .rdata,"dr",discard,__real@3ff999999999999a
    .p2align 3, 0x0
__real@3ff999999999999a:
    .quad 0x3ff999999999999a              # double 1.6000000000000001
    .globl __real@3fc999999999999a

    .section .rdata,"dr",discard,__real@3fc999999999999a
    .p2align 3, 0x0
__real@3fc999999999999a:
    .quad 0x3fc999999999999a              # double 0.20000000000000001
    .globl __xmm@c059000000000000c059000000000000

    .section .rdata,"dr",discard,__xmm@c059000000000000c059000000000000
    .p2align 4, 0x0
__xmm@c059000000000000c059000000000000:
    .quad 0xc059000000000000              # double -100
    .quad 0xc059000000000000              # double -100
    .globl __real@c059000000000000

    .section .rdata,"dr",discard,__real@c059000000000000
    .p2align 3, 0x0
__real@c059000000000000:
    .quad 0xc059000000000000              # double -100
    .text
    .p2align 2
adjust_apply_to:
    .seh_proc adjust_apply_to
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x78                  # sub rsp, 120
    .seh_stackalloc 120
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x49,0x89,0xcd                       # mov r13, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x48,0x8b,0x49,0x38                  # mov rcx, qword ptr [rcx + 56]
    .byte 0x48,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov rbp, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x49,0x8b,0x4d,0x40                  # mov rcx, qword ptr [r13 + 64]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x49,0x8b,0x4d,0x48                  # mov rcx, qword ptr [r13 + 72]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x49,0x8b,0x4d,0x50                  # mov rcx, qword ptr [r13 + 80]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x49,0x8b,0x4d,0x58                  # mov rcx, qword ptr [r13 + 88]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x49,0x8b,0x4d,0x60                  # mov rcx, qword ptr [r13 + 96]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x41,0x8b,0x4d,0x20                  # mov ecx, dword ptr [r13 + 32]
    .byte 0x48,0x83,0xf9,0x04                  # cmp rcx, 4
    ja .LBB20_11
    .byte 0x48,0x8d,0x15 ; .long .LJTI20_0-.-4 # lea rdx, [rip + .LJTI20_0]
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xe1                            # jmp rcx
.LBB20_2:
    .byte 0x66,0x41,0x0f,0x6e,0xc6             # movd xmm0, r14d
    .byte 0x66,0x0f,0x6e,0xcf                  # movd xmm1, edi
    .byte 0x66,0x0f,0x62,0xc8                  # punpckldq xmm1, xmm0
    .byte 0xf3,0x0f,0xe6,0xc1                  # cvtdq2pd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0x0d ; .long __xmm@c059000000000000c059000000000000-.-4 # movapd xmm1, xmmword ptr [rip + __xmm@c059000000000000c059000000000000]
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x0f,0x29,0x44,0x24,0x20        # movapd xmmword ptr [rsp + 32], xmm0
    .byte 0x66,0x41,0x0f,0x6e,0xc7             # movd xmm0, r15d
    .byte 0x66,0x0f,0x6e,0xd3                  # movd xmm2, ebx
    .byte 0x66,0x0f,0x62,0xd0                  # punpckldq xmm2, xmm0
    .byte 0xf3,0x0f,0xe6,0xc2                  # cvtdq2pd xmm0, xmm2
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x0f,0x29,0x44,0x24,0x30        # movapd xmmword ptr [rsp + 48], xmm0
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_lighting-.-4      # call xedit_lighting
    jmp .LBB20_12
.LBB20_6:
    .byte 0x41,0x83,0xfe,0x65                  # cmp r14d, 101
    jl .LBB20_9
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB20_14
    .byte 0x41,0x8d,0x46,0x9c                  # lea eax, [r14 - 100]
    .byte 0xba,0xcd,0xcc,0xcc,0xcc             # mov edx, 3435973837
    .byte 0x48,0x0f,0xaf,0xd0                  # imul rdx, rax
    .byte 0x48,0xc1,0xea,0x23                  # shr rdx, 35
    .byte 0xff,0xc2                            # inc edx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    # kill: def $edx killed $edx killed $rdx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long xedit_blur-.-4          # jmp xedit_blur
.LBB20_4:
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0xf2,0x41,0x0f,0x2a,0xc6             # cvtsi2sd xmm0, r14d
    .byte 0xf2,0x0f,0x5e,0x05 ; .long __real@4059000000000000-.-4 # divsd xmm0, qword ptr [rip + 100]
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3ff999999999999a-.-4 # mulsd xmm0, qword ptr [rip + 1.6]
    .byte 0xc7,0x44,0x24,0x24,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 36], 0
    .byte 0xf2,0x0f,0x58,0x05 ; .long __real@3fc999999999999a-.-4 # addsd xmm0, qword ptr [rip + 0.2]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x28        # movsd qword ptr [rsp + 40], xmm0
    .byte 0x8d,0x47,0x05                       # lea eax, [rdi + 5]
    .byte 0x39,0xc3                            # cmp ebx, eax
    .byte 0x0f,0x4f,0xc3                       # cmovg eax, ebx
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0x44,0x89,0x7c,0x24,0x34             # mov dword ptr [rsp + 52], r15d
    .byte 0x44,0x89,0x64,0x24,0x38             # mov dword ptr [rsp + 56], r12d
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_levels-.-4        # call xedit_levels
    jmp .LBB20_12
.LBB20_5:
    .byte 0xf2,0x0f,0x2a,0xc7                  # cvtsi2sd xmm0, edi
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc6             # cvtsi2sd xmm0, r14d
    .byte 0xf2,0x0f,0x2a,0xcb                  # cvtsi2sd xmm1, ebx
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x28        # movsd qword ptr [rsp + 40], xmm0
    .byte 0xf2,0x0f,0x11,0x4c,0x24,0x30        # movsd qword ptr [rsp + 48], xmm1
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc7             # cvtsi2sd xmm0, r15d
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x38        # movsd qword ptr [rsp + 56], xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc4             # cvtsi2sd xmm0, r12d
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x40        # movsd qword ptr [rsp + 64], xmm0
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_curves-.-4        # call xedit_curves
    jmp .LBB20_12
.LBB20_3:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x38             # movups xmmword ptr [rsp + 56], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x66,0x41,0x0f,0x6e,0xc6             # movd xmm0, r14d
    .byte 0x66,0x0f,0x6e,0xcf                  # movd xmm1, edi
    .byte 0x66,0x0f,0x62,0xc8                  # punpckldq xmm1, xmm0
    .byte 0xf3,0x0f,0xe6,0xc1                  # cvtdq2pd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0x0d ; .long __xmm@c059000000000000c059000000000000-.-4 # movapd xmm1, xmmword ptr [rip + __xmm@c059000000000000c059000000000000]
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x0f,0x29,0x44,0x24,0x20        # movapd xmmword ptr [rsp + 32], xmm0
    .byte 0x66,0x41,0x0f,0x6e,0xc4             # movd xmm0, r12d
    .byte 0x66,0x41,0x0f,0x6e,0xd7             # movd xmm2, r15d
    .byte 0x66,0x0f,0x62,0xd0                  # punpckldq xmm2, xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc3                  # cvtsi2sd xmm0, ebx
    .byte 0xf2,0x0f,0x5e,0x05 ; .long __real@4059000000000000-.-4 # divsd xmm0, qword ptr [rip + 100]
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3ff999999999999a-.-4 # mulsd xmm0, qword ptr [rip + 1.6]
    .byte 0xf2,0x0f,0x58,0x05 ; .long __real@3fc999999999999a-.-4 # addsd xmm0, qword ptr [rip + 0.2]
    .byte 0xf3,0x0f,0xe6,0xd2                  # cvtdq2pd xmm2, xmm2
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x30        # movsd qword ptr [rsp + 48], xmm0
    .byte 0x66,0x0f,0x58,0xd1                  # addpd xmm2, xmm1
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0x66,0x0f,0x29,0x54,0x24,0x50        # movapd xmmword ptr [rsp + 80], xmm2
    .byte 0xf2,0x0f,0x58,0x05 ; .long __real@c059000000000000-.-4 # addsd xmm0, qword ptr [rip + -100]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x60        # movsd qword ptr [rsp + 96], xmm0
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_colors-.-4        # call xedit_colors
    jmp .LBB20_12
.LBB20_11:
    .byte 0x41,0x8b,0x45,0x24                  # mov eax, dword ptr [r13 + 36]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x8d,0x47,0x07                       # lea eax, [rdi + 7]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x49,0xc7                       # cmovns eax, edi
    .byte 0xc1,0xf8,0x03                       # sar eax, 3
    .byte 0x83,0xc0,0x02                       # add eax, 2
    .byte 0x89,0x44,0x24,0x24                  # mov dword ptr [rsp + 36], eax
    .byte 0x41,0x8d,0x46,0x9c                  # lea eax, [r14 - 100]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0xc7,0x44,0x24,0x2c,0xff,0xff,0xff,0x00 # mov qword ptr [rsp + 44], 16777215
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_special_effect-.-4 # call xedit_special_effect
.LBB20_12:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB20_14
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB20_9:
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB20_14
    .byte 0xf2,0x0f,0x2a,0xcf                  # cvtsi2sd xmm1, edi
    .byte 0xf2,0x0f,0x5e,0x0d ; .long __real@4044000000000000-.-4 # divsd xmm1, qword ptr [rip + 40]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long xedit_sharpen-.-4       # jmp xedit_sharpen
.LBB20_14:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI20_0:
    .long .LBB20_2-.LJTI20_0
    .long .LBB20_3-.LJTI20_0
    .long .LBB20_4-.LJTI20_0
    .long .LBB20_5-.LJTI20_0
    .long .LBB20_6-.LJTI20_0
    .text
    .seh_endproc

# saveas_proc(hwnd, msg, wp, lp)
    .def saveas_proc; .scl 3; .type 32; .endef
    .p2align 2
saveas_proc:
    .seh_proc saveas_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x48,0x03,0x00,0x00   # sub rsp, 840
    .seh_stackalloc 840
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x30,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 816], xmm6
    .seh_savexmm xmm6, 816
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x03,0x00,0x00 # mov qword ptr [rsp + 808], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x84,0x24,0x18,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 280], 0
    .byte 0x4c,0x8d,0x8c,0x24,0x18,0x01,0x00,0x00 # lea r9, [rsp + 280]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB21_2
    .byte 0x4c,0x8b,0xac,0x24,0x18,0x01,0x00,0x00 # mov r13, qword ptr [rsp + 280]
    jmp .LBB21_23
.LBB21_2:
    .byte 0x41,0xbd,0x01,0x00,0x00,0x00        # mov r13d, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB21_23
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB21_5
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x48,0x8d,0x5c,0x24,0x70             # lea rbx, [rsp + 112]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x8b,0x54,0x24,0x78                  # mov edx, dword ptr [rsp + 120]
    .byte 0x44,0x8b,0x44,0x24,0x7c             # mov r8d, dword ptr [rsp + 124]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x8b,0x44,0x24,0x78                  # mov eax, dword ptr [rsp + 120]
    .byte 0x44,0x8b,0x7c,0x24,0x7c             # mov r15d, dword ptr [rsp + 124]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x83,0xc0,0xdc                       # add eax, -36
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0x44,0x8d,0x24,0x01                  # lea r12d, [rcx + rax]
    .byte 0x41,0x83,0xc4,0xdc                  # add r12d, -36
    .byte 0x41,0xd1,0xfc                       # sar r12d
    .byte 0x48,0x8b,0x2f                       # mov rbp, qword ptr [rdi]
    .byte 0x48,0x8b,0x47,0x48                  # mov rax, qword ptr [rdi + 72]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x0f,0x44,0xc5                  # cmove rax, rbp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x41,0x8d,0x5f,0x92                  # lea ebx, [r15 - 110]
    .byte 0x41,0x83,0xc7,0xc6                  # add r15d, -58
    .byte 0x48,0xb8,0x0c,0x00,0x00,0x00,0x34,0x00,0x00,0x00 # movabs rax, 223338299404
    .byte 0x48,0x89,0x84,0x24,0x08,0x01,0x00,0x00 # mov qword ptr [rsp + 264], rax
    .byte 0x41,0x8d,0x44,0x24,0x0c             # lea eax, [r12 + 12]
    .byte 0x89,0x84,0x24,0x10,0x01,0x00,0x00   # mov dword ptr [rsp + 272], eax
    .byte 0x44,0x89,0xbc,0x24,0x14,0x01,0x00,0x00 # mov dword ptr [rsp + 276], r15d
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8d,0x94,0x24,0x08,0x01,0x00,0x00 # lea rdx, [rsp + 264]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x8b,0x3d ; .long __imp_DeleteObject-.-4 # mov rdi, qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0xd7                            # call rdi
    .byte 0x45,0x8d,0x6c,0x24,0x18             # lea r13d, [r12 + 24]
    .byte 0x42,0x8d,0x04,0x65,0x18,0x00,0x00,0x00 # lea eax, [2*r12 + 24]
    .byte 0x89,0x44,0x24,0x4c                  # mov dword ptr [rsp + 76], eax
    .byte 0x66,0x41,0x0f,0x6e,0xc4             # movd xmm0, r12d
    .byte 0x66,0x0f,0x6e,0xcb                  # movd xmm1, ebx
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0xf3,0x0f,0xe6,0xf0                  # cvtdq2pd xmm6, xmm0
    .byte 0xf3,0x0f,0xe6,0x45,0x00             # cvtdq2pd xmm0, qword ptr [rbp]
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x5d,0xd1                  # minsd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x0f,0x2c,0xc1                  # cvttsd2si eax, xmm1
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x29,0xca                            # sub edx, ecx
    .byte 0x41,0x89,0xd1                       # mov r9d, edx
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x41,0x01,0xd1                       # add r9d, edx
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x44,0x03,0x8c,0x24,0x0c,0x01,0x00,0x00 # add r9d, dword ptr [rsp + 268]
    .byte 0x44,0x89,0xe2                       # mov edx, r12d
    .byte 0x29,0xc2                            # sub edx, eax
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x44,0x03,0x84,0x24,0x08,0x01,0x00,0x00 # add r8d, dword ptr [rsp + 264]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x44,0x89,0xac,0x24,0x08,0x01,0x00,0x00 # mov dword ptr [rsp + 264], r13d
    .byte 0xc7,0x84,0x24,0x0c,0x01,0x00,0x00,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 268], 52
    .byte 0x8b,0x44,0x24,0x4c                  # mov eax, dword ptr [rsp + 76]
    .byte 0x89,0x84,0x24,0x10,0x01,0x00,0x00   # mov dword ptr [rsp + 272], eax
    .byte 0x44,0x89,0xbc,0x24,0x14,0x01,0x00,0x00 # mov dword ptr [rsp + 276], r15d
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x94,0x24,0x08,0x01,0x00,0x00 # lea rdx, [rsp + 264]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0xf3,0x0f,0xe6,0x02                  # cvtdq2pd xmm0, qword ptr [rdx]
    .byte 0x66,0x0f,0x5e,0xf0                  # divpd xmm6, xmm0
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
    .byte 0x66,0x0f,0x15,0xce                  # unpckhpd xmm1, xmm6
    .byte 0xf2,0x0f,0x5d,0xce                  # minsd xmm1, xmm6
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0xf2,0x0f,0x59,0xd0                  # mulsd xmm2, xmm0
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x29,0xcb                            # sub ebx, ecx
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x41,0x01,0xd9                       # add r9d, ebx
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x44,0x03,0x8c,0x24,0x0c,0x01,0x00,0x00 # add r9d, dword ptr [rsp + 268]
    .byte 0x41,0x29,0xc4                       # sub r12d, eax
    .byte 0x45,0x89,0xe0                       # mov r8d, r12d
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x45,0x01,0xe0                       # add r8d, r12d
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x44,0x03,0x84,0x24,0x08,0x01,0x00,0x00 # add r8d, dword ptr [rsp + 264]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x44,0x8b,0x4c,0x24,0x78             # mov r9d, dword ptr [rsp + 120]
    .byte 0x8b,0x44,0x24,0x7c                  # mov eax, dword ptr [rsp + 124]
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB21_23
.LBB21_5:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x14,0x01,0x00,0x00        # cmp ebp, 276
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB21_7
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long saveas_recompute-.-4    # call saveas_recompute
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB21_23
.LBB21_7:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB21_22
    .byte 0x41,0x81,0xfe,0xc9,0x00,0x01,0x00   # cmp r14d, 65737
    jne .LBB21_10
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long saveas_recompute-.-4    # call saveas_recompute
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB21_22
.LBB21_10:
    .byte 0x66,0x41,0x83,0xfe,0x02             # cmp r14w, 2
    je .LBB21_21
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB21_22
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8d,0xbc,0x24,0x20,0x01,0x00,0x00 # lea r15, [rsp + 288]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x4f,0x08                  # mov rcx, qword ptr [rdi + 8]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB21_15
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB21_15
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x8d,0xac,0x24,0x20,0x01,0x00,0x00 # lea r13, [rsp + 288]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_PathRemoveExtensionW-.-4 # call qword ptr [rip + __imp_PathRemoveExtensionW]
    jmp .LBB21_16
.LBB21_15:
    .byte 0x4c,0x8d,0x05 ; .long W_image_8d9f9375-.-4 # lea r8, [rip + W_image_8d9f9375]
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x01,0x00,0x00 # lea rcx, [rsp + 288]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB21_16:
    .byte 0x4c,0x8d,0x05 ; .long W_symbol_de03bdd5-.-4 # lea r8, [rip + W_symbol_de03bdd5]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long wcscat_s-.-4            # call wcscat_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x41,0x83,0xfc,0x07                  # cmp r12d, 7
    .byte 0x49,0x63,0xcc                       # movsxd rcx, r12d
    .byte 0x48,0x0f,0x42,0xc1                  # cmovb rax, rcx
    .byte 0x48,0x8d,0x0d ; .long .L__const.batch_proc.fmts-.-4 # lea rcx, [rip + .L__const.batch_proc.fmts]
    .byte 0x4c,0x8b,0x24,0xc1                  # mov r12, qword ptr [rcx + 8*rax]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0xe8 ; .long wcscat_s-.-4            # call wcscat_s
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x29,0x44,0x24,0x70        # movapd xmmword ptr [rsp + 112], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 128], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 160], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 208], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 240], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 224], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 192], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 176], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 144], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x00,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 256], 0
    .byte 0xc7,0x44,0x24,0x70,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 152
    .byte 0x48,0x89,0x74,0x24,0x78             # mov qword ptr [rsp + 120], rsi
    .byte 0x48,0x8d,0x05 ; .long W_All_Supported_d475c414-.-4 # lea rax, [rip + W_All_Supported_d475c414]
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x4c,0x89,0xbc,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], r15
    .byte 0xc7,0x84,0x24,0xa8,0x00,0x00,0x00,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 168], 260
    .byte 0x4c,0x89,0xa4,0x24,0xd8,0x00,0x00,0x00 # mov qword ptr [rsp + 216], r12
    .byte 0xc7,0x84,0x24,0xd0,0x00,0x00,0x00,0x02,0x08,0x00,0x00 # mov dword ptr [rsp + 208], 2050
    .byte 0x48,0x8d,0x4c,0x24,0x70             # lea rcx, [rsp + 112]
    .byte 0xff,0x15 ; .long __imp_GetSaveFileNameW-.-4 # call qword ptr [rip + __imp_GetSaveFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB21_22
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    je .LBB21_25
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB21_20
    .byte 0x4c,0x8d,0x84,0x24,0x20,0x01,0x00,0x00 # lea r8, [rsp + 288]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB21_20:
    .byte 0xc6,0x47,0x18,0x01                  # mov byte ptr [rdi + 24], 1
.LBB21_21:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB21_22:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
.LBB21_23:
    .byte 0x48,0x8b,0x84,0x24,0x28,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 808]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB21_24
    .byte 0x4c,0x89,0xe8                       # mov rax, r13
    .byte 0x0f,0x28,0xb4,0x24,0x30,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 816]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x03,0x00,0x00   # add rsp, 840
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB21_25:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_this_file_Choose__1bf6d675-.-4 # lea rdx, [rip + W_Could_not_save_this_file_Choose__1bf6d675]
    .byte 0x4c,0x8d,0x05 ; .long W_Save_As_0ca569f4-.-4 # lea r8, [rip + W_Save_As_0ca569f4]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    jmp .LBB21_22
.LBB21_24:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 808]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# saveas_recompute(st)
    .def saveas_recompute; .scl 3; .type 32; .endef
    .globl __xmm@00000000000000004530000043300000

    .section .rdata,"dr",discard,__xmm@00000000000000004530000043300000
    .p2align 4, 0x0
__xmm@00000000000000004530000043300000:
    .long 1127219200                      # 0x43300000
    .long 1160773632                      # 0x45300000
    .long 0                               # 0x0
    .long 0                               # 0x0
    .globl __xmm@45300000000000004330000000000000

    .section .rdata,"dr",discard,__xmm@45300000000000004330000000000000
    .p2align 4, 0x0
__xmm@45300000000000004330000000000000:
    .quad 0x4330000000000000              # double 4503599627370496
    .quad 0x4530000000000000              # double 1.9342813113834067E+25
    .globl __real@3f50000000000000

    .section .rdata,"dr",discard,__real@3f50000000000000
    .p2align 3, 0x0
__real@3f50000000000000:
    .quad 0x3f50000000000000              # double 9.765625E-4
    .text
    .p2align 2
saveas_recompute:
    .seh_proc saveas_recompute
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x50,0x05,0x00,0x00   # sub rsp, 1360
    .seh_stackalloc 1360
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x48,0x05,0x00,0x00 # mov qword ptr [rsp + 1352], rax
    .byte 0x48,0x8b,0x49,0x38                  # mov rcx, qword ptr [rcx + 56]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x7e,0x40                  # lea rdi, [rsi + 64]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x46,0x38                  # movups xmmword ptr [rsi + 56], xmm0
    .byte 0x48,0x8b,0x4e,0x48                  # mov rcx, qword ptr [rsi + 72]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x46,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 72], 0
    .byte 0x48,0x8b,0x4e,0x20                  # mov rcx, qword ptr [rsi + 32]
    .byte 0x4c,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov r14, qword ptr [rip + __imp_SendMessageW]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x83,0xfb,0x07                       # cmp ebx, 7
    .byte 0x41,0x0f,0x43,0xdf                  # cmovae ebx, r15d
    .byte 0x48,0x8b,0x4e,0x28                  # mov rcx, qword ptr [rsi + 40]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x63,0xfb                       # movsxd r15, ebx
    .byte 0x48,0x8d,0x05 ; .long .L__const.saveas_recompute.exts-.-4 # lea rax, [rip + .L__const.saveas_recompute.exts]
    .byte 0x4a,0x8b,0x14,0xf8                  # mov rdx, qword ptr [rax + 8*r15]
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long ximg_encode_memory-.-4  # call ximg_encode_memory
    .byte 0x48,0x89,0x46,0x38                  # mov qword ptr [rsi + 56], rax
    .byte 0x48,0x8b,0x46,0x40                  # mov rax, qword ptr [rsi + 64]
    .byte 0x66,0x48,0x0f,0x6e,0xc0             # movq xmm0, rax
    .byte 0x66,0x0f,0x62,0x05 ; .long __xmm@00000000000000004530000043300000-.-4 # punpckldq xmm0, xmmword ptr [rip + __xmm@00000000000000004530000043300000]
    .byte 0x66,0x0f,0x5c,0x05 ; .long __xmm@45300000000000004330000000000000-.-4 # subpd xmm0, xmmword ptr [rip + __xmm@45300000000000004330000000000000]
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x15,0xc8                  # unpckhpd xmm1, xmm0
    .byte 0xf2,0x0f,0x58,0xc8                  # addsd xmm1, xmm0
    .byte 0xf2,0x0f,0x59,0x0d ; .long __real@3f50000000000000-.-4 # mulsd xmm1, qword ptr [rip + 0.0009765625]
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x44,0x89,0x74,0x24,0x20             # mov dword ptr [rsp + 32], r14d
    .byte 0xf2,0x0f,0x11,0x4c,0x24,0x28        # movsd qword ptr [rsp + 40], xmm1
    .byte 0x4c,0x8d,0x0d ; .long W_Quality_d_Estimated_Output_Size__be60c6a1-.-4 # lea r9, [rip + W_Quality_d_Estimated_Output_Size__be60c6a1]
    .byte 0x48,0x8d,0x8c,0x24,0x48,0x04,0x00,0x00 # lea rcx, [rsp + 1096]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x41,0x83,0xc7,0xfb                  # add r15d, -5
    .byte 0x41,0x83,0xff,0x01                  # cmp r15d, 1
    ja .LBB22_2
    .byte 0x4c,0x8d,0x05 ; .long W_Size_estimate_unavailable_for_th_48343dc5-.-4 # lea r8, [rip + W_Size_estimate_unavailable_for_th_48343dc5]
    .byte 0x48,0x8d,0x8c,0x24,0x48,0x04,0x00,0x00 # lea rcx, [rsp + 1096]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB22_2:
    .byte 0x48,0x8b,0x4e,0x30                  # mov rcx, qword ptr [rsi + 48]
    .byte 0x48,0x8d,0x94,0x24,0x48,0x04,0x00,0x00 # lea rdx, [rsp + 1096]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x83,0x7e,0x38,0x00             # cmp qword ptr [rsi + 56], 0
    je .LBB22_9
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB22_9
    .byte 0x83,0xfb,0x06                       # cmp ebx, 6
    je .LBB22_9
    .byte 0x48,0x8d,0xbc,0x24,0x40,0x02,0x00,0x00 # lea rdi, [rsp + 576]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0x48,0x8d,0x15 ; .long W_xqp_62c8e032-.-4 # lea rdx, [rip + W_xqp_62c8e032]
    .byte 0x4c,0x8d,0x4c,0x24,0x38             # lea r9, [rsp + 56]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetTempFileNameW-.-4 # call qword ptr [rip + __imp_GetTempFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB22_9
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB22_8
    .byte 0x48,0x8b,0x4e,0x38                  # mov rcx, qword ptr [rsi + 56]
    .byte 0x4c,0x8b,0x46,0x40                  # mov r8, qword ptr [rsi + 64]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0x46,0x48                  # mov qword ptr [rsi + 72], rax
.LBB22_8:
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB22_9:
    .byte 0x48,0x8b,0x84,0x24,0x48,0x05,0x00,0x00 # mov rax, qword ptr [rsp + 1352]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB22_11
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x50,0x05,0x00,0x00   # add rsp, 1360
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB22_11:
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x05,0x00,0x00 # mov rcx, qword ptr [rsp + 1352]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_compare(owner, paths, count)
    .def xui_dlg_compare; .scl 2; .type 32; .endef
    .globl xui_dlg_compare
    .p2align 2
xui_dlg_compare:
    .seh_proc xui_dlg_compare
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x38,0x01,0x00,0x00   # sub rsp, 312
    .seh_stackalloc 312
    .byte 0x0f,0x29,0xb4,0x24,0x20,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 288], xmm6
    .seh_savexmm xmm6, 288
    .seh_endprologue
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x48,0x89,0x54,0x24,0x78             # mov qword ptr [rsp + 120], rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x18,0x01,0x00,0x00 # mov qword ptr [rsp + 280], rax
    .byte 0x41,0x83,0xf8,0x04                  # cmp r8d, 4
    .byte 0x41,0xbc,0x04,0x00,0x00,0x00        # mov r12d, 4
    .byte 0x45,0x0f,0x4c,0xe0                  # cmovl r12d, r8d
    .byte 0x48,0x8d,0x1d ; .long W_xImgCompareDlg_57f73e3d-.-4 # lea rbx, [rip + W_xImgCompareDlg_57f73e3d]
    .byte 0x48,0x8d,0x15 ; .long compare_proc-.-4 # lea rdx, [rip + compare_proc]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x01             # mov byte ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x40,0x68,0x01,0x00,0x00 # mov dword ptr [rsp + 64], 360
    .byte 0xc7,0x44,0x24,0x38,0x08,0x02,0x00,0x00 # mov dword ptr [rsp + 56], 520
    .byte 0xc7,0x44,0x24,0x30,0xd0,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 720
    .byte 0xc7,0x44,0x24,0x28,0xc4,0x04,0x00,0x00 # mov dword ptr [rsp + 40], 1220
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x05 ; .long W_Compare_Images_Side_by_Side_Sync_35fe5a04-.-4 # lea r8, [rip + W_Compare_Images_Side_by_Side_Sync_35fe5a04]
    .byte 0x48,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], rsi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0xcf,0x00        # mov r9d, 13565952
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x00,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 256], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm6
    .byte 0x48,0xc7,0x84,0x24,0x10,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 272], 0
    .byte 0x44,0x89,0xa4,0x24,0xe0,0x00,0x00,0x00 # mov dword ptr [rsp + 224], r12d
    .byte 0x4c,0x8b,0x2d ; .long __imp_SetWindowLongPtrW-.-4 # mov r13, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea r8, [rsp + 128]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2c,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 300
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xb4,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 180
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Synchronize_Zoom_Pan_6af37539-.-4 # lea r8, [rip + W_Synchronize_Zoom_Pan_6af37539]
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateWindowExW-.-4 # mov rsi, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xbc,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], r15
    .byte 0x49,0x89,0xff                       # mov r15, rdi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2d,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 301
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 200
    .byte 0x4c,0x8d,0x05 ; .long W_Fit_All_6e4e841e-.-4 # lea r8, [rip + W_Fit_All_6e4e841e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2e,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 302
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x48,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 72
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0x10,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 272
    .byte 0x4c,0x8d,0x05 ; .long W_100_All_672353b6-.-4 # lea r8, [rip + W_100_All_672353b6]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2f,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 303
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0x60,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 352
    .byte 0x4c,0x8d,0x05 ; .long W_Zoom_253c65b0-.-4 # lea r8, [rip + W_Zoom_253c65b0]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x30,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 304
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0xc7,0x44,0x24,0x20,0xa8,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 424
    .byte 0x4c,0x8d,0x05 ; .long W_Zoom_1805b519-.-4 # lea r8, [rip + W_Zoom_1805b519]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB23_7
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x49,0x89,0xf5                       # mov r13, rsi
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0xf7,0xde                       # neg rsi
    .byte 0x41,0xbc,0xf4,0x01,0x00,0x00        # mov r12d, 500
    .byte 0x48,0x8b,0x7c,0x24,0x78             # mov rdi, qword ptr [rsp + 120]
.LBB23_2:  # inner loop
    .byte 0x4a,0x8b,0x8c,0xe7,0x60,0xf0,0xff,0xff # mov rcx, qword ptr [rdi + 8*r12 - 4000]
    .byte 0x4a,0x89,0x8c,0xe4,0x58,0xf1,0xff,0xff # mov qword ptr [rsp + 8*r12 - 3752], rcx
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4a,0x89,0xac,0xe4,0x00,0xf1,0xff,0xff # mov qword ptr [rsp + 8*r12 - 3840], rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x4c,0x89,0x64,0x24,0x48             # mov qword ptr [rsp + 72], r12
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 68
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_BUTTON_474b80ab-.-4 # lea rdx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Delete_92e9fb98-.-4 # lea r8, [rip + W_Delete_92e9fb98]
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4a,0x89,0xac,0xe4,0x20,0xf1,0xff,0xff # mov qword ptr [rsp + 8*r12 - 3808], rbp
    .byte 0x45,0x8d,0x44,0x24,0x64             # lea r8d, [r12 + 100]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xui_canvas_create-.-4   # call xui_canvas_create
    .byte 0x4a,0x89,0x84,0xe4,0xe0,0xf0,0xff,0xff # mov qword ptr [rsp + 8*r12 - 3872], rax
    .byte 0x4a,0x8d,0x04,0x26                  # lea rax, [rsi + r12]
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x48,0x3d,0xf4,0x01,0x00,0x00        # cmp rax, 500
    jne .LBB23_2
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long compare_layout-.-4      # call compare_layout
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x4c,0x8b,0x64,0x24,0x68             # mov r12, qword ptr [rsp + 104]
    .byte 0x4c,0x8b,0x7c,0x24,0x70             # mov r15, qword ptr [rsp + 112]
    jmp .LBB23_4
.LBB23_6:
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x49,0x39,0xf7                       # cmp r15, rsi
    je .LBB23_8
.LBB23_4:  # inner loop
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x8b,0x0c,0xf7                  # mov rcx, qword ptr [rdi + 8*rsi]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB23_6
    .byte 0x48,0x8b,0x8c,0xf4,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 8*rsi + 128]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB23_6
.LBB23_7:
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long compare_layout-.-4      # call compare_layout
    .byte 0x4c,0x8b,0x64,0x24,0x68             # mov r12, qword ptr [rsp + 104]
.LBB23_8:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x84,0x24,0x18,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 280]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB23_10
    .byte 0x0f,0x28,0xb4,0x24,0x20,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 288]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x01,0x00,0x00   # add rsp, 312
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB23_10:
    .byte 0x48,0x8b,0x8c,0x24,0x18,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 280]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# compare_proc(hwnd, msg, wp, lp)
    .def compare_proc; .scl 3; .type 32; .endef
    .globl __real@3fe999999999999a

    .section .rdata,"dr",discard,__real@3fe999999999999a
    .p2align 3, 0x0
__real@3fe999999999999a:
    .quad 0x3fe999999999999a              # double 0.80000000000000004
    .globl __real@3ff4000000000000

    .section .rdata,"dr",discard,__real@3ff4000000000000
    .p2align 3, 0x0
__real@3ff4000000000000:
    .quad 0x3ff4000000000000              # double 1.25
    .text
    .p2align 2
compare_proc:
    .seh_proc compare_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .byte 0x0f,0x29,0x74,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm6
    .seh_savexmm xmm6, 80
    .seh_endprologue
    .byte 0x4d,0x89,0xce                       # mov r14, r9
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x40             # lea r9, [rsp + 64]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB24_2
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    jmp .LBB24_38
.LBB24_2:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB24_4
    .byte 0x48,0x8d,0x7c,0x24,0x30             # lea rdi, [rsp + 48]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB24_38
.LBB24_4:
    .byte 0x83,0xfd,0x05                       # cmp ebp, 5
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB24_6
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long compare_layout-.-4      # call compare_layout
.LBB24_37:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB24_38:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB24_43
    .byte 0x0f,0x28,0x74,0x24,0x50             # movaps xmm6, xmmword ptr [rsp + 80]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB24_6:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x0f,0x80,0x00,0x00        # cmp ebp, 32783
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB24_15
    .byte 0x80,0x7f,0x70,0x00                  # cmp byte ptr [rdi + 112], 0
    jne .LBB24_41
    .byte 0x48,0x8b,0x4f,0x68                  # mov rcx, qword ptr [rdi + 104]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    jne .LBB24_41
    .byte 0xc6,0x47,0x70,0x01                  # mov byte ptr [rdi + 112], 1
    .byte 0x48,0x8d,0x54,0x24,0x30             # lea rdx, [rsp + 48]
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0x4c,0x8d,0x4c,0x24,0x20             # lea r9, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_canvas_get_view-.-4 # call xui_canvas_get_view
    .byte 0x8b,0x47,0x60                       # mov eax, dword ptr [rdi + 96]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB24_14
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB24_11
.LBB24_13:
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    jge .LBB24_14
.LBB24_11:  # inner loop
    .byte 0x48,0x8b,0x0c,0xdf                  # mov rcx, qword ptr [rdi + 8*rbx]
    .byte 0x48,0x39,0xf1                       # cmp rcx, rsi
    je .LBB24_13
    .byte 0xf2,0x0f,0x10,0x5c,0x24,0x20        # movsd xmm3, qword ptr [rsp + 32]
    .byte 0xf2,0x0f,0x10,0x54,0x24,0x28        # movsd xmm2, qword ptr [rsp + 40]
    .byte 0xf2,0x0f,0x10,0x4c,0x24,0x30        # movsd xmm1, qword ptr [rsp + 48]
    .byte 0xe8 ; .long xui_canvas_sync_view-.-4 # call xui_canvas_sync_view
    .byte 0x8b,0x47,0x60                       # mov eax, dword ptr [rdi + 96]
    jmp .LBB24_13
.LBB24_15:
    .byte 0x81,0xfd,0x00,0x01,0x00,0x00        # cmp ebp, 256
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x83,0xfe,0x1b                  # cmp rsi, 27
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB24_17
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB24_37
.LBB24_17:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB24_41
    .byte 0x44,0x0f,0xb7,0xfe                  # movzx r15d, si
    .byte 0x41,0x8d,0x87,0xd3,0xfe,0xff,0xff   # lea eax, [r15 - 301]
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    ja .LBB24_32
    .byte 0x48,0x8d,0x0d ; .long .LJTI24_0-.-4 # lea rcx, [rip + .LJTI24_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB24_29:
    .byte 0x83,0x7f,0x60,0x00                  # cmp dword ptr [rdi + 96], 0
    jle .LBB24_41
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB24_31:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0xe8 ; .long xui_canvas_fit-.-4      # call xui_canvas_fit
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x47,0x60                  # movsxd rax, dword ptr [rdi + 96]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jl .LBB24_31
    jmp .LBB24_41
.LBB24_14:
    .byte 0xc6,0x47,0x70,0x00                  # mov byte ptr [rdi + 112], 0
    jmp .LBB24_37
.LBB24_23:
    .byte 0x83,0x7f,0x60,0x00                  # cmp dword ptr [rdi + 96], 0
    jle .LBB24_41
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0xf2,0x0f,0x10,0x35 ; .long __real@3ff4000000000000-.-4 # movsd xmm6, qword ptr [rip + 1.25]
.LBB24_25:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0x0f,0x28,0xce                       # movaps xmm1, xmm6
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x47,0x60                  # movsxd rax, dword ptr [rdi + 96]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jl .LBB24_25
    jmp .LBB24_41
.LBB24_20:
    .byte 0x83,0x7f,0x60,0x00                  # cmp dword ptr [rdi + 96], 0
    jle .LBB24_41
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0xf2,0x0f,0x10,0x35 ; .long __real@3fe999999999999a-.-4 # movsd xmm6, qword ptr [rip + 0.8]
.LBB24_22:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0x0f,0x28,0xce                       # movaps xmm1, xmm6
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x47,0x60                  # movsxd rax, dword ptr [rdi + 96]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jl .LBB24_22
    jmp .LBB24_41
.LBB24_26:
    .byte 0x83,0x7f,0x60,0x00                  # cmp dword ptr [rdi + 96], 0
    jle .LBB24_41
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB24_28:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0xe8 ; .long xui_canvas_actual_size-.-4 # call xui_canvas_actual_size
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x47,0x60                  # movsxd rax, dword ptr [rdi + 96]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jl .LBB24_28
    jmp .LBB24_41
.LBB24_32:
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x25,0xfc,0xff,0x00,0x00             # and eax, 65532
    .byte 0x3d,0xf4,0x01,0x00,0x00             # cmp eax, 500
    jne .LBB24_41
    .byte 0x41,0x81,0xc7,0x0c,0xfe,0xff,0xff   # add r15d, -500
    .byte 0x44,0x3b,0x7f,0x60                  # cmp r15d, dword ptr [rdi + 96]
    jge .LBB24_41
    .byte 0x48,0x8d,0x15 ; .long W_Delete_this_image_e333031c-.-4 # lea rdx, [rip + W_Delete_this_image_e333031c]
    .byte 0x4c,0x8d,0x05 ; .long W_Cull_Image_45d927b0-.-4 # lea r8, [rip + W_Cull_Image_45d927b0]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb9,0x34,0x00,0x00,0x00        # mov r9d, 52
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB24_41
    .byte 0x45,0x89,0xff                       # mov r15d, r15d
    .byte 0x4a,0x8b,0x4c,0xff,0x78             # mov rcx, qword ptr [rdi + 8*r15 + 120]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_36
    .byte 0x4a,0x8b,0x4c,0xff,0x78             # mov rcx, qword ptr [rdi + 8*r15 + 120]
    .byte 0xe8 ; .long xdb_remove-.-4          # call xdb_remove
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
.LBB24_41:
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB24_43
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0x0f,0x28,0x74,0x24,0x50             # movaps xmm6, xmmword ptr [rsp + 80]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB24_36:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_delete_this_image_1cb51a9c-.-4 # lea rdx, [rip + W_Could_not_delete_this_image_1cb51a9c]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    jmp .LBB24_37
.LBB24_43:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI24_0:
    .long .LBB24_29-.LJTI24_0
    .long .LBB24_26-.LJTI24_0
    .long .LBB24_23-.LJTI24_0
    .long .LBB24_20-.LJTI24_0
    .text
    .seh_endproc

# compare_layout(hwnd, st)
    .def compare_layout; .scl 3; .type 32; .endef
    .p2align 2
compare_layout:
    .seh_proc compare_layout
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x83,0x7a,0x60,0x00                  # cmp dword ptr [rdx + 96], 0
    jle .LBB25_12
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x8d,0x54,0x24,0x50             # lea rdx, [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x4e,0x60                       # mov ecx, dword ptr [rsi + 96]
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0x41,0x0f,0x9d,0xc1                  # setge r9b
    .byte 0x41,0xff,0xc1                       # inc r9d
    .byte 0x8b,0x44,0x24,0x58                  # mov eax, dword ptr [rsp + 88]
    .byte 0x44,0x8b,0x44,0x24,0x5c             # mov r8d, dword ptr [rsp + 92]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x44,0x89,0x4c,0x24,0x38             # mov dword ptr [rsp + 56], r9d
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x41,0x83,0xc0,0xcc                  # add r8d, -52
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    jl .LBB25_3
    .byte 0x44,0x89,0xc2                       # mov edx, r8d
    .byte 0xc1,0xea,0x1f                       # shr edx, 31
    .byte 0x44,0x01,0xc2                       # add edx, r8d
    .byte 0xd1,0xfa                            # sar edx
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
.LBB25_3:
    .byte 0x83,0xf8,0x79                       # cmp eax, 121
    .byte 0x41,0xbd,0x78,0x00,0x00,0x00        # mov r13d, 120
    .byte 0x44,0x0f,0x4d,0xe8                  # cmovge r13d, eax
    .byte 0x41,0x83,0xf8,0x51                  # cmp r8d, 81
    .byte 0xbf,0x50,0x00,0x00,0x00             # mov edi, 80
    .byte 0x41,0x0f,0x4d,0xf8                  # cmovge edi, r8d
    .byte 0x85,0xc9                            # test ecx, ecx
    jle .LBB25_12
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0x0f,0x9d,0xc3                       # setge bl
    .byte 0xff,0x4c,0x24,0x38                  # dec dword ptr [rsp + 56]
    .byte 0x41,0x8d,0x45,0xa8                  # lea eax, [r13 - 88]
    .byte 0x89,0x44,0x24,0x44                  # mov dword ptr [rsp + 68], eax
    .byte 0x41,0x8d,0x45,0xbc                  # lea eax, [r13 - 68]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x8d,0x47,0xe0                       # lea eax, [rdi - 32]
    .byte 0x89,0x44,0x24,0x40                  # mov dword ptr [rsp + 64], eax
    .byte 0x41,0x8d,0x45,0xf4                  # lea eax, [r13 - 12]
    .byte 0x89,0x44,0x24,0x3c                  # mov dword ptr [rsp + 60], eax
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8b,0x25 ; .long __imp_MoveWindow-.-4 # mov r12, qword ptr [rip + __imp_MoveWindow]
    jmp .LBB25_5
.LBB25_11:
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x46,0x60                  # movsxd rax, dword ptr [rsi + 96]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jge .LBB25_12
.LBB25_5:  # inner loop
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x41,0x89,0xc6                       # mov r14d, eax
    .byte 0x45,0x21,0xfe                       # and r14d, r15d
    .byte 0x44,0x89,0xfd                       # mov ebp, r15d
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0xd3,0xed                            # shr ebp, cl
    .byte 0x45,0x0f,0xaf,0xf5                  # imul r14d, r13d
    .byte 0x0f,0xaf,0xef                       # imul ebp, edi
    .byte 0x4a,0x8b,0x4c,0xfe,0x20             # mov rcx, qword ptr [rsi + 8*r15 + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB25_7
    .byte 0x44,0x8d,0x45,0x2c                  # lea r8d, [rbp + 44]
    .byte 0x41,0x8d,0x56,0x0c                  # lea edx, [r14 + 12]
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0xc7,0x44,0x24,0x20,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 20
    .byte 0x44,0x8b,0x4c,0x24,0x44             # mov r9d, dword ptr [rsp + 68]
    .byte 0x41,0xff,0xd4                       # call r12
.LBB25_7:
    .byte 0x4a,0x8b,0x4c,0xfe,0x40             # mov rcx, qword ptr [rsi + 8*r15 + 64]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB25_9
    .byte 0x44,0x8d,0x45,0x2a                  # lea r8d, [rbp + 42]
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x42,0x8d,0x14,0x30                  # lea edx, [rax + r14]
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0xc7,0x44,0x24,0x20,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 22
    .byte 0x41,0xb9,0x44,0x00,0x00,0x00        # mov r9d, 68
    .byte 0x41,0xff,0xd4                       # call r12
.LBB25_9:
    .byte 0x4a,0x8b,0x0c,0xfe                  # mov rcx, qword ptr [rsi + 8*r15]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB25_11
    .byte 0x83,0xc5,0x44                       # add ebp, 68
    .byte 0x41,0x83,0xc6,0x0c                  # add r14d, 12
    .byte 0x8b,0x44,0x24,0x40                  # mov eax, dword ptr [rsp + 64]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x44,0x8b,0x4c,0x24,0x3c             # mov r9d, dword ptr [rsp + 60]
    .byte 0x41,0xff,0xd4                       # call r12
    jmp .LBB25_11
.LBB25_12:
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB25_14
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB25_14:
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_slideshow(owner, paths, count)
    .def xui_dlg_slideshow; .scl 2; .type 32; .endef
    .globl xui_dlg_slideshow
    .p2align 2
xui_dlg_slideshow:
    .seh_proc xui_dlg_slideshow
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x28,0x04,0x00,0x00   # sub rsp, 1064
    .seh_stackalloc 1064
    .byte 0x0f,0x29,0xb4,0x24,0x10,0x04,0x00,0x00 # movaps xmmword ptr [rsp + 1040], xmm6
    .seh_savexmm xmm6, 1040
    .seh_endprologue
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x08,0x04,0x00,0x00 # mov qword ptr [rsp + 1032], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgSlideDlg_c3e635e8-.-4 # lea rdi, [rip + W_xImgSlideDlg_c3e635e8]
    .byte 0x48,0x8d,0x15 ; .long slide_proc-.-4 # lea rdx, [rip + slide_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 240
    .byte 0xc7,0x44,0x24,0x28,0x1e,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 542
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Musical_Slideshow_156_Transition_0a367e68-.-4 # lea r8, [rip + W_Musical_Slideshow_156_Transition_0a367e68]
    .byte 0x48,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], rsi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x01,0x00,0x00 # lea rcx, [rsp + 368]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x41,0xb8,0x98,0x02,0x00,0x00        # mov r8d, 664
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x89,0xb4,0x24,0x68,0x01,0x00,0x00 # mov qword ptr [rsp + 360], r14
    .byte 0x89,0xac,0x24,0x70,0x01,0x00,0x00   # mov dword ptr [rsp + 368], ebp
    .byte 0x4c,0x8d,0x84,0x24,0x68,0x01,0x00,0x00 # lea r8, [rsp + 360]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 260
    .byte 0xc7,0x44,0x24,0x28,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 16
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Transition_Effect_156_available_08254703-.-4 # lea r8, [rip + W_Transition_Effect_156_available_08254703]
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateWindowExW-.-4 # mov rsi, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 56], 260
    .byte 0xc7,0x44,0x24,0x30,0xfe,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 510
    .byte 0xc7,0x44,0x24,0x28,0x26,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 38
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xb4,0x24,0xe8,0x03,0x00,0x00 # mov qword ptr [rsp + 1000], r14
    .byte 0xe8 ; .long xslide_get_transition_count-.-4 # call xslide_get_transition_count
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB26_3
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x4c,0x8d,0x35 ; .long W_03d_s_s_0f53097d-.-4 # lea r14, [rip + W_03d_s_s_0f53097d]
    .byte 0x4c,0x8d,0x7c,0x24,0x68             # lea r15, [rsp + 104]
.LBB26_2:  # inner loop
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0xe8 ; .long xslide_get_transition-.-4 # call xslide_get_transition
    .byte 0x48,0x8b,0x48,0x08                  # mov rcx, qword ptr [rax + 8]
    .byte 0x48,0x8b,0x50,0x10                  # mov rdx, qword ptr [rax + 16]
    .byte 0x8b,0x00                            # mov eax, dword ptr [rax]
    .byte 0x48,0x89,0x4c,0x24,0x30             # mov qword ptr [rsp + 48], rcx
    .byte 0x48,0x89,0x54,0x24,0x28             # mov qword ptr [rsp + 40], rdx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 1000]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0xff,0xc3                            # inc ebx
    .byte 0x39,0xdd                            # cmp ebp, ebx
    jne .LBB26_2
.LBB26_3:
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 1000]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xca,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 202
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x18,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 280
    .byte 0xc7,0x44,0x24,0x28,0x4a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 74
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Randomize_across_all_156_transit_169fb79e-.-4 # lea r8, [rip + W_Randomize_across_all_156_transit_169fb79e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x89,0xb4,0x24,0xf0,0x03,0x00,0x00 # mov qword ptr [rsp + 1008], r14
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x4c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 76
    .byte 0xc7,0x44,0x24,0x20,0x40,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 320
    .byte 0x4c,0x8d,0x35 ; .long W_STATIC_65e68c48-.-4 # lea r14, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Interval_sec_46d1569f-.-4 # lea r8, [rip + W_Interval_sec_46d1569f]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcb,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 203
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 55
    .byte 0xc7,0x44,0x24,0x28,0x49,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 73
    .byte 0xc7,0x44,0x24,0x20,0xa4,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 420
    .byte 0x4c,0x8d,0x3d ; .long W_EDIT_dadb7f0d-.-4 # lea r15, [rip + W_EDIT_dadb7f0d]
    .byte 0x4c,0x8d,0x05 ; .long W_4_abe17a55-.-4 # lea r8, [rip + W_4_abe17a55]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xa4,0x24,0xf8,0x03,0x00,0x00 # mov qword ptr [rsp + 1016], r12
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x18,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 280
    .byte 0xc7,0x44,0x24,0x28,0x72,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 114
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Background_Music_MP3_WMA_WAV_f93a54a4-.-4 # lea r8, [rip + W_Background_Music_MP3_WMA_WAV_f93a54a4]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcc,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 204
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x9f,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 415
    .byte 0xc7,0x44,0x24,0x28,0x8a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 138
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xb4,0x24,0x00,0x04,0x00,0x00 # mov qword ptr [rsp + 1024], r14
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2d,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 301
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0x56,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 86
    .byte 0xc7,0x44,0x24,0x28,0x89,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 137
    .byte 0xc7,0x44,0x24,0x20,0xb8,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 440
    .byte 0x4c,0x8d,0x05 ; .long W_Browse_ed858301-.-4 # lea r8, [rip + W_Browse_ed858301]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x7d,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 125
    .byte 0xc7,0x44,0x24,0x28,0xc0,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 192
    .byte 0xc7,0x44,0x24,0x20,0x36,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 310
    .byte 0x4c,0x8d,0x05 ; .long W_Start_Slideshow_aac5213c-.-4 # lea r8, [rip + W_Start_Slideshow_aac5213c]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0xc0,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 192
    .byte 0xc7,0x44,0x24,0x20,0xbc,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 444
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x84,0x24,0x08,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1032]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB26_5
    .byte 0x0f,0x28,0xb4,0x24,0x10,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1040]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x28,0x04,0x00,0x00   # add rsp, 1064
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB26_5:
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1032]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# slide_proc(hwnd, msg, wp, lp)
    .def slide_proc; .scl 3; .type 32; .endef
    .globl __real@407a900000000000

    .section .rdata,"dr",discard,__real@407a900000000000
    .p2align 3, 0x0
__real@407a900000000000:
    .quad 0x407a900000000000              # double 425
    .globl __real@3ff0000000000000

    .section .rdata,"dr",discard,__real@3ff0000000000000
    .p2align 3, 0x0
__real@3ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .globl __xmm@3ff00000000000003ff0000000000000

    .section .rdata,"dr",discard,__xmm@3ff00000000000003ff0000000000000
    .p2align 4, 0x0
__xmm@3ff00000000000003ff0000000000000:
    .quad 0x3ff0000000000000              # double 1
    .quad 0x3ff0000000000000              # double 1
    .text
    .p2align 2
slide_proc:
    .seh_proc slide_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x58,0x03,0x00,0x00   # sub rsp, 856
    .seh_stackalloc 856
    .byte 0x66,0x0f,0x29,0xbc,0x24,0x40,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 832], xmm7
    .seh_savexmm xmm7, 832
    .byte 0x66,0x0f,0x7f,0xb4,0x24,0x30,0x03,0x00,0x00 # movdqa xmmword ptr [rsp + 816], xmm6
    .seh_savexmm xmm6, 816
    .seh_endprologue
    .byte 0x4d,0x89,0xce                       # mov r14, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x03,0x00,0x00 # mov qword ptr [rsp + 808], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x78,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 120], 0
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_2
    .byte 0x80,0x7f,0x70,0x00                  # cmp byte ptr [rdi + 112], 0
    jne .LBB27_4
.LBB27_2:
    .byte 0x4c,0x8d,0x4c,0x24,0x78             # lea r9, [rsp + 120]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB27_4
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    jmp .LBB27_81
.LBB27_4:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_26
    .byte 0x80,0x7f,0x70,0x01                  # cmp byte ptr [rdi + 112], 1
    jne .LBB27_80
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x6c,0x24,0x68             # lea rbp, [rsp + 104]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x7c,0x24,0x70             # mov r15, qword ptr [rsp + 112]
    .byte 0x66,0x49,0x0f,0x6e,0xf7             # movq xmm6, r15
    .byte 0x66,0x0f,0x70,0xc6,0x55             # pshufd xmm0, xmm6, 85
    .byte 0x66,0x41,0x0f,0x7e,0xc5             # movd r13d, xmm0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x83,0x7f,0x18,0x00             # cmp qword ptr [rdi + 24], 0
    je .LBB27_65
    .byte 0x8b,0x4f,0x60                       # mov ecx, dword ptr [rdi + 96]
    .byte 0xe8 ; .long xslide_get_transition-.-4 # call xslide_get_transition
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0xf2,0x0f,0x10,0x47,0x68             # movsd xmm0, qword ptr [rdi + 104]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3ff0000000000000-.-4 # movsd xmm1, qword ptr [rip + 1]
    .byte 0x66,0x0f,0x2e,0xc8                  # ucomisd xmm1, xmm0
    .byte 0x48,0x89,0x5c,0x24,0x60             # mov qword ptr [rsp + 96], rbx
    jbe .LBB27_62
    .byte 0x48,0x83,0x7f,0x30,0x00             # cmp qword ptr [rdi + 48], 0
    je .LBB27_11
    .byte 0x44,0x39,0x7f,0x50                  # cmp dword ptr [rdi + 80], r15d
    jne .LBB27_11
    .byte 0x44,0x39,0x6f,0x54                  # cmp dword ptr [rdi + 84], r13d
    je .LBB27_25
.LBB27_11:
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_13:
    .byte 0x48,0xc7,0x47,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 32], 0
    .byte 0x48,0xc7,0x47,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 56], 0
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_15:
    .byte 0x4c,0x8d,0x4f,0x38                  # lea r9, [rdi + 56]
    .byte 0x48,0xc7,0x47,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 40], 0
    .byte 0x48,0xc7,0x47,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 64], 0
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_17
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x8d,0x4f,0x38                  # lea r9, [rdi + 56]
.LBB27_17:
    .byte 0x48,0xc7,0x47,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 48], 0
    .byte 0x48,0xc7,0x47,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 72], 0
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x3c,0x01,0x00,0x00 # movupd xmmword ptr [rsp + 316], xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x30,0x01,0x00,0x00 # movupd xmmword ptr [rsp + 304], xmm0
    .byte 0xc7,0x84,0x24,0x20,0x01,0x00,0x00,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 288], 40
    .byte 0x44,0x89,0xbc,0x24,0x24,0x01,0x00,0x00 # mov dword ptr [rsp + 292], r15d
    .byte 0x44,0x89,0xe8                       # mov eax, r13d
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x89,0x84,0x24,0x28,0x01,0x00,0x00   # mov dword ptr [rsp + 296], eax
    .byte 0xc7,0x84,0x24,0x2c,0x01,0x00,0x00,0x01,0x00,0x20,0x00 # mov dword ptr [rsp + 300], 2097153
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x48,0x89,0x47,0x20                  # mov qword ptr [rdi + 32], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_57
    .byte 0xf3,0x0f,0xe6,0xfe                  # cvtdq2pd xmm7, xmm6
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x44,0x89,0x6c,0x24,0x20             # mov dword ptr [rsp + 32], r13d
    .byte 0xc7,0x44,0x24,0x28,0x42,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 66
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xff,0x15 ; .long __imp_PatBlt-.-4   # call qword ptr [rip + __imp_PatBlt]
    .byte 0x48,0x8b,0x57,0x10                  # mov rdx, qword ptr [rdi + 16]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB27_20
    .byte 0xf3,0x0f,0xe6,0x02                  # cvtdq2pd xmm0, qword ptr [rdx]
    .byte 0x66,0x0f,0x28,0xcf                  # movapd xmm1, xmm7
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xd9                  # movapd xmm3, xmm1
    .byte 0xf2,0x0f,0xc2,0xd9,0x03             # cmpunordsd xmm3, xmm1
    .byte 0x66,0x0f,0x28,0xe3                  # movapd xmm4, xmm3
    .byte 0x66,0x0f,0x54,0xe2                  # andpd xmm4, xmm2
    .byte 0xf2,0x0f,0x5d,0xd1                  # minsd xmm2, xmm1
    .byte 0x66,0x0f,0x55,0xda                  # andnpd xmm3, xmm2
    .byte 0x66,0x0f,0x56,0xdc                  # orpd xmm3, xmm4
    .byte 0x66,0x0f,0x14,0xdb                  # unpcklpd xmm3, xmm3
    .byte 0x66,0x0f,0x59,0xd8                  # mulpd xmm3, xmm0
    .byte 0x66,0x0f,0x5f,0x1d ; .long __xmm@3ff00000000000003ff0000000000000-.-4 # maxpd xmm3, xmmword ptr [rip + __xmm@3ff00000000000003ff0000000000000]
    .byte 0xf2,0x0f,0x2c,0xc3                  # cvttsd2si eax, xmm3
    .byte 0x66,0x0f,0x15,0xdb                  # unpckhpd xmm3, xmm3
    .byte 0xf2,0x0f,0x2c,0xcb                  # cvttsd2si ecx, xmm3
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xc1                       # add r9d, r8d
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x45,0x89,0xfa                       # mov r10d, r15d
    .byte 0x41,0x29,0xc2                       # sub r10d, eax
    .byte 0x45,0x89,0xd0                       # mov r8d, r10d
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x45,0x01,0xd0                       # add r8d, r10d
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
.LBB27_20:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x8d,0x4f,0x40                  # lea r9, [rdi + 64]
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x48,0x89,0x47,0x28                  # mov qword ptr [rdi + 40], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_55
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x44,0x89,0x6c,0x24,0x20             # mov dword ptr [rsp + 32], r13d
    .byte 0xc7,0x44,0x24,0x28,0x42,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 66
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xff,0x15 ; .long __imp_PatBlt-.-4   # call qword ptr [rip + __imp_PatBlt]
    .byte 0x48,0x8b,0x57,0x18                  # mov rdx, qword ptr [rdi + 24]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB27_23
    .byte 0xf3,0x0f,0xe6,0x02                  # cvtdq2pd xmm0, qword ptr [rdx]
    .byte 0x66,0x0f,0x5e,0xf8                  # divpd xmm7, xmm0
    .byte 0x66,0x0f,0x28,0xcf                  # movapd xmm1, xmm7
    .byte 0x66,0x0f,0x15,0xcf                  # unpckhpd xmm1, xmm7
    .byte 0x66,0x0f,0x28,0xd7                  # movapd xmm2, xmm7
    .byte 0xf2,0x0f,0xc2,0xd7,0x03             # cmpunordsd xmm2, xmm7
    .byte 0x66,0x0f,0x28,0xda                  # movapd xmm3, xmm2
    .byte 0x66,0x0f,0x54,0xd9                  # andpd xmm3, xmm1
    .byte 0xf2,0x0f,0x5d,0xcf                  # minsd xmm1, xmm7
    .byte 0x66,0x0f,0x55,0xd1                  # andnpd xmm2, xmm1
    .byte 0x66,0x0f,0x56,0xd3                  # orpd xmm2, xmm3
    .byte 0x66,0x0f,0x14,0xd2                  # unpcklpd xmm2, xmm2
    .byte 0x66,0x0f,0x59,0xd0                  # mulpd xmm2, xmm0
    .byte 0x66,0x0f,0x5f,0x15 ; .long __xmm@3ff00000000000003ff0000000000000-.-4 # maxpd xmm2, xmmword ptr [rip + __xmm@3ff00000000000003ff0000000000000]
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x66,0x0f,0x15,0xd2                  # unpckhpd xmm2, xmm2
    .byte 0xf2,0x0f,0x2c,0xca                  # cvttsd2si ecx, xmm2
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xc1                       # add r9d, r8d
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x45,0x89,0xfa                       # mov r10d, r15d
    .byte 0x41,0x29,0xc2                       # sub r10d, eax
    .byte 0x45,0x89,0xd0                       # mov r8d, r10d
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x45,0x01,0xd0                       # add r8d, r10d
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
.LBB27_23:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x49,0x83,0xc1,0x48                  # add r9, 72
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x48,0x89,0x47,0x30                  # mov qword ptr [rdi + 48], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_55
    .byte 0xff,0x15 ; .long __imp_GdiFlush-.-4 # call qword ptr [rip + __imp_GdiFlush]
    .byte 0x66,0x0f,0xd6,0x77,0x50             # movq qword ptr [rdi + 80], xmm6
    .byte 0xf2,0x0f,0x10,0x47,0x68             # movsd xmm0, qword ptr [rdi + 104]
.LBB27_25:
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x4c,0x8b,0x4f,0x48                  # mov r9, qword ptr [rdi + 72]
    .byte 0x48,0x8b,0x57,0x38                  # mov rdx, qword ptr [rdi + 56]
    .byte 0x4c,0x8b,0x47,0x40                  # mov r8, qword ptr [rdi + 64]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x30        # movsd qword ptr [rsp + 48], xmm0
    .byte 0x44,0x89,0x6c,0x24,0x28             # mov dword ptr [rsp + 40], r13d
    .byte 0x44,0x89,0x7c,0x24,0x20             # mov dword ptr [rsp + 32], r15d
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0x48,0x8b,0x57,0x30                  # mov rdx, qword ptr [rdi + 48]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    jmp .LBB27_64
.LBB27_26:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB27_30
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB27_29
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x80,0x7f,0x70,0x00                  # cmp byte ptr [rdi + 112], 0
    jne .LBB27_81
.LBB27_29:
    .byte 0x48,0x8d,0xbc,0x24,0x20,0x01,0x00,0x00 # lea rdi, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB27_81
.LBB27_30:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x81,0xfd,0x13,0x01,0x00,0x00        # cmp ebp, 275
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_36
    .byte 0x80,0x7f,0x70,0x01                  # cmp byte ptr [rdi + 112], 1
    jne .LBB27_80
    .byte 0x48,0x83,0xfb,0x02                  # cmp rbx, 2
    je .LBB27_68
    .byte 0x48,0x83,0xfb,0x01                  # cmp rbx, 1
    jne .LBB27_71
    .byte 0x80,0x7f,0x71,0x00                  # cmp byte ptr [rdi + 113], 0
    jne .LBB27_71
    jmp .LBB27_72
.LBB27_36:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x81,0xfd,0x00,0x01,0x00,0x00        # cmp ebp, 256
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_41
    .byte 0x80,0x7f,0x70,0x01                  # cmp byte ptr [rdi + 112], 1
    jne .LBB27_80
    .byte 0x48,0x8d,0x43,0xe5                  # lea rax, [rbx - 27]
    .byte 0x48,0x83,0xf8,0x0c                  # cmp rax, 12
    ja .LBB27_80
    .byte 0x48,0x8d,0x0d ; .long .LJTI27_0-.-4 # lea rcx, [rip + .LJTI27_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB27_40:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB27_81
.LBB27_41:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_47
    .byte 0x66,0x83,0xfb,0x01                  # cmp bx, 1
    je .LBB27_74
    .byte 0x0f,0xb7,0xc3                       # movzx eax, bx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB27_73
    .byte 0x3d,0x2d,0x01,0x00,0x00             # cmp eax, 301
    jne .LBB27_80
    .byte 0x4c,0x8d,0xbc,0x24,0x20,0x01,0x00,0x00 # lea r15, [rsp + 288]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x80,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 128], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x90,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 144], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xb0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 176], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xe0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 224], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x00,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 256], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xf0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 240], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 208], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 192], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xa0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 160], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x10,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 272], 0
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 128], 152
    .byte 0x48,0x89,0xb4,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rsi
    .byte 0x48,0x8d,0x05 ; .long W_Audio_MP3_WAV_WMA_mp3_wav_wma_Al_71cca13c-.-4 # lea rax, [rip + W_Audio_MP3_WAV_WMA_mp3_wav_wma_Al_71cca13c]
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0x4c,0x89,0xbc,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], r15
    .byte 0xc7,0x84,0x24,0xb8,0x00,0x00,0x00,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 184], 260
    .byte 0xc7,0x84,0x24,0xe0,0x00,0x00,0x00,0x00,0x10,0x00,0x00 # mov dword ptr [rsp + 224], 4096
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0xff,0x15 ; .long __imp_GetOpenFileNameW-.-4 # call qword ptr [rip + __imp_GetOpenFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB27_80
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x83,0xc1,0x72                  # add rcx, 114
    .byte 0x4c,0x8d,0xbc,0x24,0x20,0x01,0x00,0x00 # lea r15, [rsp + 288]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8b,0x8f,0x98,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 664]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    jmp .LBB27_80
.LBB27_47:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x83,0xfd,0x02                       # cmp ebp, 2
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB27_80
    .byte 0x4c,0x8b,0x3d ; .long __imp_KillTimer-.-4 # mov r15, qword ptr [rip + __imp_KillTimer]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x8d,0x0d ; .long W_close_ximg_bgm_fc78b021-.-4 # lea rcx, [rip + W_close_ximg_bgm_fc78b021]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_mciSendStringW-.-4 # call qword ptr [rip + __imp_mciSendStringW]
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_50
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_50:
    .byte 0x48,0xc7,0x47,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 32], 0
    .byte 0x48,0xc7,0x47,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 56], 0
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_52
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_52:
    .byte 0x48,0xc7,0x47,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 40], 0
    .byte 0x48,0xc7,0x47,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 64], 0
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_54
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_54:
    .byte 0x48,0xc7,0x47,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 48], 0
    .byte 0x48,0xc7,0x47,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 72], 0
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB27_80
.LBB27_55:
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_57
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_57:
    .byte 0x48,0xc7,0x47,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 32], 0
    .byte 0x48,0xc7,0x47,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 56], 0
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_59
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_59:
    .byte 0x48,0xc7,0x47,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 40], 0
    .byte 0x48,0xc7,0x47,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 64], 0
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_61
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB27_61:
    .byte 0x48,0xc7,0x47,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 48], 0
    .byte 0x48,0xc7,0x47,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 72], 0
.LBB27_62:
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x8b,0x57,0x18                  # mov rdx, qword ptr [rdi + 24]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB27_64
    .byte 0xf3,0x0f,0xe6,0xc6                  # cvtdq2pd xmm0, xmm6
    .byte 0xf3,0x0f,0xe6,0x0a                  # cvtdq2pd xmm1, qword ptr [rdx]
    .byte 0x66,0x0f,0x5e,0xc1                  # divpd xmm0, xmm1
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0x66,0x0f,0x28,0xd8                  # movapd xmm3, xmm0
    .byte 0xf2,0x0f,0xc2,0xd8,0x03             # cmpunordsd xmm3, xmm0
    .byte 0x66,0x0f,0x28,0xe3                  # movapd xmm4, xmm3
    .byte 0x66,0x0f,0x54,0xe2                  # andpd xmm4, xmm2
    .byte 0xf2,0x0f,0x5d,0xd0                  # minsd xmm2, xmm0
    .byte 0x66,0x0f,0x55,0xda                  # andnpd xmm3, xmm2
    .byte 0x66,0x0f,0x56,0xdc                  # orpd xmm3, xmm4
    .byte 0x66,0x0f,0x14,0xdb                  # unpcklpd xmm3, xmm3
    .byte 0x66,0x0f,0x59,0xd9                  # mulpd xmm3, xmm1
    .byte 0x66,0x0f,0x5f,0x1d ; .long __xmm@3ff00000000000003ff0000000000000-.-4 # maxpd xmm3, xmmword ptr [rip + __xmm@3ff00000000000003ff0000000000000]
    .byte 0xf2,0x0f,0x2c,0xc3                  # cvttsd2si eax, xmm3
    .byte 0x66,0x0f,0x15,0xdb                  # unpckhpd xmm3, xmm3
    .byte 0xf2,0x0f,0x2c,0xcb                  # cvttsd2si ecx, xmm3
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xc1                       # add r9d, r8d
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x45,0x89,0xfa                       # mov r10d, r15d
    .byte 0x41,0x29,0xc2                       # sub r10d, eax
    .byte 0x45,0x89,0xd0                       # mov r8d, r10d
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x45,0x01,0xd0                       # add r8d, r10d
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
.LBB27_64:
    .byte 0x48,0x89,0xe8                       # mov rax, rbp
    .byte 0x48,0x8b,0x6d,0x08                  # mov rbp, qword ptr [rbp + 8]
    .byte 0x44,0x8b,0x20                       # mov r12d, dword ptr [rax]
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x0c,0xc8                  # mov rcx, qword ptr [rax + 8*rcx]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x8b,0x4f,0x08                       # mov ecx, dword ptr [rdi + 8]
    .byte 0x8b,0x57,0x0c                       # mov edx, dword ptr [rdi + 12]
    .byte 0xff,0xc2                            # inc edx
    .byte 0x48,0x89,0x6c,0x24,0x40             # mov qword ptr [rsp + 64], rbp
    .byte 0x44,0x89,0x64,0x24,0x38             # mov dword ptr [rsp + 56], r12d
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x54,0x24,0x20                  # mov dword ptr [rsp + 32], edx
    .byte 0x4c,0x8d,0x0d ; .long W_d_d_s_d_s_Space_Pause_Esc_Stop_fdf9ae30-.-4 # lea r9, [rip + W_d_d_s_d_s_Space_Pause_Esc_Stop_fdf9ae30]
    .byte 0x48,0x8d,0xac,0x24,0x20,0x01,0x00,0x00 # lea rbp, [rsp + 288]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0xff,0xff,0xff,0x00             # mov edx, 16777215
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x45,0x8d,0x45,0xde                  # lea r8d, [r13 - 34]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x14,0x00,0x00,0x00             # mov edx, 20
    .byte 0x49,0x89,0xe9                       # mov r9, rbp
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x49,0x89,0xdc                       # mov r12, rbx
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
.LBB27_65:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x44,0x89,0x6c,0x24,0x20             # mov dword ptr [rsp + 32], r13d
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x83,0x7f,0x30,0x00             # cmp qword ptr [rdi + 48], 0
    je .LBB27_67
    .byte 0xff,0x15 ; .long __imp_GdiFlush-.-4 # call qword ptr [rip + __imp_GdiFlush]
.LBB27_67:
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB27_81
.LBB27_68:
    .byte 0xff,0x15 ; .long __imp_GetTickCount64-.-4 # call qword ptr [rip + __imp_GetTickCount64]
    .byte 0x48,0x2b,0x47,0x58                  # sub rax, qword ptr [rdi + 88]
    .byte 0x66,0x48,0x0f,0x6e,0xc0             # movq xmm0, rax
    .byte 0x66,0x0f,0x62,0x05 ; .long __xmm@00000000000000004530000043300000-.-4 # punpckldq xmm0, xmmword ptr [rip + __xmm@00000000000000004530000043300000]
    .byte 0x66,0x0f,0x5c,0x05 ; .long __xmm@45300000000000004330000000000000-.-4 # subpd xmm0, xmmword ptr [rip + __xmm@45300000000000004330000000000000]
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x15,0xc8                  # unpckhpd xmm1, xmm0
    .byte 0xf2,0x0f,0x58,0xc8                  # addsd xmm1, xmm0
    .byte 0xf2,0x0f,0x5e,0x0d ; .long __real@407a900000000000-.-4 # divsd xmm1, qword ptr [rip + 425]
    .byte 0xf2,0x0f,0x11,0x4f,0x68             # movsd qword ptr [rdi + 104], xmm1
    .byte 0x66,0x0f,0x2e,0x0d ; .long __real@3ff0000000000000-.-4 # ucomisd xmm1, qword ptr [rip + 1]
    jb .LBB27_70
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0xf0,0x3f # movabs rax, 4607182418800017408
    .byte 0x48,0x89,0x47,0x68                  # mov qword ptr [rdi + 104], rax
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long slide_free_frames-.-4   # call slide_free_frames
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x47,0x10,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 16], 0
.LBB27_70:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB27_71:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB27_81
.LBB27_72:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    jmp .LBB27_85
.LBB27_73:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB27_80
.LBB27_74:
    .byte 0x48,0x8b,0x8f,0x80,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 640]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x47,0x60                       # mov dword ptr [rdi + 96], eax
    .byte 0x48,0x8b,0x8f,0x88,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 648]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x47,0x64                  # sete byte ptr [rdi + 100]
    .byte 0x48,0x8b,0x8f,0x90,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 656]
    .byte 0x4c,0x8d,0xbc,0x24,0x20,0x01,0x00,0x00 # lea r15, [rsp + 288]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0x44,0x24,0x58                  # mov dword ptr [rsp + 88], eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0xff,0x15 ; .long __imp_GetWindow-.-4 # call qword ptr [rip + __imp_GetWindow]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_77
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x2d ; .long __imp_ShowWindow-.-4 # mov r13, qword ptr [rip + __imp_ShowWindow]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetWindow-.-4 # mov r15, qword ptr [rip + __imp_GetWindow]
.LBB27_76:  # inner loop
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB27_76
.LBB27_77:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xf0,0xff,0xff,0xff             # mov edx, -16
    .byte 0x41,0xb8,0x00,0x00,0x00,0x90        # mov r8d, -1879048192
    .byte 0xff,0x15 ; .long __imp_SetWindowLongW-.-4 # call qword ptr [rip + __imp_SetWindowLongW]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetSystemMetrics-.-4 # mov r15, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x44,0x89,0x64,0x24,0x28             # mov dword ptr [rsp + 40], r12d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x30,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 32
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0xc7,0xc2,0xff,0xff,0xff,0xff   # mov rdx, -1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetWindowPos-.-4 # call qword ptr [rip + __imp_SetWindowPos]
    .byte 0xc6,0x47,0x70,0x01                  # mov byte ptr [rdi + 112], 1
    .byte 0xc7,0x47,0x0c,0xff,0xff,0xff,0xff   # mov dword ptr [rdi + 12], -1
    .byte 0x66,0x83,0x7f,0x72,0x00             # cmp word ptr [rdi + 114], 0
    je .LBB27_79
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x83,0xc1,0x72                  # add rcx, 114
    .byte 0xe8 ; .long slide_start_music-.-4   # call slide_start_music
.LBB27_79:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xe8 ; .long slide_advance-.-4       # call slide_advance
    .byte 0x8b,0x4c,0x24,0x58                  # mov ecx, dword ptr [rsp + 88]
    .byte 0x69,0xc1,0xe8,0x03,0x00,0x00        # imul eax, ecx, 1000
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0xb8,0xa0,0x0f,0x00,0x00        # mov r8d, 4000
    .byte 0x44,0x0f,0x4f,0xc0                  # cmovg r8d, eax
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
.LBB27_80:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
.LBB27_81:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 808]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB27_86
    .byte 0x0f,0x28,0xb4,0x24,0x30,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 816]
    .byte 0x0f,0x28,0xbc,0x24,0x40,0x03,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 832]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x58,0x03,0x00,0x00   # add rsp, 856
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB27_83:
    .byte 0x80,0x77,0x71,0x01                  # xor byte ptr [rdi + 113], 1
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB27_81
.LBB27_84:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
.LBB27_85:
    .byte 0xe8 ; .long slide_advance-.-4       # call slide_advance
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB27_81
.LBB27_86:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 808]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI27_0:
    .long .LBB27_40-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_83-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_84-.LJTI27_0
    .long .LBB27_80-.LJTI27_0
    .long .LBB27_72-.LJTI27_0
    .text
    .seh_endproc

# xui_dlg_batch(owner, paths, count, default_dir)
    .def xui_dlg_batch; .scl 2; .type 32; .endef
    .globl xui_dlg_batch
    .p2align 2
xui_dlg_batch:
    .seh_proc xui_dlg_batch
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x18,0x04,0x00,0x00   # sub rsp, 1048
    .seh_stackalloc 1048
    .byte 0x0f,0x29,0xb4,0x24,0x00,0x04,0x00,0x00 # movaps xmmword ptr [rsp + 1024], xmm6
    .seh_savexmm xmm6, 1024
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0x4c,0x24,0x68             # mov qword ptr [rsp + 104], rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf8,0x03,0x00,0x00 # mov qword ptr [rsp + 1016], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgBatchDlg_bdbb698a-.-4 # lea rdi, [rip + W_xImgBatchDlg_bdbb698a]
    .byte 0x48,0x8d,0x15 ; .long batch_proc-.-4 # lea rdx, [rip + batch_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x8e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 398
    .byte 0xc7,0x44,0x24,0x28,0x5c,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 604
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_Batch_Convert_Batch_Rename_b04e9470-.-4 # lea r8, [rip + W_Batch_Convert_Batch_Rename_b04e9470]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xd8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 216], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xc8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 200], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xb8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 184], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xa8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 168], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x98,0x00,0x00,0x00 # movups xmmword ptr [rsp + 152], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x88,0x00,0x00,0x00 # movups xmmword ptr [rsp + 136], xmm6
    .byte 0x48,0xc7,0x84,0x24,0xe8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 232], 0
    .byte 0x4c,0x89,0x74,0x24,0x70             # mov qword ptr [rsp + 112], r14
    .byte 0x89,0x6c,0x24,0x78                  # mov dword ptr [rsp + 120], ebp
    .byte 0x4c,0x8d,0x44,0x24,0x70             # lea r8, [rsp + 112]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x4c,0x8d,0x0d ; .long W_BATCH_CONVERT_d_file_s_queued_aca5f1d8-.-4 # lea r9, [rip + W_BATCH_CONVERT_d_file_s_queued_aca5f1d8]
    .byte 0x4c,0x8d,0xbc,0x24,0xf8,0x02,0x00,0x00 # lea r15, [rsp + 760]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_Converted_086913d7-.-4 # lea r9, [rip + W_s_Converted_086913d7]
    .byte 0x4c,0x8d,0xb4,0x24,0xf0,0x00,0x00,0x00 # lea r14, [rsp + 240]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x90,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 400
    .byte 0xc7,0x44,0x24,0x28,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 12
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x1d ; .long W_STATIC_65e68c48-.-4 # lea rbx, [rip + W_STATIC_65e68c48]
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateWindowExW-.-4 # mov rsi, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xf7                       # mov r15, rsi
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x48,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov rsi, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x48,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 72
    .byte 0xc7,0x44,0x24,0x28,0x26,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 38
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Output_Dir_6f2d91eb-.-4 # lea r8, [rip + W_Output_Dir_6f2d91eb]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xc9,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 201
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xef,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 495
    .byte 0xc7,0x44,0x24,0x28,0x23,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 35
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 92
    .byte 0x4c,0x8d,0x25 ; .long W_EDIT_dadb7f0d-.-4 # lea r12, [rip + W_EDIT_dadb7f0d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xb4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r14
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 55
    .byte 0xc7,0x44,0x24,0x28,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 70
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Format_0504ac45-.-4 # lea r8, [rip + W_Format_0504ac45]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xca,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 202
    .byte 0xc7,0x44,0x24,0x38,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 200
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x43,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 67
    .byte 0xc7,0x44,0x24,0x20,0x4a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 74
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xac,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r13
    .byte 0x4c,0x8d,0x0d ; .long W_JPG_687e5d38-.-4 # lea r9, [rip + W_JPG_687e5d38]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_PNG_fc46f528-.-4 # lea r9, [rip + W_PNG_fc46f528]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_BMP_079d4ea6-.-4 # lea r9, [rip + W_BMP_079d4ea6]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_TIFF_cdbac6f1-.-4 # lea r9, [rip + W_TIFF_cdbac6f1]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_GIF_77301115-.-4 # lea r9, [rip + W_GIF_77301115]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_TGA_1c5502c0-.-4 # lea r9, [rip + W_TGA_1c5502c0]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x4c,0x8d,0x0d ; .long W_PDF_4ce5fca6-.-4 # lea r9, [rip + W_PDF_4ce5fca6]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 52
    .byte 0xc7,0x44,0x24,0x28,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 70
    .byte 0xc7,0x44,0x24,0x20,0xac,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 172
    .byte 0x4c,0x8d,0x05 ; .long W_Quality_740e422b-.-4 # lea r8, [rip + W_Quality_740e422b]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcb,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 203
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x32,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 50
    .byte 0xc7,0x44,0x24,0x28,0x43,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 67
    .byte 0xc7,0x44,0x24,0x20,0xe2,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 226
    .byte 0x4c,0x8d,0x05 ; .long W_90_2a361f57-.-4 # lea r8, [rip + W_90_2a361f57]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xac,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcc,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 204
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 68
    .byte 0xc7,0x44,0x24,0x20,0x26,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 294
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Grayscale_16c7af6e-.-4 # lea r8, [rip + W_Grayscale_16c7af6e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x4c,0x8b,0x2d ; .long __imp_SetWindowLongPtrW-.-4 # mov r13, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xac,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcd,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 205
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x68,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 104
    .byte 0xc7,0x44,0x24,0x28,0x66,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 102
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Resize_W_H_a6c77e2b-.-4 # lea r8, [rip + W_Resize_W_H_a6c77e2b]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xac,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xce,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 206
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x3e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 62
    .byte 0xc7,0x44,0x24,0x28,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 100
    .byte 0xc7,0x44,0x24,0x20,0x7c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 124
    .byte 0x4c,0x8d,0x05 ; .long W_1920_a36f5384-.-4 # lea r8, [rip + W_1920_a36f5384]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xcf,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 207
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x3e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 62
    .byte 0xc7,0x44,0x24,0x28,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 100
    .byte 0xc7,0x44,0x24,0x20,0xc2,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 194
    .byte 0x4c,0x8d,0x05 ; .long W_1080_01ccb8df-.-4 # lea r8, [rip + W_1080_01ccb8df]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 208
    .byte 0xc7,0x44,0x24,0x38,0xdc,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 220
    .byte 0xc7,0x44,0x24,0x30,0xc3,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 195
    .byte 0xc7,0x44,0x24,0x28,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 100
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 266
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x35 ; .long A_data_66d982d3-.-4 # lea r14, [rip + A_data_66d982d3]
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rbp
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x03,0x00,0x00,0x00             # mov ecx, 3
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x06,0x00,0x00,0x00             # mov ecx, 6
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x07,0x00,0x00,0x00             # mov ecx, 7
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x09,0x00,0x00,0x00             # mov ecx, 9
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0xb9,0x0a,0x00,0x00,0x00             # mov ecx, 10
    .byte 0xe8 ; .long xedit_resample_name-.-4 # call xedit_resample_name
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x48,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 72
    .byte 0xc7,0x44,0x24,0x28,0x88,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 136
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Watermark_3c082729-.-4 # lea r8, [rip + W_Watermark_3c082729]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd1,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 209
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x2c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 300
    .byte 0xc7,0x44,0x24,0x28,0x85,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 133
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 92
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rbp
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2d,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 301
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x7a,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 122
    .byte 0xc7,0x44,0x24,0x28,0x84,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 132
    .byte 0xc7,0x44,0x24,0x20,0xd1,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 465
    .byte 0x4c,0x8d,0x05 ; .long W_Convert_All_1e73a07d-.-4 # lea r8, [rip + W_Convert_All_1e73a07d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x8d,0x2d ; .long W_BUTTON_474b80ab-.-4 # lea r13, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x30,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 560
    .byte 0xc7,0x44,0x24,0x28,0xbc,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 188
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_BATCH_RENAME_Tokens_sequence_N_o_c3245a5a-.-4 # lea r8, [rip + W_BATCH_RENAME_Tokens_sequence_N_o_c3245a5a]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 70
    .byte 0xc7,0x44,0x24,0x28,0xda,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 218
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Template_6d021a10-.-4 # lea r8, [rip + W_Template_6d021a10]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd2,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 210
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 240
    .byte 0xc7,0x44,0x24,0x28,0xd7,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 215
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 92
    .byte 0x4c,0x8d,0x05 ; .long W_Photo_Y_M_D_c933a1b1-.-4 # lea r8, [rip + W_Photo_Y_M_D_c933a1b1]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rbp
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 52
    .byte 0xc7,0x44,0x24,0x28,0xda,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 218
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 348
    .byte 0x4c,0x8d,0x05 ; .long W_Start_95fb6868-.-4 # lea r8, [rip + W_Start_95fb6868]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd3,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 211
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 55
    .byte 0xc7,0x44,0x24,0x28,0xd7,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 215
    .byte 0xc7,0x44,0x24,0x20,0x94,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 404
    .byte 0x4c,0x8d,0x05 ; .long W_1_46bb9fb4-.-4 # lea r8, [rip + W_1_46bb9fb4]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rbp
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 70
    .byte 0xc7,0x44,0x24,0x28,0xfc,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 252
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Search_393ed4d9-.-4 # lea r8, [rip + W_Search_393ed4d9]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd4,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 212
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xaa,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 170
    .byte 0xc7,0x44,0x24,0x28,0xf9,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 249
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 92
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xac,0x24,0xd8,0x00,0x00,0x00 # mov qword ptr [rsp + 216], rbp
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x3c,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 60
    .byte 0xc7,0x44,0x24,0x28,0xfc,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 252
    .byte 0xc7,0x44,0x24,0x20,0x16,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 278
    .byte 0x4c,0x8d,0x05 ; .long W_Replace_b7124d21-.-4 # lea r8, [rip + W_Replace_b7124d21]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd5,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 213
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xaa,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 170
    .byte 0xc7,0x44,0x24,0x28,0xf9,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 249
    .byte 0xc7,0x44,0x24,0x20,0x56,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 342
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xa4,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], r12
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x46,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 70
    .byte 0xc7,0x44,0x24,0x28,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 286
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Case_c94677bd-.-4 # lea r8, [rip + W_Case_c94677bd]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xd6,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 214
    .byte 0xc7,0x44,0x24,0x38,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 120
    .byte 0xc7,0x44,0x24,0x30,0x96,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 150
    .byte 0xc7,0x44,0x24,0x28,0x1b,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 283
    .byte 0xc7,0x44,0x24,0x20,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 92
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0x9c,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Keep_Original_efeb5e6b-.-4 # lea r9, [rip + W_Keep_Original_efeb5e6b]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0x4c,0x8d,0x0d ; .long W_lowercase_f4435cc7-.-4 # lea r9, [rip + W_lowercase_f4435cc7]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0x4c,0x8d,0x0d ; .long W_UPPERCASE_81ea2747-.-4 # lea r9, [rip + W_UPPERCASE_81ea2747]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 232]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x2e,0x01,0x00,0x00 # mov qword ptr [rsp + 72], 302
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x7a,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 122
    .byte 0xc7,0x44,0x24,0x28,0x1a,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 282
    .byte 0xc7,0x44,0x24,0x20,0xd1,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 465
    .byte 0x4c,0x8d,0x05 ; .long W_Rename_All_19633c33-.-4 # lea r8, [rip + W_Rename_All_19633c33]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x60,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 352
    .byte 0xc7,0x44,0x24,0x20,0xf9,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 505
    .byte 0x4c,0x8d,0x05 ; .long W_Close_026690e8-.-4 # lea r8, [rip + W_Close_026690e8]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x84,0x24,0xf8,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 1016]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB28_2
    .byte 0x0f,0x28,0xb4,0x24,0x00,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1024]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x04,0x00,0x00   # add rsp, 1048
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB28_2:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 1016]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# batch_proc(hwnd, msg, wp, lp)
    .def batch_proc; .scl 3; .type 32; .endef
    .p2align 2
batch_proc:
    .seh_proc batch_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xd8,0x04,0x00,0x00   # sub rsp, 1240
    .seh_stackalloc 1240
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xd0,0x04,0x00,0x00 # mov qword ptr [rsp + 1232], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x40             # lea r9, [rsp + 64]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB29_2
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    jmp .LBB29_12
.LBB29_2:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB29_4
    .byte 0x48,0x8d,0xbc,0x24,0x88,0x01,0x00,0x00 # lea rdi, [rsp + 392]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB29_12
.LBB29_4:
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB29_11
    .byte 0x66,0x83,0xfe,0x02                  # cmp si, 2
    je .LBB29_10
    .byte 0x0f,0xb7,0xc6                       # movzx eax, si
    .byte 0x3d,0x2e,0x01,0x00,0x00             # cmp eax, 302
    je .LBB29_9
    .byte 0x3d,0x2d,0x01,0x00,0x00             # cmp eax, 301
    jne .LBB29_11
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8d,0xa4,0x24,0x88,0x01,0x00,0x00 # lea r12, [rsp + 392]
    .byte 0x41,0xb8,0x48,0x03,0x00,0x00        # mov r8d, 840
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x49,0x8b,0x4e,0x10                  # mov rcx, qword ptr [r14 + 16]
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetWindowTextW-.-4 # mov r13, qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x8b,0x4e,0x18                  # mov rcx, qword ptr [r14 + 24]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x83,0xf8,0x07                       # cmp eax, 7
    .byte 0x48,0x98                            # cdqe
    .byte 0x49,0x0f,0x43,0xc7                  # cmovae rax, r15
    .byte 0x48,0x8d,0x0d ; .long .L__const.batch_proc.fmts-.-4 # lea rcx, [rip + .L__const.batch_proc.fmts]
    .byte 0x4c,0x8b,0x04,0xc1                  # mov r8, qword ptr [rcx + 8*rax]
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x03,0x00,0x00 # lea rcx, [rsp + 912]
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x49,0x8b,0x4e,0x20                  # mov rcx, qword ptr [r14 + 32]
    .byte 0x4c,0x8d,0xa4,0x24,0x48,0x01,0x00,0x00 # lea r12, [rsp + 328]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x83,0xf8,0x0a                       # cmp eax, 10
    .byte 0xb9,0x5a,0x00,0x00,0x00             # mov ecx, 90
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x89,0x8c,0x24,0xb0,0x03,0x00,0x00   # mov dword ptr [rsp + 944], ecx
    .byte 0xc6,0x84,0x24,0xb4,0x03,0x00,0x00,0x00 # mov byte ptr [rsp + 948], 0
    .byte 0x49,0x8b,0x4e,0x28                  # mov rcx, qword ptr [r14 + 40]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetWindowLongPtrW-.-4 # mov r15, qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x84,0x24,0xb5,0x03,0x00,0x00 # sete byte ptr [rsp + 949]
    .byte 0x49,0x8b,0x4e,0x30                  # mov rcx, qword ptr [r14 + 48]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0x84,0x24,0xb8,0x03,0x00,0x00   # mov dword ptr [rsp + 952], eax
    .byte 0x49,0x8b,0x4e,0x38                  # mov rcx, qword ptr [r14 + 56]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0x84,0x24,0xbc,0x03,0x00,0x00   # mov dword ptr [rsp + 956], eax
    .byte 0xc6,0x84,0x24,0xc0,0x03,0x00,0x00,0x01 # mov byte ptr [rsp + 960], 1
    .byte 0x49,0x8b,0x4e,0x40                  # mov rcx, qword ptr [r14 + 64]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x84,0x24,0xc4,0x03,0x00,0x00   # mov dword ptr [rsp + 964], eax
    .byte 0x49,0x8b,0x4e,0x48                  # mov rcx, qword ptr [r14 + 72]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x84,0x24,0xcc,0x03,0x00,0x00 # sete byte ptr [rsp + 972]
    .byte 0x48,0x8d,0x94,0x24,0xd0,0x03,0x00,0x00 # lea rdx, [rsp + 976]
    .byte 0x49,0x8b,0x4e,0x50                  # mov rcx, qword ptr [r14 + 80]
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x66,0x83,0xbc,0x24,0xd0,0x03,0x00,0x00,0x00 # cmp word ptr [rsp + 976], 0
    .byte 0x0f,0x95,0x84,0x24,0xce,0x03,0x00,0x00 # setne byte ptr [rsp + 974]
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x41,0x8b,0x56,0x08                  # mov edx, dword ptr [r14 + 8]
    .byte 0x49,0x8b,0x0e                       # mov rcx, qword ptr [r14]
    .byte 0x4c,0x8d,0x4c,0x24,0x3c             # lea r9, [rsp + 60]
    .byte 0x4c,0x8d,0x84,0x24,0x88,0x01,0x00,0x00 # lea r8, [rsp + 392]
    .byte 0xe8 ; .long xbatch_convert-.-4      # call xbatch_convert
    .byte 0x8b,0x4c,0x24,0x3c                  # mov ecx, dword ptr [rsp + 60]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Batch_Convert_complete_Succeeded_25917c32-.-4 # lea r9, [rip + W_Batch_Convert_complete_Succeeded_25917c32]
    .byte 0x4c,0x8d,0x74,0x24,0x48             # lea r14, [rsp + 72]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x05 ; .long W_Batch_Convert_56dc2742-.-4 # lea r8, [rip + W_Batch_Convert_56dc2742]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    jmp .LBB29_11
.LBB29_9:
    .byte 0x4c,0x8d,0xbc,0x24,0x88,0x01,0x00,0x00 # lea r15, [rsp + 392]
    .byte 0x41,0xb8,0x0c,0x02,0x00,0x00        # mov r8d, 524
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x49,0x8b,0x4e,0x58                  # mov rcx, qword ptr [r14 + 88]
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetWindowTextW-.-4 # mov r13, qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x8b,0x4e,0x60                  # mov rcx, qword ptr [r14 + 96]
    .byte 0x4c,0x8d,0xa4,0x24,0x48,0x01,0x00,0x00 # lea r12, [rsp + 328]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0x84,0x24,0x88,0x02,0x00,0x00   # mov dword ptr [rsp + 648], eax
    .byte 0xc7,0x84,0x24,0x8c,0x02,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 652], 1
    .byte 0x48,0x8d,0x94,0x24,0x90,0x02,0x00,0x00 # lea rdx, [rsp + 656]
    .byte 0x49,0x8b,0x4e,0x68                  # mov rcx, qword ptr [r14 + 104]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8d,0x94,0x24,0x10,0x03,0x00,0x00 # lea rdx, [rsp + 784]
    .byte 0x49,0x8b,0x4e,0x70                  # mov rcx, qword ptr [r14 + 112]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x8b,0x4e,0x78                  # mov rcx, qword ptr [r14 + 120]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x84,0x24,0x90,0x03,0x00,0x00   # mov dword ptr [rsp + 912], eax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x41,0x8b,0x56,0x08                  # mov edx, dword ptr [r14 + 8]
    .byte 0x49,0x8b,0x0e                       # mov rcx, qword ptr [r14]
    .byte 0x4c,0x8d,0x4c,0x24,0x3c             # lea r9, [rsp + 60]
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long xbatch_rename-.-4       # call xbatch_rename
    .byte 0x8b,0x4c,0x24,0x3c                  # mov ecx, dword ptr [rsp + 60]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Batch_Rename_complete_Renamed_d__261e80a8-.-4 # lea r9, [rip + W_Batch_Rename_complete_Renamed_d__261e80a8]
    .byte 0x4c,0x8d,0x74,0x24,0x48             # lea r14, [rsp + 72]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x05 ; .long W_Batch_Rename_f340491f-.-4 # lea r8, [rip + W_Batch_Rename_f340491f]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB29_10:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB29_11:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
.LBB29_12:
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1232]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB29_14
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xd8,0x04,0x00,0x00   # add rsp, 1240
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB29_14:
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1232]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_contact_sheet(owner, paths, count, default_dir)
    .def xui_dlg_contact_sheet; .scl 2; .type 32; .endef
    .globl __xmm@000009ec000007080000000500000004

    .section .rdata,"dr",discard,__xmm@000009ec000007080000000500000004
    .p2align 4, 0x0
__xmm@000009ec000007080000000500000004:
    .long 4                               # 0x4
    .long 5                               # 0x5
    .long 1800                            # 0x708
    .long 2540                            # 0x9ec
    .globl __xmm@001e1e1e00ffffff0000001c0000003c

    .section .rdata,"dr",discard,__xmm@001e1e1e00ffffff0000001c0000003c
    .p2align 4, 0x0
__xmm@001e1e1e00ffffff0000001c0000003c:
    .long 60                              # 0x3c
    .long 28                              # 0x1c
    .long 16777215                        # 0xffffff
    .long 1973790                         # 0x1e1e1e
    .text
    .globl xui_dlg_contact_sheet
    .p2align 2
xui_dlg_contact_sheet:
    .seh_proc xui_dlg_contact_sheet
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x08,0x05,0x00,0x00   # sub rsp, 1288
    .seh_stackalloc 1288
    .seh_endprologue
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x00,0x05,0x00,0x00 # mov qword ptr [rsp + 1280], rax
    .byte 0x4c,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], r9
    .byte 0x4c,0x8d,0x0d ; .long W_s_ContactSheet_png_95a8d53c-.-4 # lea r9, [rip + W_s_ContactSheet_png_95a8d53c]
    .byte 0x4c,0x8d,0xb4,0x24,0xf8,0x02,0x00,0x00 # lea r14, [rsp + 760]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0xc7,0x44,0x24,0x30,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 152
    .byte 0x48,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], rsi
    .byte 0x48,0x8d,0x05 ; .long W_PNG_Image_png_JPEG_Image_jpg_Mul_94735c9e-.-4 # lea rax, [rip + W_PNG_Image_png_JPEG_Image_jpg_Mul_94735c9e]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x4c,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], r14
    .byte 0xc7,0x44,0x24,0x68,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 104], 260
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 2
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_GetSaveFileNameW-.-4 # call qword ptr [rip + __imp_GetSaveFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB30_5
    .byte 0x4c,0x8d,0xb4,0x24,0xf0,0x00,0x00,0x00 # lea r14, [rsp + 240]
    .byte 0x41,0xb8,0x04,0x02,0x00,0x00        # mov r8d, 516
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x0f,0x28,0x05 ; .long __xmm@000009ec000007080000000500000004-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@000009ec000007080000000500000004]
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm0
    .byte 0x0f,0x28,0x05 ; .long __xmm@001e1e1e00ffffff0000001c0000003c-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@001e1e1e00ffffff0000001c0000003c]
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_Contact_Sheet_782e72ca-.-4 # lea r8, [rip + W_xImageMachine_Contact_Sheet_782e72ca]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x01,0x00,0x00 # lea rcx, [rsp + 496]
    .byte 0x4c,0x8d,0x05 ; .long W_Created_with_xImageMachine_ce5bf804-.-4 # lea r8, [rip + W_Created_with_xImageMachine_ce5bf804]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x66,0xc7,0x84,0x24,0xf0,0x02,0x00,0x00,0x01,0x01 # mov word ptr [rsp + 752], 257
    .byte 0xc6,0x84,0x24,0xf2,0x02,0x00,0x00,0x01 # mov byte ptr [rsp + 754], 1
    .byte 0x4c,0x8d,0x84,0x24,0xd0,0x00,0x00,0x00 # lea r8, [rsp + 208]
    .byte 0x4c,0x8d,0x8c,0x24,0xf8,0x02,0x00,0x00 # lea r9, [rsp + 760]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xe8 ; .long xcreate_save_contact_sheet-.-4 # call xcreate_save_contact_sheet
    .byte 0x84,0xc0                            # test al, al
    je .LBB30_3
    .byte 0x48,0x8d,0x15 ; .long W_Contact_sheet_created_successful_e5331ece-.-4 # lea rdx, [rip + W_Contact_sheet_created_successful_e5331ece]
    .byte 0x4c,0x8d,0x05 ; .long W_Contact_Sheet_e04699de-.-4 # lea r8, [rip + W_Contact_Sheet_e04699de]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    jmp .LBB30_4
.LBB30_3:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_every_page_Check__f0f1b83f-.-4 # lea rdx, [rip + W_Could_not_save_every_page_Check__f0f1b83f]
    .byte 0x4c,0x8d,0x05 ; .long W_Contact_Sheet_e04699de-.-4 # lea r8, [rip + W_Contact_Sheet_e04699de]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
.LBB30_4:
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB30_5:
    .byte 0x48,0x8b,0x84,0x24,0x00,0x05,0x00,0x00 # mov rax, qword ptr [rsp + 1280]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB30_7
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x08,0x05,0x00,0x00   # add rsp, 1288
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB30_7:
    .byte 0x48,0x8b,0x8c,0x24,0x00,0x05,0x00,0x00 # mov rcx, qword ptr [rsp + 1280]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_montage(owner, paths, count, default_dir)
    .def xui_dlg_montage; .scl 2; .type 32; .endef
    .globl __xmm@000000000000000e00ffffff00261e1b

    .section .rdata,"dr",discard,__xmm@000000000000000e00ffffff00261e1b
    .p2align 4, 0x0
__xmm@000000000000000e00ffffff00261e1b:
    .long 2498075                         # 0x261e1b
    .long 16777215                        # 0xffffff
    .long 14                              # 0xe
    .long 0                               # 0x0
    .text
    .globl xui_dlg_montage
    .p2align 2
xui_dlg_montage:
    .seh_proc xui_dlg_montage
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x60,0x02,0x00,0x00   # sub rsp, 608
    .seh_stackalloc 608
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x58,0x02,0x00,0x00 # mov qword ptr [rsp + 600], rax
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetSystemMetrics-.-4 # mov r15, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x89,0x44,0x24,0x34                  # mov dword ptr [rsp + 52], eax
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x0f,0x28,0x05 ; .long __xmm@000000000000000e00ffffff00261e1b-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@000000000000000e00ffffff00261e1b]
    .byte 0x0f,0x11,0x44,0x24,0x3c             # movups xmmword ptr [rsp + 60], xmm0
    .byte 0x66,0xc7,0x44,0x24,0x48,0x01,0x01   # mov word ptr [rsp + 72], 257
    .byte 0xff,0x15 ; .long __imp_GetTickCount-.-4 # call qword ptr [rip + __imp_GetTickCount]
    .byte 0x89,0x44,0x24,0x4c                  # mov dword ptr [rsp + 76], eax
    .byte 0x4c,0x8d,0x44,0x24,0x34             # lea r8, [rsp + 52]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0xe8 ; .long xcreate_montage-.-4     # call xcreate_montage
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB31_5
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_Montage_png_6c61b9e6-.-4 # lea r9, [rip + W_s_xImageMachine_Montage_png_6c61b9e6]
    .byte 0x48,0x8d,0x7c,0x24,0x50             # lea rdi, [rsp + 80]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x5f,0x00,0x00,0x00        # mov r8d, 95
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_save_ex-.-4        # call ximg_save_ex
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x40,0x84,0xff                       # test dil, dil
    je .LBB31_2
    .byte 0x48,0x8d,0x15 ; .long W_Artistic_photo_montage_saved_to__183301e9-.-4 # lea rdx, [rip + W_Artistic_photo_montage_saved_to__183301e9]
    .byte 0x4c,0x8d,0x05 ; .long W_Wallpaper_Anywhere_400dd662-.-4 # lea r8, [rip + W_Wallpaper_Anywhere_400dd662]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x24,0x00,0x00,0x00        # mov r9d, 36
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB31_5
    .byte 0x48,0x8d,0x4c,0x24,0x50             # lea rcx, [rsp + 80]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xcreate_set_wallpaper-.-4 # call xcreate_set_wallpaper
    jmp .LBB31_5
.LBB31_2:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_montage_Check_e6d50491-.-4 # lea rdx, [rip + W_Could_not_save_the_montage_Check_e6d50491]
    .byte 0x4c,0x8d,0x05 ; .long W_Photo_Montage_a45a2de2-.-4 # lea r8, [rip + W_Photo_Montage_a45a2de2]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB31_5:
    .byte 0x48,0x8b,0x84,0x24,0x58,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 600]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB31_7
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x60,0x02,0x00,0x00   # add rsp, 608
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB31_7:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 600]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_print(owner, paths, count)
    .def xui_dlg_print; .scl 2; .type 32; .endef
    .globl xui_dlg_print
    .p2align 2
xui_dlg_print:
    .seh_proc xui_dlg_print
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x48,0x02,0x00,0x00   # sub rsp, 584
    .seh_stackalloc 584
    .seh_endprologue
    .byte 0x44,0x89,0xc6                       # mov esi, r8d
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x02,0x00,0x00 # mov qword ptr [rsp + 576], rax
    .byte 0x4c,0x8d,0x74,0x24,0x20             # lea r14, [rsp + 32]
    .byte 0x41,0xb8,0x20,0x02,0x00,0x00        # mov r8d, 544
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0xb8,0x01,0x00,0x00,0x00,0x01,0x00,0x00,0x00 # movabs rax, 4294967297
    .byte 0x48,0x89,0x44,0x24,0x24             # mov qword ptr [rsp + 36], rax
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0xe0,0x3f # movabs rax, 4602678819172646912
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x66,0xc7,0x44,0x24,0x38,0x01,0x01   # mov word ptr [rsp + 56], 257
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long xprint_images-.-4       # call xprint_images
    .byte 0x48,0x8b,0x84,0x24,0x40,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB32_2
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x02,0x00,0x00   # add rsp, 584
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB32_2:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_scanner(owner, default_dir)
    .def xui_dlg_scanner; .scl 2; .type 32; .endef
    .globl xui_dlg_scanner
    .p2align 2
xui_dlg_scanner:
    .seh_proc xui_dlg_scanner
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xd8,0x03,0x00,0x00   # sub rsp, 984
    .seh_stackalloc 984
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xd0,0x03,0x00,0x00 # mov qword ptr [rsp + 976], rax
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x35 ; .long W_Page_scanned_Scan_another_page_i_67cc850e-.-4 # lea r14, [rip + W_Page_scanned_Scan_another_page_i_67cc850e]
    .byte 0x4c,0x8d,0x3d ; .long W_Batch_Scan_18054456-.-4 # lea r15, [rip + W_Batch_Scan_18054456]
.LBB33_1:  # inner loop
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xscanner_acquire_page-.-4 # call xscanner_acquire_page
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB33_2
    .byte 0x48,0x89,0x84,0xfc,0xd0,0x02,0x00,0x00 # mov qword ptr [rsp + 8*rdi + 720], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x24,0x00,0x00,0x00        # mov r9d, 36
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB33_8
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x83,0xff,0x20                  # cmp rdi, 32
    jne .LBB33_1
    .byte 0xbf,0x20,0x00,0x00,0x00             # mov edi, 32
    jmp .LBB33_9
.LBB33_2:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    jne .LBB33_9
    .byte 0x48,0x8b,0x84,0x24,0xd0,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 976]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB33_23
    .byte 0x48,0x8d,0x15 ; .long W_No_scanner_acquired_or_scan_canc_89f23f91-.-4 # lea rdx, [rip + W_No_scanner_acquired_or_scan_canc_89f23f91]
    .byte 0x4c,0x8d,0x05 ; .long W_Scanner_WIA_4993a14c-.-4 # lea r8, [rip + W_Scanner_WIA_4993a14c]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xd8,0x03,0x00,0x00   # add rsp, 984
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xe9 ; .long xui_msgbox-.-4          # jmp xui_msgbox
.LBB33_8:
    .byte 0xff,0xc7                            # inc edi
.LBB33_9:
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_ScannedBatch_pdf_fb627232-.-4 # lea r9, [rip + W_s_ScannedBatch_pdf_fb627232]
    .byte 0x48,0x8d,0x9c,0x24,0xc8,0x00,0x00,0x00 # lea rbx, [rsp + 200]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 192], 0
    .byte 0xc7,0x44,0x24,0x30,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 152
    .byte 0x48,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], rsi
    .byte 0x83,0xff,0x01                       # cmp edi, 1
    .byte 0x48,0x8d,0x05 ; .long W_PDF_Document_pdf_PNG_Image_png_J_56477f9e-.-4 # lea rax, [rip + W_PDF_Document_pdf_PNG_Image_png_J_56477f9e]
    .byte 0x48,0x8d,0x0d ; .long W_PDF_Document_pdf_2f856f70-.-4 # lea rcx, [rip + W_PDF_Document_pdf_2f856f70]
    .byte 0x48,0x0f,0x44,0xc8                  # cmove rcx, rax
    .byte 0x48,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], rcx
    .byte 0x48,0x89,0x5c,0x24,0x60             # mov qword ptr [rsp + 96], rbx
    .byte 0xc7,0x44,0x24,0x68,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 104], 260
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 2
    .byte 0x48,0x8d,0x05 ; .long W_pdf_62fe32f0-.-4 # lea rax, [rip + W_pdf_62fe32f0]
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_GetSaveFileNameW-.-4 # call qword ptr [rip + __imp_GetSaveFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB33_18
    .byte 0x48,0x8d,0x9c,0x24,0xc8,0x00,0x00,0x00 # lea rbx, [rsp + 200]
    .byte 0x48,0x8b,0x2d ; .long __imp_PathFindExtensionW-.-4 # mov rbp, qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x4c,0x8d,0x35 ; .long W_pdf_149f6890-.-4 # lea r14, [rip + W_pdf_149f6890]
    .byte 0x4c,0x8d,0x25 ; .long W_Batch_Scan_18054456-.-4 # lea r12, [rip + W_Batch_Scan_18054456]
    .byte 0x4c,0x8d,0x6c,0x24,0x30             # lea r13, [rsp + 48]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetSaveFileNameW-.-4 # mov r15, qword ptr [rip + __imp_GetSaveFileNameW]
    jmp .LBB33_11
.LBB33_15:
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 720]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
.LBB33_16:
    .byte 0x48,0x8d,0x15 ; .long W_Save_failed_Choose_another_desti_ef523b7d-.-4 # lea rdx, [rip + W_Save_failed_Choose_another_desti_ef523b7d]
    .byte 0x84,0xc0                            # test al, al
    jne .LBB33_18
.LBB33_17:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB33_18
.LBB33_11:  # inner loop
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x83,0xff,0x01                       # cmp edi, 1
    je .LBB33_13
    .byte 0x48,0x8d,0x15 ; .long W_Choose_a_PDF_filename_to_save_al_5c83babe-.-4 # lea rdx, [rip + W_Choose_a_PDF_filename_to_save_al_5c83babe]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB33_17
.LBB33_13:
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB33_15
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0x02,0x00,0x00 # lea rcx, [rsp + 720]
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x5a,0x00,0x00,0x00        # mov r9d, 90
    .byte 0xe8 ; .long ximg_save_pdf_pages-.-4 # call ximg_save_pdf_pages
    jmp .LBB33_16
.LBB33_18:
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB33_21
    .byte 0x89,0xfe                            # mov esi, edi
    .byte 0x31,0xff                            # xor edi, edi
.LBB33_20:  # inner loop
    .byte 0x48,0x8b,0x8c,0xfc,0xd0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 8*rdi + 720]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x39,0xfe                       # cmp rsi, rdi
    jne .LBB33_20
.LBB33_21:
    .byte 0x48,0x8b,0x84,0x24,0xd0,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 976]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB33_23
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xd8,0x03,0x00,0x00   # add rsp, 984
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB33_23:
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 976]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_email(owner, paths, count)
    .def xui_dlg_email; .scl 2; .type 32; .endef
    .globl xui_dlg_email
    .p2align 2
xui_dlg_email:
    .seh_proc xui_dlg_email
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x78,0x08,0x00,0x00   # sub rsp, 2168
    .seh_stackalloc 2168
    .seh_endprologue
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x70,0x08,0x00,0x00 # mov qword ptr [rsp + 2160], rax
    .byte 0x48,0x8d,0xb4,0x24,0x58,0x02,0x00,0x00 # lea rsi, [rsp + 600]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0xb4,0x24,0x68,0x06,0x00,0x00 # lea r14, [rsp + 1640]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0xff,0x15 ; .long __imp_GetTickCount-.-4 # call qword ptr [rip + __imp_GetTickCount]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_sxImageMachine_Email_u_00e45b37-.-4 # lea r9, [rip + W_sxImageMachine_Email_u_00e45b37]
    .byte 0x4c,0x8d,0xb4,0x24,0x60,0x04,0x00,0x00 # lea r14, [rsp + 1120]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], rsi
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xb8,0x40,0x06,0x00,0x00        # mov r8d, 1600
    .byte 0x41,0xb9,0x52,0x00,0x00,0x00        # mov r9d, 82
    .byte 0xe8 ; .long xcreate_export_email-.-4 # call xcreate_export_email
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB34_2
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x3d ; .long W_open_e494eeef-.-4 # lea rdi, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x05 ; .long W_mailto_subject_Shared_20Photos_8931618b-.-4 # lea r8, [rip + W_mailto_subject_Shared_20Photos_8931618b]
    .byte 0x48,0x8b,0x1d ; .long __imp_ShellExecuteW-.-4 # mov rbx, qword ptr [rip + __imp_ShellExecuteW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_select_s_e773caaf-.-4 # lea r9, [rip + W_select_s_e773caaf]
    .byte 0x48,0x8d,0x74,0x24,0x30             # lea rsi, [rsp + 48]
    .byte 0xba,0x14,0x01,0x00,0x00             # mov edx, 276
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x05 ; .long W_explorer_exe_3149293b-.-4 # lea r8, [rip + W_explorer_exe_3149293b]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0xd3                            # call rbx
.LBB34_2:
    .byte 0x48,0x8b,0x84,0x24,0x70,0x08,0x00,0x00 # mov rax, qword ptr [rsp + 2160]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB34_4
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x08,0x00,0x00   # add rsp, 2168
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB34_4:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x08,0x00,0x00 # mov rcx, qword ptr [rsp + 2160]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_exif_comment(owner, file_path)
    .def xui_dlg_exif_comment; .scl 2; .type 32; .endef
    .globl xui_dlg_exif_comment
    .p2align 2
xui_dlg_exif_comment:
    .seh_proc xui_dlg_exif_comment
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0xb8,0xd8,0x19,0x00,0x00             # mov eax, 6616
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 6616
    .byte 0x0f,0x29,0xb4,0x24,0xc0,0x19,0x00,0x00 # movaps xmmword ptr [rsp + 6592], xmm6
    .seh_savexmm xmm6, 6592
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0x8c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb8,0x19,0x00,0x00 # mov qword ptr [rsp + 6584], rax
    .byte 0x48,0x8d,0x3d ; .long W_xImgExifDlg_5ef73500-.-4 # lea rdi, [rip + W_xImgExifDlg_5ef73500]
    .byte 0x48,0x8d,0x15 ; .long exif_proc-.-4 # lea rdx, [rip + exif_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x60,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 352
    .byte 0xc7,0x44,0x24,0x28,0xfc,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 508
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_EXIF_Metadata_Lossless_JPEG_Comm_247625f9-.-4 # lea r8, [rip + W_EXIF_Metadata_Lossless_JPEG_Comm_247625f9]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0x9c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rbx
    .byte 0x48,0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 144], 0
    .byte 0x4c,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea r8, [rsp + 136]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8d,0x94,0x24,0x98,0x10,0x00,0x00 # lea rdx, [rsp + 4248]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xmeta_read-.-4          # call xmeta_read
    .byte 0x4c,0x8d,0xbc,0x24,0x30,0x15,0x00,0x00 # lea r15, [rsp + 5424]
    .byte 0x4c,0x8d,0xa4,0x24,0xf0,0x14,0x00,0x00 # lea r12, [rsp + 5360]
    .byte 0x4c,0x8d,0xac,0x24,0x70,0x14,0x00,0x00 # lea r13, [rsp + 5232]
    .byte 0x48,0x8b,0xb4,0x24,0xa8,0x12,0x00,0x00 # mov rsi, qword ptr [rsp + 4776]
    .byte 0x44,0x8b,0xb4,0x24,0xa0,0x12,0x00,0x00 # mov r14d, dword ptr [rsp + 4768]
    .byte 0x8b,0xac,0x24,0xa4,0x12,0x00,0x00   # mov ebp, dword ptr [rsp + 4772]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x15,0x00,0x00 # lea rcx, [rsp + 5488]
    .byte 0x48,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], rcx
    .byte 0x4c,0x89,0x7c,0x24,0x70             # mov qword ptr [rsp + 112], r15
    .byte 0x4c,0x89,0x64,0x24,0x68             # mov qword ptr [rsp + 104], r12
    .byte 0x4c,0x89,0x6c,0x24,0x60             # mov qword ptr [rsp + 96], r13
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x13,0x00,0x00 # lea rcx, [rsp + 5104]
    .byte 0x48,0x89,0x4c,0x24,0x58             # mov qword ptr [rsp + 88], rcx
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x13,0x00,0x00 # lea rcx, [rsp + 4976]
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x12,0x00,0x00 # lea rcx, [rsp + 4848]
    .byte 0x48,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], rcx
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x89,0x6c,0x24,0x38                  # mov dword ptr [rsp + 56], ebp
    .byte 0x44,0x89,0x74,0x24,0x30             # mov dword ptr [rsp + 48], r14d
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x12,0x00,0x00 # lea rcx, [rsp + 4784]
    .byte 0x48,0x89,0x4c,0x24,0x28             # mov qword ptr [rsp + 40], rcx
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_File_s_Format_s_Dimensions_d_x_d_436e31d2-.-4 # lea r9, [rip + W_File_s_Format_s_Dimensions_d_x_d_436e31d2]
    .byte 0x4c,0x8d,0xbc,0x24,0x98,0x08,0x00,0x00 # lea r15, [rsp + 2200]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x82,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 130
    .byte 0xc7,0x44,0x24,0x30,0xdc,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 476
    .byte 0xc7,0x44,0x24,0x28,0x0e,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 14
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x35 ; .long W_STATIC_65e68c48-.-4 # lea r14, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8b,0x2d ; .long __imp_CreateWindowExW-.-4 # mov r13, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SendMessageW-.-4 # mov r12, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x68,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 360
    .byte 0xc7,0x44,0x24,0x28,0x9a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 154
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_JPEG_Comment_Lossless_COM_marker_44e6b416-.-4 # lea r8, [rip + W_JPEG_Comment_Lossless_COM_marker_44e6b416]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8d,0xb4,0x24,0x98,0x00,0x00,0x00 # lea r14, [rsp + 152]
    .byte 0x41,0xb8,0x00,0x08,0x00,0x00        # mov r8d, 2048
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0x84,0x24,0xb4,0x15,0x00,0x00 # lea r8, [rsp + 5556]
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0xc7,0x44,0x24,0x28,0x00,0x04,0x00,0x00 # mov dword ptr [rsp + 40], 1024
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x65,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 101
    .byte 0xc7,0x44,0x24,0x38,0x6e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 110
    .byte 0xc7,0x44,0x24,0x30,0xdc,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 476
    .byte 0xc7,0x44,0x24,0x28,0xb2,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 178
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_EDIT_dadb7f0d-.-4 # lea rdx, [rip + W_EDIT_dadb7f0d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xb9,0xc4,0x10,0x81,0x50        # mov r9d, 1350635716
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x4c,0x89,0xb4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x0f,0xb6,0xd0                       # movzx edx, al
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x48,0x8b,0x2d ; .long __imp_EnableWindow-.-4 # mov rbp, qword ptr [rip + __imp_EnableWindow]
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x6e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 110
    .byte 0xc7,0x44,0x24,0x28,0x32,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 306
    .byte 0xc7,0x44,0x24,0x20,0x22,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 290
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Save_Comment_a04bc7be-.-4 # lea r8, [rip + W_Save_Comment_a04bc7be]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x0f,0xb6,0xd0                       # movzx edx, al
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x32,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 306
    .byte 0xc7,0x44,0x24,0x20,0x9a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 410
    .byte 0x4c,0x8d,0x05 ; .long W_Close_026690e8-.-4 # lea r8, [rip + W_Close_026690e8]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x84,0x24,0xb8,0x19,0x00,0x00 # mov rax, qword ptr [rsp + 6584]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB35_2
    .byte 0x0f,0x28,0xb4,0x24,0xc0,0x19,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 6592]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xd8,0x19,0x00,0x00   # add rsp, 6616
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB35_2:
    .byte 0x48,0x8b,0x8c,0x24,0xb8,0x19,0x00,0x00 # mov rcx, qword ptr [rsp + 6584]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# exif_proc(hwnd, msg, wp, lp)
    .def exif_proc; .scl 3; .type 32; .endef
    .p2align 2
exif_proc:
    .seh_proc exif_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x50,0x0c,0x00,0x00   # sub rsp, 3152
    .seh_stackalloc 3152
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x48,0x0c,0x00,0x00 # mov qword ptr [rsp + 3144], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x40             # lea r9, [rsp + 64]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB36_2
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    jmp .LBB36_11
.LBB36_2:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB36_4
    .byte 0x48,0x8d,0xbc,0x24,0x48,0x04,0x00,0x00 # lea rdi, [rsp + 1096]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB36_11
.LBB36_4:
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB36_10
    .byte 0x66,0x83,0xfe,0x02                  # cmp si, 2
    je .LBB36_9
    .byte 0x0f,0xb7,0xc6                       # movzx eax, si
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB36_10
    .byte 0x49,0x8b,0x4e,0x08                  # mov rcx, qword ptr [r14 + 8]
    .byte 0x4c,0x8d,0xbc,0x24,0x48,0x04,0x00,0x00 # lea r15, [rsp + 1096]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x00,0x04,0x00,0x00        # mov r8d, 1024
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x30             # movups xmmword ptr [rsp + 48], xmm0
    .byte 0x4c,0x8d,0x64,0x24,0x48             # lea r12, [rsp + 72]
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0xc7,0x44,0x24,0x28,0x00,0x04,0x00,0x00 # mov dword ptr [rsp + 40], 1024
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_WideCharToMultiByte-.-4 # call qword ptr [rip + __imp_WideCharToMultiByte]
    .byte 0x49,0x8b,0x0e                       # mov rcx, qword ptr [r14]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xe8 ; .long xmeta_write_jpeg_comment_lossless-.-4 # call xmeta_write_jpeg_comment_lossless
    .byte 0x84,0xc0                            # test al, al
    je .LBB36_9
    .byte 0x48,0x8d,0x15 ; .long W_JPEG_comment_saved_losslessly_ze_ace6a5d5-.-4 # lea rdx, [rip + W_JPEG_comment_saved_losslessly_ze_ace6a5d5]
    .byte 0x4c,0x8d,0x05 ; .long W_EXIF_Comment_7cd006b8-.-4 # lea r8, [rip + W_EXIF_Comment_7cd006b8]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB36_9:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB36_10:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
.LBB36_11:
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x0c,0x00,0x00 # mov rcx, qword ptr [rsp + 3144]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB36_13
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x50,0x0c,0x00,0x00   # add rsp, 3152
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB36_13:
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x0c,0x00,0x00 # mov rcx, qword ptr [rsp + 3144]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_settings(owner)
    .def xui_dlg_settings; .scl 2; .type 32; .endef
    .globl xui_dlg_settings
    .p2align 2
xui_dlg_settings:
    .seh_proc xui_dlg_settings
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x01,0x00,0x00   # sub rsp, 456
    .seh_stackalloc 456
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 432], xmm6
    .seh_savexmm xmm6, 432
    .seh_endprologue
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa8,0x01,0x00,0x00 # mov qword ptr [rsp + 424], rax
    .byte 0x48,0x8d,0x35 ; .long W_xImgSetDlg_ca3a8890-.-4 # lea rsi, [rip + W_xImgSetDlg_ca3a8890]
    .byte 0x48,0x8d,0x15 ; .long settings_proc-.-4 # lea rdx, [rip + settings_proc]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x4a,0x02,0x00,0x00 # mov dword ptr [rsp + 48], 586
    .byte 0xc7,0x44,0x24,0x28,0x1e,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 542
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_Settings_c3618a26-.-4 # lea r8, [rip + W_xImageMachine_Settings_c3618a26]
    .byte 0x48,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], rdi
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x29,0x74,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm6
    .byte 0x48,0xc7,0x84,0x24,0x00,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 256], 0
    .byte 0x8b,0x05 ; .long g_settings-.-4     # mov eax, dword ptr [rip + g_settings]
    .byte 0x89,0x44,0x24,0x74                  # mov dword ptr [rsp + 116], eax
    .byte 0x4c,0x8b,0x35 ; .long __imp_SetWindowLongPtrW-.-4 # mov r14, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x8d,0x44,0x24,0x70             # lea r8, [rsp + 112]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 120
    .byte 0xc7,0x44,0x24,0x28,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 16
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Theme_Mode_2e6fbffa-.-4 # lea r8, [rip + W_Theme_Mode_2e6fbffa]
    .byte 0x48,0x8b,0x1d ; .long __imp_CreateWindowExW-.-4 # mov rbx, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x65,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 101
    .byte 0xc7,0x44,0x24,0x38,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 120
    .byte 0xc7,0x44,0x24,0x30,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 240
    .byte 0xc7,0x44,0x24,0x28,0x0d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 13
    .byte 0xc7,0x44,0x24,0x20,0x91,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 145
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x3d ; .long A_data_66d982d3-.-4 # lea r15, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_Follow_System_Default_27444a31-.-4 # lea r9, [rip + W_Follow_System_Default_27444a31]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x4c,0x8d,0x0d ; .long W_Light_Mode_814d34ce-.-4 # lea r9, [rip + W_Light_Mode_814d34ce]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x4c,0x8d,0x0d ; .long W_Dark_Mode_65b96746-.-4 # lea r9, [rip + W_Dark_Mode_65b96746]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x63,0x05 ; .long g_settings-.-4 # movsxd r8, dword ptr [rip + g_settings]
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0xb6,0x35 ; .long g_settings+4-.-4 # movzx esi, byte ptr [rip + g_settings+4 (auto_update_enabled)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x66,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 102
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x5e,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 350
    .byte 0xc7,0x44,0x24,0x28,0x32,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 50
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_BUTTON_474b80ab-.-4 # lea rdx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Enable_Auto_Update_from_GitHub_R_eb7eaa57-.-4 # lea r8, [rip + W_Enable_Auto_Update_from_GitHub_R_eb7eaa57]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x4c,0x89,0xa4,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r12
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 120
    .byte 0xc7,0x44,0x24,0x28,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 80
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Check_Frequency_2121aee9-.-4 # lea r8, [rip + W_Check_Frequency_2121aee9]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x76,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 118
    .byte 0xc7,0x44,0x24,0x38,0xdc,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 220
    .byte 0xc7,0x44,0x24,0x30,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 240
    .byte 0xc7,0x44,0x24,0x28,0x4d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 77
    .byte 0xc7,0x44,0x24,0x20,0x91,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 145
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_Every_Launch_9c4a723a-.-4 # lea r9, [rip + W_Every_Launch_9c4a723a]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x05 ; .long g_settings+264-.-4 # mov eax, dword ptr [rip + g_settings+264 (update_check_interval_hours)]
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x19,0xed                            # sbb ebp, ebp
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Every_Hour_e7aa4d20-.-4 # lea r9, [rip + W_Every_Hour_e7aa4d20]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x05 ; .long g_settings+264-.-4 # mov eax, dword ptr [rip + g_settings+264 (update_check_interval_hours)]
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x0f,0x44,0xe8                       # cmove ebp, eax
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Every_6_Hours_0ba1db03-.-4 # lea r9, [rip + W_Every_6_Hours_0ba1db03]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x83,0x3d ; .long g_settings+264-.-5 ; .byte 0x06 # cmp dword ptr [rip + g_settings+264 (update_check_interval_hours)], 6
    .byte 0xbe,0x02,0x00,0x00,0x00             # mov esi, 2
    .byte 0x0f,0x45,0xf5                       # cmovne esi, ebp
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Every_12_Hours_c9673620-.-4 # lea r9, [rip + W_Every_12_Hours_c9673620]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x83,0x3d ; .long g_settings+264-.-5 ; .byte 0x0c # cmp dword ptr [rip + g_settings+264 (update_check_interval_hours)], 12
    .byte 0xbd,0x03,0x00,0x00,0x00             # mov ebp, 3
    .byte 0x0f,0x45,0xee                       # cmovne ebp, esi
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Daily_Default_fe58b308-.-4 # lea r9, [rip + W_Daily_Default_fe58b308]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x83,0x3d ; .long g_settings+264-.-5 ; .byte 0x18 # cmp dword ptr [rip + g_settings+264 (update_check_interval_hours)], 24
    .byte 0xbe,0x04,0x00,0x00,0x00             # mov esi, 4
    .byte 0x0f,0x44,0xee                       # cmove ebp, esi
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Weekly_4c01b2c8-.-4 # lea r9, [rip + W_Weekly_4c01b2c8]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x81,0x3d ; .long g_settings+264-.-8 ; .byte 0xa8,0x00,0x00,0x00 # cmp dword ptr [rip + g_settings+264 (update_check_interval_hours)], 168
    .byte 0x41,0xbe,0x05,0x00,0x00,0x00        # mov r14d, 5
    .byte 0x44,0x0f,0x45,0xf5                  # cmovne r14d, ebp
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x4c,0x8d,0x0d ; .long W_Monthly_85220d33-.-4 # lea r9, [rip + W_Monthly_85220d33]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x05 ; .long g_settings+264-.-4 # mov eax, dword ptr [rip + g_settings+264 (update_check_interval_hours)]
    .byte 0x3d,0xd0,0x02,0x00,0x00             # cmp eax, 720
    .byte 0xb9,0x06,0x00,0x00,0x00             # mov ecx, 6
    .byte 0x41,0x0f,0x45,0xce                  # cmovne ecx, r14d
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x99,0xc2                       # setns dl
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB37_2
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Every_d_Hours_Custom_2d5252cc-.-4 # lea r9, [rip + W_Every_d_Hours_Custom_2d5252cc]
    .byte 0x48,0x8d,0xb4,0x24,0x28,0x01,0x00,0x00 # lea rsi, [rsp + 296]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0xc6,0x44,0x24,0x7c,0x01             # mov byte ptr [rsp + 124], 1
    .byte 0x8b,0x05 ; .long g_settings+264-.-4 # mov eax, dword ptr [rip + g_settings+264 (update_check_interval_hours)]
    .byte 0x89,0x44,0x24,0x78                  # mov dword ptr [rsp + 120], eax
    .byte 0xbe,0x07,0x00,0x00,0x00             # mov esi, 7
    jmp .LBB37_3
.LBB37_2:
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x49,0xf1                       # cmovns esi, ecx
.LBB37_3:
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0xb6,0x15 ; .long g_settings+4-.-4 # movzx edx, byte ptr [rip + g_settings+4 (auto_update_enabled)]
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x5f,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 95
    .byte 0xc7,0x44,0x24,0x28,0x70,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 112
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x2d ; .long W_STATIC_65e68c48-.-4 # lea rbp, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_GitHub_Owner_66d75410-.-4 # lea r8, [rip + W_GitHub_Owner_66d75410]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x67,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 103
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x8c,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 140
    .byte 0xc7,0x44,0x24,0x28,0x6d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 109
    .byte 0xc7,0x44,0x24,0x20,0x73,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 115
    .byte 0x4c,0x8d,0x3d ; .long W_EDIT_dadb7f0d-.-4 # lea r15, [rip + W_EDIT_dadb7f0d]
    .byte 0x4c,0x8d,0x05 ; .long g_settings+6-.-4 # lea r8, [rip + g_settings+6 (github_owner)]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rsi
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x2d,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 45
    .byte 0xc7,0x44,0x24,0x28,0x70,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 112
    .byte 0xc7,0x44,0x24,0x20,0x0e,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 270
    .byte 0x4c,0x8d,0x05 ; .long W_Repo_ed528478-.-4 # lea r8, [rip + W_Repo_ed528478]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x68,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 104
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x96,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 150
    .byte 0xc7,0x44,0x24,0x28,0x6d,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 109
    .byte 0xc7,0x44,0x24,0x20,0x40,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 320
    .byte 0x4c,0x8d,0x05 ; .long g_settings+134-.-4 # lea r8, [rip + g_settings+134 (github_repo)]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rsi
    .byte 0x0f,0xb6,0x35 ; .long g_settings+860-.-4 # movzx esi, byte ptr [rip + g_settings+860 (portable_mode)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x69,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 105
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0xcc,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 460
    .byte 0xc7,0x44,0x24,0x28,0x90,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 144
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Portable_Mode_store_settings_DB__f6235ca5-.-4 # lea r8, [rip + W_Portable_Mode_store_settings_DB__f6235ca5]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x4c,0x8b,0x3d ; .long __imp_SetWindowLongPtrW-.-4 # mov r15, qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x89,0xa4,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], r12
    .byte 0x0f,0xb6,0x35 ; .long g_settings+845-.-4 # movzx esi, byte ptr [rip + g_settings+845 (allow_dual_instances)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6a,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 106
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x2c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 300
    .byte 0xc7,0x44,0x24,0x28,0xaa,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 170
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Allow_Dual_Multiple_Instances_d08cee1d-.-4 # lea r8, [rip + W_Allow_Dual_Multiple_Instances_d08cee1d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x89,0xa4,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], r12
    .byte 0x0f,0xb6,0x35 ; .long g_settings+846-.-4 # movzx esi, byte ptr [rip + g_settings+846 (esc_to_exit)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x75,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 117
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x2c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 300
    .byte 0xc7,0x44,0x24,0x28,0xc4,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 196
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Press_Esc_key_to_exit_xImageMach_78c98b30-.-4 # lea r8, [rip + W_Press_Esc_key_to_exit_xImageMach_78c98b30]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x89,0xa4,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], r12
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x82,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 130
    .byte 0xc7,0x44,0x24,0x28,0xe8,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 232
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Mouse_Wheel_Action_fa3dfb48-.-4 # lea r8, [rip + W_Mouse_Wheel_Action_fa3dfb48]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x49,0x89,0xec                       # mov r12, rbp
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6b,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 107
    .byte 0xc7,0x44,0x24,0x38,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 120
    .byte 0xc7,0x44,0x24,0x30,0xd2,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 210
    .byte 0xc7,0x44,0x24,0x28,0xe5,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 229
    .byte 0xc7,0x44,0x24,0x20,0x9b,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 155
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_Zoom_In_Out_bee05058-.-4 # lea r9, [rip + W_Zoom_In_Out_bee05058]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x4c,0x8d,0x0d ; .long W_Next_Previous_Image_bd2874f5-.-4 # lea r9, [rip + W_Next_Previous_Image_bd2874f5]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x4c,0x8d,0x0d ; .long W_Scroll_Vertically_e9a8fb43-.-4 # lea r9, [rip + W_Scroll_Vertically_e9a8fb43]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x63,0x05 ; .long g_settings+816-.-4 # movsxd r8, dword ptr [rip + g_settings+816 (wheel_action)]
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0xb6,0x35 ; .long g_settings+820-.-4 # movzx esi, byte ptr [rip + g_settings+820 (single_click_actual_size)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6c,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 108
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x7c,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 380
    .byte 0xc7,0x44,0x24,0x28,0x06,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 262
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Single_click_toggles_Best_Fit_Ac_a5a181ac-.-4 # lea r8, [rip + W_Single_click_toggles_Best_Fit_Ac_a5a181ac]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xac,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rbp
    .byte 0x0f,0xb6,0x35 ; .long g_settings+821-.-4 # movzx esi, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6d,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 109
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x40,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 320
    .byte 0xc7,0x44,0x24,0x28,0x1e,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 286
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Auto_rotate_images_by_EXIF_orien_dd8dcad7-.-4 # lea r8, [rip + W_Auto_rotate_images_by_EXIF_orien_dd8dcad7]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xac,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rbp
    .byte 0x0f,0xb6,0x35 ; .long g_settings+822-.-4 # movzx esi, byte ptr [rip + g_settings+822 (smooth_scaling)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6e,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 110
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 260
    .byte 0xc7,0x44,0x24,0x28,0x36,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 310
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Smooth_high_quality_scaling_a528fc31-.-4 # lea r8, [rip + W_Smooth_high_quality_scaling_a528fc31]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xac,0x24,0xd8,0x00,0x00,0x00 # mov qword ptr [rsp + 216], rbp
    .byte 0x0f,0xb6,0x35 ; .long g_settings+825-.-4 # movzx esi, byte ptr [rip + g_settings+825 (magnifier_enabled)]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x6f,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 111
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x68,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 360
    .byte 0xc7,0x44,0x24,0x28,0x58,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 344
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Enable_One_Click_Magnifier_hold__056f266d-.-4 # lea r8, [rip + W_Enable_One_Click_Magnifier_hold__056f266d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xac,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rbp
    .byte 0x8b,0x05 ; .long g_settings+828-.-4 # mov eax, dword ptr [rip + g_settings+828 (magnifier_size)]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_d_97d93a4e-.-4 # lea r9, [rip + W_d_97d93a4e]
    .byte 0x48,0x8d,0xb4,0x24,0x28,0x01,0x00,0x00 # lea rsi, [rsp + 296]
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xf2,0x0f,0x10,0x05 ; .long g_settings+832-.-4 # movsd xmm0, qword ptr [rip + g_settings+832 (magnifier_zoom)]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0x4c,0x8d,0x0d ; .long W_1f_d7b2f593-.-4 # lea r9, [rip + W_1f_d7b2f593]
    .byte 0x48,0x8d,0xac,0x24,0x08,0x01,0x00,0x00 # lea rbp, [rsp + 264]
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 65
    .byte 0xc7,0x44,0x24,0x28,0x78,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 376
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Mag_Size_4a91ebc0-.-4 # lea r8, [rip + W_Mag_Size_4a91ebc0]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xe7                       # mov r15, r12
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x70,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 112
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x3c,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 60
    .byte 0xc7,0x44,0x24,0x28,0x75,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 373
    .byte 0xc7,0x44,0x24,0x20,0x54,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 84
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x8d,0x25 ; .long W_EDIT_dadb7f0d-.-4 # lea r12, [rip + W_EDIT_dadb7f0d]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xb9,0x80,0x20,0x81,0x50        # mov r9d, 1350639744
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], rsi
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x2d,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 45
    .byte 0xc7,0x44,0x24,0x28,0x78,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 376
    .byte 0xc7,0x44,0x24,0x20,0x9e,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 158
    .byte 0x4c,0x8d,0x05 ; .long W_Zoom_203a99c1-.-4 # lea r8, [rip + W_Zoom_203a99c1]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x71,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 113
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 55
    .byte 0xc7,0x44,0x24,0x28,0x75,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 373
    .byte 0xc7,0x44,0x24,0x20,0xd0,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 208
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rsi
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x72,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 114
    .byte 0xc7,0x44,0x24,0x38,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 100
    .byte 0xc7,0x44,0x24,0x30,0x6e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 110
    .byte 0xc7,0x44,0x24,0x28,0x75,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 373
    .byte 0xc7,0x44,0x24,0x20,0x18,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 280
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_COMBOBOX_64185edf-.-4 # lea rdx, [rip + W_COMBOBOX_64185edf]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x41,0xb9,0x03,0x00,0x21,0x50        # mov r9d, 1344339971
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_Square_b53e6b03-.-4 # lea r9, [rip + W_Square_b53e6b03]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0x4c,0x8d,0x0d ; .long W_Circle_907efe62-.-4 # lea r9, [rip + W_Circle_907efe62]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x63,0x05 ; .long g_settings+840-.-4 # movsxd r8, dword ptr [rip + g_settings+840 (magnifier_shape)]
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 248]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0xfa,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 250
    .byte 0xc7,0x44,0x24,0x28,0xa0,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 416
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Primary_External_Editor_Hotkey_E_07951e42-.-4 # lea r8, [rip + W_Primary_External_Editor_Hotkey_E_07951e42]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x73,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 115
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xfe,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 510
    .byte 0xc7,0x44,0x24,0x28,0xb6,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 438
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long g_settings+9320-.-4 # lea r8, [rip + g_settings+9320]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb9,0x80,0x00,0x81,0x50        # mov r9d, 1350631552
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xb4,0x24,0x00,0x01,0x00,0x00 # mov qword ptr [rsp + 256], rsi
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0xbe,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 190
    .byte 0xc7,0x44,0x24,0x28,0xd8,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 472
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Windows_File_Associations_b2356a56-.-4 # lea r8, [rip + W_Windows_File_Associations_b2356a56]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x74,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 116
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0xeb,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 235
    .byte 0xc7,0x44,0x24,0x28,0xee,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 494
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x4c,0x8d,0x05 ; .long W_Register_Set_as_Default_App_b780704a-.-4 # lea r8, [rip + W_Register_Set_as_Default_App_b780704a]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x73,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 115
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 540
    .byte 0xc7,0x44,0x24,0x20,0x40,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 320
    .byte 0x4c,0x8d,0x05 ; .long W_Save_Settings_2ffc281a-.-4 # lea r8, [rip + W_Save_Settings_2ffc281a]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 540
    .byte 0xc7,0x44,0x24,0x20,0xbc,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 444
    .byte 0x4c,0x8d,0x05 ; .long W_Cancel_e3b0f7ee-.-4 # lea r8, [rip + W_Cancel_e3b0f7ee]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x0f,0xb6,0x44,0x24,0x70             # movzx eax, byte ptr [rsp + 112]
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 424]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB37_5
    .byte 0x0f,0x28,0xb4,0x24,0xb0,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 432]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x01,0x00,0x00   # add rsp, 456
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB37_5:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 424]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# settings_proc(hwnd, msg, wp, lp)
    .def settings_proc; .scl 3; .type 32; .endef
    .p2align 2
settings_proc:
    .seh_proc settings_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x78                  # sub rsp, 120
    .seh_stackalloc 120
    .seh_endprologue
    .byte 0x4d,0x89,0xce                       # mov r14, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x28             # lea r9, [rsp + 40]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB38_2
    .byte 0x48,0x8b,0x44,0x24,0x28             # mov rax, qword ptr [rsp + 40]
    jmp .LBB38_36
.LBB38_2:
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    jne .LBB38_4
    .byte 0x48,0x8d,0x7c,0x24,0x30             # lea rdi, [rsp + 48]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB38_36
.LBB38_4:
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB38_32
    .byte 0x83,0xfb,0x66                       # cmp ebx, 102
    je .LBB38_8
    .byte 0x81,0xfb,0x65,0x00,0x01,0x00        # cmp ebx, 65637
    jne .LBB38_9
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x4f,0x50                  # mov rcx, qword ptr [rdi + 80]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x8f,0x88,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 136]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x4f,0x78                  # mov rcx, qword ptr [rdi + 120]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x8f,0x80,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 128]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x8f,0x90,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 144]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x85,0x01,0x00,0x00        # mov r9d, 389
    .byte 0xff,0x15 ; .long __imp_RedrawWindow-.-4 # call qword ptr [rip + __imp_RedrawWindow]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB38_36
.LBB38_32:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0xfd,0x10                       # cmp ebp, 16
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB38_35
    .byte 0x80,0x3f,0x00                       # cmp byte ptr [rdi], 0
    jne .LBB38_35
    .byte 0x8b,0x4f,0x04                       # mov ecx, dword ptr [rdi + 4]
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    jmp .LBB38_35
.LBB38_8:
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB38_36
.LBB38_9:
    .byte 0x66,0x83,0xfb,0x01                  # cmp bx, 1
    je .LBB38_18
    .byte 0x0f,0xb7,0xc3                       # movzx eax, bx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB38_30
    .byte 0x83,0xf8,0x74                       # cmp eax, 116
    jne .LBB38_35
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_register_file_assocs-.-4 # call xsettings_register_file_assocs
    .byte 0x84,0xc0                            # test al, al
    je .LBB38_13
    .byte 0xe8 ; .long xsettings_open_default_apps-.-4 # call xsettings_open_default_apps
    .byte 0x84,0xc0                            # test al, al
    je .LBB38_17
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB38_36
.LBB38_30:
    .byte 0x8b,0x4f,0x04                       # mov ecx, dword ptr [rdi + 4]
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    jmp .LBB38_31
.LBB38_18:
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SendMessageW-.-4 # mov r12, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x05 ; .long g_settings-.-4     # mov dword ptr [rip + g_settings], eax
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+4-.-4 # sete byte ptr [rip + g_settings+4 (auto_update_enabled)]
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    ja .LBB38_20
    .byte 0x83,0xe0,0x07                       # and eax, 7
    .byte 0x48,0x8d,0x0d ; .long k_upd_freq_hours-.-4 # lea rcx, [rip + k_upd_freq_hours]
    .byte 0x48,0x8d,0x04,0x81                  # lea rax, [rcx + 4*rax]
    jmp .LBB38_23
.LBB38_20:
    .byte 0x83,0xf8,0x07                       # cmp eax, 7
    jne .LBB38_24
    .byte 0x80,0x7f,0x0c,0x00                  # cmp byte ptr [rdi + 12], 0
    je .LBB38_24
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
.LBB38_23:
    .byte 0x8b,0x00                            # mov eax, dword ptr [rax]
    .byte 0x89,0x05 ; .long g_settings+264-.-4 # mov dword ptr [rip + g_settings+264 (update_check_interval_hours)], eax
.LBB38_24:
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x8d,0x15 ; .long g_settings+6-.-4 # lea rdx, [rip + g_settings+6 (github_owner)]
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetWindowTextW-.-4 # mov r13, qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x48,0x8d,0x15 ; .long g_settings+134-.-4 # lea rdx, [rip + g_settings+134 (github_repo)]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x4f,0x40                  # mov rcx, qword ptr [rdi + 64]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetWindowLongPtrW-.-4 # mov r15, qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+845-.-4 # sete byte ptr [rip + g_settings+845 (allow_dual_instances)]
    .byte 0x48,0x8b,0x4f,0x48                  # mov rcx, qword ptr [rdi + 72]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+846-.-4 # sete byte ptr [rip + g_settings+846 (esc_to_exit)]
    .byte 0x48,0x8b,0x4f,0x50                  # mov rcx, qword ptr [rdi + 80]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x05 ; .long g_settings+816-.-4 # mov dword ptr [rip + g_settings+816 (wheel_action)], eax
    .byte 0x48,0x8b,0x4f,0x58                  # mov rcx, qword ptr [rdi + 88]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+820-.-4 # sete byte ptr [rip + g_settings+820 (single_click_actual_size)]
    .byte 0x48,0x8b,0x4f,0x60                  # mov rcx, qword ptr [rdi + 96]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+821-.-4 # sete byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x8b,0x4f,0x68                  # mov rcx, qword ptr [rdi + 104]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+822-.-4 # sete byte ptr [rip + g_settings+822 (smooth_scaling)]
    .byte 0x48,0x8b,0x4f,0x70                  # mov rcx, qword ptr [rdi + 112]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0x05 ; .long g_settings+825-.-4 # sete byte ptr [rip + g_settings+825 (magnifier_enabled)]
    .byte 0x48,0x8b,0x4f,0x78                  # mov rcx, qword ptr [rdi + 120]
    .byte 0x4c,0x8d,0x7c,0x24,0x30             # lea r15, [rsp + 48]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wtoi-.-4               # call _wtoi
    .byte 0x89,0x05 ; .long g_settings+828-.-4 # mov dword ptr [rip + g_settings+828 (magnifier_size)], eax
    .byte 0x48,0x8b,0x8f,0x80,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 128]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long wcstod-.-4              # call wcstod
    .byte 0xf2,0x0f,0x11,0x05 ; .long g_settings+832-.-4 # movsd qword ptr [rip + g_settings+832 (magnifier_zoom)], xmm0
    .byte 0x48,0x8b,0x8f,0x88,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 136]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x05 ; .long g_settings+840-.-4 # mov dword ptr [rip + g_settings+840 (magnifier_shape)], eax
    .byte 0x48,0x8b,0x8f,0x90,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 144]
    .byte 0x48,0x8d,0x15 ; .long g_settings+9320-.-4 # lea rdx, [rip + g_settings+9320]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x83,0x3d ; .long g_settings+9188-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings+9188 (editor_count)], 0
    jne .LBB38_26
    .byte 0xc7,0x05 ; .long g_settings+9188-.-8 ; .byte 0x01,0x00,0x00,0x00 # mov dword ptr [rip + g_settings+9188 (editor_count)], 1
.LBB38_26:
    .byte 0x48,0x8b,0x4f,0x38                  # mov rcx, qword ptr [rdi + 56]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x38,0x0d ; .long g_settings+860-.-4 # cmp byte ptr [rip + g_settings+860 (portable_mode)], cl
    jne .LBB38_27
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    jmp .LBB38_29
.LBB38_27:
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xsettings_set_portable-.-4 # call xsettings_set_portable
.LBB38_29:
    .byte 0x8b,0x0d ; .long g_settings-.-4     # mov ecx, dword ptr [rip + g_settings]
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0xc6,0x07,0x01                       # mov byte ptr [rdi], 1
.LBB38_31:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB38_35:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
.LBB38_36:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB38_38
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB38_13:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_register_Windows_file__16ebaa78-.-4 # lea rdx, [rip + W_Could_not_register_Windows_file__16ebaa78]
    .byte 0x4c,0x8d,0x05 ; .long W_Default_App_7b47940b-.-4 # lea r8, [rip + W_Default_App_7b47940b]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x10,0x00,0x00,0x00        # mov r9d, 16
    jmp .LBB38_14
.LBB38_17:
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_has_been_registere_240af00a-.-4 # lea rdx, [rip + W_xImageMachine_has_been_registere_240af00a]
    .byte 0x4c,0x8d,0x05 ; .long W_Default_App_7b47940b-.-4 # lea r8, [rip + W_Default_App_7b47940b]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
.LBB38_14:
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB38_36
.LBB38_38:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_update_available(owner, rel)
    .def xui_dlg_update_available; .scl 2; .type 32; .endef
    .globl xui_dlg_update_available
    .p2align 2
xui_dlg_update_available:
    .seh_proc xui_dlg_update_available
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x90,0x03,0x00,0x00   # sub rsp, 912
    .seh_stackalloc 912
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x03,0x00,0x00 # movaps xmmword ptr [rsp + 896], xmm6
    .seh_savexmm xmm6, 896
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x78,0x03,0x00,0x00 # mov qword ptr [rsp + 888], rax
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB39_30
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8d,0x3d ; .long W_xImgUpdateDlg_3b1de0d5-.-4 # lea rdi, [rip + W_xImgUpdateDlg_3b1de0d5]
    .byte 0x48,0x8d,0x15 ; .long update_dlg_proc-.-4 # lea rdx, [rip + update_dlg_proc]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0xc6,0x44,0x24,0x48,0x00             # mov byte ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x56,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 342
    .byte 0xc7,0x44,0x24,0x28,0xf4,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 500
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_Update_Available_b3b7baa0-.-4 # lea r8, [rip + W_xImageMachine_Update_Available_b3b7baa0]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb9,0x00,0x00,0xc8,0x80        # mov r9d, -2134376448
    .byte 0xe8 ; .long create_modal_window-.-4 # call create_modal_window
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB39_30
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x8d,0xb4,0x24,0xe0,0x00,0x00,0x00 # lea r14, [rsp + 224]
    .byte 0x41,0xb8,0x98,0x02,0x00,0x00        # mov r8d, 664
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xc7,0x84,0x24,0x68,0x03,0x00,0x00,0x22,0x01,0x00,0x00 # mov dword ptr [rsp + 872], 290
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm6
    .byte 0x80,0x3b,0x00                       # cmp byte ptr [rbx], 0
    .byte 0x4c,0x8d,0x05 ; .long A_new_8ccd617e-.-4 # lea r8, [rip + A_new_8ccd617e]
    .byte 0x4c,0x0f,0x45,0xc3                  # cmovne r8, rbx
    .byte 0x4c,0x8d,0x7c,0x24,0x60             # lea r15, [rsp + 96]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0xc7,0x44,0x24,0x28,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 64
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_A_new_version_of_xImageMachine_s_b9284036-.-4 # lea r9, [rip + W_A_new_version_of_xImageMachine_s_b9284036]
    .byte 0xba,0xa0,0x00,0x00,0x00             # mov edx, 160
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x02,0x00,0x00 # lea rcx, [rsp + 544]
    .byte 0x4c,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], r15
    .byte 0x48,0x8d,0x05 ; .long W_1_5_0_d874afe2-.-4 # lea rax, [rip + W_1_5_0_d874afe2]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_Installed_v_s_Latest_s_2a0ad183-.-4 # lea r9, [rip + W_Installed_v_s_Latest_s_2a0ad183]
    .byte 0xba,0xa0,0x00,0x00,0x00             # mov edx, 160
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 160
    .byte 0xc7,0x44,0x24,0x28,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 68
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Release_Notes_ec407753-.-4 # lea r8, [rip + W_Release_Notes_ec407753]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0xb9,0x00,0x20,0x00,0x00             # mov ecx, 8192
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB39_3
    .byte 0x80,0xbb,0xcc,0x00,0x00,0x00,0x00   # cmp byte ptr [rbx + 204], 0
    je .LBB39_18
    .byte 0xb9,0x00,0x10,0x00,0x00             # mov ecx, 4096
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB39_18
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8d,0x83,0xcc,0x00,0x00,0x00   # lea r8, [rbx + 204]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x00,0x10,0x00,0x00 # mov dword ptr [rsp + 40], 4096
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x41,0x0f,0xb7,0x17                  # movzx edx, word ptr [r15]
    .byte 0x66,0x85,0xd2                       # test dx, dx
    je .LBB39_17
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x31,0xc0                            # xor eax, eax
.LBB39_8:  # inner loop
    .byte 0x66,0x83,0xfa,0x0a                  # cmp dx, 10
    je .LBB39_13
    .byte 0x44,0x0f,0xb7,0xc2                  # movzx r8d, dx
    .byte 0x41,0x83,0xf8,0x0d                  # cmp r8d, 13
    jne .LBB39_14
    .byte 0x66,0x43,0xc7,0x04,0x66,0x0d,0x00   # mov word ptr [r14 + 2*r12], 13
    .byte 0x66,0x41,0x83,0x7c,0x47,0x02,0x0a   # cmp word ptr [r15 + 2*rax + 2], 10
    .byte 0x66,0x43,0xc7,0x44,0x66,0x02,0x0a,0x00 # mov word ptr [r14 + 2*r12 + 2], 10
    jne .LBB39_12
    .byte 0x48,0xff,0xc0                       # inc rax
.LBB39_12:
    .byte 0x49,0x89,0xcc                       # mov r12, rcx
    jmp .LBB39_15
.LBB39_13:
    .byte 0x43,0xc7,0x04,0x66,0x0d,0x00,0x0a,0x00 # mov dword ptr [r14 + 2*r12], 655373
    .byte 0x49,0x89,0xcc                       # mov r12, rcx
    jmp .LBB39_15
.LBB39_14:
    .byte 0x66,0x43,0x89,0x14,0x66             # mov word ptr [r14 + 2*r12], dx
    .byte 0x49,0xff,0xc4                       # inc r12
.LBB39_15:
    .byte 0x41,0x0f,0xb7,0x54,0x47,0x02        # movzx edx, word ptr [r15 + 2*rax + 2]
    .byte 0x66,0x85,0xd2                       # test dx, dx
    je .LBB39_17
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x49,0x8d,0x4c,0x24,0x02             # lea rcx, [r12 + 2]
    .byte 0x48,0x81,0xf9,0x00,0x20,0x00,0x00   # cmp rcx, 8192
    jb .LBB39_8
.LBB39_17:
    .byte 0x66,0x43,0xc7,0x04,0x66,0x00,0x00   # mov word ptr [r14 + 2*r12], 0
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x66,0x41,0x83,0x3e,0x00             # cmp word ptr [r14], 0
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    jne .LBB39_19
.LBB39_18:
    .byte 0x4c,0x8d,0x05 ; .long W_A_new_version_of_xImageMachine_i_4fe4dfa6-.-4 # lea r8, [rip + W_A_new_version_of_xImageMachine_i_4fe4dfa6]
    .byte 0xba,0x00,0x20,0x00,0x00             # mov edx, 8192
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    jmp .LBB39_19
.LBB39_3:
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
.LBB39_19:
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x65,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 101
    .byte 0xc7,0x44,0x24,0x38,0xb8,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 184
    .byte 0xc7,0x44,0x24,0x30,0xd4,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 468
    .byte 0xc7,0x44,0x24,0x28,0x5a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 90
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_EDIT_dadb7f0d-.-4 # lea rdx, [rip + W_EDIT_dadb7f0d]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x44,0x08,0xa1,0x50        # mov r9d, 1352730692
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0x84,0x24,0x60,0x03,0x00,0x00 # mov qword ptr [rsp + 864], rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 864]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x80,0xbb,0xcc,0x11,0x00,0x00,0x00   # cmp byte ptr [rbx + 4556], 0
    .byte 0x0f,0xb6,0x83,0xcc,0x10,0x00,0x00   # movzx eax, byte ptr [rbx + 4300]
    je .LBB39_24
    .byte 0xc7,0x84,0x24,0x70,0x03,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 880], 1
    .byte 0x84,0xc0                            # test al, al
    je .LBB39_22
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x66,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 102
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x76,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 118
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 301
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x8d,0x15 ; .long W_BUTTON_474b80ab-.-4 # lea rdx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_View_on_GitHub_10067dd6-.-4 # lea r8, [rip + W_View_on_GitHub_10067dd6]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB39_22:
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x01,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 1
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x8e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 142
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 301
    .byte 0xc7,0x44,0x24,0x20,0xfc,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 252
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Download_Update_79c38e55-.-4 # lea r8, [rip + W_Download_Update_79c38e55]
    jmp .LBB39_23
.LBB39_24:
    .byte 0x84,0xc0                            # test al, al
    je .LBB39_26
    .byte 0xc7,0x84,0x24,0x70,0x03,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 880], 2
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x66,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 102
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x8e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 142
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 301
    .byte 0xc7,0x44,0x24,0x20,0xfc,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 252
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Open_Release_Page_9ebe9849-.-4 # lea r8, [rip + W_Open_Release_Page_9ebe9849]
.LBB39_23:
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 301
    .byte 0xc7,0x44,0x24,0x20,0x92,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 402
    .byte 0x4c,0x8d,0x05 ; .long W_Later_7e7df039-.-4 # lea r8, [rip + W_Later_7e7df039]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0x41,0xff,0xd7                       # call r15
.LBB39_27:
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x4c,0x8d,0x84,0x24,0xe0,0x00,0x00,0x00 # lea r8, [rsp + 224]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB39_29
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
.LBB39_29:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x8b,0xac,0x24,0x6c,0x03,0x00,0x00   # mov ebp, dword ptr [rsp + 876]
.LBB39_30:
    .byte 0x48,0x8b,0x84,0x24,0x78,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 888]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB39_32
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x0f,0x28,0xb4,0x24,0x80,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 896]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x90,0x03,0x00,0x00   # add rsp, 912
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB39_26:
    .byte 0xc7,0x84,0x24,0x70,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 880], 0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 2
    .byte 0xc7,0x44,0x24,0x38,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 30
    .byte 0xc7,0x44,0x24,0x30,0x52,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 82
    .byte 0xc7,0x44,0x24,0x28,0x2d,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 301
    .byte 0xc7,0x44,0x24,0x20,0x92,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 402
    .byte 0x48,0x8d,0x15 ; .long W_BUTTON_474b80ab-.-4 # lea rdx, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_OK_3eb56497-.-4 # lea r8, [rip + W_OK_3eb56497]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x0b,0x00,0x01,0x50        # mov r9d, 1342242827
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    jmp .LBB39_27
.LBB39_32:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 888]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# update_dlg_proc(hwnd, msg, wp, lp)
    .def update_dlg_proc; .scl 3; .type 32; .endef
    .p2align 2
update_dlg_proc:
    .seh_proc update_dlg_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x00,0x00,0x00   # sub rsp, 200
    .seh_stackalloc 200
    .seh_endprologue
    .byte 0x4d,0x89,0xce                       # mov r14, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x81,0xfd,0x38,0x01,0x00,0x00        # cmp ebp, 312
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB40_3
    .byte 0x48,0x8b,0x87,0x80,0x02,0x00,0x00   # mov rax, qword ptr [rdi + 640]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x4c,0x39,0xf0                       # cmp rax, r14
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x08,0xc8                            # or al, cl
    jne .LBB40_7
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme+44-.-4     # mov edx, dword ptr [rip + g_theme+44]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+88-.-4 # mov rax, qword ptr [rip + g_theme+88]
    jmp .LBB40_20
.LBB40_3:
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    jne .LBB40_8
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB40_20
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB40_9
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x7c,0x24,0x60             # lea r15, [rsp + 96]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x8b,0x1d ; .long __imp_FillRect-.-4 # mov rbx, qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd3                            # call rbx
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0x8b,0x87,0x88,0x02,0x00,0x00        # mov eax, dword ptr [rdi + 648]
    .byte 0x89,0x44,0x24,0x54                  # mov dword ptr [rsp + 84], eax
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+80-.-4 # mov r8, qword ptr [rip + g_theme+80]
    .byte 0x48,0x8d,0x54,0x24,0x50             # lea rdx, [rsp + 80]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0xd3                            # call rbx
    .byte 0x44,0x8b,0x05 ; .long g_theme+20-.-4 # mov r8d, dword ptr [rip + g_theme+20]
    .byte 0x4c,0x8b,0x2d ; .long __imp_CreatePen-.-4 # mov r13, qword ptr [rip + __imp_CreatePen]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x1d ; .long __imp_SelectObject-.-4 # mov rbx, qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x44,0x8b,0x87,0x88,0x02,0x00,0x00   # mov r8d, dword ptr [rdi + 648]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0x44,0x8b,0x87,0x88,0x02,0x00,0x00   # mov r8d, dword ptr [rdi + 648]
    .byte 0x8b,0x54,0x24,0x68                  # mov edx, dword ptr [rsp + 104]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_LineTo-.-4   # call qword ptr [rip + __imp_LineTo]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x8b,0x0d ; .long g_theme+32-.-4     # mov ecx, dword ptr [rip + g_theme+32]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x44,0x8b,0x05 ; .long g_theme+32-.-4 # mov r8d, dword ptr [rip + g_theme+32]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0xc7,0x44,0x24,0x20,0x34,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 52
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x41,0xb9,0x32,0x00,0x00,0x00        # mov r9d, 50
    .byte 0xff,0x15 ; .long __imp_Ellipse-.-4  # call qword ptr [rip + __imp_Ellipse]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xdd                       # mov rbp, rbx
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x8b,0x3d ; .long __imp_DeleteObject-.-4 # mov r15, qword ptr [rip + __imp_DeleteObject]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0xff,0xff,0xff,0x00        # mov r8d, 16777215
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x21,0x00,0x00,0x00             # mov edx, 33
    .byte 0x41,0xb8,0x2a,0x00,0x00,0x00        # mov r8d, 42
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x48,0x8b,0x1d ; .long __imp_MoveToEx-.-4 # mov rbx, qword ptr [rip + __imp_MoveToEx]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x21,0x00,0x00,0x00             # mov edx, 33
    .byte 0x41,0xb8,0x1b,0x00,0x00,0x00        # mov r8d, 27
    .byte 0x4c,0x8b,0x2d ; .long __imp_LineTo-.-4 # mov r13, qword ptr [rip + __imp_LineTo]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x1b,0x00,0x00,0x00             # mov edx, 27
    .byte 0x41,0xb8,0x21,0x00,0x00,0x00        # mov r8d, 33
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x21,0x00,0x00,0x00             # mov edx, 33
    .byte 0x41,0xb8,0x1b,0x00,0x00,0x00        # mov r8d, 27
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x27,0x00,0x00,0x00             # mov edx, 39
    .byte 0x41,0xb8,0x21,0x00,0x00,0x00        # mov r8d, 33
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SetTextColor-.-4 # mov r13, qword ptr [rip + __imp_SetTextColor]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x15 ; .long g_theme+120-.-4 # mov rdx, qword ptr [rip + g_theme+120]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0xb8,0x3e,0x00,0x00,0x00,0x11,0x00,0x00,0x00 # movabs rax, 73014444094
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x8b,0x44,0x24,0x68                  # mov eax, dword ptr [rsp + 104]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x89,0x44,0x24,0x48                  # mov dword ptr [rsp + 72], eax
    .byte 0xc7,0x44,0x24,0x4c,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 76], 36
    .byte 0xc7,0x44,0x24,0x20,0x24,0x88,0x00,0x00 # mov dword ptr [rsp + 32], 34852
    .byte 0x4c,0x8b,0x25 ; .long __imp_DrawTextW-.-4 # mov r12, qword ptr [rip + __imp_DrawTextW]
    .byte 0x4c,0x8d,0x4c,0x24,0x40             # lea r9, [rsp + 64]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0xb8,0x3e,0x00,0x00,0x00,0x24,0x00,0x00,0x00 # movabs rax, 154618822718
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x8b,0x44,0x24,0x68                  # mov eax, dword ptr [rsp + 104]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0xc7,0x44,0x24,0x3c,0x36,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 54
    .byte 0x48,0x81,0xc7,0x40,0x01,0x00,0x00   # add rdi, 320
    .byte 0xc7,0x44,0x24,0x20,0x24,0x88,0x00,0x00 # mov dword ptr [rsp + 32], 34852
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB40_19
.LBB40_7:
    .byte 0x48,0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 112], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0xb9,0x38,0x01,0x00,0x00             # mov ecx, 312
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long handle_common_theme_msg-.-4 # call handle_common_theme_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB40_16
.LBB40_8:
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    jmp .LBB40_20
.LBB40_9:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x81,0xfd,0x11,0x01,0x00,0x00        # cmp ebp, 273
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB40_14
    .byte 0x66,0x83,0xfb,0x66                  # cmp bx, 102
    je .LBB40_17
    .byte 0x0f,0xb7,0xc3                       # movzx eax, bx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB40_15
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB40_16
    .byte 0x8b,0x87,0x90,0x02,0x00,0x00        # mov eax, dword ptr [rdi + 656]
    .byte 0x89,0x87,0x8c,0x02,0x00,0x00        # mov dword ptr [rdi + 652], eax
    jmp .LBB40_18
.LBB40_14:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0xfd,0x10                       # cmp ebp, 16
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB40_16
.LBB40_15:
    .byte 0xc7,0x87,0x8c,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rdi + 652], 0
    jmp .LBB40_18
.LBB40_16:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
    jmp .LBB40_20
.LBB40_17:
    .byte 0xc7,0x87,0x8c,0x02,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rdi + 652], 2
.LBB40_18:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB40_19:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB40_20:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB40_22
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB40_22:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_dlg_capture_overlay(owner, full_screen, freehand)
    .def xui_dlg_capture_overlay; .scl 2; .type 32; .endef
    .globl xui_dlg_capture_overlay
    .p2align 2
xui_dlg_capture_overlay:
    .seh_proc xui_dlg_capture_overlay
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xc8,0x00,0x00,0x00   # sub rsp, 200
    .seh_stackalloc 200
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm6
    .seh_savexmm xmm6, 176
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB41_1
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8d,0x35 ; .long W_xImgCapOverlay_0605eb69-.-4 # lea r14, [rip + W_xImgCapOverlay_0605eb69]
    .byte 0x48,0x8d,0x15 ; .long cap_proc-.-4  # lea rdx, [rip + cap_proc]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long register_dlg_class-.-4  # call register_dlg_class
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetSystemMetrics-.-4 # mov r13, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0xb9,0x4c,0x00,0x00,0x00             # mov ecx, 76
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x4d,0x00,0x00,0x00             # mov ecx, 77
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
    .byte 0xb9,0x4e,0x00,0x00,0x00             # mov ecx, 78
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0xb9,0x4f,0x00,0x00,0x00             # mov ecx, 79
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm6
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x44,0x89,0x64,0x24,0x30             # mov dword ptr [rsp + 48], r12d
    .byte 0x44,0x89,0x7c,0x24,0x28             # mov dword ptr [rsp + 40], r15d
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x4c,0x8d,0x05 ; .long W_Capture_bda5da02-.-4 # lea r8, [rip + W_Capture_bda5da02]
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x00,0x00,0x00,0x90        # mov r9d, -1879048192
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x0f,0x11,0x74,0x24,0x70             # movups xmmword ptr [rsp + 112], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x90,0x00,0x00,0x00 # movups xmmword ptr [rsp + 144], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x80,0x00,0x00,0x00 # movups xmmword ptr [rsp + 128], xmm6
    .byte 0x48,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 160], 0
    .byte 0x48,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], rdi
    .byte 0x88,0x5c,0x24,0x70                  # mov byte ptr [rsp + 112], bl
    .byte 0x4c,0x8d,0x44,0x24,0x68             # lea r8, [rsp + 104]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0xba,0x03,0x7f,0x00,0x00             # mov edx, 32515
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_LoadCursorW-.-4 # call qword ptr [rip + __imp_LoadCursorW]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_SetCursor-.-4 # call qword ptr [rip + __imp_SetCursor]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long run_modal-.-4           # call run_modal
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    jmp .LBB41_3
.LBB41_1:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB41_3:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB41_5
    .byte 0x0f,0x28,0xb4,0x24,0xb0,0x00,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 176]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x00,0x00,0x00   # add rsp, 200
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB41_5:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# cap_proc(hwnd, msg, wp, lp)
    .def cap_proc; .scl 3; .type 32; .endef
    .p2align 2
cap_proc:
    .seh_proc cap_proc
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xb8,0x00,0x00,0x00   # sub rsp, 184
    .seh_stackalloc 184
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x41,0xbc,0x01,0x00,0x00,0x00        # mov r12d, 1
    .byte 0x83,0xfd,0x14                       # cmp ebp, 20
    je .LBB42_20
    .byte 0x81,0xfd,0x00,0x01,0x00,0x00        # cmp ebp, 256
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x48,0x83,0xfb,0x1b                  # cmp rbx, 27
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB42_3
.LBB42_2:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    jmp .LBB42_20
.LBB42_3:
    .byte 0x83,0xfd,0x0f                       # cmp ebp, 15
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB42_11
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x54,0x24,0x58             # lea rdx, [rsp + 88]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x8b,0x54,0x24,0x60                  # mov edx, dword ptr [rsp + 96]
    .byte 0x44,0x8b,0x44,0x24,0x64             # mov r8d, dword ptr [rsp + 100]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x8b,0x44,0x24,0x60                  # mov eax, dword ptr [rsp + 96]
    .byte 0x8b,0x4c,0x24,0x64                  # mov ecx, dword ptr [rsp + 100]
    .byte 0x49,0x8b,0x55,0x00                  # mov rdx, qword ptr [r13]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc6,0x44,0x24,0x30,0x00             # mov byte ptr [rsp + 48], 0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x41,0x80,0x7d,0x18,0x01             # cmp byte ptr [r13 + 24], 1
    jne .LBB42_10
    .byte 0x4c,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], r15
    .byte 0x41,0x80,0x7d,0x08,0x00             # cmp byte ptr [r13 + 8], 0
    .byte 0xb8,0xff,0x50,0x28,0x00             # mov eax, 2642175
    .byte 0x41,0xb8,0x38,0xbd,0xf8,0x00        # mov r8d, 16301368
    .byte 0x44,0x0f,0x45,0xc0                  # cmovne r8d, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x8b,0x3d ; .long __imp_SelectObject-.-4 # mov r15, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x41,0x80,0x7d,0x08,0x01             # cmp byte ptr [r13 + 8], 1
    jne .LBB42_8
    .byte 0x45,0x8b,0x45,0x38                  # mov r8d, dword ptr [r13 + 56]
    .byte 0x41,0x83,0xf8,0x02                  # cmp r8d, 2
    jl .LBB42_8
    .byte 0x49,0x8b,0x55,0x30                  # mov rdx, qword ptr [r13 + 48]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_Polyline-.-4 # call qword ptr [rip + __imp_Polyline]
    jmp .LBB42_9
.LBB42_11:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x81,0xfd,0x01,0x02,0x00,0x00        # cmp ebp, 513
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB42_15
    .byte 0xc6,0x40,0x18,0x01                  # mov byte ptr [rax + 24], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x15 ; .long __imp_SetCapture-.-4 # call qword ptr [rip + __imp_SetCapture]
    .byte 0x66,0x0f,0x6e,0xc7                  # movd xmm0, edi
    .byte 0x66,0x0f,0x70,0xc0,0x00             # pshufd xmm0, xmm0, 0
    .byte 0x66,0x0f,0x61,0xc0                  # punpcklwd xmm0, xmm0
    .byte 0x66,0x0f,0x72,0xe0,0x10             # psrad xmm0, 16
    .byte 0xf3,0x0f,0x7f,0x46,0x1c             # movdqu xmmword ptr [rsi + 28], xmm0
    .byte 0x80,0x7e,0x08,0x01                  # cmp byte ptr [rsi + 8], 1
    jne .LBB42_14
    .byte 0xc7,0x46,0x38,0x01,0x00,0x00,0x00   # mov dword ptr [rsi + 56], 1
    .byte 0x48,0x8b,0x4e,0x30                  # mov rcx, qword ptr [rsi + 48]
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x89,0x46,0x30                  # mov qword ptr [rsi + 48], rax
    .byte 0x48,0x8b,0x4e,0x1c                  # mov rcx, qword ptr [rsi + 28]
    .byte 0x48,0x89,0x08                       # mov qword ptr [rax], rcx
.LBB42_14:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    jmp .LBB42_20
.LBB42_15:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x81,0xfd,0x00,0x02,0x00,0x00        # cmp ebp, 512
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB42_22
    .byte 0x80,0x78,0x18,0x01                  # cmp byte ptr [rax + 24], 1
    jne .LBB42_31
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0xc4,0xc7,0x01             # pinsrw xmm0, edi, 1
    .byte 0xc1,0xef,0x10                       # shr edi, 16
    .byte 0x66,0x0f,0xc4,0xc7,0x03             # pinsrw xmm0, edi, 3
    .byte 0x66,0x0f,0x72,0xe0,0x10             # psrad xmm0, 16
    .byte 0x66,0x0f,0xd6,0x40,0x24             # movq qword ptr [rax + 36], xmm0
    .byte 0x80,0x78,0x08,0x01                  # cmp byte ptr [rax + 8], 1
    jne .LBB42_19
    .byte 0x8b,0x48,0x38                       # mov ecx, dword ptr [rax + 56]
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x48,0x63,0xd1                       # movsxd rdx, ecx
    .byte 0x48,0xc1,0xe2,0x03                  # shl rdx, 3
    .byte 0x48,0x8b,0x48,0x30                  # mov rcx, qword ptr [rax + 48]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x89,0x47,0x30                  # mov qword ptr [rdi + 48], rax
    .byte 0x48,0x63,0x4f,0x38                  # movsxd rcx, dword ptr [rdi + 56]
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x57,0x38                       # mov dword ptr [rdi + 56], edx
    .byte 0x48,0x8b,0x57,0x24                  # mov rdx, qword ptr [rdi + 36]
    .byte 0x48,0x89,0x14,0xc8                  # mov qword ptr [rax + 8*rcx], rdx
.LBB42_19:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB42_20
.LBB42_8:
    .byte 0x41,0x8b,0x45,0x28                  # mov eax, dword ptr [r13 + 40]
    .byte 0x45,0x8b,0x4d,0x24                  # mov r9d, dword ptr [r13 + 36]
    .byte 0x41,0x8b,0x55,0x1c                  # mov edx, dword ptr [r13 + 28]
    .byte 0x45,0x8b,0x45,0x20                  # mov r8d, dword ptr [r13 + 32]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_Rectangle-.-4 # call qword ptr [rip + __imp_Rectangle]
.LBB42_9:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8b,0x54,0x24,0x48             # mov rdx, qword ptr [rsp + 72]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x8b,0x7c,0x24,0x50             # mov r15, qword ptr [rsp + 80]
.LBB42_10:
    .byte 0x44,0x8b,0x4c,0x24,0x60             # mov r9d, dword ptr [rsp + 96]
    .byte 0x8b,0x44,0x24,0x64                  # mov eax, dword ptr [rsp + 100]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
.LBB42_20:
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB42_33
    .byte 0x4c,0x89,0xe0                       # mov rax, r12
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x00,0x00,0x00   # add rsp, 184
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB42_22:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x81,0xfd,0x02,0x02,0x00,0x00        # cmp ebp, 514
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB42_31
    .byte 0x80,0x78,0x18,0x01                  # cmp byte ptr [rax + 24], 1
    jne .LBB42_31
    .byte 0xc6,0x40,0x18,0x00                  # mov byte ptr [rax + 24], 0
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x15 ; .long __imp_ReleaseCapture-.-4 # call qword ptr [rip + __imp_ReleaseCapture]
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .byte 0x80,0x7f,0x08,0x01                  # cmp byte ptr [rdi + 8], 1
    jne .LBB42_27
    .byte 0x44,0x8b,0x40,0x38                  # mov r8d, dword ptr [rax + 56]
    .byte 0x41,0x83,0xf8,0x03                  # cmp r8d, 3
    jl .LBB42_2
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x48,0x8b,0x50,0x30                  # mov rdx, qword ptr [rax + 48]
    .byte 0xe8 ; .long xcapture_freehand_polygon-.-4 # call xcapture_freehand_polygon
    .byte 0x48,0x89,0x47,0x10                  # mov qword ptr [rdi + 16], rax
    jmp .LBB42_2
.LBB42_31:
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB42_33
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x00,0x00,0x00   # add rsp, 184
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB42_27:
    .byte 0x8b,0x48,0x1c                       # mov ecx, dword ptr [rax + 28]
    .byte 0x8b,0x50,0x24                       # mov edx, dword ptr [rax + 36]
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0xf7,0xd9                       # neg r9d
    .byte 0x45,0x0f,0x48,0xc8                  # cmovs r9d, r8d
    .byte 0x41,0x83,0xf9,0x05                  # cmp r9d, 5
    jl .LBB42_2
    .byte 0x44,0x8b,0x50,0x20                  # mov r10d, dword ptr [rax + 32]
    .byte 0x44,0x8b,0x40,0x28                  # mov r8d, dword ptr [rax + 40]
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x44,0x29,0xd3                       # sub ebx, r10d
    .byte 0x41,0x89,0xdb                       # mov r11d, ebx
    .byte 0x41,0xf7,0xdb                       # neg r11d
    .byte 0x44,0x0f,0x48,0xdb                  # cmovs r11d, ebx
    .byte 0x41,0x83,0xfb,0x05                  # cmp r11d, 5
    jl .LBB42_2
    .byte 0x39,0xd1                            # cmp ecx, edx
    .byte 0x0f,0x4c,0xd1                       # cmovl edx, ecx
    .byte 0x45,0x39,0xc2                       # cmp r10d, r8d
    .byte 0x45,0x0f,0x4c,0xc2                  # cmovl r8d, r10d
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x44,0x89,0x5c,0x24,0x20             # mov dword ptr [rsp + 32], r11d
    .byte 0xe8 ; .long xedit_crop-.-4          # call xedit_crop
    .byte 0x48,0x89,0x47,0x10                  # mov qword ptr [rdi + 16], rax
    jmp .LBB42_2
.LBB42_33:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 176]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

# handle_common_theme_msg(msg, wp, lp, out)
    .def handle_common_theme_msg; .scl 3; .type 32; .endef
    .text
    .p2align 2
handle_common_theme_msg:
    .seh_proc handle_common_theme_msg
    .byte 0x41,0x57                            # push r15
    .seh_pushreg r15
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x41,0x55                            # push r13
    .seh_pushreg r13
    .byte 0x41,0x54                            # push r12
    .seh_pushreg r12
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xa0,0x00,0x00,0x00   # sub rsp, 160
    .seh_stackalloc 160
    .seh_endprologue
    # kill: def $ecx killed $ecx def $rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0x81,0xf9,0x11,0x01,0x00,0x00        # cmp ecx, 273
    je .LBB44_3
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x83,0xf9,0x2b                       # cmp ecx, 43
    jne .LBB44_6
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0xe8 ; .long xtheme_draw_button-.-4  # call xtheme_draw_button
    .byte 0x48,0xc7,0x06,0x01,0x00,0x00,0x00   # mov qword ptr [rsi], 1
    jmp .LBB44_16
.LBB44_3:
    .byte 0x48,0xc1,0xea,0x10                  # shr rdx, 16
    .byte 0x66,0x85,0xd2                       # test dx, dx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB44_11
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x8d,0x48,0xff                  # lea rcx, [rax - 1]
    .byte 0x48,0x83,0xf9,0x01                  # cmp rcx, 1
    ja .LBB44_11
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB44_17
.LBB44_6:
    .byte 0x83,0xf9,0x4e                       # cmp ecx, 78
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x41,0x0f,0x94,0xc1                  # sete r9b
    .byte 0x41,0x08,0xc1                       # or r9b, al
    jne .LBB44_12
    .byte 0x41,0x83,0x78,0x10,0xf4             # cmp dword ptr [r8 + 16], -12
    jne .LBB44_11
    .byte 0x49,0x8b,0x08                       # mov rcx, qword ptr [r8]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB44_11
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0x8d,0x7c,0x24,0x50             # lea rdi, [rsp + 80]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0xff,0x15 ; .long __imp_GetClassNameW-.-4 # call qword ptr [rip + __imp_GetClassNameW]
    .byte 0x48,0x8d,0x15 ; .long W_msctls_trackbar32_5860ba6e-.-4 # lea rdx, [rip + W_msctls_trackbar32_5860ba6e]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB44_11
    .byte 0x41,0x8b,0x4e,0x18                  # mov ecx, dword ptr [r14 + 24]
    .byte 0x81,0xf9,0x01,0x00,0x01,0x00        # cmp ecx, 65537
    je .LBB44_28
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    jne .LBB44_11
    .byte 0x49,0x8b,0x0e                       # mov rcx, qword ptr [r14]
    .byte 0x48,0x8d,0x7c,0x24,0x40             # lea rdi, [rsp + 64]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x49,0x8b,0x4e,0x20                  # mov rcx, qword ptr [r14 + 32]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0xc7,0x06,0x20,0x00,0x00,0x00   # mov qword ptr [rsi], 32
    jmp .LBB44_16
.LBB44_12:
    .byte 0x8d,0x81,0xcb,0xfe,0xff,0xff        # lea eax, [rcx - 309]
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    ja .LBB44_21
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB44_21
    .byte 0x8b,0x05 ; .long g_theme+24-.-4     # mov eax, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme-.-4        # mov edx, dword ptr [rip + g_theme]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+56-.-4 # mov rax, qword ptr [rip + g_theme+56]
.LBB44_15:
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
.LBB44_16:
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB44_17
.LBB44_21:
    .byte 0x81,0xc1,0xcd,0xfe,0xff,0xff        # add ecx, -307
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    ja .LBB44_11
    .byte 0x8b,0x05 ; .long g_theme+24-.-4     # mov eax, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme+44-.-4     # mov edx, dword ptr [rip + g_theme+44]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+88-.-4 # mov rax, qword ptr [rip + g_theme+88]
    jmp .LBB44_15
.LBB44_28:
    .byte 0x49,0x8b,0x46,0x38                  # mov rax, qword ptr [r14 + 56]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    je .LBB44_31
    .byte 0x48,0x83,0xf8,0x03                  # cmp rax, 3
    jne .LBB44_11
    .byte 0x41,0x8b,0x46,0x28                  # mov eax, dword ptr [r14 + 40]
    .byte 0x41,0x8b,0x4e,0x34                  # mov ecx, dword ptr [r14 + 52]
    .byte 0x41,0x03,0x4e,0x2c                  # add ecx, dword ptr [r14 + 44]
    .byte 0x41,0x8b,0x56,0x30                  # mov edx, dword ptr [r14 + 48]
    .byte 0x41,0x89,0xc8                       # mov r8d, ecx
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x41,0x01,0xc8                       # add r8d, ecx
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x89,0x44,0x24,0x40                  # mov dword ptr [rsp + 64], eax
    .byte 0x41,0x8d,0x40,0xfe                  # lea eax, [r8 - 2]
    .byte 0x89,0x44,0x24,0x44                  # mov dword ptr [rsp + 68], eax
    .byte 0x89,0x54,0x24,0x48                  # mov dword ptr [rsp + 72], edx
    .byte 0x41,0x83,0xc0,0x02                  # add r8d, 2
    .byte 0x44,0x89,0x44,0x24,0x4c             # mov dword ptr [rsp + 76], r8d
    .byte 0x8b,0x0d ; .long g_theme+20-.-4     # mov ecx, dword ptr [rip + g_theme+20]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x49,0x8b,0x4e,0x20                  # mov rcx, qword ptr [r14 + 32]
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x06,0x04,0x00,0x00,0x00   # mov qword ptr [rsi], 4
    jmp .LBB44_16
.LBB44_11:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB44_17:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB44_32
    # kill: def $al killed $al killed $rax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa0,0x00,0x00,0x00   # add rsp, 160
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB44_31:
    .byte 0x8b,0x0d ; .long g_theme+32-.-4     # mov ecx, dword ptr [rip + g_theme+32]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x44,0x8b,0x05 ; .long g_theme+32-.-4 # mov r8d, dword ptr [rip + g_theme+32]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4d,0x89,0xf5                       # mov r13, r14
    .byte 0x49,0x8b,0x4e,0x20                  # mov rcx, qword ptr [r14 + 32]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SelectObject-.-4 # mov r12, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x49,0x8b,0x4d,0x20                  # mov rcx, qword ptr [r13 + 32]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x41,0x8b,0x45,0x34                  # mov eax, dword ptr [r13 + 52]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x45,0x8b,0x4d,0x30                  # mov r9d, dword ptr [r13 + 48]
    .byte 0x41,0xff,0xc9                       # dec r9d
    .byte 0x45,0x8b,0x45,0x2c                  # mov r8d, dword ptr [r13 + 44]
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x41,0x8b,0x55,0x28                  # mov edx, dword ptr [r13 + 40]
    .byte 0xff,0xc2                            # inc edx
    .byte 0x49,0x8b,0x4d,0x20                  # mov rcx, qword ptr [r13 + 32]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x30,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 5
    .byte 0xc7,0x44,0x24,0x28,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 5
    .byte 0xff,0x15 ; .long __imp_RoundRect-.-4 # call qword ptr [rip + __imp_RoundRect]
    .byte 0x49,0x8b,0x4d,0x20                  # mov rcx, qword ptr [r13 + 32]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x8b,0x4d,0x20                  # mov rcx, qword ptr [r13 + 32]
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x35 ; .long __imp_DeleteObject-.-4 # mov r14, qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0xc7,0x06,0x04,0x00,0x00,0x00   # mov qword ptr [rsi], 4
    jmp .LBB44_16
.LBB44_32:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 152]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# get_work_area(owner, out_work)
    .def get_work_area; .scl 3; .type 32; .endef
    .p2align 2
get_work_area:
    .seh_proc get_work_area
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB45_3
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB45_3
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_MonitorFromWindow-.-4 # call qword ptr [rip + __imp_MonitorFromWindow]
    jmp .LBB45_4
.LBB45_3:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_MonitorFromPoint-.-4 # call qword ptr [rip + __imp_MonitorFromPoint]
.LBB45_4:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x3c             # movups xmmword ptr [rsp + 60], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x2c             # movups xmmword ptr [rsp + 44], xmm0
    .byte 0xc7,0x44,0x24,0x4c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 76], 0
    .byte 0xc7,0x44,0x24,0x28,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 40
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB45_7
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetMonitorInfoW-.-4 # call qword ptr [rip + __imp_GetMonitorInfoW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB45_7
    .byte 0x0f,0x10,0x44,0x24,0x3c             # movups xmm0, xmmword ptr [rsp + 60]
    .byte 0x0f,0x11,0x06                       # movups xmmword ptr [rsi], xmm0
    jmp .LBB45_8
.LBB45_7:
    .byte 0x48,0xc7,0x06,0x00,0x00,0x00,0x00   # mov qword ptr [rsi], 0
    .byte 0x48,0x8b,0x3d ; .long __imp_GetSystemMetrics-.-4 # mov rdi, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x89,0x46,0x08                       # mov dword ptr [rsi + 8], eax
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xff,0xd7                            # call rdi
    .byte 0x89,0x46,0x0c                       # mov dword ptr [rsi + 12], eax
.LBB45_8:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB45_10
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB45_10:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# center_rect(owner, w, h, ox, oy)
    .def center_rect; .scl 3; .type 32; .endef
    .p2align 2
center_rect:
    .seh_proc center_rect
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x70                  # sub rsp, 112
    .seh_stackalloc 112
    .byte 0x0f,0x29,0x7c,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm7
    .seh_savexmm xmm7, 96
    .byte 0x0f,0x29,0x74,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm6
    .seh_savexmm xmm6, 80
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x4c,0x8b,0xb4,0x24,0xc0,0x00,0x00,0x00 # mov r14, qword ptr [rsp + 192]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0xe8 ; .long get_work_area-.-4       # call get_work_area
    .byte 0x66,0x0f,0x6e,0xfb                  # movd xmm7, ebx
    .byte 0x66,0x0f,0x6e,0xf5                  # movd xmm6, ebp
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB46_6
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB46_6
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB46_6
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsIconic-.-4 # call qword ptr [rip + __imp_IsIconic]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB46_4
.LBB46_6:
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x38        # movq xmm0, qword ptr [rsp + 56]
    .byte 0xf3,0x0f,0x7e,0x54,0x24,0x40        # movq xmm2, qword ptr [rsp + 64]
    .byte 0x66,0x0f,0x6f,0xce                  # movdqa xmm1, xmm6
    .byte 0x66,0x0f,0x62,0xcf                  # punpckldq xmm1, xmm7
    .byte 0x66,0x0f,0xfe,0xc8                  # paddd xmm1, xmm0
    .byte 0x66,0x0f,0x6f,0xda                  # movdqa xmm3, xmm2
    .byte 0x66,0x0f,0xfa,0xd9                  # psubd xmm3, xmm1
    .byte 0x66,0x0f,0x6f,0xcb                  # movdqa xmm1, xmm3
    .byte 0x66,0x0f,0x72,0xd1,0x1f             # psrld xmm1, 31
    .byte 0x66,0x0f,0xfe,0xcb                  # paddd xmm1, xmm3
    .byte 0x66,0x0f,0x72,0xe1,0x01             # psrad xmm1, 1
    .byte 0x66,0x0f,0xfe,0xc8                  # paddd xmm1, xmm0
.LBB46_7:
    .byte 0x66,0x0f,0x62,0xf7                  # punpckldq xmm6, xmm7
    .byte 0x66,0x0f,0x6f,0xda                  # movdqa xmm3, xmm2
    .byte 0x66,0x0f,0xfa,0xde                  # psubd xmm3, xmm6
    .byte 0x66,0x0f,0xfe,0xf1                  # paddd xmm6, xmm1
    .byte 0x66,0x0f,0x66,0xf2                  # pcmpgtd xmm6, xmm2
    .byte 0x66,0x0f,0xdb,0xde                  # pand xmm3, xmm6
    .byte 0x66,0x0f,0xdf,0xf1                  # pandn xmm6, xmm1
    .byte 0x66,0x0f,0xeb,0xf3                  # por xmm6, xmm3
    .byte 0x66,0x0f,0x6f,0xce                  # movdqa xmm1, xmm6
    .byte 0x66,0x0f,0x66,0xc8                  # pcmpgtd xmm1, xmm0
    .byte 0x66,0x0f,0xdb,0xf1                  # pand xmm6, xmm1
    .byte 0x66,0x0f,0xdf,0xc8                  # pandn xmm1, xmm0
    .byte 0x66,0x0f,0xeb,0xce                  # por xmm1, xmm6
    .byte 0x66,0x0f,0x7e,0x0e                  # movd dword ptr [rsi], xmm1
    .byte 0x66,0x0f,0x70,0xc1,0x55             # pshufd xmm0, xmm1, 85
    .byte 0x66,0x41,0x0f,0x7e,0x06             # movd dword ptr [r14], xmm0
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB46_9
    .byte 0x0f,0x28,0x74,0x24,0x50             # movaps xmm6, xmmword ptr [rsp + 80]
    .byte 0x0f,0x28,0x7c,0x24,0x60             # movaps xmm7, xmmword ptr [rsp + 96]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x70                  # add rsp, 112
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB46_4:
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetWindowRect-.-4 # call qword ptr [rip + __imp_GetWindowRect]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB46_6
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x28        # movq xmm0, qword ptr [rsp + 40]
    .byte 0xf3,0x0f,0x7e,0x54,0x24,0x30        # movq xmm2, qword ptr [rsp + 48]
    .byte 0x66,0x0f,0x6f,0xce                  # movdqa xmm1, xmm6
    .byte 0x66,0x0f,0x62,0xcf                  # punpckldq xmm1, xmm7
    .byte 0x66,0x0f,0xfe,0xc8                  # paddd xmm1, xmm0
    .byte 0x66,0x0f,0xfa,0xd1                  # psubd xmm2, xmm1
    .byte 0x66,0x0f,0x6f,0xca                  # movdqa xmm1, xmm2
    .byte 0x66,0x0f,0x72,0xd1,0x1f             # psrld xmm1, 31
    .byte 0x66,0x0f,0xfe,0xca                  # paddd xmm1, xmm2
    .byte 0x66,0x0f,0x72,0xe1,0x01             # psrad xmm1, 1
    .byte 0x66,0x0f,0xfe,0xc8                  # paddd xmm1, xmm0
    .byte 0xf3,0x0f,0x7e,0x54,0x24,0x40        # movq xmm2, qword ptr [rsp + 64]
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x38        # movq xmm0, qword ptr [rsp + 56]
    jmp .LBB46_7
.LBB46_9:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# draw_to_img(st, mx, my)
    .def draw_to_img; .scl 3; .type 32; .endef
    .p2align 2
draw_to_img:
    .byte 0xf3,0x0f,0x7e,0x81,0x80,0x31,0x01,0x00 # movq xmm0, qword ptr [rcx + 78208]
    .byte 0xf3,0x0f,0x7e,0x89,0x78,0x31,0x01,0x00 # movq xmm1, qword ptr [rcx + 78200]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xd8,0x50             # pshufd xmm3, xmm0, 80
    .byte 0x66,0x0f,0xef,0xd2                  # pxor xmm2, xmm2
    .byte 0x66,0x0f,0x66,0xda                  # pcmpgtd xmm3, xmm2
    .byte 0x66,0x0f,0x50,0xc3                  # movmskpd eax, xmm3
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    je .LBB47_2
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xc3                                 # ret
.LBB47_2:
    .byte 0x66,0x41,0x0f,0x6e,0xd8             # movd xmm3, r8d
    .byte 0x66,0x0f,0x6e,0xe2                  # movd xmm4, edx
    .byte 0x66,0x0f,0x62,0xe3                  # punpckldq xmm4, xmm3
    .byte 0x66,0x0f,0xfa,0xe1                  # psubd xmm4, xmm1
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x66,0x0f,0x62,0xc2                  # punpckldq xmm0, xmm2
    .byte 0x66,0x0f,0x6f,0x0d ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm1, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc1                  # por xmm0, xmm1
    .byte 0x66,0x0f,0x5c,0xc1                  # subpd xmm0, xmm1
    .byte 0xf3,0x0f,0xe6,0xcc                  # cvtdq2pd xmm1, xmm4
    .byte 0xf3,0x0f,0xe6,0x10                  # cvtdq2pd xmm2, qword ptr [rax]
    .byte 0x66,0x0f,0x59,0xd1                  # mulpd xmm2, xmm1
    .byte 0x66,0x0f,0x5e,0xd0                  # divpd xmm2, xmm0
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x66,0x0f,0x15,0xd2                  # unpckhpd xmm2, xmm2
    .byte 0xf2,0x0f,0x2c,0xca                  # cvttsd2si ecx, xmm2
    .byte 0x48,0xc1,0xe1,0x20                  # shl rcx, 32
    .byte 0x48,0x09,0xc8                       # or rax, rcx
    .byte 0xc3                                 # ret

# draw_rebuild_preview(st)
    .def draw_rebuild_preview; .scl 3; .type 32; .endef
    .p2align 2
draw_rebuild_preview:
    .seh_proc draw_rebuild_preview
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0xb8,0x60,0x31,0x01,0x00             # mov eax, 78176
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 78176
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x58,0x31,0x01,0x00 # mov qword ptr [rsp + 78168], rax
    .byte 0x48,0x8b,0x49,0x08                  # mov rcx, qword ptr [rcx + 8]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x56,0x18                  # lea rdx, [rsi + 24]
    .byte 0x8b,0xbe,0x18,0x30,0x01,0x00        # mov edi, dword ptr [rsi + 77848]
    .byte 0x48,0x63,0xc7                       # movsxd rax, edi
    .byte 0x48,0x69,0xd8,0x30,0x01,0x00,0x00   # imul rbx, rax, 304
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x80,0xbe,0x50,0x31,0x01,0x00,0x01   # cmp byte ptr [rsi + 78160], 1
    jne .LBB48_2
    .byte 0xff,0xc7                            # inc edi
    .byte 0x48,0x8d,0x0c,0x1c                  # lea rcx, [rsp + rbx]
    .byte 0x48,0x83,0xc1,0x28                  # add rcx, 40
    .byte 0x48,0x8d,0x96,0x20,0x30,0x01,0x00   # lea rdx, [rsi + 77856]
    .byte 0x41,0xb8,0x30,0x01,0x00,0x00        # mov r8d, 304
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
.LBB48_2:
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xe8 ; .long xedit_render_annotations-.-4 # call xedit_render_annotations
    .byte 0x48,0x89,0x46,0x08                  # mov qword ptr [rsi + 8], rax
    .byte 0x48,0x8b,0x84,0x24,0x58,0x31,0x01,0x00 # mov rax, qword ptr [rsp + 78168]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB48_4
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x60,0x31,0x01,0x00   # add rsp, 78176
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB48_4:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x31,0x01,0x00 # mov rcx, qword ptr [rsp + 78168]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# slide_advance(hwnd, st, delta)
    .def slide_advance; .scl 3; .type 32; .endef
    .p2align 2
slide_advance:
    .seh_proc slide_advance
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x8b,0x4a,0x08                       # mov ecx, dword ptr [rdx + 8]
    .byte 0x85,0xc9                            # test ecx, ecx
    jle .LBB49_11
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x41,0x01,0xc8                       # add r8d, ecx
    .byte 0x44,0x03,0x42,0x0c                  # add r8d, dword ptr [rdx + 12]
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x99                                 # cdq
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x89,0x57,0x0c                       # mov dword ptr [rdi + 12], edx
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB49_3
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB49_3:
    .byte 0x48,0xc7,0x47,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 32], 0
    .byte 0x48,0xc7,0x47,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 56], 0
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB49_5
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB49_5:
    .byte 0x48,0xc7,0x47,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 40], 0
    .byte 0x48,0xc7,0x47,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 64], 0
    .byte 0x48,0x8b,0x4f,0x30                  # mov rcx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB49_7
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB49_7:
    .byte 0x48,0xc7,0x47,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 48], 0
    .byte 0x48,0xc7,0x47,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 72], 0
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0x48,0x89,0x4f,0x10                  # mov qword ptr [rdi + 16], rcx
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x0c,0xc8                  # mov rcx, qword ptr [rax + 8*rcx]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0x47,0x18                  # mov qword ptr [rdi + 24], rax
    .byte 0x80,0x7f,0x64,0x01                  # cmp byte ptr [rdi + 100], 1
    jne .LBB49_9
    .byte 0xe8 ; .long rand-.-4                # call rand
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0xe8 ; .long xslide_get_transition_count-.-4 # call xslide_get_transition_count
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x99                                 # cdq
    .byte 0xf7,0xf9                            # idiv ecx
    jmp .LBB49_10
.LBB49_11:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB49_9:
    .byte 0x8b,0x57,0x60                       # mov edx, dword ptr [rdi + 96]
.LBB49_10:
    .byte 0x89,0x57,0x60                       # mov dword ptr [rdi + 96], edx
    .byte 0x48,0xc7,0x47,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 104], 0
    .byte 0xff,0x15 ; .long __imp_GetTickCount64-.-4 # call qword ptr [rip + __imp_GetTickCount64]
    .byte 0x48,0x89,0x47,0x58                  # mov qword ptr [rdi + 88], rax
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x19,0x00,0x00,0x00        # mov r8d, 25
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_InvalidateRect-.-4 # rex64 jmp qword ptr [rip + __imp_InvalidateRect]
    .seh_endproc

# slide_free_frames(st)
    .def slide_free_frames; .scl 3; .type 32; .endef
    .p2align 2
slide_free_frames:
    .seh_proc slide_free_frames
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x49,0x20                  # mov rcx, qword ptr [rcx + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB50_2
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB50_2:
    .byte 0x48,0xc7,0x46,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 32], 0
    .byte 0x48,0xc7,0x46,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 56], 0
    .byte 0x48,0x8b,0x4e,0x28                  # mov rcx, qword ptr [rsi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB50_4
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB50_4:
    .byte 0x48,0xc7,0x46,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 40], 0
    .byte 0x48,0xc7,0x46,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 64], 0
    .byte 0x48,0x8b,0x4e,0x30                  # mov rcx, qword ptr [rsi + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB50_6
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB50_6:
    .byte 0x48,0xc7,0x46,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 48], 0
    .byte 0x48,0xc7,0x46,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 72], 0
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# slide_start_music(path)
    .def slide_start_music; .scl 3; .type 32; .endef
    .p2align 2
slide_start_music:
    .seh_proc slide_start_music
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x81,0xec,0xb8,0x02,0x00,0x00   # sub rsp, 696
    .seh_stackalloc 696
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x02,0x00,0x00 # mov qword ptr [rsp + 688], rax
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB51_3
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8d,0x0d ; .long W_close_ximg_bgm_fc78b021-.-4 # lea rcx, [rip + W_close_ximg_bgm_fc78b021]
    .byte 0x48,0x8b,0x3d ; .long __imp_mciSendStringW-.-4 # mov rdi, qword ptr [rip + __imp_mciSendStringW]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_open_s_alias_ximg_bgm_5b09dbd0-.-4 # lea r9, [rip + W_open_s_alias_ximg_bgm_5b09dbd0]
    .byte 0x48,0x8d,0x74,0x24,0x28             # lea rsi, [rsp + 40]
    .byte 0xba,0x44,0x01,0x00,0x00             # mov edx, 324
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB51_3
    .byte 0x48,0x8d,0x0d ; .long W_play_ximg_bgm_repeat_228fe451-.-4 # lea rcx, [rip + W_play_ximg_bgm_repeat_228fe451]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_mciSendStringW-.-4 # call qword ptr [rip + __imp_mciSendStringW]
.LBB51_3:
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 688]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB51_5
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x02,0x00,0x00   # add rsp, 696
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB51_5:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 688]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

    .section .rdata,"dr",discard,CLSID_CUrlHistory
    .globl CLSID_CUrlHistory
    .p2align 3, 0x0
CLSID_CUrlHistory:
    .long 1010256448                      # 0x3c374a40
    .short 47844                           # 0xbae4
    .short 4559                            # 0x11cf
    .ascii	"\277}\000\252\000iF\356"

    .section .rdata,"dr",discard,CLSID_CUrlHistoryBoth
    .globl CLSID_CUrlHistoryBoth
    .p2align 3, 0x0
CLSID_CUrlHistoryBoth:
    .long 1717147708                      # 0x6659983c
    .short 33910                           # 0x8476
    .short 20148                           # 0x4eb4
    .ascii	"\267\214\345\226\2172k\240"

    .section .rdata,"dr",discard,W_xImgInputDlg_c7ddbe1d
    .globl W_xImgInputDlg_c7ddbe1d
    .p2align 1, 0x0
W_xImgInputDlg_c7ddbe1d:
    # 'xImgInputDlg'
    .short 120,73,109,103,73,110,112,117,116,68,108,103,0

    .section .rdata,"dr",discard,W_OK_3eb56497
    .globl W_OK_3eb56497
    .p2align 2, 0x0
W_OK_3eb56497:
    # 'OK'
    .short 79,75,0

    .section .rdata,"dr",discard,W_Cancel_e3b0f7ee
    .globl W_Cancel_e3b0f7ee
    .p2align 1, 0x0
W_Cancel_e3b0f7ee:
    # 'Cancel'
    .short 67,97,110,99,101,108,0

    .section .rdata,"dr",discard,W_xImgMsgBoxDlg_1705acb3
    .globl W_xImgMsgBoxDlg_1705acb3
    .p2align 1, 0x0
W_xImgMsgBoxDlg_1705acb3:
    # 'xImgMsgBoxDlg'
    .short 120,73,109,103,77,115,103,66,111,120,68,108,103,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_xImageMachine_a3b5be7f
    .globl W_xImageMachine_a3b5be7f
    .p2align 1, 0x0
W_xImageMachine_a3b5be7f:
    # 'xImageMachine'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_Save_0dfc5f36
    .globl W_Save_0dfc5f36
    .p2align 1, 0x0
W_Save_0dfc5f36:
    # 'Save'
    .short 83,97,118,101,0

    .section .rdata,"dr",discard,W_Discard_7438e2d6
    .globl W_Discard_7438e2d6
    .p2align 1, 0x0
W_Discard_7438e2d6:
    # 'Discard'
    .short 68,105,115,99,97,114,100,0

    .section .rdata,"dr",discard,W_Yes_6fd4a1cf
    .globl W_Yes_6fd4a1cf
    .p2align 1, 0x0
W_Yes_6fd4a1cf:
    # 'Yes'
    .short 89,101,115,0

    .section .rdata,"dr",discard,W_No_e4d6bedf
    .globl W_No_e4d6bedf
    .p2align 2, 0x0
W_No_e4d6bedf:
    # 'No'
    .short 78,111,0

    .section .rdata,"dr",discard,W_Save_changes_to_s_before_continu_76c1d135
    .globl W_Save_changes_to_s_before_continu_76c1d135
    .p2align 1, 0x0
W_Save_changes_to_s_before_continu_76c1d135:
    # 'Save changes to %s before continuing?'
    .short 83,97,118,101,32,99,104,97,110,103,101,115,32,116,111,32
    .short 37,115,32,98,101,102,111,114,101,32,99,111,110,116,105,110
    .short 117,105,110,103,63,0

    .section .rdata,"dr",discard,W_Unsaved_changes_6893d622
    .globl W_Unsaved_changes_6893d622
    .p2align 1, 0x0
W_Unsaved_changes_6893d622:
    # 'Unsaved changes'
    .short 85,110,115,97,118,101,100,32,99,104,97,110,103,101,115,0

    .section .rdata,"dr",discard,W_Replace_this_existing_file_s_970c0848
    .globl W_Replace_this_existing_file_s_970c0848
    .p2align 1, 0x0
W_Replace_this_existing_file_s_970c0848:
    # 'Replace this existing file?\n\n%s'
    .short 82,101,112,108,97,99,101,32,116,104,105,115,32,101,120,105
    .short 115,116,105,110,103,32,102,105,108,101,63,10,10,37,115,0

    .section .rdata,"dr",discard,W_File_already_exists_af5c74af
    .globl W_File_already_exists_af5c74af
    .p2align 1, 0x0
W_File_already_exists_af5c74af:
    # 'File already exists'
    .short 70,105,108,101,32,97,108,114,101,97,100,121,32,101,120,105
    .short 115,116,115,0

    .section .rdata,"dr",discard,W_Could_not_transfer_the_file_Chec_e169e5a0
    .globl W_Could_not_transfer_the_file_Chec_e169e5a0
    .p2align 1, 0x0
W_Could_not_transfer_the_file_Chec_e169e5a0:
    # 'Could not transfer the file. Check the destination and permissions.'
    .short 67,111,117,108,100,32,110,111,116,32,116,114,97,110,115,102
    .short 101,114,32,116,104,101,32,102,105,108,101,46,32,67,104,101
    .short 99,107,32,116,104,101,32,100,101,115,116,105,110,97,116,105
    .short 111,110,32,97,110,100,32,112,101,114,109,105,115,115,105,111
    .short 110,115,46,0

    .section .rdata,"dr",discard,W_xImgResizeDlg_94836c91
    .globl W_xImgResizeDlg_94836c91
    .p2align 1, 0x0
W_xImgResizeDlg_94836c91:
    # 'xImgResizeDlg'
    .short 120,73,109,103,82,101,115,105,122,101,68,108,103,0

    .section .rdata,"dr",discard,W_Resize_Resample_11_Algorithms_fbbefcc7
    .globl W_Resize_Resample_11_Algorithms_fbbefcc7
    .p2align 1, 0x0
W_Resize_Resample_11_Algorithms_fbbefcc7:
    # 'Resize / Resample (11 Algorithms)'
    .short 82,101,115,105,122,101,32,47,32,82,101,115,97,109,112,108
    .short 101,32,40,49,49,32,65,108,103,111,114,105,116,104,109,115
    .short 41,0

    .section .rdata,"dr",discard,W_Original_Dimensions_d_x_d_px_ffe1d061
    .globl W_Original_Dimensions_d_x_d_px_ffe1d061
    .p2align 1, 0x0
W_Original_Dimensions_d_x_d_px_ffe1d061:
    # 'Original Dimensions: %d x %d px'
    .short 79,114,105,103,105,110,97,108,32,68,105,109,101,110,115,105
    .short 111,110,115,58,32,37,100,32,120,32,37,100,32,112,120,0

    .section .rdata,"dr",discard,W_d_97d93a4e
    .globl W_d_97d93a4e
    .p2align 2, 0x0
W_d_97d93a4e:
    # '%d'
    .short 37,100,0

    .section .rdata,"dr",discard,W_Width_1599f8ae
    .globl W_Width_1599f8ae
    .p2align 1, 0x0
W_Width_1599f8ae:
    # 'Width:'
    .short 87,105,100,116,104,58,0

    .section .rdata,"dr",discard,W_Height_5cfb5494
    .globl W_Height_5cfb5494
    .p2align 1, 0x0
W_Height_5cfb5494:
    # 'Height:'
    .short 72,101,105,103,104,116,58,0

    .section .rdata,"dr",discard,W_Preserve_aspect_ratio_a1bf4493
    .globl W_Preserve_aspect_ratio_a1bf4493
    .p2align 1, 0x0
W_Preserve_aspect_ratio_a1bf4493:
    # 'Preserve aspect ratio'
    .short 80,114,101,115,101,114,118,101,32,97,115,112,101,99,116,32
    .short 114,97,116,105,111,0

    .section .rdata,"dr",discard,W_Resampling_Algorithm_11_options_f1f2914e
    .globl W_Resampling_Algorithm_11_options_f1f2914e
    .p2align 1, 0x0
W_Resampling_Algorithm_11_options_f1f2914e:
    # 'Resampling Algorithm (11 options):'
    .short 82,101,115,97,109,112,108,105,110,103,32,65,108,103,111,114
    .short 105,116,104,109,32,40,49,49,32,111,112,116,105,111,110,115
    .short 41,58,0

    .section .rdata,"dr",discard,W_Apply_Resize_e38c6835
    .globl W_Apply_Resize_e38c6835
    .p2align 1, 0x0
W_Apply_Resize_e38c6835:
    # 'Apply Resize'
    .short 65,112,112,108,121,32,82,101,115,105,122,101,0

    .section .rdata,"dr",discard,W_xImgCropDlg_5e51802f
    .globl W_xImgCropDlg_5e51802f
    .p2align 1, 0x0
W_xImgCropDlg_5e51802f:
    # 'xImgCropDlg'
    .short 120,73,109,103,67,114,111,112,68,108,103,0

    .section .rdata,"dr",discard,W_Crop_Board_Drag_to_select_region_1b916c7d
    .globl W_Crop_Board_Drag_to_select_region_1b916c7d
    .p2align 1, 0x0
W_Crop_Board_Drag_to_select_region_1b916c7d:
    # 'Crop Board (Drag to select region)'
    .short 67,114,111,112,32,66,111,97,114,100,32,40,68,114,97,103
    .short 32,116,111,32,115,101,108,101,99,116,32,114,101,103,105,111
    .short 110,41,0

    .section .rdata,"dr",discard,W_Aspect_Ratio_55ff59f2
    .globl W_Aspect_Ratio_55ff59f2
    .p2align 1, 0x0
W_Aspect_Ratio_55ff59f2:
    # 'Aspect Ratio:'
    .short 65,115,112,101,99,116,32,82,97,116,105,111,58,0

    .section .rdata,"dr",discard,W_Freeform_4a58a11a
    .globl W_Freeform_4a58a11a
    .p2align 1, 0x0
W_Freeform_4a58a11a:
    # 'Freeform'
    .short 70,114,101,101,102,111,114,109,0

    .section .rdata,"dr",discard,W_1_1_Square_15ea7b5a
    .globl W_1_1_Square_15ea7b5a
    .p2align 1, 0x0
W_1_1_Square_15ea7b5a:
    # '1:1 Square'
    .short 49,58,49,32,83,113,117,97,114,101,0

    .section .rdata,"dr",discard,W_4_3_50dc16b7
    .globl W_4_3_50dc16b7
    .p2align 1, 0x0
W_4_3_50dc16b7:
    # '4:3'
    .short 52,58,51,0

    .section .rdata,"dr",discard,W_3_2_Photo_0593a4bc
    .globl W_3_2_Photo_0593a4bc
    .p2align 1, 0x0
W_3_2_Photo_0593a4bc:
    # '3:2 Photo'
    .short 51,58,50,32,80,104,111,116,111,0

    .section .rdata,"dr",discard,W_16_9_Wide_e2c50c2a
    .globl W_16_9_Wide_e2c50c2a
    .p2align 1, 0x0
W_16_9_Wide_e2c50c2a:
    # '16:9 Wide'
    .short 49,54,58,57,32,87,105,100,101,0

    .section .rdata,"dr",discard,W_5_4_6dbab4b3
    .globl W_5_4_6dbab4b3
    .p2align 1, 0x0
W_5_4_6dbab4b3:
    # '5:4'
    .short 53,58,52,0

    .section .rdata,"dr",discard,W_Paper_A4_43ef02d7
    .globl W_Paper_A4_43ef02d7
    .p2align 1, 0x0
W_Paper_A4_43ef02d7:
    # 'Paper A4'
    .short 80,97,112,101,114,32,65,52,0

    .section .rdata,"dr",discard,W_Paper_Letter_42e5c36b
    .globl W_Paper_Letter_42e5c36b
    .p2align 1, 0x0
W_Paper_Letter_42e5c36b:
    # 'Paper Letter'
    .short 80,97,112,101,114,32,76,101,116,116,101,114,0

    .section .rdata,"dr",discard,W_Apply_Crop_31735cd7
    .globl W_Apply_Crop_31735cd7
    .p2align 1, 0x0
W_Apply_Crop_31735cd7:
    # 'Apply Crop'
    .short 65,112,112,108,121,32,67,114,111,112,0

    .section .rdata,"dr",discard,W_xImgDrawDlg_9e23730a
    .globl W_xImgDrawDlg_9e23730a
    .p2align 1, 0x0
W_xImgDrawDlg_9e23730a:
    # 'xImgDrawDlg'
    .short 120,73,109,103,68,114,97,119,68,108,103,0

    .section .rdata,"dr",discard,W_Draw_Board_Annotate_Image_65f12fd1
    .globl W_Draw_Board_Annotate_Image_65f12fd1
    .p2align 1, 0x0
W_Draw_Board_Annotate_Image_65f12fd1:
    # 'Draw Board - Annotate Image'
    .short 68,114,97,119,32,66,111,97,114,100,32,45,32,65,110,110
    .short 111,116,97,116,101,32,73,109,97,103,101,0

    .section .rdata,"dr",discard,W_Arrow_c1f0d1fb
    .globl W_Arrow_c1f0d1fb
    .p2align 1, 0x0
W_Arrow_c1f0d1fb:
    # 'Arrow'
    .short 65,114,114,111,119,0

    .section .rdata,"dr",discard,W_Line_ef7bf0dd
    .globl W_Line_ef7bf0dd
    .p2align 1, 0x0
W_Line_ef7bf0dd:
    # 'Line'
    .short 76,105,110,101,0

    .section .rdata,"dr",discard,W_Rectangle_548c6aa5
    .globl W_Rectangle_548c6aa5
    .p2align 1, 0x0
W_Rectangle_548c6aa5:
    # 'Rectangle'
    .short 82,101,99,116,97,110,103,108,101,0

    .section .rdata,"dr",discard,W_Oval_facbb771
    .globl W_Oval_facbb771
    .p2align 1, 0x0
W_Oval_facbb771:
    # 'Oval'
    .short 79,118,97,108,0

    .section .rdata,"dr",discard,W_Highlight_347eaa4e
    .globl W_Highlight_347eaa4e
    .p2align 1, 0x0
W_Highlight_347eaa4e:
    # 'Highlight'
    .short 72,105,103,104,108,105,103,104,116,0

    .section .rdata,"dr",discard,W_Text_08894c78
    .globl W_Text_08894c78
    .p2align 1, 0x0
W_Text_08894c78:
    # 'Text'
    .short 84,101,120,116,0

    .section .rdata,"dr",discard,W_Callout_a982e9e8
    .globl W_Callout_a982e9e8
    .p2align 1, 0x0
W_Callout_a982e9e8:
    # 'Callout'
    .short 67,97,108,108,111,117,116,0

    .section .rdata,"dr",discard,W_Freehand_da98b48a
    .globl W_Freehand_da98b48a
    .p2align 1, 0x0
W_Freehand_da98b48a:
    # 'Freehand'
    .short 70,114,101,101,104,97,110,100,0

    .section .rdata,"dr",discard,W_Red_d8260df0
    .globl W_Red_d8260df0
    .p2align 1, 0x0
W_Red_d8260df0:
    # 'Red'
    .short 82,101,100,0

    .section .rdata,"dr",discard,W_Yellow_303c768a
    .globl W_Yellow_303c768a
    .p2align 1, 0x0
W_Yellow_303c768a:
    # 'Yellow'
    .short 89,101,108,108,111,119,0

    .section .rdata,"dr",discard,W_Blue_1638e72d
    .globl W_Blue_1638e72d
    .p2align 1, 0x0
W_Blue_1638e72d:
    # 'Blue'
    .short 66,108,117,101,0

    .section .rdata,"dr",discard,W_Green_e27dc77f
    .globl W_Green_e27dc77f
    .p2align 1, 0x0
W_Green_e27dc77f:
    # 'Green'
    .short 71,114,101,101,110,0

    .section .rdata,"dr",discard,W_White_b8f82156
    .globl W_White_b8f82156
    .p2align 1, 0x0
W_White_b8f82156:
    # 'White'
    .short 87,104,105,116,101,0

    .section .rdata,"dr",discard,W_Black_0ae9828e
    .globl W_Black_0ae9828e
    .p2align 1, 0x0
W_Black_0ae9828e:
    # 'Black'
    .short 66,108,97,99,107,0

    .section .rdata,"dr",discard,W_Text_e24e5236
    .globl W_Text_e24e5236
    .p2align 1, 0x0
W_Text_e24e5236:
    # 'Text:'
    .short 84,101,120,116,58,0

    .section .rdata,"dr",discard,W_Annotation_844dd25d
    .globl W_Annotation_844dd25d
    .p2align 1, 0x0
W_Annotation_844dd25d:
    # 'Annotation'
    .short 65,110,110,111,116,97,116,105,111,110,0

    .section .rdata,"dr",discard,W_Shadow_94700308
    .globl W_Shadow_94700308
    .p2align 1, 0x0
W_Shadow_94700308:
    # 'Shadow'
    .short 83,104,97,100,111,119,0

    .section .rdata,"dr",discard,W_Undo_73cbd84e
    .globl W_Undo_73cbd84e
    .p2align 1, 0x0
W_Undo_73cbd84e:
    # 'Undo'
    .short 85,110,100,111,0

    .section .rdata,"dr",discard,W_Clear_4e77fa9e
    .globl W_Clear_4e77fa9e
    .p2align 1, 0x0
W_Clear_4e77fa9e:
    # 'Clear'
    .short 67,108,101,97,114,0

    .section .rdata,"dr",discard,W_Apply_Annotations_a2d7afc9
    .globl W_Apply_Annotations_a2d7afc9
    .p2align 1, 0x0
W_Apply_Annotations_a2d7afc9:
    # 'Apply Annotations'
    .short 65,112,112,108,121,32,65,110,110,111,116,97,116,105,111,110
    .short 115,0

    .section .rdata,"dr",discard,W_xImgAdjustDlg_91c63674
    .globl W_xImgAdjustDlg_91c63674
    .p2align 1, 0x0
W_xImgAdjustDlg_91c63674:
    # 'xImgAdjustDlg'
    .short 120,73,109,103,65,100,106,117,115,116,68,108,103,0

    .section .rdata,"dr",discard,W_Adjustments_Special_Effects_72becf3b
    .globl W_Adjustments_Special_Effects_72becf3b
    .p2align 1, 0x0
W_Adjustments_Special_Effects_72becf3b:
    # 'Adjustments & Special Effects'
    .short 65,100,106,117,115,116,109,101,110,116,115,32,38,32,83,112
    .short 101,99,105,97,108,32,69,102,102,101,99,116,115,0

    .section .rdata,"dr",discard,W_Adjustment_Mode_6595d731
    .globl W_Adjustment_Mode_6595d731
    .p2align 1, 0x0
W_Adjustment_Mode_6595d731:
    # 'Adjustment Mode:'
    .short 65,100,106,117,115,116,109,101,110,116,32,77,111,100,101,58
    .short 0

    .section .rdata,"dr",discard,W_Lighting_Shadows_Highlights_b3ba9912
    .globl W_Lighting_Shadows_Highlights_b3ba9912
    .p2align 1, 0x0
W_Lighting_Shadows_Highlights_b3ba9912:
    # 'Lighting (Shadows/Highlights)'
    .short 76,105,103,104,116,105,110,103,32,40,83,104,97,100,111,119
    .short 115,47,72,105,103,104,108,105,103,104,116,115,41,0

    .section .rdata,"dr",discard,W_Colors_Bright_Contrast_Gamma_RGB_1cd16127
    .globl W_Colors_Bright_Contrast_Gamma_RGB_1cd16127
    .p2align 1, 0x0
W_Colors_Bright_Contrast_Gamma_RGB_1cd16127:
    # 'Colors (Bright/Contrast/Gamma/RGB)'
    .short 67,111,108,111,114,115,32,40,66,114,105,103,104,116,47,67
    .short 111,110,116,114,97,115,116,47,71,97,109,109,97,47,82,71
    .short 66,41,0

    .section .rdata,"dr",discard,W_Levels_Black_Mid_White_b9910fca
    .globl W_Levels_Black_Mid_White_b9910fca
    .p2align 1, 0x0
W_Levels_Black_Mid_White_b9910fca:
    # 'Levels (Black/Mid/White)'
    .short 76,101,118,101,108,115,32,40,66,108,97,99,107,47,77,105
    .short 100,47,87,104,105,116,101,41,0

    .section .rdata,"dr",discard,W_Curves_5_Point_Tone_ca1b821b
    .globl W_Curves_5_Point_Tone_ca1b821b
    .p2align 1, 0x0
W_Curves_5_Point_Tone_ca1b821b:
    # 'Curves (5-Point Tone)'
    .short 67,117,114,118,101,115,32,40,53,45,80,111,105,110,116,32
    .short 84,111,110,101,41,0

    .section .rdata,"dr",discard,W_Sharpen_Gaussian_Blur_9ed7a214
    .globl W_Sharpen_Gaussian_Blur_9ed7a214
    .p2align 1, 0x0
W_Sharpen_Gaussian_Blur_9ed7a214:
    # 'Sharpen / Gaussian Blur'
    .short 83,104,97,114,112,101,110,32,47,32,71,97,117,115,115,105
    .short 97,110,32,66,108,117,114,0

    .section .rdata,"dr",discard,W_Special_Effects_6_Effects_aa457799
    .globl W_Special_Effects_6_Effects_aa457799
    .p2align 1, 0x0
W_Special_Effects_6_Effects_aa457799:
    # 'Special Effects (6 Effects)'
    .short 83,112,101,99,105,97,108,32,69,102,102,101,99,116,115,32
    .short 40,54,32,69,102,102,101,99,116,115,41,0

    .section .rdata,"dr",discard,W_Special_Effect_80e9bb87
    .globl W_Special_Effect_80e9bb87
    .p2align 1, 0x0
W_Special_Effect_80e9bb87:
    # 'Special Effect:'
    .short 83,112,101,99,105,97,108,32,69,102,102,101,99,116,58,0

    .section .rdata,"dr",discard,W_Drop_Shadow_44ede285
    .globl W_Drop_Shadow_44ede285
    .p2align 1, 0x0
W_Drop_Shadow_44ede285:
    # 'Drop Shadow'
    .short 68,114,111,112,32,83,104,97,100,111,119,0

    .section .rdata,"dr",discard,W_Framing_Mat_Border_73ca736b
    .globl W_Framing_Mat_Border_73ca736b
    .p2align 1, 0x0
W_Framing_Mat_Border_73ca736b:
    # 'Framing / Mat Border'
    .short 70,114,97,109,105,110,103,32,47,32,77,97,116,32,66,111
    .short 114,100,101,114,0

    .section .rdata,"dr",discard,W_Bump_Map_Relief_37e04693
    .globl W_Bump_Map_Relief_37e04693
    .p2align 1, 0x0
W_Bump_Map_Relief_37e04693:
    # 'Bump Map (Relief)'
    .short 66,117,109,112,32,77,97,112,32,40,82,101,108,105,101,102
    .short 41,0

    .section .rdata,"dr",discard,W_Pencil_Sketch_770e6acd
    .globl W_Pencil_Sketch_770e6acd
    .p2align 1, 0x0
W_Pencil_Sketch_770e6acd:
    # 'Pencil Sketch'
    .short 80,101,110,99,105,108,32,83,107,101,116,99,104,0

    .section .rdata,"dr",discard,W_Oil_Painting_ff9b3bb5
    .globl W_Oil_Painting_ff9b3bb5
    .p2align 1, 0x0
W_Oil_Painting_ff9b3bb5:
    # 'Oil Painting'
    .short 79,105,108,32,80,97,105,110,116,105,110,103,0

    .section .rdata,"dr",discard,W_Lens_Spherize_1a7fc2fa
    .globl W_Lens_Spherize_1a7fc2fa
    .p2align 1, 0x0
W_Lens_Spherize_1a7fc2fa:
    # 'Lens / Spherize'
    .short 76,101,110,115,32,47,32,83,112,104,101,114,105,122,101,0

    .section .rdata,"dr",discard,W_Param_1_Shadows_Bright_Black_Rad_674a3df3
    .globl W_Param_1_Shadows_Bright_Black_Rad_674a3df3
    .p2align 1, 0x0
W_Param_1_Shadows_Bright_Black_Rad_674a3df3:
    # 'Param 1 (Shadows / Bright / Black / Radius):'
    .short 80,97,114,97,109,32,49,32,40,83,104,97,100,111,119,115
    .short 32,47,32,66,114,105,103,104,116,32,47,32,66,108,97,99
    .short 107,32,47,32,82,97,100,105,117,115,41,58,0

    .section .rdata,"dr",discard,W_Param_2_Highlights_Contrast_Gamm_64c3799e
    .globl W_Param_2_Highlights_Contrast_Gamm_64c3799e
    .p2align 1, 0x0
W_Param_2_Highlights_Contrast_Gamm_64c3799e:
    # 'Param 2 (Highlights / Contrast / Gamma / Blur):'
    .short 80,97,114,97,109,32,50,32,40,72,105,103,104,108,105,103
    .short 104,116,115,32,47,32,67,111,110,116,114,97,115,116,32,47
    .short 32,71,97,109,109,97,32,47,32,66,108,117,114,41,58,0

    .section .rdata,"dr",discard,W_Param_3_Contrast_Gamma_White_Mid_4e34b89d
    .globl W_Param_3_Contrast_Gamma_White_Mid_4e34b89d
    .p2align 1, 0x0
W_Param_3_Contrast_Gamma_White_Mid_4e34b89d:
    # 'Param 3 (Contrast / Gamma / White / Mid):'
    .short 80,97,114,97,109,32,51,32,40,67,111,110,116,114,97,115
    .short 116,32,47,32,71,97,109,109,97,32,47,32,87,104,105,116
    .short 101,32,47,32,77,105,100,41,58,0

    .section .rdata,"dr",discard,W_Param_4_Saturation_Red_OutBlk_Hi_17ee3a73
    .globl W_Param_4_Saturation_Red_OutBlk_Hi_17ee3a73
    .p2align 1, 0x0
W_Param_4_Saturation_Red_OutBlk_Hi_17ee3a73:
    # 'Param 4 (Saturation / Red / OutBlk / Hi):'
    .short 80,97,114,97,109,32,52,32,40,83,97,116,117,114,97,116
    .short 105,111,110,32,47,32,82,101,100,32,47,32,79,117,116,66
    .short 108,107,32,47,32,72,105,41,58,0

    .section .rdata,"dr",discard,W_Param_5_Green_OutWht_Whites_3815f624
    .globl W_Param_5_Green_OutWht_Whites_3815f624
    .p2align 1, 0x0
W_Param_5_Green_OutWht_Whites_3815f624:
    # 'Param 5 (Green / OutWht / Whites):'
    .short 80,97,114,97,109,32,53,32,40,71,114,101,101,110,32,47
    .short 32,79,117,116,87,104,116,32,47,32,87,104,105,116,101,115
    .short 41,58,0

    .section .rdata,"dr",discard,W_Param_6_Blue_Channel_8b356d7e
    .globl W_Param_6_Blue_Channel_8b356d7e
    .p2align 1, 0x0
W_Param_6_Blue_Channel_8b356d7e:
    # 'Param 6 (Blue Channel):'
    .short 80,97,114,97,109,32,54,32,40,66,108,117,101,32,67,104
    .short 97,110,110,101,108,41,58,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.xui_dlg_adjust_effects.sl_lbls:
    .quad W_Param_1_Shadows_Bright_Black_Rad_674a3df3
    .quad W_Param_2_Highlights_Contrast_Gamm_64c3799e
    .quad W_Param_3_Contrast_Gamma_White_Mid_4e34b89d
    .quad W_Param_4_Saturation_Red_OutBlk_Hi_17ee3a73
    .quad W_Param_5_Green_OutWht_Whites_3815f624
    .quad W_Param_6_Blue_Channel_8b356d7e

    .section .rdata,"dr",discard,W_Reset_482e41d0
    .globl W_Reset_482e41d0
    .p2align 1, 0x0
W_Reset_482e41d0:
    # 'Reset'
    .short 82,101,115,101,116,0

    .section .rdata,"dr",discard,W_Apply_Changes_6b617440
    .globl W_Apply_Changes_6b617440
    .p2align 1, 0x0
W_Apply_Changes_6b617440:
    # 'Apply Changes'
    .short 65,112,112,108,121,32,67,104,97,110,103,101,115,0

    .section .rdata,"dr",discard,W_xImgSaveAsDlg_2de5545e
    .globl W_xImgSaveAsDlg_2de5545e
    .p2align 1, 0x0
W_xImgSaveAsDlg_2de5545e:
    # 'xImgSaveAsDlg'
    .short 120,73,109,103,83,97,118,101,65,115,68,108,103,0

    .section .rdata,"dr",discard,W_Save_As_Quality_File_Size_Compar_fd178a45
    .globl W_Save_As_Quality_File_Size_Compar_fd178a45
    .p2align 1, 0x0
W_Save_As_Quality_File_Size_Compar_fd178a45:
    # 'Save As - Quality & File Size Compare'
    .short 83,97,118,101,32,65,115,32,45,32,81,117,97,108,105,116
    .short 121,32,38,32,70,105,108,101,32,83,105,122,101,32,67,111
    .short 109,112,97,114,101,0

    .section .rdata,"dr",discard,W_Format_0504ac45
    .globl W_Format_0504ac45
    .p2align 1, 0x0
W_Format_0504ac45:
    # 'Format:'
    .short 70,111,114,109,97,116,58,0

    .section .rdata,"dr",discard,W_JPG_687e5d38
    .globl W_JPG_687e5d38
    .p2align 1, 0x0
W_JPG_687e5d38:
    # 'JPG'
    .short 74,80,71,0

    .section .rdata,"dr",discard,W_PNG_fc46f528
    .globl W_PNG_fc46f528
    .p2align 1, 0x0
W_PNG_fc46f528:
    # 'PNG'
    .short 80,78,71,0

    .section .rdata,"dr",discard,W_BMP_079d4ea6
    .globl W_BMP_079d4ea6
    .p2align 1, 0x0
W_BMP_079d4ea6:
    # 'BMP'
    .short 66,77,80,0

    .section .rdata,"dr",discard,W_TIFF_cdbac6f1
    .globl W_TIFF_cdbac6f1
    .p2align 1, 0x0
W_TIFF_cdbac6f1:
    # 'TIFF'
    .short 84,73,70,70,0

    .section .rdata,"dr",discard,W_GIF_77301115
    .globl W_GIF_77301115
    .p2align 1, 0x0
W_GIF_77301115:
    # 'GIF'
    .short 71,73,70,0

    .section .rdata,"dr",discard,W_TGA_1c5502c0
    .globl W_TGA_1c5502c0
    .p2align 1, 0x0
W_TGA_1c5502c0:
    # 'TGA'
    .short 84,71,65,0

    .section .rdata,"dr",discard,W_PDF_4ce5fca6
    .globl W_PDF_4ce5fca6
    .p2align 1, 0x0
W_PDF_4ce5fca6:
    # 'PDF'
    .short 80,68,70,0

    .section .rdata,"dr",discard,W_Quality_740e422b
    .globl W_Quality_740e422b
    .p2align 1, 0x0
W_Quality_740e422b:
    # 'Quality:'
    .short 81,117,97,108,105,116,121,58,0

    .section .rdata,"dr",discard,W_Calculating_44685244
    .globl W_Calculating_44685244
    .p2align 1, 0x0
W_Calculating_44685244:
    # 'Calculating...'
    .short 67,97,108,99,117,108,97,116,105,110,103,46,46,46,0

    .section .rdata,"dr",discard,W_Save_File_c1fbcd2c
    .globl W_Save_File_c1fbcd2c
    .p2align 1, 0x0
W_Save_File_c1fbcd2c:
    # 'Save File...'
    .short 83,97,118,101,32,70,105,108,101,46,46,46,0

    .section .rdata,"dr",discard,W_xImgCompareDlg_57f73e3d
    .globl W_xImgCompareDlg_57f73e3d
    .p2align 1, 0x0
W_xImgCompareDlg_57f73e3d:
    # 'xImgCompareDlg'
    .short 120,73,109,103,67,111,109,112,97,114,101,68,108,103,0

    .section .rdata,"dr",discard,W_Compare_Images_Side_by_Side_Sync_35fe5a04
    .globl W_Compare_Images_Side_by_Side_Sync_35fe5a04
    .p2align 1, 0x0
W_Compare_Images_Side_by_Side_Sync_35fe5a04:
    # 'Compare Images Side-by-Side (Synchronized Zoom & Pan)'
    .short 67,111,109,112,97,114,101,32,73,109,97,103,101,115,32,83
    .short 105,100,101,45,98,121,45,83,105,100,101,32,40,83,121,110
    .short 99,104,114,111,110,105,122,101,100,32,90,111,111,109,32,38
    .short 32,80,97,110,41,0

    .section .rdata,"dr",discard,W_Synchronize_Zoom_Pan_6af37539
    .globl W_Synchronize_Zoom_Pan_6af37539
    .p2align 1, 0x0
W_Synchronize_Zoom_Pan_6af37539:
    # 'Synchronize Zoom && Pan'
    .short 83,121,110,99,104,114,111,110,105,122,101,32,90,111,111,109
    .short 32,38,38,32,80,97,110,0

    .section .rdata,"dr",discard,W_Fit_All_6e4e841e
    .globl W_Fit_All_6e4e841e
    .p2align 1, 0x0
W_Fit_All_6e4e841e:
    # 'Fit All'
    .short 70,105,116,32,65,108,108,0

    .section .rdata,"dr",discard,W_100_All_672353b6
    .globl W_100_All_672353b6
    .p2align 1, 0x0
W_100_All_672353b6:
    # '100% All'
    .short 49,48,48,37,32,65,108,108,0

    .section .rdata,"dr",discard,W_Zoom_253c65b0
    .globl W_Zoom_253c65b0
    .p2align 1, 0x0
W_Zoom_253c65b0:
    # 'Zoom +'
    .short 90,111,111,109,32,43,0

    .section .rdata,"dr",discard,W_Zoom_1805b519
    .globl W_Zoom_1805b519
    .p2align 1, 0x0
W_Zoom_1805b519:
    # 'Zoom -'
    .short 90,111,111,109,32,45,0

    .section .rdata,"dr",discard,W_Delete_92e9fb98
    .globl W_Delete_92e9fb98
    .p2align 1, 0x0
W_Delete_92e9fb98:
    # 'Delete'
    .short 68,101,108,101,116,101,0

    .section .rdata,"dr",discard,W_xImgSlideDlg_c3e635e8
    .globl W_xImgSlideDlg_c3e635e8
    .p2align 1, 0x0
W_xImgSlideDlg_c3e635e8:
    # 'xImgSlideDlg'
    .short 120,73,109,103,83,108,105,100,101,68,108,103,0

    .section .rdata,"dr",discard,W_Musical_Slideshow_156_Transition_0a367e68
    .globl W_Musical_Slideshow_156_Transition_0a367e68
    .p2align 1, 0x0
W_Musical_Slideshow_156_Transition_0a367e68:
    # 'Musical Slideshow (156 Transition Effects)'
    .short 77,117,115,105,99,97,108,32,83,108,105,100,101,115,104,111
    .short 119,32,40,49,53,54,32,84,114,97,110,115,105,116,105,111
    .short 110,32,69,102,102,101,99,116,115,41,0

    .section .rdata,"dr",discard,W_Transition_Effect_156_available_08254703
    .globl W_Transition_Effect_156_available_08254703
    .p2align 1, 0x0
W_Transition_Effect_156_available_08254703:
    # 'Transition Effect (156 available):'
    .short 84,114,97,110,115,105,116,105,111,110,32,69,102,102,101,99
    .short 116,32,40,49,53,54,32,97,118,97,105,108,97,98,108,101
    .short 41,58,0

    .section .rdata,"dr",discard,W_03d_s_s_0f53097d
    .globl W_03d_s_s_0f53097d
    .p2align 1, 0x0
W_03d_s_s_0f53097d:
    # '#%03d [%s] %s'
    .short 35,37,48,51,100,32,91,37,115,93,32,37,115,0

    .section .rdata,"dr",discard,W_Randomize_across_all_156_transit_169fb79e
    .globl W_Randomize_across_all_156_transit_169fb79e
    .p2align 1, 0x0
W_Randomize_across_all_156_transit_169fb79e:
    # 'Randomize across all 156 transitions'
    .short 82,97,110,100,111,109,105,122,101,32,97,99,114,111,115,115
    .short 32,97,108,108,32,49,53,54,32,116,114,97,110,115,105,116
    .short 105,111,110,115,0

    .section .rdata,"dr",discard,W_Interval_sec_46d1569f
    .globl W_Interval_sec_46d1569f
    .p2align 1, 0x0
W_Interval_sec_46d1569f:
    # 'Interval (sec):'
    .short 73,110,116,101,114,118,97,108,32,40,115,101,99,41,58,0

    .section .rdata,"dr",discard,W_4_abe17a55
    .globl W_4_abe17a55
    .p2align 2, 0x0
W_4_abe17a55:
    # '4'
    .short 52,0

    .section .rdata,"dr",discard,W_Background_Music_MP3_WMA_WAV_f93a54a4
    .globl W_Background_Music_MP3_WMA_WAV_f93a54a4
    .p2align 1, 0x0
W_Background_Music_MP3_WMA_WAV_f93a54a4:
    # 'Background Music (MP3 / WMA / WAV):'
    .short 66,97,99,107,103,114,111,117,110,100,32,77,117,115,105,99
    .short 32,40,77,80,51,32,47,32,87,77,65,32,47,32,87,65
    .short 86,41,58,0

    .section .rdata,"dr",discard,W_Browse_ed858301
    .globl W_Browse_ed858301
    .p2align 1, 0x0
W_Browse_ed858301:
    # 'Browse...'
    .short 66,114,111,119,115,101,46,46,46,0

    .section .rdata,"dr",discard,W_Start_Slideshow_aac5213c
    .globl W_Start_Slideshow_aac5213c
    .p2align 1, 0x0
W_Start_Slideshow_aac5213c:
    # 'Start Slideshow'
    .short 83,116,97,114,116,32,83,108,105,100,101,115,104,111,119,0

    .section .rdata,"dr",discard,W_xImgBatchDlg_bdbb698a
    .globl W_xImgBatchDlg_bdbb698a
    .p2align 1, 0x0
W_xImgBatchDlg_bdbb698a:
    # 'xImgBatchDlg'
    .short 120,73,109,103,66,97,116,99,104,68,108,103,0

    .section .rdata,"dr",discard,W_Batch_Convert_Batch_Rename_b04e9470
    .globl W_Batch_Convert_Batch_Rename_b04e9470
    .p2align 1, 0x0
W_Batch_Convert_Batch_Rename_b04e9470:
    # 'Batch Convert & Batch Rename'
    .short 66,97,116,99,104,32,67,111,110,118,101,114,116,32,38,32
    .short 66,97,116,99,104,32,82,101,110,97,109,101,0

    .section .rdata,"dr",discard,W_BATCH_CONVERT_d_file_s_queued_aca5f1d8
    .globl W_BATCH_CONVERT_d_file_s_queued_aca5f1d8
    .p2align 1, 0x0
W_BATCH_CONVERT_d_file_s_queued_aca5f1d8:
    # 'BATCH CONVERT (%d file(s) queued)'
    .short 66,65,84,67,72,32,67,79,78,86,69,82,84,32,40,37
    .short 100,32,102,105,108,101,40,115,41,32,113,117,101,117,101,100
    .short 41,0

    .section .rdata,"dr",discard,W_s_Converted_086913d7
    .globl W_s_Converted_086913d7
    .p2align 1, 0x0
W_s_Converted_086913d7:
    # '%s\\Converted'
    .short 37,115,92,67,111,110,118,101,114,116,101,100,0

    .section .rdata,"dr",discard,W_Output_Dir_6f2d91eb
    .globl W_Output_Dir_6f2d91eb
    .p2align 1, 0x0
W_Output_Dir_6f2d91eb:
    # 'Output Dir:'
    .short 79,117,116,112,117,116,32,68,105,114,58,0

    .section .rdata,"dr",discard,W_90_2a361f57
    .globl W_90_2a361f57
    .p2align 2, 0x0
W_90_2a361f57:
    # '90'
    .short 57,48,0

    .section .rdata,"dr",discard,W_Grayscale_16c7af6e
    .globl W_Grayscale_16c7af6e
    .p2align 1, 0x0
W_Grayscale_16c7af6e:
    # 'Grayscale'
    .short 71,114,97,121,115,99,97,108,101,0

    .section .rdata,"dr",discard,W_Resize_W_H_a6c77e2b
    .globl W_Resize_W_H_a6c77e2b
    .p2align 1, 0x0
W_Resize_W_H_a6c77e2b:
    # 'Resize W/H:'
    .short 82,101,115,105,122,101,32,87,47,72,58,0

    .section .rdata,"dr",discard,W_1920_a36f5384
    .globl W_1920_a36f5384
    .p2align 1, 0x0
W_1920_a36f5384:
    # '1920'
    .short 49,57,50,48,0

    .section .rdata,"dr",discard,W_1080_01ccb8df
    .globl W_1080_01ccb8df
    .p2align 1, 0x0
W_1080_01ccb8df:
    # '1080'
    .short 49,48,56,48,0

    .section .rdata,"dr",discard,W_Watermark_3c082729
    .globl W_Watermark_3c082729
    .p2align 1, 0x0
W_Watermark_3c082729:
    # 'Watermark:'
    .short 87,97,116,101,114,109,97,114,107,58,0

    .section .rdata,"dr",discard,W_Convert_All_1e73a07d
    .globl W_Convert_All_1e73a07d
    .p2align 1, 0x0
W_Convert_All_1e73a07d:
    # 'Convert All'
    .short 67,111,110,118,101,114,116,32,65,108,108,0

    .section .rdata,"dr",discard,W_BATCH_RENAME_Tokens_sequence_N_o_c3245a5a
    .globl W_BATCH_RENAME_Tokens_sequence_N_o_c3245a5a
    .p2align 1, 0x0
W_BATCH_RENAME_Tokens_sequence_N_o_c3245a5a:
    # 'BATCH RENAME (Tokens: #### sequence, $N orig name, $Y $M $D date)'
    .short 66,65,84,67,72,32,82,69,78,65,77,69,32,40,84,111
    .short 107,101,110,115,58,32,35,35,35,35,32,115,101,113,117,101
    .short 110,99,101,44,32,36,78,32,111,114,105,103,32,110,97,109
    .short 101,44,32,36,89,32,36,77,32,36,68,32,100,97,116,101
    .short 41,0

    .section .rdata,"dr",discard,W_Template_6d021a10
    .globl W_Template_6d021a10
    .p2align 1, 0x0
W_Template_6d021a10:
    # 'Template:'
    .short 84,101,109,112,108,97,116,101,58,0

    .section .rdata,"dr",discard,W_Photo_Y_M_D_c933a1b1
    .globl W_Photo_Y_M_D_c933a1b1
    .p2align 1, 0x0
W_Photo_Y_M_D_c933a1b1:
    # 'Photo_$Y$M$D_####'
    .short 80,104,111,116,111,95,36,89,36,77,36,68,95,35,35,35
    .short 35,0

    .section .rdata,"dr",discard,W_Start_95fb6868
    .globl W_Start_95fb6868
    .p2align 1, 0x0
W_Start_95fb6868:
    # 'Start #:'
    .short 83,116,97,114,116,32,35,58,0

    .section .rdata,"dr",discard,W_1_46bb9fb4
    .globl W_1_46bb9fb4
    .p2align 2, 0x0
W_1_46bb9fb4:
    # '1'
    .short 49,0

    .section .rdata,"dr",discard,W_Search_393ed4d9
    .globl W_Search_393ed4d9
    .p2align 1, 0x0
W_Search_393ed4d9:
    # 'Search:'
    .short 83,101,97,114,99,104,58,0

    .section .rdata,"dr",discard,W_Replace_b7124d21
    .globl W_Replace_b7124d21
    .p2align 1, 0x0
W_Replace_b7124d21:
    # 'Replace:'
    .short 82,101,112,108,97,99,101,58,0

    .section .rdata,"dr",discard,W_Case_c94677bd
    .globl W_Case_c94677bd
    .p2align 1, 0x0
W_Case_c94677bd:
    # 'Case:'
    .short 67,97,115,101,58,0

    .section .rdata,"dr",discard,W_Keep_Original_efeb5e6b
    .globl W_Keep_Original_efeb5e6b
    .p2align 1, 0x0
W_Keep_Original_efeb5e6b:
    # 'Keep Original'
    .short 75,101,101,112,32,79,114,105,103,105,110,97,108,0

    .section .rdata,"dr",discard,W_lowercase_f4435cc7
    .globl W_lowercase_f4435cc7
    .p2align 1, 0x0
W_lowercase_f4435cc7:
    # 'lowercase'
    .short 108,111,119,101,114,99,97,115,101,0

    .section .rdata,"dr",discard,W_UPPERCASE_81ea2747
    .globl W_UPPERCASE_81ea2747
    .p2align 1, 0x0
W_UPPERCASE_81ea2747:
    # 'UPPERCASE'
    .short 85,80,80,69,82,67,65,83,69,0

    .section .rdata,"dr",discard,W_Rename_All_19633c33
    .globl W_Rename_All_19633c33
    .p2align 1, 0x0
W_Rename_All_19633c33:
    # 'Rename All'
    .short 82,101,110,97,109,101,32,65,108,108,0

    .section .rdata,"dr",discard,W_Close_026690e8
    .globl W_Close_026690e8
    .p2align 1, 0x0
W_Close_026690e8:
    # 'Close'
    .short 67,108,111,115,101,0

    .section .rdata,"dr",discard,W_s_ContactSheet_png_95a8d53c
    .globl W_s_ContactSheet_png_95a8d53c
    .p2align 1, 0x0
W_s_ContactSheet_png_95a8d53c:
    # '%s\\ContactSheet.png'
    .short 37,115,92,67,111,110,116,97,99,116,83,104,101,101,116,46
    .short 112,110,103,0

    .section .rdata,"dr",discard,W_PNG_Image_png_JPEG_Image_jpg_Mul_94735c9e
    .globl W_PNG_Image_png_JPEG_Image_jpg_Mul_94735c9e
    .p2align 1, 0x0
W_PNG_Image_png_JPEG_Image_jpg_Mul_94735c9e:
    # 'PNG Image\x00*.png\x00JPEG Image\x00*.jpg\x00Multi-Page PDF\x00*.pdf'
    .short 80,78,71,32,73,109,97,103,101,0,42,46,112,110,103,0
    .short 74,80,69,71,32,73,109,97,103,101,0,42,46,106,112,103
    .short 0,77,117,108,116,105,45,80,97,103,101,32,80,68,70,0
    .short 42,46,112,100,102,0,0

    .section .rdata,"dr",discard,W_xImageMachine_Contact_Sheet_782e72ca
    .globl W_xImageMachine_Contact_Sheet_782e72ca
    .p2align 1, 0x0
W_xImageMachine_Contact_Sheet_782e72ca:
    # 'xImageMachine Contact Sheet'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,67,111
    .short 110,116,97,99,116,32,83,104,101,101,116,0

    .section .rdata,"dr",discard,W_Created_with_xImageMachine_ce5bf804
    .globl W_Created_with_xImageMachine_ce5bf804
    .p2align 1, 0x0
W_Created_with_xImageMachine_ce5bf804:
    # 'Created with xImageMachine'
    .short 67,114,101,97,116,101,100,32,119,105,116,104,32,120,73,109
    .short 97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_Contact_Sheet_e04699de
    .globl W_Contact_Sheet_e04699de
    .p2align 1, 0x0
W_Contact_Sheet_e04699de:
    # 'Contact Sheet'
    .short 67,111,110,116,97,99,116,32,83,104,101,101,116,0

    .section .rdata,"dr",discard,W_Contact_sheet_created_successful_e5331ece
    .globl W_Contact_sheet_created_successful_e5331ece
    .p2align 1, 0x0
W_Contact_sheet_created_successful_e5331ece:
    # 'Contact sheet created successfully!'
    .short 67,111,110,116,97,99,116,32,115,104,101,101,116,32,99,114
    .short 101,97,116,101,100,32,115,117,99,99,101,115,115,102,117,108
    .short 108,121,33,0

    .section .rdata,"dr",discard,W_Could_not_save_every_page_Check__f0f1b83f
    .globl W_Could_not_save_every_page_Check__f0f1b83f
    .p2align 1, 0x0
W_Could_not_save_every_page_Check__f0f1b83f:
    # 'Could not save every page. Check the output names and permissions.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,101
    .short 118,101,114,121,32,112,97,103,101,46,32,67,104,101,99,107
    .short 32,116,104,101,32,111,117,116,112,117,116,32,110,97,109,101
    .short 115,32,97,110,100,32,112,101,114,109,105,115,115,105,111,110
    .short 115,46,0

    .section .rdata,"dr",discard,W_s_xImageMachine_Montage_png_6c61b9e6
    .globl W_s_xImageMachine_Montage_png_6c61b9e6
    .p2align 1, 0x0
W_s_xImageMachine_Montage_png_6c61b9e6:
    # '%s\\xImageMachine_Montage.png'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 95,77,111,110,116,97,103,101,46,112,110,103,0

    .section .rdata,"dr",discard,W_Photo_Montage_a45a2de2
    .globl W_Photo_Montage_a45a2de2
    .p2align 1, 0x0
W_Photo_Montage_a45a2de2:
    # 'Photo Montage'
    .short 80,104,111,116,111,32,77,111,110,116,97,103,101,0

    .section .rdata,"dr",discard,W_Could_not_save_the_montage_Check_e6d50491
    .globl W_Could_not_save_the_montage_Check_e6d50491
    .p2align 1, 0x0
W_Could_not_save_the_montage_Check_e6d50491:
    # 'Could not save the montage. Check whether xImageMachine_Montage.png already exists.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,109,111,110,116,97,103,101,46,32,67,104,101,99
    .short 107,32,119,104,101,116,104,101,114,32,120,73,109,97,103,101
    .short 77,97,99,104,105,110,101,95,77,111,110,116,97,103,101,46
    .short 112,110,103,32,97,108,114,101,97,100,121,32,101,120,105,115
    .short 116,115,46,0

    .section .rdata,"dr",discard,W_Wallpaper_Anywhere_400dd662
    .globl W_Wallpaper_Anywhere_400dd662
    .p2align 1, 0x0
W_Wallpaper_Anywhere_400dd662:
    # 'Wallpaper Anywhere'
    .short 87,97,108,108,112,97,112,101,114,32,65,110,121,119,104,101
    .short 114,101,0

    .section .rdata,"dr",discard,W_Artistic_photo_montage_saved_to__183301e9
    .globl W_Artistic_photo_montage_saved_to__183301e9
    .p2align 1, 0x0
W_Artistic_photo_montage_saved_to__183301e9:
    # 'Artistic photo montage saved to xImageMachine_Montage.png!\n\nSet it as your Desktop Wallpaper now?'
    .short 65,114,116,105,115,116,105,99,32,112,104,111,116,111,32,109
    .short 111,110,116,97,103,101,32,115,97,118,101,100,32,116,111,32
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,95,77,111
    .short 110,116,97,103,101,46,112,110,103,33,10,10,83,101,116,32
    .short 105,116,32,97,115,32,121,111,117,114,32,68,101,115,107,116
    .short 111,112,32,87,97,108,108,112,97,112,101,114,32,110,111,119
    .short 63,0

    .section .rdata,"dr",discard,W_Scanner_WIA_4993a14c
    .globl W_Scanner_WIA_4993a14c
    .p2align 1, 0x0
W_Scanner_WIA_4993a14c:
    # 'Scanner (WIA)'
    .short 83,99,97,110,110,101,114,32,40,87,73,65,41,0

    .section .rdata,"dr",discard,W_No_scanner_acquired_or_scan_canc_89f23f91
    .globl W_No_scanner_acquired_or_scan_canc_89f23f91
    .p2align 1, 0x0
W_No_scanner_acquired_or_scan_canc_89f23f91:
    # 'No scanner acquired or scan cancelled.'
    .short 78,111,32,115,99,97,110,110,101,114,32,97,99,113,117,105
    .short 114,101,100,32,111,114,32,115,99,97,110,32,99,97,110,99
    .short 101,108,108,101,100,46,0

    .section .rdata,"dr",discard,W_Batch_Scan_18054456
    .globl W_Batch_Scan_18054456
    .p2align 1, 0x0
W_Batch_Scan_18054456:
    # 'Batch Scan'
    .short 66,97,116,99,104,32,83,99,97,110,0

    .section .rdata,"dr",discard,W_Page_scanned_Scan_another_page_i_67cc850e
    .globl W_Page_scanned_Scan_another_page_i_67cc850e
    .p2align 1, 0x0
W_Page_scanned_Scan_another_page_i_67cc850e:
    # 'Page scanned! Scan another page into this batch?'
    .short 80,97,103,101,32,115,99,97,110,110,101,100,33,32,83,99
    .short 97,110,32,97,110,111,116,104,101,114,32,112,97,103,101,32
    .short 105,110,116,111,32,116,104,105,115,32,98,97,116,99,104,63
    .short 0

    .section .rdata,"dr",discard,W_s_ScannedBatch_pdf_fb627232
    .globl W_s_ScannedBatch_pdf_fb627232
    .p2align 1, 0x0
W_s_ScannedBatch_pdf_fb627232:
    # '%s\\ScannedBatch.pdf'
    .short 37,115,92,83,99,97,110,110,101,100,66,97,116,99,104,46
    .short 112,100,102,0

    .section .rdata,"dr",discard,W_PDF_Document_pdf_2f856f70
    .globl W_PDF_Document_pdf_2f856f70
    .p2align 1, 0x0
W_PDF_Document_pdf_2f856f70:
    # 'PDF Document\x00*.pdf'
    .short 80,68,70,32,68,111,99,117,109,101,110,116,0,42,46,112
    .short 100,102,0,0

    .section .rdata,"dr",discard,W_PDF_Document_pdf_PNG_Image_png_J_56477f9e
    .globl W_PDF_Document_pdf_PNG_Image_png_J_56477f9e
    .p2align 1, 0x0
W_PDF_Document_pdf_PNG_Image_png_J_56477f9e:
    # 'PDF Document\x00*.pdf\x00PNG Image\x00*.png\x00JPEG Image\x00*.jpg\x00TIFF\x00*.tif'
    .short 80,68,70,32,68,111,99,117,109,101,110,116,0,42,46,112
    .short 100,102,0,80,78,71,32,73,109,97,103,101,0,42,46,112
    .short 110,103,0,74,80,69,71,32,73,109,97,103,101,0,42,46
    .short 106,112,103,0,84,73,70,70,0,42,46,116,105,102,0,0

    .section .rdata,"dr",discard,W_pdf_62fe32f0
    .globl W_pdf_62fe32f0
    .p2align 1, 0x0
W_pdf_62fe32f0:
    # 'pdf'
    .short 112,100,102,0

    .section .rdata,"dr",discard,W_pdf_149f6890
    .globl W_pdf_149f6890
    .p2align 1, 0x0
W_pdf_149f6890:
    # '.pdf'
    .short 46,112,100,102,0

    .section .rdata,"dr",discard,W_Choose_a_PDF_filename_to_save_al_5c83babe
    .globl W_Choose_a_PDF_filename_to_save_al_5c83babe
    .p2align 1, 0x0
W_Choose_a_PDF_filename_to_save_al_5c83babe:
    # 'Choose a PDF filename to save all pages.'
    .short 67,104,111,111,115,101,32,97,32,80,68,70,32,102,105,108
    .short 101,110,97,109,101,32,116,111,32,115,97,118,101,32,97,108
    .short 108,32,112,97,103,101,115,46,0

    .section .rdata,"dr",discard,W_Save_failed_Choose_another_desti_ef523b7d
    .globl W_Save_failed_Choose_another_desti_ef523b7d
    .p2align 1, 0x0
W_Save_failed_Choose_another_desti_ef523b7d:
    # 'Save failed. Choose another destination.'
    .short 83,97,118,101,32,102,97,105,108,101,100,46,32,67,104,111
    .short 111,115,101,32,97,110,111,116,104,101,114,32,100,101,115,116
    .short 105,110,97,116,105,111,110,46,0

    .section .rdata,"dr",discard,W_sxImageMachine_Email_u_00e45b37
    .globl W_sxImageMachine_Email_u_00e45b37
    .p2align 1, 0x0
W_sxImageMachine_Email_u_00e45b37:
    # '%sxImageMachine_Email_%u'
    .short 37,115,120,73,109,97,103,101,77,97,99,104,105,110,101,95
    .short 69,109,97,105,108,95,37,117,0

    .section .rdata,"dr",discard,W_mailto_subject_Shared_20Photos_8931618b
    .globl W_mailto_subject_Shared_20Photos_8931618b
    .p2align 1, 0x0
W_mailto_subject_Shared_20Photos_8931618b:
    # 'mailto:?subject=Shared%20Photos'
    .short 109,97,105,108,116,111,58,63,115,117,98,106,101,99,116,61
    .short 83,104,97,114,101,100,37,50,48,80,104,111,116,111,115,0

    .section .rdata,"dr",discard,W_open_e494eeef
    .globl W_open_e494eeef
    .p2align 1, 0x0
W_open_e494eeef:
    # 'open'
    .short 111,112,101,110,0

    .section .rdata,"dr",discard,W_select_s_e773caaf
    .globl W_select_s_e773caaf
    .p2align 1, 0x0
W_select_s_e773caaf:
    # '/select,"%s"'
    .short 47,115,101,108,101,99,116,44,34,37,115,34,0

    .section .rdata,"dr",discard,W_explorer_exe_3149293b
    .globl W_explorer_exe_3149293b
    .p2align 1, 0x0
W_explorer_exe_3149293b:
    # 'explorer.exe'
    .short 101,120,112,108,111,114,101,114,46,101,120,101,0

    .section .rdata,"dr",discard,W_xImgExifDlg_5ef73500
    .globl W_xImgExifDlg_5ef73500
    .p2align 1, 0x0
W_xImgExifDlg_5ef73500:
    # 'xImgExifDlg'
    .short 120,73,109,103,69,120,105,102,68,108,103,0

    .section .rdata,"dr",discard,W_EXIF_Metadata_Lossless_JPEG_Comm_247625f9
    .globl W_EXIF_Metadata_Lossless_JPEG_Comm_247625f9
    .p2align 1, 0x0
W_EXIF_Metadata_Lossless_JPEG_Comm_247625f9:
    # 'EXIF Metadata & Lossless JPEG Comment'
    .short 69,88,73,70,32,77,101,116,97,100,97,116,97,32,38,32
    .short 76,111,115,115,108,101,115,115,32,74,80,69,71,32,67,111
    .short 109,109,101,110,116,0

    .section .rdata,"dr",discard,W_File_s_Format_s_Dimensions_d_x_d_436e31d2
    .globl W_File_s_Format_s_Dimensions_d_x_d_436e31d2
    .p2align 1, 0x0
W_File_s_Format_s_Dimensions_d_x_d_436e31d2:
    # 'File: %s\r\nFormat: %s  |  Dimensions: %d x %d  |  File Size: %lld bytes\r\nCamera: %s %s\r\nDate Taken: %s\r\nExposure: %s   Aperture: %s   ISO: %s   Focal: %s'
    .short 70,105,108,101,58,32,37,115,13,10,70,111,114,109,97,116
    .short 58,32,37,115,32,32,124,32,32,68,105,109,101,110,115,105
    .short 111,110,115,58,32,37,100,32,120,32,37,100,32,32,124,32
    .short 32,70,105,108,101,32,83,105,122,101,58,32,37,108,108,100
    .short 32,98,121,116,101,115,13,10,67,97,109,101,114,97,58,32
    .short 37,115,32,37,115,13,10,68,97,116,101,32,84,97,107,101
    .short 110,58,32,37,115,13,10,69,120,112,111,115,117,114,101,58
    .short 32,37,115,32,32,32,65,112,101,114,116,117,114,101,58,32
    .short 37,115,32,32,32,73,83,79,58,32,37,115,32,32,32,70
    .short 111,99,97,108,58,32,37,115,0

    .section .rdata,"dr",discard,W_JPEG_Comment_Lossless_COM_marker_44e6b416
    .globl W_JPEG_Comment_Lossless_COM_marker_44e6b416
    .p2align 1, 0x0
W_JPEG_Comment_Lossless_COM_marker_44e6b416:
    # 'JPEG Comment (Lossless COM marker):'
    .short 74,80,69,71,32,67,111,109,109,101,110,116,32,40,76,111
    .short 115,115,108,101,115,115,32,67,79,77,32,109,97,114,107,101
    .short 114,41,58,0

    .section .rdata,"dr",discard,W_Save_Comment_a04bc7be
    .globl W_Save_Comment_a04bc7be
    .p2align 1, 0x0
W_Save_Comment_a04bc7be:
    # 'Save Comment'
    .short 83,97,118,101,32,67,111,109,109,101,110,116,0

    .section .rdata,"dr",discard,W_xImgSetDlg_ca3a8890
    .globl W_xImgSetDlg_ca3a8890
    .p2align 1, 0x0
W_xImgSetDlg_ca3a8890:
    # 'xImgSetDlg'
    .short 120,73,109,103,83,101,116,68,108,103,0

    .section .rdata,"dr",discard,W_xImageMachine_Settings_c3618a26
    .globl W_xImageMachine_Settings_c3618a26
    .p2align 1, 0x0
W_xImageMachine_Settings_c3618a26:
    # 'xImageMachine Settings'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,83,101
    .short 116,116,105,110,103,115,0

    .section .rdata,"dr",discard,W_Theme_Mode_2e6fbffa
    .globl W_Theme_Mode_2e6fbffa
    .p2align 1, 0x0
W_Theme_Mode_2e6fbffa:
    # 'Theme Mode:'
    .short 84,104,101,109,101,32,77,111,100,101,58,0

    .section .rdata,"dr",discard,W_Follow_System_Default_27444a31
    .globl W_Follow_System_Default_27444a31
    .p2align 1, 0x0
W_Follow_System_Default_27444a31:
    # 'Follow System (Default)'
    .short 70,111,108,108,111,119,32,83,121,115,116,101,109,32,40,68
    .short 101,102,97,117,108,116,41,0

    .section .rdata,"dr",discard,W_Light_Mode_814d34ce
    .globl W_Light_Mode_814d34ce
    .p2align 1, 0x0
W_Light_Mode_814d34ce:
    # 'Light Mode'
    .short 76,105,103,104,116,32,77,111,100,101,0

    .section .rdata,"dr",discard,W_Dark_Mode_65b96746
    .globl W_Dark_Mode_65b96746
    .p2align 1, 0x0
W_Dark_Mode_65b96746:
    # 'Dark Mode'
    .short 68,97,114,107,32,77,111,100,101,0

    .section .rdata,"dr",discard,W_Enable_Auto_Update_from_GitHub_R_eb7eaa57
    .globl W_Enable_Auto_Update_from_GitHub_R_eb7eaa57
    .p2align 1, 0x0
W_Enable_Auto_Update_from_GitHub_R_eb7eaa57:
    # 'Enable Auto-Update from GitHub Releases'
    .short 69,110,97,98,108,101,32,65,117,116,111,45,85,112,100,97
    .short 116,101,32,102,114,111,109,32,71,105,116,72,117,98,32,82
    .short 101,108,101,97,115,101,115,0

    .section .rdata,"dr",discard,W_Check_Frequency_2121aee9
    .globl W_Check_Frequency_2121aee9
    .p2align 1, 0x0
W_Check_Frequency_2121aee9:
    # 'Check Frequency:'
    .short 67,104,101,99,107,32,70,114,101,113,117,101,110,99,121,58
    .short 0
    .section .rdata,"dr"
    .p2align 3, 0x0
k_upd_freq_hours:
    .long 0                               # 0x0
    .long 1                               # 0x1
    .long 6                               # 0x6
    .long 12                              # 0xc
    .long 24                              # 0x18
    .long 168                             # 0xa8
    .long 720                             # 0x2d0

    .section .rdata,"dr",discard,W_Every_d_Hours_Custom_2d5252cc
    .globl W_Every_d_Hours_Custom_2d5252cc
    .p2align 1, 0x0
W_Every_d_Hours_Custom_2d5252cc:
    # 'Every %d Hours (Custom)'
    .short 69,118,101,114,121,32,37,100,32,72,111,117,114,115,32,40
    .short 67,117,115,116,111,109,41,0

    .section .rdata,"dr",discard,W_GitHub_Owner_66d75410
    .globl W_GitHub_Owner_66d75410
    .p2align 1, 0x0
W_GitHub_Owner_66d75410:
    # 'GitHub Owner:'
    .short 71,105,116,72,117,98,32,79,119,110,101,114,58,0

    .section .rdata,"dr",discard,W_Repo_ed528478
    .globl W_Repo_ed528478
    .p2align 1, 0x0
W_Repo_ed528478:
    # 'Repo:'
    .short 82,101,112,111,58,0

    .section .rdata,"dr",discard,W_Portable_Mode_store_settings_DB__f6235ca5
    .globl W_Portable_Mode_store_settings_DB__f6235ca5
    .p2align 1, 0x0
W_Portable_Mode_store_settings_DB__f6235ca5:
    # 'Portable Mode (store settings && DB in app folder for USB)'
    .short 80,111,114,116,97,98,108,101,32,77,111,100,101,32,40,115
    .short 116,111,114,101,32,115,101,116,116,105,110,103,115,32,38,38
    .short 32,68,66,32,105,110,32,97,112,112,32,102,111,108,100,101
    .short 114,32,102,111,114,32,85,83,66,41,0

    .section .rdata,"dr",discard,W_Allow_Dual_Multiple_Instances_d08cee1d
    .globl W_Allow_Dual_Multiple_Instances_d08cee1d
    .p2align 1, 0x0
W_Allow_Dual_Multiple_Instances_d08cee1d:
    # 'Allow Dual / Multiple Instances'
    .short 65,108,108,111,119,32,68,117,97,108,32,47,32,77,117,108
    .short 116,105,112,108,101,32,73,110,115,116,97,110,99,101,115,0

    .section .rdata,"dr",discard,W_Press_Esc_key_to_exit_xImageMach_78c98b30
    .globl W_Press_Esc_key_to_exit_xImageMach_78c98b30
    .p2align 1, 0x0
W_Press_Esc_key_to_exit_xImageMach_78c98b30:
    # 'Press Esc key to exit xImageMachine'
    .short 80,114,101,115,115,32,69,115,99,32,107,101,121,32,116,111
    .short 32,101,120,105,116,32,120,73,109,97,103,101,77,97,99,104
    .short 105,110,101,0

    .section .rdata,"dr",discard,W_Mouse_Wheel_Action_fa3dfb48
    .globl W_Mouse_Wheel_Action_fa3dfb48
    .p2align 1, 0x0
W_Mouse_Wheel_Action_fa3dfb48:
    # 'Mouse Wheel Action:'
    .short 77,111,117,115,101,32,87,104,101,101,108,32,65,99,116,105
    .short 111,110,58,0

    .section .rdata,"dr",discard,W_Zoom_In_Out_bee05058
    .globl W_Zoom_In_Out_bee05058
    .p2align 1, 0x0
W_Zoom_In_Out_bee05058:
    # 'Zoom In / Out'
    .short 90,111,111,109,32,73,110,32,47,32,79,117,116,0

    .section .rdata,"dr",discard,W_Next_Previous_Image_bd2874f5
    .globl W_Next_Previous_Image_bd2874f5
    .p2align 1, 0x0
W_Next_Previous_Image_bd2874f5:
    # 'Next / Previous Image'
    .short 78,101,120,116,32,47,32,80,114,101,118,105,111,117,115,32
    .short 73,109,97,103,101,0

    .section .rdata,"dr",discard,W_Scroll_Vertically_e9a8fb43
    .globl W_Scroll_Vertically_e9a8fb43
    .p2align 1, 0x0
W_Scroll_Vertically_e9a8fb43:
    # 'Scroll Vertically'
    .short 83,99,114,111,108,108,32,86,101,114,116,105,99,97,108,108
    .short 121,0

    .section .rdata,"dr",discard,W_Single_click_toggles_Best_Fit_Ac_a5a181ac
    .globl W_Single_click_toggles_Best_Fit_Ac_a5a181ac
    .p2align 1, 0x0
W_Single_click_toggles_Best_Fit_Ac_a5a181ac:
    # 'Single-click toggles Best Fit / Actual Size (100%)'
    .short 83,105,110,103,108,101,45,99,108,105,99,107,32,116,111,103
    .short 103,108,101,115,32,66,101,115,116,32,70,105,116,32,47,32
    .short 65,99,116,117,97,108,32,83,105,122,101,32,40,49,48,48
    .short 37,41,0

    .section .rdata,"dr",discard,W_Auto_rotate_images_by_EXIF_orien_dd8dcad7
    .globl W_Auto_rotate_images_by_EXIF_orien_dd8dcad7
    .p2align 1, 0x0
W_Auto_rotate_images_by_EXIF_orien_dd8dcad7:
    # 'Auto-rotate images by EXIF orientation'
    .short 65,117,116,111,45,114,111,116,97,116,101,32,105,109,97,103
    .short 101,115,32,98,121,32,69,88,73,70,32,111,114,105,101,110
    .short 116,97,116,105,111,110,0

    .section .rdata,"dr",discard,W_Smooth_high_quality_scaling_a528fc31
    .globl W_Smooth_high_quality_scaling_a528fc31
    .p2align 1, 0x0
W_Smooth_high_quality_scaling_a528fc31:
    # 'Smooth high-quality scaling'
    .short 83,109,111,111,116,104,32,104,105,103,104,45,113,117,97,108
    .short 105,116,121,32,115,99,97,108,105,110,103,0

    .section .rdata,"dr",discard,W_Enable_One_Click_Magnifier_hold__056f266d
    .globl W_Enable_One_Click_Magnifier_hold__056f266d
    .p2align 1, 0x0
W_Enable_One_Click_Magnifier_hold__056f266d:
    # 'Enable One-Click Magnifier (hold Left click)'
    .short 69,110,97,98,108,101,32,79,110,101,45,67,108,105,99,107
    .short 32,77,97,103,110,105,102,105,101,114,32,40,104,111,108,100
    .short 32,76,101,102,116,32,99,108,105,99,107,41,0

    .section .rdata,"dr",discard,W_1f_d7b2f593
    .globl W_1f_d7b2f593
    .p2align 1, 0x0
W_1f_d7b2f593:
    # '%.1f'
    .short 37,46,49,102,0

    .section .rdata,"dr",discard,W_Mag_Size_4a91ebc0
    .globl W_Mag_Size_4a91ebc0
    .p2align 1, 0x0
W_Mag_Size_4a91ebc0:
    # 'Mag Size:'
    .short 77,97,103,32,83,105,122,101,58,0

    .section .rdata,"dr",discard,W_Zoom_203a99c1
    .globl W_Zoom_203a99c1
    .p2align 1, 0x0
W_Zoom_203a99c1:
    # 'Zoom:'
    .short 90,111,111,109,58,0

    .section .rdata,"dr",discard,W_Square_b53e6b03
    .globl W_Square_b53e6b03
    .p2align 1, 0x0
W_Square_b53e6b03:
    # 'Square'
    .short 83,113,117,97,114,101,0

    .section .rdata,"dr",discard,W_Circle_907efe62
    .globl W_Circle_907efe62
    .p2align 1, 0x0
W_Circle_907efe62:
    # 'Circle'
    .short 67,105,114,99,108,101,0

    .section .rdata,"dr",discard,W_Primary_External_Editor_Hotkey_E_07951e42
    .globl W_Primary_External_Editor_Hotkey_E_07951e42
    .p2align 1, 0x0
W_Primary_External_Editor_Hotkey_E_07951e42:
    # 'Primary External Editor (Hotkey E):'
    .short 80,114,105,109,97,114,121,32,69,120,116,101,114,110,97,108
    .short 32,69,100,105,116,111,114,32,40,72,111,116,107,101,121,32
    .short 69,41,58,0

    .section .rdata,"dr",discard,W_Windows_File_Associations_b2356a56
    .globl W_Windows_File_Associations_b2356a56
    .p2align 1, 0x0
W_Windows_File_Associations_b2356a56:
    # 'Windows File Associations:'
    .short 87,105,110,100,111,119,115,32,70,105,108,101,32,65,115,115
    .short 111,99,105,97,116,105,111,110,115,58,0

    .section .rdata,"dr",discard,W_Register_Set_as_Default_App_b780704a
    .globl W_Register_Set_as_Default_App_b780704a
    .p2align 1, 0x0
W_Register_Set_as_Default_App_b780704a:
    # 'Register && Set as Default App...'
    .short 82,101,103,105,115,116,101,114,32,38,38,32,83,101,116,32
    .short 97,115,32,68,101,102,97,117,108,116,32,65,112,112,46,46
    .short 46,0

    .section .rdata,"dr",discard,W_Save_Settings_2ffc281a
    .globl W_Save_Settings_2ffc281a
    .p2align 1, 0x0
W_Save_Settings_2ffc281a:
    # 'Save Settings'
    .short 83,97,118,101,32,83,101,116,116,105,110,103,115,0

    .section .rdata,"dr",discard,W_xImgUpdateDlg_3b1de0d5
    .globl W_xImgUpdateDlg_3b1de0d5
    .p2align 1, 0x0
W_xImgUpdateDlg_3b1de0d5:
    # 'xImgUpdateDlg'
    .short 120,73,109,103,85,112,100,97,116,101,68,108,103,0

    .section .rdata,"dr",discard,W_xImageMachine_Update_Available_b3b7baa0
    .globl W_xImageMachine_Update_Available_b3b7baa0
    .p2align 1, 0x0
W_xImageMachine_Update_Available_b3b7baa0:
    # 'xImageMachine Update Available'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,85,112
    .short 100,97,116,101,32,65,118,97,105,108,97,98,108,101,0

    .section .rdata,"dr",discard,A_new_8ccd617e
    .globl A_new_8ccd617e
    .p2align 2, 0x0
A_new_8ccd617e:
    .asciz	"new"

    .section .rdata,"dr",discard,W_A_new_version_of_xImageMachine_s_b9284036
    .globl W_A_new_version_of_xImageMachine_s_b9284036
    .p2align 1, 0x0
W_A_new_version_of_xImageMachine_s_b9284036:
    # 'A new version of xImageMachine (%s) is available!'
    .short 65,32,110,101,119,32,118,101,114,115,105,111,110,32,111,102
    .short 32,120,73,109,97,103,101,77,97,99,104,105,110,101,32,40
    .short 37,115,41,32,105,115,32,97,118,97,105,108,97,98,108,101
    .short 33,0

    .section .rdata,"dr",discard,W_1_5_0_d874afe2
    .globl W_1_5_0_d874afe2
    .p2align 1, 0x0
W_1_5_0_d874afe2:
    # '1.5.0'
    .short 49,46,53,46,48,0

    .section .rdata,"dr",discard,W_Installed_v_s_Latest_s_2a0ad183
    .globl W_Installed_v_s_Latest_s_2a0ad183
    .p2align 1, 0x0
W_Installed_v_s_Latest_s_2a0ad183:
    # 'Installed: v%s   |   Latest: %s'
    .short 73,110,115,116,97,108,108,101,100,58,32,118,37,115,32,32
    .short 32,124,32,32,32,76,97,116,101,115,116,58,32,37,115,0

    .section .rdata,"dr",discard,W_Release_Notes_ec407753
    .globl W_Release_Notes_ec407753
    .p2align 1, 0x0
W_Release_Notes_ec407753:
    # 'Release Notes:'
    .short 82,101,108,101,97,115,101,32,78,111,116,101,115,58,0

    .section .rdata,"dr",discard,W_EDIT_dadb7f0d
    .globl W_EDIT_dadb7f0d
    .p2align 1, 0x0
W_EDIT_dadb7f0d:
    # 'EDIT'
    .short 69,68,73,84,0

    .section .rdata,"dr",discard,W_View_on_GitHub_10067dd6
    .globl W_View_on_GitHub_10067dd6
    .p2align 1, 0x0
W_View_on_GitHub_10067dd6:
    # 'View on GitHub'
    .short 86,105,101,119,32,111,110,32,71,105,116,72,117,98,0

    .section .rdata,"dr",discard,W_Download_Update_79c38e55
    .globl W_Download_Update_79c38e55
    .p2align 1, 0x0
W_Download_Update_79c38e55:
    # 'Download && Update'
    .short 68,111,119,110,108,111,97,100,32,38,38,32,85,112,100,97
    .short 116,101,0

    .section .rdata,"dr",discard,W_Later_7e7df039
    .globl W_Later_7e7df039
    .p2align 1, 0x0
W_Later_7e7df039:
    # 'Later'
    .short 76,97,116,101,114,0

    .section .rdata,"dr",discard,W_Open_Release_Page_9ebe9849
    .globl W_Open_Release_Page_9ebe9849
    .p2align 1, 0x0
W_Open_Release_Page_9ebe9849:
    # 'Open Release Page'
    .short 79,112,101,110,32,82,101,108,101,97,115,101,32,80,97,103
    .short 101,0

    .section .rdata,"dr",discard,W_xImgCapOverlay_0605eb69
    .globl W_xImgCapOverlay_0605eb69
    .p2align 1, 0x0
W_xImgCapOverlay_0605eb69:
    # 'xImgCapOverlay'
    .short 120,73,109,103,67,97,112,79,118,101,114,108,97,121,0

    .section .rdata,"dr",discard,W_Capture_bda5da02
    .globl W_Capture_bda5da02
    .p2align 1, 0x0
W_Capture_bda5da02:
    # 'Capture'
    .short 67,97,112,116,117,114,101,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_msctls_trackbar32_5860ba6e
    .globl W_msctls_trackbar32_5860ba6e
    .p2align 1, 0x0
W_msctls_trackbar32_5860ba6e:
    # 'msctls_trackbar32'
    .short 109,115,99,116,108,115,95,116,114,97,99,107,98,97,114,51
    .short 50,0

    .section .rdata,"dr",discard,W_user32_dll_76bd4e7d
    .globl W_user32_dll_76bd4e7d
    .p2align 1, 0x0
W_user32_dll_76bd4e7d:
    # 'user32.dll'
    .short 117,115,101,114,51,50,46,100,108,108,0

    .section .rdata,"dr",discard,A_GetDpiForWindow_43844dfd
    .globl A_GetDpiForWindow_43844dfd
    .p2align 1, 0x0
A_GetDpiForWindow_43844dfd:
    .asciz	"GetDpiForWindow"

    .section .rdata,"dr",discard,A_AdjustWindowRectExForDpi_9f48c454
    .globl A_AdjustWindowRectExForDpi_9f48c454
    .p2align 1, 0x0
A_AdjustWindowRectExForDpi_9f48c454:
    .asciz	"AdjustWindowRectExForDpi"

    .section .rdata,"dr",discard,W_STATIC_65e68c48
    .globl W_STATIC_65e68c48
    .p2align 1, 0x0
W_STATIC_65e68c48:
    # 'STATIC'
    .short 83,84,65,84,73,67,0

    .section .rdata,"dr",discard,W_BUTTON_474b80ab
    .globl W_BUTTON_474b80ab
    .p2align 1, 0x0
W_BUTTON_474b80ab:
    # 'BUTTON'
    .short 66,85,84,84,79,78,0

    .section .rdata,"dr",discard,W_i_b3dbe6b7
    .globl W_i_b3dbe6b7
    .p2align 2, 0x0
W_i_b3dbe6b7:
    # 'i'
    .short 105,0

    .section .rdata,"dr",discard,W_symbol_bb146fc4
    .globl W_symbol_bb146fc4
    .p2align 2, 0x0
W_symbol_bb146fc4:
    # '!'
    .short 33,0

    .section .rdata,"dr",discard,W_symbol_02c82b08
    .globl W_symbol_02c82b08
    .p2align 2, 0x0
W_symbol_02c82b08:
    # '?'
    .short 63,0

    .section .rdata,"dr",discard,W_Segoe_UI_41019747
    .globl W_Segoe_UI_41019747
    .p2align 1, 0x0
W_Segoe_UI_41019747:
    # 'Segoe UI'
    .short 83,101,103,111,101,32,85,73,0
    .section .rdata,"dr"
    .p2align 2, 0x0
.L__const.msgbox_proc.grc:
    .long 20                              # 0x14
    .long 22                              # 0x16
    .long 54                              # 0x36
    .long 56                              # 0x38

    .section .rdata,"dr",discard,W_COMBOBOX_64185edf
    .globl W_COMBOBOX_64185edf
    .p2align 1, 0x0
W_COMBOBOX_64185edf:
    # 'COMBOBOX'
    .short 67,79,77,66,79,66,79,88,0
    .section .rdata,"dr"
    .p2align 4, 0x0
crop_proc.ratios:
    .quad 0x0000000000000000              # double 0
    .quad 0x3ff0000000000000              # double 1
    .quad 0x3ff5555555555555              # double 1.3333333333333333
    .quad 0x3ff8000000000000              # double 1.5
    .quad 0x3ffc71c71c71c71c              # double 1.7777777777777777
    .quad 0x3ff4000000000000              # double 1.25
    .quad 0x3fe6a0902de00d1b              # double 0.70709999999999995
    .quad 0x3fe8ba2e8ba2e8ba              # double 0.77272727272727271
    .p2align 3, 0x0
draw_pick_color.cols:
    .long 2960895                         # 0x2d2dff
    .long 1428730                         # 0x15ccfa
    .long 16155195                        # 0xf6823b
    .long 6210850                         # 0x5ec522
    .long 16777215                        # 0xffffff
    .long 1118481                         # 0x111111

    .section .rdata,"dr",discard,W_Original_7be6db3c
    .globl W_Original_7be6db3c
    .p2align 1, 0x0
W_Original_7be6db3c:
    # 'Original'
    .short 79,114,105,103,105,110,97,108,0

    .section .rdata,"dr",discard,W_Live_Preview_5b0eda31
    .globl W_Live_Preview_5b0eda31
    .p2align 1, 0x0
W_Live_Preview_5b0eda31:
    # 'Live Preview'
    .short 76,105,118,101,32,80,114,101,118,105,101,119,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.adjust_proc.titles:
    .quad W_Original_7be6db3c
    .quad W_Live_Preview_5b0eda31

    .section .rdata,"dr",discard,W_jpg_7c256e7d
    .globl W_jpg_7c256e7d
    .p2align 1, 0x0
W_jpg_7c256e7d:
    # 'jpg'
    .short 106,112,103,0

    .section .rdata,"dr",discard,W_png_14eb3afd
    .globl W_png_14eb3afd
    .p2align 1, 0x0
W_png_14eb3afd:
    # 'png'
    .short 112,110,103,0

    .section .rdata,"dr",discard,W_bmp_470342d9
    .globl W_bmp_470342d9
    .p2align 1, 0x0
W_bmp_470342d9:
    # 'bmp'
    .short 98,109,112,0

    .section .rdata,"dr",discard,W_tif_8a9fee4c
    .globl W_tif_8a9fee4c
    .p2align 1, 0x0
W_tif_8a9fee4c:
    # 'tif'
    .short 116,105,102,0

    .section .rdata,"dr",discard,W_gif_931d1a56
    .globl W_gif_931d1a56
    .p2align 1, 0x0
W_gif_931d1a56:
    # 'gif'
    .short 103,105,102,0

    .section .rdata,"dr",discard,W_tga_9cc44cca
    .globl W_tga_9cc44cca
    .p2align 1, 0x0
W_tga_9cc44cca:
    # 'tga'
    .short 116,103,97,0

    .section .rdata,"dr",discard,W_image_8d9f9375
    .globl W_image_8d9f9375
    .p2align 1, 0x0
W_image_8d9f9375:
    # 'image'
    .short 105,109,97,103,101,0

    .section .rdata,"dr",discard,W_symbol_de03bdd5
    .globl W_symbol_de03bdd5
    .p2align 2, 0x0
W_symbol_de03bdd5:
    # '.'
    .short 46,0

    .section .rdata,"dr",discard,W_All_Supported_d475c414
    .globl W_All_Supported_d475c414
    .p2align 1, 0x0
W_All_Supported_d475c414:
    # 'All Supported\x00*.*'
    .short 65,108,108,32,83,117,112,112,111,114,116,101,100,0,42,46
    .short 42,0,0

    .section .rdata,"dr",discard,W_Save_As_0ca569f4
    .globl W_Save_As_0ca569f4
    .p2align 1, 0x0
W_Save_As_0ca569f4:
    # 'Save As'
    .short 83,97,118,101,32,65,115,0

    .section .rdata,"dr",discard,W_Could_not_save_this_file_Choose__1bf6d675
    .globl W_Could_not_save_this_file_Choose__1bf6d675
    .p2align 1, 0x0
W_Could_not_save_this_file_Choose__1bf6d675:
    # 'Could not save this file. Choose a new name and a supported format. Multi-page originals are protected.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,105,115,32,102,105,108,101,46,32,67,104,111,111,115,101
    .short 32,97,32,110,101,119,32,110,97,109,101,32,97,110,100,32
    .short 97,32,115,117,112,112,111,114,116,101,100,32,102,111,114,109
    .short 97,116,46,32,77,117,108,116,105,45,112,97,103,101,32,111
    .short 114,105,103,105,110,97,108,115,32,97,114,101,32,112,114,111
    .short 116,101,99,116,101,100,46,0

    .section .rdata,"dr",discard,W_jpg_9ba26105
    .globl W_jpg_9ba26105
    .p2align 1, 0x0
W_jpg_9ba26105:
    # '.jpg'
    .short 46,106,112,103,0

    .section .rdata,"dr",discard,W_png_b6f8b36b
    .globl W_png_b6f8b36b
    .p2align 1, 0x0
W_png_b6f8b36b:
    # '.png'
    .short 46,112,110,103,0

    .section .rdata,"dr",discard,W_bmp_b86a91ef
    .globl W_bmp_b86a91ef
    .p2align 1, 0x0
W_bmp_b86a91ef:
    # '.bmp'
    .short 46,98,109,112,0

    .section .rdata,"dr",discard,W_tif_0a181207
    .globl W_tif_0a181207
    .p2align 1, 0x0
W_tif_0a181207:
    # '.tif'
    .short 46,116,105,102,0

    .section .rdata,"dr",discard,W_gif_58375eac
    .globl W_gif_58375eac
    .p2align 1, 0x0
W_gif_58375eac:
    # '.gif'
    .short 46,103,105,102,0

    .section .rdata,"dr",discard,W_tga_5a65b486
    .globl W_tga_5a65b486
    .p2align 1, 0x0
W_tga_5a65b486:
    # '.tga'
    .short 46,116,103,97,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.saveas_recompute.exts:
    .quad W_jpg_9ba26105
    .quad W_png_b6f8b36b
    .quad W_bmp_b86a91ef
    .quad W_tif_0a181207
    .quad W_gif_58375eac
    .quad W_tga_5a65b486
    .quad W_pdf_149f6890

    .section .rdata,"dr",discard,W_Quality_d_Estimated_Output_Size__be60c6a1
    .globl W_Quality_d_Estimated_Output_Size__be60c6a1
    .p2align 1, 0x0
W_Quality_d_Estimated_Output_Size__be60c6a1:
    # 'Quality: %d%%   |   Estimated Output Size: %.1f KB (%zu bytes)'
    .short 81,117,97,108,105,116,121,58,32,37,100,37,37,32,32,32
    .short 124,32,32,32,69,115,116,105,109,97,116,101,100,32,79,117
    .short 116,112,117,116,32,83,105,122,101,58,32,37,46,49,102,32
    .short 75,66,32,40,37,122,117,32,98,121,116,101,115,41,0

    .section .rdata,"dr",discard,W_Size_estimate_unavailable_for_th_48343dc5
    .globl W_Size_estimate_unavailable_for_th_48343dc5
    .p2align 1, 0x0
W_Size_estimate_unavailable_for_th_48343dc5:
    # 'Size estimate unavailable for this format'
    .short 83,105,122,101,32,101,115,116,105,109,97,116,101,32,117,110
    .short 97,118,97,105,108,97,98,108,101,32,102,111,114,32,116,104
    .short 105,115,32,102,111,114,109,97,116,0

    .section .rdata,"dr",discard,W_xqp_62c8e032
    .globl W_xqp_62c8e032
    .p2align 1, 0x0
W_xqp_62c8e032:
    # 'xqp'
    .short 120,113,112,0

    .section .rdata,"dr",discard,W_wb_ee8926ad
    .globl W_wb_ee8926ad
    .p2align 2, 0x0
W_wb_ee8926ad:
    # 'wb'
    .short 119,98,0

    .section .rdata,"dr",discard,W_Cull_Image_45d927b0
    .globl W_Cull_Image_45d927b0
    .p2align 1, 0x0
W_Cull_Image_45d927b0:
    # 'Cull Image'
    .short 67,117,108,108,32,73,109,97,103,101,0

    .section .rdata,"dr",discard,W_Delete_this_image_e333031c
    .globl W_Delete_this_image_e333031c
    .p2align 1, 0x0
W_Delete_this_image_e333031c:
    # 'Delete this image?'
    .short 68,101,108,101,116,101,32,116,104,105,115,32,105,109,97,103
    .short 101,63,0

    .section .rdata,"dr",discard,W_Could_not_delete_this_image_1cb51a9c
    .globl W_Could_not_delete_this_image_1cb51a9c
    .p2align 1, 0x0
W_Could_not_delete_this_image_1cb51a9c:
    # 'Could not delete this image.'
    .short 67,111,117,108,100,32,110,111,116,32,100,101,108,101,116,101
    .short 32,116,104,105,115,32,105,109,97,103,101,46,0

    .section .rdata,"dr",discard,W_d_d_s_d_s_Space_Pause_Esc_Stop_fdf9ae30
    .globl W_d_d_s_d_s_Space_Pause_Esc_Stop_fdf9ae30
    .p2align 1, 0x0
W_d_d_s_d_s_Space_Pause_Esc_Stop_fdf9ae30:
    # '[%d/%d] %s  -  #%d %s  (Space: Pause, Esc: Stop)'
    .short 91,37,100,47,37,100,93,32,37,115,32,32,45,32,32,35
    .short 37,100,32,37,115,32,32,40,83,112,97,99,101,58,32,80
    .short 97,117,115,101,44,32,69,115,99,58,32,83,116,111,112,41
    .short 0

    .section .rdata,"dr",discard,W_Audio_MP3_WAV_WMA_mp3_wav_wma_Al_71cca13c
    .globl W_Audio_MP3_WAV_WMA_mp3_wav_wma_Al_71cca13c
    .p2align 1, 0x0
W_Audio_MP3_WAV_WMA_mp3_wav_wma_Al_71cca13c:
    # 'Audio (MP3, WAV, WMA)\x00*.mp3;*.wav;*.wma\x00All Files\x00*.*'
    .short 65,117,100,105,111,32,40,77,80,51,44,32,87,65,86,44
    .short 32,87,77,65,41,0,42,46,109,112,51,59,42,46,119,97
    .short 118,59,42,46,119,109,97,0,65,108,108,32,70,105,108,101
    .short 115,0,42,46,42,0,0

    .section .rdata,"dr",discard,W_open_s_alias_ximg_bgm_5b09dbd0
    .globl W_open_s_alias_ximg_bgm_5b09dbd0
    .p2align 1, 0x0
W_open_s_alias_ximg_bgm_5b09dbd0:
    # 'open "%s" alias ximg_bgm'
    .short 111,112,101,110,32,34,37,115,34,32,97,108,105,97,115,32
    .short 120,105,109,103,95,98,103,109,0

    .section .rdata,"dr",discard,W_play_ximg_bgm_repeat_228fe451
    .globl W_play_ximg_bgm_repeat_228fe451
    .p2align 1, 0x0
W_play_ximg_bgm_repeat_228fe451:
    # 'play ximg_bgm repeat'
    .short 112,108,97,121,32,120,105,109,103,95,98,103,109,32,114,101
    .short 112,101,97,116,0

    .section .rdata,"dr",discard,W_close_ximg_bgm_fc78b021
    .globl W_close_ximg_bgm_fc78b021
    .p2align 1, 0x0
W_close_ximg_bgm_fc78b021:
    # 'close ximg_bgm'
    .short 99,108,111,115,101,32,120,105,109,103,95,98,103,109,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.batch_proc.fmts:
    .quad W_jpg_7c256e7d
    .quad W_png_14eb3afd
    .quad W_bmp_470342d9
    .quad W_tif_8a9fee4c
    .quad W_gif_931d1a56
    .quad W_tga_9cc44cca
    .quad W_pdf_62fe32f0

    .section .rdata,"dr",discard,W_Batch_Convert_complete_Succeeded_25917c32
    .globl W_Batch_Convert_complete_Succeeded_25917c32
    .p2align 1, 0x0
W_Batch_Convert_complete_Succeeded_25917c32:
    # 'Batch Convert complete!\nSucceeded: %d\nSkipped existing files or failed: %d'
    .short 66,97,116,99,104,32,67,111,110,118,101,114,116,32,99,111
    .short 109,112,108,101,116,101,33,10,83,117,99,99,101,101,100,101
    .short 100,58,32,37,100,10,83,107,105,112,112,101,100,32,101,120
    .short 105,115,116,105,110,103,32,102,105,108,101,115,32,111,114,32
    .short 102,97,105,108,101,100,58,32,37,100,0

    .section .rdata,"dr",discard,W_Batch_Convert_56dc2742
    .globl W_Batch_Convert_56dc2742
    .p2align 1, 0x0
W_Batch_Convert_56dc2742:
    # 'Batch Convert'
    .short 66,97,116,99,104,32,67,111,110,118,101,114,116,0

    .section .rdata,"dr",discard,W_Batch_Rename_complete_Renamed_d__261e80a8
    .globl W_Batch_Rename_complete_Renamed_d__261e80a8
    .p2align 1, 0x0
W_Batch_Rename_complete_Renamed_d__261e80a8:
    # 'Batch Rename complete!\nRenamed: %d\nFailed: %d'
    .short 66,97,116,99,104,32,82,101,110,97,109,101,32,99,111,109
    .short 112,108,101,116,101,33,10,82,101,110,97,109,101,100,58,32
    .short 37,100,10,70,97,105,108,101,100,58,32,37,100,0

    .section .rdata,"dr",discard,W_Batch_Rename_f340491f
    .globl W_Batch_Rename_f340491f
    .p2align 1, 0x0
W_Batch_Rename_f340491f:
    # 'Batch Rename'
    .short 66,97,116,99,104,32,82,101,110,97,109,101,0

    .section .rdata,"dr",discard,W_EXIF_Comment_7cd006b8
    .globl W_EXIF_Comment_7cd006b8
    .p2align 1, 0x0
W_EXIF_Comment_7cd006b8:
    # 'EXIF & Comment'
    .short 69,88,73,70,32,38,32,67,111,109,109,101,110,116,0

    .section .rdata,"dr",discard,W_JPEG_comment_saved_losslessly_ze_ace6a5d5
    .globl W_JPEG_comment_saved_losslessly_ze_ace6a5d5
    .p2align 1, 0x0
W_JPEG_comment_saved_losslessly_ze_ace6a5d5:
    # 'JPEG comment saved losslessly (zero recompression).'
    .short 74,80,69,71,32,99,111,109,109,101,110,116,32,115,97,118
    .short 101,100,32,108,111,115,115,108,101,115,115,108,121,32,40,122
    .short 101,114,111,32,114,101,99,111,109,112,114,101,115,115,105,111
    .short 110,41,46,0

    .section .rdata,"dr",discard,W_Default_App_7b47940b
    .globl W_Default_App_7b47940b
    .p2align 1, 0x0
W_Default_App_7b47940b:
    # 'Default App'
    .short 68,101,102,97,117,108,116,32,65,112,112,0

    .section .rdata,"dr",discard,W_Could_not_register_Windows_file__16ebaa78
    .globl W_Could_not_register_Windows_file__16ebaa78
    .p2align 1, 0x0
W_Could_not_register_Windows_file__16ebaa78:
    # 'Could not register Windows file associations for xImageMachine.'
    .short 67,111,117,108,100,32,110,111,116,32,114,101,103,105,115,116
    .short 101,114,32,87,105,110,100,111,119,115,32,102,105,108,101,32
    .short 97,115,115,111,99,105,97,116,105,111,110,115,32,102,111,114
    .short 32,120,73,109,97,103,101,77,97,99,104,105,110,101,46,0

    .section .rdata,"dr",discard,W_xImageMachine_has_been_registere_240af00a
    .globl W_xImageMachine_has_been_registere_240af00a
    .p2align 1, 0x0
W_xImageMachine_has_been_registere_240af00a:
    # "xImageMachine has been registered for image file types!\n\nYou can now choose xImageMachine under Explorer 'Open with' or Windows Settings -> Apps -> Default apps."
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,104,97
    .short 115,32,98,101,101,110,32,114,101,103,105,115,116,101,114,101
    .short 100,32,102,111,114,32,105,109,97,103,101,32,102,105,108,101
    .short 32,116,121,112,101,115,33,10,10,89,111,117,32,99,97,110
    .short 32,110,111,119,32,99,104,111,111,115,101,32,120,73,109,97
    .short 103,101,77,97,99,104,105,110,101,32,117,110,100,101,114,32
    .short 69,120,112,108,111,114,101,114,32,39,79,112,101,110,32,119
    .short 105,116,104,39,32,111,114,32,87,105,110,100,111,119,115,32
    .short 83,101,116,116,105,110,103,115,32,45,62,32,65,112,112,115
    .short 32,45,62,32,68,101,102,97,117,108,116,32,97,112,112,115
    .short 46,0

    .section .rdata,"dr",discard,W_Every_Launch_9c4a723a
    .globl W_Every_Launch_9c4a723a
    .p2align 1, 0x0
W_Every_Launch_9c4a723a:
    # 'Every Launch'
    .short 69,118,101,114,121,32,76,97,117,110,99,104,0

    .section .rdata,"dr",discard,W_Every_Hour_e7aa4d20
    .globl W_Every_Hour_e7aa4d20
    .p2align 1, 0x0
W_Every_Hour_e7aa4d20:
    # 'Every Hour'
    .short 69,118,101,114,121,32,72,111,117,114,0

    .section .rdata,"dr",discard,W_Every_6_Hours_0ba1db03
    .globl W_Every_6_Hours_0ba1db03
    .p2align 1, 0x0
W_Every_6_Hours_0ba1db03:
    # 'Every 6 Hours'
    .short 69,118,101,114,121,32,54,32,72,111,117,114,115,0

    .section .rdata,"dr",discard,W_Every_12_Hours_c9673620
    .globl W_Every_12_Hours_c9673620
    .p2align 1, 0x0
W_Every_12_Hours_c9673620:
    # 'Every 12 Hours'
    .short 69,118,101,114,121,32,49,50,32,72,111,117,114,115,0

    .section .rdata,"dr",discard,W_Daily_Default_fe58b308
    .globl W_Daily_Default_fe58b308
    .p2align 1, 0x0
W_Daily_Default_fe58b308:
    # 'Daily (Default)'
    .short 68,97,105,108,121,32,40,68,101,102,97,117,108,116,41,0

    .section .rdata,"dr",discard,W_Weekly_4c01b2c8
    .globl W_Weekly_4c01b2c8
    .p2align 1, 0x0
W_Weekly_4c01b2c8:
    # 'Weekly'
    .short 87,101,101,107,108,121,0

    .section .rdata,"dr",discard,W_Monthly_85220d33
    .globl W_Monthly_85220d33
    .p2align 1, 0x0
W_Monthly_85220d33:
    # 'Monthly'
    .short 77,111,110,116,104,108,121,0

    .section .rdata,"dr",discard,W_A_new_version_of_xImageMachine_i_4fe4dfa6
    .globl W_A_new_version_of_xImageMachine_i_4fe4dfa6
    .p2align 1, 0x0
W_A_new_version_of_xImageMachine_i_4fe4dfa6:
    # 'A new version of xImageMachine is ready to download from GitHub Releases.'
    .short 65,32,110,101,119,32,118,101,114,115,105,111,110,32,111,102
    .short 32,120,73,109,97,103,101,77,97,99,104,105,110,101,32,105
    .short 115,32,114,101,97,100,121,32,116,111,32,100,111,119,110,108
    .short 111,97,100,32,102,114,111,109,32,71,105,116,72,117,98,32
    .short 82,101,108,101,97,115,101,115,46,0
    .globl _fltused
