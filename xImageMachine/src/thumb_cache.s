# xImageMachine | Windows x64
# Bounded disk thumbnail cache and compaction.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "thumb_cache.s"

# xthumb_cache_set_limits(max_bytes, max_entries)
    .def xthumb_cache_set_limits; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xthumb_cache_set_limits
    .globl xthumb_cache_set_limits
    .p2align 2
xthumb_cache_set_limits:
    .seh_proc xthumb_cache_set_limits
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x89,0xd6                            # mov esi, edx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8d,0x1d ; .long g_tc-.-4      # lea rbx, [rip + g_tc]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0x48,0x81,0xff,0x00,0x20,0x00,0x00   # cmp rdi, 8192
    .byte 0xb8,0x00,0x00,0x00,0x08             # mov eax, 134217728
    .byte 0x48,0x0f,0x43,0xc7                  # cmovae rax, rdi
    .byte 0x48,0x89,0x05 ; .long g_tc+1632-.-4 # mov qword ptr [rip + g_tc+1632], rax
    .byte 0x83,0xfe,0x04                       # cmp esi, 4
    .byte 0xb8,0x80,0x3e,0x00,0x00             # mov eax, 16000
    .byte 0x0f,0x4d,0xc6                       # cmovge eax, esi
    .byte 0x89,0x05 ; .long g_tc+1640-.-4      # mov dword ptr [rip + g_tc+1640], eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_ReleaseSRWLockExclusive-.-4 # rex64 jmp qword ptr [rip + __imp_ReleaseSRWLockExclusive]
    .seh_endproc
    .text

# xthumb_cache_init(cache_dir)
    .def xthumb_cache_init; .scl 2; .type 32; .endef
    .globl xthumb_cache_init
    .p2align 2
xthumb_cache_init:
    .seh_proc xthumb_cache_init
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
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB1_35
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    je .LBB1_35
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x48,0x8d,0x0d ; .long g_tc+10-.-4   # lea rcx, [rip + g_tc+10]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0x4c,0x8d,0x0d ; .long W_s_xthumbs_v1_dat_98652149-.-4 # lea r9, [rip + W_s_xthumbs_v1_dat_98652149]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0x8d,0x0d ; .long g_tc+1050-.-4 # lea rcx, [rip + g_tc+1050]
    .byte 0x4c,0x8d,0x0d ; .long W_s_xthumbs_v1_idx_be8f6d50-.-4 # lea r9, [rip + W_s_xthumbs_v1_idx_be8f6d50]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc6,0x05 ; .long g_tc+8-.-5 ; .byte 0x01 # mov byte ptr [rip + g_tc+8], 1
    .byte 0x48,0xc7,0x05 ; .long g_tc+1600-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_tc+1600], 0
    .byte 0xc7,0x05 ; .long g_tc+1620-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_tc+1620], 0
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x00 # mov byte ptr [rip + g_tc+1624], 0
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB1_5
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x40 # mov dword ptr [rsp + 40], 1073741952
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xba,0x00,0x00,0x00,0xc0             # mov edx, -1073741824
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x05 ; .long g_tc+1576-.-4 # mov qword ptr [rip + g_tc+1576], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB1_32
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetFileSizeEx-.-4 # call qword ptr [rip + __imp_GetFileSizeEx]
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x48,0xca                  # cmovs rcx, rdx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x48,0x89,0x0d ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rcx
.LBB1_5:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x48,0x8d,0x0d ; .long g_tc+1050-.-4 # lea rcx, [rip + g_tc+1050]
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB1_28
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0x4c,0x8d,0x4c,0x24,0x3c             # lea r9, [rsp + 60]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x8b,0x4c,0x24,0x3c                  # mov ecx, dword ptr [rsp + 60]
    .byte 0x83,0xf1,0x10                       # xor ecx, 16
    .byte 0x8b,0x54,0x24,0x40                  # mov edx, dword ptr [rsp + 64]
    .byte 0x44,0x8b,0x44,0x24,0x44             # mov r8d, dword ptr [rsp + 68]
    .byte 0x81,0xf2,0x58,0x54,0x49,0x31        # xor edx, 826889304
    .byte 0x09,0xca                            # or edx, ecx
    .byte 0x41,0x83,0xf0,0x01                  # xor r8d, 1
    .byte 0x41,0x09,0xd0                       # or r8d, edx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x8b,0x7c,0x24,0x48                  # mov edi, dword ptr [rsp + 72]
    .byte 0x8d,0x57,0xff                       # lea edx, [rdi - 1]
    .byte 0x81,0xfa,0x40,0x0d,0x03,0x00        # cmp edx, 200000
    .byte 0x0f,0x92,0xc2                       # setb dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB1_27
    .byte 0x48,0xc1,0xe7,0x06                  # shl rdi, 6
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x89,0x05 ; .long g_tc+1592-.-4 # mov qword ptr [rip + g_tc+1592], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB1_27
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x3c             # lea r9, [rsp + 60]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_26
    .byte 0x39,0x7c,0x24,0x3c                  # cmp dword ptr [rsp + 60], edi
    jne .LBB1_26
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x8b,0x4c,0x24,0x48                  # mov ecx, dword ptr [rsp + 72]
    .byte 0xba,0x00,0x00,0x00,0x00             # mov edx, 0
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_20
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x34,0x00,0x00,0x00        # mov r8d, 52
    .byte 0x4c,0x8b,0x0d ; .long g_tc+1592-.-4 # mov r9, qword ptr [rip + g_tc+1592]
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    .byte 0x45,0x31,0xdb                       # xor r11d, r11d
    jmp .LBB1_12
.LBB1_28:
    .byte 0x48,0x83,0x3d ; .long g_tc+1584-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_tc+1584], 0
    je .LBB1_32
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0xc7,0x05 ; .long g_tc+1576-.-8 ; .byte 0xff,0xff,0xff,0xff # mov qword ptr [rip + g_tc+1576], -1
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0x48,0xc7,0x05 ; .long g_tc+1584-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_tc+1584], 0
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB1_32
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x40 # mov dword ptr [rsp + 40], 1073741952
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xba,0x00,0x00,0x00,0xc0             # mov edx, -1073741824
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x05 ; .long g_tc+1576-.-4 # mov qword ptr [rip + g_tc+1576], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB1_32
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetFileSizeEx-.-4 # call qword ptr [rip + __imp_GetFileSizeEx]
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x48,0xca                  # cmovs rcx, rdx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x48,0x89,0x0d ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rcx
    .byte 0x48,0x83,0x3d ; .long g_tc+1608-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_tc+1608], 0
    jne .LBB1_34
    jmp .LBB1_33
.LBB1_17:
    .byte 0x49,0x01,0xfb                       # add r11, rdi
    .byte 0xff,0xc2                            # inc edx
.LBB1_18:
    .byte 0x49,0xff,0xc2                       # inc r10
    .byte 0x49,0x83,0xc0,0x40                  # add r8, 64
    .byte 0x4c,0x39,0xd1                       # cmp rcx, r10
    je .LBB1_19
.LBB1_12:  # inner loop
    .byte 0x43,0x8b,0x7c,0x01,0xf4             # mov edi, dword ptr [r9 + r8 - 12]
    .byte 0x8d,0x9f,0xff,0xff,0xdf,0xff        # lea ebx, [rdi - 2097153]
    .byte 0x81,0xfb,0x00,0x00,0xe0,0xff        # cmp ebx, -2097152
    jb .LBB1_18
    .byte 0x4b,0x8b,0x5c,0x01,0xec             # mov rbx, qword ptr [r9 + r8 - 20]
    .byte 0x48,0x01,0xfb                       # add rbx, rdi
    .byte 0x48,0x3b,0x1d ; .long g_tc+1584-.-4 # cmp rbx, qword ptr [rip + g_tc+1584]
    ja .LBB1_18
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x43,0x2b,0x1c,0x01                  # sub ebx, dword ptr [r9 + r8]
    .byte 0x40,0x0f,0x97,0xc5                  # seta bpl
    .byte 0x81,0xfb,0x01,0x8d,0x27,0x00        # cmp ebx, 2592001
    .byte 0x0f,0x93,0xc3                       # setae bl
    .byte 0x40,0x84,0xdd                       # test bpl, bl
    jne .LBB1_18
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x49,0x39,0xda                       # cmp r10, rbx
    je .LBB1_17
    .byte 0x4b,0x8d,0x3c,0x01                  # lea rdi, [r9 + r8]
    .byte 0x48,0x83,0xc7,0xcc                  # add rdi, -52
    .byte 0x48,0x63,0xda                       # movsxd rbx, edx
    .byte 0x48,0xc1,0xe3,0x06                  # shl rbx, 6
    .byte 0x0f,0x10,0x07                       # movups xmm0, xmmword ptr [rdi]
    .byte 0x0f,0x10,0x4f,0x10                  # movups xmm1, xmmword ptr [rdi + 16]
    .byte 0x0f,0x10,0x57,0x20                  # movups xmm2, xmmword ptr [rdi + 32]
    .byte 0x0f,0x10,0x5f,0x30                  # movups xmm3, xmmword ptr [rdi + 48]
    .byte 0x41,0x0f,0x11,0x5c,0x19,0x30        # movups xmmword ptr [r9 + rbx + 48], xmm3
    .byte 0x41,0x0f,0x11,0x54,0x19,0x20        # movups xmmword ptr [r9 + rbx + 32], xmm2
    .byte 0x41,0x0f,0x11,0x4c,0x19,0x10        # movups xmmword ptr [r9 + rbx + 16], xmm1
    .byte 0x41,0x0f,0x11,0x04,0x19             # movups xmmword ptr [r9 + rbx], xmm0
    .byte 0x43,0x8b,0x7c,0x01,0xf4             # mov edi, dword ptr [r9 + r8 - 12]
    .byte 0x4c,0x8b,0x0d ; .long g_tc+1592-.-4 # mov r9, qword ptr [rip + g_tc+1592]
    jmp .LBB1_17
