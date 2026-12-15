# xImageMachine | Windows x64
# Histogram window and painting.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "ui_histogram.s"

# xui_hist_register(hInst)
    .def xui_hist_register; .scl 2; .type 32; .endef
    .text
    .globl xui_hist_register
    .p2align 2
xui_hist_register:
    .seh_proc xui_hist_register
    .byte 0x48,0x83,0xec,0x78                  # sub rsp, 120
    .seh_stackalloc 120
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x30             # movups xmmword ptr [rsp + 48], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x60             # movups xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x40             # movups xmmword ptr [rsp + 64], xmm0
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x03,0x00,0x00,0x00 # movabs rax, 12884901968
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x05 ; .long hist_wndproc-.-4 # lea rax, [rip + hist_wndproc]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_LoadCursorW-.-4 # call qword ptr [rip + __imp_LoadCursorW]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineHistogramClass_c3f7d40d-.-4 # lea rax, [rip + W_xImageMachineHistogramClass_c3f7d40d]
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx, [rsp + 32]
    .byte 0xff,0x15 ; .long __imp_RegisterClassExW-.-4 # call qword ptr [rip + __imp_RegisterClassExW]
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB0_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB0_2:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# hist_wndproc(hwnd, msg, wp, lp)
    .def hist_wndproc; .scl 3; .type 32; .endef
    .p2align 2
