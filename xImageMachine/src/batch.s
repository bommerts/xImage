# xImageMachine | Windows x64
# Batch conversion, renaming, contact sheets, montage and wallpaper.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "batch.s"

# xbatch_expand_template(tmpl, file_path, seq, out_stem, cap)
    .def xbatch_expand_template; .scl 2; .type 32; .endef
    .text
    .globl xbatch_expand_template
    .p2align 2
xbatch_expand_template:
    .seh_proc xbatch_expand_template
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
    .byte 0x48,0x81,0xec,0x88,0x04,0x00,0x00   # sub rsp, 1160
    .seh_stackalloc 1160
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x44,0x89,0x44,0x24,0x38             # mov dword ptr [rsp + 56], r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x4c,0x8b,0xac,0x24,0xf0,0x04,0x00,0x00 # mov r13, qword ptr [rsp + 1264]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x80,0x04,0x00,0x00 # mov qword ptr [rsp + 1152], rax
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x4c,0x8d,0x05 ; .long W_image_8d9f9375-.-4 # lea r8, [rip + W_image_8d9f9375]
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x4c,0x8d,0xbc,0x24,0x78,0x02,0x00,0x00 # lea r15, [rsp + 632]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_PathRemoveExtensionW-.-4 # call qword ptr [rip + __imp_PathRemoveExtensionW]
    .byte 0x4c,0x8d,0x44,0x24,0x3c             # lea r8, [rsp + 60]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesExW-.-4 # call qword ptr [rip + __imp_GetFileAttributesExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_2
    .byte 0x48,0x8d,0x4c,0x24,0x50             # lea rcx, [rsp + 80]
    .byte 0x4c,0x8d,0x74,0x24,0x70             # lea r14, [rsp + 112]
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_FileTimeToLocalFileTime-.-4 # call qword ptr [rip + __imp_FileTimeToLocalFileTime]
    .byte 0x48,0x8d,0x54,0x24,0x60             # lea rdx, [rsp + 96]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_FileTimeToSystemTime-.-4 # call qword ptr [rip + __imp_FileTimeToSystemTime]
    jmp .LBB0_3
.LBB0_2:
    .byte 0x48,0x8d,0x4c,0x24,0x60             # lea rcx, [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_GetLocalTime-.-4 # call qword ptr [rip + __imp_GetLocalTime]
.LBB0_3:
    .byte 0x0f,0xb7,0x07                       # movzx eax, word ptr [rdi]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x49,0x83,0xfd,0x02                  # cmp r13, 2
    .byte 0x0f,0x92,0xc2                       # setb dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_4
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x4c,0x8d,0x74,0x24,0x70             # lea r14, [rsp + 112]
    .byte 0x48,0x89,0xfb                       # mov rbx, rdi
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB0_8:  # loop
    .byte 0x66,0x83,0xf8,0x24                  # cmp ax, 36
    je .LBB0_15
    .byte 0x0f,0xb7,0xc8                       # movzx ecx, ax
    .byte 0x83,0xf9,0x23                       # cmp ecx, 35
    jne .LBB0_31
    .byte 0x48,0x8d,0x47,0x02                  # lea rax, [rdi + 2]
    .byte 0x48,0x8d,0x04,0x68                  # lea rax, [rax + 2*rbp]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB0_11:                               .byte 0x66,0x42,0x83,0x3c,0x60,0x23        # cmp word ptr [rax + 2*r12], 35
    .byte 0x4d,0x8d,0x64,0x24,0x01             # lea r12, [r12 + 1]
    je .LBB0_11
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x44,0x89,0x64,0x24,0x20             # mov dword ptr [rsp + 32], r12d
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_0_d_1a54950c-.-4 # lea r9, [rip + W_0_d_1a54950c]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0xb7,0x44,0x24,0x70             # movzx eax, word ptr [rsp + 112]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB0_14
    .byte 0x4d,0x8d,0x47,0x01                  # lea r8, [r15 + 1]
    .byte 0x48,0x8d,0x4c,0x24,0x72             # lea rcx, [rsp + 114]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x4d,0x39,0xe8                       # cmp r8, r13
    jae .LBB0_14
.LBB0_29:                               .byte 0x66,0x89,0x04,0x56                  # mov word ptr [rsi + 2*rdx], ax
    .byte 0x0f,0xb7,0x01                       # movzx eax, word ptr [rcx]
    .byte 0x4c,0x8d,0x7a,0x01                  # lea r15, [rdx + 1]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB0_14
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x48,0x83,0xc1,0x02                  # add rcx, 2
    .byte 0x4c,0x39,0xea                       # cmp rdx, r13
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    jb .LBB0_29
.LBB0_14:
    .byte 0x4c,0x01,0xe5                       # add rbp, r12
    jmp .LBB0_32
.LBB0_15:
    .byte 0x0f,0xb7,0x4b,0x02                  # movzx ecx, word ptr [rbx + 2]
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB0_31
    .byte 0xe8 ; .long towupper-.-4            # call towupper
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0x0f,0xb7,0xc4                  # movzx eax, r12w
    .byte 0x83,0xc0,0xbc                       # add eax, -68
    .byte 0x83,0xf8,0x15                       # cmp eax, 21
    ja .LBB0_23
    .byte 0x48,0x8d,0x0d ; .long .LJTI0_0-.-4  # lea rcx, [rip + .LJTI0_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB0_22:
    .byte 0x0f,0xb7,0x44,0x24,0x66             # movzx eax, word ptr [rsp + 102]
    jmp .LBB0_21
.LBB0_31:
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x66,0x42,0x89,0x04,0x7e             # mov word ptr [rsi + 2*r15], ax
    .byte 0x49,0x89,0xd7                       # mov r15, rdx
    jmp .LBB0_32
.LBB0_18:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x8d,0x84,0x24,0x78,0x02,0x00,0x00 # lea r8, [rsp + 632]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB0_24
.LBB0_20:
    .byte 0x0f,0xb7,0x44,0x24,0x62             # movzx eax, word ptr [rsp + 98]
.LBB0_21:
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_02d_9f245e26-.-4 # lea r9, [rip + W_02d_9f245e26]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    jmp .LBB0_24
.LBB0_19:
    .byte 0x0f,0xb7,0x44,0x24,0x60             # movzx eax, word ptr [rsp + 96]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_04d_c72d5e14-.-4 # lea r9, [rip + W_04d_c72d5e14]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    jmp .LBB0_24
.LBB0_23:
    .byte 0x8b,0x03                            # mov eax, dword ptr [rbx]
    .byte 0x89,0x44,0x24,0x70                  # mov dword ptr [rsp + 112], eax
    .byte 0x66,0xc7,0x44,0x24,0x74,0x00,0x00   # mov word ptr [rsp + 116], 0
.LBB0_24:
    .byte 0x0f,0xb7,0x44,0x24,0x70             # movzx eax, word ptr [rsp + 112]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB0_26
    .byte 0x4d,0x8d,0x47,0x01                  # lea r8, [r15 + 1]
    .byte 0x48,0x8d,0x4c,0x24,0x72             # lea rcx, [rsp + 114]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x4d,0x39,0xe8                       # cmp r8, r13
    jae .LBB0_26
.LBB0_27:                               .byte 0x66,0x89,0x04,0x56                  # mov word ptr [rsi + 2*rdx], ax
    .byte 0x0f,0xb7,0x01                       # movzx eax, word ptr [rcx]
    .byte 0x4c,0x8d,0x7a,0x01                  # lea r15, [rdx + 1]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB0_26
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x48,0x83,0xc1,0x02                  # add rcx, 2
    .byte 0x4c,0x39,0xea                       # cmp rdx, r13
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    jb .LBB0_27
.LBB0_26:
    .byte 0x48,0x83,0xc5,0x02                  # add rbp, 2
.LBB0_32:
    .byte 0x0f,0xb7,0x04,0x6f                  # movzx eax, word ptr [rdi + 2*rbp]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB0_5
    .byte 0x48,0x8d,0x1c,0x6f                  # lea rbx, [rdi + 2*rbp]
    .byte 0x49,0x8d,0x57,0x01                  # lea rdx, [r15 + 1]
    .byte 0x4c,0x39,0xea                       # cmp rdx, r13
    jb .LBB0_8
    jmp .LBB0_5
.LBB0_4:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB0_5:
    .byte 0x66,0x42,0xc7,0x04,0x7e,0x00,0x00   # mov word ptr [rsi + 2*r15], 0
    .byte 0x48,0x8b,0x84,0x24,0x80,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1152]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB0_34
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x88,0x04,0x00,0x00   # add rsp, 1160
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
.LBB0_34:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1152]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI0_0:
    .long .LBB0_22-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_20-.LJTI0_0
    .long .LBB0_18-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_23-.LJTI0_0
    .long .LBB0_19-.LJTI0_0
    .text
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
    jne .LBB1_2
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
.LBB1_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xbatch_convert(files, count, opts, out_failed)
    .def xbatch_convert; .scl 2; .type 32; .endef
    .text
    .globl xbatch_convert
    .p2align 2
xbatch_convert:
    .seh_proc xbatch_convert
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
    .byte 0x48,0x81,0xec,0x68,0x04,0x00,0x00   # sub rsp, 1128
    .seh_stackalloc 1128
    .seh_endprologue
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x04,0x00,0x00 # mov qword ptr [rsp + 1120], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x84,0xca                            # test dl, cl
    je .LBB2_1
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x4c,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], r9
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x89,0xf5                            # mov ebp, esi
    .byte 0x4c,0x8d,0xa4,0x24,0x58,0x02,0x00,0x00 # lea r12, [rsp + 600]
    .byte 0x48,0x8d,0x74,0x24,0x50             # lea rsi, [rsp + 80]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0xc7,0x44,0x24,0x44,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 68], 0
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    jmp .LBB2_3
.LBB2_4:
    .byte 0x41,0xff,0xc5                       # inc r13d
.LBB2_44:
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x4c,0x39,0xfd                       # cmp rbp, r15
    je .LBB2_45
.LBB2_3:  # inner loop
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x4a,0x8b,0x0c,0xfb                  # mov rcx, qword ptr [rbx + 8*r15]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_4
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x8b,0x87,0x40,0x02,0x00,0x00        # mov eax, dword ptr [rdi + 576]
    .byte 0x69,0xc8,0xa5,0x4f,0xfa,0xa4        # imul ecx, eax, -1527099483
    .byte 0x81,0xc1,0x80,0x2d,0xd8,0x02        # add ecx, 47721856
    .byte 0xc1,0xc9,0x03                       # ror ecx, 3
    .byte 0x81,0xf9,0x61,0x0b,0xb6,0x00        # cmp ecx, 11930465
    jb .LBB2_9
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x48,0x69,0xd1,0xb7,0x60,0x0b,0xb6   # imul rdx, rcx, -1240768329
    .byte 0x48,0xc1,0xea,0x20                  # shr rdx, 32
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0x89,0xd0                            # mov eax, edx
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0xc1,0xfa,0x06                       # sar edx, 6
    .byte 0x89,0xd1                            # mov ecx, edx
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0x8d,0x44,0x01,0x03                  # lea eax, [rcx + rax + 3]
    .byte 0x0f,0x49,0xc2                       # cmovns eax, edx
    .byte 0x83,0xe0,0xfc                       # and eax, -4
    .byte 0x29,0xc2                            # sub edx, eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    # kill: def $edx killed $edx killed $rdx
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_8
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
.LBB2_8:
    .byte 0x48,0x8d,0x74,0x24,0x50             # lea rsi, [rsp + 80]
.LBB2_9:
    .byte 0x80,0xbf,0x2d,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 557], 1
    jne .LBB2_20
    .byte 0x8b,0x97,0x30,0x02,0x00,0x00        # mov edx, dword ptr [rdi + 560]
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB2_20
    .byte 0x44,0x8b,0x87,0x34,0x02,0x00,0x00   # mov r8d, dword ptr [rdi + 564]
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB2_20
    .byte 0x80,0xbf,0x38,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 568], 1
    jne .LBB2_17
    .byte 0xf2,0x0f,0x2a,0xd2                  # cvtsi2sd xmm2, edx
    .byte 0xf2,0x41,0x0f,0x2a,0xc0             # cvtsi2sd xmm0, r8d
    .byte 0x66,0x0f,0x14,0xd0                  # unpcklpd xmm2, xmm0
    .byte 0xf3,0x41,0x0f,0xe6,0x06             # cvtdq2pd xmm0, qword ptr [r14]
    .byte 0x66,0x0f,0x5e,0xd0                  # divpd xmm2, xmm0
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0x66,0x0f,0x15,0xca                  # unpckhpd xmm1, xmm2
    .byte 0xf2,0x0f,0x5d,0xca                  # minsd xmm1, xmm2
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0xf2,0x0f,0x59,0xd0                  # mulsd xmm2, xmm0
    .byte 0xf2,0x0f,0x2c,0xd2                  # cvttsd2si edx, xmm2
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    jge .LBB2_15
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
.LBB2_15:
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x44,0x0f,0x2c,0xc1             # cvttsd2si r8d, xmm1
    .byte 0x41,0x83,0xf8,0x02                  # cmp r8d, 2
    jge .LBB2_17
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
.LBB2_17:
    .byte 0x44,0x8b,0x8f,0x3c,0x02,0x00,0x00   # mov r9d, dword ptr [rdi + 572]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_19
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
.LBB2_19:
    .byte 0x48,0x8d,0x74,0x24,0x50             # lea rsi, [rsp + 80]