.LBB1_26:
    .byte 0x48,0x8b,0x0d ; .long g_tc+1592-.-4 # mov rcx, qword ptr [rip + g_tc+1592]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0xc7,0x05 ; .long g_tc+1592-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_tc+1592], 0
    jmp .LBB1_27
.LBB1_19:
    .byte 0x49,0x6b,0xfb,0x64                  # imul rdi, r11, 100
.LBB1_20:
    .byte 0x89,0x15 ; .long g_tc+1600-.-4      # mov dword ptr [rip + g_tc+1600], edx
    .byte 0x89,0x0d ; .long g_tc+1604-.-4      # mov dword ptr [rip + g_tc+1604], ecx
    .byte 0x39,0xca                            # cmp edx, ecx
    je .LBB1_22
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x01 # mov byte ptr [rip + g_tc+1624], 1
.LBB1_22:
    .byte 0xe8 ; .long tc_ht_rebuild_locked-.-4 # call tc_ht_rebuild_locked
    .byte 0x48,0x8b,0x15 ; .long g_tc+1584-.-4 # mov rdx, qword ptr [rip + g_tc+1584]
    .byte 0x48,0x81,0xfa,0x01,0x00,0x80,0x00   # cmp rdx, 8388609
    .byte 0x0f,0x93,0xc0                       # setae al
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0x48,0xc1,0xe1,0x06                  # shl rcx, 6
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0x48,0x39,0xcf                       # cmp rdi, rcx
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x48,0x3b,0x15 ; .long g_tc+1632-.-4 # cmp rdx, qword ptr [rip + g_tc+1632]
    ja .LBB1_25
    .byte 0x8b,0x15 ; .long g_tc+1640-.-4      # mov edx, dword ptr [rip + g_tc+1640]
    .byte 0x39,0x15 ; .long g_tc+1600-.-4      # cmp dword ptr [rip + g_tc+1600], edx
    jg .LBB1_25
    .byte 0x20,0xc8                            # and al, cl
    jne .LBB1_25
.LBB1_27:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB1_32:
    .byte 0x48,0x83,0x3d ; .long g_tc+1608-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_tc+1608], 0
    jne .LBB1_34
.LBB1_33:
    .byte 0xe8 ; .long tc_ht_rebuild_locked-.-4 # call tc_ht_rebuild_locked
.LBB1_34:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_ReleaseSRWLockExclusive-.-4 # call qword ptr [rip + __imp_ReleaseSRWLockExclusive]
.LBB1_35:
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB1_37
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_25:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long tc_compact_locked-.-4   # call tc_compact_locked
    .byte 0x48,0x83,0x3d ; .long g_tc+1608-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_tc+1608], 0
    jne .LBB1_34
    jmp .LBB1_33
.LBB1_37:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_shutdown
    .def xthumb_cache_shutdown; .scl 2; .type 32; .endef
    .globl xthumb_cache_shutdown
    .p2align 2
xthumb_cache_shutdown:
    .seh_proc xthumb_cache_shutdown
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_tc+8], 1
    jne .LBB2_4
    .byte 0xe8 ; .long tc_flush_index_locked-.-4 # call tc_flush_index_locked
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0x48,0x83,0xf9,0xff                  # cmp rcx, -1
    je .LBB2_3
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0xc7,0x05 ; .long g_tc+1576-.-8 ; .byte 0xff,0xff,0xff,0xff # mov qword ptr [rip + g_tc+1576], -1
.LBB2_3:
    .byte 0x48,0x8b,0x0d ; .long g_tc+1592-.-4 # mov rcx, qword ptr [rip + g_tc+1592]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x0d ; .long g_tc+1608-.-4 # mov rcx, qword ptr [rip + g_tc+1608]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xc6,0x05 ; .long g_tc+8-.-5 ; .byte 0x00 # mov byte ptr [rip + g_tc+8], 0
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x05 ; .long g_tc+1584-.-4 # movaps xmmword ptr [rip + g_tc+1584], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_tc+1600-.-4 # movaps xmmword ptr [rip + g_tc+1600], xmm0
    .byte 0x0f,0x11,0x05 ; .long g_tc+1609-.-4 # movups xmmword ptr [rip + g_tc+1609], xmm0
.LBB2_4:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_ReleaseSRWLockExclusive-.-4 # rex64 jmp qword ptr [rip + __imp_ReleaseSRWLockExclusive]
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
    jne .LBB3_2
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
.LBB3_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tc_ht_rebuild_locked
    .def tc_ht_rebuild_locked; .scl 3; .type 32; .endef
    .text
    .p2align 2
tc_ht_rebuild_locked:
    .seh_proc tc_ht_rebuild_locked
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x8b,0x05 ; .long g_tc+1600-.-4      # mov eax, dword ptr [rip + g_tc+1600]
    .byte 0x8d,0x04,0x45,0x40,0x00,0x00,0x00   # lea eax, [2*rax + 64]
    .byte 0xb9,0x00,0x01,0x00,0x00             # mov ecx, 256
.LBB4_1:  # inner loop
    .byte 0x89,0xcf                            # mov edi, ecx
    .byte 0x8d,0x0c,0x3f                       # lea ecx, [rdi + rdi]
    .byte 0x39,0xc7                            # cmp edi, eax
    jl .LBB4_1
    .byte 0x48,0x63,0xcf                       # movsxd rcx, edi
    .byte 0x48,0xc1,0xe1,0x02                  # shl rcx, 2
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_12
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB4_5
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x49,0xc1,0xe0,0x02                  # shl r8, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xb2,0xff                            # mov dl, -1
    .byte 0xe8 ; .long memset-.-4              # call memset
.LBB4_5:
    .byte 0x48,0x63,0x05 ; .long g_tc+1600-.-4 # movsxd rax, dword ptr [rip + g_tc+1600]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jle .LBB4_11
    .byte 0x8d,0x4f,0xff                       # lea ecx, [rdi - 1]
    .byte 0x48,0x8b,0x15 ; .long g_tc+1592-.-4 # mov rdx, qword ptr [rip + g_tc+1592]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB4_7
.LBB4_10:
    .byte 0x46,0x89,0x04,0x8e                  # mov dword ptr [rsi + 4*r9], r8d
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x49,0x39,0xc0                       # cmp r8, rax
    je .LBB4_11
.LBB4_7:  # loop
    .byte 0x4d,0x89,0xc1                       # mov r9, r8
    .byte 0x49,0xc1,0xe1,0x06                  # shl r9, 6
    .byte 0x46,0x8b,0x0c,0x0a                  # mov r9d, dword ptr [rdx + r9]
.LBB4_9:                                .byte 0x41,0x21,0xc9                       # and r9d, ecx
    .byte 0x42,0x83,0x3c,0x8e,0xff             # cmp dword ptr [rsi + 4*r9], -1
    je .LBB4_10
    .byte 0x41,0xff,0xc1                       # inc r9d
    jmp .LBB4_9
.LBB4_11:
    .byte 0x48,0x8b,0x0d ; .long g_tc+1608-.-4 # mov rcx, qword ptr [rip + g_tc+1608]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x89,0x35 ; .long g_tc+1608-.-4 # mov qword ptr [rip + g_tc+1608], rsi
    .byte 0x89,0x3d ; .long g_tc+1616-.-4      # mov dword ptr [rip + g_tc+1616], edi
.LBB4_12:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# tc_compact_locked(io_evt)
    .def tc_compact_locked; .scl 3; .type 32; .endef
    .p2align 2
tc_compact_locked:
    .seh_proc tc_compact_locked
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
    .byte 0x48,0x81,0xec,0xd8,0x02,0x00,0x00   # sub rsp, 728
    .seh_stackalloc 728
    .byte 0x0f,0x29,0xbc,0x24,0xc0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 704], xmm7
    .seh_savexmm xmm7, 704
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 688], xmm6
    .seh_savexmm xmm6, 688
    .seh_endprologue
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa8,0x02,0x00,0x00 # mov qword ptr [rsp + 680], rax
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_tc+8], 1
    jne .LBB5_36
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    je .LBB5_36
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x48,0x8b,0x0d ; .long g_tc+1632-.-4 # mov rcx, qword ptr [rip + g_tc+1632]
    .byte 0x48,0x8d,0x0c,0x49                  # lea rcx, [rcx + 2*rcx]
    .byte 0x48,0xc1,0xe9,0x02                  # shr rcx, 2
    .byte 0x48,0x81,0xf9,0x01,0x10,0x00,0x00   # cmp rcx, 4097
    .byte 0x41,0xbc,0x00,0x10,0x00,0x00        # mov r12d, 4096
    .byte 0x4c,0x0f,0x43,0xe1                  # cmovae r12, rcx
    .byte 0x8b,0x0d ; .long g_tc+1640-.-4      # mov ecx, dword ptr [rip + g_tc+1640]
    .byte 0x8d,0x14,0x49                       # lea edx, [rcx + 2*rcx]
    .byte 0x8d,0x0c,0x49                       # lea ecx, [rcx + 2*rcx]
    .byte 0x83,0xc1,0x03                       # add ecx, 3
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x49,0xca                       # cmovns ecx, edx
    .byte 0xc1,0xf9,0x02                       # sar ecx, 2
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x0f,0x4d,0xd1                       # cmovge edx, ecx
    .byte 0x89,0x54,0x24,0x4c                  # mov dword ptr [rsp + 76], edx
    .byte 0x44,0x8b,0x0d ; .long g_tc+1600-.-4 # mov r9d, dword ptr [rip + g_tc+1600]
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    jle .LBB5_13
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0x8b,0x0d ; .long g_tc+1592-.-4 # mov rcx, qword ptr [rip + g_tc+1592]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB5_4
.LBB5_9:
    .byte 0x41,0xff,0xc6                       # inc r14d