hist_wndproc:
    .seh_proc hist_wndproc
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
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x41,0x89,0xd6                       # mov r14d, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc0,0x01,0x00,0x00 # mov qword ptr [rsp + 448], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x41,0x8d,0x46,0xff                  # lea eax, [r14 - 1]
    .byte 0x83,0xf8,0x13                       # cmp eax, 19
    ja .LBB1_12
    .byte 0x48,0x8d,0x0d ; .long .LJTI1_0-.-4  # lea rcx, [rip + .LJTI1_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB1_2:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x20,0x10,0x00,0x00             # mov edx, 4128
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    jmp .LBB1_16
.LBB1_3:
    .byte 0x48,0x8d,0x94,0x24,0x78,0x01,0x00,0x00 # lea rdx, [rsp + 376]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x6c,0x24,0x68             # lea rbp, [rsp + 104]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x44,0x8b,0x74,0x24,0x70             # mov r14d, dword ptr [rsp + 112]
    .byte 0x44,0x8b,0x6c,0x24,0x74             # mov r13d, dword ptr [rsp + 116]
    .byte 0x44,0x2b,0x74,0x24,0x68             # sub r14d, dword ptr [rsp + 104]
    .byte 0x44,0x2b,0x6c,0x24,0x6c             # sub r13d, dword ptr [rsp + 108]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x41,0x83,0xfd,0x02                  # cmp r13d, 2
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x0f,0x4d,0xc5                  # cmovge r8d, r13d
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0x83,0xfe,0x02                  # cmp r14d, 2
    .byte 0x41,0x0f,0x4d,0xd6                  # cmovge edx, r14d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x4c,0x8b,0x3d ; .long __imp_SelectObject-.-4 # mov r15, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+64-.-4 # mov r8, qword ptr [rip + g_theme+64]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0xff,0x15 ; .long __imp_FrameRect-.-4 # call qword ptr [rip + __imp_FrameRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x48,0x8b,0x15 ; .long g_theme+120-.-4 # mov rdx, qword ptr [rip + g_theme+120]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0xc7,0x44,0x24,0x20,0x13,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 19
    .byte 0x4c,0x8d,0x0d ; .long W_Histogram_RGB_L_8d68fae9-.-4 # lea r9, [rip + W_Histogram_RGB_L_8d68fae9]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x48,0xb8,0x08,0x00,0x00,0x00,0x18,0x00,0x00,0x00 # movabs rax, 103079215112
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x41,0x8d,0x46,0xf8                  # lea eax, [r14 - 8]
    .byte 0x89,0x44,0x24,0x60                  # mov dword ptr [rsp + 96], eax
    .byte 0x41,0x8d,0x4d,0xea                  # lea ecx, [r13 - 22]
    .byte 0x89,0x4c,0x24,0x64                  # mov dword ptr [rsp + 100], ecx
    .byte 0x83,0xf8,0x11                       # cmp eax, 17
    .byte 0x0f,0x9d,0xc0                       # setge al
    .byte 0x83,0xf9,0x21                       # cmp ecx, 33
    .byte 0x0f,0x9d,0xc1                       # setge cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB1_7
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x48,0x8d,0x54,0x24,0x58             # lea rdx, [rsp + 88]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB1_7
    .byte 0x41,0x80,0xbc,0x24,0x18,0x10,0x00,0x00,0x01 # cmp byte ptr [r12 + 4120], 1
    jne .LBB1_7
    .byte 0x8b,0x6c,0x24,0x60                  # mov ebp, dword ptr [rsp + 96]
    .byte 0x44,0x8b,0x4c,0x24,0x58             # mov r9d, dword ptr [rsp + 88]
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x44,0x29,0xcd                       # sub ebp, r9d
    .byte 0x44,0x8b,0x7c,0x24,0x64             # mov r15d, dword ptr [rsp + 100]
    .byte 0x41,0x29,0xc7                       # sub r15d, eax
    .byte 0x45,0x8b,0x84,0x24,0x00,0x10,0x00,0x00 # mov r8d, dword ptr [r12 + 4096]
    .byte 0x49,0x8d,0x94,0x24,0x00,0x0c,0x00,0x00 # lea rdx, [r12 + 3072]
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x38,0xaa,0xaf,0xb9,0x00 # mov dword ptr [rsp + 56], 12169130
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long draw_curve-.-4          # call draw_curve
    .byte 0x44,0x8b,0x4c,0x24,0x58             # mov r9d, dword ptr [rsp + 88]
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x45,0x8b,0x84,0x24,0x00,0x10,0x00,0x00 # mov r8d, dword ptr [r12 + 4096]
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x38,0xef,0x44,0x44,0x00 # mov dword ptr [rsp + 56], 4474095
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xe8 ; .long draw_curve-.-4          # call draw_curve
    .byte 0x44,0x8b,0x4c,0x24,0x58             # mov r9d, dword ptr [rsp + 88]
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x45,0x8b,0x84,0x24,0x00,0x10,0x00,0x00 # mov r8d, dword ptr [r12 + 4096]
    .byte 0x49,0x8d,0x94,0x24,0x00,0x04,0x00,0x00 # lea rdx, [r12 + 1024]
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x38,0x22,0xc5,0x5e,0x00 # mov dword ptr [rsp + 56], 6210850
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long draw_curve-.-4          # call draw_curve
    .byte 0x44,0x8b,0x4c,0x24,0x58             # mov r9d, dword ptr [rsp + 88]
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x45,0x8b,0x84,0x24,0x00,0x10,0x00,0x00 # mov r8d, dword ptr [r12 + 4096]
    .byte 0x49,0x8d,0x94,0x24,0x00,0x08,0x00,0x00 # lea rdx, [r12 + 2048]
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x38,0x3b,0x82,0xf6,0x00 # mov dword ptr [rsp + 56], 16155195
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long draw_curve-.-4          # call draw_curve
.LBB1_7:
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB1_14
    .byte 0x41,0x80,0xbc,0x24,0x18,0x10,0x00,0x00,0x01 # cmp byte ptr [r12 + 4120], 1
    jne .LBB1_14
    .byte 0xf2,0x41,0x0f,0x10,0x84,0x24,0x10,0x10,0x00,0x00 # movsd xmm0, qword ptr [r12 + 4112]
    .byte 0x41,0x8b,0x84,0x24,0x04,0x10,0x00,0x00 # mov eax, dword ptr [r12 + 4100]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x28        # movsd qword ptr [rsp + 40], xmm0
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Unique_Colors_d_Mean_L_1f_3cd8f5e8-.-4 # lea r9, [rip + W_Unique_Colors_d_Mean_L_1f_3cd8f5e8]
    .byte 0x48,0x8d,0x4c,0x24,0x78             # lea rcx, [rsp + 120]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    jmp .LBB1_15
