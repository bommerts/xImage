# xImageMachine | Windows x64
# Image display, zoom, magnifier, mouse and touch interaction.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "ui_canvas.s"

# xui_canvas_register(hInst)
    .def xui_canvas_register; .scl 2; .type 32; .endef
    .text
    .globl xui_canvas_register
    .p2align 2
xui_canvas_register:
    .seh_proc xui_canvas_register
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
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x0b,0x00,0x00,0x00 # movabs rax, 47244640336
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x05 ; .long canvas_wndproc-.-4 # lea rax, [rip + canvas_wndproc]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_LoadCursorW-.-4 # call qword ptr [rip + __imp_LoadCursorW]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineCanvasClass_d11c1c23-.-4 # lea rax, [rip + W_xImageMachineCanvasClass_d11c1c23]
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

# canvas_wndproc(hwnd, msg, wp, lp)
    .def canvas_wndproc; .scl 3; .type 32; .endef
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
    .globl __real@3fa999999999999a

    .section .rdata,"dr",discard,__real@3fa999999999999a
    .p2align 3, 0x0
__real@3fa999999999999a:
    .quad 0x3fa999999999999a              # double 0.050000000000000003
    .globl __real@4030000000000000

    .section .rdata,"dr",discard,__real@4030000000000000
    .p2align 3, 0x0
__real@4030000000000000:
    .quad 0x4030000000000000              # double 16
    .globl __xmm@3fe00000000000003fe0000000000000

    .section .rdata,"dr",discard,__xmm@3fe00000000000003fe0000000000000
    .p2align 4, 0x0
__xmm@3fe00000000000003fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3fe0000000000000              # double 0.5
    .globl __xmm@3ff00000000000003fe0000000000000

    .section .rdata,"dr",discard,__xmm@3ff00000000000003fe0000000000000
    .p2align 4, 0x0
__xmm@3ff00000000000003fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3ff0000000000000              # double 1
    .globl __real@3fe0000000000000

    .section .rdata,"dr",discard,__real@3fe0000000000000
    .p2align 3, 0x0
__real@3fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .globl __xmm@3ff2e147ae147ae13feb1e5f75270d05

    .section .rdata,"dr",discard,__xmm@3ff2e147ae147ae13feb1e5f75270d05
    .p2align 4, 0x0
__xmm@3ff2e147ae147ae13feb1e5f75270d05:
    .quad 0x3feb1e5f75270d05              # double 0.84745762711864414
    .quad 0x3ff2e147ae147ae1              # double 1.1799999999999999
    .globl __xmm@00000004000000040000000400000004

    .section .rdata,"dr",discard,__xmm@00000004000000040000000400000004
    .p2align 4, 0x0
__xmm@00000004000000040000000400000004:
    .long 4                               # 0x4
    .long 4                               # 0x4
    .long 4                               # 0x4
    .long 4                               # 0x4
    .globl __xmm@43300000000000004330000000000000

    .section .rdata,"dr",discard,__xmm@43300000000000004330000000000000
    .p2align 4, 0x0
__xmm@43300000000000004330000000000000:
    .quad 0x4330000000000000              # double 4503599627370496
    .quad 0x4330000000000000              # double 4503599627370496
    .globl __real@3f847ae147ae147b

    .section .rdata,"dr",discard,__real@3f847ae147ae147b
    .p2align 3, 0x0
__real@3f847ae147ae147b:
    .quad 0x3f847ae147ae147b              # double 0.01
    .globl __xmm@00000000000000000000008000000080

    .section .rdata,"dr",discard,__xmm@00000000000000000000008000000080
    .p2align 4, 0x0
__xmm@00000000000000000000008000000080:
    .long 128                             # 0x80
    .long 128                             # 0x80
    .zero 4
    .zero 4
    .globl __xmm@00000000000000000000000100000001

    .section .rdata,"dr",discard,__xmm@00000000000000000000000100000001
    .p2align 4, 0x0
__xmm@00000000000000000000000100000001:
    .long 1                               # 0x1
    .long 1                               # 0x1
    .zero 4
    .zero 4
    .globl __real@3ff8000000000000

    .section .rdata,"dr",discard,__real@3ff8000000000000
    .p2align 3, 0x0
__real@3ff8000000000000:
    .quad 0x3ff8000000000000              # double 1.5
    .text
    .p2align 2
canvas_wndproc:
    .seh_proc canvas_wndproc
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
    .byte 0x48,0x81,0xec,0xb8,0x01,0x00,0x00   # sub rsp, 440
    .seh_stackalloc 440
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xa0,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 416], xmm9
    .seh_savexmm xmm9, 416
    .byte 0x66,0x44,0x0f,0x7f,0x84,0x24,0x90,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 400], xmm8
    .seh_savexmm xmm8, 400
    .byte 0x66,0x0f,0x29,0xbc,0x24,0x80,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 384], xmm7
    .seh_savexmm xmm7, 384
    .byte 0x66,0x0f,0x7f,0xb4,0x24,0x70,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 368], xmm6
    .seh_savexmm xmm6, 368
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x41,0x89,0xd7                       # mov r15d, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x68,0x01,0x00,0x00 # mov qword ptr [rsp + 360], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x41,0x81,0xff,0x12,0x01,0x00,0x00   # cmp r15d, 274
    jg .LBB1_5
    .byte 0x41,0x8d,0x47,0xff                  # lea eax, [r15 - 1]
    .byte 0x83,0xf8,0x13                       # cmp eax, 19
    ja .LBB1_14
    .byte 0x48,0x8d,0x0d ; .long .LJTI1_0-.-4  # lea rcx, [rip + .LJTI1_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB1_3:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0xb0,0x00,0x00,0x00             # mov edx, 176
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0xb9,0x00,0x00,0x00,0x00,0x00,0x00,0xf0,0x3f # movabs rcx, 4607182418800017408
    .byte 0x48,0x89,0x48,0x40                  # mov qword ptr [rax + 64], rcx
    .byte 0xc6,0x40,0x58,0x01                  # mov byte ptr [rax + 88], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    jmp .LBB1_4
.LBB1_5:
    .byte 0x41,0x8d,0x87,0x00,0xfe,0xff,0xff   # lea eax, [r15 - 512]
    .byte 0x83,0xf8,0x0a                       # cmp eax, 10
    ja .LBB1_19
    .byte 0x48,0x8d,0x0d ; .long .LJTI1_1-.-4  # lea rcx, [rip + .LJTI1_1]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB1_7:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x0f,0xbf,0xc3                       # movsx eax, bx
    .byte 0x89,0x47,0x68                       # mov dword ptr [rdi + 104], eax
    .byte 0xc1,0xfb,0x10                       # sar ebx, 16
    .byte 0x89,0x5f,0x6c                       # mov dword ptr [rdi + 108], ebx
    .byte 0x80,0xbf,0x90,0x00,0x00,0x00,0x01   # cmp byte ptr [rdi + 144], 1
    je .LBB1_123
    .byte 0x80,0x7f,0x5a,0x01                  # cmp byte ptr [rdi + 90], 1
    jne .LBB1_110
    .byte 0x2b,0x47,0x60                       # sub eax, dword ptr [rdi + 96]
    .byte 0x2b,0x5f,0x64                       # sub ebx, dword ptr [rdi + 100]
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xf7,0xda                            # neg edx
    .byte 0x0f,0x48,0xd0                       # cmovs edx, eax
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x0f,0x48,0xcb                       # cmovs ecx, ebx
    .byte 0x83,0xfa,0x04                       # cmp edx, 4
    jg .LBB1_12
    .byte 0x83,0xf9,0x05                       # cmp ecx, 5
    jl .LBB1_13
.LBB1_12:
    .byte 0xc6,0x47,0x5d,0x01                  # mov byte ptr [rdi + 93], 1
.LBB1_13:
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x0f,0x58,0x47,0x70             # addsd xmm0, qword ptr [rdi + 112]
    .byte 0xf2,0x0f,0x2a,0xcb                  # cvtsi2sd xmm1, ebx
    .byte 0xf2,0x0f,0x11,0x47,0x48             # movsd qword ptr [rdi + 72], xmm0
    .byte 0xf2,0x0f,0x58,0x4f,0x78             # addsd xmm1, qword ptr [rdi + 120]
    .byte 0xf2,0x0f,0x11,0x4f,0x50             # movsd qword ptr [rdi + 80], xmm1
    jmp .LBB1_117
.LBB1_14:
    .byte 0x41,0x83,0xff,0x7b                  # cmp r15d, 123
    je .LBB1_89
    .byte 0x41,0x81,0xff,0x00,0x01,0x00,0x00   # cmp r15d, 256
    jne .LBB1_130
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_130
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 360]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB1_157
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x0f,0x28,0xb4,0x24,0x70,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 368]
    .byte 0x0f,0x28,0xbc,0x24,0x80,0x01,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 384]
    .byte 0x44,0x0f,0x28,0x84,0x24,0x90,0x01,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 400]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xa0,0x01,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 416]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x01,0x00,0x00   # add rsp, 440
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB1_19:
    .byte 0x41,0x81,0xff,0x13,0x01,0x00,0x00   # cmp r15d, 275
    je .LBB1_96
    .byte 0x41,0x81,0xff,0x19,0x01,0x00,0x00   # cmp r15d, 281
    jne .LBB1_130
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0x20,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 288], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 320], xmm0
    .byte 0x66,0x0f,0x29,0x84,0x24,0x30,0x01,0x00,0x00 # movapd xmmword ptr [rsp + 304], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x50,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 336], 0
    .byte 0xc7,0x84,0x24,0x20,0x01,0x00,0x00,0x38,0x00,0x00,0x00 # mov dword ptr [rsp + 288], 56
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_130
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetGestureInfo-.-4 # call qword ptr [rip + __imp_GetGestureInfo]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_130
    .byte 0x8b,0x84,0x24,0x28,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 296]
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    je .LBB1_124
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    jne .LBB1_129
    .byte 0xf6,0x84,0x24,0x24,0x01,0x00,0x00,0x01 # test byte ptr [rsp + 292], 1
    jne .LBB1_136
    .byte 0x48,0x8b,0x8f,0xa0,0x00,0x00,0x00   # mov rcx, qword ptr [rdi + 160]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x48,0x8b,0x84,0x24,0x48,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 328]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB1_138
    .byte 0x66,0x48,0x0f,0x6e,0xc0             # movq xmm0, rax
    .byte 0xf3,0x0f,0x7e,0x0d ; .long __xmm@00000000000000004530000043300000-.-4 # movq xmm1, qword ptr [rip + __xmm@00000000000000004530000043300000]
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x28,0x15 ; .long __xmm@45300000000000004330000000000000-.-4 # movapd xmm2, xmmword ptr [rip + __xmm@45300000000000004330000000000000]
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd8                  # movapd xmm3, xmm0
    .byte 0x66,0x0f,0x15,0xd8                  # unpckhpd xmm3, xmm0
    .byte 0xf2,0x0f,0x58,0xd8                  # addsd xmm3, xmm0
    .byte 0x66,0x48,0x0f,0x6e,0xc1             # movq xmm0, rcx
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x0f,0x15,0xc8                  # unpckhpd xmm1, xmm0
    .byte 0xf2,0x0f,0x58,0xc8                  # addsd xmm1, xmm0
    .byte 0xf2,0x0f,0x5e,0xd9                  # divsd xmm3, xmm1
    .byte 0xf2,0x0f,0x59,0x5f,0x40             # mulsd xmm3, qword ptr [rdi + 64]
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@3fa999999999999a-.-4 # movsd xmm0, qword ptr [rip + 0.05]
    .byte 0xf2,0x0f,0x5f,0xc3                  # maxsd xmm0, xmm3
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@4030000000000000-.-4 # movsd xmm1, qword ptr [rip + 16]
    .byte 0xf2,0x0f,0x5d,0xc8                  # minsd xmm1, xmm0
    .byte 0xf2,0x0f,0x11,0x4f,0x40             # movsd qword ptr [rdi + 64], xmm1
    .byte 0xc6,0x47,0x58,0x00                  # mov byte ptr [rdi + 88], 0
    .byte 0x48,0x89,0x87,0xa0,0x00,0x00,0x00   # mov qword ptr [rdi + 160], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB1_138
.LBB1_28:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x48,0x8d,0x94,0x24,0xd0,0x00,0x00,0x00 # lea rdx, [rsp + 208]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0xf3,0x0f,0x7e,0xbc,0x24,0xd8,0x00,0x00,0x00 # movq xmm7, qword ptr [rsp + 216]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xd0,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 208]
    .byte 0x66,0x0f,0xfa,0xf8                  # psubd xmm7, xmm0
    .byte 0x66,0x0f,0x70,0xc7,0x50             # pshufd xmm0, xmm7, 80
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x66,0x0f,0x66,0xc1                  # pcmpgtd xmm0, xmm1
    .byte 0x66,0x0f,0x50,0xc0                  # movmskpd eax, xmm0
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    jne .LBB1_156
    .byte 0x4c,0x8b,0x7f,0x20                  # mov r15, qword ptr [rdi + 32]
    .byte 0x66,0x41,0x0f,0x7e,0xfc             # movd r12d, xmm7
    .byte 0x66,0x0f,0x70,0xf7,0x55             # pshufd xmm6, xmm7, 85
    .byte 0x4d,0x85,0xff                       # test r15, r15
    je .LBB1_36
    .byte 0x48,0x83,0x7f,0x28,0x00             # cmp qword ptr [rdi + 40], 0
    je .LBB1_34
    .byte 0x44,0x39,0x67,0x38                  # cmp dword ptr [rdi + 56], r12d
    jl .LBB1_34
    .byte 0x66,0x0f,0x7e,0xf0                  # movd eax, xmm6
    .byte 0x39,0x47,0x3c                       # cmp dword ptr [rdi + 60], eax
    jge .LBB1_41
.LBB1_34:
    .byte 0x48,0x8b,0x57,0x30                  # mov rdx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB1_36
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
.LBB1_36:
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_38
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x47,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 40], 0
.LBB1_38:
    .byte 0x48,0x83,0x7f,0x20,0x00             # cmp qword ptr [rdi + 32], 0
    jne .LBB1_40
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0x47,0x20                  # mov qword ptr [rdi + 32], rax
.LBB1_40:
    .byte 0x66,0x44,0x0f,0x6f,0x05 ; .long __xmm@00000000000000000000008000000080-.-4 # movdqa xmm8, xmmword ptr [rip + __xmm@00000000000000000000008000000080]
    .byte 0x66,0x44,0x0f,0xfe,0xc7             # paddd xmm8, xmm7
    .byte 0x66,0x44,0x0f,0x7e,0xc2             # movd edx, xmm8
    .byte 0x66,0x41,0x0f,0x70,0xc0,0x55        # pshufd xmm0, xmm8, 85
    .byte 0x66,0x41,0x0f,0x7e,0xc0             # movd r8d, xmm0
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x48,0x89,0x47,0x28                  # mov qword ptr [rdi + 40], rax
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x47,0x30                  # mov qword ptr [rdi + 48], rax
    .byte 0x66,0x44,0x0f,0xd6,0x47,0x38        # movq qword ptr [rdi + 56], xmm8
    .byte 0x4c,0x8b,0x7f,0x20                  # mov r15, qword ptr [rdi + 32]
.LBB1_41:
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x94,0x24,0xd0,0x00,0x00,0x00 # lea rdx, [rsp + 208]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_109
    .byte 0x48,0x83,0x78,0x10,0x00             # cmp qword ptr [rax + 16], 0
    je .LBB1_109
    .byte 0x80,0x7f,0x58,0x01                  # cmp byte ptr [rdi + 88], 1
    jne .LBB1_46
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x00,0x00,0x00 # lea rdx, [rsp + 224]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xe8,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 232]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0xe0,0x00,0x00,0x00 # movq xmm1, qword ptr [rsp + 224]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xc8,0x50             # pshufd xmm1, xmm0, 80
    .byte 0x66,0x0f,0x66,0x0d ; .long __xmm@00000004000000040000000400000004-.-4 # pcmpgtd xmm1, xmmword ptr [rip + __xmm@00000004000000040000000400000004]
    .byte 0x66,0x0f,0x50,0xc1                  # movmskpd eax, xmm1
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    jne .LBB1_46
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0xf3,0x0f,0xe6,0x10                  # cvtdq2pd xmm2, qword ptr [rax]
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3f847ae147ae147b-.-4 # movsd xmm2, qword ptr [rip + 0.01]
    .byte 0xf2,0x0f,0x5f,0xd0                  # maxsd xmm2, xmm0
    .byte 0xf2,0x0f,0x11,0x57,0x40             # movsd qword ptr [rdi + 64], xmm2
    .byte 0xf3,0x0f,0x7f,0x4f,0x48             # movdqu xmmword ptr [rdi + 72], xmm1
    .byte 0xc6,0x47,0x58,0x01                  # mov byte ptr [rdi + 88], 1