.LBB5_10:
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x4d,0x63,0xd1                       # movsxd r10, r9d
    .byte 0x48,0x83,0xc2,0x40                  # add rdx, 64
    .byte 0x4d,0x39,0xd0                       # cmp r8, r10
    jge .LBB5_11
.LBB5_4:  # inner loop
    .byte 0x44,0x8b,0x54,0x11,0x28             # mov r10d, dword ptr [rcx + rdx + 40]
    .byte 0x45,0x8d,0x9a,0xff,0xff,0xdf,0xff   # lea r11d, [r10 - 2097153]
    .byte 0x41,0x81,0xfb,0x00,0x00,0xe0,0xff   # cmp r11d, -2097152
    jb .LBB5_10
    .byte 0x4c,0x03,0x54,0x11,0x20             # add r10, qword ptr [rcx + rdx + 32]
    .byte 0x4c,0x3b,0x15 ; .long g_tc+1584-.-4 # cmp r10, qword ptr [rip + g_tc+1584]
    ja .LBB5_10
    .byte 0x41,0x89,0xc2                       # mov r10d, eax
    .byte 0x44,0x2b,0x54,0x11,0x34             # sub r10d, dword ptr [rcx + rdx + 52]
    .byte 0x41,0x0f,0x97,0xc3                  # seta r11b
    .byte 0x41,0x81,0xfa,0x01,0x8d,0x27,0x00   # cmp r10d, 2592001
    .byte 0x41,0x0f,0x93,0xc2                  # setae r10b
    .byte 0x45,0x84,0xd3                       # test r11b, r10b
    jne .LBB5_10
    .byte 0x45,0x89,0xf2                       # mov r10d, r14d
    .byte 0x4d,0x39,0xd0                       # cmp r8, r10
    je .LBB5_9
    .byte 0x4c,0x8d,0x0c,0x11                  # lea r9, [rcx + rdx]
    .byte 0x4d,0x63,0xd6                       # movsxd r10, r14d
    .byte 0x49,0xc1,0xe2,0x06                  # shl r10, 6
    .byte 0x41,0x0f,0x10,0x01                  # movups xmm0, xmmword ptr [r9]
    .byte 0x41,0x0f,0x10,0x49,0x10             # movups xmm1, xmmword ptr [r9 + 16]
    .byte 0x41,0x0f,0x10,0x51,0x20             # movups xmm2, xmmword ptr [r9 + 32]
    .byte 0x41,0x0f,0x10,0x59,0x30             # movups xmm3, xmmword ptr [r9 + 48]
    .byte 0x42,0x0f,0x11,0x5c,0x11,0x30        # movups xmmword ptr [rcx + r10 + 48], xmm3
    .byte 0x42,0x0f,0x11,0x54,0x11,0x20        # movups xmmword ptr [rcx + r10 + 32], xmm2
    .byte 0x42,0x0f,0x11,0x4c,0x11,0x10        # movups xmmword ptr [rcx + r10 + 16], xmm1
    .byte 0x42,0x0f,0x11,0x04,0x11             # movups xmmword ptr [rcx + r10], xmm0
    .byte 0x48,0x8b,0x0d ; .long g_tc+1592-.-4 # mov rcx, qword ptr [rip + g_tc+1592]
    .byte 0x44,0x8b,0x0d ; .long g_tc+1600-.-4 # mov r9d, dword ptr [rip + g_tc+1600]
    jmp .LBB5_9
.LBB5_11:
    .byte 0x41,0x83,0xfe,0x01                  # cmp r14d, 1
    jle .LBB5_13
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x48,0x8b,0x0d ; .long g_tc+1592-.-4 # mov rcx, qword ptr [rip + g_tc+1592]
    .byte 0x4c,0x8d,0x0d ; .long cmp_rec_lru_desc-.-4 # lea r9, [rip + cmp_rec_lru_desc]
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0xe8 ; .long qsort-.-4               # call qsort
.LBB5_13:
    .byte 0x48,0x8d,0x05 ; .long g_tc+530-.-4  # lea rax, [rip + g_tc+530]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_tmp_ef399a3c-.-4 # lea r9, [rip + W_s_tmp_ef399a3c]
    .byte 0x48,0x8d,0xbc,0x24,0xa0,0x00,0x00,0x00 # lea rdi, [rsp + 160]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x00,0x00,0x00,0x40             # mov edx, 1073741824
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB5_36
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    jle .LBB5_15
    .byte 0x44,0x89,0xf2                       # mov edx, r14d
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0xbb,0x01,0x00,0x00,0x00             # mov ebx, 1
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0xc7,0x44,0x24,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0x64,0x24,0x60             # mov qword ptr [rsp + 96], r12
    .byte 0x48,0x89,0x54,0x24,0x58             # mov qword ptr [rsp + 88], rdx
.LBB5_17:  # inner loop
    .byte 0x48,0x8b,0x05 ; .long g_tc+1592-.-4 # mov rax, qword ptr [rip + g_tc+1592]
    .byte 0x0f,0x10,0x34,0x28                  # movups xmm6, xmmword ptr [rax + rbp]
    .byte 0x0f,0x10,0x7c,0x28,0x10             # movups xmm7, xmmword ptr [rax + rbp + 16]
    .byte 0x4c,0x8b,0x6c,0x28,0x20             # mov r13, qword ptr [rax + rbp + 32]
    .byte 0x44,0x8b,0x7c,0x28,0x28             # mov r15d, dword ptr [rax + rbp + 40]
    .byte 0x0f,0x10,0x44,0x28,0x2c             # movups xmm0, xmmword ptr [rax + rbp + 44]
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x8b,0x44,0x28,0x3c                  # mov eax, dword ptr [rax + rbp + 60]
    .byte 0x4b,0x8d,0x3c,0x3e                  # lea rdi, [r14 + r15]
    .byte 0x4c,0x39,0xe7                       # cmp rdi, r12
    .byte 0x41,0x0f,0x97,0xc0                  # seta r8b
    .byte 0x89,0x84,0x24,0x90,0x00,0x00,0x00   # mov dword ptr [rsp + 144], eax
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0x41,0x84,0xc0                       # test r8b, al
    jne .LBB5_26
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x4c,0x39,0x7c,0x24,0x68             # cmp qword ptr [rsp + 104], r15
    jae .LBB5_19
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], r15
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB5_21
    jmp .LBB5_29
.LBB5_19:
    .byte 0x49,0x89,0xcc                       # mov r12, rcx
.LBB5_21:
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xe8 ; .long tc_overlapped_read-.-4  # call tc_overlapped_read
    .byte 0x84,0xc0                            # test al, al
    je .LBB5_22
    .byte 0xc7,0x44,0x24,0x7c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x45,0x89,0xf8                       # mov r8d, r15d
    .byte 0x4c,0x8d,0x4c,0x24,0x7c             # lea r9, [rsp + 124]
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x8b,0x74,0x24,0x40             # mov rsi, qword ptr [rsp + 64]
    je .LBB5_28
    .byte 0x44,0x39,0x7c,0x24,0x7c             # cmp dword ptr [rsp + 124], r15d
    jne .LBB5_28
    .byte 0x48,0x8b,0x05 ; .long g_tc+1592-.-4 # mov rax, qword ptr [rip + g_tc+1592]
    .byte 0x48,0x63,0xce                       # movsxd rcx, esi
    .byte 0xff,0xc6                            # inc esi
    .byte 0x48,0xc1,0xe1,0x06                  # shl rcx, 6
    .byte 0x0f,0x11,0x7c,0x08,0x10             # movups xmmword ptr [rax + rcx + 16], xmm7
    .byte 0x0f,0x11,0x34,0x08                  # movups xmmword ptr [rax + rcx], xmm6
    .byte 0x4c,0x89,0x74,0x08,0x20             # mov qword ptr [rax + rcx + 32], r14
    .byte 0x44,0x89,0x7c,0x08,0x28             # mov dword ptr [rax + rcx + 40], r15d
    .byte 0x0f,0x28,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmm0, xmmword ptr [rsp + 128]
    .byte 0x0f,0x11,0x44,0x08,0x2c             # movups xmmword ptr [rax + rcx + 44], xmm0
    .byte 0x8b,0x94,0x24,0x90,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 144]
    .byte 0x89,0x54,0x08,0x3c                  # mov dword ptr [rax + rcx + 60], edx
    .byte 0x49,0x89,0xfe                       # mov r14, rdi
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x8b,0x64,0x24,0x60             # mov r12, qword ptr [rsp + 96]
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    jmp .LBB5_26
.LBB5_22:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x8b,0x64,0x24,0x60             # mov r12, qword ptr [rsp + 96]
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x74,0x24,0x40             # mov rsi, qword ptr [rsp + 64]
.LBB5_26:
    .byte 0x48,0x39,0xd3                       # cmp rbx, rdx
    jae .LBB5_30
    .byte 0x48,0x83,0xc5,0x40                  # add rbp, 64
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x3b,0x74,0x24,0x4c                  # cmp esi, dword ptr [rsp + 76]
    jl .LBB5_17
    jmp .LBB5_30
.LBB5_15:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB5_30
.LBB5_28:
    .byte 0x4c,0x89,0xe6                       # mov rsi, r12