.LBB2_20:
    .byte 0x80,0xbf,0x44,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 580], 1
    jne .LBB2_22
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB2_24
.LBB2_22:
    .byte 0x80,0xbf,0x45,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 581], 1
    jne .LBB2_27
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
.LBB2_24:
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_26
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
.LBB2_26:
    .byte 0x48,0x8d,0x74,0x24,0x50             # lea rsi, [rsp + 80]
.LBB2_27:
    .byte 0x80,0xbf,0x46,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 582], 1
    jne .LBB2_34
    .byte 0x48,0x8d,0x87,0x48,0x02,0x00,0x00   # lea rax, [rdi + 584]
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    je .LBB2_34
    .byte 0x41,0xb8,0x30,0x01,0x00,0x00        # mov r8d, 304
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xc7,0x84,0x24,0x58,0x02,0x00,0x00,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 600], 5
    .byte 0x49,0x63,0x06                       # movsxd rax, dword ptr [r14]
    .byte 0x48,0x69,0xc0,0x1f,0x85,0xeb,0x51   # imul rax, rax, 1374389535
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xf9,0x23                  # sar rcx, 35
    .byte 0x48,0xc1,0xe8,0x3f                  # shr rax, 63
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x83,0xc0,0x08                       # add eax, 8
    .byte 0x89,0x84,0x24,0x5c,0x02,0x00,0x00   # mov dword ptr [rsp + 604], eax
    .byte 0x49,0x63,0x46,0x04                  # movsxd rax, dword ptr [r14 + 4]
    .byte 0x48,0x69,0xc8,0x55,0x55,0x55,0xd5   # imul rcx, rax, -715827883
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0x48,0xc1,0xea,0x3f                  # shr rdx, 63
    .byte 0x48,0xc1,0xf9,0x21                  # sar rcx, 33
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x83,0xc0,0xe8                       # add eax, -24
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    jge .LBB2_31
    .byte 0xb8,0x08,0x00,0x00,0x00             # mov eax, 8
.LBB2_31:
    .byte 0x89,0x84,0x24,0x60,0x02,0x00,0x00   # mov dword ptr [rsp + 608], eax
    .byte 0xc7,0x84,0x24,0x6c,0x02,0x00,0x00,0xff,0xff,0xff,0x00 # mov dword ptr [rsp + 620], 16777215
    .byte 0xc6,0x84,0x24,0x74,0x02,0x00,0x00,0x01 # mov byte ptr [rsp + 628], 1
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x48,0x8d,0x8c,0x24,0x76,0x02,0x00,0x00 # lea rcx, [rsp + 630]
    .byte 0x4c,0x8d,0x87,0x48,0x02,0x00,0x00   # lea r8, [rdi + 584]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xe8 ; .long xedit_render_annotations-.-4 # call xedit_render_annotations
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_33
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
.LBB2_33:
    .byte 0x48,0x8d,0x74,0x24,0x50             # lea rsi, [rsp + 80]
.LBB2_34:
    .byte 0x4a,0x8b,0x0c,0xfb                  # mov rcx, qword ptr [rbx + 8*r15]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x8d,0x05 ; .long W_image_8d9f9375-.-4 # lea r8, [rip + W_image_8d9f9375]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_36
    .byte 0x49,0x89,0xc0                       # mov r8, rax
.LBB2_36:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_PathRemoveExtensionW-.-4 # call qword ptr [rip + __imp_PathRemoveExtensionW]
    .byte 0x66,0x83,0xbf,0x08,0x02,0x00,0x00,0x2e # cmp word ptr [rdi + 520], 46
    .byte 0x48,0x8d,0x87,0x0a,0x02,0x00,0x00   # lea rax, [rdi + 522]
    je .LBB2_38
    .byte 0x48,0x8d,0x87,0x08,0x02,0x00,0x00   # lea rax, [rdi + 520]
.LBB2_38:
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_s_78a195a3-.-4 # lea r9, [rip + W_s_s_s_78a195a3]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB2_42
    .byte 0x4a,0x8b,0x0c,0xfb                  # mov rcx, qword ptr [rbx + 8*r15]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_42
    .byte 0x44,0x0f,0xb6,0x8f,0x2c,0x02,0x00,0x00 # movzx r9d, byte ptr [rdi + 556]
    .byte 0x44,0x8b,0x87,0x28,0x02,0x00,0x00   # mov r8d, dword ptr [rdi + 552]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long ximg_save_ex-.-4        # call ximg_save_ex
    .byte 0x84,0xc0                            # test al, al
    je .LBB2_42
    .byte 0xff,0x44,0x24,0x44                  # inc dword ptr [rsp + 68]
    jmp .LBB2_43
.LBB2_42:
    .byte 0x41,0xff,0xc5                       # inc r13d
.LBB2_43:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB2_44
.LBB2_1:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    je .LBB2_47
.LBB2_46:
    .byte 0x45,0x89,0x29                       # mov dword ptr [r9], r13d
.LBB2_47:
    .byte 0x48,0x8b,0x94,0x24,0x60,0x04,0x00,0x00 # mov rdx, qword ptr [rsp + 1120]
    .byte 0x48,0x31,0xe2                       # xor rdx, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xd1                       # cmp rcx, rdx
    jne .LBB2_49
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x04,0x00,0x00   # add rsp, 1128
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
.LBB2_45:
    .byte 0x4c,0x8b,0x4c,0x24,0x48             # mov r9, qword ptr [rsp + 72]
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    .byte 0x8b,0x44,0x24,0x44                  # mov eax, dword ptr [rsp + 68]
    jne .LBB2_46
    jmp .LBB2_47
.LBB2_49:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1120]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xbatch_rename(files, count, opts, out_failed)
    .def xbatch_rename; .scl 2; .type 32; .endef
    .globl xbatch_rename
    .p2align 2
xbatch_rename:
    .seh_proc xbatch_rename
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
    .byte 0x48,0x81,0xec,0xa8,0x06,0x00,0x00   # sub rsp, 1704
    .seh_stackalloc 1704
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x06,0x00,0x00 # mov qword ptr [rsp + 1696], rax
    .byte 0x48,0x89,0x8c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rcx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x4c,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], r8
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x84,0xca                            # test dl, cl
    je .LBB3_35
    .byte 0x41,0x89,0xee                       # mov r14d, ebp
    .byte 0xba,0x1a,0x06,0x00,0x00             # mov edx, 1562
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_36
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x8b,0x74,0x24,0x60             # mov rsi, qword ptr [rsp + 96]
    .byte 0x8b,0x86,0x04,0x01,0x00,0x00        # mov eax, dword ptr [rsi + 260]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x89,0x4c,0x24,0x4c                  # mov dword ptr [rsp + 76], ecx
    .byte 0xe8 ; .long xdb_begin-.-4           # call xdb_begin
    .byte 0x84,0xc0                            # test al, al
    je .LBB3_37
    .byte 0x89,0x6c,0x24,0x48                  # mov dword ptr [rsp + 72], ebp
    .byte 0x48,0x89,0x5c,0x24,0x50             # mov qword ptr [rsp + 80], rbx
    .byte 0x48,0x8d,0x86,0x08,0x01,0x00,0x00   # lea rax, [rsi + 264]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x48,0x8d,0x86,0x88,0x01,0x00,0x00   # lea rax, [rsi + 392]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0x48,0x8d,0xac,0x24,0x90,0x02,0x00,0x00 # lea rbp, [rsp + 656]
    .byte 0x4c,0x8b,0x2d ; .long __imp_MoveFileW-.-4 # mov r13, qword ptr [rip + __imp_MoveFileW]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xf3                       # mov rbx, rsi
    .byte 0x4c,0x89,0x64,0x24,0x58             # mov qword ptr [rsp + 88], r12
    jmp .LBB3_6
.LBB3_4:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xc6,0x81,0x18,0x06,0x00,0x00,0x01   # mov byte ptr [rcx + 1560], 1
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
.LBB3_5:
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x4d,0x39,0xf7                       # cmp r15, r14
    .byte 0x4c,0x8b,0x64,0x24,0x58             # mov r12, qword ptr [rsp + 88]
    je .LBB3_47
.LBB3_6:  # loop
    .byte 0x48,0x8b,0xb4,0x24,0x80,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 128]
    .byte 0x4e,0x8b,0x04,0xfe                  # mov r8, qword ptr [rsi + 8*r15]
    .byte 0x49,0x69,0xcf,0x1a,0x06,0x00,0x00   # imul rcx, r15, 1562
    .byte 0x4c,0x01,0xe1                       # add rcx, r12
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4e,0x8b,0x04,0xfe                  # mov r8, qword ptr [rsi + 8*r15]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x4a,0x8b,0x0c,0xfe                  # mov rcx, qword ptr [rsi + 8*r15]
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x44,0x8b,0x44,0x24,0x4c             # mov r8d, dword ptr [rsp + 76]
    .byte 0x45,0x0f,0xaf,0xc7                  # imul r8d, r15d
    .byte 0x44,0x03,0x83,0x00,0x01,0x00,0x00   # add r8d, dword ptr [rbx + 256]
    .byte 0x4a,0x8b,0x14,0xfe                  # mov rdx, qword ptr [rsi + 8*r15]
    .byte 0x48,0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov qword ptr [rsp + 32], 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x8d,0x8c,0x24,0x88,0x00,0x00,0x00 # lea r9, [rsp + 136]
    .byte 0xe8 ; .long xbatch_expand_template-.-4 # call xbatch_expand_template
    .byte 0x66,0x83,0xbb,0x08,0x01,0x00,0x00,0x00 # cmp word ptr [rbx + 264], 0
    je .LBB3_19
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x04,0x00,0x00 # lea rcx, [rsp + 1176]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x66,0x83,0xbc,0x24,0x88,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 136], 0
    je .LBB3_17
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xbb,0x01,0x00,0x00,0x00             # mov ebx, 1
    .byte 0x4c,0x8d,0xa4,0x24,0x88,0x00,0x00,0x00 # lea r12, [rsp + 136]
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB3_9:                                .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long _wcsnicmp-.-4           # call _wcsnicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_11
    .byte 0x41,0x0f,0xb7,0x04,0x24             # movzx eax, word ptr [r12]
    .byte 0x66,0x89,0x84,0x6c,0x98,0x04,0x00,0x00 # mov word ptr [rsp + 2*rbp + 1176], ax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x48,0x89,0xdd                       # mov rbp, rbx
    jmp .LBB3_15
.LBB3_11:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB3_14
    .byte 0x48,0x8d,0x5d,0x01                  # lea rbx, [rbp + 1]
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
    .byte 0x48,0x81,0xfb,0x03,0x01,0x00,0x00   # cmp rbx, 259
    ja .LBB3_15
    .byte 0x48,0x8d,0x0c,0x6c                  # lea rcx, [rsp + 2*rbp]
    .byte 0x48,0x81,0xc1,0x98,0x04,0x00,0x00   # add rcx, 1176
    .byte 0x41,0xbc,0x02,0x01,0x00,0x00        # mov r12d, 258
    .byte 0x49,0x29,0xec                       # sub r12, rbp
    .byte 0x48,0x8d,0x46,0xff                  # lea rax, [rsi - 1]
    .byte 0x49,0x39,0xc4                       # cmp r12, rax
    .byte 0x4c,0x0f,0x43,0xe0                  # cmovae r12, rax
    .byte 0x4e,0x8d,0x04,0x65,0x02,0x00,0x00,0x00 # lea r8, [2*r12 + 2]
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x49,0x01,0xdc                       # add r12, rbx
    .byte 0x4c,0x89,0xe5                       # mov rbp, r12
.LBB3_14:
    .byte 0x48,0x89,0xf8                       # mov rax, rdi
.LBB3_15:
    .byte 0x49,0x01,0xc5                       # add r13, rax
    .byte 0x66,0x42,0x83,0xbc,0x6c,0x88,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 2*r13 + 136], 0
    je .LBB3_18
    .byte 0x4e,0x8d,0x24,0x6c                  # lea r12, [rsp + 2*r13]
    .byte 0x49,0x81,0xc4,0x88,0x00,0x00,0x00   # add r12, 136
    .byte 0x48,0x8d,0x5d,0x01                  # lea rbx, [rbp + 1]
    .byte 0x48,0x81,0xfb,0x04,0x01,0x00,0x00   # cmp rbx, 260
    jb .LBB3_9
    jmp .LBB3_18