.LBB1_46:
    .byte 0xf3,0x0f,0xe6,0x00                  # cvtdq2pd xmm0, qword ptr [rax]
    .byte 0xf2,0x0f,0x10,0x4f,0x40             # movsd xmm1, qword ptr [rdi + 64]
    .byte 0x66,0x0f,0x14,0xc9                  # unpcklpd xmm1, xmm1
    .byte 0x66,0x0f,0x59,0xc8                  # mulpd xmm1, xmm0
    .byte 0x66,0x0f,0xe6,0xc9                  # cvttpd2dq xmm1, xmm1
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@00000000000000000000000100000001-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@00000000000000000000000100000001]
    .byte 0x66,0x0f,0x28,0xc1                  # movapd xmm0, xmm1
    .byte 0x66,0x0f,0x66,0xc2                  # pcmpgtd xmm0, xmm2
    .byte 0x66,0x0f,0x54,0xc8                  # andpd xmm1, xmm0
    .byte 0x66,0x0f,0xdf,0xc2                  # pandn xmm0, xmm2
    .byte 0x66,0x0f,0xeb,0xc1                  # por xmm0, xmm1
    .byte 0x66,0x0f,0xfa,0xf8                  # psubd xmm7, xmm0
    .byte 0xf3,0x0f,0xe6,0xcf                  # cvtdq2pd xmm1, xmm7
    .byte 0x66,0x0f,0x59,0x0d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # mulpd xmm1, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x10,0x57,0x48             # movupd xmm2, xmmword ptr [rdi + 72]
    .byte 0x66,0x0f,0x58,0xca                  # addpd xmm1, xmm2
    .byte 0xf2,0x44,0x0f,0x2c,0xc1             # cvttsd2si r8d, xmm1
    .byte 0x66,0x0f,0x15,0xc9                  # unpckhpd xmm1, xmm1
    .byte 0xf2,0x44,0x0f,0x2c,0xc9             # cvttsd2si r9d, xmm1
    .byte 0x48,0x8b,0x57,0x08                  # mov rdx, qword ptr [rdi + 8]
    .byte 0x66,0x0f,0x70,0xc8,0x55             # pshufd xmm1, xmm0, 85
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB1_49
    .byte 0x66,0x0f,0x7e,0xc1                  # movd ecx, xmm0
    .byte 0x3b,0x0a                            # cmp ecx, dword ptr [rdx]
    jg .LBB1_49
    .byte 0x66,0x0f,0x7e,0xc9                  # movd ecx, xmm1
    .byte 0x3b,0x4a,0x04                       # cmp ecx, dword ptr [rdx + 4]
    jle .LBB1_50
.LBB1_49:
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
.LBB1_50:
    .byte 0x0f,0xb6,0x05 ; .long g_settings+822-.-4 # movzx eax, byte ptr [rip + g_settings+822 (smooth_scaling)]
    .byte 0x88,0x44,0x24,0x30                  # mov byte ptr [rsp + 48], al
    .byte 0x66,0x0f,0x7e,0x4c,0x24,0x28        # movd dword ptr [rsp + 40], xmm1
    .byte 0x66,0x0f,0x7e,0x44,0x24,0x20        # movd dword ptr [rsp + 32], xmm0
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x80,0x7f,0x5b,0x01                  # cmp byte ptr [rdi + 91], 1
    jne .LBB1_153
    .byte 0x80,0x3d ; .long g_settings+825-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+825 (magnifier_enabled)], 0
    je .LBB1_153
    .byte 0x8b,0x05 ; .long g_settings+828-.-4 # mov eax, dword ptr [rip + g_settings+828 (magnifier_size)]
    .byte 0x3d,0x8d,0x00,0x00,0x00             # cmp eax, 141
    .byte 0xb9,0x8c,0x00,0x00,0x00             # mov ecx, 140
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x81,0xf9,0x8a,0x02,0x00,0x00        # cmp ecx, 650
    .byte 0x41,0xbe,0x8a,0x02,0x00,0x00        # mov r14d, 650
    .byte 0x44,0x0f,0x4c,0xf1                  # cmovl r14d, ecx
    .byte 0xf2,0x0f,0x10,0x3d ; .long __real@3ff8000000000000-.-4 # movsd xmm7, qword ptr [rip + 1.5]
    .byte 0xf2,0x0f,0x5f,0x3d ; .long g_settings+832-.-4 # maxsd xmm7, qword ptr [rip + g_settings+832 (magnifier_zoom)]
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0xd1,0xea                            # shr edx
    .byte 0x8b,0x4f,0x68                       # mov ecx, dword ptr [rdi + 104]
    .byte 0x8b,0x47,0x6c                       # mov eax, dword ptr [rdi + 108]
    .byte 0x29,0xd1                            # sub ecx, edx
    .byte 0x48,0x89,0x94,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rdx
    .byte 0x29,0xd0                            # sub eax, edx
    .byte 0x83,0xf9,0x05                       # cmp ecx, 5
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0x0f,0x4c,0xca                       # cmovl ecx, edx
    .byte 0x83,0xf8,0x05                       # cmp eax, 5
    .byte 0x0f,0x4c,0xc2                       # cmovl eax, edx
    .byte 0x42,0x8d,0x14,0x31                  # lea edx, [rcx + r14]
    .byte 0x45,0x8d,0x44,0x24,0xfc             # lea r8d, [r12 - 4]
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x44,0x29,0xf3                       # sub ebx, r14d
    .byte 0x44,0x39,0xc2                       # cmp edx, r8d
    .byte 0x0f,0x4e,0xd9                       # cmovle ebx, ecx
    .byte 0x42,0x8d,0x0c,0x30                  # lea ecx, [rax + r14]
    .byte 0x66,0x0f,0x7e,0xf2                  # movd edx, xmm6
    .byte 0x83,0xc2,0xfc                       # add edx, -4
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x45,0x29,0xf0                       # sub r8d, r14d
    .byte 0x39,0xd1                            # cmp ecx, edx
    .byte 0x44,0x0f,0x4e,0xc0                  # cmovle r8d, eax
    .byte 0x4c,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], r8
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    .byte 0x48,0x89,0xac,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rbp
    .byte 0x4c,0x89,0xa4,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], r12
    je .LBB1_145
    .byte 0xf3,0x44,0x0f,0xe6,0x47,0x68        # cvtdq2pd xmm8, qword ptr [rdi + 104]
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x00,0x00,0x00 # lea rdx, [rsp + 224]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xe8,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 232]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0xe0,0x00,0x00,0x00 # movq xmm1, qword ptr [rsp + 224]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0xf3,0x0f,0xe6,0xc0                  # cvtdq2pd xmm0, xmm0
    .byte 0x66,0x0f,0x10,0x4f,0x48             # movupd xmm1, xmmword ptr [rdi + 72]
    .byte 0x66,0x0f,0x28,0x15 ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # movapd xmm2, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x59,0xc2                  # mulpd xmm0, xmm2
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x44,0x0f,0x5c,0xc0             # subpd xmm8, xmm0
    .byte 0xf2,0x0f,0x10,0x47,0x40             # movsd xmm0, qword ptr [rdi + 64]
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0, xmm0
    .byte 0x66,0x44,0x0f,0x5e,0xc0             # divpd xmm8, xmm0
    .byte 0x48,0x8b,0x00                       # mov rax, qword ptr [rax]
    .byte 0x66,0x48,0x0f,0x6e,0xc0             # movq xmm0, rax
    .byte 0xf3,0x0f,0xe6,0xc8                  # cvtdq2pd xmm1, xmm0
    .byte 0x66,0x0f,0x59,0xca                  # mulpd xmm1, xmm2
    .byte 0x66,0x41,0x0f,0x58,0xc8             # addpd xmm1, xmm8
    .byte 0x66,0x0f,0xe6,0xc9                  # cvttpd2dq xmm1, xmm1
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x66,0x0f,0x57,0xd2                  # xorpd xmm2, xmm2
    .byte 0x66,0x0f,0x28,0xd9                  # movapd xmm3, xmm1
    .byte 0x66,0x0f,0x66,0xda                  # pcmpgtd xmm3, xmm2
    .byte 0x66,0x0f,0xdb,0xd9                  # pand xmm3, xmm1
    .byte 0x66,0x0f,0x66,0xc3                  # pcmpgtd xmm0, xmm3
    .byte 0x66,0x0f,0x70,0xc0,0x50             # pshufd xmm0, xmm0, 80
    .byte 0x66,0x0f,0x50,0xd0                  # movmskpd edx, xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xdd             # movd r13d, xmm3
    .byte 0xf6,0xc2,0x01                       # test dl, 1
    .byte 0x44,0x0f,0x44,0xe9                  # cmove r13d, ecx
    .byte 0x48,0xc1,0xe8,0x20                  # shr rax, 32
    .byte 0xff,0xc8                            # dec eax
    .byte 0x66,0x0f,0x70,0xc3,0x55             # pshufd xmm0, xmm3, 85
    .byte 0x66,0x0f,0x7e,0xc1                  # movd ecx, xmm0
    .byte 0xf6,0xc2,0x02                       # test dl, 2
    .byte 0x0f,0x44,0xc8                       # cmove ecx, eax
    .byte 0x48,0xc1,0xe1,0x20                  # shl rcx, 32
    .byte 0x49,0x09,0xcd                       # or r13, rcx
    jmp .LBB1_146
.LBB1_54:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_139
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x01,0x00,0x00 # lea rcx, [rsp + 288]
    .byte 0xff,0x15 ; .long __imp_GetCursorPos-.-4 # call qword ptr [rip + __imp_GetCursorPos]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_139
    .byte 0x0f,0xb7,0x8c,0x24,0x20,0x01,0x00,0x00 # movzx ecx, word ptr [rsp + 288]
    .byte 0x44,0x8b,0x8c,0x24,0x24,0x01,0x00,0x00 # mov r9d, dword ptr [rsp + 292]
    .byte 0x41,0xc1,0xe1,0x10                  # shl r9d, 16
    jmp .LBB1_94
.LBB1_58:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0xba,0x4d,0x00,0x00,0x00             # mov edx, 77
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_62
    .byte 0x48,0x8b,0x57,0x30                  # mov rdx, qword ptr [rdi + 48]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB1_62
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
.LBB1_62:
    .byte 0x48,0x8b,0x4f,0x28                  # mov rcx, qword ptr [rdi + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_64
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB1_64:
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_66
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
.LBB1_66:
    .byte 0x48,0x8b,0x4f,0x08                  # mov rcx, qword ptr [rdi + 8]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x8b,0x57,0x18                       # mov edx, dword ptr [rdi + 24]
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
.LBB1_4:
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    jmp .LBB1_139
.LBB1_67:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_139
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetCapture-.-4 # call qword ptr [rip + __imp_SetCapture]
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0xc4,0xc3,0x01             # pinsrw xmm0, ebx, 1
    .byte 0xc1,0xeb,0x10                       # shr ebx, 16
    .byte 0x66,0x0f,0xc4,0xc3,0x03             # pinsrw xmm0, ebx, 3
    .byte 0x66,0x0f,0x72,0xe0,0x10             # psrad xmm0, 16
    .byte 0x66,0x0f,0x70,0xc8,0x44             # pshufd xmm1, xmm0, 68
    .byte 0xf3,0x0f,0x7f,0x4f,0x60             # movdqu xmmword ptr [rdi + 96], xmm1
    .byte 0xc6,0x47,0x5d,0x00                  # mov byte ptr [rdi + 93], 0
    .byte 0x8b,0x87,0x80,0x00,0x00,0x00        # mov eax, dword ptr [rdi + 128]
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    jae .LBB1_107
    .byte 0x66,0x49,0x0f,0x7e,0xc0             # movq r8, xmm0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long view_to_img-.-4         # call view_to_img
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xb9,0x12,0x00,0x00,0x00             # mov ecx, 18
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB1_135
    .byte 0x80,0xbf,0x84,0x00,0x00,0x00,0x01   # cmp byte ptr [rdi + 132], 1
    jne .LBB1_139
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x8b,0x87,0x88,0x00,0x00,0x00        # mov eax, dword ptr [rdi + 136]
    .byte 0x41,0x89,0x06                       # mov dword ptr [r14], eax
    .byte 0x8b,0x87,0x8c,0x00,0x00,0x00        # mov eax, dword ptr [rdi + 140]
    .byte 0x41,0x89,0x46,0x04                  # mov dword ptr [r14 + 4], eax
    .byte 0x49,0x89,0x5e,0x08                  # mov qword ptr [r14 + 8], rbx
    .byte 0x41,0xc7,0x46,0x10,0x18,0x00,0x00,0x00 # mov dword ptr [r14 + 16], 24
    .byte 0x66,0x0f,0x28,0x05 ; .long __xmm@3ff00000000000003fe0000000000000-.-4 # movapd xmm0, xmmword ptr [rip + __xmm@3ff00000000000003fe0000000000000]
    .byte 0x66,0x41,0x0f,0x11,0x46,0x18        # movupd xmmword ptr [r14 + 24], xmm0
    .byte 0x83,0xbf,0x80,0x00,0x00,0x00,0x02   # cmp dword ptr [rdi + 128], 2
    .byte 0x41,0x0f,0x94,0x46,0x28             # sete byte ptr [r14 + 40]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0d,0x80,0x00,0x00             # mov edx, 32781
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    jmp .LBB1_95
.LBB1_73:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_123
    .byte 0x80,0x7f,0x58,0x01                  # cmp byte ptr [rdi + 88], 1
    jne .LBB1_123
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_123
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0x28,0x01,0x00,0x00 # movq xmm0, qword ptr [rsp + 296]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0x20,0x01,0x00,0x00 # movq xmm1, qword ptr [rsp + 288]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xc8,0x50             # pshufd xmm1, xmm0, 80
    .byte 0x66,0x0f,0x66,0x0d ; .long __xmm@00000004000000040000000400000004-.-4 # pcmpgtd xmm1, xmmword ptr [rip + __xmm@00000004000000040000000400000004]
    .byte 0x66,0x0f,0x50,0xc1                  # movmskpd eax, xmm1
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    jne .LBB1_123
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf3,0x0f,0xe6,0x10                  # cvtdq2pd xmm2, qword ptr [rax]
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3f847ae147ae147b-.-4 # movsd xmm2, qword ptr [rip + 0.01]
    .byte 0xf2,0x0f,0x5f,0xd0                  # maxsd xmm2, xmm0
    .byte 0xf2,0x0f,0x11,0x57,0x40             # movsd qword ptr [rdi + 64], xmm2
    .byte 0xf3,0x0f,0x7f,0x4f,0x48             # movdqu xmmword ptr [rdi + 72], xmm1
    .byte 0xc6,0x47,0x58,0x01                  # mov byte ptr [rdi + 88], 1
    jmp .LBB1_123