.LBB5_29:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x8b,0x74,0x24,0x40             # mov rsi, qword ptr [rsp + 64]
.LBB5_30:
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x3d ; .long __imp_CloseHandle-.-4 # mov rdi, qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0xc7,0x05 ; .long g_tc+1576-.-8 ; .byte 0xff,0xff,0xff,0xff # mov qword ptr [rip + g_tc+1576], -1
    .byte 0x48,0x8d,0x15 ; .long g_tc+530-.-4  # lea rdx, [rip + g_tc+530]
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_MoveFileExW-.-4 # call qword ptr [rip + __imp_MoveFileExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_32
    .byte 0x89,0x35 ; .long g_tc+1600-.-4      # mov dword ptr [rip + g_tc+1600], esi
    .byte 0x4c,0x89,0x35 ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], r14
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x01 # mov byte ptr [rip + g_tc+1624], 1
    .byte 0xe8 ; .long tc_ht_rebuild_locked-.-4 # call tc_ht_rebuild_locked
    .byte 0xe8 ; .long tc_flush_index_locked-.-4 # call tc_flush_index_locked
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB5_36
    jmp .LBB5_34
.LBB5_32:
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea rcx, [rsp + 160]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB5_36
.LBB5_34:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x40 # mov dword ptr [rsp + 40], 1073741952
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xba,0x00,0x00,0x00,0xc0             # mov edx, -1073741824
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x05 ; .long g_tc+1576-.-4 # mov qword ptr [rip + g_tc+1576], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB5_36
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetFileSizeEx-.-4 # call qword ptr [rip + __imp_GetFileSizeEx]
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x48,0xca                  # cmovs rcx, rdx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x48,0x89,0x0d ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rcx
.LBB5_36:
    .byte 0x48,0x8b,0x84,0x24,0xa8,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 680]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_38
    .byte 0x0f,0x28,0xb4,0x24,0xb0,0x02,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 688]
    .byte 0x0f,0x28,0xbc,0x24,0xc0,0x02,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 704]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xd8,0x02,0x00,0x00   # add rsp, 728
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
.LBB5_38:
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 680]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_flush_index
    .def xthumb_cache_flush_index; .scl 2; .type 32; .endef
    .globl xthumb_cache_flush_index
    .p2align 2
xthumb_cache_flush_index:
    .seh_proc xthumb_cache_flush_index
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x8d,0x35 ; .long g_tc-.-4      # lea rsi, [rip + g_tc]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0xe8 ; .long tc_flush_index_locked-.-4 # call tc_flush_index_locked
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_ReleaseSRWLockExclusive-.-4 # rex64 jmp qword ptr [rip + __imp_ReleaseSRWLockExclusive]
    .seh_endproc

# tc_flush_index_locked
    .def tc_flush_index_locked; .scl 3; .type 32; .endef
    .p2align 2
tc_flush_index_locked:
    .seh_proc tc_flush_index_locked
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x68,0x02,0x00,0x00   # sub rsp, 616
    .seh_stackalloc 616
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x02,0x00,0x00 # mov qword ptr [rsp + 608], rax
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_tc+8], 1
    jne .LBB7_11
    .byte 0x80,0x3d ; .long g_tc+1624-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_tc+1624], 0
    je .LBB7_11
    .byte 0x66,0x83,0x3d ; .long g_tc+1050-.-5 ; .byte 0x00 # cmp word ptr [rip + g_tc+1050], 0
    je .LBB7_11
    .byte 0x48,0x8d,0x05 ; .long g_tc+1050-.-4 # lea rax, [rip + g_tc+1050]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_tmp_ef399a3c-.-4 # lea r9, [rip + W_s_tmp_ef399a3c]
    .byte 0x48,0x8d,0x74,0x24,0x58             # lea rsi, [rsp + 88]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x00,0x00,0x40             # mov edx, 1073741824
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB7_11
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0xb8,0x58,0x54,0x49,0x31,0x01,0x00,0x00,0x00 # movabs rax, 5121856600
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x8b,0x05 ; .long g_tc+1600-.-4      # mov eax, dword ptr [rip + g_tc+1600]
    .byte 0x89,0x44,0x24,0x50                  # mov dword ptr [rsp + 80], eax
    .byte 0xc7,0x44,0x24,0x54,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 84], 0
    .byte 0xc7,0x44,0x24,0x44,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 68], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x54,0x24,0x48             # lea rdx, [rsp + 72]
    .byte 0x4c,0x8d,0x4c,0x24,0x44             # lea r9, [rsp + 68]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x83,0x7c,0x24,0x44,0x10             # cmp dword ptr [rsp + 68], 16
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x20,0xc3                            # and bl, al
    .byte 0x8b,0x3d ; .long g_tc+1600-.-4      # mov edi, dword ptr [rip + g_tc+1600]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0x20,0xd8                            # and al, bl
    .byte 0x3c,0x01                            # cmp al, 1
    jne .LBB7_8
    .byte 0xc1,0xe7,0x06                       # shl edi, 6
    .byte 0x48,0x8b,0x15 ; .long g_tc+1592-.-4 # mov rdx, qword ptr [rip + g_tc+1592]
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x44             # lea r9, [rsp + 68]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x8b,0x6c,0x24,0x44                  # mov ebp, dword ptr [rsp + 68]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB7_7
    .byte 0x39,0xfd                            # cmp ebp, edi
    je .LBB7_9
    jmp .LBB7_7
.LBB7_8:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB7_7
.LBB7_9:
    .byte 0x48,0x8d,0x15 ; .long g_tc+1050-.-4 # lea rdx, [rip + g_tc+1050]
    .byte 0x48,0x8d,0x4c,0x24,0x58             # lea rcx, [rsp + 88]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_MoveFileExW-.-4 # call qword ptr [rip + __imp_MoveFileExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_7
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x00 # mov byte ptr [rip + g_tc+1624], 0
    .byte 0xc7,0x05 ; .long g_tc+1620-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_tc+1620], 0
    jmp .LBB7_11
.LBB7_7:
    .byte 0x48,0x8d,0x4c,0x24,0x58             # lea rcx, [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB7_11:
    .byte 0x48,0x8b,0x84,0x24,0x60,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 608]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB7_13
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x02,0x00,0x00   # add rsp, 616
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_13:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 608]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_clear
    .def xthumb_cache_clear; .scl 2; .type 32; .endef
    .globl xthumb_cache_clear
    .p2align 2
xthumb_cache_clear:
    .seh_proc xthumb_cache_clear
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
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x06,0x00,0x00 # mov qword ptr [rsp + 1696], rax
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0x48,0x83,0xf9,0xff                  # cmp rcx, -1
    je .LBB8_2
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0xc7,0x05 ; .long g_tc+1576-.-8 ; .byte 0xff,0xff,0xff,0xff # mov qword ptr [rip + g_tc+1576], -1
.LBB8_2:
    .byte 0xc7,0x05 ; .long g_tc+1600-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_tc+1600], 0
    .byte 0x48,0xc7,0x05 ; .long g_tc+1584-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_tc+1584], 0
    .byte 0xc7,0x05 ; .long g_tc+1620-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_tc+1620], 0
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x00 # mov byte ptr [rip + g_tc+1624], 0
    .byte 0xe8 ; .long tc_ht_rebuild_locked-.-4 # call tc_ht_rebuild_locked
    .byte 0x66,0x83,0x3d ; .long g_tc+10-.-5 ; .byte 0x00 # cmp word ptr [rip + g_tc+10], 0
    je .LBB8_13
    .byte 0x4c,0x8d,0x3d ; .long g_tc+10-.-4   # lea r15, [rip + g_tc+10]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_s_41929bc7-.-4 # lea r9, [rip + W_s_41929bc7]
    .byte 0x48,0x8d,0xb4,0x24,0x98,0x04,0x00,0x00 # lea rsi, [rsp + 1176]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x94,0x24,0x48,0x02,0x00,0x00 # lea rdx, [rsp + 584]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_FindFirstFileW-.-4 # call qword ptr [rip + __imp_FindFirstFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB8_9
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8d,0xa4,0x24,0x74,0x02,0x00,0x00 # lea r12, [rsp + 628]
    .byte 0x48,0x8d,0x3d ; .long W_s_s_7b622107-.-4 # lea rdi, [rip + W_s_s_7b622107]
    .byte 0x48,0x8d,0x5c,0x24,0x40             # lea rbx, [rsp + 64]
    .byte 0x4c,0x8b,0x2d ; .long __imp_DeleteFileW-.-4 # mov r13, qword ptr [rip + __imp_DeleteFileW]
    .byte 0x4c,0x8d,0xb4,0x24,0x48,0x02,0x00,0x00 # lea r14, [rsp + 584]
    .byte 0x48,0x8b,0x2d ; .long __imp_FindNextFileW-.-4 # mov rbp, qword ptr [rip + __imp_FindNextFileW]
    jmp .LBB8_5
.LBB8_7:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0xd5                            # call rbp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_8
.LBB8_5:  # inner loop
    .byte 0xf6,0x84,0x24,0x48,0x02,0x00,0x00,0x10 # test byte ptr [rsp + 584], 16
    jne .LBB8_7
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    jmp .LBB8_7
.LBB8_8:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_FindClose-.-4 # call qword ptr [rip + __imp_FindClose]
.LBB8_9:
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_tc+8], 1
    jne .LBB8_13
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB8_13
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x40 # mov dword ptr [rsp + 40], 1073741952
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xba,0x00,0x00,0x00,0xc0             # mov edx, -1073741824
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x05 ; .long g_tc+1576-.-4 # mov qword ptr [rip + g_tc+1576], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB8_13
    .byte 0x48,0x8d,0x54,0x24,0x40             # lea rdx, [rsp + 64]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetFileSizeEx-.-4 # call qword ptr [rip + __imp_GetFileSizeEx]
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x48,0xca                  # cmovs rcx, rdx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x48,0x89,0x0d ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rcx
.LBB8_13:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_ReleaseSRWLockExclusive-.-4 # call qword ptr [rip + __imp_ReleaseSRWLockExclusive]
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1696]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB8_15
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
.LBB8_15:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1696]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_lookup(path, file_size, mtime, out_blob, out_size, out_orig_w, out_orig_h, out_flags, io_evt)
    .def xthumb_cache_lookup; .scl 2; .type 32; .endef
    .globl xthumb_cache_lookup
    .p2align 2