.LBB3_17:
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB3_18:
    .byte 0x66,0xc7,0x84,0x6c,0x98,0x04,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2*rbp + 1176], 0
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x8c,0x24,0x88,0x00,0x00,0x00 # lea rcx, [rsp + 136]
    .byte 0x4c,0x8d,0x84,0x24,0x98,0x04,0x00,0x00 # lea r8, [rsp + 1176]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x8b,0x2d ; .long __imp_MoveFileW-.-4 # mov r13, qword ptr [rip + __imp_MoveFileW]
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0xac,0x24,0x90,0x02,0x00,0x00 # lea rbp, [rsp + 656]
.LBB3_19:
    .byte 0x8b,0x83,0x08,0x02,0x00,0x00        # mov eax, dword ptr [rbx + 520]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB3_22
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB3_23
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x8c,0x24,0x88,0x00,0x00,0x00 # lea rcx, [rsp + 136]
    .byte 0xe8 ; .long _wcslwr_s-.-4           # call _wcslwr_s
    jmp .LBB3_23
.LBB3_22:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x8c,0x24,0x88,0x00,0x00,0x00 # lea rcx, [rsp + 136]
    .byte 0xe8 ; .long _wcsupr_s-.-4           # call _wcsupr_s
.LBB3_23:
    .byte 0x66,0x83,0xbc,0x24,0x88,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 136], 0
    .byte 0x4c,0x8b,0x64,0x24,0x78             # mov r12, qword ptr [rsp + 120]
    je .LBB3_29
    .byte 0x48,0x8d,0x8c,0x24,0x88,0x00,0x00,0x00 # lea rcx, [rsp + 136]
    .byte 0x48,0x8d,0x15 ; .long W_symbol_48009948-.-4 # lea rdx, [rip + W_symbol_48009948]
    .byte 0xe8 ; .long wcspbrk-.-4             # call wcspbrk
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB3_29
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    .byte 0x48,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea rax, [rip + A_data_66d982d3]
    .byte 0x4c,0x0f,0x44,0xe0                  # cmove r12, rax
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x8d,0xb0,0x10,0x04,0x00,0x00   # lea rsi, [rax + 1040]
    .byte 0x48,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea rax, [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x89,0x64,0x24,0x30             # mov qword ptr [rsp + 48], r12
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_s_a102661d-.-4 # lea r9, [rip + W_s_s_s_a102661d]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB3_29
    .byte 0xff,0x15 ; .long __imp_GetTickCount-.-4 # call qword ptr [rip + __imp_GetTickCount]
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x8d,0xb9,0x08,0x02,0x00,0x00   # lea rdi, [rcx + 520]
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_ximg_ren_u_d_s_2cae6bb8-.-4 # lea r9, [rip + W_s_ximg_ren_u_d_s_2cae6bb8]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB3_29
    .byte 0x4c,0x8b,0x64,0x24,0x40             # mov r12, qword ptr [rsp + 64]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long wcscmp-.-4              # call wcscmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_5
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB3_4
.LBB3_29:
    .byte 0x4c,0x8b,0x64,0x24,0x58             # mov r12, qword ptr [rsp + 88]
.LBB3_30:
    .byte 0xe8 ; .long xdb_cancel-.-4          # call xdb_cancel
.LBB3_31:
    .byte 0x4c,0x89,0xe6                       # mov rsi, r12
    .byte 0x48,0x81,0xc6,0x10,0x04,0x00,0x00   # add rsi, 1040
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
    .byte 0x48,0x8b,0x5c,0x24,0x50             # mov rbx, qword ptr [rsp + 80]
    .byte 0x8b,0x6c,0x24,0x48                  # mov ebp, dword ptr [rsp + 72]
    jmp .LBB3_33
.LBB3_32:
    .byte 0x48,0x81,0xc6,0x1a,0x06,0x00,0x00   # add rsi, 1562
    .byte 0x48,0xff,0xcf                       # dec rdi
    je .LBB3_38
.LBB3_33:  # inner loop
    .byte 0x80,0xbe,0x09,0x02,0x00,0x00,0x01   # cmp byte ptr [rsi + 521], 1
    jne .LBB3_32
    .byte 0x48,0x8d,0x96,0xf8,0xfd,0xff,0xff   # lea rdx, [rsi - 520]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xff,0xd5                       # call r13
    jmp .LBB3_32
.LBB3_35:
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0xbe,0x00,0x00,0x00,0x00             # mov esi, 0
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB3_45
.LBB3_44:
    .byte 0x89,0x2b                            # mov dword ptr [rbx], ebp
.LBB3_45:
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1696]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB3_54
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x06,0x00,0x00   # add rsp, 1704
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
.LBB3_37:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long free-.-4                # call free
.LBB3_36:
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    jne .LBB3_44
    jmp .LBB3_45
.LBB3_38:
    .byte 0x4c,0x89,0xe6                       # mov rsi, r12
    jmp .LBB3_40
.LBB3_39:
    .byte 0x48,0x81,0xc6,0x1a,0x06,0x00,0x00   # add rsi, 1562
    .byte 0x49,0xff,0xce                       # dec r14
    je .LBB3_42
.LBB3_40:  # inner loop
    .byte 0x80,0xbe,0x18,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1560], 1
    jne .LBB3_39
    .byte 0x48,0x8d,0x8e,0x08,0x02,0x00,0x00   # lea rcx, [rsi + 520]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xff,0xd5                       # call r13
    jmp .LBB3_39
.LBB3_42:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB3_43:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    jne .LBB3_44
    jmp .LBB3_45
.LBB3_47:
    .byte 0x49,0x8d,0xbc,0x24,0x10,0x04,0x00,0x00 # lea rdi, [r12 + 1040]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x4d,0x89,0xf7                       # mov r15, r14
    jmp .LBB3_49
.LBB3_48:
    .byte 0x48,0x81,0xc7,0x1a,0x06,0x00,0x00   # add rdi, 1562
    .byte 0x49,0xff,0xcf                       # dec r15
    je .LBB3_52
.LBB3_49:  # inner loop
    .byte 0x80,0xbf,0x08,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 520], 1
    jne .LBB3_48
    .byte 0x48,0x8d,0x9f,0xf8,0xfd,0xff,0xff   # lea rbx, [rdi - 520]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_30
    .byte 0xc6,0x87,0x09,0x02,0x00,0x00,0x01   # mov byte ptr [rdi + 521], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
    .byte 0xff,0xc6                            # inc esi
    jmp .LBB3_48
.LBB3_52:
    .byte 0xe8 ; .long xdb_end-.-4             # call xdb_end
    .byte 0x84,0xc0                            # test al, al
    je .LBB3_31
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x48,0x8b,0x5c,0x24,0x50             # mov rbx, qword ptr [rsp + 80]
    jmp .LBB3_43
.LBB3_54:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1696]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xcreate_contact_sheet_page(files, count, page_idx, opts)
    .def xcreate_contact_sheet_page; .scl 2; .type 32; .endef
    .globl xcreate_contact_sheet_page
    .p2align 2
xcreate_contact_sheet_page:
    .seh_proc xcreate_contact_sheet_page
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
    .byte 0x48,0x81,0xec,0x78,0x03,0x00,0x00   # sub rsp, 888
    .seh_stackalloc 888
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x60,0x03,0x00,0x00 # movapd xmmword ptr [rsp + 864], xmm6
    .seh_savexmm xmm6, 864
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x58,0x03,0x00,0x00 # mov qword ptr [rsp + 856], rax
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    je .LBB4_32
    .byte 0x41,0x83,0x79,0x08,0x00             # cmp dword ptr [r9 + 8], 0
    jle .LBB4_32
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x41,0x83,0x79,0x0c,0x00             # cmp dword ptr [r9 + 12], 0
    jle .LBB4_40
    .byte 0x89,0x94,0x24,0x98,0x00,0x00,0x00   # mov dword ptr [rsp + 152], edx
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0x8c,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rcx
    .byte 0x41,0x8b,0x01                       # mov eax, dword ptr [r9]
    .byte 0x41,0x8b,0x49,0x04                  # mov ecx, dword ptr [r9 + 4]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0x0f,0x4f,0xd0                       # cmovg edx, eax
    .byte 0x89,0x94,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], edx
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0xbd,0x05,0x00,0x00,0x00        # mov r13d, 5
    .byte 0x44,0x0f,0x4f,0xe9                  # cmovg r13d, ecx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0xff,0x15 ; .long __imp_GetDC-.-4    # call qword ptr [rip + __imp_GetDC]
    .byte 0x49,0x89,0xfe                       # mov r14, rdi
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x66,0x0f,0x57,0xc0                  # xorpd xmm0, xmm0
    .byte 0x66,0x0f,0x11,0x84,0x24,0x40,0x01,0x00,0x00 # movupd xmmword ptr [rsp + 320], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x50,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 336], 0
    .byte 0xc7,0x84,0x24,0x2c,0x01,0x00,0x00,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 300], 40
    .byte 0x41,0x8b,0x4e,0x08                  # mov ecx, dword ptr [r14 + 8]
    .byte 0x89,0x8c,0x24,0x30,0x01,0x00,0x00   # mov dword ptr [rsp + 304], ecx
    .byte 0x4c,0x89,0xb4,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r14
    .byte 0x41,0x2b,0x76,0x0c                  # sub esi, dword ptr [r14 + 12]
    .byte 0x89,0xb4,0x24,0x34,0x01,0x00,0x00   # mov dword ptr [rsp + 308], esi
    .byte 0x48,0xc7,0x84,0x24,0x38,0x01,0x00,0x00,0x01,0x00,0x20,0x00 # mov qword ptr [rsp + 312], 2097153
    .byte 0x48,0xc7,0x84,0x24,0x20,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 288], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x2c,0x01,0x00,0x00 # lea rdx, [rsp + 300]
    .byte 0x4c,0x8d,0x8c,0x24,0x20,0x01,0x00,0x00 # lea r9, [rsp + 288]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_33
    .byte 0x48,0x83,0xbc,0x24,0x20,0x01,0x00,0x00,0x00 # cmp qword ptr [rsp + 288], 0
    je .LBB4_33
    .byte 0x4c,0x8b,0x7c,0x24,0x78             # mov r15, qword ptr [rsp + 120]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0x84,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x84,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rax
    .byte 0x4c,0x8b,0xb4,0x24,0x88,0x00,0x00,0x00 # mov r14, qword ptr [rsp + 136]
    .byte 0x41,0x8b,0x4e,0x18                  # mov ecx, dword ptr [r14 + 24]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0xc7,0x84,0x24,0x10,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 272], 0
    .byte 0x49,0x8b,0x46,0x08                  # mov rax, qword ptr [r14 + 8]
    .byte 0x48,0x89,0x84,0x24,0x18,0x01,0x00,0x00 # mov qword ptr [rsp + 280], rax
    .byte 0x48,0x8d,0x94,0x24,0x10,0x01,0x00,0x00 # lea rdx, [rsp + 272]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x41,0x8b,0x56,0x1c                  # mov edx, dword ptr [r14 + 28]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x41,0x0f,0xb7,0x46,0x20             # movzx eax, word ptr [r14 + 32]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0xc7,0x44,0x24,0x74,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 0
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB4_7
    .byte 0x49,0x63,0x4e,0x0c                  # movsxd rcx, dword ptr [r14 + 12]
    .byte 0x48,0x69,0xd1,0x93,0x24,0x49,0x92   # imul rdx, rcx, -1840700269
    .byte 0x48,0xc1,0xea,0x20                  # shr rdx, 32
    .byte 0x01,0xca                            # add edx, ecx
    .byte 0x89,0xd1                            # mov ecx, edx
    .byte 0xc1,0xf9,0x04                       # sar ecx, 4
    .byte 0xc1,0xea,0x1f                       # shr edx, 31
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x83,0xc1,0x10                       # add ecx, 16
    .byte 0x89,0x4c,0x24,0x74                  # mov dword ptr [rsp + 116], ecx
.LBB4_7:
    .byte 0x48,0x89,0xbc,0x24,0xd8,0x00,0x00,0x00 # mov qword ptr [rsp + 216], rdi
    .byte 0x66,0x41,0x83,0xbe,0x20,0x01,0x00,0x00,0x00 # cmp word ptr [r14 + 288], 0
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
    je .LBB4_9
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x69,0xc9,0xc7,0x71,0x1c,0xc7   # imul rcx, rcx, -954437177
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0x48,0xc1,0xfa,0x23                  # sar rdx, 35
    .byte 0x48,0xc1,0xe9,0x3f                  # shr rcx, 63
    .byte 0x8d,0x34,0x0a                       # lea esi, [rdx + rcx]
    .byte 0x83,0xc6,0xf4                       # add esi, -12