.LBB1_78:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0xff,0x15 ; .long __imp_ReleaseCapture-.-4 # call qword ptr [rip + __imp_ReleaseCapture]
    .byte 0x80,0xbf,0x90,0x00,0x00,0x00,0x01   # cmp byte ptr [rdi + 144], 1
    jne .LBB1_100
    .byte 0xc6,0x87,0x90,0x00,0x00,0x00,0x00   # mov byte ptr [rdi + 144], 0
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_118
    .byte 0xf3,0x0f,0xe6,0xb7,0x94,0x00,0x00,0x00 # cvtdq2pd xmm6, qword ptr [rdi + 148]
    .byte 0x48,0x8b,0x1d ; .long __imp_GetClientRect-.-4 # mov rbx, qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0x28,0x01,0x00,0x00 # movq xmm0, qword ptr [rsp + 296]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0x20,0x01,0x00,0x00 # movq xmm1, qword ptr [rsp + 288]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x10,0x4f,0x48             # movupd xmm1, xmmword ptr [rdi + 72]
    .byte 0xf3,0x0f,0x7e,0x10                  # movq xmm2, qword ptr [rax]
    .byte 0xf2,0x0f,0x10,0x5f,0x40             # movsd xmm3, qword ptr [rdi + 64]
    .byte 0xf3,0x0f,0xe6,0xe2                  # cvtdq2pd xmm4, xmm2
    .byte 0xf3,0x0f,0xe6,0xc0                  # cvtdq2pd xmm0, xmm0
    .byte 0x66,0x0f,0x28,0x3d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # movapd xmm7, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x59,0xc7                  # mulpd xmm0, xmm7
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x0f,0x5c,0xf0                  # subpd xmm6, xmm0
    .byte 0x66,0x0f,0x14,0xdb                  # unpcklpd xmm3, xmm3
    .byte 0x66,0x0f,0x5e,0xf3                  # divpd xmm6, xmm3
    .byte 0x66,0x0f,0x59,0xe7                  # mulpd xmm4, xmm7
    .byte 0x66,0x0f,0x58,0xe6                  # addpd xmm4, xmm6
    .byte 0x66,0x0f,0xe6,0xc4                  # cvttpd2dq xmm0, xmm4
    .byte 0x66,0x45,0x0f,0xef,0xc0             # pxor xmm8, xmm8
    .byte 0x66,0x0f,0x28,0xc8                  # movapd xmm1, xmm0
    .byte 0x66,0x41,0x0f,0x66,0xc8             # pcmpgtd xmm1, xmm8
    .byte 0x66,0x0f,0xdb,0xc8                  # pand xmm1, xmm0
    .byte 0x66,0x0f,0x76,0xc0                  # pcmpeqd xmm0, xmm0
    .byte 0x66,0x0f,0xfe,0xc2                  # paddd xmm0, xmm2
    .byte 0x66,0x0f,0x6f,0xf2                  # movdqa xmm6, xmm2
    .byte 0x66,0x0f,0x66,0xf1                  # pcmpgtd xmm6, xmm1
    .byte 0x66,0x0f,0xdb,0xce                  # pand xmm1, xmm6
    .byte 0x66,0x0f,0xdf,0xf0                  # pandn xmm6, xmm0
    .byte 0x66,0x0f,0xeb,0xf1                  # por xmm6, xmm1
    .byte 0xf3,0x44,0x0f,0xe6,0x4f,0x68        # cvtdq2pd xmm9, qword ptr [rdi + 104]
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0x28,0x01,0x00,0x00 # movq xmm0, qword ptr [rsp + 296]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0x20,0x01,0x00,0x00 # movq xmm1, qword ptr [rsp + 288]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0xf3,0x0f,0xe6,0xc0                  # cvtdq2pd xmm0, xmm0
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x66,0x0f,0x10,0x4f,0x48             # movupd xmm1, xmmword ptr [rdi + 72]
    .byte 0x66,0x0f,0x59,0xc7                  # mulpd xmm0, xmm7
    .byte 0x66,0x0f,0x58,0xc1                  # addpd xmm0, xmm1
    .byte 0x66,0x44,0x0f,0x5c,0xc8             # subpd xmm9, xmm0
    .byte 0xf2,0x0f,0x10,0x47,0x40             # movsd xmm0, qword ptr [rdi + 64]
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0, xmm0
    .byte 0x66,0x44,0x0f,0x5e,0xc8             # divpd xmm9, xmm0
    .byte 0x48,0x8b,0x00                       # mov rax, qword ptr [rax]
    .byte 0x66,0x48,0x0f,0x6e,0xc0             # movq xmm0, rax
    .byte 0xf3,0x0f,0xe6,0xc8                  # cvtdq2pd xmm1, xmm0
    .byte 0x66,0x0f,0x59,0xcf                  # mulpd xmm1, xmm7
    .byte 0x66,0x41,0x0f,0x58,0xc9             # addpd xmm1, xmm9
    .byte 0x66,0x0f,0xe6,0xc9                  # cvttpd2dq xmm1, xmm1
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x41,0x0f,0x66,0xd0             # pcmpgtd xmm2, xmm8
    .byte 0x66,0x0f,0xdb,0xd1                  # pand xmm2, xmm1
    .byte 0x66,0x0f,0x66,0xc2                  # pcmpgtd xmm0, xmm2
    .byte 0x66,0x0f,0x70,0xc0,0x50             # pshufd xmm0, xmm0, 80
    .byte 0x66,0x0f,0x50,0xd0                  # movmskpd edx, xmm0
    .byte 0x66,0x0f,0x7e,0xd3                  # movd ebx, xmm2
    .byte 0xf6,0xc2,0x01                       # test dl, 1
    .byte 0x0f,0x44,0xd9                       # cmove ebx, ecx
    .byte 0x48,0xc1,0xe8,0x20                  # shr rax, 32
    .byte 0xff,0xc8                            # dec eax
    .byte 0x66,0x0f,0x70,0xc2,0x55             # pshufd xmm0, xmm2, 85
    .byte 0x66,0x0f,0x7e,0xc1                  # movd ecx, xmm0
    .byte 0xf6,0xc2,0x02                       # test dl, 2
    .byte 0x0f,0x44,0xc8                       # cmove ecx, eax
    .byte 0x48,0xc1,0xe1,0x20                  # shl rcx, 32
    .byte 0x48,0x09,0xcb                       # or rbx, rcx
    jmp .LBB1_119
.LBB1_82:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB1_140
.LBB1_83:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_140
    .byte 0x41,0xc1,0xee,0x10                  # shr r14d, 16
    .byte 0x8b,0x1d ; .long g_settings+816-.-4 # mov ebx, dword ptr [rip + g_settings+816 (wheel_action)]
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x0f,0x49,0xcb                       # cmovns ecx, ebx
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    je .LBB1_114
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    jne .LBB1_115
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_139
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x66,0x45,0x85,0xf6                  # test r14w, r14w
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x81,0xc2,0x0b,0x80,0x00,0x00        # add edx, 32779
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    jmp .LBB1_139
.LBB1_89:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB1_139
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0xff                       # cmp ebx, -1
    jne .LBB1_140
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB1_140
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowRect-.-4 # call qword ptr [rip + __imp_GetWindowRect]
    .byte 0x8b,0x9c,0x24,0x20,0x01,0x00,0x00   # mov ebx, dword ptr [rsp + 288]
    .byte 0x44,0x8b,0xb4,0x24,0x24,0x01,0x00,0x00 # mov r14d, dword ptr [rsp + 292]
    .byte 0x8b,0xbc,0x24,0x28,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 296]
    .byte 0x8b,0xac,0x24,0x2c,0x01,0x00,0x00   # mov ebp, dword ptr [rsp + 300]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_139
    .byte 0x44,0x01,0xf5                       # add ebp, r14d
    .byte 0x41,0x89,0xe9                       # mov r9d, ebp
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x41,0x01,0xe9                       # add r9d, ebp
    .byte 0x01,0xdf                            # add edi, ebx
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0xc1,0xe9,0x1f                       # shr ecx, 31
    .byte 0x01,0xf9                            # add ecx, edi
    .byte 0xd1,0xe9                            # shr ecx
    .byte 0x0f,0xb7,0xc9                       # movzx ecx, cx
    .byte 0x41,0x83,0xe1,0xfe                  # and r9d, -2
    .byte 0x41,0xc1,0xe1,0x0f                  # shl r9d, 15
.LBB1_94:
    .byte 0x41,0x09,0xc9                       # or r9d, ecx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x13,0x80,0x00,0x00             # mov edx, 32787
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
.LBB1_95:
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB1_139
.LBB1_96:
    .byte 0x49,0x83,0xfe,0x4d                  # cmp r14, 77
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB1_139
    .byte 0x48,0x83,0x7f,0x10,0x00             # cmp qword ptr [rdi + 16], 0
    je .LBB1_139
    .byte 0x8b,0x4f,0x18                       # mov ecx, dword ptr [rdi + 24]
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    jl .LBB1_139
    .byte 0x8b,0x47,0x1c                       # mov eax, dword ptr [rdi + 28]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x99                                 # cdq
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x89,0x57,0x1c                       # mov dword ptr [rdi + 28], edx
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x47,0x10                  # mov rax, qword ptr [rdi + 16]
    .byte 0x48,0x63,0x4f,0x1c                  # movsxd rcx, dword ptr [rdi + 28]
    .byte 0x48,0xc1,0xe1,0x04                  # shl rcx, 4
    .byte 0x48,0x8b,0x0c,0x08                  # mov rcx, qword ptr [rax + rcx]
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    .byte 0x48,0x89,0x07                       # mov qword ptr [rdi], rax
    .byte 0x48,0x8b,0x47,0x10                  # mov rax, qword ptr [rdi + 16]
    .byte 0x48,0x63,0x4f,0x1c                  # movsxd rcx, dword ptr [rdi + 28]
    .byte 0x48,0xc1,0xe1,0x04                  # shl rcx, 4
    .byte 0x44,0x8b,0x44,0x08,0x08             # mov r8d, dword ptr [rax + rcx + 8]
    .byte 0xba,0x4d,0x00,0x00,0x00             # mov edx, 77
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
    jmp .LBB1_123
.LBB1_100:
    .byte 0x80,0x7f,0x5a,0x00                  # cmp byte ptr [rdi + 90], 0
    jne .LBB1_102
    .byte 0x80,0x7f,0x5b,0x00                  # cmp byte ptr [rdi + 91], 0
    je .LBB1_134
.LBB1_102:
    .byte 0x66,0xc7,0x47,0x5a,0x00,0x00        # mov word ptr [rdi + 90], 0
    .byte 0xc6,0x47,0x5c,0x00                  # mov byte ptr [rdi + 92], 0
.LBB1_103:
    .byte 0x80,0x7f,0x5d,0x00                  # cmp byte ptr [rdi + 93], 0
    jne .LBB1_123
    .byte 0x83,0xbf,0x80,0x00,0x00,0x00,0x00   # cmp dword ptr [rdi + 128], 0
    jne .LBB1_123
    .byte 0x80,0x3d ; .long g_settings+820-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+820 (single_click_actual_size)], 0
    je .LBB1_123
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_canvas_toggle_fit_actual-.-4 # call xui_canvas_toggle_fit_actual
    jmp .LBB1_139
.LBB1_107:
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    jne .LBB1_131
    .byte 0xc6,0x87,0x90,0x00,0x00,0x00,0x01   # mov byte ptr [rdi + 144], 1
    .byte 0x66,0x0f,0xd6,0x87,0x94,0x00,0x00,0x00 # movq qword ptr [rdi + 148], xmm0
    jmp .LBB1_139
.LBB1_109:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x48,0x8d,0x15 ; .long W_No_image_selected_55d08ab2-.-4 # lea rdx, [rip + W_No_image_selected_55d08ab2]
    .byte 0x4c,0x8d,0x8c,0x24,0xd0,0x00,0x00,0x00 # lea r9, [rsp + 208]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    jmp .LBB1_155
.LBB1_110:
    .byte 0x80,0x7f,0x5b,0x01                  # cmp byte ptr [rdi + 91], 1
    jne .LBB1_139
    .byte 0x2b,0x47,0x60                       # sub eax, dword ptr [rdi + 96]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x0f,0x48,0xc8                       # cmovs ecx, eax
    .byte 0x83,0xf9,0x04                       # cmp ecx, 4
    jg .LBB1_113
    .byte 0x2b,0x5f,0x64                       # sub ebx, dword ptr [rdi + 100]
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x0f,0x48,0xc3                       # cmovs eax, ebx
    .byte 0x83,0xf8,0x05                       # cmp eax, 5
    jl .LBB1_123
.LBB1_113:
    .byte 0xc6,0x47,0x5d,0x01                  # mov byte ptr [rdi + 93], 1
    jmp .LBB1_123
.LBB1_114:
    .byte 0x41,0x0f,0xbf,0xc6                  # movsx eax, r14w
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3fe0000000000000-.-4 # mulsd xmm0, qword ptr [rip + 0.5]
    .byte 0xf2,0x0f,0x58,0x47,0x50             # addsd xmm0, qword ptr [rdi + 80]
    .byte 0xf2,0x0f,0x11,0x47,0x50             # movsd qword ptr [rdi + 80], xmm0
    jmp .LBB1_116
.LBB1_115:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x45,0x85,0xf6                  # test r14w, r14w
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0x48,0x8d,0x0d ; .long __xmm@3ff2e147ae147ae13feb1e5f75270d05-.-4 # lea rcx, [rip + __xmm@3ff2e147ae147ae13feb1e5f75270d05]
    .byte 0xf2,0x0f,0x10,0x04,0xc1             # movsd xmm0, qword ptr [rcx + 8*rax]
    .byte 0xf2,0x0f,0x59,0x47,0x40             # mulsd xmm0, qword ptr [rdi + 64]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3fa999999999999a-.-4 # movsd xmm1, qword ptr [rip + 0.05]
    .byte 0xf2,0x0f,0x5f,0xc8                  # maxsd xmm1, xmm0
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@4030000000000000-.-4 # movsd xmm0, qword ptr [rip + 16]
    .byte 0xf2,0x0f,0x5d,0xc1                  # minsd xmm0, xmm1
    .byte 0xf2,0x0f,0x11,0x47,0x40             # movsd qword ptr [rdi + 64], xmm0
.LBB1_116:
    .byte 0xc6,0x47,0x58,0x00                  # mov byte ptr [rdi + 88], 0
.LBB1_117:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long canvas_notify_sync-.-4  # call canvas_notify_sync
    jmp .LBB1_139
.LBB1_118:
    .byte 0x66,0x0f,0xef,0xf6                  # pxor xmm6, xmm6
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB1_119:
    .byte 0x49,0x89,0xde                       # mov r14, rbx
    .byte 0x49,0xc1,0xee,0x20                  # shr r14, 32
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0x48,0x0f,0x6e,0xcb             # movq xmm1, rbx
    .byte 0x66,0x0f,0x6f,0xc1                  # movdqa xmm0, xmm1
    .byte 0x66,0x0f,0x66,0xc6                  # pcmpgtd xmm0, xmm6
    .byte 0x66,0x0f,0x6f,0xd6                  # movdqa xmm2, xmm6
    .byte 0x66,0x0f,0xdb,0xd0                  # pand xmm2, xmm0
    .byte 0x66,0x0f,0xdf,0xc1                  # pandn xmm0, xmm1
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0xd6,0x00                  # movq qword ptr [rax], xmm0
    .byte 0x66,0x0f,0x7e,0xf0                  # movd eax, xmm6
    .byte 0x39,0xd8                            # cmp eax, ebx
    .byte 0x0f,0x4f,0xd8                       # cmovg ebx, eax
    .byte 0x89,0x5f,0x08                       # mov dword ptr [rdi + 8], ebx
    .byte 0x66,0x0f,0x70,0xce,0x55             # pshufd xmm1, xmm6, 85
    .byte 0x66,0x0f,0x7e,0xc8                  # movd eax, xmm1
    .byte 0x44,0x39,0xf0                       # cmp eax, r14d
    .byte 0x44,0x0f,0x4f,0xf0                  # cmovg r14d, eax
    .byte 0x44,0x89,0x77,0x0c                  # mov dword ptr [rdi + 12], r14d
    .byte 0x66,0x0f,0x7e,0xc0                  # movd eax, xmm0
    .byte 0x29,0xc3                            # sub ebx, eax
    .byte 0x83,0xfb,0x04                       # cmp ebx, 4
    jl .LBB1_122
    .byte 0x66,0x0f,0x70,0xc0,0x55             # pshufd xmm0, xmm0, 85
    .byte 0x66,0x0f,0x7e,0xc0                  # movd eax, xmm0
    .byte 0x41,0x29,0xc6                       # sub r14d, eax
    .byte 0x41,0x83,0xfe,0x04                  # cmp r14d, 4
    jl .LBB1_122
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0e,0x80,0x00,0x00             # mov edx, 32782
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB1_123
.LBB1_122:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB1_123:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB1_139
.LBB1_124:
    .byte 0x8b,0x84,0x24,0x24,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 292]
    .byte 0xa8,0x01                            # test al, 1
    jne .LBB1_137
    .byte 0xa8,0x04                            # test al, 4
    je .LBB1_138
    .byte 0x0f,0xbf,0xac,0x24,0x38,0x01,0x00,0x00 # movsx ebp, word ptr [rsp + 312]
    .byte 0x2b,0xaf,0xa8,0x00,0x00,0x00        # sub ebp, dword ptr [rdi + 168]
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x0f,0x48,0xc5                       # cmovs eax, ebp
    .byte 0x80,0x7f,0x58,0x01                  # cmp byte ptr [rdi + 88], 1
    jne .LBB1_138
    .byte 0x83,0xf8,0x51                       # cmp eax, 81
    jl .LBB1_138
    .byte 0xc1,0xfd,0x1f                       # sar ebp, 31
    .byte 0x81,0xc5,0x0c,0x80,0x00,0x00        # add ebp, 32780
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    jmp .LBB1_138
.LBB1_129:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CloseGestureInfoHandle-.-4 # call qword ptr [rip + __imp_CloseGestureInfoHandle]
.LBB1_130:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
    jmp .LBB1_140