xthumb_cache_lookup:
    .seh_proc xthumb_cache_lookup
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
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8b,0x94,0x24,0xb0,0x00,0x00,0x00 # mov r10, qword ptr [rsp + 176]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x4d,0x85,0xd2                       # test r10, r10
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x08,0xc8                            # or al, cl
    jne .LBB9_10
    .byte 0x48,0x89,0x54,0x24,0x38             # mov qword ptr [rsp + 56], rdx
    .byte 0x4c,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], r8
    .byte 0x49,0xbf,0x25,0x23,0x22,0x84,0xe4,0x9c,0xf2,0xcb # movabs r15, -3750763034362895579
    .byte 0x49,0xbe,0xa6,0x7d,0x4a,0x7f,0xb9,0x78,0x37,0x9e # movabs r14, -7046030353897980506
    .byte 0x4c,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], r9
    .byte 0x49,0xc7,0x01,0x00,0x00,0x00,0x00   # mov qword ptr [r9], 0
    .byte 0x41,0xc7,0x02,0x00,0x00,0x00,0x00   # mov dword ptr [r10], 0
    .byte 0x0f,0xb7,0x0e                       # movzx ecx, word ptr [rsi]
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB9_5
    .byte 0x48,0xbd,0xb3,0x01,0x00,0x00,0x00,0x01,0x00,0x00 # movabs rbp, 1099511628211
    .byte 0x48,0x83,0xc6,0x02                  # add rsi, 2
    .byte 0x49,0xbc,0x15,0x7c,0x4a,0x7f,0xb9,0x79,0x37,0x9e # movabs r12, -7046029254386353131
    .byte 0x48,0xbb,0xb9,0xe5,0xe4,0x1c,0x6d,0x47,0x58,0xbf # movabs rbx, -4658895280553007687
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
.LBB9_3:  # inner loop
    .byte 0xe8 ; .long towlower-.-4            # call towlower
    # kill: def $ax killed $ax def $eax
    .byte 0x66,0x83,0xf8,0x2f                  # cmp ax, 47
    .byte 0xb9,0x5c,0x00,0x00,0x00             # mov ecx, 92
    .byte 0x0f,0x44,0xc1                       # cmove eax, ecx
    .byte 0x44,0x0f,0xb7,0xe8                  # movzx r13d, ax
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x49,0x31,0xc7                       # xor r15, rax
    .byte 0x4c,0x0f,0xaf,0xfd                  # imul r15, rbp
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .byte 0x48,0xc1,0xe0,0x06                  # shl rax, 6
    .byte 0x48,0xc1,0xef,0x02                  # shr rdi, 2
    .byte 0x48,0x01,0xc7                       # add rdi, rax
    .byte 0x4c,0x01,0xe7                       # add rdi, r12
    .byte 0x4c,0x01,0xef                       # add rdi, r13
    # kill: def $r13d killed $r13d killed $r13 def $r13
    .byte 0x41,0xc1,0xed,0x08                  # shr r13d, 8
    .byte 0x4d,0x31,0xfd                       # xor r13, r15
    .byte 0x4c,0x0f,0xaf,0xed                  # imul r13, rbp
    .byte 0x4c,0x31,0xf7                       # xor rdi, r14
    .byte 0x48,0x0f,0xaf,0xfb                  # imul rdi, rbx
    .byte 0x0f,0xb7,0x0e                       # movzx ecx, word ptr [rsi]
    .byte 0x48,0x83,0xc6,0x02                  # add rsi, 2
    .byte 0x4d,0x89,0xef                       # mov r15, r13
    .byte 0x49,0x89,0xfe                       # mov r14, rdi
    .byte 0x66,0x85,0xc9                       # test cx, cx
    jne .LBB9_3
    jmp .LBB9_6
.LBB9_5:
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
    .byte 0x4d,0x89,0xfd                       # mov r13, r15
.LBB9_6:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockShared-.-4 # call qword ptr [rip + __imp_AcquireSRWLockShared]
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_tc+8], 1
    jne .LBB9_9
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    je .LBB9_9
    .byte 0x48,0x8b,0x05 ; .long g_tc+1608-.-4 # mov rax, qword ptr [rip + g_tc+1608]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x8b,0x15 ; .long g_tc+1616-.-4      # mov edx, dword ptr [rip + g_tc+1616]
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x41,0x08,0xc8                       # or r8b, cl
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x4c,0x8b,0x44,0x24,0x38             # mov r8, qword ptr [rsp + 56]
    je .LBB9_12
.LBB9_9:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_ReleaseSRWLockShared-.-4 # call qword ptr [rip + __imp_ReleaseSRWLockShared]
.LBB9_10:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB9_11:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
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
.LBB9_12:
    .byte 0x48,0x8b,0x9c,0x24,0xd0,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 208]
    .byte 0x4c,0x8b,0xa4,0x24,0xc8,0x00,0x00,0x00 # mov r12, qword ptr [rsp + 200]
    .byte 0x48,0x8b,0xb4,0x24,0xc0,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 192]
    .byte 0x48,0x8b,0xac,0x24,0xb8,0x00,0x00,0x00 # mov rbp, qword ptr [rsp + 184]
    .byte 0x41,0x89,0xd1                       # mov r9d, edx
    .byte 0xff,0xca                            # dec edx
    .byte 0x45,0x89,0xea                       # mov r10d, r13d
    .byte 0x41,0x21,0xd2                       # and r10d, edx
    .byte 0x4c,0x8b,0x1d ; .long g_tc+1592-.-4 # mov r11, qword ptr [rip + g_tc+1592]
    jmp .LBB9_14
.LBB9_13:
    .byte 0x41,0xff,0xc2                       # inc r10d
    .byte 0x41,0x21,0xd2                       # and r10d, edx
    .byte 0x41,0xff,0xc9                       # dec r9d
    je .LBB9_9
.LBB9_14:  # inner loop
    .byte 0x45,0x89,0xd6                       # mov r14d, r10d
    .byte 0x4e,0x63,0x34,0xb0                  # movsxd r14, dword ptr [rax + 4*r14]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    js .LBB9_9
    .byte 0x49,0xc1,0xe6,0x06                  # shl r14, 6
    .byte 0x4f,0x39,0x2c,0x33                  # cmp qword ptr [r11 + r14], r13
    jne .LBB9_13
    .byte 0x4d,0x01,0xde                       # add r14, r11
    .byte 0x49,0x39,0x7e,0x08                  # cmp qword ptr [r14 + 8], rdi
    jne .LBB9_13
    .byte 0x4d,0x39,0x46,0x10                  # cmp qword ptr [r14 + 16], r8
    jne .LBB9_9
    .byte 0x49,0x39,0x4e,0x18                  # cmp qword ptr [r14 + 24], rcx
    jne .LBB9_9
    .byte 0x45,0x8b,0x6e,0x28                  # mov r13d, dword ptr [r14 + 40]
    .byte 0x41,0x8d,0x85,0xff,0xff,0xdf,0xff   # lea eax, [r13 - 2097153]
    .byte 0x3d,0x00,0x00,0xe0,0xff             # cmp eax, -2097152
    jb .LBB9_9
    .byte 0x49,0x8b,0x7e,0x20                  # mov rdi, qword ptr [r14 + 32]
    .byte 0x4a,0x8d,0x04,0x2f                  # lea rax, [rdi + r13]
    .byte 0x48,0x3b,0x05 ; .long g_tc+1584-.-4 # cmp rax, qword ptr [rip + g_tc+1584]
    ja .LBB9_9
    .byte 0x45,0x8b,0x7e,0x2c                  # mov r15d, dword ptr [r14 + 44]
    .byte 0x41,0x8b,0x46,0x30                  # mov eax, dword ptr [r14 + 48]
    .byte 0x89,0x44,0x24,0x30                  # mov dword ptr [rsp + 48], eax
    .byte 0x41,0x0f,0xb7,0x46,0x38             # movzx eax, word ptr [r14 + 56]
    .byte 0x66,0x89,0x44,0x24,0x38             # mov word ptr [rsp + 56], ax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0xb9,0x10,0x0e,0x00,0x00             # mov ecx, 3600
    .byte 0x41,0x03,0x4e,0x34                  # add ecx, dword ptr [r14 + 52]
    .byte 0x39,0xc1                            # cmp ecx, eax
    jae .LBB9_23
    .byte 0x41,0x87,0x46,0x34                  # xchg dword ptr [r14 + 52], eax
.LBB9_23:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_9
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8b,0x0d ; .long g_tc+1576-.-4 # mov rcx, qword ptr [rip + g_tc+1576]
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x45,0x89,0xe9                       # mov r9d, r13d
    .byte 0xe8 ; .long tc_overlapped_read-.-4  # call tc_overlapped_read
    .byte 0x84,0xc0                            # test al, al
    je .LBB9_31
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_ReleaseSRWLockShared-.-4 # call qword ptr [rip + __imp_ReleaseSRWLockShared]
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x4c,0x89,0x30                       # mov qword ptr [rax], r14
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 176]
    .byte 0x44,0x89,0x28                       # mov dword ptr [rax], r13d
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    je .LBB9_27
    .byte 0x44,0x89,0x7d,0x00                  # mov dword ptr [rbp], r15d