.LBB4_9:
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB4_11
    .byte 0x4c,0x8d,0x77,0x20                  # lea r14, [rdi + 32]
    .byte 0x48,0x63,0x47,0x08                  # movsxd rax, dword ptr [rdi + 8]
    .byte 0x48,0x69,0xc8,0x37,0xbd,0xe9,0x4d   # imul rcx, rax, 1307163959
    .byte 0x48,0xc1,0xe9,0x20                  # shr rcx, 32
    .byte 0x29,0xc1                            # sub ecx, eax
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0xc1,0xf9,0x05                       # sar ecx, 5
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0x48,0x8d,0x05 ; .long W_Segoe_UI_41019747-.-4 # lea rax, [rip + W_Segoe_UI_41019747]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 0
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0xbc,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 700
    # kill: def $ecx killed $ecx killed $rcx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFontW-.-4 # call qword ptr [rip + __imp_CreateFontW]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x3d ; .long __imp_SelectObject-.-4 # mov rdi, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x6c,0x24,0x78             # mov rbp, qword ptr [rsp + 120]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0xd7                            # call rdi
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x8b,0x51,0x10                       # mov edx, dword ptr [rcx + 16]
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0xbc,0x24,0x88,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 136]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB4_11:
    .byte 0x8b,0x47,0x08                       # mov eax, dword ptr [rdi + 8]
    .byte 0xb9,0xf5,0xff,0xff,0xff             # mov ecx, -11
    .byte 0x3d,0xfc,0x03,0x00,0x00             # cmp eax, 1020
    jl .LBB4_13
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x69,0xc8,0x9f,0x9f,0x9f,0x9f   # imul rcx, rax, -1616928865
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    .byte 0x48,0xc1,0xe8,0x3f                  # shr rax, 63
    .byte 0x48,0xc1,0xf9,0x25                  # sar rcx, 37
    .byte 0x01,0xc1                            # add ecx, eax
.LBB4_13:
    .byte 0x44,0x89,0xed                       # mov ebp, r13d
    .byte 0x44,0x8b,0xb4,0x24,0x84,0x00,0x00,0x00 # mov r14d, dword ptr [rsp + 132]
    .byte 0x41,0x0f,0xaf,0xee                  # imul ebp, r14d
    .byte 0x48,0x8d,0x05 ; .long W_Segoe_UI_41019747-.-4 # lea rax, [rip + W_Segoe_UI_41019747]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 0
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x90,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 400
    # kill: def $ecx killed $ecx killed $rcx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFontW-.-4 # call qword ptr [rip + __imp_CreateFontW]
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x89,0x84,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x84,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rax
    .byte 0x8b,0x47,0x08                       # mov eax, dword ptr [rdi + 8]
    .byte 0x8b,0x4f,0x10                       # mov ecx, dword ptr [rdi + 16]
    .byte 0x48,0x89,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rcx
    .byte 0x01,0xc9                            # add ecx, ecx
    .byte 0x44,0x8b,0x47,0x14                  # mov r8d, dword ptr [rdi + 20]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x44,0x29,0xf2                       # sub edx, r14d
    .byte 0x41,0x0f,0xaf,0xd0                  # imul edx, r8d
    .byte 0x29,0xc8                            # sub eax, ecx
    .byte 0x01,0xd0                            # add eax, edx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfe                       # idiv r14d
    # kill: def $eax killed $eax def $rax
    .byte 0x48,0x89,0x84,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rax
    .byte 0x45,0x29,0xe9                       # sub r9d, r13d
    .byte 0x45,0x0f,0xaf,0xc8                  # imul r9d, r8d
    .byte 0x2b,0x74,0x24,0x74                  # sub esi, dword ptr [rsp + 116]
    .byte 0x29,0xce                            # sub esi, ecx
    .byte 0x03,0x77,0x0c                       # add esi, dword ptr [rdi + 12]
    .byte 0x44,0x01,0xce                       # add esi, r9d
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfd                       # idiv r13d
    .byte 0x89,0x84,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], eax
    .byte 0xb8,0x20,0x00,0x00,0x00             # mov eax, 32
    .byte 0x80,0xbf,0x20,0x02,0x00,0x00,0x00   # cmp byte ptr [rdi + 544], 0
    jne .LBB4_15
    .byte 0x0f,0xb6,0x87,0x21,0x02,0x00,0x00   # movzx eax, byte ptr [rdi + 545]
    .byte 0xc1,0xe0,0x05                       # shl eax, 5
.LBB4_15:
    .byte 0x48,0x8d,0x8f,0x20,0x01,0x00,0x00   # lea rcx, [rdi + 288]
    .byte 0x48,0x89,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rcx
    .byte 0x0f,0xaf,0xdd                       # imul ebx, ebp
    .byte 0x01,0xdd                            # add ebp, ebx
    .byte 0x8b,0x8c,0x24,0x98,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 152]
    .byte 0x39,0xcd                            # cmp ebp, ecx
    .byte 0x0f,0x4d,0xe9                       # cmovge ebp, ecx
    .byte 0x39,0xeb                            # cmp ebx, ebp
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    jge .LBB4_34
    .byte 0x48,0x8b,0x94,0x24,0xa8,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 168]
    .byte 0x01,0x54,0x24,0x74                  # add dword ptr [rsp + 116], edx
    .byte 0x8b,0x94,0x24,0x80,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 128]
    .byte 0x29,0xc2                            # sub edx, eax
    .byte 0x83,0xfa,0x15                       # cmp edx, 21
    .byte 0xb8,0x14,0x00,0x00,0x00             # mov eax, 20
    .byte 0x0f,0x4d,0xc2                       # cmovge eax, edx
    .byte 0xf2,0x0f,0x2a,0xb4,0x24,0xa0,0x00,0x00,0x00 # cvtsi2sd xmm6, dword ptr [rsp + 160]
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0x66,0x0f,0x14,0xf0                  # unpcklpd xmm6, xmm0
    .byte 0x48,0x89,0x84,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rax
    .byte 0x83,0xc0,0x02                       # add eax, 2
    .byte 0x48,0x89,0x84,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rax
    .byte 0x48,0x63,0xc3                       # movsxd rax, ebx
    .byte 0x48,0x63,0xd5                       # movsxd rdx, ebp
    .byte 0x48,0x89,0x94,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rdx
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0x48,0x8d,0x04,0xc1                  # lea rax, [rcx + 8*rax]
    .byte 0x48,0x89,0x84,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rax
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    jmp .LBB4_22
.LBB4_32:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB4_40
.LBB4_17:
    .byte 0x41,0x8b,0x06                       # mov eax, dword ptr [r14]
    .byte 0x41,0x8b,0x4e,0x04                  # mov ecx, dword ptr [r14 + 4]
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x8d,0xb4,0x24,0x58,0x01,0x00,0x00 # lea rsi, [rsp + 344]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_dx_d_670d8a8d-.-4 # lea r9, [rip + W_dx_d_670d8a8d]
.LBB4_18:
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB4_19:
    .byte 0x44,0x89,0xbc,0x24,0x00,0x01,0x00,0x00 # mov dword ptr [rsp + 256], r15d
    .byte 0x48,0x8b,0x84,0x24,0xe0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 224]
    .byte 0x01,0xe8                            # add eax, ebp
    .byte 0x89,0x84,0x24,0x04,0x01,0x00,0x00   # mov dword ptr [rsp + 260], eax
    .byte 0x44,0x03,0xbc,0x24,0xa0,0x00,0x00,0x00 # add r15d, dword ptr [rsp + 160]
    .byte 0x44,0x89,0xbc,0x24,0x08,0x01,0x00,0x00 # mov dword ptr [rsp + 264], r15d
    .byte 0x03,0xac,0x24,0x80,0x00,0x00,0x00   # add ebp, dword ptr [rsp + 128]
    .byte 0x89,0xac,0x24,0x0c,0x01,0x00,0x00   # mov dword ptr [rsp + 268], ebp
    .byte 0xc7,0x44,0x24,0x20,0x11,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32785
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x8c,0x24,0x00,0x01,0x00,0x00 # lea r9, [rsp + 256]
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
.LBB4_20:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB4_21:
    .byte 0x48,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 152]
    .byte 0x4c,0x01,0xe8                       # add rax, r13
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x49,0xff,0xc5                       # inc r13
    .byte 0x48,0x3b,0x84,0x24,0xf8,0x00,0x00,0x00 # cmp rax, qword ptr [rsp + 248]
    jge .LBB4_34
.LBB4_22:  # inner loop
    .byte 0x44,0x89,0xe8                       # mov eax, r13d
    .byte 0x99                                 # cdq
    .byte 0xf7,0xbc,0x24,0x84,0x00,0x00,0x00   # idiv dword ptr [rsp + 132]
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x41,0x89,0xd4                       # mov r12d, edx
    .byte 0x8b,0x6f,0x14                       # mov ebp, dword ptr [rdi + 20]
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x8b,0x84,0x24,0x90,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 144]
    .byte 0x4a,0x8b,0x0c,0xe8                  # mov rcx, qword ptr [rax + 8*r13]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_21
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 160]
    .byte 0x44,0x8d,0x3c,0x28                  # lea r15d, [rax + rbp]
    .byte 0x45,0x0f,0xaf,0xfc                  # imul r15d, r12d
    .byte 0x44,0x03,0xbc,0x24,0xa8,0x00,0x00,0x00 # add r15d, dword ptr [rsp + 168]
    .byte 0x03,0xac,0x24,0x80,0x00,0x00,0x00   # add ebp, dword ptr [rsp + 128]
    .byte 0x0f,0xaf,0xee                       # imul ebp, esi
    .byte 0x03,0x6c,0x24,0x74                  # add ebp, dword ptr [rsp + 116]
    .byte 0xf3,0x41,0x0f,0xe6,0x06             # cvtdq2pd xmm0, qword ptr [r14]
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x5d,0xd1                  # minsd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xf2,0x0f,0x2c,0xf9                  # cvttsd2si edi, xmm1
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x0f,0x2c,0xd8                  # cvttsd2si ebx, xmm0
    # kill: def $eax killed $eax killed $rax
    .byte 0x29,0xf8                            # sub eax, edi
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0xc1,0xee,0x1f                       # shr esi, 31
    .byte 0x01,0xc6                            # add esi, eax
    .byte 0xd1,0xfe                            # sar esi
    .byte 0x44,0x01,0xfe                       # add esi, r15d
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 240]
    # kill: def $eax killed $eax killed $rax
    .byte 0x29,0xd8                            # sub eax, ebx
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0x41,0xc1,0xec,0x1f                  # shr r12d, 31
    .byte 0x41,0x01,0xc4                       # add r12d, eax
    .byte 0x41,0xd1,0xfc                       # sar r12d
    .byte 0x41,0x01,0xec                       # add r12d, ebp
    .byte 0x80,0xb9,0x22,0x02,0x00,0x00,0x01   # cmp byte ptr [rcx + 546], 1
    jne .LBB4_25
    .byte 0xb9,0xaa,0xaf,0xb9,0x00             # mov ecx, 12169130
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x8d,0x46,0x04                       # lea eax, [rsi + 4]
    .byte 0x89,0x84,0x24,0x58,0x01,0x00,0x00   # mov dword ptr [rsp + 344], eax
    .byte 0x41,0x8d,0x44,0x24,0x05             # lea eax, [r12 + 5]
    .byte 0x89,0x84,0x24,0x5c,0x01,0x00,0x00   # mov dword ptr [rsp + 348], eax
    .byte 0x8d,0x44,0x3e,0x04                  # lea eax, [rsi + rdi + 4]
    .byte 0x89,0x84,0x24,0x60,0x01,0x00,0x00   # mov dword ptr [rsp + 352], eax
    .byte 0x41,0x8d,0x44,0x1c,0x05             # lea eax, [r12 + rbx + 5]
    .byte 0x89,0x84,0x24,0x64,0x01,0x00,0x00   # mov dword ptr [rsp + 356], eax
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x48,0x8d,0x94,0x24,0x58,0x01,0x00,0x00 # lea rdx, [rsp + 344]
    .byte 0x4c,0x89,0xb4,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], r14
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x8b,0xb4,0x24,0xe8,0x00,0x00,0x00 # mov r14, qword ptr [rsp + 232]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB4_25:
    .byte 0x89,0x5c,0x24,0x28                  # mov dword ptr [rsp + 40], ebx
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0xc6,0x44,0x24,0x38,0x00             # mov byte ptr [rsp + 56], 0
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0x48,0x8b,0x5c,0x24,0x78             # mov rbx, qword ptr [rsp + 120]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0x45,0x89,0xe1                       # mov r9d, r12d
    .byte 0xe8 ; .long ximg_draw_to_hdc_ex-.-4 # call ximg_draw_to_hdc_ex
    .byte 0x48,0x8b,0xbc,0x24,0x88,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 136]
    .byte 0x80,0xbf,0x20,0x02,0x00,0x00,0x00   # cmp byte ptr [rdi + 544], 0
    jne .LBB4_27
    .byte 0x80,0xbf,0x21,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 545], 1
    jne .LBB4_20
.LBB4_27:
    .byte 0x48,0x8b,0x84,0x24,0x90,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 144]
    .byte 0x4a,0x8b,0x0c,0xe8                  # mov rcx, qword ptr [rax + 8*r13]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x80,0xbf,0x20,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 544], 1
    jne .LBB4_17
    .byte 0x80,0xbf,0x21,0x02,0x00,0x00,0x01   # cmp byte ptr [rdi + 545], 1
    .byte 0x48,0x8d,0xb4,0x24,0x58,0x01,0x00,0x00 # lea rsi, [rsp + 344]
    jne .LBB4_30
    .byte 0x41,0x8b,0x0e                       # mov ecx, dword ptr [r14]
    .byte 0x41,0x8b,0x56,0x04                  # mov edx, dword ptr [r14 + 4]
    .byte 0x89,0x54,0x24,0x30                  # mov dword ptr [rsp + 48], edx
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_dx_d_5dda0d86-.-4 # lea r9, [rip + W_s_dx_d_5dda0d86]
    jmp .LBB4_18