.LBB1_131:
    .byte 0xc6,0x47,0x5c,0x01                  # mov byte ptr [rdi + 92], 1
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x80,0x7f,0x58,0x00                  # cmp byte ptr [rdi + 88], 0
    je .LBB1_142
.LBB1_132:
    .byte 0x80,0x3d ; .long g_settings+825-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_settings+825 (magnifier_enabled)], 1
    jne .LBB1_139
    .byte 0xc6,0x47,0x5b,0x01                  # mov byte ptr [rdi + 91], 1
    jmp .LBB1_123
.LBB1_134:
    .byte 0x66,0xc7,0x47,0x5a,0x00,0x00        # mov word ptr [rdi + 90], 0
    .byte 0x80,0x7f,0x5c,0x00                  # cmp byte ptr [rdi + 92], 0
    .byte 0xc6,0x47,0x5c,0x00                  # mov byte ptr [rdi + 92], 0
    jne .LBB1_103
    jmp .LBB1_123
.LBB1_135:
    .byte 0x48,0x89,0x9f,0x88,0x00,0x00,0x00   # mov qword ptr [rdi + 136], rbx
    .byte 0xc6,0x87,0x84,0x00,0x00,0x00,0x01   # mov byte ptr [rdi + 132], 1
    jmp .LBB1_139
.LBB1_136:
    .byte 0x48,0x8b,0x84,0x24,0x48,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 328]
    .byte 0x48,0x89,0x87,0xa0,0x00,0x00,0x00   # mov qword ptr [rdi + 160], rax
    jmp .LBB1_138
.LBB1_137:
    .byte 0x0f,0xbf,0x84,0x24,0x38,0x01,0x00,0x00 # movsx eax, word ptr [rsp + 312]
    .byte 0x89,0x87,0xa8,0x00,0x00,0x00        # mov dword ptr [rdi + 168], eax
.LBB1_138:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CloseGestureInfoHandle-.-4 # call qword ptr [rip + __imp_CloseGestureInfoHandle]
    jmp .LBB1_139
.LBB1_142:
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0x08                  # cvtsi2sd xmm1, dword ptr [rax]
    .byte 0xf2,0x0f,0x10,0x47,0x40             # movsd xmm0, qword ptr [rdi + 64]
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0x8b,0x8c,0x24,0x28,0x01,0x00,0x00   # mov ecx, dword ptr [rsp + 296]
    .byte 0x2b,0x8c,0x24,0x20,0x01,0x00,0x00   # sub ecx, dword ptr [rsp + 288]
    .byte 0xf2,0x0f,0x2a,0xd1                  # cvtsi2sd xmm2, ecx
    .byte 0x66,0x0f,0x2e,0xca                  # ucomisd xmm1, xmm2
    ja .LBB1_144
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0x48,0x04             # cvtsi2sd xmm1, dword ptr [rax + 4]
    .byte 0xf2,0x0f,0x59,0xc1                  # mulsd xmm0, xmm1
    .byte 0x8b,0x84,0x24,0x2c,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 300]
    .byte 0x2b,0x84,0x24,0x24,0x01,0x00,0x00   # sub eax, dword ptr [rsp + 292]
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1, eax
    .byte 0x66,0x0f,0x2e,0xc1                  # ucomisd xmm0, xmm1
    jbe .LBB1_132
.LBB1_144:
    .byte 0xc6,0x47,0x5a,0x01                  # mov byte ptr [rdi + 90], 1
    .byte 0x66,0x0f,0x10,0x47,0x48             # movupd xmm0, xmmword ptr [rdi + 72]
    .byte 0x66,0x0f,0x11,0x47,0x70             # movupd xmmword ptr [rdi + 112], xmm0
    jmp .LBB1_139
.LBB1_145:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB1_146:
    .byte 0x4c,0x89,0xed                       # mov rbp, r13
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x41,0x0f,0x2a,0xc6             # cvtsi2sd xmm0, r14d
    .byte 0x48,0xc1,0xed,0x20                  # shr rbp, 32
    .byte 0xf2,0x0f,0x5e,0xc7                  # divsd xmm0, xmm7
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    .byte 0x41,0xbc,0x08,0x00,0x00,0x00        # mov r12d, 8
    .byte 0x44,0x0f,0x4d,0xe0                  # cmovge r12d, eax
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0xd1,0xe8                            # shr eax
    .byte 0x41,0x29,0xc5                       # sub r13d, eax
    .byte 0x29,0xc5                            # sub ebp, eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_SaveDC-.-4   # call qword ptr [rip + __imp_SaveDC]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x48,0x8b,0x54,0x24,0x78             # mov rdx, qword ptr [rsp + 120]
    .byte 0x42,0x8d,0x04,0x32                  # lea eax, [rdx + r14]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x42,0x8d,0x04,0x33                  # lea eax, [rbx + r14]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0x83,0x3d ; .long g_settings+840-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_settings+840 (magnifier_shape)], 1
    .byte 0x48,0x89,0x9c,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rbx
    .byte 0x89,0x8c,0x24,0x9c,0x00,0x00,0x00   # mov dword ptr [rsp + 156], ecx
    .byte 0x4c,0x89,0xac,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r13
    .byte 0x48,0x89,0xac,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rbp
    .byte 0x89,0xd9                            # mov ecx, ebx
    # kill: def $edx killed $edx killed $rdx
    jne .LBB1_148
    .byte 0x4c,0x8b,0x44,0x24,0x68             # mov r8, qword ptr [rsp + 104]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x4c,0x8b,0x4c,0x24,0x70             # mov r9, qword ptr [rsp + 112]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_CreateEllipticRgn-.-4 # call qword ptr [rip + __imp_CreateEllipticRgn]
    jmp .LBB1_149
.LBB1_148:
    .byte 0x4c,0x8b,0x44,0x24,0x68             # mov r8, qword ptr [rsp + 104]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x4c,0x8b,0x4c,0x24,0x70             # mov r9, qword ptr [rsp + 112]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_CreateRectRgn-.-4 # call qword ptr [rip + __imp_CreateRectRgn]
.LBB1_149:
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectClipRgn-.-4 # call qword ptr [rip + __imp_SelectClipRgn]
    .byte 0xb9,0x0e,0x10,0x14,0x00             # mov ecx, 1314830
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8b,0xac,0x24,0x90,0x00,0x00,0x00 # mov rbp, qword ptr [rsp + 144]
    .byte 0x89,0xac,0x24,0xc0,0x00,0x00,0x00   # mov dword ptr [rsp + 192], ebp
    .byte 0x4c,0x8b,0x6c,0x24,0x78             # mov r13, qword ptr [rsp + 120]
    .byte 0x44,0x89,0xac,0x24,0xc4,0x00,0x00,0x00 # mov dword ptr [rsp + 196], r13d
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x89,0x84,0x24,0xc8,0x00,0x00,0x00   # mov dword ptr [rsp + 200], eax
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x89,0x84,0x24,0xcc,0x00,0x00,0x00   # mov dword ptr [rsp + 204], eax
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x00,0x00,0x00 # lea rdx, [rsp + 192]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
    .byte 0x44,0x89,0x64,0x24,0x48             # mov dword ptr [rsp + 72], r12d
    .byte 0x44,0x89,0x64,0x24,0x40             # mov dword ptr [rsp + 64], r12d
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x48,0x8b,0x84,0x24,0x88,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 136]
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0x44,0x89,0x74,0x24,0x28             # mov dword ptr [rsp + 40], r14d
    .byte 0x44,0x89,0x74,0x24,0x20             # mov dword ptr [rsp + 32], r14d
    .byte 0xc6,0x44,0x24,0x58,0x01             # mov byte ptr [rsp + 88], 1
    .byte 0xc6,0x44,0x24,0x50,0x00             # mov byte ptr [rsp + 80], 0
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x45,0x89,0xe9                       # mov r9d, r13d
    .byte 0xe8 ; .long ximg_draw_subrect_to_hdc-.-4 # call ximg_draw_subrect_to_hdc
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0xdc,0xdc,0xdc,0x00        # mov r8d, 14474460
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0x4c,0x8b,0xa4,0x24,0xb0,0x00,0x00,0x00 # mov r12, qword ptr [rsp + 176]
    .byte 0x47,0x8d,0x34,0x2c                  # lea r14d, [r12 + r13]
    .byte 0x41,0x8d,0x1c,0x2c                  # lea ebx, [r12 + rbp]
    .byte 0x41,0x8d,0x14,0x2c                  # lea edx, [r12 + rbp]
    .byte 0x83,0xc2,0xf6                       # add edx, -10
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0x41,0x8d,0x14,0x2c                  # lea edx, [r12 + rbp]
    .byte 0x83,0xc2,0x0a                       # add edx, 10
    .byte 0x48,0x8b,0x2d ; .long __imp_LineTo-.-4 # mov rbp, qword ptr [rip + __imp_LineTo]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x89,0xf0                       # mov r8d, r14d
    .byte 0xff,0xd5                            # call rbp
    .byte 0x47,0x8d,0x04,0x2c                  # lea r8d, [r12 + r13]
    .byte 0x41,0x83,0xc0,0xf6                  # add r8d, -10
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0x47,0x8d,0x04,0x2c                  # lea r8d, [r12 + r13]
    .byte 0x41,0x83,0xc0,0x0a                  # add r8d, 10
    .byte 0x4c,0x8b,0x2d ; .long __imp_SelectObject-.-4 # mov r13, qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8b,0x94,0x24,0x80,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 128]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x8b,0x1d ; .long __imp_DeleteObject-.-4 # mov rbx, qword ptr [rip + __imp_DeleteObject]
    .byte 0xff,0xd3                            # call rbx
    .byte 0xf2,0x0f,0x11,0x7c,0x24,0x20        # movsd qword ptr [rsp + 32], xmm7
    .byte 0x4c,0x8d,0x0d ; .long W_1fx_d816c6f9-.-4 # lea r9, [rip + W_1fx_d816c6f9]
    .byte 0x48,0x8d,0xac,0x24,0xe0,0x00,0x00,0x00 # lea rbp, [rsp + 224]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0xff,0xff,0xff,0x00             # mov edx, 16777215
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x44,0x8d,0x41,0xee                  # lea r8d, [rcx - 18]
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0x8d,0x51,0xda                       # lea edx, [rcx - 38]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xe9                       # mov r9, rbp
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x8b,0x94,0x24,0x9c,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 156]
    .byte 0xff,0x15 ; .long __imp_RestoreDC-.-4 # call qword ptr [rip + __imp_RestoreDC]
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x44,0x8b,0x05 ; .long g_theme+32-.-4 # mov r8d, dword ptr [rip + g_theme+32]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x83,0x3d ; .long g_settings+840-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_settings+840 (magnifier_shape)], 1
    jne .LBB1_151
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8b,0x94,0x24,0x90,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 144]
    # kill: def $edx killed $edx killed $rdx
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_Ellipse-.-4  # call qword ptr [rip + __imp_Ellipse]
    jmp .LBB1_152
.LBB1_151:
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8b,0x94,0x24,0x90,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 144]
    # kill: def $edx killed $edx killed $rdx
    .byte 0x4c,0x8b,0x44,0x24,0x78             # mov r8, qword ptr [rsp + 120]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x4c,0x8b,0x4c,0x24,0x68             # mov r9, qword ptr [rsp + 104]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_Rectangle-.-4 # call qword ptr [rip + __imp_Rectangle]
.LBB1_152:
    .byte 0x4c,0x8b,0xa4,0x24,0xa0,0x00,0x00,0x00 # mov r12, qword ptr [rsp + 160]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x8b,0xac,0x24,0xb8,0x00,0x00,0x00 # mov rbp, qword ptr [rsp + 184]
.LBB1_153:
    .byte 0x80,0xbf,0x90,0x00,0x00,0x00,0x01   # cmp byte ptr [rdi + 144], 1
    jne .LBB1_155
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0xef,0x44,0x44,0x00        # mov r8d, 4474095
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x2d ; .long __imp_SelectObject-.-4 # mov r13, qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x44,0x8b,0x4f,0x68                  # mov r9d, dword ptr [rdi + 104]
    .byte 0x8b,0x47,0x6c                       # mov eax, dword ptr [rdi + 108]
    .byte 0x44,0x8b,0x87,0x98,0x00,0x00,0x00   # mov r8d, dword ptr [rdi + 152]
    .byte 0x8b,0x97,0x94,0x00,0x00,0x00        # mov edx, dword ptr [rdi + 148]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_Rectangle-.-4 # call qword ptr [rip + __imp_Rectangle]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xdc                       # mov r12, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB1_155:
    .byte 0x4c,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], r15
    .byte 0x66,0x0f,0x7e,0x74,0x24,0x20        # movd dword ptr [rsp + 32], xmm6
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xe1                       # mov r9d, r12d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
.LBB1_156:
    .byte 0x48,0x8d,0x94,0x24,0x20,0x01,0x00,0x00 # lea rdx, [rsp + 288]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
.LBB1_139:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB1_140:
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 360]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB1_157
    .byte 0x0f,0x28,0xb4,0x24,0x70,0x01,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 368]
    .byte 0x0f,0x28,0xbc,0x24,0x80,0x01,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 384]
    .byte 0x44,0x0f,0x28,0x84,0x24,0x90,0x01,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 400]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xa0,0x01,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 416]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x01,0x00,0x00   # add rsp, 440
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
.LBB1_157:
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 360]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI1_0:
    .long .LBB1_3-.LJTI1_0
    .long .LBB1_58-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_73-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_28-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_130-.LJTI1_0
    .long .LBB1_82-.LJTI1_0
.LJTI1_1:
    .long .LBB1_7-.LJTI1_1
    .long .LBB1_67-.LJTI1_1
    .long .LBB1_78-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_54-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_130-.LJTI1_1
    .long .LBB1_83-.LJTI1_1
    .text
    .seh_endproc

# xui_canvas_create(parent, hInst, id)
    .def xui_canvas_create; .scl 2; .type 32; .endef
    .globl xui_canvas_create
    .p2align 2
xui_canvas_create:
    .seh_proc xui_canvas_create
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x49,0x63,0xc0                       # movsxd rax, r8d
    .byte 0x48,0x89,0x54,0x24,0x50             # mov qword ptr [rsp + 80], rdx
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 100
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineCanvasClass_d11c1c23-.-4 # lea rdx, [rip + W_xImageMachineCanvasClass_d11c1c23]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x01,0x50        # mov r9d, 1342242816
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_set_image(hwnd, img, fit)
    .def xui_canvas_set_image; .scl 2; .type 32; .endef
    .globl __real@4088000000000000

    .section .rdata,"dr",discard,__real@4088000000000000
    .p2align 3, 0x0