.LBB9_27:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB9_29
    .byte 0x8b,0x44,0x24,0x30                  # mov eax, dword ptr [rsp + 48]
    .byte 0x89,0x06                            # mov dword ptr [rsi], eax
.LBB9_29:
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB9_11
    .byte 0x0f,0xb7,0x4c,0x24,0x38             # movzx ecx, word ptr [rsp + 56]
    .byte 0x66,0x41,0x89,0x0c,0x24             # mov word ptr [r12], cx
    jmp .LBB9_11
.LBB9_31:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB9_9
    .seh_endproc

# tc_overlapped_read(h, offset, buf, len, io_evt)
    .def tc_overlapped_read; .scl 3; .type 32; .endef
    .p2align 2
tc_overlapped_read:
    .seh_proc tc_overlapped_read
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
    .byte 0x48,0x83,0xec,0x60                  # sub rsp, 96
    .seh_stackalloc 96
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0x83,0xf9,0xff                  # cmp rcx, -1
    je .LBB10_12
    .byte 0x44,0x89,0xce                       # mov esi, r9d
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    je .LBB10_12
    .byte 0x4d,0x89,0xc7                       # mov r15, r8
    .byte 0x49,0x89,0xd4                       # mov r12, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x4c,0x8b,0xac,0x24,0xc0,0x00,0x00,0x00 # mov r13, qword ptr [rsp + 192]
    .byte 0x4d,0x85,0xed                       # test r13, r13
    je .LBB10_3
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_ResetEvent-.-4 # call qword ptr [rip + __imp_ResetEvent]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB10_5
.LBB10_3:
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateEventW-.-4 # call qword ptr [rip + __imp_CreateEventW]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB10_12
.LBB10_5:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm0
    .byte 0x4c,0x89,0x64,0x24,0x40             # mov qword ptr [rsp + 64], r12
    .byte 0x4c,0x89,0x6c,0x24,0x48             # mov qword ptr [rsp + 72], r13
    .byte 0xc7,0x44,0x24,0x2c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 44], 0
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x4c,0x24,0x2c             # lea r9, [rsp + 44]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xff,0x15 ; .long __imp_ReadFile-.-4 # call qword ptr [rip + __imp_ReadFile]
    .byte 0xb3,0x01                            # mov bl, 1
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB10_9
    .byte 0xff,0x15 ; .long __imp_GetLastError-.-4 # call qword ptr [rip + __imp_GetLastError]
    .byte 0x3d,0xe5,0x03,0x00,0x00             # cmp eax, 997
    jne .LBB10_7
    .byte 0x48,0x8d,0x54,0x24,0x30             # lea rdx, [rsp + 48]
    .byte 0x4c,0x8d,0x44,0x24,0x2c             # lea r8, [rsp + 44]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_GetOverlappedResult-.-4 # call qword ptr [rip + __imp_GetOverlappedResult]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc3                       # setne bl
.LBB10_9:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB10_11
.LBB10_10:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB10_11:
    .byte 0x39,0x74,0x24,0x2c                  # cmp dword ptr [rsp + 44], esi
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x20,0xc3                            # and bl, al
.LBB10_12:
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB10_14
    .byte 0x89,0xd8                            # mov eax, ebx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x60                  # add rsp, 96
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB10_7:
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    jne .LBB10_10
    jmp .LBB10_11
.LBB10_14:
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_store(path, file_size, mtime, blob, size, orig_w, orig_h, flags, max_px, io_evt)
    .def xthumb_cache_store; .scl 2; .type 32; .endef
    .globl xthumb_cache_store
    .p2align 2
xthumb_cache_store:
    .seh_proc xthumb_cache_store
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
    .byte 0x48,0x81,0xec,0xa8,0x00,0x00,0x00   # sub rsp, 168
    .seh_stackalloc 168
    .seh_endprologue
    .byte 0x49,0x89,0xcf                       # mov r15, rcx
    .byte 0x48,0x8b,0xbc,0x24,0x38,0x01,0x00,0x00 # mov rdi, qword ptr [rsp + 312]
    .byte 0x44,0x0f,0xb7,0x9c,0x24,0x30,0x01,0x00,0x00 # movzx r11d, word ptr [rsp + 304]
    .byte 0x0f,0xb7,0xac,0x24,0x28,0x01,0x00,0x00 # movzx ebp, word ptr [rsp + 296]
    .byte 0x44,0x8b,0x94,0x24,0x20,0x01,0x00,0x00 # mov r10d, dword ptr [rsp + 288]
    .byte 0x8b,0xb4,0x24,0x18,0x01,0x00,0x00   # mov esi, dword ptr [rsp + 280]
    .byte 0x8b,0x9c,0x24,0x10,0x01,0x00,0x00   # mov ebx, dword ptr [rsp + 272]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x8d,0x83,0xff,0xff,0xdf,0xff        # lea eax, [rbx - 2097153]
    .byte 0x3d,0x00,0x00,0xe0,0xff             # cmp eax, -2097152
    .byte 0x0f,0x92,0xc0                       # setb al
    .byte 0x08,0xc8                            # or al, cl
    jne .LBB11_53
    .byte 0x4c,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], r9
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x48,0x89,0x54,0x24,0x58             # mov qword ptr [rsp + 88], rdx
    .byte 0x89,0x74,0x24,0x44                  # mov dword ptr [rsp + 68], esi
    .byte 0x4c,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], r8
    .byte 0x44,0x89,0x54,0x24,0x40             # mov dword ptr [rsp + 64], r10d
    .byte 0x66,0x89,0x6c,0x24,0x3e             # mov word ptr [rsp + 62], bp
    .byte 0x66,0x44,0x89,0x5c,0x24,0x3c        # mov word ptr [rsp + 60], r11w
    .byte 0x48,0x89,0x7c,0x24,0x60             # mov qword ptr [rsp + 96], rdi
    .byte 0x48,0xbf,0x25,0x23,0x22,0x84,0xe4,0x9c,0xf2,0xcb # movabs rdi, -3750763034362895579
    .byte 0x49,0xbe,0xa6,0x7d,0x4a,0x7f,0xb9,0x78,0x37,0x9e # movabs r14, -7046030353897980506
    .byte 0x41,0x0f,0xb7,0x0f                  # movzx ecx, word ptr [r15]
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB11_2
    .byte 0x49,0xbd,0xb3,0x01,0x00,0x00,0x00,0x01,0x00,0x00 # movabs r13, 1099511628211
    .byte 0x49,0x83,0xc7,0x02                  # add r15, 2
    .byte 0x49,0xbc,0x15,0x7c,0x4a,0x7f,0xb9,0x79,0x37,0x9e # movabs r12, -7046029254386353131
    .byte 0x48,0xbd,0xb9,0xe5,0xe4,0x1c,0x6d,0x47,0x58,0xbf # movabs rbp, -4658895280553007687
    .byte 0x4c,0x89,0xf3                       # mov rbx, r14
.LBB11_4:  # inner loop
    .byte 0xe8 ; .long towlower-.-4            # call towlower
    # kill: def $ax killed $ax def $eax
    .byte 0x66,0x83,0xf8,0x2f                  # cmp ax, 47
    .byte 0xb9,0x5c,0x00,0x00,0x00             # mov ecx, 92
    .byte 0x0f,0x44,0xc1                       # cmove eax, ecx
    .byte 0x0f,0xb7,0xf0                       # movzx esi, ax
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x48,0x31,0xc7                       # xor rdi, rax
    .byte 0x49,0x0f,0xaf,0xfd                  # imul rdi, r13
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .byte 0x48,0xc1,0xe0,0x06                  # shl rax, 6
    .byte 0x48,0xc1,0xeb,0x02                  # shr rbx, 2
    .byte 0x48,0x01,0xc3                       # add rbx, rax
    .byte 0x4c,0x01,0xe3                       # add rbx, r12
    .byte 0x48,0x01,0xf3                       # add rbx, rsi
    # kill: def $esi killed $esi killed $rsi def $rsi
    .byte 0xc1,0xee,0x08                       # shr esi, 8
    .byte 0x48,0x31,0xfe                       # xor rsi, rdi
    .byte 0x49,0x0f,0xaf,0xf5                  # imul rsi, r13
    .byte 0x4c,0x31,0xf3                       # xor rbx, r14
    .byte 0x48,0x0f,0xaf,0xdd                  # imul rbx, rbp
    .byte 0x41,0x0f,0xb7,0x0f                  # movzx ecx, word ptr [r15]
    .byte 0x49,0x83,0xc7,0x02                  # add r15, 2
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x49,0x89,0xde                       # mov r14, rbx
    .byte 0x66,0x85,0xc9                       # test cx, cx
    jne .LBB11_4
    jmp .LBB11_5