.LBB1_10:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB1_16
.LBB1_11:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB1_17
.LBB1_12:
    .byte 0x48,0x8b,0x84,0x24,0xc0,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 448]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB1_19
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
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
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB1_14:
    .byte 0x4c,0x8d,0x05 ; .long W_Unique_Colors_9bb83c7a-.-4 # lea r8, [rip + W_Unique_Colors_9bb83c7a]
    .byte 0x48,0x8d,0x4c,0x24,0x78             # lea rcx, [rsp + 120]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB1_15:
    .byte 0x4c,0x8d,0x64,0x24,0x78             # lea r12, [rsp + 120]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0x83,0xc0,0xee                  # add r8d, -18
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x44,0x89,0x6c,0x24,0x20             # mov dword ptr [rsp + 32], r13d
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf1                       # mov r9d, r14d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x54,0x24,0x48             # mov rdx, qword ptr [rsp + 72]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8d,0x94,0x24,0x78,0x01,0x00,0x00 # lea rdx, [rsp + 376]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
.LBB1_16:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB1_17:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 448]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB1_19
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
.LBB1_19:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 448]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI1_0:
    .long .LBB1_2-.LJTI1_0
    .long .LBB1_10-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_3-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_12-.LJTI1_0
    .long .LBB1_11-.LJTI1_0
    .text
    .seh_endproc

# xui_hist_create(parent, hInst, id)
    .def xui_hist_create; .scl 2; .type 32; .endef
    .globl xui_hist_create
    .p2align 2
xui_hist_create:
    .seh_proc xui_hist_create
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x49,0x63,0xc0                       # movsxd rax, r8d
    .byte 0x48,0x89,0x54,0x24,0x50             # mov qword ptr [rsp + 80], rdx
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x8c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 140
    .byte 0xc7,0x44,0x24,0x30,0xc8,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 200
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineHistogramClass_c3f7d40d-.-4 # lea rdx, [rip + W_xImageMachineHistogramClass_c3f7d40d]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_hist_set_data(hwnd, hist)
    .def xui_hist_set_data; .scl 2; .type 32; .endef
    .globl xui_hist_set_data
    .p2align 2
xui_hist_set_data:
    .seh_proc xui_hist_set_data
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_5
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB3_2
    .byte 0x41,0xb8,0x18,0x10,0x00,0x00        # mov r8d, 4120
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB3_4
.LBB3_5:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_2:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB3_4:
    .byte 0x88,0x87,0x18,0x10,0x00,0x00        # mov byte ptr [rdi + 4120], al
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

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

# draw_curve(dc, bins, max_cnt, x0, y0, w, h, col)
    .def draw_curve; .scl 3; .type 32; .endef
    .text
    .p2align 2
draw_curve:
    .seh_proc draw_curve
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
    .byte 0x0f,0x29,0x7c,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm7
    .seh_savexmm xmm7, 64
    .byte 0x0f,0x29,0x74,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm6
    .seh_savexmm xmm6, 48
    .seh_endprologue
    .byte 0x44,0x89,0xce                       # mov esi, r9d
    .byte 0x44,0x89,0xc5                       # mov ebp, r8d
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x44,0x8b,0xb4,0x24,0xd0,0x00,0x00,0x00 # mov r14d, dword ptr [rsp + 208]
    .byte 0x44,0x8b,0xa4,0x24,0xc8,0x00,0x00,0x00 # mov r12d, dword ptr [rsp + 200]
    .byte 0x44,0x8b,0x84,0x24,0xd8,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 216]
    .byte 0x41,0xbf,0x01,0x00,0x00,0x00        # mov r15d, 1
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x41,0xff,0xcc                       # dec r12d
    .byte 0x44,0x8b,0xac,0x24,0xc0,0x00,0x00,0x00 # mov r13d, dword ptr [rsp + 192]
    .byte 0x45,0x01,0xf5                       # add r13d, r14d
    .byte 0x83,0xfd,0x02                       # cmp ebp, 2
    .byte 0x44,0x0f,0x4d,0xfd                  # cmovge r15d, ebp
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0xf2,0x41,0x0f,0x2a,0xf7             # cvtsi2sd xmm6, r15d
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x41,0x83,0xc6,0xfe                  # add r14d, -2
    .byte 0x0f,0x57,0xff                       # xorps xmm7, xmm7
    .byte 0xf2,0x41,0x0f,0x2a,0xfe             # cvtsi2sd xmm7, r14d
    .byte 0xf2,0x0f,0x2a,0x03                  # cvtsi2sd xmm0, dword ptr [rbx]
    .byte 0xf2,0x0f,0x5e,0xc6                  # divsd xmm0, xmm6
    .byte 0xf2,0x0f,0x59,0xc7                  # mulsd xmm0, xmm7
    .byte 0xf2,0x44,0x0f,0x2c,0xc0             # cvttsd2si r8d, xmm0
    .byte 0x41,0xf7,0xd0                       # not r8d
    .byte 0x45,0x01,0xe8                       # add r8d, r13d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0xbd,0x01,0x00,0x00,0x00             # mov ebp, 1
    .byte 0x4c,0x8b,0x3d ; .long __imp_LineTo-.-4 # mov r15, qword ptr [rip + __imp_LineTo]
    .byte 0x45,0x89,0xe6                       # mov r14d, r12d