__real@4088000000000000:
    .quad 0x4088000000000000              # double 768
    .text
    .globl xui_canvas_set_image
    .p2align 2
xui_canvas_set_image:
    .seh_proc xui_canvas_set_image
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_13
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xba,0x4d,0x00,0x00,0x00             # mov edx, 77
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x8b,0x57,0x18                       # mov edx, dword ptr [rdi + 24]
    .byte 0x48,0x8b,0x4f,0x10                  # mov rcx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    .byte 0x48,0xc7,0x47,0x10,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 16], 0
    .byte 0xc7,0x47,0x18,0x00,0x00,0x00,0x00   # mov dword ptr [rdi + 24], 0
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB3_2
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    jmp .LBB3_4
.LBB3_2:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB3_4:
    .byte 0x48,0x89,0x07                       # mov qword ptr [rdi], rax
    .byte 0x48,0x8b,0x4f,0x08                  # mov rcx, qword ptr [rdi + 8]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x47,0x08,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 8], 0
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB3_8
    .byte 0x48,0x83,0x79,0x10,0x00             # cmp qword ptr [rcx + 16], 0
    je .LBB3_8
    .byte 0x8b,0x01                            # mov eax, dword ptr [rcx]
    .byte 0x8b,0x51,0x04                       # mov edx, dword ptr [rcx + 4]
    .byte 0x3d,0xc1,0x03,0x00,0x00             # cmp eax, 961
    .byte 0x41,0x0f,0x9c,0xc0                  # setl r8b
    .byte 0x81,0xfa,0xc1,0x03,0x00,0x00        # cmp edx, 961
    .byte 0x41,0x0f,0x9c,0xc1                  # setl r9b
    .byte 0x45,0x84,0xc8                       # test r8b, r9b
    jne .LBB3_8
    .byte 0x39,0xd0                            # cmp eax, edx
    .byte 0xf2,0x0f,0x2a,0xc2                  # cvtsi2sd xmm0, edx
    .byte 0x0f,0x4f,0xd0                       # cmovg edx, eax
    .byte 0xf2,0x0f,0x2a,0xca                  # cvtsi2sd xmm1, edx
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@4088000000000000-.-4 # movsd xmm2, qword ptr [rip + 768]
    .byte 0xf2,0x0f,0x2a,0xd8                  # cvtsi2sd xmm3, eax
    .byte 0xf2,0x0f,0x5e,0xd1                  # divsd xmm2, xmm1
    .byte 0xf2,0x0f,0x59,0xda                  # mulsd xmm3, xmm2
    .byte 0xf2,0x0f,0x2c,0xd3                  # cvttsd2si edx, xmm3
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x0f,0x4c,0xd0                  # cmovl edx, r8d
    .byte 0xf2,0x0f,0x59,0xd0                  # mulsd xmm2, xmm0
    .byte 0xf2,0x0f,0x2c,0xc2                  # cvttsd2si eax, xmm2
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x44,0x0f,0x4d,0xc0                  # cmovge r8d, eax
    .byte 0xe8 ; .long ximg_downscale_fast-.-4 # call ximg_downscale_fast
    .byte 0x48,0x89,0x47,0x08                  # mov qword ptr [rdi + 8], rax
.LBB3_8:
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB3_12
    .byte 0x48,0x83,0x3f,0x00                  # cmp qword ptr [rdi], 0
    je .LBB3_12
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x28        # movq xmm0, qword ptr [rsp + 40]
    .byte 0xf3,0x0f,0x7e,0x4c,0x24,0x20        # movq xmm1, qword ptr [rsp + 32]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xc8,0x50             # pshufd xmm1, xmm0, 80
    .byte 0x66,0x0f,0x66,0x0d ; .long __xmm@00000004000000040000000400000004-.-4 # pcmpgtd xmm1, xmmword ptr [rip + __xmm@00000004000000040000000400000004]
    .byte 0x66,0x0f,0x50,0xc1                  # movmskpd eax, xmm1
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    jne .LBB3_12
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf3,0x0f,0xe6,0x10                  # cvtdq2pd xmm2, qword ptr [rax]
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3f847ae147ae147b-.-4 # movsd xmm2, qword ptr [rip + 0.01]
    .byte 0xf2,0x0f,0x5f,0xd0                  # maxsd xmm2, xmm0
    .byte 0xf2,0x0f,0x11,0x57,0x40             # movsd qword ptr [rdi + 64], xmm2
    .byte 0xf3,0x0f,0x7f,0x4f,0x48             # movdqu xmmword ptr [rdi + 72], xmm1
    .byte 0xc6,0x47,0x58,0x01                  # mov byte ptr [rdi + 88], 1
.LBB3_12:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB3_13:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB3_15
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_15:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_canvas_set_animation(hwnd, frames, count)
    .def xui_canvas_set_animation; .scl 2; .type 32; .endef
    .globl xui_canvas_set_animation
    .p2align 2
xui_canvas_set_animation:
    .seh_proc xui_canvas_set_animation
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x83,0xfb,0x02                       # cmp ebx, 2
    jl .LBB4_3
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB4_3
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_3
    .byte 0xba,0x4d,0x00,0x00,0x00             # mov edx, 77
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x41,0x8b,0x56,0x18                  # mov edx, dword ptr [r14 + 24]
    .byte 0x49,0x8b,0x4e,0x10                  # mov rcx, qword ptr [r14 + 16]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    .byte 0x49,0x89,0x7e,0x10                  # mov qword ptr [r14 + 16], rdi
    .byte 0x41,0x89,0x5e,0x18                  # mov dword ptr [r14 + 24], ebx
    .byte 0x41,0xc7,0x46,0x1c,0x00,0x00,0x00,0x00 # mov dword ptr [r14 + 28], 0
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
    .byte 0xba,0x4d,0x00,0x00,0x00             # mov edx, 77
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SetTimer-.-4 # rex64 jmp qword ptr [rip + __imp_SetTimer]
.LBB4_3:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_fit(hwnd)
    .def xui_canvas_fit; .scl 2; .type 32; .endef
    .globl xui_canvas_fit
    .p2align 2
xui_canvas_fit:
    .seh_proc xui_canvas_fit
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_7
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x83,0x38,0x00                  # cmp qword ptr [rax], 0
    je .LBB5_4
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x28        # movq xmm0, qword ptr [rsp + 40]
    .byte 0xf3,0x0f,0x7e,0x4c,0x24,0x20        # movq xmm1, qword ptr [rsp + 32]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xc8,0x50             # pshufd xmm1, xmm0, 80
    .byte 0x66,0x0f,0x66,0x0d ; .long __xmm@00000004000000040000000400000004-.-4 # pcmpgtd xmm1, xmmword ptr [rip + __xmm@00000004000000040000000400000004]
    .byte 0x66,0x0f,0x50,0xc1                  # movmskpd eax, xmm1
    .byte 0x83,0xf0,0x03                       # xor eax, 3
    jne .LBB5_4
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x66,0x0f,0x62,0xc1                  # punpckldq xmm0, xmm1
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@43300000000000004330000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@43300000000000004330000000000000]
    .byte 0x66,0x0f,0xeb,0xc2                  # por xmm0, xmm2
    .byte 0x66,0x0f,0x5c,0xc2                  # subpd xmm0, xmm2
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0xf3,0x0f,0xe6,0x10                  # cvtdq2pd xmm2, qword ptr [rax]
    .byte 0x66,0x0f,0x5e,0xc2                  # divpd xmm0, xmm2
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x15,0xd0                  # unpckhpd xmm2, xmm0
    .byte 0xf2,0x0f,0x5d,0xc2                  # minsd xmm0, xmm2
    .byte 0xf2,0x0f,0x10,0x15 ; .long __real@3f847ae147ae147b-.-4 # movsd xmm2, qword ptr [rip + 0.01]
    .byte 0xf2,0x0f,0x5f,0xd0                  # maxsd xmm2, xmm0
    .byte 0xf2,0x0f,0x11,0x57,0x40             # movsd qword ptr [rdi + 64], xmm2
    .byte 0xf3,0x0f,0x7f,0x4f,0x48             # movdqu xmmword ptr [rdi + 72], xmm1
    .byte 0xc6,0x47,0x58,0x01                  # mov byte ptr [rdi + 88], 1
.LBB5_4:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x80,0xbf,0xac,0x00,0x00,0x00,0x00   # cmp byte ptr [rdi + 172], 0
    jne .LBB5_7
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_7
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0f,0x80,0x00,0x00             # mov edx, 32783
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB5_7:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_9
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB5_9:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# canvas_notify_sync(hwnd, st)
    .def canvas_notify_sync; .scl 3; .type 32; .endef
    .p2align 2
canvas_notify_sync:
    .seh_proc canvas_notify_sync
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x80,0xba,0xac,0x00,0x00,0x00,0x00   # cmp byte ptr [rdx + 172], 0
    jne .LBB6_2
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0f,0x80,0x00,0x00             # mov edx, 32783
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB6_2:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_actual_size(hwnd)
    .def xui_canvas_actual_size; .scl 2; .type 32; .endef
    .globl xui_canvas_actual_size
    .p2align 2
xui_canvas_actual_size:
    .seh_proc xui_canvas_actual_size
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_3
    .byte 0x48,0xb9,0x00,0x00,0x00,0x00,0x00,0x00,0xf0,0x3f # movabs rcx, 4607182418800017408
    .byte 0x48,0x89,0x48,0x40                  # mov qword ptr [rax + 64], rcx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x40,0x48                  # movups xmmword ptr [rax + 72], xmm0
    .byte 0xc6,0x40,0x58,0x00                  # mov byte ptr [rax + 88], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x80,0xbf,0xac,0x00,0x00,0x00,0x00   # cmp byte ptr [rdi + 172], 0
    jne .LBB7_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_3
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0f,0x80,0x00,0x00             # mov edx, 32783
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB7_3:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_toggle_fit_actual(hwnd)
    .def xui_canvas_toggle_fit_actual; .scl 2; .type 32; .endef
    .globl __real@bff0000000000000

    .section .rdata,"dr",discard,__real@bff0000000000000
    .p2align 3, 0x0
__real@bff0000000000000:
    .quad 0xbff0000000000000              # double -1
    .globl __xmm@7fffffffffffffff7fffffffffffffff

    .section .rdata,"dr",discard,__xmm@7fffffffffffffff7fffffffffffffff
    .p2align 4, 0x0
__xmm@7fffffffffffffff7fffffffffffffff:
    .quad 0x7fffffffffffffff              # double NaN
    .quad 0x7fffffffffffffff              # double NaN
    .text
    .globl xui_canvas_toggle_fit_actual
    .p2align 2
xui_canvas_toggle_fit_actual:
    .seh_proc xui_canvas_toggle_fit_actual
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_8
    .byte 0x80,0x78,0x58,0x00                  # cmp byte ptr [rax + 88], 0
    jne .LBB8_3
    .byte 0xf2,0x0f,0x10,0x40,0x40             # movsd xmm0, qword ptr [rax + 64]
    .byte 0xf2,0x0f,0x58,0x05 ; .long __real@bff0000000000000-.-4 # addsd xmm0, qword ptr [rip + -1]
    .byte 0x66,0x0f,0x54,0x05 ; .long __xmm@7fffffffffffffff7fffffffffffffff-.-4 # andpd xmm0, xmmword ptr [rip + __xmm@7fffffffffffffff7fffffffffffffff]
    .byte 0x66,0x0f,0x2e,0x05 ; .long __real@3fa999999999999a-.-4 # ucomisd xmm0, qword ptr [rip + 0.05]
    jbe .LBB8_7
.LBB8_3:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_8
    .byte 0x48,0xb9,0x00,0x00,0x00,0x00,0x00,0x00,0xf0,0x3f # movabs rcx, 4607182418800017408
    .byte 0x48,0x89,0x48,0x40                  # mov qword ptr [rax + 64], rcx
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x40,0x48             # movupd xmmword ptr [rax + 72], xmm0
    .byte 0xc6,0x40,0x58,0x00                  # mov byte ptr [rax + 88], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x80,0xbf,0xac,0x00,0x00,0x00,0x00   # cmp byte ptr [rdi + 172], 0
    jne .LBB8_8
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_8
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0f,0x80,0x00,0x00             # mov edx, 32783
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB8_8:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB8_7:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long xui_canvas_fit-.-4      # jmp xui_canvas_fit
    .seh_endproc

# xui_canvas_zoom_step(hwnd, factor)
    .def xui_canvas_zoom_step; .scl 2; .type 32; .endef
    .globl xui_canvas_zoom_step
    .p2align 2
xui_canvas_zoom_step:
    .seh_proc xui_canvas_zoom_step
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .byte 0x0f,0x29,0x74,0x24,0x20             # movaps xmmword ptr [rsp + 32], xmm6
    .seh_savexmm xmm6, 32
    .seh_endprologue
    .byte 0x66,0x0f,0x28,0xf1                  # movapd xmm6, xmm1
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_3
    .byte 0xf2,0x0f,0x59,0x70,0x40             # mulsd xmm6, qword ptr [rax + 64]
    .byte 0xf2,0x0f,0x10,0x05 ; .long __real@3fa999999999999a-.-4 # movsd xmm0, qword ptr [rip + 0.05]
    .byte 0xf2,0x0f,0x5f,0xc6                  # maxsd xmm0, xmm6
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@4030000000000000-.-4 # movsd xmm1, qword ptr [rip + 16]
    .byte 0xf2,0x0f,0x5d,0xc8                  # minsd xmm1, xmm0
    .byte 0xf2,0x0f,0x11,0x48,0x40             # movsd qword ptr [rax + 64], xmm1
    .byte 0xc6,0x40,0x58,0x00                  # mov byte ptr [rax + 88], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x80,0xbf,0xac,0x00,0x00,0x00,0x00   # cmp byte ptr [rdi + 172], 0
    jne .LBB9_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_3
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0f,0x80,0x00,0x00             # mov edx, 32783
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x0f,0x28,0x74,0x24,0x20             # movaps xmm6, xmmword ptr [rsp + 32]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB9_3:
    .byte 0x0f,0x28,0x74,0x24,0x20             # movaps xmm6, xmmword ptr [rsp + 32]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_set_tool(hwnd, tool)
    .def xui_canvas_set_tool; .scl 2; .type 32; .endef
    .globl xui_canvas_set_tool
    .p2align 2
xui_canvas_set_tool:
    .seh_proc xui_canvas_set_tool
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB10_2
    .byte 0x89,0xb0,0x80,0x00,0x00,0x00        # mov dword ptr [rax + 128], esi
.LBB10_2:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_sync_view(hwnd, zoom, ox, oy)
    .def xui_canvas_sync_view; .scl 2; .type 32; .endef
    .globl xui_canvas_sync_view
    .p2align 2
xui_canvas_sync_view:
    .seh_proc xui_canvas_sync_view
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x50                  # sub rsp, 80
    .seh_stackalloc 80
    .byte 0x44,0x0f,0x29,0x44,0x24,0x40        # movaps xmmword ptr [rsp + 64], xmm8
    .seh_savexmm xmm8, 64
    .byte 0x0f,0x29,0x7c,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm7
    .seh_savexmm xmm7, 48
    .byte 0x0f,0x29,0x74,0x24,0x20             # movaps xmmword ptr [rsp + 32], xmm6
    .seh_savexmm xmm6, 32
    .seh_endprologue
    .byte 0x0f,0x28,0xf3                       # movaps xmm6, xmm3
    .byte 0x0f,0x28,0xfa                       # movaps xmm7, xmm2
    .byte 0x44,0x0f,0x28,0xc1                  # movaps xmm8, xmm1
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_2
    .byte 0xc6,0x80,0xac,0x00,0x00,0x00,0x01   # mov byte ptr [rax + 172], 1
    .byte 0xf2,0x44,0x0f,0x11,0x40,0x40        # movsd qword ptr [rax + 64], xmm8
    .byte 0xf2,0x0f,0x11,0x78,0x48             # movsd qword ptr [rax + 72], xmm7
    .byte 0xf2,0x0f,0x11,0x70,0x50             # movsd qword ptr [rax + 80], xmm6
    .byte 0xc6,0x40,0x58,0x00                  # mov byte ptr [rax + 88], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0xc6,0x86,0xac,0x00,0x00,0x00,0x00   # mov byte ptr [rsi + 172], 0