.LBB11_2:
    .byte 0x4c,0x89,0xf3                       # mov rbx, r14
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
.LBB11_5:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockExclusive-.-4 # call qword ptr [rip + __imp_AcquireSRWLockExclusive]
    .byte 0x80,0x3d ; .long g_tc+8-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_tc+8], 0
    je .LBB11_6
    .byte 0x48,0x83,0x3d ; .long g_tc+1576-.-5 ; .byte 0xff # cmp qword ptr [rip + g_tc+1576], -1
    jne .LBB11_11
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x40 # mov dword ptr [rsp + 40], 1073741952
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x8d,0x0d ; .long g_tc+530-.-4  # lea rcx, [rip + g_tc+530]
    .byte 0xba,0x00,0x00,0x00,0xc0             # mov edx, -1073741824
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x89,0x05 ; .long g_tc+1576-.-4 # mov qword ptr [rip + g_tc+1576], rax
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB11_6
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetFileSizeEx-.-4 # call qword ptr [rip + __imp_GetFileSizeEx]
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x48,0x0f,0x48,0xca                  # cmovs rcx, rdx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x48,0x89,0x0d ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rcx
.LBB11_11:
    .byte 0x48,0x8b,0x05 ; .long g_tc+1608-.-4 # mov rax, qword ptr [rip + g_tc+1608]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x8b,0x0d ; .long g_tc+1616-.-4      # mov ecx, dword ptr [rip + g_tc+1616]
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    je .LBB11_17
.LBB11_12:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xbf,0xff,0xff,0xff,0xff        # mov r15d, -1
.LBB11_13:
    .byte 0x89,0x4c,0x24,0x6c                  # mov dword ptr [rsp + 108], ecx
    .byte 0x4c,0x8b,0x2d ; .long g_tc+1576-.-4 # mov r13, qword ptr [rip + g_tc+1576]
    .byte 0x49,0x83,0xfd,0xff                  # cmp r13, -1
    je .LBB11_52
    .byte 0x4c,0x8b,0x25 ; .long g_tc+1584-.-4 # mov r12, qword ptr [rip + g_tc+1584]
    .byte 0x4c,0x8b,0x74,0x24,0x60             # mov r14, qword ptr [rsp + 96]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB11_15
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_ResetEvent-.-4 # call qword ptr [rip + __imp_ResetEvent]
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x4c,0x89,0xf0                       # mov rax, r14
    .byte 0x4c,0x8b,0x44,0x24,0x48             # mov r8, qword ptr [rsp + 72]
    jmp .LBB11_27
.LBB11_6:
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 160]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB11_16
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x00,0x00,0x00   # add rsp, 168
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_ReleaseSRWLockExclusive-.-4 # rex64 jmp qword ptr [rip + __imp_ReleaseSRWLockExclusive]
.LBB11_17:
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0xff,0xc9                            # dec ecx
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0x41,0x21,0xc8                       # and r8d, ecx
    .byte 0x4c,0x8b,0x0d ; .long g_tc+1592-.-4 # mov r9, qword ptr [rip + g_tc+1592]
    jmp .LBB11_18
.LBB11_21:
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x41,0x21,0xc8                       # and r8d, ecx
    .byte 0xff,0xca                            # dec edx
    je .LBB11_12
.LBB11_18:  # inner loop
    .byte 0x45,0x89,0xc2                       # mov r10d, r8d
    .byte 0x4e,0x63,0x3c,0x90                  # movsxd r15, dword ptr [rax + 4*r10]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    js .LBB11_12
    .byte 0x4d,0x89,0xfa                       # mov r10, r15
    .byte 0x49,0xc1,0xe2,0x06                  # shl r10, 6
    .byte 0x4b,0x39,0x34,0x11                  # cmp qword ptr [r9 + r10], rsi
    jne .LBB11_21
    .byte 0x4d,0x01,0xca                       # add r10, r9
    .byte 0x49,0x39,0x5a,0x08                  # cmp qword ptr [r10 + 8], rbx
    jne .LBB11_21
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x49,0x39,0x42,0x10                  # cmp qword ptr [r10 + 16], rax
    jne .LBB11_13
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x49,0x39,0x42,0x18                  # cmp qword ptr [r10 + 24], rax
    jne .LBB11_13
    .byte 0x0f,0xb7,0x44,0x24,0x3c             # movzx eax, word ptr [rsp + 60]
    .byte 0x66,0x41,0x39,0x42,0x3a             # cmp word ptr [r10 + 58], ax
    jb .LBB11_13
    .byte 0x41,0x89,0x7a,0x34                  # mov dword ptr [r10 + 52], edi
    jmp .LBB11_52
.LBB11_15:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateEventW-.-4 # call qword ptr [rip + __imp_CreateEventW]
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x4c,0x8b,0x44,0x24,0x48             # mov r8, qword ptr [rsp + 72]
    je .LBB11_52
.LBB11_27:
    .byte 0x49,0x89,0xfe                       # mov r14, rdi
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x4c,0x89,0xa4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r12
    .byte 0x48,0x89,0x84,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rax
    .byte 0xc7,0x44,0x24,0x7c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 0
    .byte 0x48,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea rax, [rsp + 128]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x4c,0x24,0x7c             # lea r9, [rsp + 124]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    # kill: def $r8d killed $r8d killed $r8
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
    .byte 0x40,0xb7,0x01                       # mov dil, 1
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB11_31
    .byte 0xff,0x15 ; .long __imp_GetLastError-.-4 # call qword ptr [rip + __imp_GetLastError]
    .byte 0x3d,0xe5,0x03,0x00,0x00             # cmp eax, 997
    jne .LBB11_29
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x4c,0x8d,0x44,0x24,0x7c             # lea r8, [rsp + 124]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_GetOverlappedResult-.-4 # call qword ptr [rip + __imp_GetOverlappedResult]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x95,0xc7                  # setne dil
    jmp .LBB11_31
.LBB11_29:
    .byte 0x31,0xff                            # xor edi, edi
.LBB11_31:
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    je .LBB11_33
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB11_33:
    .byte 0x4c,0x8b,0x44,0x24,0x48             # mov r8, qword ptr [rsp + 72]
    .byte 0x44,0x39,0x44,0x24,0x7c             # cmp dword ptr [rsp + 124], r8d
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x40,0x84,0xc7                       # test dil, al
    je .LBB11_52
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x4c,0x01,0xe0                       # add rax, r12
    .byte 0x48,0x89,0x05 ; .long g_tc+1584-.-4 # mov qword ptr [rip + g_tc+1584], rax
    .byte 0x80,0x7c,0x24,0x6c,0x00             # cmp byte ptr [rsp + 108], 0
    je .LBB11_36
    .byte 0x48,0x8b,0x05 ; .long g_tc+1592-.-4 # mov rax, qword ptr [rip + g_tc+1592]
    .byte 0x44,0x89,0xf9                       # mov ecx, r15d
    .byte 0x48,0xc1,0xe1,0x06                  # shl rcx, 6
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0x48,0x89,0x54,0x08,0x10             # mov qword ptr [rax + rcx + 16], rdx
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x89,0x54,0x08,0x18             # mov qword ptr [rax + rcx + 24], rdx
    .byte 0x4c,0x89,0x64,0x08,0x20             # mov qword ptr [rax + rcx + 32], r12
    .byte 0x44,0x89,0x44,0x08,0x28             # mov dword ptr [rax + rcx + 40], r8d
    .byte 0x8b,0x54,0x24,0x44                  # mov edx, dword ptr [rsp + 68]
    .byte 0x89,0x54,0x08,0x2c                  # mov dword ptr [rax + rcx + 44], edx
    .byte 0x8b,0x54,0x24,0x40                  # mov edx, dword ptr [rsp + 64]
    .byte 0x89,0x54,0x08,0x30                  # mov dword ptr [rax + rcx + 48], edx
    .byte 0x89,0x7c,0x08,0x34                  # mov dword ptr [rax + rcx + 52], edi
    .byte 0x0f,0xb7,0x54,0x24,0x3e             # movzx edx, word ptr [rsp + 62]
    .byte 0x66,0x89,0x54,0x08,0x38             # mov word ptr [rax + rcx + 56], dx
    .byte 0x0f,0xb7,0x54,0x24,0x3c             # movzx edx, word ptr [rsp + 60]
    .byte 0x66,0x89,0x54,0x08,0x3a             # mov word ptr [rax + rcx + 58], dx
    .byte 0x48,0x8b,0x7c,0x24,0x60             # mov rdi, qword ptr [rsp + 96]
    jmp .LBB11_47
.LBB11_36:
    .byte 0x8b,0x0d ; .long g_tc+1600-.-4      # mov ecx, dword ptr [rip + g_tc+1600]
    .byte 0x8b,0x15 ; .long g_tc+1604-.-4      # mov edx, dword ptr [rip + g_tc+1604]
    .byte 0x48,0x8b,0x05 ; .long g_tc+1592-.-4 # mov rax, qword ptr [rip + g_tc+1592]
    .byte 0x39,0xd1                            # cmp ecx, edx
    jge .LBB11_38
    .byte 0x44,0x0f,0xb7,0x44,0x24,0x3c        # movzx r8d, word ptr [rsp + 60]
    .byte 0x44,0x0f,0xb7,0x4c,0x24,0x3e        # movzx r9d, word ptr [rsp + 62]
    .byte 0x44,0x8b,0x54,0x24,0x40             # mov r10d, dword ptr [rsp + 64]
    jmp .LBB11_40
.LBB11_38:
    .byte 0x8d,0x0c,0x12                       # lea ecx, [rdx + rdx]
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0xbf,0x00,0x01,0x00,0x00             # mov edi, 256
    .byte 0x0f,0x45,0xf9                       # cmovne edi, ecx
    .byte 0x48,0x63,0xd7                       # movsxd rdx, edi
    .byte 0x48,0xc1,0xe2,0x06                  # shl rdx, 6
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_52
    .byte 0x48,0x89,0x05 ; .long g_tc+1592-.-4 # mov qword ptr [rip + g_tc+1592], rax
    .byte 0x89,0x3d ; .long g_tc+1604-.-4      # mov dword ptr [rip + g_tc+1604], edi
    .byte 0x8b,0x0d ; .long g_tc+1600-.-4      # mov ecx, dword ptr [rip + g_tc+1600]
    .byte 0x44,0x0f,0xb7,0x44,0x24,0x3c        # movzx r8d, word ptr [rsp + 60]
    .byte 0x44,0x0f,0xb7,0x4c,0x24,0x3e        # movzx r9d, word ptr [rsp + 62]
    .byte 0x44,0x8b,0x54,0x24,0x40             # mov r10d, dword ptr [rsp + 64]
    .byte 0x4c,0x89,0xf7                       # mov rdi, r14