.LBB4_30:
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB4_19
.LBB4_33:
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB4_39
.LBB4_34:
    .byte 0x48,0x8b,0xb4,0x24,0xb0,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 176]
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    .byte 0x48,0x8b,0x5c,0x24,0x78             # mov rbx, qword ptr [rsp + 120]
    je .LBB4_36
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8b,0x4f,0x0c                       # mov ecx, dword ptr [rdi + 12]
    .byte 0x8b,0x57,0x10                       # mov edx, dword ptr [rdi + 16]
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0xd1,0xf8                       # sar r8d
    .byte 0x41,0xf7,0xd8                       # neg r8d
    .byte 0x41,0x01,0xc8                       # add r8d, ecx
    .byte 0x41,0x83,0xc0,0xf2                  # add r8d, -14
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
.LBB4_36:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x94,0x24,0xb8,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 184]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 192]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0xff,0x15 ; .long __imp_GdiFlush-.-4 # call qword ptr [rip + __imp_GdiFlush]
    .byte 0x8b,0x4f,0x08                       # mov ecx, dword ptr [rdi + 8]
    .byte 0x8b,0x57,0x0c                       # mov edx, dword ptr [rdi + 12]
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0xbc,0x24,0xd8,0x00,0x00,0x00 # mov rdi, qword ptr [rsp + 216]
    je .LBB4_38
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0x48,0x8b,0x94,0x24,0x20,0x01,0x00,0x00 # mov rdx, qword ptr [rsp + 288]
    .byte 0x48,0x63,0x46,0x08                  # movsxd rax, dword ptr [rsi + 8]
    .byte 0x4c,0x63,0x46,0x04                  # movsxd r8, dword ptr [rsi + 4]
    .byte 0x4c,0x0f,0xaf,0xc0                  # imul r8, rax
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
.LBB4_38:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x94,0x24,0xc8,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 200]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 208]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
.LBB4_39:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_ReleaseDC-.-4 # call qword ptr [rip + __imp_ReleaseDC]
.LBB4_40:
    .byte 0x48,0x8b,0x84,0x24,0x58,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 856]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_42
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .byte 0x0f,0x28,0xb4,0x24,0x60,0x03,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 864]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x03,0x00,0x00   # add rsp, 888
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
.LBB4_42:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 856]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xcreate_save_contact_sheet(files, count, opts, out_path)
    .def xcreate_save_contact_sheet; .scl 2; .type 32; .endef
    .globl xcreate_save_contact_sheet
    .p2align 2
xcreate_save_contact_sheet:
    .seh_proc xcreate_save_contact_sheet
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
    .byte 0x48,0x81,0xec,0x68,0x06,0x00,0x00   # sub rsp, 1640
    .seh_stackalloc 1640
    .seh_endprologue
    .byte 0x4c,0x89,0xcd                       # mov rbp, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x41,0x89,0xd7                       # mov r15d, edx
    .byte 0x49,0x89,0xcc                       # mov r12, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x06,0x00,0x00 # mov qword ptr [rsp + 1632], rax
    .byte 0x41,0x8b,0x00                       # mov eax, dword ptr [r8]
    .byte 0x41,0x8b,0x48,0x04                  # mov ecx, dword ptr [r8 + 4]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0x0f,0x4f,0xd0                       # cmovg edx, eax
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x44,0x0f,0x4f,0xc1                  # cmovg r8d, ecx
    .byte 0x44,0x0f,0xaf,0xc2                  # imul r8d, edx
    .byte 0x43,0x8d,0x04,0x07                  # lea eax, [r15 + r8]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf8                       # idiv r8d
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    .byte 0x0f,0x4d,0xf0                       # cmovge esi, eax
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_7
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB5_2:  # inner loop
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long xcreate_contact_sheet_page-.-4 # call xcreate_contact_sheet_page
    .byte 0x4a,0x89,0x04,0xef                  # mov qword ptr [rdi + 8*r13], rax
    .byte 0x49,0xff,0xc5                       # inc r13
    .byte 0x4c,0x39,0xee                       # cmp rsi, r13
    jne .LBB5_2
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_5
    .byte 0x48,0x8d,0x15 ; .long W_pdf_149f6890-.-4 # lea rdx, [rip + W_pdf_149f6890]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_10
.LBB5_5:
    .byte 0x83,0xfb,0x01                       # cmp ebx, 1
    jg .LBB5_8
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xb8,0x5c,0x00,0x00,0x00        # mov r8d, 92
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    jmp .LBB5_11
.LBB5_7:
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB5_15
.LBB5_8:
    .byte 0x4c,0x8d,0xb4,0x24,0x58,0x04,0x00,0x00 # lea r14, [rsp + 1112]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x4c,0x8d,0x05 ; .long W_image_8d9f9375-.-4 # lea r8, [rip + W_image_8d9f9375]
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x4c,0x8d,0xb4,0x24,0x50,0x02,0x00,0x00 # lea r14, [rsp + 592]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_PathRemoveExtensionW-.-4 # call qword ptr [rip + __imp_PathRemoveExtensionW]
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    .byte 0x48,0x8d,0x2d ; .long W_png_b6f8b36b-.-4 # lea rbp, [rip + W_png_b6f8b36b]
    .byte 0x49,0x0f,0x45,0xec                  # cmovne rbp, r12
    .byte 0x41,0x89,0xde                       # mov r14d, ebx
    .byte 0xb3,0x01                            # mov bl, 1
    .byte 0x4c,0x8d,0x6c,0x24,0x48             # lea r13, [rsp + 72]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB5_9:  # inner loop
    .byte 0x4d,0x89,0xfc                       # mov r12, r15
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x89,0x6c,0x24,0x38             # mov qword ptr [rsp + 56], rbp
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x48,0x8d,0x84,0x24,0x50,0x02,0x00,0x00 # lea rax, [rsp + 592]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0x58,0x04,0x00,0x00 # lea rax, [rsp + 1112]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_page_d_s_77c65eab-.-4 # lea r9, [rip + W_s_s_page_d_s_77c65eab]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4a,0x8b,0x0c,0xe7                  # mov rcx, qword ptr [rdi + 8*r12]
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb8,0x5c,0x00,0x00,0x00        # mov r8d, 92
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_save_ex-.-4        # call ximg_save_ex
    .byte 0x20,0xc3                            # and bl, al
    .byte 0x4d,0x39,0xfe                       # cmp r14, r15
    jne .LBB5_9
    jmp .LBB5_12
.LBB5_10:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x89,0xf2                            # mov edx, esi
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x41,0xb9,0x5c,0x00,0x00,0x00        # mov r9d, 92
    .byte 0xe8 ; .long ximg_save_pdf_pages-.-4 # call ximg_save_pdf_pages
.LBB5_11:
    .byte 0x89,0xc3                            # mov ebx, eax
.LBB5_12:
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
.LBB5_13:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xf7                  # mov rcx, qword ptr [rdi + 8*r14]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x4c,0x39,0xf6                       # cmp rsi, r14
    jne .LBB5_13
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB5_15:
    .byte 0x48,0x8b,0x84,0x24,0x60,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1632]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_17
    .byte 0x89,0xd8                            # mov eax, ebx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x06,0x00,0x00   # add rsp, 1640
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
.LBB5_17:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1632]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xcreate_montage(files, count, opts)
    .def xcreate_montage; .scl 2; .type 32; .endef
    .globl __xmm@3fe999999999999a3fe999999999999a

    .section .rdata,"dr",discard,__xmm@3fe999999999999a3fe999999999999a
    .p2align 4, 0x0
__xmm@3fe999999999999a3fe999999999999a:
    .quad 0x3fe999999999999a              # double 0.80000000000000004
    .quad 0x3fe999999999999a              # double 0.80000000000000004
    .globl __real@407f400000000000

    .section .rdata,"dr",discard,__real@407f400000000000
    .p2align 3, 0x0
__real@407f400000000000:
    .quad 0x407f400000000000              # double 500
    .globl __real@bff0000000000000

    .section .rdata,"dr",discard,__real@bff0000000000000
    .p2align 3, 0x0
__real@bff0000000000000:
    .quad 0xbff0000000000000              # double -1
    .globl __real@4026000000000000

    .section .rdata,"dr",discard,__real@4026000000000000
    .p2align 3, 0x0
__real@4026000000000000:
    .quad 0x4026000000000000              # double 11
    .globl __real@3fe0000000000000

    .section .rdata,"dr",discard,__real@3fe0000000000000
    .p2align 3, 0x0
__real@3fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .globl __real@3fe199999999999a

    .section .rdata,"dr",discard,__real@3fe199999999999a
    .p2align 3, 0x0
__real@3fe199999999999a:
    .quad 0x3fe199999999999a              # double 0.55000000000000004
    .text
    .globl xcreate_montage
    .p2align 2
xcreate_montage:
    .seh_proc xcreate_montage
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
    .byte 0x48,0x81,0xec,0xf8,0x00,0x00,0x00   # sub rsp, 248
    .seh_stackalloc 248
    .byte 0x66,0x44,0x0f,0x29,0xac,0x24,0xe0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 224], xmm13
    .seh_savexmm xmm13, 224
    .byte 0x66,0x44,0x0f,0x29,0xa4,0x24,0xd0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 208], xmm12
    .seh_savexmm xmm12, 208
    .byte 0x66,0x44,0x0f,0x29,0x9c,0x24,0xc0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 192], xmm11
    .seh_savexmm xmm11, 192
    .byte 0x66,0x44,0x0f,0x29,0x94,0x24,0xb0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 176], xmm10
    .seh_savexmm xmm10, 176
    .byte 0x66,0x44,0x0f,0x29,0x8c,0x24,0xa0,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 160], xmm9
    .seh_savexmm xmm9, 160
    .byte 0x66,0x44,0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 144], xmm8
    .seh_savexmm xmm8, 144
    .byte 0x66,0x0f,0x29,0xbc,0x24,0x80,0x00,0x00,0x00 # movapd xmmword ptr [rsp + 128], xmm7
    .seh_savexmm xmm7, 128
    .byte 0x66,0x0f,0x29,0x74,0x24,0x70        # movapd xmmword ptr [rsp + 112], xmm6
    .seh_savexmm xmm6, 112
    .seh_endprologue
    .byte 0x48,0x89,0x4c,0x24,0x68             # mov qword ptr [rsp + 104], rcx
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB6_6
    .byte 0x41,0x89,0xd7                       # mov r15d, edx
    .byte 0x41,0x8b,0x00                       # mov eax, dword ptr [r8]
    .byte 0x4c,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], r8
    .byte 0x41,0x8b,0x48,0x04                  # mov ecx, dword ptr [r8 + 4]
    .byte 0x3d,0x40,0x01,0x00,0x00             # cmp eax, 320
    .byte 0xbd,0x00,0x05,0x00,0x00             # mov ebp, 1280
    .byte 0x0f,0x4d,0xe8                       # cmovge ebp, eax
    .byte 0x81,0xf9,0xf0,0x00,0x00,0x00        # cmp ecx, 240
    .byte 0x41,0xbd,0xd0,0x02,0x00,0x00        # mov r13d, 720
    .byte 0x44,0x0f,0x4d,0xe9                  # cmovge r13d, ecx
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x44,0x89,0xea                       # mov edx, r13d
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_6
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x44,0x0f,0xaf,0xc5                  # imul r8d, ebp
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB6_11
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x8b,0x50,0x08                       # mov edx, dword ptr [rax + 8]
    .byte 0x89,0xd0                            # mov eax, edx
    .byte 0x89,0xd1                            # mov ecx, edx
    .byte 0xc1,0xe9,0x08                       # shr ecx, 8
    .byte 0xc1,0xea,0x10                       # shr edx, 16
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0x83,0xf8,0x01                  # cmp r8d, 1
    jne .LBB6_7
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB6_10
.LBB6_6:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB6_58:
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .byte 0x0f,0x28,0x74,0x24,0x70             # movaps xmm6, xmmword ptr [rsp + 112]
    .byte 0x0f,0x28,0xbc,0x24,0x80,0x00,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 128]
    .byte 0x44,0x0f,0x28,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 144]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0xa0,0x00,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 160]
    .byte 0x44,0x0f,0x28,0x94,0x24,0xb0,0x00,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 176]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0xc0,0x00,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 192]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0xd0,0x00,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 208]
    .byte 0x44,0x0f,0x28,0xac,0x24,0xe0,0x00,0x00,0x00 # movaps xmm13, xmmword ptr [rsp + 224]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xf8,0x00,0x00,0x00   # add rsp, 248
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
.LBB6_7:
    .byte 0x45,0x89,0xc2                       # mov r10d, r8d
    .byte 0x45,0x89,0xd3                       # mov r11d, r10d
    .byte 0x41,0x81,0xe3,0xfe,0xff,0xff,0x7f   # and r11d, 2147483646
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
.LBB6_8:  # inner loop
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x4d,0x63,0xc9                       # movsxd r9, r9d
    .byte 0x42,0x88,0x14,0x0e                  # mov byte ptr [rsi + r9], dl
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x42,0x88,0x4c,0x0e,0x01             # mov byte ptr [rsi + r9 + 1], cl
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x42,0x88,0x44,0x0e,0x02             # mov byte ptr [rsi + r9 + 2], al
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x42,0xc6,0x44,0x0e,0x03,0xff        # mov byte ptr [rsi + r9 + 3], -1
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x41,0x8d,0x79,0x04                  # lea edi, [r9 + 4]
    .byte 0x48,0x63,0xff                       # movsxd rdi, edi
    .byte 0x88,0x14,0x3e                       # mov byte ptr [rsi + rdi], dl
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x88,0x4c,0x3e,0x01                  # mov byte ptr [rsi + rdi + 1], cl
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0x88,0x44,0x3e,0x02                  # mov byte ptr [rsi + rdi + 2], al
    .byte 0x48,0x8b,0x73,0x10                  # mov rsi, qword ptr [rbx + 16]
    .byte 0xc6,0x44,0x3e,0x03,0xff             # mov byte ptr [rsi + rdi + 3], -1
    .byte 0x49,0x83,0xc0,0x02                  # add r8, 2
    .byte 0x41,0x83,0xc1,0x08                  # add r9d, 8
    .byte 0x4d,0x39,0xc3                       # cmp r11, r8
    jne .LBB6_8
    .byte 0x41,0xf6,0xc2,0x01                  # test r10b, 1
    je .LBB6_11