.LBB11_2:
    .byte 0x0f,0x28,0x74,0x24,0x20             # movaps xmm6, xmmword ptr [rsp + 32]
    .byte 0x0f,0x28,0x7c,0x24,0x30             # movaps xmm7, xmmword ptr [rsp + 48]
    .byte 0x44,0x0f,0x28,0x44,0x24,0x40        # movaps xmm8, xmmword ptr [rsp + 64]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x50                  # add rsp, 80
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_canvas_get_view(hwnd, zoom, ox, oy)
    .def xui_canvas_get_view; .scl 2; .type 32; .endef
    .globl xui_canvas_get_view
    .p2align 2
xui_canvas_get_view:
    .seh_proc xui_canvas_get_view
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB12_7
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB12_3
    .byte 0xf2,0x0f,0x10,0x40,0x40             # movsd xmm0, qword ptr [rax + 64]
    .byte 0xf2,0x0f,0x11,0x03                  # movsd qword ptr [rbx], xmm0
.LBB12_3:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB12_5
    .byte 0xf2,0x0f,0x10,0x40,0x48             # movsd xmm0, qword ptr [rax + 72]
    .byte 0xf2,0x0f,0x11,0x07                  # movsd qword ptr [rdi], xmm0
.LBB12_5:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB12_7
    .byte 0xf2,0x0f,0x10,0x40,0x50             # movsd xmm0, qword ptr [rax + 80]
    .byte 0xf2,0x0f,0x11,0x06                  # movsd qword ptr [rsi], xmm0
.LBB12_7:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_browse_folder(owner, title, out_path)
    .def xui_browse_folder; .scl 2; .type 32; .endef
    .globl xui_browse_folder
    .p2align 2
xui_browse_folder:
    .seh_proc xui_browse_folder
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x68                  # sub rsp, 104
    .seh_stackalloc 104
    .seh_endprologue
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x38             # movups xmmword ptr [rsp + 56], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x28             # movups xmmword ptr [rsp + 40], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x89,0x54,0x24,0x38             # mov qword ptr [rsp + 56], rdx
    .byte 0xc7,0x44,0x24,0x40,0x41,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 65
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx, [rsp + 32]
    .byte 0xff,0x15 ; .long __imp_SHBrowseForFolderW-.-4 # call qword ptr [rip + __imp_SHBrowseForFolderW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB13_1
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_SHGetPathFromIDListW-.-4 # call qword ptr [rip + __imp_SHGetPathFromIDListW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x95,0xc6                  # setne sil
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_CoTaskMemFree-.-4 # call qword ptr [rip + __imp_CoTaskMemFree]
    jmp .LBB13_3
.LBB13_1:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB13_3:
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB13_5
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x68                  # add rsp, 104
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB13_5:
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_build_image_context_menu(is_fullscreen, has_path, can_undo, can_redo, is_tagged, rating)
    .def xui_build_image_context_menu; .scl 2; .type 32; .endef
    .globl xui_build_image_context_menu
    .p2align 2
xui_build_image_context_menu:
    .seh_proc xui_build_image_context_menu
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
    .byte 0x48,0x81,0xec,0x88,0x00,0x00,0x00   # sub rsp, 136
    .seh_stackalloc 136
    .seh_endprologue
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x45,0x89,0xc6                       # mov r14d, r8d
    .byte 0x89,0xd7                            # mov edi, edx
    .byte 0x41,0x89,0xcf                       # mov r15d, ecx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0xff,0x15 ; .long __imp_CreatePopupMenu-.-4 # call qword ptr [rip + __imp_CreatePopupMenu]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB14_3
    .byte 0x8b,0x9c,0x24,0xf8,0x00,0x00,0x00   # mov ebx, dword ptr [rsp + 248]
    .byte 0x40,0x80,0xf7,0x01                  # xor dil, 1
    .byte 0x40,0x0f,0xb6,0xff                  # movzx edi, dil
    .byte 0x41,0x80,0xf6,0x01                  # xor r14b, 1
    .byte 0x45,0x0f,0xb6,0xf6                  # movzx r14d, r14b
    .byte 0x40,0x80,0xf5,0x01                  # xor bpl, 1
    .byte 0x40,0x0f,0xb6,0xed                  # movzx ebp, bpl
    .byte 0x48,0x8d,0x05 ; .long W_Switch_to_Browser_Enter_da7756d6-.-4 # lea rax, [rip + W_Switch_to_Browser_Enter_da7756d6]
    .byte 0x4c,0x8d,0x0d ; .long W_Open_in_Full_Screen_Enter_2176074e-.-4 # lea r9, [rip + W_Open_in_Full_Screen_Enter_2176074e]
    .byte 0x45,0x84,0xff                       # test r15b, r15b
    .byte 0x4c,0x0f,0x45,0xc8                  # cmovne r9, rax
    .byte 0x4c,0x8b,0x2d ; .long __imp_AppendMenuW-.-4 # mov r13, qword ptr [rip + __imp_AppendMenuW]
    .byte 0x41,0xb8,0x79,0x05,0x00,0x00        # mov r8d, 1401
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_Image_Ctrl_C_9f831ca0-.-4 # lea r9, [rip + W_Copy_Image_Ctrl_C_9f831ca0]
    .byte 0x41,0xb8,0x5d,0x04,0x00,0x00        # mov r8d, 1117
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_File_Ctrl_Shift_C_3f036411-.-4 # lea r9, [rip + W_Copy_File_Ctrl_Shift_C_3f036411]
    .byte 0x41,0xb8,0x5e,0x04,0x00,0x00        # mov r8d, 1118
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_File_Path_49ed6c05-.-4 # lea r9, [rip + W_Copy_File_Path_49ed6c05]
    .byte 0x41,0xb8,0x5f,0x04,0x00,0x00        # mov r8d, 1119
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Save_Ctrl_S_a4147aaf-.-4 # lea r9, [rip + W_Save_Ctrl_S_a4147aaf]
    .byte 0x41,0xb8,0xeb,0x03,0x00,0x00        # mov r8d, 1003
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Save_As_Ctrl_Shift_S_b7947a12-.-4 # lea r9, [rip + W_Save_As_Ctrl_Shift_S_b7947a12]
    .byte 0x41,0xb8,0xec,0x03,0x00,0x00        # mov r8d, 1004
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x25 ; .long __imp_CreatePopupMenu-.-4 # mov r12, qword ptr [rip + __imp_CreatePopupMenu]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x44,0x88,0x7c,0x24,0x3f             # mov byte ptr [rsp + 63], r15b
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_to_Folder_C_3dc8cb51-.-4 # lea r9, [rip + W_Copy_to_Folder_C_3dc8cb51]
    .byte 0x41,0xb8,0xed,0x03,0x00,0x00        # mov r8d, 1005
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Move_to_Folder_M_15f86608-.-4 # lea r9, [rip + W_Move_to_Folder_M_15f86608]
    .byte 0x41,0xb8,0xee,0x03,0x00,0x00        # mov r8d, 1006
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Rename_F2_d1627b5c-.-4 # lea r9, [rip + W_Rename_F2_d1627b5c]
    .byte 0x41,0xb8,0xef,0x03,0x00,0x00        # mov r8d, 1007
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Delete_Del_bc02cc77-.-4 # lea r9, [rip + W_Delete_Del_bc02cc77]
    .byte 0x41,0xb8,0xf0,0x03,0x00,0x00        # mov r8d, 1008
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Print_Ctrl_P_032b462c-.-4 # lea r9, [rip + W_Print_Ctrl_P_032b462c]
    .byte 0x41,0xb8,0xf2,0x03,0x00,0x00        # mov r8d, 1010
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Email_8df34847-.-4 # lea r9, [rip + W_Email_8df34847]
    .byte 0x41,0xb8,0xf1,0x03,0x00,0x00        # mov r8d, 1009
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Open_in_Explorer_W_aa2980b7-.-4 # lea r9, [rip + W_Open_in_Explorer_W_aa2980b7]
    .byte 0x41,0xb8,0xf4,0x03,0x00,0x00        # mov r8d, 1012
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_File_89fa1533-.-4 # lea r9, [rip + W_File_89fa1533]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Undo_Ctrl_Z_d1785b0c-.-4 # lea r9, [rip + W_Undo_Ctrl_Z_d1785b0c]
    .byte 0x41,0xb8,0x4d,0x04,0x00,0x00        # mov r8d, 1101
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Redo_Ctrl_Y_fc706204-.-4 # lea r9, [rip + W_Redo_Ctrl_Y_fc706204]
    .byte 0x41,0xb8,0x4e,0x04,0x00,0x00        # mov r8d, 1102
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Rotate_Left_90_L_6a55f7dc-.-4 # lea r9, [rip + W_Rotate_Left_90_L_6a55f7dc]
    .byte 0x41,0xb8,0x52,0x04,0x00,0x00        # mov r8d, 1106
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Rotate_Right_90_R_18051f6b-.-4 # lea r9, [rip + W_Rotate_Right_90_R_18051f6b]
    .byte 0x41,0xb8,0x53,0x04,0x00,0x00        # mov r8d, 1107
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Rotate_180_681a440f-.-4 # lea r9, [rip + W_Rotate_180_681a440f]
    .byte 0x41,0xb8,0x54,0x04,0x00,0x00        # mov r8d, 1108
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Flip_Horizontal_H_238e6873-.-4 # lea r9, [rip + W_Flip_Horizontal_H_238e6873]
    .byte 0x41,0xb8,0x55,0x04,0x00,0x00        # mov r8d, 1109
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Flip_Vertical_V_3736b814-.-4 # lea r9, [rip + W_Flip_Vertical_V_3736b814]
    .byte 0x41,0xb8,0x56,0x04,0x00,0x00        # mov r8d, 1110
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Resize_Resample_Ctrl_R_6199b96d-.-4 # lea r9, [rip + W_Resize_Resample_Ctrl_R_6199b96d]
    .byte 0x41,0xb8,0x4f,0x04,0x00,0x00        # mov r8d, 1103
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Crop_Board_X_658c9029-.-4 # lea r9, [rip + W_Crop_Board_X_658c9029]
    .byte 0x41,0xb8,0x50,0x04,0x00,0x00        # mov r8d, 1104
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Draw_Board_Ctrl_D_9acaae8c-.-4 # lea r9, [rip + W_Draw_Board_Ctrl_D_9acaae8c]
    .byte 0x41,0xb8,0x51,0x04,0x00,0x00        # mov r8d, 1105
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Clone_Stamp_Tool_faaf639a-.-4 # lea r9, [rip + W_Clone_Stamp_Tool_faaf639a]
    .byte 0x41,0xb8,0x57,0x04,0x00,0x00        # mov r8d, 1111
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Healing_Brush_Tool_a68d8c49-.-4 # lea r9, [rip + W_Healing_Brush_Tool_a68d8c49]
    .byte 0x41,0xb8,0x58,0x04,0x00,0x00        # mov r8d, 1112
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Red_Eye_Removal_e63ed68d-.-4 # lea r9, [rip + W_Red_Eye_Removal_e63ed68d]
    .byte 0x41,0xb8,0x59,0x04,0x00,0x00        # mov r8d, 1113
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Pointer_Magnifier_17f82a4a-.-4 # lea r9, [rip + W_Pointer_Magnifier_17f82a4a]
    .byte 0x41,0xb8,0x5a,0x04,0x00,0x00        # mov r8d, 1114
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Edit_with_External_Program_E_b658c02e-.-4 # lea r9, [rip + W_Edit_with_External_Program_E_b658c02e]
    .byte 0x41,0xb8,0x5c,0x04,0x00,0x00        # mov r8d, 1116
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Edit_d1c7fb4f-.-4 # lea r9, [rip + W_Edit_d1c7fb4f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Adjust_Lighting_72d88f8a-.-4 # lea r9, [rip + W_Adjust_Lighting_72d88f8a]
    .byte 0x41,0xb8,0xb1,0x04,0x00,0x00        # mov r8d, 1201
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Adjust_Colors_03bfe399-.-4 # lea r9, [rip + W_Adjust_Colors_03bfe399]
    .byte 0x41,0xb8,0xb2,0x04,0x00,0x00        # mov r8d, 1202
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Adjust_Levels_1eeb1b97-.-4 # lea r9, [rip + W_Adjust_Levels_1eeb1b97]
    .byte 0x41,0xb8,0xb3,0x04,0x00,0x00        # mov r8d, 1203
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Adjust_Curves_2ae6fc21-.-4 # lea r9, [rip + W_Adjust_Curves_2ae6fc21]
    .byte 0x41,0xb8,0xb4,0x04,0x00,0x00        # mov r8d, 1204
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Grayscale_16c7af6e-.-4 # lea r9, [rip + W_Grayscale_16c7af6e]
    .byte 0x41,0xb8,0xb5,0x04,0x00,0x00        # mov r8d, 1205
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Sepia_947274e2-.-4 # lea r9, [rip + W_Sepia_947274e2]
    .byte 0x41,0xb8,0xb6,0x04,0x00,0x00        # mov r8d, 1206
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Negative_ceab2516-.-4 # lea r9, [rip + W_Negative_ceab2516]
    .byte 0x41,0xb8,0xb7,0x04,0x00,0x00        # mov r8d, 1207
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Auto_Color_Level_e5b791fa-.-4 # lea r9, [rip + W_Auto_Color_Level_e5b791fa]
    .byte 0x41,0xb8,0xb8,0x04,0x00,0x00        # mov r8d, 1208
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Auto_Contrast_90d8daa3-.-4 # lea r9, [rip + W_Auto_Contrast_90d8daa3]
    .byte 0x41,0xb8,0xb9,0x04,0x00,0x00        # mov r8d, 1209
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Colors_4afd3ab1-.-4 # lea r9, [rip + W_Colors_4afd3ab1]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Sharpen_Blur_e5519506-.-4 # lea r9, [rip + W_Sharpen_Blur_e5519506]
    .byte 0x41,0xb8,0x15,0x05,0x00,0x00        # mov r8d, 1301
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Drop_Shadow_d9f1d941-.-4 # lea r9, [rip + W_Drop_Shadow_d9f1d941]
    .byte 0x41,0xb8,0x16,0x05,0x00,0x00        # mov r8d, 1302
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Framing_Mat_Border_a18213e3-.-4 # lea r9, [rip + W_Framing_Mat_Border_a18213e3]
    .byte 0x41,0xb8,0x17,0x05,0x00,0x00        # mov r8d, 1303
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Bump_Map_Relief_b93b604f-.-4 # lea r9, [rip + W_Bump_Map_Relief_b93b604f]
    .byte 0x41,0xb8,0x18,0x05,0x00,0x00        # mov r8d, 1304
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Pencil_Sketch_fb9f333e-.-4 # lea r9, [rip + W_Pencil_Sketch_fb9f333e]
    .byte 0x41,0xb8,0x19,0x05,0x00,0x00        # mov r8d, 1305
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Oil_Painting_59da1417-.-4 # lea r9, [rip + W_Oil_Painting_59da1417]
    .byte 0x41,0xb8,0x1a,0x05,0x00,0x00        # mov r8d, 1306
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Lens_Spherize_69547359-.-4 # lea r9, [rip + W_Lens_Spherize_69547359]
    .byte 0x41,0xb8,0x1b,0x05,0x00,0x00        # mov r8d, 1307
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Effects_335ef9c4-.-4 # lea r9, [rip + W_Effects_335ef9c4]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Actual_Size_100_1c8678ee-.-4 # lea r9, [rip + W_Actual_Size_100_1c8678ee]
    .byte 0x41,0xb8,0x86,0x05,0x00,0x00        # mov r8d, 1414
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Best_Fit_3ac52a29-.-4 # lea r9, [rip + W_Best_Fit_3ac52a29]
    .byte 0x41,0xb8,0x87,0x05,0x00,0x00        # mov r8d, 1415
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Zoom_In_c124144c-.-4 # lea r9, [rip + W_Zoom_In_c124144c]
    .byte 0x41,0xb8,0x7b,0x05,0x00,0x00        # mov r8d, 1403
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Zoom_Out_bf47db2a-.-4 # lea r9, [rip + W_Zoom_Out_bf47db2a]
    .byte 0x41,0xb8,0x7c,0x05,0x00,0x00        # mov r8d, 1404
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Previous_Image_Left_53abadba-.-4 # lea r9, [rip + W_Previous_Image_Left_53abadba]
    .byte 0x41,0xb8,0x89,0x05,0x00,0x00        # mov r8d, 1417
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Next_Image_Right_36ad8315-.-4 # lea r9, [rip + W_Next_Image_Right_36ad8315]
    .byte 0x41,0xb8,0x88,0x05,0x00,0x00        # mov r8d, 1416
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Slideshow_S_f8116aa1-.-4 # lea r9, [rip + W_Slideshow_S_f8116aa1]
    .byte 0x41,0xb8,0xde,0x05,0x00,0x00        # mov r8d, 1502
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_View_e4e29180-.-4 # lea r9, [rip + W_View_e4e29180]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Fill_59a9d646-.-4 # lea r9, [rip + W_Fill_59a9d646]
    .byte 0x41,0xb8,0x43,0x06,0x00,0x00        # mov r8d, 1603
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Fit_4edfac21-.-4 # lea r9, [rip + W_Fit_4edfac21]
    .byte 0x41,0xb8,0x44,0x06,0x00,0x00        # mov r8d, 1604
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Center_117f1f9c-.-4 # lea r9, [rip + W_Center_117f1f9c]
    .byte 0x41,0xb8,0x45,0x06,0x00,0x00        # mov r8d, 1605
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Wallpaper_35a15b1d-.-4 # lea r9, [rip + W_Wallpaper_35a15b1d]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x0f,0xb6,0x84,0x24,0xf0,0x00,0x00,0x00 # movzx eax, byte ptr [rsp + 240]
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x4c,0x8d,0x0d ; .long W_Tag_Untag_3f386455-.-4 # lea r9, [rip + W_Tag_Untag_3f386455]
    .byte 0x41,0xb8,0x85,0x05,0x00,0x00        # mov r8d, 1413
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8d,0x05 ; .long W_Clear_0_a78d815b-.-4 # lea r8, [rip + W_Clear_0_a78d815b]
    .byte 0x4c,0x8d,0x7c,0x24,0x40             # lea r15, [rsp + 64]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x8c,0x05,0x00,0x00        # mov r8d, 1420
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8d,0x05 ; .long W_Star_8d6df888-.-4 # lea rax, [rip + W_Star_8d6df888]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x8d,0x25 ; .long W_d_s_a2d3653c-.-4 # lea r12, [rip + W_d_s_a2d3653c]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0x01                       # cmp ebx, 1
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x8d,0x05,0x00,0x00        # mov r8d, 1421
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8d,0x2d ; .long W_Stars_cffb97c9-.-4 # lea rbp, [rip + W_Stars_cffb97c9]
    .byte 0x48,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], rbp
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0x02                       # cmp ebx, 2
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x8e,0x05,0x00,0x00        # mov r8d, 1422
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], rbp
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0x03                       # cmp ebx, 3
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x8f,0x05,0x00,0x00        # mov r8d, 1423
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], rbp
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0x04                       # cmp ebx, 4
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x90,0x05,0x00,0x00        # mov r8d, 1424
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], rbp
    .byte 0xc7,0x44,0x24,0x20,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 5
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0xfb,0x05                       # cmp ebx, 5
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x8d,0x14,0xc7                       # lea edx, [rdi + 8*rax]
    .byte 0x41,0xb8,0x91,0x05,0x00,0x00        # mov r8d, 1425
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Rating_1d88b3a7-.-4 # lea r9, [rip + W_Rating_1d88b3a7]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_File_Properties_EXIF_D_4092acab-.-4 # lea r9, [rip + W_File_Properties_EXIF_D_4092acab]
    .byte 0x41,0xb8,0x5b,0x04,0x00,0x00        # mov r8d, 1115
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x80,0x7c,0x24,0x3f,0x00             # cmp byte ptr [rsp + 63], 0
    je .LBB14_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x0d ; .long W_Exit_xImageMachine_Esc_36f0643d-.-4 # lea r9, [rip + W_Exit_xImageMachine_Esc_36f0643d]
    .byte 0x41,0xb8,0xf5,0x03,0x00,0x00        # mov r8d, 1013
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd5                       # call r13
.LBB14_3:
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB14_5
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x88,0x00,0x00,0x00   # add rsp, 136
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
.LBB14_5:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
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
    jne .LBB15_2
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
.LBB15_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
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