.LBB11_40:
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x15 ; .long g_tc+1600-.-4      # mov dword ptr [rip + g_tc+1600], edx
    .byte 0x48,0x63,0xd1                       # movsxd rdx, ecx
    .byte 0x48,0xc1,0xe2,0x06                  # shl rdx, 6
    .byte 0x48,0x89,0x34,0x10                  # mov qword ptr [rax + rdx], rsi
    .byte 0x48,0x89,0x5c,0x10,0x08             # mov qword ptr [rax + rdx + 8], rbx
    .byte 0x4c,0x8b,0x5c,0x24,0x58             # mov r11, qword ptr [rsp + 88]
    .byte 0x4c,0x89,0x5c,0x10,0x10             # mov qword ptr [rax + rdx + 16], r11
    .byte 0x4c,0x8b,0x5c,0x24,0x50             # mov r11, qword ptr [rsp + 80]
    .byte 0x4c,0x89,0x5c,0x10,0x18             # mov qword ptr [rax + rdx + 24], r11
    .byte 0x4c,0x89,0x64,0x10,0x20             # mov qword ptr [rax + rdx + 32], r12
    .byte 0x4c,0x8b,0x5c,0x24,0x48             # mov r11, qword ptr [rsp + 72]
    .byte 0x44,0x89,0x5c,0x10,0x28             # mov dword ptr [rax + rdx + 40], r11d
    .byte 0x44,0x8b,0x5c,0x24,0x44             # mov r11d, dword ptr [rsp + 68]
    .byte 0x44,0x89,0x5c,0x10,0x2c             # mov dword ptr [rax + rdx + 44], r11d
    .byte 0x44,0x89,0x54,0x10,0x30             # mov dword ptr [rax + rdx + 48], r10d
    .byte 0x89,0x7c,0x10,0x34                  # mov dword ptr [rax + rdx + 52], edi
    .byte 0x66,0x44,0x89,0x4c,0x10,0x38        # mov word ptr [rax + rdx + 56], r9w
    .byte 0x66,0x44,0x89,0x44,0x10,0x3a        # mov word ptr [rax + rdx + 58], r8w
    .byte 0x48,0x8b,0x05 ; .long g_tc+1608-.-4 # mov rax, qword ptr [rip + g_tc+1608]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0x7c,0x24,0x60             # mov rdi, qword ptr [rsp + 96]
    je .LBB11_42
    .byte 0x44,0x8b,0x05 ; .long g_tc+1600-.-4 # mov r8d, dword ptr [rip + g_tc+1600]
    .byte 0x45,0x01,0xc0                       # add r8d, r8d
    .byte 0x8b,0x15 ; .long g_tc+1616-.-4      # mov edx, dword ptr [rip + g_tc+1616]
    .byte 0x41,0x39,0xd0                       # cmp r8d, edx
    jge .LBB11_42
    .byte 0xff,0xca                            # dec edx
.LBB11_45:  # inner loop
    .byte 0x21,0xd6                            # and esi, edx
    .byte 0x83,0x3c,0xb0,0xff                  # cmp dword ptr [rax + 4*rsi], -1
    je .LBB11_46
    .byte 0xff,0xc6                            # inc esi
    jmp .LBB11_45
.LBB11_42:
    .byte 0xe8 ; .long tc_ht_rebuild_locked-.-4 # call tc_ht_rebuild_locked
    jmp .LBB11_47
.LBB11_46:
    .byte 0x89,0x0c,0xb0                       # mov dword ptr [rax + 4*rsi], ecx
.LBB11_47:
    .byte 0xc6,0x05 ; .long g_tc+1624-.-5 ; .byte 0x01 # mov byte ptr [rip + g_tc+1624], 1
    .byte 0x8b,0x05 ; .long g_tc+1620-.-4      # mov eax, dword ptr [rip + g_tc+1620]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tc+1620-.-4      # mov dword ptr [rip + g_tc+1620], eax
    .byte 0x48,0x8b,0x0d ; .long g_tc+1584-.-4 # mov rcx, qword ptr [rip + g_tc+1584]
    .byte 0x48,0x3b,0x0d ; .long g_tc+1632-.-4 # cmp rcx, qword ptr [rip + g_tc+1632]
    ja .LBB11_49
    .byte 0x8b,0x0d ; .long g_tc+1600-.-4      # mov ecx, dword ptr [rip + g_tc+1600]
    .byte 0x3b,0x0d ; .long g_tc+1640-.-4      # cmp ecx, dword ptr [rip + g_tc+1640]
    jle .LBB11_50
.LBB11_49:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long tc_compact_locked-.-4   # call tc_compact_locked
.LBB11_52:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_ReleaseSRWLockExclusive-.-4 # call qword ptr [rip + __imp_ReleaseSRWLockExclusive]
.LBB11_53:
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 160]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB11_16
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x00,0x00,0x00   # add rsp, 168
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
.LBB11_50:
    .byte 0x83,0xf8,0x40                       # cmp eax, 64
    jl .LBB11_52
    .byte 0xe8 ; .long tc_flush_index_locked-.-4 # call tc_flush_index_locked
    jmp .LBB11_52
.LBB11_16:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xthumb_cache_stats(out_entries, out_bytes)
    .def xthumb_cache_stats; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xthumb_cache_stats
    .globl xthumb_cache_stats
    .p2align 2
xthumb_cache_stats:
    .seh_proc xthumb_cache_stats
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .byte 0xff,0x15 ; .long __imp_AcquireSRWLockShared-.-4 # call qword ptr [rip + __imp_AcquireSRWLockShared]
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB12_2
    .byte 0x8b,0x05 ; .long g_tc+1600-.-4      # mov eax, dword ptr [rip + g_tc+1600]
    .byte 0x89,0x07                            # mov dword ptr [rdi], eax
.LBB12_2:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB12_4
    .byte 0x48,0x8b,0x05 ; .long g_tc+1584-.-4 # mov rax, qword ptr [rip + g_tc+1584]
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
.LBB12_4:
    .byte 0x48,0x8d,0x0d ; .long g_tc-.-4      # lea rcx, [rip + g_tc]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_ReleaseSRWLockShared-.-4 # rex64 jmp qword ptr [rip + __imp_ReleaseSRWLockShared]
    .seh_endproc
    .text

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

# cmp_rec_lru_desc(a, b)
    .def cmp_rec_lru_desc; .scl 3; .type 32; .endef
    .text
    .p2align 2
cmp_rec_lru_desc:
    .byte 0x44,0x8b,0x42,0x34                  # mov r8d, dword ptr [rdx + 52]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x44,0x39,0x41,0x34                  # cmp dword ptr [rcx + 52], r8d
    jb .LBB14_4
    .byte 0xb8,0xff,0xff,0xff,0xff             # mov eax, -1
    ja .LBB14_4
    .byte 0x48,0x8b,0x49,0x20                  # mov rcx, qword ptr [rcx + 32]
    .byte 0x48,0x8b,0x52,0x20                  # mov rdx, qword ptr [rdx + 32]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x48,0x39,0xd1                       # cmp rcx, rdx
    jb .LBB14_4
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    .byte 0x19,0xc0                            # sbb eax, eax
.LBB14_4:
    .byte 0xc3                                 # ret

    .section .rdata,"dr",discard,W_s_xthumbs_v1_dat_98652149
    .globl W_s_xthumbs_v1_dat_98652149
    .p2align 1, 0x0
W_s_xthumbs_v1_dat_98652149:
    # '%s\\xthumbs_v1.dat'
    .short 37,115,92,120,116,104,117,109,98,115,95,118,49,46,100,97
    .short 116,0

    .section .rdata,"dr",discard,W_s_xthumbs_v1_idx_be8f6d50
    .globl W_s_xthumbs_v1_idx_be8f6d50
    .p2align 1, 0x0
W_s_xthumbs_v1_idx_be8f6d50:
    # '%s\\xthumbs_v1.idx'
    .short 37,115,92,120,116,104,117,109,98,115,95,118,49,46,105,100
    .short 120,0

    .section .rdata,"dr",discard,W_s_41929bc7
    .globl W_s_41929bc7
    .p2align 1, 0x0
W_s_41929bc7:
    # '%s\\*'
    .short 37,115,92,42,0

    .section .rdata,"dr",discard,W_s_s_7b622107
    .globl W_s_s_7b622107
    .p2align 1, 0x0
W_s_s_7b622107:
    # '%s\\%s'
    .short 37,115,92,37,115,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
    .data
    .p2align 4, 0x0
g_tc:
    .zero 8
    .byte 0                               # 0x0
    .byte 0                               # 0x0
    .zero 520
    .zero 520
    .zero 520
    .zero 6
    .quad -1
    .quad 0                               # 0x0
    .quad 0
    .long 0                               # 0x0
    .long 0                               # 0x0
    .quad 0
    .long 0                               # 0x0
    .long 0                               # 0x0
    .byte 0                               # 0x0
    .zero 7
    .quad 134217728                       # 0x8000000
    .long 16000                           # 0x3e80
    .zero 4

    .section .rdata,"dr",discard,W_s_tmp_ef399a3c
    .globl W_s_tmp_ef399a3c
    .p2align 1, 0x0
W_s_tmp_ef399a3c:
    # '%s.tmp'
    .short 37,115,46,116,109,112,0