.LBB6_10:
    .byte 0x4c,0x8b,0x4b,0x10                  # mov r9, qword ptr [rbx + 16]
    .byte 0x41,0xc1,0xe0,0x02                  # shl r8d, 2
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x43,0x88,0x14,0x01                  # mov byte ptr [r9 + r8], dl
    .byte 0x48,0x8b,0x53,0x10                  # mov rdx, qword ptr [rbx + 16]
    .byte 0x42,0x88,0x4c,0x02,0x01             # mov byte ptr [rdx + r8 + 1], cl
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x42,0x88,0x44,0x01,0x02             # mov byte ptr [rcx + r8 + 2], al
    .byte 0x48,0x8b,0x43,0x10                  # mov rax, qword ptr [rbx + 16]
    .byte 0x42,0xc6,0x44,0x00,0x03,0xff        # mov byte ptr [rax + r8 + 3], -1
.LBB6_11:
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    jle .LBB6_58
    .byte 0x41,0x83,0xff,0x18                  # cmp r15d, 24
    .byte 0xbe,0x18,0x00,0x00,0x00             # mov esi, 24
    .byte 0x41,0x0f,0x42,0xf7                  # cmovb esi, r15d
    .byte 0xf2,0x0f,0x2a,0xc6                  # cvtsi2sd xmm0, esi
    .byte 0xf2,0x0f,0x2a,0xf5                  # cvtsi2sd xmm6, ebp
    .byte 0xf2,0x41,0x0f,0x2a,0xfd             # cvtsi2sd xmm7, r13d
    .byte 0x66,0x0f,0x28,0xce                  # movapd xmm1, xmm6
    .byte 0xf2,0x0f,0x5e,0xcf                  # divsd xmm1, xmm7
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x51,0xc1                  # sqrtsd xmm0, xmm1
    .byte 0xe8 ; .long ceil-.-4                # call ceil
    .byte 0xf2,0x0f,0x2c,0xc8                  # cvttsd2si ecx, xmm0
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x48,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], rsi
    .byte 0x8d,0x44,0x0e,0xff                  # lea eax, [rsi + rcx - 1]
    .byte 0x99                                 # cdq
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x0f,0x57,0xc9                       # xorps xmm1, xmm1
    .byte 0xf2,0x0f,0x2a,0xc8                  # cvtsi2sd xmm1, eax
    .byte 0x66,0x0f,0x14,0xc1                  # unpcklpd xmm0, xmm1
    .byte 0x66,0x0f,0x14,0xf7                  # unpcklpd xmm6, xmm7
    .byte 0x66,0x0f,0x5e,0xf0                  # divpd xmm6, xmm0
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x8b,0x40,0x18                       # mov eax, dword ptr [rax + 24]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xb9,0x2a,0x00,0x00,0x00             # mov ecx, 42
    .byte 0x0f,0x45,0xc8                       # cmovne ecx, eax
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0x66,0x0f,0x28,0x3d ; .long __xmm@3fe999999999999a3fe999999999999a-.-4 # movapd xmm7, xmmword ptr [rip + __xmm@3fe999999999999a3fe999999999999a]
    .byte 0x66,0x0f,0x59,0xfe                  # mulpd xmm7, xmm6
    .byte 0x66,0x44,0x0f,0x28,0xc6             # movapd xmm8, xmm6
    .byte 0x66,0x0f,0x15,0xf6                  # unpckhpd xmm6, xmm6
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0xf2,0x44,0x0f,0x10,0x0d ; .long __real@407f400000000000-.-4 # movsd xmm9, qword ptr [rip + 500]
    .byte 0xf2,0x44,0x0f,0x10,0x15 ; .long __real@bff0000000000000-.-4 # movsd xmm10, qword ptr [rip + -1]
    .byte 0xf2,0x44,0x0f,0x10,0x1d ; .long __real@4026000000000000-.-4 # movsd xmm11, qword ptr [rip + 11]
    .byte 0xf2,0x44,0x0f,0x10,0x25 ; .long __real@3fe0000000000000-.-4 # movsd xmm12, qword ptr [rip + 0.5]
    .byte 0xf2,0x44,0x0f,0x10,0x2d ; .long __real@3fe199999999999a-.-4 # movsd xmm13, qword ptr [rip + 0.55]
    .byte 0x44,0x89,0x6c,0x24,0x2c             # mov dword ptr [rsp + 44], r13d
    jmp .LBB6_16
.LBB6_13:
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB6_14:
    .byte 0x48,0x8b,0x74,0x24,0x30             # mov rsi, qword ptr [rsp + 48]
.LBB6_15:
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x3b,0x74,0x24,0x60             # cmp rsi, qword ptr [rsp + 96]
    je .LBB6_58
.LBB6_16:  # loop
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x48,0x8b,0x0c,0xf0                  # mov rcx, qword ptr [rax + 8*rsi]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_15
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x89,0x74,0x24,0x30             # mov qword ptr [rsp + 48], rsi
    .byte 0xf3,0x0f,0xe6,0x00                  # cvtdq2pd xmm0, qword ptr [rax]
    .byte 0x66,0x0f,0x28,0xcf                  # movapd xmm1, xmm7
    .byte 0x66,0x0f,0x5e,0xc8                  # divpd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x15,0xd1                  # unpckhpd xmm2, xmm1
    .byte 0xf2,0x0f,0x5d,0xd1                  # minsd xmm2, xmm1
    .byte 0x66,0x0f,0x28,0xca                  # movapd xmm1, xmm2
    .byte 0xf2,0x0f,0x59,0xc8                  # mulsd xmm1, xmm0
    .byte 0xf2,0x44,0x0f,0x2c,0xf1             # cvttsd2si r14d, xmm1
    .byte 0x66,0x0f,0x15,0xc0                  # unpckhpd xmm0, xmm0
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x44,0x0f,0x2c,0xe8             # cvttsd2si r13d, xmm0
    .byte 0x41,0x83,0xfe,0x11                  # cmp r14d, 17
    .byte 0xb8,0x10,0x00,0x00,0x00             # mov eax, 16
    .byte 0x44,0x0f,0x4c,0xf0                  # cmovl r14d, eax
    .byte 0x41,0x83,0xfd,0x11                  # cmp r13d, 17
    .byte 0x44,0x0f,0x4c,0xe8                  # cmovl r13d, eax
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_14
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x44,0x8b,0x78,0x10                  # mov r15d, dword ptr [rax + 16]
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    .byte 0xb8,0x0a,0x00,0x00,0x00             # mov eax, 10
    .byte 0x44,0x0f,0x4e,0xf8                  # cmovle r15d, eax
    .byte 0x43,0x8d,0x54,0x7d,0x00             # lea edx, [r13 + 2*r15]
    .byte 0x43,0x8d,0x0c,0x7e                  # lea ecx, [r14 + 2*r15]
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x8b,0x40,0x04                       # mov eax, dword ptr [rax + 4]
    .byte 0x41,0x0f,0xaf,0x04,0x24             # imul eax, dword ptr [r12]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_21
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x8b,0x40,0x0c                       # mov eax, dword ptr [rax + 12]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0xc1,0xea,0x08                       # shr edx, 8
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB6_20:                               .byte 0x4d,0x8b,0x54,0x24,0x10             # mov r10, qword ptr [r12 + 16]
    .byte 0x4d,0x63,0xc9                       # movsxd r9, r9d
    .byte 0x43,0x88,0x04,0x0a                  # mov byte ptr [r10 + r9], al
    .byte 0x4d,0x8b,0x54,0x24,0x10             # mov r10, qword ptr [r12 + 16]
    .byte 0x43,0x88,0x54,0x0a,0x01             # mov byte ptr [r10 + r9 + 1], dl
    .byte 0x4d,0x8b,0x54,0x24,0x10             # mov r10, qword ptr [r12 + 16]
    .byte 0x43,0x88,0x4c,0x0a,0x02             # mov byte ptr [r10 + r9 + 2], cl
    .byte 0x4d,0x8b,0x54,0x24,0x10             # mov r10, qword ptr [r12 + 16]
    .byte 0x43,0xc6,0x44,0x0a,0x03,0xff        # mov byte ptr [r10 + r9 + 3], -1
    .byte 0x45,0x8b,0x54,0x24,0x04             # mov r10d, dword ptr [r12 + 4]
    .byte 0x45,0x0f,0xaf,0x14,0x24             # imul r10d, dword ptr [r12]
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x41,0x83,0xc1,0x04                  # add r9d, 4
    .byte 0x4d,0x39,0xd0                       # cmp r8, r10
    jl .LBB6_20
.LBB6_21:
    .byte 0x42,0x8d,0x04,0xbd,0x00,0x00,0x00,0x00 # lea eax, [4*r15]
    .byte 0x4c,0x63,0xf0                       # movsxd r14, eax
    .byte 0x31,0xf6                            # xor esi, esi
.LBB6_22:                               .byte 0x41,0x8d,0x04,0x37                  # lea eax, [r15 + rsi]
    .byte 0x41,0x0f,0xaf,0x44,0x24,0x08        # imul eax, dword ptr [r12 + 8]
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x49,0x03,0x4c,0x24,0x10             # add rcx, qword ptr [r12 + 16]
    .byte 0x4c,0x01,0xf1                       # add rcx, r14
    .byte 0x4c,0x63,0x47,0x08                  # movsxd r8, dword ptr [rdi + 8]
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x0f,0xaf,0xc6                       # imul eax, esi
    .byte 0x48,0x63,0xd0                       # movsxd rdx, eax
    .byte 0x48,0x03,0x57,0x10                  # add rdx, qword ptr [rdi + 16]
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xff,0xc6                            # inc esi
    .byte 0x41,0x39,0xf5                       # cmp r13d, esi
    jne .LBB6_22
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x80,0x78,0x14,0x00                  # cmp byte ptr [rax + 20], 0
    je .LBB6_32
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x69,0xc9,0x0d,0x66,0x19,0x00        # imul ecx, ecx, 1664525
    .byte 0x81,0xc1,0x5f,0xf3,0x6e,0x3c        # add ecx, 1013904223
    .byte 0x48,0x69,0xc1,0xd3,0x4d,0x62,0x10   # imul rax, rcx, 274877907
    .byte 0x48,0xc1,0xe8,0x26                  # shr rax, 38
    .byte 0x69,0xc0,0xe8,0x03,0x00,0x00        # imul eax, eax, 1000
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    # kill: def $ecx killed $ecx killed $rcx
    .byte 0x29,0xc1                            # sub ecx, eax
    .byte 0xf2,0x0f,0x2a,0xc9                  # cvtsi2sd xmm1, ecx
    .byte 0xf2,0x41,0x0f,0x5e,0xc9             # divsd xmm1, xmm9
    .byte 0xf2,0x41,0x0f,0x58,0xca             # addsd xmm1, xmm10
    .byte 0xf2,0x41,0x0f,0x59,0xcb             # mulsd xmm1, xmm11
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x41,0xb8,0x01,0x02,0x03,0x00        # mov r8d, 197121
    .byte 0xe8 ; .long xedit_rotate_arbitrary-.-4 # call xedit_rotate_arbitrary
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0x7c,0x24,0x30             # mov rdi, qword ptr [rsp + 48]
    je .LBB6_34
    .byte 0x8b,0x08                            # mov ecx, dword ptr [rax]
    .byte 0x8b,0x50,0x04                       # mov edx, dword ptr [rax + 4]
    .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x44,0x0f,0xaf,0xc1                  # imul r8d, ecx
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB6_33
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB6_28
.LBB6_27:
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x41,0x89,0xd2                       # mov r10d, edx
    .byte 0x44,0x0f,0xaf,0xd1                  # imul r10d, ecx
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x41,0x83,0xc1,0x04                  # add r9d, 4
    .byte 0x4d,0x39,0xd0                       # cmp r8, r10
    jge .LBB6_33