# view_to_img(hwnd, st, vp)
    .def view_to_img; .scl 3; .type 32; .endef
    .text
    .p2align 2
view_to_img:
    .seh_proc view_to_img
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x83,0x3a,0x00                  # cmp qword ptr [rdx], 0
    je .LBB17_1
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0xf3,0x0f,0x7e,0x44,0x24,0x28        # movq xmm0, qword ptr [rsp + 40]
    .byte 0xf3,0x0f,0x7e,0x4c,0x24,0x20        # movq xmm1, qword ptr [rsp + 32]
    .byte 0x66,0x0f,0xfa,0xc1                  # psubd xmm0, xmm1
    .byte 0xf3,0x0f,0xe6,0xc0                  # cvtdq2pd xmm0, xmm0
    .byte 0x66,0x48,0x0f,0x6e,0xcf             # movq xmm1, rdi
    .byte 0x66,0x0f,0x10,0x56,0x48             # movupd xmm2, xmmword ptr [rsi + 72]
    .byte 0x66,0x0f,0x28,0x1d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # movapd xmm3, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x0f,0x59,0xc3                  # mulpd xmm0, xmm3
    .byte 0x66,0x0f,0x58,0xc2                  # addpd xmm0, xmm2
    .byte 0xf3,0x0f,0xe6,0xc9                  # cvtdq2pd xmm1, xmm1
    .byte 0x66,0x0f,0x5c,0xc8                  # subpd xmm1, xmm0
    .byte 0xf2,0x0f,0x10,0x46,0x40             # movsd xmm0, qword ptr [rsi + 64]
    .byte 0x66,0x0f,0x14,0xc0                  # unpcklpd xmm0, xmm0
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x66,0x48,0x0f,0x6e,0xc1             # movq xmm0, rcx
    .byte 0xf3,0x0f,0xe6,0xd0                  # cvtdq2pd xmm2, xmm0
    .byte 0x66,0x0f,0x59,0xd3                  # mulpd xmm2, xmm3
    .byte 0x66,0x0f,0x58,0xd1                  # addpd xmm2, xmm1
    .byte 0x66,0x0f,0xe6,0xca                  # cvttpd2dq xmm1, xmm2
    .byte 0x8d,0x51,0xff                       # lea edx, [rcx - 1]
    .byte 0x66,0x0f,0x57,0xd2                  # xorpd xmm2, xmm2
    .byte 0x66,0x0f,0x28,0xd9                  # movapd xmm3, xmm1
    .byte 0x66,0x0f,0x66,0xda                  # pcmpgtd xmm3, xmm2
    .byte 0x66,0x0f,0xdb,0xd9                  # pand xmm3, xmm1
    .byte 0x66,0x0f,0x66,0xc3                  # pcmpgtd xmm0, xmm3
    .byte 0x66,0x0f,0x70,0xc0,0x50             # pshufd xmm0, xmm0, 80
    .byte 0x66,0x44,0x0f,0x50,0xc0             # movmskpd r8d, xmm0
    .byte 0x66,0x0f,0x7e,0xd8                  # movd eax, xmm3
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    .byte 0x0f,0x44,0xc2                       # cmove eax, edx
    .byte 0x48,0xc1,0xe9,0x20                  # shr rcx, 32
    .byte 0xff,0xc9                            # dec ecx
    .byte 0x66,0x0f,0x70,0xc3,0x55             # pshufd xmm0, xmm3, 85
    .byte 0x66,0x0f,0x7e,0xc2                  # movd edx, xmm0
    .byte 0x41,0xf6,0xc0,0x02                  # test r8b, 2
    .byte 0x0f,0x44,0xd1                       # cmove edx, ecx
    .byte 0x48,0xc1,0xe2,0x20                  # shl rdx, 32
    .byte 0x48,0x09,0xd0                       # or rax, rdx
    jmp .LBB17_3
.LBB17_1:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB17_3:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB17_5
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB17_5:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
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

    .section .rdata,"dr",discard,W_xImageMachineCanvasClass_d11c1c23
    .globl W_xImageMachineCanvasClass_d11c1c23
    .p2align 1, 0x0
W_xImageMachineCanvasClass_d11c1c23:
    # 'xImageMachineCanvasClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,67,97,110
    .short 118,97,115,67,108,97,115,115,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_Switch_to_Browser_Enter_da7756d6
    .globl W_Switch_to_Browser_Enter_da7756d6
    .p2align 1, 0x0
W_Switch_to_Browser_Enter_da7756d6:
    # 'Switch to Browser\tEnter'
    .short 83,119,105,116,99,104,32,116,111,32,66,114,111,119,115,101
    .short 114,9,69,110,116,101,114,0

    .section .rdata,"dr",discard,W_Open_in_Full_Screen_Enter_2176074e
    .globl W_Open_in_Full_Screen_Enter_2176074e
    .p2align 1, 0x0
W_Open_in_Full_Screen_Enter_2176074e:
    # 'Open in Full Screen\tEnter'
    .short 79,112,101,110,32,105,110,32,70,117,108,108,32,83,99,114
    .short 101,101,110,9,69,110,116,101,114,0

    .section .rdata,"dr",discard,W_Copy_Image_Ctrl_C_9f831ca0
    .globl W_Copy_Image_Ctrl_C_9f831ca0
    .p2align 1, 0x0
W_Copy_Image_Ctrl_C_9f831ca0:
    # 'Copy Image\tCtrl+C'
    .short 67,111,112,121,32,73,109,97,103,101,9,67,116,114,108,43
    .short 67,0

    .section .rdata,"dr",discard,W_Copy_File_Ctrl_Shift_C_3f036411
    .globl W_Copy_File_Ctrl_Shift_C_3f036411
    .p2align 1, 0x0
W_Copy_File_Ctrl_Shift_C_3f036411:
    # 'Copy File\tCtrl+Shift+C'
    .short 67,111,112,121,32,70,105,108,101,9,67,116,114,108,43,83
    .short 104,105,102,116,43,67,0

    .section .rdata,"dr",discard,W_Copy_File_Path_49ed6c05
    .globl W_Copy_File_Path_49ed6c05
    .p2align 1, 0x0
W_Copy_File_Path_49ed6c05:
    # 'Copy File Path'
    .short 67,111,112,121,32,70,105,108,101,32,80,97,116,104,0

    .section .rdata,"dr",discard,W_Save_Ctrl_S_a4147aaf
    .globl W_Save_Ctrl_S_a4147aaf
    .p2align 1, 0x0
W_Save_Ctrl_S_a4147aaf:
    # 'Save\tCtrl+S'
    .short 83,97,118,101,9,67,116,114,108,43,83,0

    .section .rdata,"dr",discard,W_Save_As_Ctrl_Shift_S_b7947a12
    .globl W_Save_As_Ctrl_Shift_S_b7947a12
    .p2align 1, 0x0
W_Save_As_Ctrl_Shift_S_b7947a12:
    # 'Save As...\tCtrl+Shift+S'
    .short 83,97,118,101,32,65,115,46,46,46,9,67,116,114,108,43
    .short 83,104,105,102,116,43,83,0

    .section .rdata,"dr",discard,W_Copy_to_Folder_C_3dc8cb51
    .globl W_Copy_to_Folder_C_3dc8cb51
    .p2align 1, 0x0
W_Copy_to_Folder_C_3dc8cb51:
    # 'Copy to Folder...\tC'
    .short 67,111,112,121,32,116,111,32,70,111,108,100,101,114,46,46
    .short 46,9,67,0

    .section .rdata,"dr",discard,W_Move_to_Folder_M_15f86608
    .globl W_Move_to_Folder_M_15f86608
    .p2align 1, 0x0
W_Move_to_Folder_M_15f86608:
    # 'Move to Folder...\tM'
    .short 77,111,118,101,32,116,111,32,70,111,108,100,101,114,46,46
    .short 46,9,77,0

    .section .rdata,"dr",discard,W_Rename_F2_d1627b5c
    .globl W_Rename_F2_d1627b5c
    .p2align 1, 0x0
W_Rename_F2_d1627b5c:
    # 'Rename...\tF2'
    .short 82,101,110,97,109,101,46,46,46,9,70,50,0

    .section .rdata,"dr",discard,W_Delete_Del_bc02cc77
    .globl W_Delete_Del_bc02cc77
    .p2align 1, 0x0
W_Delete_Del_bc02cc77:
    # 'Delete\tDel'
    .short 68,101,108,101,116,101,9,68,101,108,0

    .section .rdata,"dr",discard,W_Print_Ctrl_P_032b462c
    .globl W_Print_Ctrl_P_032b462c
    .p2align 1, 0x0
W_Print_Ctrl_P_032b462c:
    # 'Print...\tCtrl+P'
    .short 80,114,105,110,116,46,46,46,9,67,116,114,108,43,80,0

    .section .rdata,"dr",discard,W_Email_8df34847
    .globl W_Email_8df34847
    .p2align 1, 0x0
W_Email_8df34847:
    # 'Email...'
    .short 69,109,97,105,108,46,46,46,0

    .section .rdata,"dr",discard,W_Open_in_Explorer_W_aa2980b7
    .globl W_Open_in_Explorer_W_aa2980b7
    .p2align 1, 0x0
W_Open_in_Explorer_W_aa2980b7:
    # 'Open in Explorer\tW'
    .short 79,112,101,110,32,105,110,32,69,120,112,108,111,114,101,114
    .short 9,87,0

    .section .rdata,"dr",discard,W_File_89fa1533
    .globl W_File_89fa1533
    .p2align 1, 0x0
W_File_89fa1533:
    # 'File'
    .short 70,105,108,101,0

    .section .rdata,"dr",discard,W_Undo_Ctrl_Z_d1785b0c
    .globl W_Undo_Ctrl_Z_d1785b0c
    .p2align 1, 0x0
W_Undo_Ctrl_Z_d1785b0c:
    # 'Undo\tCtrl+Z'
    .short 85,110,100,111,9,67,116,114,108,43,90,0

    .section .rdata,"dr",discard,W_Redo_Ctrl_Y_fc706204
    .globl W_Redo_Ctrl_Y_fc706204
    .p2align 1, 0x0
W_Redo_Ctrl_Y_fc706204:
    # 'Redo\tCtrl+Y'
    .short 82,101,100,111,9,67,116,114,108,43,89,0

    .section .rdata,"dr",discard,W_Rotate_Left_90_L_6a55f7dc
    .globl W_Rotate_Left_90_L_6a55f7dc
    .p2align 1, 0x0
W_Rotate_Left_90_L_6a55f7dc:
    # 'Rotate Left 90\tL'
    .short 82,111,116,97,116,101,32,76,101,102,116,32,57,48,9,76
    .short 0

    .section .rdata,"dr",discard,W_Rotate_Right_90_R_18051f6b
    .globl W_Rotate_Right_90_R_18051f6b
    .p2align 1, 0x0
W_Rotate_Right_90_R_18051f6b:
    # 'Rotate Right 90\tR'
    .short 82,111,116,97,116,101,32,82,105,103,104,116,32,57,48,9
    .short 82,0

    .section .rdata,"dr",discard,W_Rotate_180_681a440f
    .globl W_Rotate_180_681a440f
    .p2align 1, 0x0
W_Rotate_180_681a440f:
    # 'Rotate 180'
    .short 82,111,116,97,116,101,32,49,56,48,0

    .section .rdata,"dr",discard,W_Flip_Horizontal_H_238e6873
    .globl W_Flip_Horizontal_H_238e6873
    .p2align 1, 0x0