.LBB5_1:  # inner loop
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0x04,0xab             # cvtsi2sd xmm0, dword ptr [rbx + 4*rbp]
    .byte 0xf2,0x0f,0x5e,0xc6                  # divsd xmm0, xmm6
    .byte 0xf2,0x0f,0x59,0xc7                  # mulsd xmm0, xmm7
    .byte 0xf2,0x44,0x0f,0x2c,0xc0             # cvttsd2si r8d, xmm0
    .byte 0x41,0xf7,0xd0                       # not r8d
    .byte 0x45,0x01,0xe8                       # add r8d, r13d
    .byte 0x4d,0x63,0xf6                       # movsxd r14, r14d
    .byte 0x49,0x69,0xd6,0x81,0x80,0x80,0x80   # imul rdx, r14, -2139062143
    .byte 0x48,0xc1,0xea,0x20                  # shr rdx, 32
    .byte 0x44,0x01,0xf2                       # add edx, r14d
    .byte 0x89,0xd0                            # mov eax, edx
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0xc1,0xfa,0x07                       # sar edx, 7
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0x01,0xf2                            # add edx, esi
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    # kill: def $edx killed $edx killed $rdx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x45,0x01,0xe6                       # add r14d, r12d
    .byte 0x48,0x81,0xfd,0x00,0x01,0x00,0x00   # cmp rbp, 256
    jne .LBB5_1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8b,0x54,0x24,0x20             # mov rdx, qword ptr [rsp + 32]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x0f,0x28,0x74,0x24,0x30             # movaps xmm6, xmmword ptr [rsp + 48]
    .byte 0x0f,0x28,0x7c,0x24,0x40             # movaps xmm7, xmmword ptr [rsp + 64]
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
    .byte 0x48,0xff,0x25 ; .long __imp_DeleteObject-.-4 # rex64 jmp qword ptr [rip + __imp_DeleteObject]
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
    jne .LBB6_2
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
.LBB6_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

    .section .rdata,"dr",discard,W_xImageMachineHistogramClass_c3f7d40d
    .globl W_xImageMachineHistogramClass_c3f7d40d
    .p2align 1, 0x0
W_xImageMachineHistogramClass_c3f7d40d:
    # 'xImageMachineHistogramClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,72,105,115
    .short 116,111,103,114,97,109,67,108,97,115,115,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_Histogram_RGB_L_8d68fae9
    .globl W_Histogram_RGB_L_8d68fae9
    .p2align 1, 0x0
W_Histogram_RGB_L_8d68fae9:
    # 'Histogram (RGB + L)'
    .short 72,105,115,116,111,103,114,97,109,32,40,82,71,66,32,43
    .short 32,76,41,0

    .section .rdata,"dr",discard,W_Unique_Colors_d_Mean_L_1f_3cd8f5e8
    .globl W_Unique_Colors_d_Mean_L_1f_3cd8f5e8
    .p2align 1, 0x0
W_Unique_Colors_d_Mean_L_1f_3cd8f5e8:
    # 'Unique Colors: %d  |  Mean L: %.1f'
    .short 85,110,105,113,117,101,32,67,111,108,111,114,115,58,32,37
    .short 100,32,32,124,32,32,77,101,97,110,32,76,58,32,37,46
    .short 49,102,0

    .section .rdata,"dr",discard,W_Unique_Colors_9bb83c7a
    .globl W_Unique_Colors_9bb83c7a
    .p2align 1, 0x0
W_Unique_Colors_9bb83c7a:
    # 'Unique Colors: -'
    .short 85,110,105,113,117,101,32,67,111,108,111,114,115,58,32,45
    .short 0
    .globl _fltused