.LBB6_28:                               .byte 0x4c,0x8b,0x50,0x10                  # mov r10, qword ptr [rax + 16]
    .byte 0x4d,0x63,0xd9                       # movsxd r11, r9d
    .byte 0x43,0x80,0x7c,0x1a,0x02,0x01        # cmp byte ptr [r10 + r11 + 2], 1
    jne .LBB6_27
    .byte 0x43,0x80,0x7c,0x1a,0x01,0x02        # cmp byte ptr [r10 + r11 + 1], 2
    jne .LBB6_27
    .byte 0x43,0x80,0x3c,0x1a,0x03             # cmp byte ptr [r10 + r11], 3
    jne .LBB6_27
    .byte 0x43,0xc6,0x44,0x1a,0x03,0x00        # mov byte ptr [r10 + r11 + 3], 0
    .byte 0x8b,0x08                            # mov ecx, dword ptr [rax]
    .byte 0x8b,0x50,0x04                       # mov edx, dword ptr [rax + 4]
    jmp .LBB6_27
.LBB6_32:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x8b,0x7c,0x24,0x30             # mov rdi, qword ptr [rsp + 48]
    jmp .LBB6_35
.LBB6_33:
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    jmp .LBB6_35
.LBB6_34:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
.LBB6_35:
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xf7,0x74,0x24,0x50                  # div dword ptr [rsp + 80]
    .byte 0x44,0x8b,0x59,0x04                  # mov r11d, dword ptr [rcx + 4]
    .byte 0x45,0x85,0xdb                       # test r11d, r11d
    jle .LBB6_13
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc2                  # cvtsi2sd xmm0, edx
    .byte 0xf2,0x41,0x0f,0x58,0xc4             # addsd xmm0, xmm12
    .byte 0xf2,0x41,0x0f,0x59,0xc0             # mulsd xmm0, xmm8
    .byte 0xf2,0x44,0x0f,0x2c,0xd0             # cvttsd2si r10d, xmm0
    .byte 0x44,0x8b,0x01                       # mov r8d, dword ptr [rcx]
    .byte 0x44,0x89,0xc2                       # mov edx, r8d
    .byte 0xc1,0xea,0x1f                       # shr edx, 31
    .byte 0x44,0x01,0xc2                       # add edx, r8d
    .byte 0xd1,0xfa                            # sar edx
    .byte 0xf7,0xda                            # neg edx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x41,0x0f,0x58,0xc4             # addsd xmm0, xmm12
    .byte 0xf2,0x0f,0x59,0xc6                  # mulsd xmm0, xmm6
    .byte 0xf2,0x0f,0x2c,0xc0                  # cvttsd2si eax, xmm0
    .byte 0x45,0x89,0xd9                       # mov r9d, r11d
    .byte 0x41,0xc1,0xe9,0x1f                  # shr r9d, 31
    .byte 0x45,0x01,0xd9                       # add r9d, r11d
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x44,0x29,0xc8                       # sub eax, r9d
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x8d,0x78,0x08                       # lea edi, [rax + 8]
    .byte 0x8d,0x04,0x95,0x00,0x00,0x00,0x00   # lea eax, [4*rdx]
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x46,0x8d,0x34,0x90                  # lea r14d, [rax + 4*r10]
    .byte 0x41,0x83,0xc6,0x1c                  # add r14d, 28
    .byte 0x4c,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], r10
    .byte 0x45,0x8d,0x24,0x12                  # lea r12d, [r10 + rdx]
    .byte 0x41,0x83,0xc4,0x07                  # add r12d, 7
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    jmp .LBB6_39
.LBB6_37:
    .byte 0x44,0x8b,0x59,0x04                  # mov r11d, dword ptr [rcx + 4]
.LBB6_38:
    .byte 0x41,0xff,0xc5                       # inc r13d
    .byte 0x45,0x39,0xdd                       # cmp r13d, r11d
    jge .LBB6_46
.LBB6_39:                               .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB6_38
    .byte 0x41,0x89,0xfb                       # mov r11d, edi
    .byte 0x45,0x01,0xeb                       # add r11d, r13d
    .byte 0x41,0x0f,0x99,0xc1                  # setns r9b
    .byte 0x44,0x3b,0x5c,0x24,0x2c             # cmp r11d, dword ptr [rsp + 44]
    .byte 0x41,0x0f,0x9c,0xc7                  # setl r15b
    .byte 0x45,0x20,0xcf                       # and r15b, r9b
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB6_42
.LBB6_41:
    .byte 0x49,0xff,0xc2                       # inc r10
    .byte 0x49,0x63,0xc0                       # movsxd rax, r8d
    .byte 0x41,0x83,0xc1,0x04                  # add r9d, 4
    .byte 0x49,0x39,0xc2                       # cmp r10, rax
    jge .LBB6_37
.LBB6_42:                               .byte 0x8b,0x71,0x08                       # mov esi, dword ptr [rcx + 8]
    .byte 0x41,0x0f,0xaf,0xf5                  # imul esi, r13d
    .byte 0x48,0x63,0xf6                       # movsxd rsi, esi
    .byte 0x48,0x03,0x71,0x10                  # add rsi, qword ptr [rcx + 16]
    .byte 0x49,0x63,0xc1                       # movsxd rax, r9d
    .byte 0x80,0x7c,0x30,0x03,0x00             # cmp byte ptr [rax + rsi + 3], 0
    jns .LBB6_41
    .byte 0x48,0x8b,0x44,0x24,0x20             # mov rax, qword ptr [rsp + 32]
    .byte 0x80,0x78,0x15,0x01                  # cmp byte ptr [rax + 21], 1
    jne .LBB6_41
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x44,0x01,0xd0                       # add eax, r10d
    .byte 0x40,0x0f,0x99,0xc6                  # setns sil
    .byte 0x39,0xe8                            # cmp eax, ebp
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x44,0x20,0xfe                       # and sil, r15b
    .byte 0x40,0x20,0xc6                       # and sil, al
    .byte 0x40,0x80,0xfe,0x01                  # cmp sil, 1
    jne .LBB6_41
    .byte 0x8b,0x43,0x08                       # mov eax, dword ptr [rbx + 8]
    .byte 0x41,0x0f,0xaf,0xc3                  # imul eax, r11d
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x03,0x43,0x10                  # add rax, qword ptr [rbx + 16]
    .byte 0x47,0x8d,0x04,0x0e                  # lea r8d, [r14 + r9]
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x41,0x0f,0xb6,0x34,0x00             # movzx esi, byte ptr [r8 + rax]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc6                  # cvtsi2sd xmm0, esi
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0xf2,0x0f,0x2c,0xf0                  # cvttsd2si esi, xmm0
    .byte 0x41,0x88,0x34,0x00                  # mov byte ptr [r8 + rax], sil
    .byte 0x41,0x0f,0xb6,0x74,0x00,0x01        # movzx esi, byte ptr [r8 + rax + 1]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc6                  # cvtsi2sd xmm0, esi
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0xf2,0x0f,0x2c,0xf0                  # cvttsd2si esi, xmm0
    .byte 0x41,0x88,0x74,0x00,0x01             # mov byte ptr [r8 + rax + 1], sil
    .byte 0x41,0x0f,0xb6,0x74,0x00,0x02        # movzx esi, byte ptr [r8 + rax + 2]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc6                  # cvtsi2sd xmm0, esi
    .byte 0xf2,0x41,0x0f,0x59,0xc5             # mulsd xmm0, xmm13
    .byte 0xf2,0x0f,0x2c,0xf0                  # cvttsd2si esi, xmm0
    .byte 0x41,0x88,0x74,0x00,0x02             # mov byte ptr [r8 + rax + 2], sil
    .byte 0x44,0x8b,0x01                       # mov r8d, dword ptr [rcx]
    jmp .LBB6_41
.LBB6_46:
    .byte 0x45,0x85,0xdb                       # test r11d, r11d
    .byte 0x44,0x8b,0x6c,0x24,0x2c             # mov r13d, dword ptr [rsp + 44]
    .byte 0x4c,0x8b,0x64,0x24,0x58             # mov r12, qword ptr [rsp + 88]
    jle .LBB6_13
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x4c,0x8b,0x4c,0x24,0x40             # mov r9, qword ptr [rsp + 64]
    .byte 0x45,0x8d,0x14,0x81                  # lea r10d, [r9 + 4*rax]
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB6_50
.LBB6_48:
    .byte 0x44,0x8b,0x59,0x04                  # mov r11d, dword ptr [rcx + 4]
.LBB6_49:
    .byte 0x41,0xff,0xc1                       # inc r9d
    .byte 0x45,0x39,0xd9                       # cmp r9d, r11d
    jge .LBB6_13
.LBB6_50:                               .byte 0x44,0x89,0xcf                       # mov edi, r9d
    .byte 0x44,0x01,0xe7                       # add edi, r12d
    js .LBB6_49
    .byte 0x44,0x39,0xef                       # cmp edi, r13d
    jge .LBB6_49
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB6_49
    .byte 0x45,0x31,0xdb                       # xor r11d, r11d
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB6_55
.LBB6_54:
    .byte 0x49,0xff,0xc3                       # inc r11
    .byte 0x49,0x63,0xc0                       # movsxd rax, r8d
    .byte 0x41,0x83,0xc6,0x04                  # add r14d, 4
    .byte 0x49,0x39,0xc3                       # cmp r11, rax
    jge .LBB6_48
.LBB6_55:                               .byte 0x89,0xd0                            # mov eax, edx
    .byte 0x44,0x01,0xd8                       # add eax, r11d
    .byte 0x40,0x0f,0x98,0xc6                  # sets sil
    .byte 0x39,0xe8                            # cmp eax, ebp
    .byte 0x0f,0x9d,0xc0                       # setge al
    .byte 0x40,0x08,0xf0                       # or al, sil
    jne .LBB6_54
    .byte 0x8b,0x41,0x08                       # mov eax, dword ptr [rcx + 8]
    .byte 0x41,0x0f,0xaf,0xc1                  # imul eax, r9d
    .byte 0x48,0x63,0xf0                       # movsxd rsi, eax
    .byte 0x48,0x03,0x71,0x10                  # add rsi, qword ptr [rcx + 16]
    .byte 0x4d,0x63,0xfe                       # movsxd r15, r14d
    .byte 0x41,0x80,0x7c,0x37,0x03,0x00        # cmp byte ptr [r15 + rsi + 3], 0
    jns .LBB6_54
    .byte 0x8b,0x43,0x08                       # mov eax, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xc7                       # imul eax, edi
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x03,0x43,0x10                  # add rax, qword ptr [rbx + 16]
    .byte 0x47,0x8d,0x04,0x32                  # lea r8d, [r10 + r14]
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x42,0x8b,0x34,0x3e                  # mov esi, dword ptr [rsi + r15]
    .byte 0x41,0x89,0x34,0x00                  # mov dword ptr [r8 + rax], esi
    .byte 0x44,0x8b,0x01                       # mov r8d, dword ptr [rcx]
    jmp .LBB6_54
    .seh_endproc

# xcreate_set_wallpaper(image_path, style_mode)
    .def xcreate_set_wallpaper; .scl 2; .type 32; .endef
    .globl xcreate_set_wallpaper
    .p2align 2