W_Flip_Horizontal_H_238e6873:
    # 'Flip Horizontal\tH'
    .short 70,108,105,112,32,72,111,114,105,122,111,110,116,97,108,9
    .short 72,0

    .section .rdata,"dr",discard,W_Flip_Vertical_V_3736b814
    .globl W_Flip_Vertical_V_3736b814
    .p2align 1, 0x0
W_Flip_Vertical_V_3736b814:
    # 'Flip Vertical\tV'
    .short 70,108,105,112,32,86,101,114,116,105,99,97,108,9,86,0

    .section .rdata,"dr",discard,W_Resize_Resample_Ctrl_R_6199b96d
    .globl W_Resize_Resample_Ctrl_R_6199b96d
    .p2align 1, 0x0
W_Resize_Resample_Ctrl_R_6199b96d:
    # 'Resize / Resample...\tCtrl+R'
    .short 82,101,115,105,122,101,32,47,32,82,101,115,97,109,112,108
    .short 101,46,46,46,9,67,116,114,108,43,82,0

    .section .rdata,"dr",discard,W_Crop_Board_X_658c9029
    .globl W_Crop_Board_X_658c9029
    .p2align 1, 0x0
W_Crop_Board_X_658c9029:
    # 'Crop Board...\tX'
    .short 67,114,111,112,32,66,111,97,114,100,46,46,46,9,88,0

    .section .rdata,"dr",discard,W_Draw_Board_Ctrl_D_9acaae8c
    .globl W_Draw_Board_Ctrl_D_9acaae8c
    .p2align 1, 0x0
W_Draw_Board_Ctrl_D_9acaae8c:
    # 'Draw Board...\tCtrl+D'
    .short 68,114,97,119,32,66,111,97,114,100,46,46,46,9,67,116
    .short 114,108,43,68,0

    .section .rdata,"dr",discard,W_Clone_Stamp_Tool_faaf639a
    .globl W_Clone_Stamp_Tool_faaf639a
    .p2align 1, 0x0
W_Clone_Stamp_Tool_faaf639a:
    # 'Clone Stamp Tool'
    .short 67,108,111,110,101,32,83,116,97,109,112,32,84,111,111,108
    .short 0

    .section .rdata,"dr",discard,W_Healing_Brush_Tool_a68d8c49
    .globl W_Healing_Brush_Tool_a68d8c49
    .p2align 1, 0x0
W_Healing_Brush_Tool_a68d8c49:
    # 'Healing Brush Tool'
    .short 72,101,97,108,105,110,103,32,66,114,117,115,104,32,84,111
    .short 111,108,0

    .section .rdata,"dr",discard,W_Red_Eye_Removal_e63ed68d
    .globl W_Red_Eye_Removal_e63ed68d
    .p2align 1, 0x0
W_Red_Eye_Removal_e63ed68d:
    # 'Red-Eye Removal'
    .short 82,101,100,45,69,121,101,32,82,101,109,111,118,97,108,0

    .section .rdata,"dr",discard,W_Pointer_Magnifier_17f82a4a
    .globl W_Pointer_Magnifier_17f82a4a
    .p2align 1, 0x0
W_Pointer_Magnifier_17f82a4a:
    # 'Pointer / Magnifier'
    .short 80,111,105,110,116,101,114,32,47,32,77,97,103,110,105,102
    .short 105,101,114,0

    .section .rdata,"dr",discard,W_Edit_with_External_Program_E_b658c02e
    .globl W_Edit_with_External_Program_E_b658c02e
    .p2align 1, 0x0
W_Edit_with_External_Program_E_b658c02e:
    # 'Edit with External Program\tE'
    .short 69,100,105,116,32,119,105,116,104,32,69,120,116,101,114,110
    .short 97,108,32,80,114,111,103,114,97,109,9,69,0

    .section .rdata,"dr",discard,W_Edit_d1c7fb4f
    .globl W_Edit_d1c7fb4f
    .p2align 1, 0x0
W_Edit_d1c7fb4f:
    # 'Edit'
    .short 69,100,105,116,0

    .section .rdata,"dr",discard,W_Adjust_Lighting_72d88f8a
    .globl W_Adjust_Lighting_72d88f8a
    .p2align 1, 0x0
W_Adjust_Lighting_72d88f8a:
    # 'Adjust Lighting...'
    .short 65,100,106,117,115,116,32,76,105,103,104,116,105,110,103,46
    .short 46,46,0

    .section .rdata,"dr",discard,W_Adjust_Colors_03bfe399
    .globl W_Adjust_Colors_03bfe399
    .p2align 1, 0x0
W_Adjust_Colors_03bfe399:
    # 'Adjust Colors...'
    .short 65,100,106,117,115,116,32,67,111,108,111,114,115,46,46,46
    .short 0

    .section .rdata,"dr",discard,W_Adjust_Levels_1eeb1b97
    .globl W_Adjust_Levels_1eeb1b97
    .p2align 1, 0x0
W_Adjust_Levels_1eeb1b97:
    # 'Adjust Levels...'
    .short 65,100,106,117,115,116,32,76,101,118,101,108,115,46,46,46
    .short 0

    .section .rdata,"dr",discard,W_Adjust_Curves_2ae6fc21
    .globl W_Adjust_Curves_2ae6fc21
    .p2align 1, 0x0
W_Adjust_Curves_2ae6fc21:
    # 'Adjust Curves...'
    .short 65,100,106,117,115,116,32,67,117,114,118,101,115,46,46,46
    .short 0

    .section .rdata,"dr",discard,W_Grayscale_16c7af6e
    .globl W_Grayscale_16c7af6e
    .p2align 1, 0x0
W_Grayscale_16c7af6e:
    # 'Grayscale'
    .short 71,114,97,121,115,99,97,108,101,0

    .section .rdata,"dr",discard,W_Sepia_947274e2
    .globl W_Sepia_947274e2
    .p2align 1, 0x0
W_Sepia_947274e2:
    # 'Sepia'
    .short 83,101,112,105,97,0

    .section .rdata,"dr",discard,W_Negative_ceab2516
    .globl W_Negative_ceab2516
    .p2align 1, 0x0
W_Negative_ceab2516:
    # 'Negative'
    .short 78,101,103,97,116,105,118,101,0

    .section .rdata,"dr",discard,W_Auto_Color_Level_e5b791fa
    .globl W_Auto_Color_Level_e5b791fa
    .p2align 1, 0x0
W_Auto_Color_Level_e5b791fa:
    # 'Auto Color Level'
    .short 65,117,116,111,32,67,111,108,111,114,32,76,101,118,101,108
    .short 0

    .section .rdata,"dr",discard,W_Auto_Contrast_90d8daa3
    .globl W_Auto_Contrast_90d8daa3
    .p2align 1, 0x0
W_Auto_Contrast_90d8daa3:
    # 'Auto Contrast'
    .short 65,117,116,111,32,67,111,110,116,114,97,115,116,0

    .section .rdata,"dr",discard,W_Colors_4afd3ab1
    .globl W_Colors_4afd3ab1
    .p2align 1, 0x0
W_Colors_4afd3ab1:
    # 'Colors'
    .short 67,111,108,111,114,115,0

    .section .rdata,"dr",discard,W_Sharpen_Blur_e5519506
    .globl W_Sharpen_Blur_e5519506
    .p2align 1, 0x0
W_Sharpen_Blur_e5519506:
    # 'Sharpen / Blur...'
    .short 83,104,97,114,112,101,110,32,47,32,66,108,117,114,46,46
    .short 46,0

    .section .rdata,"dr",discard,W_Drop_Shadow_d9f1d941
    .globl W_Drop_Shadow_d9f1d941
    .p2align 1, 0x0
W_Drop_Shadow_d9f1d941:
    # 'Drop Shadow...'
    .short 68,114,111,112,32,83,104,97,100,111,119,46,46,46,0

    .section .rdata,"dr",discard,W_Framing_Mat_Border_a18213e3
    .globl W_Framing_Mat_Border_a18213e3
    .p2align 1, 0x0
W_Framing_Mat_Border_a18213e3:
    # 'Framing / Mat Border...'
    .short 70,114,97,109,105,110,103,32,47,32,77,97,116,32,66,111
    .short 114,100,101,114,46,46,46,0

    .section .rdata,"dr",discard,W_Bump_Map_Relief_b93b604f
    .globl W_Bump_Map_Relief_b93b604f
    .p2align 1, 0x0
W_Bump_Map_Relief_b93b604f:
    # 'Bump Map (Relief)...'
    .short 66,117,109,112,32,77,97,112,32,40,82,101,108,105,101,102
    .short 41,46,46,46,0

    .section .rdata,"dr",discard,W_Pencil_Sketch_fb9f333e
    .globl W_Pencil_Sketch_fb9f333e
    .p2align 1, 0x0
W_Pencil_Sketch_fb9f333e:
    # 'Pencil Sketch...'
    .short 80,101,110,99,105,108,32,83,107,101,116,99,104,46,46,46
    .short 0

    .section .rdata,"dr",discard,W_Oil_Painting_59da1417
    .globl W_Oil_Painting_59da1417
    .p2align 1, 0x0
W_Oil_Painting_59da1417:
    # 'Oil Painting...'
    .short 79,105,108,32,80,97,105,110,116,105,110,103,46,46,46,0

    .section .rdata,"dr",discard,W_Lens_Spherize_69547359
    .globl W_Lens_Spherize_69547359
    .p2align 1, 0x0
W_Lens_Spherize_69547359:
    # 'Lens / Spherize...'
    .short 76,101,110,115,32,47,32,83,112,104,101,114,105,122,101,46
    .short 46,46,0

    .section .rdata,"dr",discard,W_Effects_335ef9c4
    .globl W_Effects_335ef9c4
    .p2align 1, 0x0
W_Effects_335ef9c4:
    # 'Effects'
    .short 69,102,102,101,99,116,115,0

    .section .rdata,"dr",discard,W_Actual_Size_100_1c8678ee
    .globl W_Actual_Size_100_1c8678ee
    .p2align 1, 0x0
W_Actual_Size_100_1c8678ee:
    # 'Actual Size (100%)'
    .short 65,99,116,117,97,108,32,83,105,122,101,32,40,49,48,48
    .short 37,41,0

    .section .rdata,"dr",discard,W_Best_Fit_3ac52a29
    .globl W_Best_Fit_3ac52a29
    .p2align 1, 0x0
W_Best_Fit_3ac52a29:
    # 'Best Fit'
    .short 66,101,115,116,32,70,105,116,0

    .section .rdata,"dr",discard,W_Zoom_In_c124144c
    .globl W_Zoom_In_c124144c
    .p2align 1, 0x0
W_Zoom_In_c124144c:
    # 'Zoom In\t+'
    .short 90,111,111,109,32,73,110,9,43,0

    .section .rdata,"dr",discard,W_Zoom_Out_bf47db2a
    .globl W_Zoom_Out_bf47db2a
    .p2align 1, 0x0
W_Zoom_Out_bf47db2a:
    # 'Zoom Out\t-'
    .short 90,111,111,109,32,79,117,116,9,45,0

    .section .rdata,"dr",discard,W_Previous_Image_Left_53abadba
    .globl W_Previous_Image_Left_53abadba
    .p2align 1, 0x0
W_Previous_Image_Left_53abadba:
    # 'Previous Image\tLeft'
    .short 80,114,101,118,105,111,117,115,32,73,109,97,103,101,9,76
    .short 101,102,116,0

    .section .rdata,"dr",discard,W_Next_Image_Right_36ad8315
    .globl W_Next_Image_Right_36ad8315
    .p2align 1, 0x0
W_Next_Image_Right_36ad8315:
    # 'Next Image\tRight'
    .short 78,101,120,116,32,73,109,97,103,101,9,82,105,103,104,116
    .short 0

    .section .rdata,"dr",discard,W_Slideshow_S_f8116aa1
    .globl W_Slideshow_S_f8116aa1
    .p2align 1, 0x0
W_Slideshow_S_f8116aa1:
    # 'Slideshow...\tS'
    .short 83,108,105,100,101,115,104,111,119,46,46,46,9,83,0

    .section .rdata,"dr",discard,W_View_e4e29180
    .globl W_View_e4e29180
    .p2align 1, 0x0
W_View_e4e29180:
    # 'View'
    .short 86,105,101,119,0

    .section .rdata,"dr",discard,W_Fill_59a9d646
    .globl W_Fill_59a9d646
    .p2align 1, 0x0
W_Fill_59a9d646:
    # 'Fill'
    .short 70,105,108,108,0

    .section .rdata,"dr",discard,W_Fit_4edfac21
    .globl W_Fit_4edfac21
    .p2align 1, 0x0
W_Fit_4edfac21:
    # 'Fit'
    .short 70,105,116,0

    .section .rdata,"dr",discard,W_Center_117f1f9c
    .globl W_Center_117f1f9c
    .p2align 1, 0x0
W_Center_117f1f9c:
    # 'Center'
    .short 67,101,110,116,101,114,0

    .section .rdata,"dr",discard,W_Wallpaper_35a15b1d
    .globl W_Wallpaper_35a15b1d
    .p2align 1, 0x0
W_Wallpaper_35a15b1d:
    # 'Wallpaper'
    .short 87,97,108,108,112,97,112,101,114,0

    .section .rdata,"dr",discard,W_Tag_Untag_3f386455
    .globl W_Tag_Untag_3f386455
    .p2align 1, 0x0
W_Tag_Untag_3f386455:
    # 'Tag / Untag\t\\'
    .short 84,97,103,32,47,32,85,110,116,97,103,9,92,0

    .section .rdata,"dr",discard,W_Clear_0_a78d815b
    .globl W_Clear_0_a78d815b
    .p2align 1, 0x0
W_Clear_0_a78d815b:
    # 'Clear (0)'
    .short 67,108,101,97,114,32,40,48,41,0

    .section .rdata,"dr",discard,W_Star_8d6df888
    .globl W_Star_8d6df888
    .p2align 1, 0x0
W_Star_8d6df888:
    # 'Star'
    .short 83,116,97,114,0

    .section .rdata,"dr",discard,W_Stars_cffb97c9
    .globl W_Stars_cffb97c9
    .p2align 1, 0x0
W_Stars_cffb97c9:
    # 'Stars'
    .short 83,116,97,114,115,0

    .section .rdata,"dr",discard,W_d_s_a2d3653c
    .globl W_d_s_a2d3653c
    .p2align 1, 0x0
W_d_s_a2d3653c:
    # '%d %s'
    .short 37,100,32,37,115,0

    .section .rdata,"dr",discard,W_Rating_1d88b3a7
    .globl W_Rating_1d88b3a7
    .p2align 1, 0x0
W_Rating_1d88b3a7:
    # 'Rating'
    .short 82,97,116,105,110,103,0

    .section .rdata,"dr",discard,W_File_Properties_EXIF_D_4092acab
    .globl W_File_Properties_EXIF_D_4092acab
    .p2align 1, 0x0
W_File_Properties_EXIF_D_4092acab:
    # 'File Properties / EXIF...\tD'
    .short 70,105,108,101,32,80,114,111,112,101,114,116,105,101,115,32
    .short 47,32,69,88,73,70,46,46,46,9,68,0

    .section .rdata,"dr",discard,W_Exit_xImageMachine_Esc_36f0643d
    .globl W_Exit_xImageMachine_Esc_36f0643d
    .p2align 1, 0x0
W_Exit_xImageMachine_Esc_36f0643d:
    # 'Exit xImageMachine\tEsc'
    .short 69,120,105,116,32,120,73,109,97,103,101,77,97,99,104,105
    .short 110,101,9,69,115,99,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_1fx_d816c6f9
    .globl W_1fx_d816c6f9
    .p2align 1, 0x0
W_1fx_d816c6f9:
    # '%.1fx'
    .short 37,46,49,102,120,0

    .section .rdata,"dr",discard,W_No_image_selected_55d08ab2
    .globl W_No_image_selected_55d08ab2
    .p2align 1, 0x0
W_No_image_selected_55d08ab2:
    # 'No image selected'
    .short 78,111,32,105,109,97,103,101,32,115,101,108,101,99,116,101
    .short 100,0
    .globl _fltused