xcreate_set_wallpaper:
    .seh_proc xcreate_set_wallpaper
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x50,0x04,0x00,0x00   # sub rsp, 1104
    .seh_stackalloc 1104
    .seh_endprologue
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x48,0x04,0x00,0x00 # mov qword ptr [rsp + 1096], rax
    .byte 0x48,0x8d,0xbc,0x24,0x40,0x02,0x00,0x00 # lea rdi, [rsp + 576]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_sxImageMachine_wallpaper_bmp_d3fe3901-.-4 # lea r9, [rip + W_sxImageMachine_wallpaper_bmp_d3fe3901]
    .byte 0x48,0x8d,0x4c,0x24,0x38             # lea rcx, [rsp + 56]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_6
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x5f,0x00,0x00,0x00        # mov r8d, 95
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x40,0x84,0xff                       # test dil, dil
    je .LBB7_2
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Control_Panel_Desktop_6a33699c-.-4 # lea rdx, [rip + W_Control_Panel_Desktop_6a33699c]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB7_5
    .byte 0x83,0xfe,0x02                       # cmp esi, 2
    .byte 0x48,0x8d,0x3d ; .long W_0_50a15c47-.-4 # lea rdi, [rip + W_0_50a15c47]
    .byte 0x48,0x8d,0x05 ; .long W_10_b67f7055-.-4 # lea rax, [rip + W_10_b67f7055]
    .byte 0x48,0x0f,0x44,0xc7                  # cmove rax, rdi
    .byte 0x83,0xfe,0x01                       # cmp esi, 1
    .byte 0x48,0x8d,0x35 ; .long W_6_9b71ec12-.-4 # lea rsi, [rip + W_6_9b71ec12]
    .byte 0x48,0x0f,0x45,0xf0                  # cmovne rsi, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0x8d,0x15 ; .long W_WallpaperStyle_dee7046c-.-4 # lea rdx, [rip + W_WallpaperStyle_dee7046c]
    .byte 0x48,0x8b,0x35 ; .long __imp_RegSetValueExW-.-4 # mov rsi, qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xc7,0x44,0x24,0x28,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 4
    .byte 0x48,0x8d,0x15 ; .long W_TileWallpaper_5bfabbd3-.-4 # lea rdx, [rip + W_TileWallpaper_5bfabbd3]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB7_5:
    .byte 0x4c,0x8d,0x44,0x24,0x38             # lea r8, [rsp + 56]
    .byte 0xb9,0x14,0x00,0x00,0x00             # mov ecx, 20
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0x03,0x00,0x00,0x00        # mov r9d, 3
    .byte 0xff,0x15 ; .long __imp_SystemParametersInfoW-.-4 # call qword ptr [rip + __imp_SystemParametersInfoW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x95,0xc7                  # setne dil
    jmp .LBB7_6
.LBB7_2:
    .byte 0x31,0xff                            # xor edi, edi
.LBB7_6:
    .byte 0x48,0x8b,0x84,0x24,0x48,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1096]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB7_8
    .byte 0x89,0xf8                            # mov eax, edi
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x50,0x04,0x00,0x00   # add rsp, 1104
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_8:
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1096]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xcreate_export_email(files, count, max_dim, quality, out_dir, first_out_file)
    .def xcreate_export_email; .scl 2; .type 32; .endef
    .globl xcreate_export_email
    .p2align 2
xcreate_export_email:
    .seh_proc xcreate_export_email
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
    .byte 0x48,0x81,0xec,0x78,0x04,0x00,0x00   # sub rsp, 1144
    .seh_stackalloc 1144
    .byte 0x66,0x0f,0x29,0xb4,0x24,0x60,0x04,0x00,0x00 # movapd xmmword ptr [rsp + 1120], xmm6
    .seh_savexmm xmm6, 1120
    .seh_endprologue
    .byte 0x44,0x89,0x4c,0x24,0x3c             # mov dword ptr [rsp + 60], r9d
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x89,0xd5                            # mov ebp, edx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0xb4,0x24,0xe8,0x04,0x00,0x00 # mov rsi, qword ptr [rsp + 1256]
    .byte 0x48,0x8b,0x8c,0x24,0xe0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1248]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x58,0x04,0x00,0x00 # mov qword ptr [rsp + 1112], rax
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB8_2
    .byte 0x66,0xc7,0x06,0x00,0x00             # mov word ptr [rsi], 0
.LBB8_2:
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB8_16
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0xf2,0x0f,0x2a,0xf7                  # cvtsi2sd xmm6, edi
    .byte 0x89,0xee                            # mov esi, ebp
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x4c,0x8d,0x2d ; .long W_image_8d9f9375-.-4 # lea r13, [rip + W_image_8d9f9375]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    jmp .LBB8_4
.LBB8_13:
    .byte 0x41,0xff,0xc4                       # inc r12d
.LBB8_14:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB8_15:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x4c,0x39,0xf6                       # cmp rsi, r14
    je .LBB8_16
.LBB8_4:  # inner loop
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x4a,0x8b,0x0c,0xf3                  # mov rcx, qword ptr [rbx + 8*r14]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_15
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB8_10
    .byte 0x41,0x8b,0x07                       # mov eax, dword ptr [r15]
    .byte 0x41,0x8b,0x4f,0x04                  # mov ecx, dword ptr [r15 + 4]
    .byte 0x39,0xf8                            # cmp eax, edi
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x39,0xf9                            # cmp ecx, edi
    .byte 0x41,0x0f,0x9f,0xc0                  # setg r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB8_10
    .byte 0x4c,0x89,0xee                       # mov rsi, r13
    .byte 0x39,0xc8                            # cmp eax, ecx
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc1                  # cvtsi2sd xmm0, ecx
    .byte 0x0f,0x4f,0xc8                       # cmovg ecx, eax
    .byte 0xf2,0x0f,0x2a,0xc9                  # cvtsi2sd xmm1, ecx
    .byte 0x66,0x0f,0x28,0xd6                  # movapd xmm2, xmm6
    .byte 0xf2,0x0f,0x5e,0xd1                  # divsd xmm2, xmm1
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x44,0x0f,0x2c,0xc0             # cvttsd2si r8d, xmm0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x0f,0x2a,0xc0                  # cvtsi2sd xmm0, eax
    .byte 0xf2,0x0f,0x59,0xc2                  # mulsd xmm0, xmm2
    .byte 0xf2,0x0f,0x2c,0xd0                  # cvttsd2si edx, xmm0
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_9
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0x89,0xef                       # mov r15, rbp
.LBB8_9:
    .byte 0x49,0x89,0xf5                       # mov r13, rsi
    .byte 0x48,0x8b,0x74,0x24,0x40             # mov rsi, qword ptr [rsp + 64]
.LBB8_10:
    .byte 0x4a,0x8b,0x0c,0xf3                  # mov rcx, qword ptr [rbx + 8*r14]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x49,0x0f,0x44,0xc5                  # cmove rax, r13
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0xac,0x24,0x50,0x02,0x00,0x00 # lea rbp, [rsp + 592]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_PathRemoveExtensionW-.-4 # call qword ptr [rip + __imp_PathRemoveExtensionW]
    .byte 0x48,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], rbp
    .byte 0x48,0x8b,0x84,0x24,0xe0,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1248]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x6c,0x24,0x48             # lea rbp, [rsp + 72]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_email_jpg_e1b43de0-.-4 # lea r9, [rip + W_s_s_email_jpg_e1b43de0]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x44,0x8b,0x44,0x24,0x3c             # mov r8d, dword ptr [rsp + 60]
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    je .LBB8_14
    .byte 0x48,0x83,0xbc,0x24,0xe8,0x04,0x00,0x00,0x00 # cmp qword ptr [rsp + 1256], 0
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x45,0x85,0xe4                       # test r12d, r12d
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB8_13
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8b,0x8c,0x24,0xe8,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1256]
    .byte 0x4c,0x8d,0x44,0x24,0x48             # lea r8, [rsp + 72]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB8_13
.LBB8_16:
    .byte 0x48,0x8b,0x84,0x24,0x58,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1112]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB8_18
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x0f,0x28,0xb4,0x24,0x60,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1120]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x04,0x00,0x00   # add rsp, 1144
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
.LBB8_18:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1112]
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

    .section .rdata,"dr",discard,W_04d_c72d5e14
    .globl W_04d_c72d5e14
    .p2align 1, 0x0
W_04d_c72d5e14:
    # '%04d'
    .short 37,48,52,100,0

    .section .rdata,"dr",discard,W_02d_9f245e26
    .globl W_02d_9f245e26
    .p2align 1, 0x0
W_02d_9f245e26:
    # '%02d'
    .short 37,48,50,100,0

    .section .rdata,"dr",discard,W_0_d_1a54950c
    .globl W_0_d_1a54950c
    .p2align 1, 0x0
W_0_d_1a54950c:
    # '%0*d'
    .short 37,48,42,100,0

    .section .rdata,"dr",discard,W_s_s_s_78a195a3
    .globl W_s_s_s_78a195a3
    .p2align 1, 0x0
W_s_s_s_78a195a3:
    # '%s\\%s.%s'
    .short 37,115,92,37,115,46,37,115,0

    .section .rdata,"dr",discard,W_symbol_48009948
    .globl W_symbol_48009948
    .p2align 1, 0x0
W_symbol_48009948:
    # '\\/:*?"<>|'
    .short 92,47,58,42,63,34,60,62,124,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_s_s_s_a102661d
    .globl W_s_s_s_a102661d
    .p2align 1, 0x0
W_s_s_s_a102661d:
    # '%s\\%s%s'
    .short 37,115,92,37,115,37,115,0

    .section .rdata,"dr",discard,W_s_ximg_ren_u_d_s_2cae6bb8
    .globl W_s_ximg_ren_u_d_s_2cae6bb8
    .p2align 1, 0x0
W_s_ximg_ren_u_d_s_2cae6bb8:
    # '%s\\.ximg_ren_%u_%d%s'
    .short 37,115,92,46,120,105,109,103,95,114,101,110,95,37,117,95
    .short 37,100,37,115,0

    .section .rdata,"dr",discard,W_Segoe_UI_41019747
    .globl W_Segoe_UI_41019747
    .p2align 1, 0x0
W_Segoe_UI_41019747:
    # 'Segoe UI'
    .short 83,101,103,111,101,32,85,73,0

    .section .rdata,"dr",discard,W_s_dx_d_5dda0d86
    .globl W_s_dx_d_5dda0d86
    .p2align 1, 0x0
W_s_dx_d_5dda0d86:
    # '%s\n%dx%d'
    .short 37,115,10,37,100,120,37,100,0

    .section .rdata,"dr",discard,W_dx_d_670d8a8d
    .globl W_dx_d_670d8a8d
    .p2align 1, 0x0
W_dx_d_670d8a8d:
    # '%dx%d'
    .short 37,100,120,37,100,0

    .section .rdata,"dr",discard,W_pdf_149f6890
    .globl W_pdf_149f6890
    .p2align 1, 0x0
W_pdf_149f6890:
    # '.pdf'
    .short 46,112,100,102,0

    .section .rdata,"dr",discard,W_png_b6f8b36b
    .globl W_png_b6f8b36b
    .p2align 1, 0x0
W_png_b6f8b36b:
    # '.png'
    .short 46,112,110,103,0

    .section .rdata,"dr",discard,W_s_s_page_d_s_77c65eab
    .globl W_s_s_page_d_s_77c65eab
    .p2align 1, 0x0
W_s_s_page_d_s_77c65eab:
    # '%s\\%s_page%d%s'
    .short 37,115,92,37,115,95,112,97,103,101,37,100,37,115,0

    .section .rdata,"dr",discard,W_sxImageMachine_wallpaper_bmp_d3fe3901
    .globl W_sxImageMachine_wallpaper_bmp_d3fe3901
    .p2align 1, 0x0
W_sxImageMachine_wallpaper_bmp_d3fe3901:
    # '%sxImageMachine_wallpaper.bmp'
    .short 37,115,120,73,109,97,103,101,77,97,99,104,105,110,101,95
    .short 119,97,108,108,112,97,112,101,114,46,98,109,112,0

    .section .rdata,"dr",discard,W_Control_Panel_Desktop_6a33699c
    .globl W_Control_Panel_Desktop_6a33699c
    .p2align 1, 0x0
W_Control_Panel_Desktop_6a33699c:
    # 'Control Panel\\Desktop'
    .short 67,111,110,116,114,111,108,32,80,97,110,101,108,92,68,101
    .short 115,107,116,111,112,0

    .section .rdata,"dr",discard,W_6_9b71ec12
    .globl W_6_9b71ec12
    .p2align 2, 0x0
W_6_9b71ec12:
    # '6'
    .short 54,0

    .section .rdata,"dr",discard,W_0_50a15c47
    .globl W_0_50a15c47
    .p2align 2, 0x0
W_0_50a15c47:
    # '0'
    .short 48,0

    .section .rdata,"dr",discard,W_10_b67f7055
    .globl W_10_b67f7055
    .p2align 2, 0x0
W_10_b67f7055:
    # '10'
    .short 49,48,0

    .section .rdata,"dr",discard,W_WallpaperStyle_dee7046c
    .globl W_WallpaperStyle_dee7046c
    .p2align 1, 0x0
W_WallpaperStyle_dee7046c:
    # 'WallpaperStyle'
    .short 87,97,108,108,112,97,112,101,114,83,116,121,108,101,0

    .section .rdata,"dr",discard,W_TileWallpaper_5bfabbd3
    .globl W_TileWallpaper_5bfabbd3
    .p2align 1, 0x0
W_TileWallpaper_5bfabbd3:
    # 'TileWallpaper'
    .short 84,105,108,101,87,97,108,108,112,97,112,101,114,0

    .section .rdata,"dr",discard,W_s_s_email_jpg_e1b43de0
    .globl W_s_s_email_jpg_e1b43de0
    .p2align 1, 0x0
W_s_s_email_jpg_e1b43de0:
    # '%s\\%s_email.jpg'
    .short 37,115,92,37,115,95,101,109,97,105,108,46,106,112,103,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_image_8d9f9375
    .globl W_image_8d9f9375
    .p2align 1, 0x0
W_image_8d9f9375:
    # 'image'
    .short 105,109,97,103,101,0
    .globl _fltused
