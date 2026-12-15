# xImageMachine | Windows x64
# Preferences, portable storage, tags, ratings, custom order and file associations.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "settings.s"

# xsettings_normalize_path(in, out, cap)
    .def xsettings_normalize_path; .scl 2; .type 32; .endef
    .globl __xmm@002f002f002f002f002f002f002f002f

    .section .rdata,"dr",discard,__xmm@002f002f002f002f002f002f002f002f
    .p2align 4, 0x0
__xmm@002f002f002f002f002f002f002f002f:
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .short 47                              # 0x2f
    .globl __xmm@0000002f0000002f0000002f0000002f

    .section .rdata,"dr",discard,__xmm@0000002f0000002f0000002f0000002f
    .p2align 4, 0x0
__xmm@0000002f0000002f0000002f0000002f:
    .long 47                              # 0x2f
    .long 47                              # 0x2f
    .long 47                              # 0x2f
    .long 47                              # 0x2f
    .globl __xmm@000000000000000000000000002f0000

    .section .rdata,"dr",discard,__xmm@000000000000000000000000002f0000
    .p2align 4, 0x0
__xmm@000000000000000000000000002f0000:
    .zero 2
    .short 47                              # 0x2f
    .zero 2
    .zero 2
    .zero 2
    .zero 2
    .zero 2
    .zero 2
    .globl __xmm@0000000000000000002f000000000000

    .section .rdata,"dr",discard,__xmm@0000000000000000002f000000000000
    .p2align 4, 0x0
__xmm@0000000000000000002f000000000000:
    .zero 2
    .zero 2
    .zero 2
    .short 47                              # 0x2f
    .zero 2
    .zero 2
    .zero 2
    .zero 2
    .text
    .globl xsettings_normalize_path
    .p2align 2
xsettings_normalize_path:
    .seh_proc xsettings_normalize_path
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
    .byte 0x48,0x81,0xec,0x40,0x06,0x00,0x00   # sub rsp, 1600
    .seh_stackalloc 1600
    .seh_endprologue
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x38,0x06,0x00,0x00 # mov qword ptr [rsp + 1592], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x08,0xc8                            # or al, cl
    jne .LBB0_11
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x49,0xbf,0x00,0x26,0x00,0x00,0x05,0x00,0x00,0x00 # movabs r15, 21474846208
.LBB0_3:  # inner loop
    .byte 0x0f,0xb7,0x07                       # movzx eax, word ptr [rdi]
    .byte 0x48,0x83,0xf8,0x22                  # cmp rax, 34
    ja .LBB0_6
    .byte 0x49,0x0f,0xa3,0xc7                  # bt r15, rax
    jae .LBB0_6
    .byte 0x48,0x83,0xc7,0x02                  # add rdi, 2
    jmp .LBB0_3
.LBB0_6:
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x48,0x8d,0x9c,0x24,0x30,0x04,0x00,0x00 # lea rbx, [rsp + 1072]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0xc7,0xc1,0xff,0xff,0xff,0xff   # mov r9, -1
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB0_10
.LBB0_7:  # inner loop
    .byte 0x0f,0xb7,0x8c,0x44,0x2e,0x04,0x00,0x00 # movzx ecx, word ptr [rsp + 2*rax + 1070]
    .byte 0x48,0x83,0xf9,0x22                  # cmp rcx, 34
    ja .LBB0_14
    .byte 0x49,0x0f,0xa3,0xcf                  # bt r15, rcx
    jae .LBB0_14
    .byte 0x66,0xc7,0x84,0x44,0x2e,0x04,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2*rax + 1070], 0
    .byte 0x48,0xff,0xc8                       # dec rax
    jne .LBB0_7
.LBB0_10:
    .byte 0x66,0xc7,0x06,0x00,0x00             # mov word ptr [rsi], 0
.LBB0_11:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB0_12:
    .byte 0x48,0x8b,0x8c,0x24,0x38,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1592]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB0_64
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x40,0x06,0x00,0x00   # add rsp, 1600
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB0_14:
    .byte 0x48,0x83,0xf8,0x04                  # cmp rax, 4
    jae .LBB0_16
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB0_65
.LBB0_16:
    .byte 0x48,0x83,0xf8,0x10                  # cmp rax, 16
    jae .LBB0_18
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB0_54
.LBB0_18:
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x83,0xe1,0xf0                  # and rcx, -16
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x66,0x0f,0x6f,0x05 ; .long __xmm@002f002f002f002f002f002f002f002f-.-4 # movdqa xmm0, xmmword ptr [rip + __xmm@002f002f002f002f002f002f002f002f]
    jmp .LBB0_20
.LBB0_19:
    .byte 0x48,0x83,0xc2,0x10                  # add rdx, 16
    .byte 0x48,0x39,0xd1                       # cmp rcx, rdx
    je .LBB0_52
.LBB0_20:  # inner loop
    .byte 0xf3,0x0f,0x6f,0x8c,0x54,0x30,0x04,0x00,0x00 # movdqu xmm1, xmmword ptr [rsp + 2*rdx + 1072]
    .byte 0x66,0x0f,0x75,0xc8                  # pcmpeqw xmm1, xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xc8             # movd r8d, xmm1
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_22
    .byte 0x66,0xc7,0x84,0x54,0x30,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1072], 92
.LBB0_22:
    .byte 0x41,0xc1,0xe8,0x10                  # shr r8d, 16
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_24
    .byte 0x66,0xc7,0x84,0x54,0x32,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1074], 92
.LBB0_24:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x02        # pextrw r8d, xmm1, 2
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_26
    .byte 0x66,0xc7,0x84,0x54,0x34,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1076], 92
.LBB0_26:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x03        # pextrw r8d, xmm1, 3
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_28
    .byte 0x66,0xc7,0x84,0x54,0x36,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1078], 92
.LBB0_28:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x04        # pextrw r8d, xmm1, 4
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_30
    .byte 0x66,0xc7,0x84,0x54,0x38,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1080], 92
.LBB0_30:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x05        # pextrw r8d, xmm1, 5
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_32
    .byte 0x66,0xc7,0x84,0x54,0x3a,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1082], 92
.LBB0_32:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x06        # pextrw r8d, xmm1, 6
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_34
    .byte 0x66,0xc7,0x84,0x54,0x3c,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1084], 92
.LBB0_34:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x07        # pextrw r8d, xmm1, 7
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_36
    .byte 0x66,0xc7,0x84,0x54,0x3e,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1086], 92
.LBB0_36:
    .byte 0xf3,0x0f,0x6f,0x8c,0x54,0x40,0x04,0x00,0x00 # movdqu xmm1, xmmword ptr [rsp + 2*rdx + 1088]
    .byte 0x66,0x0f,0x75,0xc8                  # pcmpeqw xmm1, xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xc8             # movd r8d, xmm1
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_38
    .byte 0x66,0xc7,0x84,0x54,0x40,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1088], 92
.LBB0_38:
    .byte 0x41,0xc1,0xe8,0x10                  # shr r8d, 16
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_40
    .byte 0x66,0xc7,0x84,0x54,0x42,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1090], 92
.LBB0_40:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x02        # pextrw r8d, xmm1, 2
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_42
    .byte 0x66,0xc7,0x84,0x54,0x44,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1092], 92
.LBB0_42:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x03        # pextrw r8d, xmm1, 3
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_44
    .byte 0x66,0xc7,0x84,0x54,0x46,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1094], 92
.LBB0_44:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x04        # pextrw r8d, xmm1, 4
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_46
    .byte 0x66,0xc7,0x84,0x54,0x48,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1096], 92
.LBB0_46:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x05        # pextrw r8d, xmm1, 5
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_48
    .byte 0x66,0xc7,0x84,0x54,0x4a,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1098], 92
.LBB0_48:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x06        # pextrw r8d, xmm1, 6
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_50
    .byte 0x66,0xc7,0x84,0x54,0x4c,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1100], 92
.LBB0_50:
    .byte 0x66,0x44,0x0f,0xc5,0xc1,0x07        # pextrw r8d, xmm1, 7
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_19
    .byte 0x66,0xc7,0x84,0x54,0x4e,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1102], 92
    jmp .LBB0_19
.LBB0_52:
    .byte 0x48,0x39,0xc8                       # cmp rax, rcx
    je .LBB0_69
    .byte 0xa8,0x0c                            # test al, 12
    je .LBB0_65
.LBB0_54:
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x83,0xe1,0xfc                  # and rcx, -4
    .byte 0x66,0x0f,0x6f,0x05 ; .long __xmm@0000002f0000002f0000002f0000002f-.-4 # movdqa xmm0, xmmword ptr [rip + __xmm@0000002f0000002f0000002f0000002f]
    .byte 0x66,0x0f,0x6f,0x0d ; .long __xmm@000000000000000000000000002f0000-.-4 # movdqa xmm1, xmmword ptr [rip + __xmm@000000000000000000000000002f0000]
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@0000000000000000002f000000000000-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@0000000000000000002f000000000000]
    jmp .LBB0_56
.LBB0_55:
    .byte 0x48,0x83,0xc2,0x04                  # add rdx, 4
    .byte 0x48,0x39,0xd1                       # cmp rcx, rdx
    je .LBB0_68
.LBB0_56:  # inner loop
    .byte 0xf3,0x0f,0x7e,0x9c,0x54,0x30,0x04,0x00,0x00 # movq xmm3, qword ptr [rsp + 2*rdx + 1072]
    .byte 0x66,0x0f,0x6f,0xe3                  # movdqa xmm4, xmm3
    .byte 0x66,0x0f,0x75,0xe0                  # pcmpeqw xmm4, xmm0
    .byte 0x66,0x41,0x0f,0x7e,0xe0             # movd r8d, xmm4
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_58
    .byte 0x66,0xc7,0x84,0x54,0x30,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1072], 92
.LBB0_58:
    .byte 0x66,0x0f,0x6f,0xe3                  # movdqa xmm4, xmm3
    .byte 0x66,0x0f,0x75,0xe1                  # pcmpeqw xmm4, xmm1
    .byte 0x66,0x44,0x0f,0xc5,0xc4,0x01        # pextrw r8d, xmm4, 1
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_60
    .byte 0x66,0xc7,0x84,0x54,0x32,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1074], 92
.LBB0_60:
    .byte 0x66,0x0f,0x70,0xe3,0x55             # pshufd xmm4, xmm3, 85
    .byte 0x66,0x0f,0x75,0xe0                  # pcmpeqw xmm4, xmm0
    .byte 0x66,0x44,0x0f,0xc5,0xc4,0x04        # pextrw r8d, xmm4, 4
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_62
    .byte 0x66,0xc7,0x84,0x54,0x34,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1076], 92
.LBB0_62:
    .byte 0x66,0x0f,0x75,0xda                  # pcmpeqw xmm3, xmm2
    .byte 0x66,0x44,0x0f,0xc5,0xc3,0x03        # pextrw r8d, xmm3, 3
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB0_55
    .byte 0x66,0xc7,0x84,0x54,0x36,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rdx + 1078], 92
    jmp .LBB0_55
.LBB0_64:
    .byte 0x48,0x8b,0x8c,0x24,0x38,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1592]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
.LBB0_65:
    .byte 0x66,0x83,0xbc,0x4c,0x30,0x04,0x00,0x00,0x2f # cmp word ptr [rsp + 2*rcx + 1072], 47
    jne .LBB0_67
    .byte 0x66,0xc7,0x84,0x4c,0x30,0x04,0x00,0x00,0x5c,0x00 # mov word ptr [rsp + 2*rcx + 1072], 92
.LBB0_67:
    .byte 0x48,0xff,0xc1                       # inc rcx
.LBB0_68:
    .byte 0x48,0x39,0xc8                       # cmp rax, rcx
    jne .LBB0_65
.LBB0_69:
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x9c,0x24,0x28,0x02,0x00,0x00 # lea rbx, [rsp + 552]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x8c,0x24,0x30,0x04,0x00,0x00 # lea rcx, [rsp + 1072]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetFullPathNameW-.-4 # call qword ptr [rip + __imp_GetFullPathNameW]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x3d,0x03,0x01,0x00,0x00             # cmp eax, 259
    jae .LBB0_71
    .byte 0x48,0x8d,0xbc,0x24,0x30,0x04,0x00,0x00 # lea rdi, [rsp + 1072]
    .byte 0x4c,0x8d,0x84,0x24,0x28,0x02,0x00,0x00 # lea r8, [rsp + 552]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc1,0xff,0xff,0xff,0xff   # mov r9, -1
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
.LBB0_71:
    .byte 0x48,0x8d,0x5c,0x24,0x20             # lea rbx, [rsp + 32]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x8c,0x24,0x30,0x04,0x00,0x00 # lea rcx, [rsp + 1072]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetLongPathNameW-.-4 # call qword ptr [rip + __imp_GetLongPathNameW]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x3d,0x02,0x01,0x00,0x00             # cmp eax, 258
    ja .LBB0_73
    .byte 0x48,0x8d,0xbc,0x24,0x30,0x04,0x00,0x00 # lea rdi, [rsp + 1072]
    .byte 0x4c,0x8d,0x44,0x24,0x20             # lea r8, [rsp + 32]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc1,0xff,0xff,0xff,0xff   # mov r9, -1
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
.LBB0_73:
    .byte 0x48,0x83,0xff,0x04                  # cmp rdi, 4
    jb .LBB0_77
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
.LBB0_75:  # inner loop
    .byte 0x66,0x83,0xbc,0x7c,0x2e,0x04,0x00,0x00,0x5c # cmp word ptr [rsp + 2*rdi + 1070], 92
    jne .LBB0_80
    .byte 0x66,0xc7,0x84,0x7c,0x2e,0x04,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2*rdi + 1070], 0
    .byte 0x48,0xff,0xcf                       # dec rdi
    .byte 0x48,0x83,0xff,0x03                  # cmp rdi, 3
    ja .LBB0_75
    jmp .LBB0_80
.LBB0_77:
    .byte 0x48,0x83,0xff,0x02                  # cmp rdi, 2
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    jne .LBB0_80
    .byte 0x66,0x83,0xbc,0x24,0x32,0x04,0x00,0x00,0x3a # cmp word ptr [rsp + 1074], 58
    jne .LBB0_80
    .byte 0xc7,0x84,0x24,0x34,0x04,0x00,0x00,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 1076], 92
.LBB0_80:
    .byte 0x4c,0x8d,0x84,0x24,0x30,0x04,0x00,0x00 # lea r8, [rsp + 1072]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc1,0xff,0xff,0xff,0xff   # mov r9, -1
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    .byte 0x0f,0x95,0xc0                       # setne al
    jmp .LBB0_12
    .seh_endproc

# xsettings_get_parent_dir(file_path, out_dir, cap)
    .def xsettings_get_parent_dir; .scl 2; .type 32; .endef
    .globl xsettings_get_parent_dir
    .p2align 2
xsettings_get_parent_dir:
    .seh_proc xsettings_get_parent_dir
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x38,0x02,0x00,0x00   # sub rsp, 568
    .seh_stackalloc 568
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x30,0x02,0x00,0x00 # mov qword ptr [rsp + 560], rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB1_7
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB1_7
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x8d,0x5c,0x24,0x28             # lea rbx, [rsp + 40]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x49,0x89,0xce                       # mov r14, rcx
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    je .LBB1_3
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_3
    .byte 0x66,0x83,0x7c,0x24,0x28,0x00        # cmp word ptr [rsp + 40], 0
    je .LBB1_3
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    # kill: def $al killed $al def $eax
    jmp .LBB1_7
.LBB1_3:
    .byte 0x66,0xc7,0x06,0x00,0x00             # mov word ptr [rsi], 0
    .byte 0x31,0xc0                            # xor eax, eax
.LBB1_7:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB1_9
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x02,0x00,0x00   # add rsp, 568
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_9:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_init_defaults(s)
    .def xsettings_init_defaults; .scl 2; .type 32; .endef
    .globl __xmm@000003480000053c8000000080000000

    .section .rdata,"dr",discard,__xmm@000003480000053c8000000080000000
    .p2align 4, 0x0
__xmm@000003480000053c8000000080000000:
    .long 2147483648                      # 0x80000000
    .long 2147483648                      # 0x80000000
    .long 1340                            # 0x53c
    .long 840                             # 0x348
    .text
    .globl xsettings_init_defaults
    .p2align 2
xsettings_init_defaults:
    .seh_proc xsettings_init_defaults
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x41,0xb8,0x40,0x40,0x00,0x00        # mov r8d, 16448
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xc6,0x46,0x04,0x01                  # mov byte ptr [rsi + 4], 1
    .byte 0x48,0x8d,0x4e,0x06                  # lea rcx, [rsi + 6]
    .byte 0x4c,0x8d,0x05 ; .long W_bommerts_c3d93f83-.-4 # lea r8, [rip + W_bommerts_c3d93f83]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x8e,0x86,0x00,0x00,0x00   # lea rcx, [rsi + 134]
    .byte 0x4c,0x8d,0x05 ; .long W_xImage_df4c79df-.-4 # lea r8, [rip + W_xImage_df4c79df]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc7,0x86,0x08,0x01,0x00,0x00,0x18,0x00,0x00,0x00 # mov dword ptr [rsi + 264], 24
    .byte 0x48,0xc7,0x86,0x10,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 272], 0
    .byte 0xc7,0x86,0x18,0x01,0x00,0x00,0xa0,0x00,0x00,0x00 # mov dword ptr [rsi + 280], 160
    .byte 0x66,0xc7,0x86,0x1c,0x01,0x00,0x00,0x01,0x00 # mov word ptr [rsi + 284], 1
    .byte 0xc7,0x86,0x20,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsi + 288], 0
    .byte 0xc6,0x86,0x24,0x01,0x00,0x00,0x00   # mov byte ptr [rsi + 292], 0
    .byte 0x48,0x8d,0xbe,0x26,0x01,0x00,0x00   # lea rdi, [rsi + 294]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x27,0x00,0x00,0x00             # mov edx, 39
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    jns .LBB2_2
    .byte 0x4c,0x8d,0x05 ; .long W_C_4f07e6f9-.-4 # lea r8, [rip + W_C_4f07e6f9]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB2_2:
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x01,0x01,0x01,0x01 # movabs rax, 72340172821233664
    .byte 0x48,0x89,0x86,0x30,0x03,0x00,0x00   # mov qword ptr [rsi + 816], rax
    .byte 0x66,0xc7,0x86,0x38,0x03,0x00,0x00,0x01,0x01 # mov word ptr [rsi + 824], 257
    .byte 0xc7,0x86,0x3c,0x03,0x00,0x00,0x40,0x01,0x00,0x00 # mov dword ptr [rsi + 828], 320
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0x04,0x40 # movabs rax, 4612811918334230528
    .byte 0x48,0x89,0x86,0x40,0x03,0x00,0x00   # mov qword ptr [rsi + 832], rax
    .byte 0xc7,0x86,0x48,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsi + 840], 0
    .byte 0x66,0xc7,0x86,0x4c,0x03,0x00,0x00,0x00,0x01 # mov word ptr [rsi + 844], 256
    .byte 0xc6,0x86,0x4e,0x03,0x00,0x00,0x01   # mov byte ptr [rsi + 846], 1
    .byte 0xc7,0x86,0x50,0x03,0x00,0x00,0x5a,0x00,0x00,0x00 # mov dword ptr [rsi + 848], 90
    .byte 0xc6,0x86,0x54,0x03,0x00,0x00,0x01   # mov byte ptr [rsi + 852], 1
    .byte 0xc7,0x86,0x58,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsi + 856], 0
    .byte 0xc6,0x86,0x5c,0x03,0x00,0x00,0x00   # mov byte ptr [rsi + 860], 0
    .byte 0xc7,0x86,0xe4,0x23,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsi + 9188], 1
    .byte 0x48,0x8d,0x8e,0xe8,0x23,0x00,0x00   # lea rcx, [rsi + 9192]
    .byte 0x4c,0x8d,0x05 ; .long W_Microsoft_Paint_8410bbb7-.-4 # lea r8, [rip + W_Microsoft_Paint_8410bbb7]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x8e,0x68,0x24,0x00,0x00   # lea rcx, [rsi + 9320]
    .byte 0x4c,0x8d,0x05 ; .long W_mspaint_exe_a2d93320-.-4 # lea r8, [rip + W_mspaint_exe_a2d93320]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x8e,0x70,0x26,0x00,0x00   # lea rcx, [rsi + 9840]
    .byte 0x4c,0x8d,0x05 ; .long W_file_e4373fec-.-4 # lea r8, [rip + W_file_e4373fec]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc6,0x86,0x28,0x40,0x00,0x00,0x00   # mov byte ptr [rsi + 16424], 0
    .byte 0x0f,0x28,0x05 ; .long __xmm@000003480000053c8000000080000000-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@000003480000053c8000000080000000]
    .byte 0x0f,0x11,0x86,0x2c,0x40,0x00,0x00   # movups xmmword ptr [rsi + 16428], xmm0
    .byte 0xc6,0x86,0x3c,0x40,0x00,0x00,0x00   # mov byte ptr [rsi + 16444], 0
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xsettings_detect_portable(app_dir)
    .def xsettings_detect_portable; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xsettings_detect_portable
    .globl xsettings_detect_portable
    .p2align 2
xsettings_detect_portable:
    .seh_proc xsettings_detect_portable
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x81,0xec,0x48,0x04,0x00,0x00   # sub rsp, 1096
    .seh_stackalloc 1096
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x04,0x00,0x00 # mov qword ptr [rsp + 1088], rax
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x4c,0x8d,0x0d ; .long W_s_portable_txt_8042fa99-.-4 # lea r9, [rip + W_s_portable_txt_8042fa99]
    .byte 0x48,0x8d,0xbc,0x24,0x38,0x02,0x00,0x00 # lea rdi, [rsp + 568]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_portable_3f3281f7-.-4 # lea r9, [rip + W_s_xImageMachine_portable_3f3281f7]
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x83,0xf9,0xff                       # cmp ecx, -1
    jne .LBB3_2
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    .byte 0x0f,0x95,0xc0                       # setne al
.LBB3_2:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB3_4
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x04,0x00,0x00   # add rsp, 1096
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_4:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc
    .text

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
    jne .LBB4_2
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
.LBB4_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_get_data_dir(out_dir, cap, override_app_dir)
    .def xsettings_get_data_dir; .scl 2; .type 32; .endef
    .text
    .globl xsettings_get_data_dir
    .p2align 2
xsettings_get_data_dir:
    .seh_proc xsettings_get_data_dir
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x48,0x06,0x00,0x00   # sub rsp, 1608
    .seh_stackalloc 1608
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x06,0x00,0x00 # mov qword ptr [rsp + 1600], rax
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB5_3
    .byte 0x66,0x41,0x83,0x38,0x00             # cmp word ptr [r8], 0
    je .LBB5_3
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB5_4
.LBB5_3:
    .byte 0x48,0x8d,0x5c,0x24,0x28             # lea rbx, [rsp + 40]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
.LBB5_4:
    .byte 0x4c,0x8d,0x74,0x24,0x28             # lea r14, [rsp + 40]
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_portable_txt_8042fa99-.-4 # lea r9, [rip + W_s_portable_txt_8042fa99]
    .byte 0x48,0x8d,0x9c,0x24,0x38,0x04,0x00,0x00 # lea rbx, [rsp + 1080]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_portable_3f3281f7-.-4 # lea r9, [rip + W_s_xImageMachine_portable_3f3281f7]
    .byte 0x48,0x8d,0x8c,0x24,0x30,0x02,0x00,0x00 # lea rcx, [rsp + 560]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    jne .LBB5_6
    .byte 0x48,0x8d,0x8c,0x24,0x30,0x02,0x00,0x00 # lea rcx, [rsp + 560]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB5_7
.LBB5_6:
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_PortableData_39981514-.-4 # lea r9, [rip + W_s_PortableData_39981514]
.LBB5_10:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x48,0x8b,0x84,0x24,0x40,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1600]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_12
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x06,0x00,0x00   # add rsp, 1608
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB5_7:
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x1a,0x00,0x00,0x00             # mov edx, 26
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB5_9
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_cd231a5c-.-4 # lea r9, [rip + W_s_xImageMachine_cd231a5c]
    jmp .LBB5_10
.LBB5_9:
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_Data_063f562f-.-4 # lea r9, [rip + W_s_Data_063f562f]
    jmp .LBB5_10
.LBB5_12:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1600]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_load(s, override_data_dir)
    .def xsettings_load; .scl 2; .type 32; .endef
    .globl __real@4020000000000000

    .section .rdata,"dr",discard,__real@4020000000000000
    .p2align 3, 0x0
__real@4020000000000000:
    .quad 0x4020000000000000              # double 8
    .globl __real@4004000000000000

    .section .rdata,"dr",discard,__real@4004000000000000
    .p2align 3, 0x0
__real@4004000000000000:
    .quad 0x4004000000000000              # double 2.5
    .globl __real@3ff8000000000000

    .section .rdata,"dr",discard,__real@3ff8000000000000
    .p2align 3, 0x0
__real@3ff8000000000000:
    .quad 0x3ff8000000000000              # double 1.5
    .text
    .globl xsettings_load
    .p2align 2
xsettings_load:
    .seh_proc xsettings_load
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
    .byte 0x48,0x81,0xec,0x28,0x07,0x00,0x00   # sub rsp, 1832
    .seh_stackalloc 1832
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xcd                       # mov rbp, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x20,0x07,0x00,0x00 # mov qword ptr [rsp + 1824], rax
    .byte 0xe8 ; .long xsettings_init_defaults-.-4 # call xsettings_init_defaults
    .byte 0x4c,0x8d,0xb4,0x24,0x08,0x01,0x00,0x00 # lea r14, [rsp + 264]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_portable_txt_8042fa99-.-4 # lea r9, [rip + W_s_portable_txt_8042fa99]
    .byte 0x48,0x8d,0x9c,0x24,0x18,0x05,0x00,0x00 # lea rbx, [rsp + 1304]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_portable_3f3281f7-.-4 # lea r9, [rip + W_s_xImageMachine_portable_3f3281f7]
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x03,0x00,0x00 # lea rcx, [rsp + 784]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    jne .LBB6_2
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x03,0x00,0x00 # lea rcx, [rsp + 784]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    .byte 0x0f,0x95,0xc1                       # setne cl
.LBB6_2:
    .byte 0x88,0x8d,0x5c,0x03,0x00,0x00        # mov byte ptr [rbp + 860], cl
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_5
    .byte 0x66,0x83,0x3f,0x00                  # cmp word ptr [rdi], 0
    je .LBB6_5
    .byte 0x4c,0x8d,0xb4,0x24,0x18,0x05,0x00,0x00 # lea r14, [rsp + 1304]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    jmp .LBB6_6
.LBB6_5:
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x05,0x00,0x00 # lea rcx, [rsp + 1304]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xsettings_get_data_dir-.-4 # call xsettings_get_data_dir
.LBB6_6:
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImage_ini_6d216da0-.-4 # lea r9, [rip + W_s_xImage_ini_6d216da0]
    .byte 0x48,0x8d,0xbc,0x24,0x10,0x03,0x00,0x00 # lea rdi, [rsp + 784]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB6_19
    .byte 0x48,0x8d,0x1d ; .long W_General_27f3f737-.-4 # lea rbx, [rip + W_General_27f3f737]
    .byte 0x48,0x8d,0x15 ; .long W_ThemeMode_83f91076-.-4 # lea rdx, [rip + W_ThemeMode_83f91076]
    .byte 0x4c,0x8b,0x25 ; .long __imp_GetPrivateProfileIntW-.-4 # mov r12, qword ptr [rip + __imp_GetPrivateProfileIntW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x45,0x00                       # mov dword ptr [rbp], eax
    .byte 0x48,0x8d,0x15 ; .long W_AutoUpdateEnabled_01b6c7d4-.-4 # lea rdx, [rip + W_AutoUpdateEnabled_01b6c7d4]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x45,0x04                  # setne byte ptr [rbp + 4]
    .byte 0x4c,0x8d,0x4d,0x06                  # lea r9, [rbp + 6]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x8d,0x15 ; .long W_GitHubOwner_77c9a288-.-4 # lea rdx, [rip + W_GitHubOwner_77c9a288]
    .byte 0x4c,0x8d,0x05 ; .long W_bommerts_c3d93f83-.-4 # lea r8, [rip + W_bommerts_c3d93f83]
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetPrivateProfileStringW-.-4 # mov r13, qword ptr [rip + __imp_GetPrivateProfileStringW]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x8d,0x86,0x00,0x00,0x00   # lea r9, [rbp + 134]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x8d,0x15 ; .long W_GitHubRepo_6d15b166-.-4 # lea rdx, [rip + W_GitHubRepo_6d15b166]
    .byte 0x4c,0x8d,0x05 ; .long W_xImage_df4c79df-.-4 # lea r8, [rip + W_xImage_df4c79df]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x8d,0x15 ; .long W_UpdateIntervalHours_4b89aa58-.-4 # lea rdx, [rip + W_UpdateIntervalHours_4b89aa58]
    .byte 0xbe,0x18,0x00,0x00,0x00             # mov esi, 24
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x18,0x00,0x00,0x00        # mov r8d, 24
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x3d,0x38,0x22,0x00,0x00             # cmp eax, 8760
    .byte 0xb9,0x38,0x22,0x00,0x00             # mov ecx, 8760
    .byte 0x0f,0x42,0xc8                       # cmovb ecx, eax
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x48,0xce                       # cmovs ecx, esi
    .byte 0x89,0x8d,0x08,0x01,0x00,0x00        # mov dword ptr [rbp + 264], ecx
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x8d,0x15 ; .long W_LastUpdateCheck_e793133c-.-4 # lea rdx, [rip + W_LastUpdateCheck_e793133c]
    .byte 0x4c,0x8d,0x05 ; .long W_0_50a15c47-.-4 # lea r8, [rip + W_0_50a15c47]
    .byte 0x4c,0x8d,0xb4,0x24,0x18,0x05,0x00,0x00 # lea r14, [rsp + 1304]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x0a,0x00,0x00,0x00        # mov r8d, 10
    .byte 0xe8 ; .long _wcstoi64-.-4           # call _wcstoi64
    .byte 0x48,0x89,0x85,0x10,0x01,0x00,0x00   # mov qword ptr [rbp + 272], rax
    .byte 0x4c,0x8d,0x3d ; .long W_Browser_0fdae9cc-.-4 # lea r15, [rip + W_Browser_0fdae9cc]
    .byte 0x48,0x8d,0x15 ; .long W_ThumbSize_8279a2de-.-4 # lea rdx, [rip + W_ThumbSize_8279a2de]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0xa0,0x00,0x00,0x00        # mov r8d, 160
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x83,0xf8,0x61                       # cmp eax, 97
    .byte 0xb9,0x60,0x00,0x00,0x00             # mov ecx, 96
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x81,0xf9,0x2c,0x01,0x00,0x00        # cmp ecx, 300
    .byte 0xb8,0x2c,0x01,0x00,0x00             # mov eax, 300
    .byte 0x0f,0x4c,0xc1                       # cmovl eax, ecx
    .byte 0x89,0x85,0x18,0x01,0x00,0x00        # mov dword ptr [rbp + 280], eax
    .byte 0x48,0x8d,0x15 ; .long W_ShowFolders_efaab9f2-.-4 # lea rdx, [rip + W_ShowFolders_efaab9f2]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x1c,0x01,0x00,0x00   # setne byte ptr [rbp + 284]
    .byte 0x48,0x8d,0x15 ; .long W_ShowHidden_b865c17c-.-4 # lea rdx, [rip + W_ShowHidden_b865c17c]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x1d,0x01,0x00,0x00   # setne byte ptr [rbp + 285]
    .byte 0x48,0x8d,0x15 ; .long W_SortField_459a9fef-.-4 # lea rdx, [rip + W_SortField_459a9fef]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x20,0x01,0x00,0x00        # mov dword ptr [rbp + 288], eax
    .byte 0x48,0x8d,0x15 ; .long W_SortDesc_267bd9a8-.-4 # lea rdx, [rip + W_SortDesc_267bd9a8]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x24,0x01,0x00,0x00   # setne byte ptr [rbp + 292]
    .byte 0x4c,0x8d,0x85,0x26,0x01,0x00,0x00   # lea r8, [rbp + 294]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 260
    .byte 0x48,0x8d,0x15 ; .long W_LastFolder_4eaa8f9c-.-4 # lea rdx, [rip + W_LastFolder_4eaa8f9c]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4d,0x89,0xc1                       # mov r9, r8
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8d,0x3d ; .long W_Viewer_3e8f0410-.-4 # lea r15, [rip + W_Viewer_3e8f0410]
    .byte 0x48,0x8d,0x15 ; .long W_WheelAction_01b2ba76-.-4 # lea rdx, [rip + W_WheelAction_01b2ba76]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x30,0x03,0x00,0x00        # mov dword ptr [rbp + 816], eax
    .byte 0x48,0x8d,0x15 ; .long W_SingleClickActual_5a377880-.-4 # lea rdx, [rip + W_SingleClickActual_5a377880]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x34,0x03,0x00,0x00   # setne byte ptr [rbp + 820]
    .byte 0x48,0x8d,0x15 ; .long W_AutoRotateExif_8e3a03b1-.-4 # lea rdx, [rip + W_AutoRotateExif_8e3a03b1]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x35,0x03,0x00,0x00   # setne byte ptr [rbp + 821]
    .byte 0x48,0x8d,0x15 ; .long W_SmoothScaling_1c4aaf60-.-4 # lea rdx, [rip + W_SmoothScaling_1c4aaf60]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x36,0x03,0x00,0x00   # setne byte ptr [rbp + 822]
    .byte 0x48,0x8d,0x15 ; .long W_FsShowFilename_0defaf23-.-4 # lea rdx, [rip + W_FsShowFilename_0defaf23]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x37,0x03,0x00,0x00   # setne byte ptr [rbp + 823]
    .byte 0x48,0x8d,0x15 ; .long W_WrapNav_6eab4310-.-4 # lea rdx, [rip + W_WrapNav_6eab4310]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x38,0x03,0x00,0x00   # setne byte ptr [rbp + 824]
    .byte 0x4c,0x8d,0x3d ; .long W_Magnifier_e9a933eb-.-4 # lea r15, [rip + W_Magnifier_e9a933eb]
    .byte 0x48,0x8d,0x15 ; .long W_Enabled_1b6d69b7-.-4 # lea rdx, [rip + W_Enabled_1b6d69b7]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x39,0x03,0x00,0x00   # setne byte ptr [rbp + 825]
    .byte 0x48,0x8d,0x15 ; .long W_Size_3267d13f-.-4 # lea rdx, [rip + W_Size_3267d13f]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x40,0x01,0x00,0x00        # mov r8d, 320
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x3c,0x03,0x00,0x00        # mov dword ptr [rbp + 828], eax
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x8d,0x15 ; .long W_Zoom_96615f7d-.-4 # lea rdx, [rip + W_Zoom_96615f7d]
    .byte 0x4c,0x8d,0x05 ; .long W_2_5_dbdeb2b4-.-4 # lea r8, [rip + W_2_5_dbdeb2b4]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long wcstod-.-4              # call wcstod
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@4020000000000000-.-4 # movsd xmm1, qword ptr [rip + 8]
    .byte 0xf2,0x0f,0xc2,0xc8,0x01             # cmpltsd xmm1, xmm0
    .byte 0x66,0x0f,0x28,0xd1                  # movapd xmm2, xmm1
    .byte 0x66,0x0f,0x55,0xd0                  # andnpd xmm2, xmm0
    .byte 0xf2,0x0f,0x10,0x1d ; .long __real@4004000000000000-.-4 # movsd xmm3, qword ptr [rip + 2.5]
    .byte 0x66,0x0f,0x54,0xcb                  # andpd xmm1, xmm3
    .byte 0x66,0x0f,0x56,0xca                  # orpd xmm1, xmm2
    .byte 0xf2,0x0f,0xc2,0x05 ; .long __real@3ff8000000000000-.-5 ; .byte 0x01 # cmpltsd xmm0, qword ptr [rip + 1.5]
    .byte 0x66,0x0f,0x28,0xd0                  # movapd xmm2, xmm0
    .byte 0x66,0x0f,0x55,0xd1                  # andnpd xmm2, xmm1
    .byte 0x66,0x0f,0x54,0xc3                  # andpd xmm0, xmm3
    .byte 0x66,0x0f,0x56,0xc2                  # orpd xmm0, xmm2
    .byte 0x66,0x0f,0x13,0x85,0x40,0x03,0x00,0x00 # movlpd qword ptr [rbp + 832], xmm0
    .byte 0x48,0x8d,0x15 ; .long W_Shape_47aeeba1-.-4 # lea rdx, [rip + W_Shape_47aeeba1]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x48,0x03,0x00,0x00        # mov dword ptr [rbp + 840], eax
    .byte 0x4c,0x8d,0x35 ; .long W_Advanced_e1a3e251-.-4 # lea r14, [rip + W_Advanced_e1a3e251]
    .byte 0x48,0x8d,0x15 ; .long W_DualMonitor_8485888f-.-4 # lea rdx, [rip + W_DualMonitor_8485888f]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x4c,0x03,0x00,0x00   # setne byte ptr [rbp + 844]
    .byte 0x48,0x8d,0x15 ; .long W_DualInstances_1c7d5e95-.-4 # lea rdx, [rip + W_DualInstances_1c7d5e95]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x4d,0x03,0x00,0x00   # setne byte ptr [rbp + 845]
    .byte 0x48,0x8d,0x15 ; .long W_EscToExit_736a12c9-.-4 # lea rdx, [rip + W_EscToExit_736a12c9]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x4e,0x03,0x00,0x00   # setne byte ptr [rbp + 846]
    .byte 0x48,0x8d,0x15 ; .long W_JpegQuality_2dbf676d-.-4 # lea rdx, [rip + W_JpegQuality_2dbf676d]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x50,0x03,0x00,0x00        # mov dword ptr [rbp + 848], eax
    .byte 0x48,0x8d,0x15 ; .long W_PreserveExif_5d71a7a1-.-4 # lea rdx, [rip + W_PreserveExif_5d71a7a1]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x85,0x54,0x03,0x00,0x00   # setne byte ptr [rbp + 852]
    .byte 0x48,0x8d,0x15 ; .long W_DefaultResample_c5f96536-.-4 # lea rdx, [rip + W_DefaultResample_c5f96536]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0x85,0x58,0x03,0x00,0x00        # mov dword ptr [rbp + 856], eax
    .byte 0x48,0x8d,0x0d ; .long W_Favorites_d451c7f4-.-4 # lea rcx, [rip + W_Favorites_d451c7f4]
    .byte 0x48,0x8d,0x15 ; .long W_Count_167db8c2-.-4 # lea rdx, [rip + W_Count_167db8c2]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x83,0xf8,0x10                       # cmp eax, 16
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x89,0x8d,0x60,0x03,0x00,0x00        # mov dword ptr [rbp + 864], ecx
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_10
    .byte 0x48,0x8d,0x9d,0x64,0x03,0x00,0x00   # lea rbx, [rbp + 868]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x4c,0x8d,0x35 ; .long W_Fav_d_c61da408-.-4 # lea r14, [rip + W_Fav_d_c61da408]
    .byte 0x4c,0x8d,0xbc,0x24,0xc8,0x00,0x00,0x00 # lea r15, [rsp + 200]
    .byte 0x4c,0x8d,0x25 ; .long W_Favorites_d451c7f4-.-4 # lea r12, [rip + W_Favorites_d451c7f4]
    .byte 0x4c,0x8d,0x2d ; .long A_data_66d982d3-.-4 # lea r13, [rip + A_data_66d982d3]
.LBB6_9:  # inner loop
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 260
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xff,0x15 ; .long __imp_GetPrivateProfileStringW-.-4 # call qword ptr [rip + __imp_GetPrivateProfileStringW]
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x63,0x85,0x60,0x03,0x00,0x00   # movsxd rax, dword ptr [rbp + 864]
    .byte 0x48,0x81,0xc3,0x08,0x02,0x00,0x00   # add rbx, 520
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jl .LBB6_9
.LBB6_10:
    .byte 0x48,0x89,0x6c,0x24,0x38             # mov qword ptr [rsp + 56], rbp
    .byte 0x48,0x8d,0x0d ; .long W_Editors_6795dafd-.-4 # lea rcx, [rip + W_Editors_6795dafd]
    .byte 0x48,0x8d,0x15 ; .long W_Count_167db8c2-.-4 # lea rdx, [rip + W_Count_167db8c2]
    .byte 0x48,0x8d,0xbc,0x24,0x10,0x03,0x00,0x00 # lea rdi, [rsp + 784]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_GetPrivateProfileIntW-.-4 # call qword ptr [rip + __imp_GetPrivateProfileIntW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB6_14
    .byte 0x83,0xf8,0x08                       # cmp eax, 8
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0x0f,0x42,0xc8                       # cmovb ecx, eax
    .byte 0x48,0x8b,0x54,0x24,0x38             # mov rdx, qword ptr [rsp + 56]
    .byte 0x89,0x8a,0xe4,0x23,0x00,0x00        # mov dword ptr [rdx + 9188], ecx
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_14
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x98,0x70,0x26,0x00,0x00   # lea rbx, [rax + 9840]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x4c,0x8d,0xac,0x24,0x88,0x00,0x00,0x00 # lea r13, [rsp + 136]
    .byte 0x4c,0x8d,0x74,0x24,0x48             # lea r14, [rsp + 72]
    .byte 0x4c,0x8d,0x25 ; .long W_Editors_6795dafd-.-4 # lea r12, [rip + W_Editors_6795dafd]
    .byte 0x48,0x8d,0x2d ; .long A_data_66d982d3-.-4 # lea rbp, [rip + A_data_66d982d3]
.LBB6_13:  # inner loop
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x8d,0xbc,0x24,0xc8,0x00,0x00,0x00 # lea r15, [rsp + 200]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_Name_d_e9e1b4c6-.-4 # lea r9, [rip + W_Name_d_e9e1b4c6]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_Exe_d_b082f829-.-4 # lea r9, [rip + W_Exe_d_b082f829]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_Args_d_cf86fe55-.-4 # lea r9, [rip + W_Args_d_cf86fe55]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x8b,0x78,0xfd,0xff,0xff   # lea r9, [rbx - 648]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetPrivateProfileStringW-.-4 # mov r15, qword ptr [rip + __imp_GetPrivateProfileStringW]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8d,0x8b,0xf8,0xfd,0xff,0xff   # lea r9, [rbx - 520]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 260
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0xc7,0x44,0x24,0x20,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 128
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x4c,0x8d,0x05 ; .long W_file_e4373fec-.-4 # lea r8, [rip + W_file_e4373fec]
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x81,0xc3,0x88,0x03,0x00,0x00   # add rbx, 904
    .byte 0x48,0x39,0x74,0x24,0x40             # cmp qword ptr [rsp + 64], rsi
    jne .LBB6_13
.LBB6_14:
    .byte 0x48,0x8d,0x0d ; .long W_Window_9324538c-.-4 # lea rcx, [rip + W_Window_9324538c]
    .byte 0x48,0x8d,0x15 ; .long W_HasPlacement_155c496c-.-4 # lea rdx, [rip + W_HasPlacement_155c496c]
    .byte 0x4c,0x8d,0x8c,0x24,0x10,0x03,0x00,0x00 # lea r9, [rsp + 784]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetPrivateProfileIntW-.-4 # call qword ptr [rip + __imp_GetPrivateProfileIntW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x8b,0x74,0x24,0x38             # mov rsi, qword ptr [rsp + 56]
    .byte 0x0f,0x95,0x86,0x28,0x40,0x00,0x00   # setne byte ptr [rsi + 16424]
    je .LBB6_19
    .byte 0x48,0x8d,0x1d ; .long W_Window_9324538c-.-4 # lea rbx, [rip + W_Window_9324538c]
    .byte 0x48,0x8d,0x15 ; .long W_X_46c87cb8-.-4 # lea rdx, [rip + W_X_46c87cb8]
    .byte 0x48,0x8d,0xbc,0x24,0x10,0x03,0x00,0x00 # lea rdi, [rsp + 784]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x00,0x00,0x00,0x80        # mov r8d, -2147483648
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetPrivateProfileIntW-.-4 # mov r14, qword ptr [rip + __imp_GetPrivateProfileIntW]
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x86,0x2c,0x40,0x00,0x00        # mov dword ptr [rsi + 16428], eax
    .byte 0x48,0x8d,0x15 ; .long W_Y_ebe3e408-.-4 # lea rdx, [rip + W_Y_ebe3e408]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x00,0x00,0x00,0x80        # mov r8d, -2147483648
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x86,0x30,0x40,0x00,0x00        # mov dword ptr [rsi + 16432], eax
    .byte 0x48,0x8d,0x15 ; .long W_Width_b977bfdb-.-4 # lea rdx, [rip + W_Width_b977bfdb]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x3c,0x05,0x00,0x00        # mov r8d, 1340
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x86,0x34,0x40,0x00,0x00        # mov dword ptr [rsi + 16436], eax
    .byte 0x48,0x8d,0x15 ; .long W_Height_a81ddf38-.-4 # lea rdx, [rip + W_Height_a81ddf38]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x48,0x03,0x00,0x00        # mov r8d, 840
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0x86,0x38,0x40,0x00,0x00        # mov dword ptr [rsi + 16440], eax
    .byte 0x48,0x8d,0x15 ; .long W_Maximized_3df333dc-.-4 # lea rdx, [rip + W_Maximized_3df333dc]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x86,0x3c,0x40,0x00,0x00   # setne byte ptr [rsi + 16444]
    .byte 0x81,0xbe,0x34,0x40,0x00,0x00,0x7f,0x02,0x00,0x00 # cmp dword ptr [rsi + 16436], 639
    jg .LBB6_17
    .byte 0xc7,0x86,0x34,0x40,0x00,0x00,0x80,0x02,0x00,0x00 # mov dword ptr [rsi + 16436], 640
.LBB6_17:
    .byte 0x81,0xbe,0x38,0x40,0x00,0x00,0xa3,0x01,0x00,0x00 # cmp dword ptr [rsi + 16440], 419
    jg .LBB6_19
    .byte 0xc7,0x86,0x38,0x40,0x00,0x00,0xa4,0x01,0x00,0x00 # mov dword ptr [rsi + 16440], 420
.LBB6_19:
    .byte 0x48,0x8b,0x84,0x24,0x20,0x07,0x00,0x00 # mov rax, qword ptr [rsp + 1824]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB6_21
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x28,0x07,0x00,0x00   # add rsp, 1832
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
.LBB6_21:
    .byte 0x48,0x8b,0x8c,0x24,0x20,0x07,0x00,0x00 # mov rcx, qword ptr [rsp + 1824]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_save(s, override_data_dir)
    .def xsettings_save; .scl 2; .type 32; .endef
    .globl xsettings_save
    .p2align 2
xsettings_save:
    .seh_proc xsettings_save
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
    .byte 0x48,0x81,0xec,0xf8,0x04,0x00,0x00   # sub rsp, 1272
    .seh_stackalloc 1272
    .seh_endprologue
    .byte 0x49,0x89,0xcd                       # mov r13, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf0,0x04,0x00,0x00 # mov qword ptr [rsp + 1264], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB7_3
    .byte 0x49,0x89,0xd0                       # mov r8, rdx
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB7_3
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    jmp .LBB7_4
.LBB7_3:
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x02,0x00,0x00 # lea rcx, [rsp + 744]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xsettings_get_data_dir-.-4 # call xsettings_get_data_dir
.LBB7_4:
    .byte 0x48,0x8d,0x84,0x24,0xe8,0x02,0x00,0x00 # lea rax, [rsp + 744]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImage_ini_6d216da0-.-4 # lea r9, [rip + W_s_xImage_ini_6d216da0]
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x00,0x00,0x00 # lea rcx, [rsp + 224]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0xb9,0x00,0x20,0x00,0x00             # mov ecx, 8192
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_6
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x10,0x00,0x00 # mov qword ptr [rsp + 80], 4096
    .byte 0x0f,0x10,0x05 ; .long W_General_c0e6a841-.-4 # movups xmm0, xmmword ptr [rip + W_General_c0e6a841]
    .byte 0x0f,0x11,0x00                       # movups xmmword ptr [rax], xmm0
    .byte 0x48,0xb9,0x6c,0x00,0x5d,0x00,0x0d,0x00,0x0a,0x00 # movabs rcx, 2814805607776364
    .byte 0x48,0x89,0x48,0x0e                  # mov qword ptr [rax + 14], rcx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x0b,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 11
    .byte 0x66,0xc7,0x40,0x16,0x00,0x00        # mov word ptr [rax + 22], 0
.LBB7_6:
    .byte 0x41,0x8b,0x45,0x00                  # mov eax, dword ptr [r13]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_ThemeMode_83f91076-.-4 # lea rax, [rip + W_ThemeMode_83f91076]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_7
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_9:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_9
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_13
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_12
.LBB7_7:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_12:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_13:
    .byte 0x41,0x0f,0xb6,0x45,0x04             # movzx eax, byte ptr [r13 + 4]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_AutoUpdateEnabled_01b6c7d4-.-4 # lea rax, [rip + W_AutoUpdateEnabled_01b6c7d4]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_14
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_16:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_16
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_20
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_19
.LBB7_14:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_19:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_20:
    .byte 0x41,0x0f,0xb6,0x85,0x4e,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 846]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_EscToExit_736a12c9-.-4 # lea rax, [rip + W_EscToExit_736a12c9]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_21
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_23:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_23
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_27
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_26
.LBB7_21:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_26:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_27:
    .byte 0x4d,0x8d,0x45,0x06                  # lea r8, [r13 + 6]
    .byte 0x48,0x8d,0x15 ; .long W_GitHubOwner_77c9a288-.-4 # lea rdx, [rip + W_GitHubOwner_77c9a288]
    .byte 0x48,0x8d,0x74,0x24,0x40             # lea rsi, [rsp + 64]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x4d,0x8d,0x85,0x86,0x00,0x00,0x00   # lea r8, [r13 + 134]
    .byte 0x48,0x8d,0x15 ; .long W_GitHubRepo_6d15b166-.-4 # lea rdx, [rip + W_GitHubRepo_6d15b166]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x41,0x8b,0x85,0x08,0x01,0x00,0x00   # mov eax, dword ptr [r13 + 264]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_UpdateIntervalHours_4b89aa58-.-4 # lea rax, [rip + W_UpdateIntervalHours_4b89aa58]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_28
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_30:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_30
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_34
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_33
.LBB7_28:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_33:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_34:
    .byte 0x49,0x8b,0x85,0x10,0x01,0x00,0x00   # mov rax, qword ptr [r13 + 272]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_lld_9d68bb1d-.-4 # lea r9, [rip + W_lld_9d68bb1d]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_LastUpdateCheck_e793133c-.-4 # lea rdx, [rip + W_LastUpdateCheck_e793133c]
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x0e                  # lea rax, [rcx + 14]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_35
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_37:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_37
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_41
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_40
.LBB7_35:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_40:
    .byte 0x0f,0x10,0x05 ; .long W_Browser_1c0816f5+10-.-4 # movups xmm0, xmmword ptr [rip + W_Browser_1c0816f5+10]
    .byte 0x0f,0x11,0x44,0x48,0x0a             # movups xmmword ptr [rax + 2*rcx + 10], xmm0
    .byte 0x0f,0x10,0x05 ; .long W_Browser_1c0816f5-.-4 # movups xmm0, xmmword ptr [rip + W_Browser_1c0816f5]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0x8d,0x51,0x0d                  # lea rdx, [rcx + 13]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x1a,0x00,0x00   # mov word ptr [rax + 2*rcx + 26], 0
.LBB7_41:
    .byte 0x41,0x8b,0x85,0x18,0x01,0x00,0x00   # mov eax, dword ptr [r13 + 280]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_ThumbSize_8279a2de-.-4 # lea rax, [rip + W_ThumbSize_8279a2de]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_42
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_44:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_44
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_48
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_47
.LBB7_42:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_47:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_48:
    .byte 0x41,0x0f,0xb6,0x85,0x1c,0x01,0x00,0x00 # movzx eax, byte ptr [r13 + 284]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_ShowFolders_efaab9f2-.-4 # lea rax, [rip + W_ShowFolders_efaab9f2]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_49
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_51:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_51
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_55
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_54
.LBB7_49:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_54:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_55:
    .byte 0x41,0x0f,0xb6,0x85,0x1d,0x01,0x00,0x00 # movzx eax, byte ptr [r13 + 285]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_ShowHidden_b865c17c-.-4 # lea rax, [rip + W_ShowHidden_b865c17c]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_56
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_58:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_58
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_62
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_61
.LBB7_56:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_61:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_62:
    .byte 0x41,0x8b,0x85,0x20,0x01,0x00,0x00   # mov eax, dword ptr [r13 + 288]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_SortField_459a9fef-.-4 # lea rax, [rip + W_SortField_459a9fef]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_63
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_65:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_65
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_69
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_68
.LBB7_63:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_68:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_69:
    .byte 0x41,0x0f,0xb6,0x85,0x24,0x01,0x00,0x00 # movzx eax, byte ptr [r13 + 292]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_SortDesc_267bd9a8-.-4 # lea rax, [rip + W_SortDesc_267bd9a8]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_70
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_72:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_72
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_76
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_75
.LBB7_70:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_75:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_76:
    .byte 0x4d,0x8d,0x85,0x26,0x01,0x00,0x00   # lea r8, [r13 + 294]
    .byte 0x48,0x8d,0x15 ; .long W_LastFolder_4eaa8f9c-.-4 # lea rdx, [rip + W_LastFolder_4eaa8f9c]
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x0d                  # lea rax, [rcx + 13]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_77
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_79:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_79
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_83
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_82
.LBB7_77:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_82:
    .byte 0x0f,0x10,0x05 ; .long W_Viewer_55d59396-.-4 # movups xmm0, xmmword ptr [rip + W_Viewer_55d59396]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0xba,0x72,0x00,0x5d,0x00,0x0d,0x00,0x0a,0x00 # movabs rdx, 2814805607776370
    .byte 0x48,0x89,0x54,0x48,0x10             # mov qword ptr [rax + 2*rcx + 16], rdx
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x51,0x0c                  # lea rdx, [rcx + 12]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x18,0x00,0x00   # mov word ptr [rax + 2*rcx + 24], 0
.LBB7_83:
    .byte 0x41,0x8b,0x85,0x30,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 816]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_WheelAction_01b2ba76-.-4 # lea rax, [rip + W_WheelAction_01b2ba76]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_84
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_86:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_86
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_90
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_89
.LBB7_84:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_89:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_90:
    .byte 0x41,0x0f,0xb6,0x85,0x34,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 820]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_SingleClickActual_5a377880-.-4 # lea rax, [rip + W_SingleClickActual_5a377880]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_91
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_93:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_93
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_97
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_96
.LBB7_91:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_96:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_97:
    .byte 0x41,0x0f,0xb6,0x85,0x35,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 821]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_AutoRotateExif_8e3a03b1-.-4 # lea rax, [rip + W_AutoRotateExif_8e3a03b1]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_98
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_100:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_100
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_104
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_103
.LBB7_98:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_103:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_104:
    .byte 0x41,0x0f,0xb6,0x85,0x36,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 822]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_SmoothScaling_1c4aaf60-.-4 # lea rax, [rip + W_SmoothScaling_1c4aaf60]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_105
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_107:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_107
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_111
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_110
.LBB7_105:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_110:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_111:
    .byte 0x41,0x0f,0xb6,0x85,0x37,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 823]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_FsShowFilename_0defaf23-.-4 # lea rax, [rip + W_FsShowFilename_0defaf23]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_112
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_114:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_114
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_118
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_117
.LBB7_112:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_117:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_118:
    .byte 0x41,0x0f,0xb6,0x85,0x38,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 824]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_WrapNav_6eab4310-.-4 # lea rax, [rip + W_WrapNav_6eab4310]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_119
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_121:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_121
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_125
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_124
.LBB7_119:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_124:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_125:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x10                  # lea rax, [rcx + 16]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_126
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_128:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_128
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_132
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_131
.LBB7_126:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_131:
    .byte 0x0f,0x10,0x05 ; .long W_Magnifier_c9b63b59+14-.-4 # movups xmm0, xmmword ptr [rip + W_Magnifier_c9b63b59+14]
    .byte 0x0f,0x11,0x44,0x48,0x0e             # movups xmmword ptr [rax + 2*rcx + 14], xmm0
    .byte 0x0f,0x10,0x05 ; .long W_Magnifier_c9b63b59-.-4 # movups xmm0, xmmword ptr [rip + W_Magnifier_c9b63b59]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0x8d,0x51,0x0f                  # lea rdx, [rcx + 15]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x1e,0x00,0x00   # mov word ptr [rax + 2*rcx + 30], 0
.LBB7_132:
    .byte 0x41,0x0f,0xb6,0x85,0x39,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 825]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Enabled_1b6d69b7-.-4 # lea rax, [rip + W_Enabled_1b6d69b7]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_133
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_135:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_135
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_139
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_138
.LBB7_133:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_138:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_139:
    .byte 0x41,0x8b,0x85,0x3c,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 828]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Size_3267d13f-.-4 # lea rax, [rip + W_Size_3267d13f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_140
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_142:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_142
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_146
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_145
.LBB7_140:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_145:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_146:
    .byte 0xf2,0x41,0x0f,0x10,0x85,0x40,0x03,0x00,0x00 # movsd xmm0, qword ptr [r13 + 832]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0x4c,0x8d,0x0d ; .long W_2f_b1e4fe48-.-4 # lea r9, [rip + W_2f_b1e4fe48]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_Zoom_96615f7d-.-4 # lea rdx, [rip + W_Zoom_96615f7d]
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x41,0x8b,0x85,0x48,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 840]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Shape_47aeeba1-.-4 # lea rax, [rip + W_Shape_47aeeba1]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_147
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_149:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_149
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_153
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_152
.LBB7_147:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_152:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_153:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x0f                  # lea rax, [rcx + 15]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_154
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_156:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_156
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_160
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_159
.LBB7_154:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_159:
    .byte 0x0f,0x10,0x05 ; .long W_Advanced_cdea98d1+12-.-4 # movups xmm0, xmmword ptr [rip + W_Advanced_cdea98d1+12]
    .byte 0x0f,0x11,0x44,0x48,0x0c             # movups xmmword ptr [rax + 2*rcx + 12], xmm0
    .byte 0x0f,0x10,0x05 ; .long W_Advanced_cdea98d1-.-4 # movups xmm0, xmmword ptr [rip + W_Advanced_cdea98d1]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0x8d,0x51,0x0e                  # lea rdx, [rcx + 14]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x1c,0x00,0x00   # mov word ptr [rax + 2*rcx + 28], 0
.LBB7_160:
    .byte 0x41,0x0f,0xb6,0x85,0x4c,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 844]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_DualMonitor_8485888f-.-4 # lea rax, [rip + W_DualMonitor_8485888f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_161
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_163:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_163
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_167
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_166
.LBB7_161:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_166:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_167:
    .byte 0x41,0x0f,0xb6,0x85,0x4d,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 845]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_DualInstances_1c7d5e95-.-4 # lea rax, [rip + W_DualInstances_1c7d5e95]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_168
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_170:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_170
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_174
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_173
.LBB7_168:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_173:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_174:
    .byte 0x41,0x8b,0x85,0x50,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 848]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_JpegQuality_2dbf676d-.-4 # lea rax, [rip + W_JpegQuality_2dbf676d]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_175
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_177:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_177
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_181
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_180
.LBB7_175:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_180:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_181:
    .byte 0x41,0x0f,0xb6,0x85,0x54,0x03,0x00,0x00 # movzx eax, byte ptr [r13 + 852]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_PreserveExif_5d71a7a1-.-4 # lea rax, [rip + W_PreserveExif_5d71a7a1]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_182
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_184:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_184
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_188
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_187
.LBB7_182:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_187:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_188:
    .byte 0x41,0x8b,0x85,0x58,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 856]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_DefaultResample_c5f96536-.-4 # lea rax, [rip + W_DefaultResample_c5f96536]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_189
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_191:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_191
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_195
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_194
.LBB7_189:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_194:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_195:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x10                  # lea rax, [rcx + 16]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_196
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_198:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_198
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_202
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_201
.LBB7_196:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_201:
    .byte 0x0f,0x10,0x05 ; .long W_Favorites_4feaf3f0+14-.-4 # movups xmm0, xmmword ptr [rip + W_Favorites_4feaf3f0+14]
    .byte 0x0f,0x11,0x44,0x48,0x0e             # movups xmmword ptr [rax + 2*rcx + 14], xmm0
    .byte 0x0f,0x10,0x05 ; .long W_Favorites_4feaf3f0-.-4 # movups xmm0, xmmword ptr [rip + W_Favorites_4feaf3f0]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0x8d,0x51,0x0f                  # lea rdx, [rcx + 15]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x1e,0x00,0x00   # mov word ptr [rax + 2*rcx + 30], 0
.LBB7_202:
    .byte 0x41,0x8b,0x85,0x60,0x03,0x00,0x00   # mov eax, dword ptr [r13 + 864]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x8d,0x3d ; .long W_Count_167db8c2-.-4 # lea r15, [rip + W_Count_167db8c2]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_203
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_205:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_205
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_209
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_208
.LBB7_203:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_208:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_209:
    .byte 0x41,0x83,0xbd,0x60,0x03,0x00,0x00,0x00 # cmp dword ptr [r13 + 864], 0
    jle .LBB7_212
    .byte 0x49,0x8d,0xb5,0x64,0x03,0x00,0x00   # lea rsi, [r13 + 868]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0x8d,0x3d ; .long W_Fav_d_c61da408-.-4 # lea rdi, [rip + W_Fav_d_c61da408]
    .byte 0x48,0x8d,0x9c,0x24,0xe8,0x02,0x00,0x00 # lea rbx, [rsp + 744]
    .byte 0x4c,0x8d,0x74,0x24,0x40             # lea r14, [rsp + 64]
.LBB7_211:  # inner loop
    .byte 0x44,0x89,0x64,0x24,0x20             # mov dword ptr [rsp + 32], r12d
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x49,0x63,0x85,0x60,0x03,0x00,0x00   # movsxd rax, dword ptr [r13 + 864]
    .byte 0x48,0x81,0xc6,0x08,0x02,0x00,0x00   # add rsi, 520
    .byte 0x49,0x39,0xc4                       # cmp r12, rax
    jl .LBB7_211
.LBB7_212:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x0e                  # lea rax, [rcx + 14]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_213
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_215:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_215
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_219
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_218
.LBB7_213:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_218:
    .byte 0x0f,0x10,0x05 ; .long W_Editors_8c3ead8b+10-.-4 # movups xmm0, xmmword ptr [rip + W_Editors_8c3ead8b+10]
    .byte 0x0f,0x11,0x44,0x48,0x0a             # movups xmmword ptr [rax + 2*rcx + 10], xmm0
    .byte 0x0f,0x10,0x05 ; .long W_Editors_8c3ead8b-.-4 # movups xmm0, xmmword ptr [rip + W_Editors_8c3ead8b]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0x8d,0x51,0x0d                  # lea rdx, [rcx + 13]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x1a,0x00,0x00   # mov word ptr [rax + 2*rcx + 26], 0
.LBB7_219:
    .byte 0x41,0x8b,0x85,0xe4,0x23,0x00,0x00   # mov eax, dword ptr [r13 + 9188]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_220
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_222:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_222
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_226
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_225
.LBB7_220:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_225:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_226:
    .byte 0x41,0x83,0xbd,0xe4,0x23,0x00,0x00,0x00 # cmp dword ptr [r13 + 9188], 0
    jle .LBB7_229
    .byte 0x49,0x8d,0xbd,0x70,0x26,0x00,0x00   # lea rdi, [r13 + 9840]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea r14, [rsp + 744]
    .byte 0x4c,0x8d,0xa4,0x24,0xa0,0x00,0x00,0x00 # lea r12, [rsp + 160]
    .byte 0x4c,0x8d,0x3d ; .long W_Args_d_cf86fe55-.-4 # lea r15, [rip + W_Args_d_cf86fe55]
    .byte 0x48,0x8d,0x6c,0x24,0x60             # lea rbp, [rsp + 96]
    .byte 0x48,0x8d,0x74,0x24,0x40             # lea rsi, [rsp + 64]
.LBB7_228:  # inner loop
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_Name_d_e9e1b4c6-.-4 # lea r9, [rip + W_Name_d_e9e1b4c6]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_Exe_d_b082f829-.-4 # lea r9, [rip + W_Exe_d_b082f829]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x89,0x5c,0x24,0x20                  # mov dword ptr [rsp + 32], ebx
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x87,0x78,0xfd,0xff,0xff   # lea r8, [rdi - 648]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x4c,0x8d,0x87,0xf8,0xfd,0xff,0xff   # lea r8, [rdi - 520]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wbuf_kv_str-.-4         # call wbuf_kv_str
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x49,0x63,0x85,0xe4,0x23,0x00,0x00   # movsxd rax, dword ptr [r13 + 9188]
    .byte 0x48,0x81,0xc7,0x88,0x03,0x00,0x00   # add rdi, 904
    .byte 0x48,0x39,0xc3                       # cmp rbx, rax
    jl .LBB7_228
.LBB7_229:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x8d,0x41,0x0d                  # lea rax, [rcx + 13]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_230
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_232:  # inner loop
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jb .LBB7_232
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_236
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], rsi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_235
.LBB7_230:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_235:
    .byte 0x0f,0x10,0x05 ; .long W_Window_f229692e-.-4 # movups xmm0, xmmword ptr [rip + W_Window_f229692e]
    .byte 0x0f,0x11,0x04,0x48                  # movups xmmword ptr [rax + 2*rcx], xmm0
    .byte 0x48,0xba,0x77,0x00,0x5d,0x00,0x0d,0x00,0x0a,0x00 # movabs rdx, 2814805607776375
    .byte 0x48,0x89,0x54,0x48,0x10             # mov qword ptr [rax + 2*rcx + 16], rdx
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x51,0x0c                  # lea rdx, [rcx + 12]
    .byte 0x48,0x89,0x54,0x24,0x48             # mov qword ptr [rsp + 72], rdx
    .byte 0x66,0xc7,0x44,0x48,0x18,0x00,0x00   # mov word ptr [rax + 2*rcx + 24], 0
.LBB7_236:
    .byte 0x41,0x0f,0xb6,0x85,0x28,0x40,0x00,0x00 # movzx eax, byte ptr [r13 + 16424]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_HasPlacement_155c496c-.-4 # lea rax, [rip + W_HasPlacement_155c496c]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_237
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_239:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_239
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_243
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_242
.LBB7_237:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_242:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_243:
    .byte 0x41,0x80,0xbd,0x28,0x40,0x00,0x00,0x00 # cmp byte ptr [r13 + 16424], 0
    je .LBB7_279
    .byte 0x41,0x8b,0x85,0x2c,0x40,0x00,0x00   # mov eax, dword ptr [r13 + 16428]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_X_46c87cb8-.-4 # lea rax, [rip + W_X_46c87cb8]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_245
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_247:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_247
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_251
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_250
.LBB7_245:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_250:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_251:
    .byte 0x41,0x8b,0x85,0x30,0x40,0x00,0x00   # mov eax, dword ptr [r13 + 16432]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Y_ebe3e408-.-4 # lea rax, [rip + W_Y_ebe3e408]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_252
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_254:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_254
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_258
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_257
.LBB7_252:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_257:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_258:
    .byte 0x41,0x8b,0x85,0x34,0x40,0x00,0x00   # mov eax, dword ptr [r13 + 16436]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Width_b977bfdb-.-4 # lea rax, [rip + W_Width_b977bfdb]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_259
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_261:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_261
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_265
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_264
.LBB7_259:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_264:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_265:
    .byte 0x41,0x8b,0x85,0x38,0x40,0x00,0x00   # mov eax, dword ptr [r13 + 16440]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Height_a81ddf38-.-4 # lea rax, [rip + W_Height_a81ddf38]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_266
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_268:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_268
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_272
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_271
.LBB7_266:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_271:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_272:
    .byte 0x41,0x0f,0xb6,0x85,0x3c,0x40,0x00,0x00 # movzx eax, byte ptr [r13 + 16444]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x05 ; .long W_Maximized_3df333dc-.-4 # lea rax, [rip + W_Maximized_3df333dc]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_d_18fb239a-.-4 # lea r9, [rip + W_s_d_18fb239a]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x02,0x00,0x00 # lea rsi, [rsp + 744]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8b,0x54,0x24,0x50             # mov rdx, qword ptr [rsp + 80]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB7_273
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB7_275:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB7_275
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_279
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    jmp .LBB7_278
.LBB7_273:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB7_278:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xf6                       # add rsi, rsi
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x02,0x00,0x00 # lea rdx, [rsp + 744]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
    .byte 0x48,0x01,0xf8                       # add rax, rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB7_279:
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x00,0x00,0x00 # lea rsi, [rsp + 224]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_WritePrivateProfileStringW-.-4 # call qword ptr [rip + __imp_WritePrivateProfileStringW]
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x00,0x00,0x40             # mov edx, 1073741824
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateFileW-.-4 # call qword ptr [rip + __imp_CreateFileW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB7_283
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x66,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0xff,0xfe # mov word ptr [rsp + 160], -257
    .byte 0xc7,0x84,0x24,0xe8,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 744], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x00,0x00,0x00 # lea rdx, [rsp + 160]
    .byte 0x4c,0x8d,0x8c,0x24,0xe8,0x02,0x00,0x00 # lea r9, [rsp + 744]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
    .byte 0x48,0x8b,0x54,0x24,0x40             # mov rdx, qword ptr [rsp + 64]
    .byte 0x4c,0x8b,0x44,0x24,0x48             # mov r8, qword ptr [rsp + 72]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB7_282
    .byte 0x45,0x01,0xc0                       # add r8d, r8d
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x8c,0x24,0xe8,0x02,0x00,0x00 # lea r9, [rsp + 744]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    # kill: def $r8d killed $r8d killed $r8
    .byte 0xff,0x15 ; .long __imp_WriteFile-.-4 # call qword ptr [rip + __imp_WriteFile]
.LBB7_282:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB7_283:
    .byte 0x4c,0x8d,0x8c,0x24,0xe0,0x00,0x00,0x00 # lea r9, [rsp + 224]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_WritePrivateProfileStringW-.-4 # call qword ptr [rip + __imp_WritePrivateProfileStringW]
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1264]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB7_285
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xf8,0x04,0x00,0x00   # add rsp, 1272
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
.LBB7_285:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1264]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# wbuf_kv_str(b, k, v)
    .def wbuf_kv_str; .scl 3; .type 32; .endef
    .p2align 2
wbuf_kv_str:
    .seh_proc wbuf_kv_str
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
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB8_8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8b,0x56,0x10                  # mov rdx, qword ptr [rsi + 16]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB8_2
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB8_4:  # inner loop
    .byte 0x49,0x89,0xd7                       # mov r15, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jb .LBB8_4
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_8
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
    .byte 0x4c,0x89,0x7e,0x10                  # mov qword ptr [rsi + 16], r15
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    jmp .LBB8_7
.LBB8_2:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
.LBB8_7:
    .byte 0x4d,0x89,0xf7                       # mov r15, r14
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x4d,0x01,0xf6                       # add r14, r14
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x46,0x08                  # mov rax, qword ptr [rsi + 8]
    .byte 0x4c,0x01,0xf8                       # add rax, r15
    .byte 0x48,0x89,0x46,0x08                  # mov qword ptr [rsi + 8], rax
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB8_8:
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8b,0x56,0x10                  # mov rdx, qword ptr [rsi + 16]
    .byte 0x48,0x8d,0x41,0x02                  # lea rax, [rcx + 2]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB8_9
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB8_11:  # inner loop
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc3                       # cmp rbx, rax
    jb .LBB8_11
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_15
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
    .byte 0x48,0x89,0x5e,0x10                  # mov qword ptr [rsi + 16], rbx
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    jmp .LBB8_14
.LBB8_9:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
.LBB8_14:
    .byte 0x66,0xc7,0x04,0x48,0x3d,0x00        # mov word ptr [rax + 2*rcx], 61
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8d,0x51,0x01                  # lea rdx, [rcx + 1]
    .byte 0x48,0x89,0x56,0x08                  # mov qword ptr [rsi + 8], rdx
    .byte 0x66,0xc7,0x44,0x48,0x02,0x00,0x00   # mov word ptr [rax + 2*rcx + 2], 0
.LBB8_15:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x48,0x8d,0x1d ; .long A_data_66d982d3-.-4 # lea rbx, [rip + A_data_66d982d3]
    .byte 0x48,0x0f,0x45,0xdf                  # cmovne rbx, rdi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8b,0x56,0x10                  # mov rdx, qword ptr [rsi + 16]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB8_16
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB8_18:  # inner loop
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    jb .LBB8_18
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_22
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
    .byte 0x4c,0x89,0x76,0x10                  # mov qword ptr [rsi + 16], r14
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    jmp .LBB8_21
.LBB8_16:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
.LBB8_21:
    .byte 0x49,0x89,0xfe                       # mov r14, rdi
    .byte 0x48,0x8d,0x0c,0x48                  # lea rcx, [rax + 2*rcx]
    .byte 0x48,0x01,0xff                       # add rdi, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8b,0x46,0x08                  # mov rax, qword ptr [rsi + 8]
    .byte 0x4c,0x01,0xf0                       # add rax, r14
    .byte 0x48,0x89,0x46,0x08                  # mov qword ptr [rsi + 8], rax
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x66,0xc7,0x04,0x41,0x00,0x00        # mov word ptr [rcx + 2*rax], 0
.LBB8_22:
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8b,0x56,0x10                  # mov rdx, qword ptr [rsi + 16]
    .byte 0x48,0x8d,0x41,0x03                  # lea rax, [rcx + 3]
    .byte 0x48,0x39,0xd0                       # cmp rax, rdx
    jbe .LBB8_23
    .byte 0x48,0x8d,0x0c,0x12                  # lea rcx, [rdx + rdx]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0xba,0x00,0x10,0x00,0x00             # mov edx, 4096
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
.LBB8_25:  # inner loop
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x01,0xd2                       # add rdx, rdx
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jb .LBB8_25
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_29
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
    .byte 0x48,0x89,0x7e,0x10                  # mov qword ptr [rsi + 16], rdi
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    jmp .LBB8_28
.LBB8_23:
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
.LBB8_28:
    .byte 0xc7,0x04,0x48,0x0d,0x00,0x0a,0x00   # mov dword ptr [rax + 2*rcx], 655373
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x48,0x8b,0x4e,0x08                  # mov rcx, qword ptr [rsi + 8]
    .byte 0x48,0x8d,0x51,0x02                  # lea rdx, [rcx + 2]
    .byte 0x48,0x89,0x56,0x08                  # mov qword ptr [rsi + 8], rdx
    .byte 0x66,0xc7,0x44,0x48,0x04,0x00,0x00   # mov word ptr [rax + 2*rcx + 4], 0
.LBB8_29:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xsettings_set_portable(s, enabled, override_app_dir)
    .def xsettings_set_portable; .scl 2; .type 32; .endef
    .globl xsettings_set_portable
    .p2align 2
xsettings_set_portable:
    .seh_proc xsettings_set_portable
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x50,0x06,0x00,0x00   # sub rsp, 1616
    .seh_stackalloc 1616
    .seh_endprologue
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x48,0x06,0x00,0x00 # mov qword ptr [rsp + 1608], rax
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB9_3
    .byte 0x66,0x41,0x83,0x38,0x00             # cmp word ptr [r8], 0
    je .LBB9_3
    .byte 0x48,0x8d,0x8c,0x24,0x40,0x04,0x00,0x00 # lea rcx, [rsp + 1088]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB9_4
.LBB9_3:
    .byte 0x48,0x8d,0xbc,0x24,0x40,0x04,0x00,0x00 # lea rdi, [rsp + 1088]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
.LBB9_4:
    .byte 0x48,0x8d,0x84,0x24,0x40,0x04,0x00,0x00 # lea rax, [rsp + 1088]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_portable_txt_8042fa99-.-4 # lea r9, [rip + W_s_portable_txt_8042fa99]
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB9_7
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_8
    .byte 0x48,0x8d,0x0d ; .long A_xImageMachine_Portable_Mode_Enab_eee04cbf-.-4 # lea rcx, [rip + A_xImageMachine_Portable_Mode_Enab_eee04cbf]
    .byte 0xba,0x25,0x00,0x00,0x00             # mov edx, 37
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    jmp .LBB9_8
.LBB9_7:
    .byte 0x48,0x8d,0x8c,0x24,0x38,0x02,0x00,0x00 # lea rcx, [rsp + 568]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB9_8:
    .byte 0x88,0x9e,0x5c,0x03,0x00,0x00        # mov byte ptr [rsi + 860], bl
    .byte 0x48,0x8d,0x7c,0x24,0x30             # lea rdi, [rsp + 48]
    .byte 0x4c,0x8d,0x84,0x24,0x40,0x04,0x00,0x00 # lea r8, [rsp + 1088]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xsettings_get_data_dir-.-4 # call xsettings_get_data_dir
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x48,0x8b,0x84,0x24,0x48,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1608]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB9_10
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x50,0x06,0x00,0x00   # add rsp, 1616
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB9_10:
    .byte 0x48,0x8b,0x8c,0x24,0x48,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1608]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xdb_begin
    .def xdb_begin; .scl 2; .type 32; .endef
    .globl xdb_begin
    .p2align 2
xdb_begin:
    .seh_proc xdb_begin
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB10_1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_BEGIN_IMMEDIATE_eef09bf4-.-4 # lea rdx, [rip + A_BEGIN_IMMEDIATE_eef09bf4]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB10_4
    .byte 0xc6,0x05 ; .long db_failed-.-5 ; .byte 0x00 # mov byte ptr [rip + db_failed], 0
    .byte 0x40,0xb6,0x01                       # mov sil, 1
    jmp .LBB10_4
.LBB10_1:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB10_4:
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xdb_cancel
    .def xdb_cancel; .scl 2; .type 32; .endef
    .globl xdb_cancel
    .p2align 2
xdb_cancel:
    .seh_proc xdb_cancel
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_2
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_ROLLBACK_09b41204-.-4 # lea rdx, [rip + A_ROLLBACK_09b41204]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x90                                 # nop
.LBB11_2:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xdb_end
    .def xdb_end; .scl 2; .type 32; .endef
    .globl xdb_end
    .p2align 2
xdb_end:
    .seh_proc xdb_end
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x80,0x3d ; .long db_failed-.-5 ; .byte 0x00 # cmp byte ptr [rip + db_failed], 0
    jne .LBB12_3
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB12_6
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_COMMIT_d6e112bd-.-4 # lea rdx, [rip + A_COMMIT_d6e112bd]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB12_7
.LBB12_3:
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB12_6
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_ROLLBACK_09b41204-.-4 # lea rdx, [rip + A_ROLLBACK_09b41204]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    jmp .LBB12_8
.LBB12_6:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB12_8
.LBB12_7:
    .byte 0x40,0xb6,0x01                       # mov sil, 1
.LBB12_8:
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xdb_update(path, tagged, rating, order, fields)
    .def xdb_update; .scl 2; .type 32; .endef
    .globl xdb_update
    .p2align 2
xdb_update:
    .seh_proc xdb_update
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x49,0x89,0xca                       # mov r10, rcx
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB13_10
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    .byte 0x41,0x0f,0x4f,0xc0                  # cmovg eax, r8d
    .byte 0x83,0xf8,0x05                       # cmp eax, 5
    .byte 0xbf,0x05,0x00,0x00,0x00             # mov edi, 5
    .byte 0x0f,0x4c,0xf8                       # cmovl edi, eax
    .byte 0x4d,0x85,0xd2                       # test r10, r10
    je .LBB13_7
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x44,0x89,0xce                       # mov esi, r9d
    .byte 0x48,0xc7,0x44,0x24,0x20,0xff,0xff,0xff,0xff # mov qword ptr [rsp + 32], -1
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x4d,0x89,0xd0                       # mov r8, r10
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xe8 ; .long sqlite3_bind_text16-.-4 # call sqlite3_bind_text16
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB13_7
    .byte 0x44,0x0f,0xb6,0xc3                  # movzx r8d, bl
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long sqlite3_bind_int-.-4    # call sqlite3_bind_int
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB13_7
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0xe8 ; .long sqlite3_bind_int-.-4    # call sqlite3_bind_int
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB13_7
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xe8 ; .long sqlite3_bind_int-.-4    # call sqlite3_bind_int
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB13_7
    .byte 0x44,0x8b,0x44,0x24,0x70             # mov r8d, dword ptr [rsp + 112]
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0xe8 ; .long sqlite3_bind_int-.-4    # call sqlite3_bind_int
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB13_8
.LBB13_7:
    .byte 0xe8 ; .long sqlite3_reset-.-4       # call sqlite3_reset
.LBB13_9:
    .byte 0xc6,0x05 ; .long db_failed-.-5 ; .byte 0x01 # mov byte ptr [rip + db_failed], 1
    .byte 0x31,0xc0                            # xor eax, eax
.LBB13_10:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB13_8:
    .byte 0xe8 ; .long sqlite3_step-.-4        # call sqlite3_step
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0xe8 ; .long sqlite3_reset-.-4       # call sqlite3_reset
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x83,0xfe,0x65                       # cmp esi, 101
    jne .LBB13_9
    jmp .LBB13_10
    .seh_endproc

# xdb_set_meta(path, tagged, rating, order)
    .def xdb_set_meta; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xdb_set_meta
    .globl xdb_set_meta
    .p2align 2
xdb_set_meta:
    .seh_proc xdb_set_meta
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xc7,0x44,0x24,0x20,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 7
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc
    .text

# xdb_init(data_dir)
    .def xdb_init; .scl 2; .type 32; .endef
    .globl xdb_init
    .p2align 2
xdb_init:
    .seh_proc xdb_init
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x81,0xec,0x38,0x02,0x00,0x00   # sub rsp, 568
    .seh_stackalloc 568
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x30,0x02,0x00,0x00 # mov qword ptr [rsp + 560], rax
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0xc7,0x05 ; .long put_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + put_meta], 0
    .byte 0x48,0xc7,0x05 ; .long get_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + get_meta], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0xe8 ; .long sqlite3_close-.-4       # call sqlite3_close
    .byte 0x48,0xc7,0x05 ; .long db-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + db], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x48,0x8d,0x3d ; .long g_thumb_dir-.-4 # lea rdi, [rip + g_thumb_dir]
    .byte 0x4c,0x8d,0x0d ; .long W_s_thumbcache_e7c1dc19-.-4 # lea r9, [rip + W_s_thumbcache_e7c1dc19]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xthumb_cache_init-.-4   # call xthumb_cache_init
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImage_meta_sqlite_45ac50f1-.-4 # lea r9, [rip + W_s_xImage_meta_sqlite_45ac50f1]
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB15_15
    .byte 0x48,0x8d,0x15 ; .long db-.-4        # lea rdx, [rip + db]
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xe8 ; .long sqlite3_open16-.-4      # call sqlite3_open16
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0xba,0x88,0x13,0x00,0x00             # mov edx, 5000
    .byte 0xe8 ; .long sqlite3_busy_timeout-.-4 # call sqlite3_busy_timeout
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x8d,0x05 ; .long path_compare-.-4 # lea rax, [rip + path_compare]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_winpath_63a56147-.-4 # lea rdx, [rip + W_winpath_63a56147]
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_create_collation16-.-4 # call sqlite3_create_collation16
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB15_3
.LBB15_15:
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0xc7,0x05 ; .long put_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + put_meta], 0
    .byte 0x48,0xc7,0x05 ; .long get_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + get_meta], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0xe8 ; .long sqlite3_close-.-4       # call sqlite3_close
    .byte 0x48,0xc7,0x05 ; .long db-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + db], 0
.LBB15_16:
    .byte 0x48,0x8b,0x84,0x24,0x30,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB15_18
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x02,0x00,0x00   # add rsp, 568
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB15_3:
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_15
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_PRAGMA_page_size_4096_PRAGMA_max_be0df143-.-4 # lea rdx, [rip + A_PRAGMA_page_size_4096_PRAGMA_max_be0df143]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_15
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_BEGIN_IMMEDIATE_eef09bf4-.-4 # lea rdx, [rip + A_BEGIN_IMMEDIATE_eef09bf4]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0xc6,0x05 ; .long db_failed-.-5 ; .byte 0x00 # mov byte ptr [rip + db_failed], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_15
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_CREATE_TABLE_IF_NOT_EXISTS_meta__584ee662-.-4 # lea rdx, [rip + A_CREATE_TABLE_IF_NOT_EXISTS_meta__584ee662]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_SELECT_tag_rating_position_FROM__c3e57fdb-.-4 # lea rdx, [rip + A_SELECT_tag_rating_position_FROM__c3e57fdb]
    .byte 0x4c,0x8d,0x0d ; .long get_meta-.-4  # lea r9, [rip + get_meta]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xe8 ; .long sqlite3_prepare_v2-.-4  # call sqlite3_prepare_v2
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_INSERT_INTO_meta_VALUES_1_2_3_4__d2d6c0d1-.-4 # lea rdx, [rip + A_INSERT_INTO_meta_VALUES_1_2_3_4__d2d6c0d1]
    .byte 0x4c,0x8d,0x0d ; .long put_meta-.-4  # lea r9, [rip + put_meta]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xe8 ; .long sqlite3_prepare_v2-.-4  # call sqlite3_prepare_v2
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long import_legacy-.-4       # call import_legacy
    .byte 0x84,0xc0                            # test al, al
    je .LBB15_15
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_15
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_PRAGMA_user_version_1_f8755b0e-.-4 # lea rdx, [rip + A_PRAGMA_user_version_1_f8755b0e]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long sqlite3_exec-.-4        # call sqlite3_exec
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB15_15
    .byte 0xe8 ; .long xdb_end-.-4             # call xdb_end
    .byte 0x84,0xc0                            # test al, al
    je .LBB15_15
    jmp .LBB15_16
.LBB15_18:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xdb_shutdown
    .def xdb_shutdown; .scl 2; .type 32; .endef
    .globl xdb_shutdown
    .p2align 2
xdb_shutdown:
    .seh_proc xdb_shutdown
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0x8b,0x0d ; .long put_meta-.-4  # mov rcx, qword ptr [rip + put_meta]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0xc7,0x05 ; .long put_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + put_meta], 0
    .byte 0x48,0xc7,0x05 ; .long get_meta-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + get_meta], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0xe8 ; .long sqlite3_close-.-4       # call sqlite3_close
    .byte 0x48,0xc7,0x05 ; .long db-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + db], 0
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# path_compare(unused, n, a, m, b)
    .def path_compare; .scl 3; .type 32; .endef
    .p2align 2
path_compare:
    .seh_proc path_compare
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x4c,0x89,0xc1                       # mov rcx, r8
    .byte 0x4c,0x8b,0x44,0x24,0x50             # mov r8, qword ptr [rsp + 80]
    .byte 0x44,0x89,0xc8                       # mov eax, r9d
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0x41,0x01,0xc1                       # add r9d, eax
    .byte 0x41,0xd1,0xf9                       # sar r9d
    .byte 0x89,0xd0                            # mov eax, edx
    .byte 0xc1,0xe8,0x1f                       # shr eax, 31
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0xd1,0xfa                            # sar edx
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0xff,0x15 ; .long __imp_CompareStringOrdinal-.-4 # call qword ptr [rip + __imp_CompareStringOrdinal]
    .byte 0x83,0xc0,0xfe                       # add eax, -2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# import_legacy(dir)
    .def import_legacy; .scl 3; .type 32; .endef
    .p2align 2
import_legacy:
    .seh_proc import_legacy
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
    .byte 0x48,0x81,0xec,0x70,0x04,0x00,0x00   # sub rsp, 1136
    .seh_stackalloc 1136
    .byte 0x66,0x0f,0x7f,0xb4,0x24,0x60,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1120], xmm6
    .seh_savexmm xmm6, 1120
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x58,0x04,0x00,0x00 # mov qword ptr [rsp + 1112], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long A_PRAGMA_user_version_01a78314-.-4 # lea rdx, [rip + A_PRAGMA_user_version_01a78314]
    .byte 0x4c,0x8d,0x4c,0x24,0x28             # lea r9, [rsp + 40]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xe8 ; .long sqlite3_prepare_v2-.-4  # call sqlite3_prepare_v2
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB18_2
.LBB18_1:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB18_26
.LBB18_2:
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0xe8 ; .long sqlite3_step-.-4        # call sqlite3_step
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x83,0xf8,0x64                       # cmp eax, 100
    jne .LBB18_23
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long sqlite3_column_int-.-4  # call sqlite3_column_int
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB18_24
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImage_meta_db_ed9aec16-.-4 # lea r9, [rip + W_s_xImage_meta_db_ed9aec16]
    .byte 0x48,0x8d,0x8c,0x24,0x50,0x02,0x00,0x00 # lea rcx, [rsp + 592]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB18_1
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x8d,0x8c,0x24,0x50,0x02,0x00,0x00 # lea rcx, [rsp + 592]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB18_31
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x8c,0x24,0x44,0x02,0x00,0x00 # lea rcx, [rsp + 580]
    .byte 0xba,0x0c,0x00,0x00,0x00             # mov edx, 12
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x48,0x83,0xf8,0x01                  # cmp rax, 1
    jne .LBB18_29
    .byte 0x81,0xbc,0x24,0x44,0x02,0x00,0x00,0x42,0x44,0x4d,0x58 # cmp dword ptr [rsp + 580], 1481458754
    jne .LBB18_29
    .byte 0x83,0xbc,0x24,0x48,0x02,0x00,0x00,0x01 # cmp dword ptr [rsp + 584], 1
    jne .LBB18_29
    .byte 0x8b,0x9c,0x24,0x4c,0x02,0x00,0x00   # mov ebx, dword ptr [rsp + 588]
    .byte 0x81,0xfb,0x21,0xa1,0x07,0x00        # cmp ebx, 500001
    .byte 0x0f,0x92,0xc0                       # setb al
    .byte 0x8d,0x4b,0xff                       # lea ecx, [rbx - 1]
    .byte 0x81,0xf9,0x1f,0xa1,0x07,0x00        # cmp ecx, 499999
    ja .LBB18_30
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x4c,0x8d,0xbc,0x24,0x30,0x02,0x00,0x00 # lea r15, [rsp + 560]
    .byte 0x48,0x8d,0x7c,0x24,0x30             # lea rdi, [rsp + 48]
    .byte 0x66,0x0f,0xef,0xf6                  # pxor xmm6, xmm6
.LBB18_11:  # loop
    .byte 0xba,0x14,0x02,0x00,0x00             # mov edx, 532
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x48,0x83,0xf8,0x01                  # cmp rax, 1
    jne .LBB18_29
    .byte 0x31,0xc0                            # xor eax, eax
.LBB18_13:                              .byte 0xf3,0x0f,0x6f,0x44,0x44,0x30        # movdqu xmm0, xmmword ptr [rsp + 2*rax + 48]
    .byte 0x66,0x0f,0x75,0xc6                  # pcmpeqw xmm0, xmm6
    .byte 0x66,0x0f,0xd7,0xc8                  # pmovmskb ecx, xmm0
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB18_19
    .byte 0xf3,0x0f,0x6f,0x44,0x44,0x40        # movdqu xmm0, xmmword ptr [rsp + 2*rax + 64]
    .byte 0x66,0x0f,0x75,0xc6                  # pcmpeqw xmm0, xmm6
    .byte 0x66,0x0f,0xd7,0xc8                  # pmovmskb ecx, xmm0
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB18_18
    .byte 0x48,0x8d,0x48,0x10                  # lea rcx, [rax + 16]
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
    .byte 0x48,0x3d,0xf4,0x00,0x00,0x00        # cmp rax, 244
    .byte 0x48,0x89,0xc8                       # mov rax, rcx
    jbe .LBB18_13
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0x30,0x02,0x00,0x00 # movq xmm0, qword ptr [rsp + 560]
    .byte 0x66,0x0f,0x75,0xc6                  # pcmpeqw xmm0, xmm6
    .byte 0x66,0x0f,0xd7,0xc0                  # pmovmskb eax, xmm0
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB18_29
    .byte 0xf3,0x0f,0xbc,0xc8                  # rep  bsf ecx, eax
    .byte 0x83,0xe1,0x1e                       # and ecx, 30
    .byte 0x4c,0x01,0xf9                       # add rcx, r15
    jmp .LBB18_20
.LBB18_18:
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
.LBB18_19:
    .byte 0xf3,0x0f,0xbc,0xc9                  # rep  bsf ecx, ecx
    .byte 0x48,0x8d,0x04,0x44                  # lea rax, [rsp + 2*rax]
    .byte 0x48,0x83,0xc0,0x30                  # add rax, 48
    .byte 0x83,0xe1,0x1e                       # and ecx, 30
    .byte 0x48,0x01,0xc1                       # add rcx, rax
.LBB18_20:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_29
    .byte 0x44,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov r9d, dword ptr [rsp + 576]
    .byte 0x44,0x8b,0x84,0x24,0x3c,0x02,0x00,0x00 # mov r8d, dword ptr [rsp + 572]
    .byte 0x0f,0xb6,0x94,0x24,0x38,0x02,0x00,0x00 # movzx edx, byte ptr [rsp + 568]
    .byte 0xc7,0x44,0x24,0x20,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 7
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    # kill: def $al killed $al def $eax
    .byte 0x84,0xc0                            # test al, al
    je .LBB18_30
    .byte 0x41,0xff,0xc6                       # inc r14d
    .byte 0x41,0x39,0xde                       # cmp r14d, ebx
    jb .LBB18_11
    jmp .LBB18_30
.LBB18_23:
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0xbf,0xff,0xff,0xff,0xff             # mov edi, -1
.LBB18_24:
    .byte 0x83,0xff,0x01                       # cmp edi, 1
.LBB18_25:
    .byte 0x0f,0x94,0xc0                       # sete al
.LBB18_26:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB18_32
    # kill: def $al killed $al killed $eax
    .byte 0x0f,0x28,0xb4,0x24,0x60,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1120]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x70,0x04,0x00,0x00   # add rsp, 1136
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB18_29:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB18_30:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x89,0xf0                            # mov eax, esi
    jmp .LBB18_26
.LBB18_31:
    .byte 0xe8 ; .long _errno-.-4              # call _errno
    .byte 0x83,0x38,0x02                       # cmp dword ptr [rax], 2
    jmp .LBB18_25
.LBB18_32:
    .byte 0x48,0x8b,0x8c,0x24,0x58,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1112]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xdb_get_meta(file_path, tagged, rating, order)
    .def xdb_get_meta; .scl 2; .type 32; .endef
    .globl xdb_get_meta
    .p2align 2
xdb_get_meta:
    .seh_proc xdb_get_meta
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_5
    .byte 0x49,0x89,0xc8                       # mov r8, rcx
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_5
    .byte 0x48,0xc7,0x44,0x24,0x20,0xff,0xff,0xff,0xff # mov qword ptr [rsp + 32], -1
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xe8 ; .long sqlite3_bind_text16-.-4 # call sqlite3_bind_text16
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB19_4
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB19_5:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB19_10
.LBB19_6:
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB19_7
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long sqlite3_column_int-.-4  # call sqlite3_column_int
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    jmp .LBB19_9
.LBB19_7:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB19_9:
    .byte 0x88,0x03                            # mov byte ptr [rbx], al
.LBB19_10:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB19_14
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB19_13
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long sqlite3_column_int-.-4  # call sqlite3_column_int
.LBB19_13:
    .byte 0x89,0x07                            # mov dword ptr [rdi], eax
.LBB19_14:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB19_18
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB19_17
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long sqlite3_column_int-.-4  # call sqlite3_column_int
.LBB19_17:
    .byte 0x89,0x06                            # mov dword ptr [rsi], eax
.LBB19_18:
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_19
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long sqlite3_reset-.-4       # jmp sqlite3_reset
.LBB19_19:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB19_4:
    .byte 0x48,0x8b,0x0d ; .long get_meta-.-4  # mov rcx, qword ptr [rip + get_meta]
    .byte 0xe8 ; .long sqlite3_step-.-4        # call sqlite3_step
    .byte 0x83,0xf8,0x64                       # cmp eax, 100
    .byte 0x40,0x0f,0x94,0xc5                  # sete bpl
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    jne .LBB19_6
    jmp .LBB19_10
    .seh_endproc

# xdb_rename_entry(old_path, new_path)
    .def xdb_rename_entry; .scl 2; .type 32; .endef
    .globl xdb_rename_entry
    .p2align 2
xdb_rename_entry:
    .byte 0xe9 ; .long change_path-.-4         # jmp change_path

# change_path(path, new_path)
    .def change_path; .scl 3; .type 32; .endef
    .p2align 2
change_path:
    .seh_proc change_path
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x8b,0x0d ; .long db-.-4        # mov rcx, qword ptr [rip + db]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB21_7
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x48,0x8d,0x05 ; .long A_DELETE_FROM_meta_WHERE_path_1_3b6b9244-.-4 # lea rax, [rip + A_DELETE_FROM_meta_WHERE_path_1_3b6b9244]
    .byte 0x48,0x8d,0x15 ; .long A_UPDATE_OR_REPLACE_meta_SET_path__f30c9c68-.-4 # lea rdx, [rip + A_UPDATE_OR_REPLACE_meta_SET_path__f30c9c68]
    .byte 0x48,0x0f,0x44,0xd0                  # cmove rdx, rax
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x28             # lea r9, [rsp + 40]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xe8 ; .long sqlite3_prepare_v2-.-4  # call sqlite3_prepare_v2
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB21_7
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB21_7
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x48,0xc7,0x44,0x24,0x20,0xff,0xff,0xff,0xff # mov qword ptr [rsp + 32], -1
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xe8 ; .long sqlite3_bind_text16-.-4 # call sqlite3_bind_text16
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB21_4
.LBB21_7:
    .byte 0xc6,0x05 ; .long db_failed-.-5 ; .byte 0x01 # mov byte ptr [rip + db_failed], 1
.LBB21_8:
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0xe8 ; .long sqlite3_finalize-.-4    # call sqlite3_finalize
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB21_10
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB21_4:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB21_6
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x48,0xc7,0x44,0x24,0x20,0xff,0xff,0xff,0xff # mov qword ptr [rsp + 32], -1
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xe8 ; .long sqlite3_bind_text16-.-4 # call sqlite3_bind_text16
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB21_7
.LBB21_6:
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0xe8 ; .long sqlite3_step-.-4        # call sqlite3_step
    .byte 0x83,0xf8,0x65                       # cmp eax, 101
    jne .LBB21_7
    jmp .LBB21_8
.LBB21_10:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xdb_remove(path)
    .def xdb_remove; .scl 2; .type 32; .endef
    .globl xdb_remove
    .p2align 2
xdb_remove:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe9 ; .long change_path-.-4         # jmp change_path

# xdb_clear_thumb_cache
    .def xdb_clear_thumb_cache; .scl 2; .type 32; .endef
    .globl xdb_clear_thumb_cache
    .p2align 2
xdb_clear_thumb_cache:
    .byte 0xe9 ; .long xthumb_cache_clear-.-4  # jmp xthumb_cache_clear

# xsettings_installed_copy(repair)
    .def xsettings_installed_copy; .scl 2; .type 32; .endef
    .globl xsettings_installed_copy
    .p2align 2
xsettings_installed_copy:
    .seh_proc xsettings_installed_copy
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x00,0x0b,0x00,0x00   # sub rsp, 2816
    .seh_stackalloc 2816
    .seh_endprologue
    .byte 0x89,0xcb                            # mov ebx, ecx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf8,0x0a,0x00,0x00 # mov qword ptr [rsp + 2808], rax
    .byte 0xc7,0x44,0x24,0x44,0x08,0x02,0x00,0x00 # mov dword ptr [rsp + 68], 520
    .byte 0x48,0x8d,0x74,0x24,0x44             # lea rsi, [rsp + 68]
    .byte 0x48,0x89,0x74,0x24,0x30             # mov qword ptr [rsp + 48], rsi
    .byte 0x48,0x8d,0x84,0x24,0xf0,0x08,0x00,0x00 # lea rax, [rsp + 2288]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_dee2e0d5-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_dee2e0d5]
    .byte 0x4c,0x8d,0x05 ; .long W_InstallLocation_ebfc9689-.-4 # lea r8, [rip + W_InstallLocation_ebfc9689]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xff,0x15 ; .long __imp_RegGetValueW-.-4 # call qword ptr [rip + __imp_RegGetValueW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB24_16
    .byte 0x66,0x83,0xbc,0x24,0xf0,0x08,0x00,0x00,0x00 # cmp word ptr [rsp + 2288], 0
    je .LBB24_16
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x06,0x00,0x00 # lea rdx, [rsp + 1768]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_15
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x06,0x00,0x00 # lea rcx, [rsp + 1768]
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_15
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x06,0x00,0x00 # lea rcx, [rsp + 1768]
    .byte 0x48,0x8d,0xbc,0x24,0xf0,0x08,0x00,0x00 # lea rdi, [rsp + 2288]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x20,0xc3                            # and bl, al
    .byte 0x80,0xfb,0x01                       # cmp bl, 1
    jne .LBB24_16
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1744], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1728], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1712], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1696], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1680], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1664], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x70,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1648], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x60,0x06,0x00,0x00 # movaps xmmword ptr [rsp + 1632], xmm0
    .byte 0xc7,0x44,0x24,0x44,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 68], 128
    .byte 0x48,0x89,0x74,0x24,0x30             # mov qword ptr [rsp + 48], rsi
    .byte 0x48,0x8d,0x9c,0x24,0x60,0x06,0x00,0x00 # lea rbx, [rsp + 1632]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_dee2e0d5-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_dee2e0d5]
    .byte 0x4c,0x8d,0x05 ; .long W_DisplayVersion_5ea1ba53-.-4 # lea r8, [rip + W_DisplayVersion_5ea1ba53]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xff,0x15 ; .long __imp_RegGetValueW-.-4 # call qword ptr [rip + __imp_RegGetValueW]
    .byte 0x48,0x8d,0x35 ; .long W_1_5_0_d874afe2-.-4 # lea rsi, [rip + W_1_5_0_d874afe2]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_13
    .byte 0x48,0x8d,0x9c,0x24,0x58,0x04,0x00,0x00 # lea rbx, [rsp + 1112]
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB24_12
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_Uninstall_xImage_1e1b8cbb-.-4 # lea r9, [rip + W_s_xImageMachine_Uninstall_xImage_1e1b8cbb]
    .byte 0x48,0x8d,0x8c,0x24,0x50,0x02,0x00,0x00 # lea rcx, [rsp + 592]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB24_12
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_Uninstall_exe_c7d3bed7-.-4 # lea r9, [rip + W_s_xImageMachine_Uninstall_exe_c7d3bed7]
    .byte 0x48,0x8d,0x4c,0x24,0x48             # lea rcx, [rsp + 72]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB24_12
    .byte 0x48,0x8d,0x8c,0x24,0x50,0x02,0x00,0x00 # lea rcx, [rsp + 592]
    .byte 0xff,0x15 ; .long __imp_PathFileExistsW-.-4 # call qword ptr [rip + __imp_PathFileExistsW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_12
    .byte 0x48,0x8d,0x4c,0x24,0x48             # lea rcx, [rsp + 72]
    .byte 0xff,0x15 ; .long __imp_PathFileExistsW-.-4 # call qword ptr [rip + __imp_PathFileExistsW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_12
    .byte 0x48,0x8d,0x8c,0x24,0x50,0x02,0x00,0x00 # lea rcx, [rsp + 592]
    .byte 0x48,0x8d,0x54,0x24,0x48             # lea rdx, [rsp + 72]
    .byte 0x4c,0x8d,0x84,0x24,0xf0,0x08,0x00,0x00 # lea r8, [rsp + 2288]
    .byte 0xe8 ; .long create_shortcut_lnk-.-4 # call create_shortcut_lnk
.LBB24_12:
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xc7,0x44,0x24,0x28,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 12
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_dee2e0d5-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_dee2e0d5]
    .byte 0x4c,0x8d,0x05 ; .long W_DisplayVersion_5ea1ba53-.-4 # lea r8, [rip + W_DisplayVersion_5ea1ba53]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetKeyValueW-.-4 # call qword ptr [rip + __imp_RegSetKeyValueW]
.LBB24_13:
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB24_16
.LBB24_15:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB24_16:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x0a,0x00,0x00 # mov rcx, qword ptr [rsp + 2808]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB24_18
    # kill: def $al killed $al killed $rax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x00,0x0b,0x00,0x00   # add rsp, 2816
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB24_18:
    .byte 0x48,0x8b,0x8c,0x24,0xf8,0x0a,0x00,0x00 # mov rcx, qword ptr [rsp + 2808]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# create_shortcut_lnk(lnk_path, target_exe, work_dir, desc, args)
    .def create_shortcut_lnk; .scl 3; .type 32; .endef
    .p2align 2
create_shortcut_lnk:
    .seh_proc create_shortcut_lnk
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_ShellLink-.-4 # lea rcx, [rip + CLSID_ShellLink]
    .byte 0x4c,0x8d,0x0d ; .long IID_IShellLinkW-.-4 # lea r9, [rip + IID_IShellLinkW]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB25_6
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x90,0xa0,0x00,0x00,0x00        # call qword ptr [rax + 160]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB25_5
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x15 ; .long W_uninstall_c4b66489-.-4 # lea rdx, [rip + W_uninstall_c4b66489]
    .byte 0xff,0x50,0x58                       # call qword ptr [rax + 88]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB25_5
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x50,0x48                       # call qword ptr [rax + 72]
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x15 ; .long W_Uninstall_xImageMachine_14e374c5-.-4 # lea rdx, [rip + W_Uninstall_xImageMachine_14e374c5]
    .byte 0xff,0x50,0x38                       # call qword ptr [rax + 56]
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x8d,0x15 ; .long IID_IPersistFile-.-4 # lea rdx, [rip + IID_IPersistFile]
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0xff,0x10                            # call qword ptr [rax]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x99,0xc0                       # setns al
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB25_5
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x50,0x30                       # call qword ptr [rax + 48]
    .byte 0x48,0x8b,0x4c,0x24,0x28             # mov rcx, qword ptr [rsp + 40]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB25_5:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB25_6:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB25_8
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB25_8:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_register_file_assocs(override_exe_path, override_software_root)
    .def xsettings_register_file_assocs; .scl 2; .type 32; .endef
    .globl xsettings_register_file_assocs
    .p2align 2
xsettings_register_file_assocs:
    .seh_proc xsettings_register_file_assocs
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
    .byte 0xb8,0xf8,0x12,0x00,0x00             # mov eax, 4856
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 4856
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf0,0x12,0x00,0x00 # mov qword ptr [rsp + 4848], rax
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB26_5
    .byte 0x66,0x83,0x3f,0x00                  # cmp word ptr [rdi], 0
    je .LBB26_5
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    jne .LBB26_6
.LBB26_3:
    .byte 0x4c,0x8d,0x2d ; .long W_Software_e310e63a-.-4 # lea r13, [rip + W_Software_e310e63a]
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x66,0x83,0x7c,0x24,0x68,0x00        # cmp word ptr [rsp + 104], 0
    jne .LBB26_7
    jmp .LBB26_59
.LBB26_5:
    .byte 0x48,0x8d,0x54,0x24,0x68             # lea rdx, [rsp + 104]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB26_3
.LBB26_6:
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x4c,0x8d,0x2d ; .long W_Software_e310e63a-.-4 # lea r13, [rip + W_Software_e310e63a]
    .byte 0x4c,0x0f,0x45,0xee                  # cmovne r13, rsi
    .byte 0x66,0x83,0x7c,0x24,0x68,0x00        # cmp word ptr [rsp + 104], 0
    je .LBB26_59
.LBB26_7:
    .byte 0x66,0x41,0x83,0x7d,0x00,0x00        # cmp word ptr [r13], 0
    je .LBB26_59
    .byte 0x88,0x44,0x24,0x4f                  # mov byte ptr [rsp + 79], al
    .byte 0x48,0x8d,0xbc,0x24,0xe8,0x10,0x00,0x00 # lea rdi, [rsp + 4328]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetFullPathNameW-.-4 # call qword ptr [rip + __imp_GetFullPathNameW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfc,0xfe,0xff,0xff             # cmp eax, -260
    ja .LBB26_10
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x10,0x00,0x00 # lea rcx, [rsp + 4328]
    .byte 0x4c,0x8d,0x44,0x24,0x68             # lea r8, [rsp + 104]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB26_10:
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x0e,0x00,0x00 # lea rsi, [rsp + 3808]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_0_7eaa8b2a-.-4 # lea r9, [rip + W_s_0_7eaa8b2a]
    .byte 0x48,0x8d,0xac,0x24,0xb8,0x0c,0x00,0x00 # lea rbp, [rsp + 3256]
    .byte 0xba,0x14,0x01,0x00,0x00             # mov edx, 276
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_1_544877c5-.-4 # lea r9, [rip + W_s_1_544877c5]
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x0a,0x00,0x00 # lea rcx, [rsp + 2672]
    .byte 0xba,0x24,0x01,0x00,0x00             # mov edx, 292
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x3d ; .long W_xImageMachine_Image_53d18813-.-4 # lea rdi, [rip + W_xImageMachine_Image_53d18813]
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_s_493b5d66-.-4 # lea r9, [rip + W_s_Classes_s_493b5d66]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x02,0x00,0x00 # lea r14, [rsp + 624]
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_12
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_Image_ae46f433-.-4 # lea rax, [rip + W_xImageMachine_Image_ae46f433]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 40
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB26_12:
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8d,0x94,0x24,0x70,0x06,0x00,0x00 # lea rdx, [rsp + 1648]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_14
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_Image_ae46f433-.-4 # lea rax, [rip + W_xImageMachine_Image_ae46f433]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 40
    .byte 0x48,0x8d,0x15 ; .long W_FriendlyTypeName_5f1ba739-.-4 # lea rdx, [rip + W_FriendlyTypeName_5f1ba739]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xf3                       # and bl, sil
    .byte 0x89,0xde                            # mov esi, ebx
.LBB26_14:
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_s_DefaultIcon_21eb0cec-.-4 # lea r9, [rip + W_s_Classes_s_DefaultIcon_21eb0cec]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_16
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xde                       # and sil, bl
    .byte 0x89,0xf3                            # mov ebx, esi
.LBB26_16:
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_s_shell_open_831a23f0-.-4 # lea r9, [rip + W_s_Classes_s_shell_open_831a23f0]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_18
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rax, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 28
    .byte 0x48,0x8d,0x15 ; .long W_FriendlyAppName_ccc4b2c0-.-4 # lea rdx, [rip + W_FriendlyAppName_ccc4b2c0]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xf3                       # and bl, sil
    .byte 0x41,0x89,0xdc                       # mov r12d, ebx
.LBB26_18:
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8d,0x94,0x24,0x70,0x06,0x00,0x00 # lea rdx, [rsp + 1648]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_20
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x15 ; .long W_Icon_c68d0c51-.-4 # lea rdx, [rip + W_Icon_c68d0c51]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x41,0x20,0xdc                       # and r12b, bl
    .byte 0x44,0x89,0xe6                       # mov esi, r12d
.LBB26_20:
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_s_shell_open_command_3aadb700-.-4 # lea r9, [rip + W_s_Classes_s_shell_open_command_3aadb700]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x4d,0x89,0xf4                       # mov r12, r14
    jne .LBB26_22
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0xbc,0x24,0x70,0x0a,0x00,0x00 # lea rdi, [rsp + 2672]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xde                       # and sil, bl
    .byte 0x89,0xf7                            # mov edi, esi
.LBB26_22:
    .byte 0x4c,0x8d,0x35 ; .long W_xImageMachine_exe_e87f79f2-.-4 # lea r14, [rip + W_xImageMachine_exe_e87f79f2]
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_ab438d67-.-4 # lea r9, [rip + W_s_Classes_Applications_s_ab438d67]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_24
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rax, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 28
    .byte 0x48,0x8d,0x15 ; .long W_FriendlyAppName_ccc4b2c0-.-4 # lea rdx, [rip + W_FriendlyAppName_ccc4b2c0]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xdf                       # and dil, bl
    .byte 0x89,0xfe                            # mov esi, edi
.LBB26_24:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_Default_5bf1798c-.-4 # lea r9, [rip + W_s_Classes_Applications_s_Default_5bf1798c]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_26
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xde                       # and sil, bl
    .byte 0x89,0xf7                            # mov edi, esi
.LBB26_26:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_shell_o_797b78ec-.-4 # lea r9, [rip + W_s_Classes_Applications_s_shell_o_797b78ec]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_28
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rax, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 28
    .byte 0x48,0x8d,0x15 ; .long W_FriendlyAppName_ccc4b2c0-.-4 # lea rdx, [rip + W_FriendlyAppName_ccc4b2c0]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xdf                       # and dil, bl
    .byte 0x89,0xfe                            # mov esi, edi
.LBB26_28:
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x94,0x24,0x70,0x06,0x00,0x00 # lea rdx, [rsp + 1648]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_30
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x15 ; .long W_Icon_c68d0c51-.-4 # lea rdx, [rip + W_Icon_c68d0c51]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xde                       # and sil, bl
    .byte 0x89,0xf7                            # mov edi, esi
.LBB26_30:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_shell_o_3cf4e913-.-4 # lea r9, [rip + W_s_Classes_Applications_s_shell_o_3cf4e913]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x06,0x00,0x00 # lea r15, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x4c,0x89,0x64,0x24,0x38             # mov qword ptr [rsp + 56], r12
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_32
    .byte 0x4c,0x8b,0xbc,0x24,0x70,0x02,0x00,0x00 # mov r15, qword ptr [rsp + 624]
    .byte 0x48,0x8d,0xb4,0x24,0x70,0x0a,0x00,0x00 # lea rsi, [rsp + 2672]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xdf                       # and dil, bl
    .byte 0x89,0xfe                            # mov esi, edi
.LBB26_32:
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_Support_c58f338c-.-4 # lea r9, [rip + W_s_Classes_Applications_s_Support_c58f338c]
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x06,0x00,0x00 # lea r14, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x44,0x24,0x58             # lea rax, [rsp + 88]
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x48,0x8d,0x3d ; .long g_ximage_assoc_exts-.-4 # lea rdi, [rip + g_ximage_assoc_exts]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_36
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0x35 ; .long A_data_66d982d3-.-4 # lea r14, [rip + A_data_66d982d3]
    .byte 0x4c,0x8b,0x3d ; .long __imp_RegSetValueExW-.-4 # mov r15, qword ptr [rip + __imp_RegSetValueExW]
.LBB26_34:  # inner loop
    .byte 0x48,0x8b,0x14,0x3b                  # mov rdx, qword ptr [rbx + rdi]
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0xc7,0x44,0x24,0x28,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 2
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x83,0xc3,0x08                  # add rbx, 8
    .byte 0x48,0x81,0xfb,0x78,0x01,0x00,0x00   # cmp rbx, 376
    jne .LBB26_34
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x89,0xf3                            # mov ebx, esi
.LBB26_36:
    .byte 0x4c,0x89,0xe7                       # mov rdi, r12
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x4c,0x8d,0x3d ; .long W_s_Classes_s_OpenWithProgids_856be3b9-.-4 # lea r15, [rip + W_s_Classes_s_OpenWithProgids_856be3b9]
    .byte 0x4c,0x8d,0xa4,0x24,0x70,0x06,0x00,0x00 # lea r12, [rsp + 1648]
    .byte 0x4c,0x8b,0x35 ; .long __imp_RegCreateKeyExW-.-4 # mov r14, qword ptr [rip + __imp_RegCreateKeyExW]
    jmp .LBB26_38
.LBB26_37:
    .byte 0x48,0x83,0xc5,0x08                  # add rbp, 8
    .byte 0x89,0xf3                            # mov ebx, esi
    .byte 0x48,0x81,0xfd,0x78,0x01,0x00,0x00   # cmp rbp, 376
    je .LBB26_40
.LBB26_38:  # inner loop
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 624], 0
    .byte 0x48,0x8d,0x05 ; .long g_ximage_assoc_exts-.-4 # lea rax, [rip + g_ximage_assoc_exts]
    .byte 0x48,0x8b,0x44,0x05,0x00             # mov rax, qword ptr [rbp + rax]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_37
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_Image_53d18813-.-4 # lea rdx, [rip + W_xImageMachine_Image_53d18813]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 624]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x89,0xde                            # mov esi, ebx
    jmp .LBB26_37
.LBB26_59:
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB26_60
.LBB26_40:
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_Capabilities_e2a05201-.-4 # lea r9, [rip + W_s_xImageMachine_Capabilities_e2a05201]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x02,0x00,0x00 # lea r15, [rsp + 624]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x8d,0x7c,0x24,0x60             # lea rdi, [rsp + 96]
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_42
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rax, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 28
    .byte 0x48,0x8d,0x15 ; .long W_ApplicationName_5d114b1e-.-4 # lea rdx, [rip + W_ApplicationName_5d114b1e]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB26_42:
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0x8d,0x94,0x24,0x70,0x02,0x00,0x00 # lea rdx, [rsp + 624]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x8d,0x2d ; .long g_ximage_assoc_exts-.-4 # lea rbp, [rip + g_ximage_assoc_exts]
    jne .LBB26_44
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0x05 ; .long W_Lightning_fast_native_Windows_im_53188319-.-4 # lea rax, [rip + W_Lightning_fast_native_Windows_im_53188319]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 146
    .byte 0x48,0x8d,0x15 ; .long W_ApplicationDescription_7ef79738-.-4 # lea rdx, [rip + W_ApplicationDescription_7ef79738]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x94,0xc4                  # sete r12b
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB26_44:
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x02,0x00,0x00 # lea r14, [rsp + 624]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_46
    .byte 0x4c,0x8b,0x7c,0x24,0x60             # mov r15, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0xac,0x24,0xb8,0x0c,0x00,0x00 # lea rbp, [rsp + 3256]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x15 ; .long W_ApplicationIcon_108c87cf-.-4 # lea rdx, [rip + W_ApplicationIcon_108c87cf]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x94,0xc5                  # sete bpl
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x41,0x20,0xdc                       # and r12b, bl
    .byte 0x41,0x20,0xf4                       # and r12b, sil
    .byte 0x41,0x20,0xec                       # and r12b, bpl
    .byte 0x48,0x8d,0x2d ; .long g_ximage_assoc_exts-.-4 # lea rbp, [rip + g_ximage_assoc_exts]
    .byte 0x45,0x89,0xe7                       # mov r15d, r12d
.LBB26_46:
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_FileAssociations_31985cf1-.-4 # lea r9, [rip + W_s_FileAssociations_31985cf1]
    .byte 0x48,0x8d,0x9c,0x24,0x70,0x06,0x00,0x00 # lea rbx, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x44,0x24,0x50             # lea rax, [rsp + 80]
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x4d,0x89,0xf4                       # mov r12, r14
    jne .LBB26_50
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8d,0x1d ; .long W_xImageMachine_Image_53d18813-.-4 # lea rbx, [rip + W_xImageMachine_Image_53d18813]
    .byte 0x4c,0x8b,0x35 ; .long __imp_RegSetValueExW-.-4 # mov r14, qword ptr [rip + __imp_RegSetValueExW]
.LBB26_48:  # inner loop
    .byte 0x48,0x8b,0x14,0x2e                  # mov rdx, qword ptr [rsi + rbp]
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0xc7,0x44,0x24,0x28,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 40
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x83,0xc6,0x08                  # add rsi, 8
    .byte 0x48,0x81,0xfe,0x78,0x01,0x00,0x00   # cmp rsi, 376
    jne .LBB26_48
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x44,0x89,0xfe                       # mov esi, r15d
.LBB26_50:
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_RegisteredApplications_71e759dd-.-4 # lea r9, [rip + W_s_RegisteredApplications_71e759dd]
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x06,0x00,0x00 # lea r14, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_52
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rdx, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc3                       # sete bl
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x40,0x20,0xf3                       # and bl, sil
.LBB26_52:
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_exe_e87f79f2-.-4 # lea rax, [rip + W_xImageMachine_exe_e87f79f2]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x4c,0x8d,0x0d ; .long W_s_Microsoft_Windows_CurrentVersi_b52151a0-.-4 # lea r9, [rip + W_s_Microsoft_Windows_CurrentVersi_b52151a0]
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x06,0x00,0x00 # lea r14, [rsp + 1648]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_54
    .byte 0x4c,0x8b,0x74,0x24,0x60             # mov r14, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x10,0x00,0x00 # lea rsi, [rsp + 4328]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB26_54:
    .byte 0x66,0x83,0xbc,0x24,0xe0,0x0e,0x00,0x00,0x00 # cmp word ptr [rsp + 3808], 0
    je .LBB26_57
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x02,0x00 # mov dword ptr [rsp + 40], 131078
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0x70,0x06,0x00,0x00 # lea rdx, [rsp + 1648]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegCreateKeyExW-.-4 # call qword ptr [rip + __imp_RegCreateKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB26_57
    .byte 0x48,0x8b,0x7c,0x24,0x60             # mov rdi, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x0e,0x00,0x00 # lea rsi, [rsp + 3808]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x8d,0x15 ; .long W_Path_be28d648-.-4 # lea rdx, [rip + W_Path_be28d648]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xff,0x15 ; .long __imp_RegSetValueExW-.-4 # call qword ptr [rip + __imp_RegSetValueExW]
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB26_57:
    .byte 0x80,0x7c,0x24,0x4f,0x00             # cmp byte ptr [rsp + 79], 0
    je .LBB26_60
    .byte 0xb9,0x00,0x00,0x00,0x08             # mov ecx, 134217728
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHChangeNotify-.-4 # call qword ptr [rip + __imp_SHChangeNotify]
.LBB26_60:
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x12,0x00,0x00 # mov rax, qword ptr [rsp + 4848]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB26_62
    .byte 0x89,0xd8                            # mov eax, ebx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xf8,0x12,0x00,0x00   # add rsp, 4856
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
.LBB26_62:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x12,0x00,0x00 # mov rcx, qword ptr [rsp + 4848]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xsettings_unregister_file_assocs(override_software_root)
    .def xsettings_unregister_file_assocs; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xsettings_unregister_file_assocs
    .globl xsettings_unregister_file_assocs
    .p2align 2
xsettings_unregister_file_assocs:
    .seh_proc xsettings_unregister_file_assocs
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
    .byte 0x48,0x81,0xec,0x48,0x04,0x00,0x00   # sub rsp, 1096
    .seh_stackalloc 1096
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x04,0x00,0x00 # mov qword ptr [rsp + 1088], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_3
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB27_3
    .byte 0xc7,0x44,0x24,0x34,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 0
    jmp .LBB27_4
.LBB27_3:
    .byte 0x48,0x8d,0x35 ; .long W_Software_e310e63a-.-4 # lea rsi, [rip + W_Software_e310e63a]
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x89,0x44,0x24,0x34                  # mov dword ptr [rsp + 52], eax
.LBB27_4:
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_RegisteredApplications_71e759dd-.-4 # lea r9, [rip + W_s_RegisteredApplications_71e759dd]
    .byte 0x48,0x8d,0x7c,0x24,0x40             # lea rdi, [rsp + 64]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x7c,0x24,0x38             # lea r15, [rsp + 56]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB27_6
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rdx, [rip + W_xImageMachine_a3b5be7f]
    .byte 0xff,0x15 ; .long __imp_RegDeleteValueW-.-4 # call qword ptr [rip + __imp_RegDeleteValueW]
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
.LBB27_6:
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_Capabilities_e2a05201-.-4 # lea r9, [rip + W_s_xImageMachine_Capabilities_e2a05201]
    .byte 0x48,0x8d,0x7c,0x24,0x40             # lea rdi, [rsp + 64]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8b,0x35 ; .long __imp_RegDeleteTreeW-.-4 # mov r14, qword ptr [rip + __imp_RegDeleteTreeW]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImageMachine_cd231a5c-.-4 # lea r9, [rip + W_s_xImageMachine_cd231a5c]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_RegDeleteKeyW-.-4 # call qword ptr [rip + __imp_RegDeleteKeyW]
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_Image_53d18813-.-4 # lea rax, [rip + W_xImageMachine_Image_53d18813]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_s_493b5d66-.-4 # lea r9, [rip + W_s_Classes_s_493b5d66]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_exe_e87f79f2-.-4 # lea rax, [rip + W_xImageMachine_exe_e87f79f2]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_Applications_s_ab438d67-.-4 # lea r9, [rip + W_s_Classes_Applications_s_ab438d67]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x8d,0x2d ; .long g_ximage_assoc_exts-.-4 # lea rbp, [rip + g_ximage_assoc_exts]
    .byte 0x4c,0x8d,0x35 ; .long W_s_Classes_s_OpenWithProgids_856be3b9-.-4 # lea r14, [rip + W_s_Classes_s_OpenWithProgids_856be3b9]
    .byte 0x4c,0x8b,0x25 ; .long __imp_RegOpenKeyExW-.-4 # mov r12, qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x48,0x8b,0x1d ; .long __imp_RegCloseKey-.-4 # mov rbx, qword ptr [rip + __imp_RegCloseKey]
    jmp .LBB27_7
.LBB27_9:
    .byte 0x49,0x83,0xc5,0x08                  # add r13, 8
    .byte 0x49,0x81,0xfd,0x78,0x01,0x00,0x00   # cmp r13, 376
    je .LBB27_10
.LBB27_7:  # inner loop
    .byte 0x49,0x8b,0x44,0x2d,0x00             # mov rax, qword ptr [r13 + rbp]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB27_9
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_Image_53d18813-.-4 # lea rdx, [rip + W_xImageMachine_Image_53d18813]
    .byte 0xff,0x15 ; .long __imp_RegDeleteValueW-.-4 # call qword ptr [rip + __imp_RegDeleteValueW]
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0xd3                            # call rbx
    jmp .LBB27_9
.LBB27_10:
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachine_exe_e87f79f2-.-4 # lea rax, [rip + W_xImageMachine_exe_e87f79f2]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Microsoft_Windows_CurrentVersi_b52151a0-.-4 # lea r9, [rip + W_s_Microsoft_Windows_CurrentVersi_b52151a0]
    .byte 0x48,0x8d,0x74,0x24,0x40             # lea rsi, [rsp + 64]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_RegDeleteTreeW-.-4 # call qword ptr [rip + __imp_RegDeleteTreeW]
    .byte 0x80,0x7c,0x24,0x34,0x00             # cmp byte ptr [rsp + 52], 0
    je .LBB27_12
    .byte 0xb9,0x00,0x00,0x00,0x08             # mov ecx, 134217728
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHChangeNotify-.-4 # call qword ptr [rip + __imp_SHChangeNotify]
.LBB27_12:
    .byte 0x48,0x8b,0x84,0x24,0x40,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB27_14
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x04,0x00,0x00   # add rsp, 1096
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
.LBB27_14:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1088]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc
    .text

# xsettings_open_default_apps
    .def xsettings_open_default_apps; .scl 2; .type 32; .endef
    .globl xsettings_open_default_apps
    .p2align 2
xsettings_open_default_apps:
    .seh_proc xsettings_open_default_apps
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x05 ; .long W_ms_settings_defaultapps_register_455ba5f8-.-4 # lea r8, [rip + W_ms_settings_defaultapps_register_455ba5f8]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_ShellExecuteW-.-4 # call qword ptr [rip + __imp_ShellExecuteW]
    .byte 0x48,0x83,0xf8,0x20                  # cmp rax, 32
    jg .LBB28_2
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x05 ; .long W_ms_settings_defaultapps_c3f59096-.-4 # lea r8, [rip + W_ms_settings_defaultapps_c3f59096]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_ShellExecuteW-.-4 # call qword ptr [rip + __imp_ShellExecuteW]
.LBB28_2:
    .byte 0x48,0x83,0xf8,0x21                  # cmp rax, 33
    .byte 0x0f,0x9d,0xc0                       # setge al
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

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

    .section .bss,"bw",discard,_Avx2WmemEnabledWeakValue
    .globl _Avx2WmemEnabledWeakValue
    .p2align 2, 0x0
_Avx2WmemEnabledWeakValue:
    .long 0                               # 0x0

    .section .rdata,"dr",discard,W_bommerts_c3d93f83
    .globl W_bommerts_c3d93f83
    .p2align 1, 0x0
W_bommerts_c3d93f83:
    # 'bommerts'
    .short 98,111,109,109,101,114,116,115,0

    .section .rdata,"dr",discard,W_xImage_df4c79df
    .globl W_xImage_df4c79df
    .p2align 1, 0x0
W_xImage_df4c79df:
    # 'xImage'
    .short 120,73,109,97,103,101,0

    .section .rdata,"dr",discard,W_C_4f07e6f9
    .globl W_C_4f07e6f9
    .p2align 1, 0x0
W_C_4f07e6f9:
    # 'C:\\'
    .short 67,58,92,0

    .section .rdata,"dr",discard,W_Microsoft_Paint_8410bbb7
    .globl W_Microsoft_Paint_8410bbb7
    .p2align 1, 0x0
W_Microsoft_Paint_8410bbb7:
    # 'Microsoft Paint'
    .short 77,105,99,114,111,115,111,102,116,32,80,97,105,110,116,0

    .section .rdata,"dr",discard,W_mspaint_exe_a2d93320
    .globl W_mspaint_exe_a2d93320
    .p2align 1, 0x0
W_mspaint_exe_a2d93320:
    # 'mspaint.exe'
    .short 109,115,112,97,105,110,116,46,101,120,101,0

    .section .rdata,"dr",discard,W_file_e4373fec
    .globl W_file_e4373fec
    .p2align 1, 0x0
W_file_e4373fec:
    # '"{file}"'
    .short 34,123,102,105,108,101,125,34,0

    .section .rdata,"dr",discard,W_s_portable_txt_8042fa99
    .globl W_s_portable_txt_8042fa99
    .p2align 1, 0x0
W_s_portable_txt_8042fa99:
    # '%s\\portable.txt'
    .short 37,115,92,112,111,114,116,97,98,108,101,46,116,120,116,0

    .section .rdata,"dr",discard,W_s_xImageMachine_portable_3f3281f7
    .globl W_s_xImageMachine_portable_3f3281f7
    .p2align 1, 0x0
W_s_xImageMachine_portable_3f3281f7:
    # '%s\\xImageMachine.portable'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 46,112,111,114,116,97,98,108,101,0

    .section .rdata,"dr",discard,W_s_PortableData_39981514
    .globl W_s_PortableData_39981514
    .p2align 1, 0x0
W_s_PortableData_39981514:
    # '%s\\PortableData'
    .short 37,115,92,80,111,114,116,97,98,108,101,68,97,116,97,0

    .section .rdata,"dr",discard,W_s_xImageMachine_cd231a5c
    .globl W_s_xImageMachine_cd231a5c
    .p2align 1, 0x0
W_s_xImageMachine_cd231a5c:
    # '%s\\xImageMachine'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 0

    .section .rdata,"dr",discard,W_s_Data_063f562f
    .globl W_s_Data_063f562f
    .p2align 1, 0x0
W_s_Data_063f562f:
    # '%s\\Data'
    .short 37,115,92,68,97,116,97,0

    .section .rdata,"dr",discard,W_ThemeMode_83f91076
    .globl W_ThemeMode_83f91076
    .p2align 1, 0x0
W_ThemeMode_83f91076:
    # 'ThemeMode'
    .short 84,104,101,109,101,77,111,100,101,0

    .section .rdata,"dr",discard,W_General_27f3f737
    .globl W_General_27f3f737
    .p2align 1, 0x0
W_General_27f3f737:
    # 'General'
    .short 71,101,110,101,114,97,108,0

    .section .rdata,"dr",discard,W_AutoUpdateEnabled_01b6c7d4
    .globl W_AutoUpdateEnabled_01b6c7d4
    .p2align 1, 0x0
W_AutoUpdateEnabled_01b6c7d4:
    # 'AutoUpdateEnabled'
    .short 65,117,116,111,85,112,100,97,116,101,69,110,97,98,108,101
    .short 100,0

    .section .rdata,"dr",discard,W_GitHubOwner_77c9a288
    .globl W_GitHubOwner_77c9a288
    .p2align 1, 0x0
W_GitHubOwner_77c9a288:
    # 'GitHubOwner'
    .short 71,105,116,72,117,98,79,119,110,101,114,0

    .section .rdata,"dr",discard,W_GitHubRepo_6d15b166
    .globl W_GitHubRepo_6d15b166
    .p2align 1, 0x0
W_GitHubRepo_6d15b166:
    # 'GitHubRepo'
    .short 71,105,116,72,117,98,82,101,112,111,0

    .section .rdata,"dr",discard,W_UpdateIntervalHours_4b89aa58
    .globl W_UpdateIntervalHours_4b89aa58
    .p2align 1, 0x0
W_UpdateIntervalHours_4b89aa58:
    # 'UpdateIntervalHours'
    .short 85,112,100,97,116,101,73,110,116,101,114,118,97,108,72,111
    .short 117,114,115,0

    .section .rdata,"dr",discard,W_0_50a15c47
    .globl W_0_50a15c47
    .p2align 2, 0x0
W_0_50a15c47:
    # '0'
    .short 48,0

    .section .rdata,"dr",discard,W_LastUpdateCheck_e793133c
    .globl W_LastUpdateCheck_e793133c
    .p2align 1, 0x0
W_LastUpdateCheck_e793133c:
    # 'LastUpdateCheck'
    .short 76,97,115,116,85,112,100,97,116,101,67,104,101,99,107,0

    .section .rdata,"dr",discard,W_ThumbSize_8279a2de
    .globl W_ThumbSize_8279a2de
    .p2align 1, 0x0
W_ThumbSize_8279a2de:
    # 'ThumbSize'
    .short 84,104,117,109,98,83,105,122,101,0

    .section .rdata,"dr",discard,W_Browser_0fdae9cc
    .globl W_Browser_0fdae9cc
    .p2align 1, 0x0
W_Browser_0fdae9cc:
    # 'Browser'
    .short 66,114,111,119,115,101,114,0

    .section .rdata,"dr",discard,W_ShowFolders_efaab9f2
    .globl W_ShowFolders_efaab9f2
    .p2align 1, 0x0
W_ShowFolders_efaab9f2:
    # 'ShowFolders'
    .short 83,104,111,119,70,111,108,100,101,114,115,0

    .section .rdata,"dr",discard,W_ShowHidden_b865c17c
    .globl W_ShowHidden_b865c17c
    .p2align 1, 0x0
W_ShowHidden_b865c17c:
    # 'ShowHidden'
    .short 83,104,111,119,72,105,100,100,101,110,0

    .section .rdata,"dr",discard,W_SortField_459a9fef
    .globl W_SortField_459a9fef
    .p2align 1, 0x0
W_SortField_459a9fef:
    # 'SortField'
    .short 83,111,114,116,70,105,101,108,100,0

    .section .rdata,"dr",discard,W_SortDesc_267bd9a8
    .globl W_SortDesc_267bd9a8
    .p2align 1, 0x0
W_SortDesc_267bd9a8:
    # 'SortDesc'
    .short 83,111,114,116,68,101,115,99,0

    .section .rdata,"dr",discard,W_LastFolder_4eaa8f9c
    .globl W_LastFolder_4eaa8f9c
    .p2align 1, 0x0
W_LastFolder_4eaa8f9c:
    # 'LastFolder'
    .short 76,97,115,116,70,111,108,100,101,114,0

    .section .rdata,"dr",discard,W_WheelAction_01b2ba76
    .globl W_WheelAction_01b2ba76
    .p2align 1, 0x0
W_WheelAction_01b2ba76:
    # 'WheelAction'
    .short 87,104,101,101,108,65,99,116,105,111,110,0

    .section .rdata,"dr",discard,W_Viewer_3e8f0410
    .globl W_Viewer_3e8f0410
    .p2align 1, 0x0
W_Viewer_3e8f0410:
    # 'Viewer'
    .short 86,105,101,119,101,114,0

    .section .rdata,"dr",discard,W_SingleClickActual_5a377880
    .globl W_SingleClickActual_5a377880
    .p2align 1, 0x0
W_SingleClickActual_5a377880:
    # 'SingleClickActual'
    .short 83,105,110,103,108,101,67,108,105,99,107,65,99,116,117,97
    .short 108,0

    .section .rdata,"dr",discard,W_AutoRotateExif_8e3a03b1
    .globl W_AutoRotateExif_8e3a03b1
    .p2align 1, 0x0
W_AutoRotateExif_8e3a03b1:
    # 'AutoRotateExif'
    .short 65,117,116,111,82,111,116,97,116,101,69,120,105,102,0

    .section .rdata,"dr",discard,W_SmoothScaling_1c4aaf60
    .globl W_SmoothScaling_1c4aaf60
    .p2align 1, 0x0
W_SmoothScaling_1c4aaf60:
    # 'SmoothScaling'
    .short 83,109,111,111,116,104,83,99,97,108,105,110,103,0

    .section .rdata,"dr",discard,W_FsShowFilename_0defaf23
    .globl W_FsShowFilename_0defaf23
    .p2align 1, 0x0
W_FsShowFilename_0defaf23:
    # 'FsShowFilename'
    .short 70,115,83,104,111,119,70,105,108,101,110,97,109,101,0

    .section .rdata,"dr",discard,W_WrapNav_6eab4310
    .globl W_WrapNav_6eab4310
    .p2align 1, 0x0
W_WrapNav_6eab4310:
    # 'WrapNav'
    .short 87,114,97,112,78,97,118,0

    .section .rdata,"dr",discard,W_Enabled_1b6d69b7
    .globl W_Enabled_1b6d69b7
    .p2align 1, 0x0
W_Enabled_1b6d69b7:
    # 'Enabled'
    .short 69,110,97,98,108,101,100,0

    .section .rdata,"dr",discard,W_Magnifier_e9a933eb
    .globl W_Magnifier_e9a933eb
    .p2align 1, 0x0
W_Magnifier_e9a933eb:
    # 'Magnifier'
    .short 77,97,103,110,105,102,105,101,114,0

    .section .rdata,"dr",discard,W_Size_3267d13f
    .globl W_Size_3267d13f
    .p2align 1, 0x0
W_Size_3267d13f:
    # 'Size'
    .short 83,105,122,101,0

    .section .rdata,"dr",discard,W_2_5_dbdeb2b4
    .globl W_2_5_dbdeb2b4
    .p2align 1, 0x0
W_2_5_dbdeb2b4:
    # '2.5'
    .short 50,46,53,0

    .section .rdata,"dr",discard,W_Zoom_96615f7d
    .globl W_Zoom_96615f7d
    .p2align 1, 0x0
W_Zoom_96615f7d:
    # 'Zoom'
    .short 90,111,111,109,0

    .section .rdata,"dr",discard,W_Shape_47aeeba1
    .globl W_Shape_47aeeba1
    .p2align 1, 0x0
W_Shape_47aeeba1:
    # 'Shape'
    .short 83,104,97,112,101,0

    .section .rdata,"dr",discard,W_DualMonitor_8485888f
    .globl W_DualMonitor_8485888f
    .p2align 1, 0x0
W_DualMonitor_8485888f:
    # 'DualMonitor'
    .short 68,117,97,108,77,111,110,105,116,111,114,0

    .section .rdata,"dr",discard,W_Advanced_e1a3e251
    .globl W_Advanced_e1a3e251
    .p2align 1, 0x0
W_Advanced_e1a3e251:
    # 'Advanced'
    .short 65,100,118,97,110,99,101,100,0

    .section .rdata,"dr",discard,W_DualInstances_1c7d5e95
    .globl W_DualInstances_1c7d5e95
    .p2align 1, 0x0
W_DualInstances_1c7d5e95:
    # 'DualInstances'
    .short 68,117,97,108,73,110,115,116,97,110,99,101,115,0

    .section .rdata,"dr",discard,W_EscToExit_736a12c9
    .globl W_EscToExit_736a12c9
    .p2align 1, 0x0
W_EscToExit_736a12c9:
    # 'EscToExit'
    .short 69,115,99,84,111,69,120,105,116,0

    .section .rdata,"dr",discard,W_JpegQuality_2dbf676d
    .globl W_JpegQuality_2dbf676d
    .p2align 1, 0x0
W_JpegQuality_2dbf676d:
    # 'JpegQuality'
    .short 74,112,101,103,81,117,97,108,105,116,121,0

    .section .rdata,"dr",discard,W_PreserveExif_5d71a7a1
    .globl W_PreserveExif_5d71a7a1
    .p2align 1, 0x0
W_PreserveExif_5d71a7a1:
    # 'PreserveExif'
    .short 80,114,101,115,101,114,118,101,69,120,105,102,0

    .section .rdata,"dr",discard,W_DefaultResample_c5f96536
    .globl W_DefaultResample_c5f96536
    .p2align 1, 0x0
W_DefaultResample_c5f96536:
    # 'DefaultResample'
    .short 68,101,102,97,117,108,116,82,101,115,97,109,112,108,101,0

    .section .rdata,"dr",discard,W_Count_167db8c2
    .globl W_Count_167db8c2
    .p2align 1, 0x0
W_Count_167db8c2:
    # 'Count'
    .short 67,111,117,110,116,0

    .section .rdata,"dr",discard,W_Favorites_d451c7f4
    .globl W_Favorites_d451c7f4
    .p2align 1, 0x0
W_Favorites_d451c7f4:
    # 'Favorites'
    .short 70,97,118,111,114,105,116,101,115,0

    .section .rdata,"dr",discard,W_Fav_d_c61da408
    .globl W_Fav_d_c61da408
    .p2align 1, 0x0
W_Fav_d_c61da408:
    # 'Fav%d'
    .short 70,97,118,37,100,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_Editors_6795dafd
    .globl W_Editors_6795dafd
    .p2align 1, 0x0
W_Editors_6795dafd:
    # 'Editors'
    .short 69,100,105,116,111,114,115,0

    .section .rdata,"dr",discard,W_Name_d_e9e1b4c6
    .globl W_Name_d_e9e1b4c6
    .p2align 1, 0x0
W_Name_d_e9e1b4c6:
    # 'Name%d'
    .short 78,97,109,101,37,100,0

    .section .rdata,"dr",discard,W_Exe_d_b082f829
    .globl W_Exe_d_b082f829
    .p2align 1, 0x0
W_Exe_d_b082f829:
    # 'Exe%d'
    .short 69,120,101,37,100,0

    .section .rdata,"dr",discard,W_Args_d_cf86fe55
    .globl W_Args_d_cf86fe55
    .p2align 1, 0x0
W_Args_d_cf86fe55:
    # 'Args%d'
    .short 65,114,103,115,37,100,0

    .section .rdata,"dr",discard,W_HasPlacement_155c496c
    .globl W_HasPlacement_155c496c
    .p2align 1, 0x0
W_HasPlacement_155c496c:
    # 'HasPlacement'
    .short 72,97,115,80,108,97,99,101,109,101,110,116,0

    .section .rdata,"dr",discard,W_Window_9324538c
    .globl W_Window_9324538c
    .p2align 1, 0x0
W_Window_9324538c:
    # 'Window'
    .short 87,105,110,100,111,119,0

    .section .rdata,"dr",discard,W_X_46c87cb8
    .globl W_X_46c87cb8
    .p2align 2, 0x0
W_X_46c87cb8:
    # 'X'
    .short 88,0

    .section .rdata,"dr",discard,W_Y_ebe3e408
    .globl W_Y_ebe3e408
    .p2align 2, 0x0
W_Y_ebe3e408:
    # 'Y'
    .short 89,0

    .section .rdata,"dr",discard,W_Width_b977bfdb
    .globl W_Width_b977bfdb
    .p2align 1, 0x0
W_Width_b977bfdb:
    # 'Width'
    .short 87,105,100,116,104,0

    .section .rdata,"dr",discard,W_Height_a81ddf38
    .globl W_Height_a81ddf38
    .p2align 1, 0x0
W_Height_a81ddf38:
    # 'Height'
    .short 72,101,105,103,104,116,0

    .section .rdata,"dr",discard,W_Maximized_3df333dc
    .globl W_Maximized_3df333dc
    .p2align 1, 0x0
W_Maximized_3df333dc:
    # 'Maximized'
    .short 77,97,120,105,109,105,122,101,100,0

    .section .rdata,"dr",discard,W_General_c0e6a841
    .globl W_General_c0e6a841
    .p2align 1, 0x0
W_General_c0e6a841:
    # '[General]\r\n'
    .short 91,71,101,110,101,114,97,108,93,13,10,0

    .section .rdata,"dr",discard,W_lld_9d68bb1d
    .globl W_lld_9d68bb1d
    .p2align 1, 0x0
W_lld_9d68bb1d:
    # '%lld'
    .short 37,108,108,100,0

    .section .rdata,"dr",discard,W_Browser_1c0816f5
    .globl W_Browser_1c0816f5
    .p2align 1, 0x0
W_Browser_1c0816f5:
    # '\r\n[Browser]\r\n'
    .short 13,10,91,66,114,111,119,115,101,114,93,13,10,0

    .section .rdata,"dr",discard,W_Viewer_55d59396
    .globl W_Viewer_55d59396
    .p2align 1, 0x0
W_Viewer_55d59396:
    # '\r\n[Viewer]\r\n'
    .short 13,10,91,86,105,101,119,101,114,93,13,10,0

    .section .rdata,"dr",discard,W_Magnifier_c9b63b59
    .globl W_Magnifier_c9b63b59
    .p2align 1, 0x0
W_Magnifier_c9b63b59:
    # '\r\n[Magnifier]\r\n'
    .short 13,10,91,77,97,103,110,105,102,105,101,114,93,13,10,0

    .section .rdata,"dr",discard,W_2f_b1e4fe48
    .globl W_2f_b1e4fe48
    .p2align 1, 0x0
W_2f_b1e4fe48:
    # '%.2f'
    .short 37,46,50,102,0

    .section .rdata,"dr",discard,W_Advanced_cdea98d1
    .globl W_Advanced_cdea98d1
    .p2align 1, 0x0
W_Advanced_cdea98d1:
    # '\r\n[Advanced]\r\n'
    .short 13,10,91,65,100,118,97,110,99,101,100,93,13,10,0

    .section .rdata,"dr",discard,W_Favorites_4feaf3f0
    .globl W_Favorites_4feaf3f0
    .p2align 1, 0x0
W_Favorites_4feaf3f0:
    # '\r\n[Favorites]\r\n'
    .short 13,10,91,70,97,118,111,114,105,116,101,115,93,13,10,0

    .section .rdata,"dr",discard,W_Editors_8c3ead8b
    .globl W_Editors_8c3ead8b
    .p2align 1, 0x0
W_Editors_8c3ead8b:
    # '\r\n[Editors]\r\n'
    .short 13,10,91,69,100,105,116,111,114,115,93,13,10,0

    .section .rdata,"dr",discard,W_Window_f229692e
    .globl W_Window_f229692e
    .p2align 1, 0x0
W_Window_f229692e:
    # '\r\n[Window]\r\n'
    .short 13,10,91,87,105,110,100,111,119,93,13,10,0

    .section .rdata,"dr",discard,W_wb_ee8926ad
    .globl W_wb_ee8926ad
    .p2align 2, 0x0
W_wb_ee8926ad:
    # 'wb'
    .short 119,98,0

    .section .rdata,"dr",discard,A_xImageMachine_Portable_Mode_Enab_eee04cbf
    .globl A_xImageMachine_Portable_Mode_Enab_eee04cbf
    .p2align 1, 0x0
A_xImageMachine_Portable_Mode_Enab_eee04cbf:
    .asciz	"xImageMachine Portable Mode Enabled\r\n"

    .section .rdata,"dr",discard,A_BEGIN_IMMEDIATE_eef09bf4
    .globl A_BEGIN_IMMEDIATE_eef09bf4
    .p2align 1, 0x0
A_BEGIN_IMMEDIATE_eef09bf4:
    .asciz	"BEGIN IMMEDIATE"
    .lcomm db_failed,1                     # @db_failed

    .section .rdata,"dr",discard,A_ROLLBACK_09b41204
    .globl A_ROLLBACK_09b41204
    .p2align 1, 0x0
A_ROLLBACK_09b41204:
    .asciz	"ROLLBACK"

    .section .rdata,"dr",discard,A_COMMIT_d6e112bd
    .globl A_COMMIT_d6e112bd
    .p2align 2, 0x0
A_COMMIT_d6e112bd:
    .asciz	"COMMIT"
    .lcomm put_meta,8,8                    # @put_meta

    .section .rdata,"dr",discard,W_s_thumbcache_e7c1dc19
    .globl W_s_thumbcache_e7c1dc19
    .p2align 1, 0x0
W_s_thumbcache_e7c1dc19:
    # '%s\\thumbcache'
    .short 37,115,92,116,104,117,109,98,99,97,99,104,101,0
    .lcomm g_thumb_dir,520,16              # @g_thumb_dir

    .section .rdata,"dr",discard,W_s_xImage_meta_sqlite_45ac50f1
    .globl W_s_xImage_meta_sqlite_45ac50f1
    .p2align 1, 0x0
W_s_xImage_meta_sqlite_45ac50f1:
    # '%s\\xImage_meta.sqlite'
    .short 37,115,92,120,73,109,97,103,101,95,109,101,116,97,46,115
    .short 113,108,105,116,101,0
    .lcomm db,8,8                          # @db

    .section .rdata,"dr",discard,W_winpath_63a56147
    .globl W_winpath_63a56147
    .p2align 1, 0x0
W_winpath_63a56147:
    # 'winpath'
    .short 119,105,110,112,97,116,104,0

    .section .rdata,"dr",discard,A_PRAGMA_page_size_4096_PRAGMA_max_be0df143
    .globl A_PRAGMA_page_size_4096_PRAGMA_max_be0df143
    .p2align 1, 0x0
A_PRAGMA_page_size_4096_PRAGMA_max_be0df143:
    .asciz	"PRAGMA page_size=4096; PRAGMA max_page_count=131072; PRAGMA auto_vacuum=FULL;PRAGMA journal_mode=DELETE; PRAGMA journal_size_limit=0;"

    .section .rdata,"dr",discard,A_CREATE_TABLE_IF_NOT_EXISTS_meta__584ee662
    .globl A_CREATE_TABLE_IF_NOT_EXISTS_meta__584ee662
    .p2align 1, 0x0
A_CREATE_TABLE_IF_NOT_EXISTS_meta__584ee662:
    .asciz	"CREATE TABLE IF NOT EXISTS meta(path TEXT PRIMARY KEY COLLATE winpath,tag INTEGER, rating INTEGER, position INTEGER) WITHOUT ROWID;CREATE TRIGGER IF NOT EXISTS prune_update AFTER UPDATE ON meta WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;CREATE TRIGGER IF NOT EXISTS prune_insert AFTER INSERT ON meta WHEN new.tag=0 AND new.rating=0 AND new.position=0 BEGIN DELETE FROM meta WHERE path=new.path; END;"
    .lcomm get_meta,8,8                    # @get_meta

    .section .rdata,"dr",discard,A_SELECT_tag_rating_position_FROM__c3e57fdb
    .globl A_SELECT_tag_rating_position_FROM__c3e57fdb
    .p2align 1, 0x0
A_SELECT_tag_rating_position_FROM__c3e57fdb:
    .asciz	"SELECT tag,rating,position FROM meta WHERE path=?1"

    .section .rdata,"dr",discard,A_INSERT_INTO_meta_VALUES_1_2_3_4__d2d6c0d1
    .globl A_INSERT_INTO_meta_VALUES_1_2_3_4__d2d6c0d1
    .p2align 1, 0x0
A_INSERT_INTO_meta_VALUES_1_2_3_4__d2d6c0d1:
    .asciz	"INSERT INTO meta VALUES(?1,?2,?3,?4) ON CONFLICT(path) DO UPDATE SET tag=CASE WHEN ?5&1 THEN ?2 ELSE tag END,rating=CASE WHEN ?5&2 THEN ?3 ELSE rating END,position=CASE WHEN ?5&4 THEN ?4 ELSE position END"

    .section .rdata,"dr",discard,A_PRAGMA_user_version_1_f8755b0e
    .globl A_PRAGMA_user_version_1_f8755b0e
    .p2align 1, 0x0
A_PRAGMA_user_version_1_f8755b0e:
    .asciz	"PRAGMA user_version=1"

    .section .rdata,"dr",discard,W_InstallLocation_ebfc9689
    .globl W_InstallLocation_ebfc9689
    .p2align 1, 0x0
W_InstallLocation_ebfc9689:
    # 'InstallLocation'
    .short 73,110,115,116,97,108,108,76,111,99,97,116,105,111,110,0

    .section .rdata,"dr",discard,W_Software_Microsoft_Windows_Curre_dee2e0d5
    .globl W_Software_Microsoft_Windows_Curre_dee2e0d5
    .p2align 1, 0x0
W_Software_Microsoft_Windows_Curre_dee2e0d5:
    # 'Software\\Microsoft\\Windows\\CurrentVersion\\Uninstall\\xImageMachine'
    .short 83,111,102,116,119,97,114,101,92,77,105,99,114,111,115,111
    .short 102,116,92,87,105,110,100,111,119,115,92,67,117,114,114,101
    .short 110,116,86,101,114,115,105,111,110,92,85,110,105,110,115,116
    .short 97,108,108,92,120,73,109,97,103,101,77,97,99,104,105,110
    .short 101,0

    .section .rdata,"dr",discard,W_DisplayVersion_5ea1ba53
    .globl W_DisplayVersion_5ea1ba53
    .p2align 1, 0x0
W_DisplayVersion_5ea1ba53:
    # 'DisplayVersion'
    .short 68,105,115,112,108,97,121,86,101,114,115,105,111,110,0

    .section .rdata,"dr",discard,W_1_5_0_d874afe2
    .globl W_1_5_0_d874afe2
    .p2align 1, 0x0
W_1_5_0_d874afe2:
    # '1.5.0'
    .short 49,46,53,46,48,0

    .section .rdata,"dr",discard,W_s_xImageMachine_Uninstall_xImage_1e1b8cbb
    .globl W_s_xImageMachine_Uninstall_xImage_1e1b8cbb
    .p2align 1, 0x0
W_s_xImageMachine_Uninstall_xImage_1e1b8cbb:
    # '%s\\xImageMachine\\Uninstall xImageMachine.lnk'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 92,85,110,105,110,115,116,97,108,108,32,120,73,109,97,103
    .short 101,77,97,99,104,105,110,101,46,108,110,107,0

    .section .rdata,"dr",discard,W_s_xImageMachine_Uninstall_exe_c7d3bed7
    .globl W_s_xImageMachine_Uninstall_exe_c7d3bed7
    .p2align 1, 0x0
W_s_xImageMachine_Uninstall_exe_c7d3bed7:
    # '%s\\xImageMachine-Uninstall.exe'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 45,85,110,105,110,115,116,97,108,108,46,101,120,101,0

    .section .rdata,"dr",discard,W_uninstall_c4b66489
    .globl W_uninstall_c4b66489
    .p2align 1, 0x0
W_uninstall_c4b66489:
    # '--uninstall'
    .short 45,45,117,110,105,110,115,116,97,108,108,0

    .section .rdata,"dr",discard,W_Uninstall_xImageMachine_14e374c5
    .globl W_Uninstall_xImageMachine_14e374c5
    .p2align 1, 0x0
W_Uninstall_xImageMachine_14e374c5:
    # 'Uninstall xImageMachine'
    .short 85,110,105,110,115,116,97,108,108,32,120,73,109,97,103,101
    .short 77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_Software_e310e63a
    .globl W_Software_e310e63a
    .p2align 1, 0x0
W_Software_e310e63a:
    # 'Software'
    .short 83,111,102,116,119,97,114,101,0
    .bss
    .globl g_settings
    .p2align 4, 0x0
g_settings:
    .zero 16448
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_s_xImage_ini_6d216da0
    .globl W_s_xImage_ini_6d216da0
    .p2align 1, 0x0
W_s_xImage_ini_6d216da0:
    # '%s\\xImage.ini'
    .short 37,115,92,120,73,109,97,103,101,46,105,110,105,0

    .section .rdata,"dr",discard,W_s_d_18fb239a
    .globl W_s_d_18fb239a
    .p2align 1, 0x0
W_s_d_18fb239a:
    # '%s=%d\r\n'
    .short 37,115,61,37,100,13,10,0

    .section .rdata,"dr",discard,A_PRAGMA_user_version_01a78314
    .globl A_PRAGMA_user_version_01a78314
    .p2align 1, 0x0
A_PRAGMA_user_version_01a78314:
    .asciz	"PRAGMA user_version"

    .section .rdata,"dr",discard,W_s_xImage_meta_db_ed9aec16
    .globl W_s_xImage_meta_db_ed9aec16
    .p2align 1, 0x0
W_s_xImage_meta_db_ed9aec16:
    # '%s\\xImage_meta.db'
    .short 37,115,92,120,73,109,97,103,101,95,109,101,116,97,46,100
    .short 98,0

    .section .rdata,"dr",discard,W_rb_240a8f29
    .globl W_rb_240a8f29
    .p2align 2, 0x0
W_rb_240a8f29:
    # 'rb'
    .short 114,98,0

    .section .rdata,"dr",discard,A_UPDATE_OR_REPLACE_meta_SET_path__f30c9c68
    .globl A_UPDATE_OR_REPLACE_meta_SET_path__f30c9c68
    .p2align 1, 0x0
A_UPDATE_OR_REPLACE_meta_SET_path__f30c9c68:
    .asciz	"UPDATE OR REPLACE meta SET path=?2 WHERE path=?1"

    .section .rdata,"dr",discard,A_DELETE_FROM_meta_WHERE_path_1_3b6b9244
    .globl A_DELETE_FROM_meta_WHERE_path_1_3b6b9244
    .p2align 1, 0x0
A_DELETE_FROM_meta_WHERE_path_1_3b6b9244:
    .asciz	"DELETE FROM meta WHERE path=?1"

    .section .rdata,"dr",discard,W_s_0_7eaa8b2a
    .globl W_s_0_7eaa8b2a
    .p2align 1, 0x0
W_s_0_7eaa8b2a:
    # '"%s",0'
    .short 34,37,115,34,44,48,0

    .section .rdata,"dr",discard,W_s_1_544877c5
    .globl W_s_1_544877c5
    .p2align 1, 0x0
W_s_1_544877c5:
    # '"%s" "%%1"'
    .short 34,37,115,34,32,34,37,37,49,34,0

    .section .rdata,"dr",discard,W_xImageMachine_Image_53d18813
    .globl W_xImageMachine_Image_53d18813
    .p2align 1, 0x0
W_xImageMachine_Image_53d18813:
    # 'xImageMachine.Image'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,46,73,109
    .short 97,103,101,0

    .section .rdata,"dr",discard,W_s_Classes_s_493b5d66
    .globl W_s_Classes_s_493b5d66
    .p2align 1, 0x0
W_s_Classes_s_493b5d66:
    # '%s\\Classes\\%s'
    .short 37,115,92,67,108,97,115,115,101,115,92,37,115,0

    .section .rdata,"dr",discard,W_xImageMachine_Image_ae46f433
    .globl W_xImageMachine_Image_ae46f433
    .p2align 1, 0x0
W_xImageMachine_Image_ae46f433:
    # 'xImageMachine Image'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,73,109
    .short 97,103,101,0

    .section .rdata,"dr",discard,W_FriendlyTypeName_5f1ba739
    .globl W_FriendlyTypeName_5f1ba739
    .p2align 1, 0x0
W_FriendlyTypeName_5f1ba739:
    # 'FriendlyTypeName'
    .short 70,114,105,101,110,100,108,121,84,121,112,101,78,97,109,101
    .short 0

    .section .rdata,"dr",discard,W_s_Classes_s_DefaultIcon_21eb0cec
    .globl W_s_Classes_s_DefaultIcon_21eb0cec
    .p2align 1, 0x0
W_s_Classes_s_DefaultIcon_21eb0cec:
    # '%s\\Classes\\%s\\DefaultIcon'
    .short 37,115,92,67,108,97,115,115,101,115,92,37,115,92,68,101
    .short 102,97,117,108,116,73,99,111,110,0

    .section .rdata,"dr",discard,W_s_Classes_s_shell_open_831a23f0
    .globl W_s_Classes_s_shell_open_831a23f0
    .p2align 1, 0x0
W_s_Classes_s_shell_open_831a23f0:
    # '%s\\Classes\\%s\\shell\\open'
    .short 37,115,92,67,108,97,115,115,101,115,92,37,115,92,115,104
    .short 101,108,108,92,111,112,101,110,0

    .section .rdata,"dr",discard,W_xImageMachine_a3b5be7f
    .globl W_xImageMachine_a3b5be7f
    .p2align 1, 0x0
W_xImageMachine_a3b5be7f:
    # 'xImageMachine'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_FriendlyAppName_ccc4b2c0
    .globl W_FriendlyAppName_ccc4b2c0
    .p2align 1, 0x0
W_FriendlyAppName_ccc4b2c0:
    # 'FriendlyAppName'
    .short 70,114,105,101,110,100,108,121,65,112,112,78,97,109,101,0

    .section .rdata,"dr",discard,W_Icon_c68d0c51
    .globl W_Icon_c68d0c51
    .p2align 1, 0x0
W_Icon_c68d0c51:
    # 'Icon'
    .short 73,99,111,110,0

    .section .rdata,"dr",discard,W_s_Classes_s_shell_open_command_3aadb700
    .globl W_s_Classes_s_shell_open_command_3aadb700
    .p2align 1, 0x0
W_s_Classes_s_shell_open_command_3aadb700:
    # '%s\\Classes\\%s\\shell\\open\\command'
    .short 37,115,92,67,108,97,115,115,101,115,92,37,115,92,115,104
    .short 101,108,108,92,111,112,101,110,92,99,111,109,109,97,110,100
    .short 0

    .section .rdata,"dr",discard,W_xImageMachine_exe_e87f79f2
    .globl W_xImageMachine_exe_e87f79f2
    .p2align 1, 0x0
W_xImageMachine_exe_e87f79f2:
    # 'xImageMachine.exe'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,46,101,120
    .short 101,0

    .section .rdata,"dr",discard,W_s_Classes_Applications_s_ab438d67
    .globl W_s_Classes_Applications_s_ab438d67
    .p2align 1, 0x0
W_s_Classes_Applications_s_ab438d67:
    # '%s\\Classes\\Applications\\%s'
    .short 37,115,92,67,108,97,115,115,101,115,92,65,112,112,108,105
    .short 99,97,116,105,111,110,115,92,37,115,0

    .section .rdata,"dr",discard,W_s_Classes_Applications_s_Default_5bf1798c
    .globl W_s_Classes_Applications_s_Default_5bf1798c
    .p2align 1, 0x0
W_s_Classes_Applications_s_Default_5bf1798c:
    # '%s\\Classes\\Applications\\%s\\DefaultIcon'
    .short 37,115,92,67,108,97,115,115,101,115,92,65,112,112,108,105
    .short 99,97,116,105,111,110,115,92,37,115,92,68,101,102,97,117
    .short 108,116,73,99,111,110,0

    .section .rdata,"dr",discard,W_s_Classes_Applications_s_shell_o_797b78ec
    .globl W_s_Classes_Applications_s_shell_o_797b78ec
    .p2align 1, 0x0
W_s_Classes_Applications_s_shell_o_797b78ec:
    # '%s\\Classes\\Applications\\%s\\shell\\open'
    .short 37,115,92,67,108,97,115,115,101,115,92,65,112,112,108,105
    .short 99,97,116,105,111,110,115,92,37,115,92,115,104,101,108,108
    .short 92,111,112,101,110,0

    .section .rdata,"dr",discard,W_s_Classes_Applications_s_shell_o_3cf4e913
    .globl W_s_Classes_Applications_s_shell_o_3cf4e913
    .p2align 1, 0x0
W_s_Classes_Applications_s_shell_o_3cf4e913:
    # '%s\\Classes\\Applications\\%s\\shell\\open\\command'
    .short 37,115,92,67,108,97,115,115,101,115,92,65,112,112,108,105
    .short 99,97,116,105,111,110,115,92,37,115,92,115,104,101,108,108
    .short 92,111,112,101,110,92,99,111,109,109,97,110,100,0

    .section .rdata,"dr",discard,W_s_Classes_Applications_s_Support_c58f338c
    .globl W_s_Classes_Applications_s_Support_c58f338c
    .p2align 1, 0x0
W_s_Classes_Applications_s_Support_c58f338c:
    # '%s\\Classes\\Applications\\%s\\SupportedTypes'
    .short 37,115,92,67,108,97,115,115,101,115,92,65,112,112,108,105
    .short 99,97,116,105,111,110,115,92,37,115,92,83,117,112,112,111
    .short 114,116,101,100,84,121,112,101,115,0
    .section .rdata,"dr"
    .p2align 4, 0x0
g_ximage_assoc_exts:
    .quad W_jpg_9ba26105
    .quad W_jpeg_06becdd4
    .quad W_jpe_37b75d8c
    .quad W_jfif_da44865f
    .quad W_png_b6f8b36b
    .quad W_bmp_b86a91ef
    .quad W_dib_b59f5c3e
    .quad W_gif_58375eac
    .quad W_webp_51e8bb06
    .quad W_tif_0a181207
    .quad W_tiff_cef5d3ff
    .quad W_heic_d3fdfc05
    .quad W_heif_30a0531b
    .quad W_avif_764558e5
    .quad W_jxl_59260056
    .quad W_ico_e7beae2f
    .quad W_cur_6ca89468
    .quad W_tga_5a65b486
    .quad W_pcx_d54ed8c1
    .quad W_psd_63d3e47d
    .quad W_psb_9f2cb2e3
    .quad W_jp2_93292874
    .quad W_wdp_a8731834
    .quad W_jxr_af263085
    .quad W_dds_76e0abf4
    .quad W_ppm_4bda6beb
    .quad W_pgm_645a19b1
    .quad W_wmf_96397fd7
    .quad W_emf_0320c202
    .quad W_svg_5e6966f1
    .quad W_cr2_2c41905f
    .quad W_cr3_194441d1
    .quad W_crw_049ad416
    .quad W_nef_3ede1250
    .quad W_nrw_889d2b16
    .quad W_pef_fcac1c6f
    .quad W_raf_a3be050c
    .quad W_rwl_cdcdd4cb
    .quad W_mrw_2b8ea50d
    .quad W_orf_a1aa41f8
    .quad W_srw_9d4daa45
    .quad W_x3f_9ddab5eb
    .quad W_arw_c9c25114
    .quad W_sr2_bbbdeb14
    .quad W_srf_b868003c
    .quad W_rw2_5f06b0d4
    .quad W_dng_916e8ba5
    .quad 0

    .section .rdata,"dr",discard,W_s_Classes_s_OpenWithProgids_856be3b9
    .globl W_s_Classes_s_OpenWithProgids_856be3b9
    .p2align 1, 0x0
W_s_Classes_s_OpenWithProgids_856be3b9:
    # '%s\\Classes\\%s\\OpenWithProgids'
    .short 37,115,92,67,108,97,115,115,101,115,92,37,115,92,79,112
    .short 101,110,87,105,116,104,80,114,111,103,105,100,115,0

    .section .rdata,"dr",discard,W_s_xImageMachine_Capabilities_e2a05201
    .globl W_s_xImageMachine_Capabilities_e2a05201
    .p2align 1, 0x0
W_s_xImageMachine_Capabilities_e2a05201:
    # '%s\\xImageMachine\\Capabilities'
    .short 37,115,92,120,73,109,97,103,101,77,97,99,104,105,110,101
    .short 92,67,97,112,97,98,105,108,105,116,105,101,115,0

    .section .rdata,"dr",discard,W_ApplicationName_5d114b1e
    .globl W_ApplicationName_5d114b1e
    .p2align 1, 0x0
W_ApplicationName_5d114b1e:
    # 'ApplicationName'
    .short 65,112,112,108,105,99,97,116,105,111,110,78,97,109,101,0

    .section .rdata,"dr",discard,W_Lightning_fast_native_Windows_im_53188319
    .globl W_Lightning_fast_native_Windows_im_53188319
    .p2align 1, 0x0
W_Lightning_fast_native_Windows_im_53188319:
    # 'Lightning-fast native Windows image viewer, editor, and batch converter.'
    .short 76,105,103,104,116,110,105,110,103,45,102,97,115,116,32,110
    .short 97,116,105,118,101,32,87,105,110,100,111,119,115,32,105,109
    .short 97,103,101,32,118,105,101,119,101,114,44,32,101,100,105,116
    .short 111,114,44,32,97,110,100,32,98,97,116,99,104,32,99,111
    .short 110,118,101,114,116,101,114,46,0

    .section .rdata,"dr",discard,W_ApplicationDescription_7ef79738
    .globl W_ApplicationDescription_7ef79738
    .p2align 1, 0x0
W_ApplicationDescription_7ef79738:
    # 'ApplicationDescription'
    .short 65,112,112,108,105,99,97,116,105,111,110,68,101,115,99,114
    .short 105,112,116,105,111,110,0

    .section .rdata,"dr",discard,W_ApplicationIcon_108c87cf
    .globl W_ApplicationIcon_108c87cf
    .p2align 1, 0x0
W_ApplicationIcon_108c87cf:
    # 'ApplicationIcon'
    .short 65,112,112,108,105,99,97,116,105,111,110,73,99,111,110,0

    .section .rdata,"dr",discard,W_s_FileAssociations_31985cf1
    .globl W_s_FileAssociations_31985cf1
    .p2align 1, 0x0
W_s_FileAssociations_31985cf1:
    # '%s\\FileAssociations'
    .short 37,115,92,70,105,108,101,65,115,115,111,99,105,97,116,105
    .short 111,110,115,0

    .section .rdata,"dr",discard,W_s_RegisteredApplications_71e759dd
    .globl W_s_RegisteredApplications_71e759dd
    .p2align 1, 0x0
W_s_RegisteredApplications_71e759dd:
    # '%s\\RegisteredApplications'
    .short 37,115,92,82,101,103,105,115,116,101,114,101,100,65,112,112
    .short 108,105,99,97,116,105,111,110,115,0

    .section .rdata,"dr",discard,W_s_Microsoft_Windows_CurrentVersi_b52151a0
    .globl W_s_Microsoft_Windows_CurrentVersi_b52151a0
    .p2align 1, 0x0
W_s_Microsoft_Windows_CurrentVersi_b52151a0:
    # '%s\\Microsoft\\Windows\\CurrentVersion\\App Paths\\%s'
    .short 37,115,92,77,105,99,114,111,115,111,102,116,92,87,105,110
    .short 100,111,119,115,92,67,117,114,114,101,110,116,86,101,114,115
    .short 105,111,110,92,65,112,112,32,80,97,116,104,115,92,37,115
    .short 0

    .section .rdata,"dr",discard,W_Path_be28d648
    .globl W_Path_be28d648
    .p2align 1, 0x0
W_Path_be28d648:
    # 'Path'
    .short 80,97,116,104,0

    .section .rdata,"dr",discard,W_jpg_9ba26105
    .globl W_jpg_9ba26105
    .p2align 1, 0x0
W_jpg_9ba26105:
    # '.jpg'
    .short 46,106,112,103,0

    .section .rdata,"dr",discard,W_jpeg_06becdd4
    .globl W_jpeg_06becdd4
    .p2align 1, 0x0
W_jpeg_06becdd4:
    # '.jpeg'
    .short 46,106,112,101,103,0

    .section .rdata,"dr",discard,W_jpe_37b75d8c
    .globl W_jpe_37b75d8c
    .p2align 1, 0x0
W_jpe_37b75d8c:
    # '.jpe'
    .short 46,106,112,101,0

    .section .rdata,"dr",discard,W_jfif_da44865f
    .globl W_jfif_da44865f
    .p2align 1, 0x0
W_jfif_da44865f:
    # '.jfif'
    .short 46,106,102,105,102,0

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

    .section .rdata,"dr",discard,W_dib_b59f5c3e
    .globl W_dib_b59f5c3e
    .p2align 1, 0x0
W_dib_b59f5c3e:
    # '.dib'
    .short 46,100,105,98,0

    .section .rdata,"dr",discard,W_gif_58375eac
    .globl W_gif_58375eac
    .p2align 1, 0x0
W_gif_58375eac:
    # '.gif'
    .short 46,103,105,102,0

    .section .rdata,"dr",discard,W_webp_51e8bb06
    .globl W_webp_51e8bb06
    .p2align 1, 0x0
W_webp_51e8bb06:
    # '.webp'
    .short 46,119,101,98,112,0

    .section .rdata,"dr",discard,W_tif_0a181207
    .globl W_tif_0a181207
    .p2align 1, 0x0
W_tif_0a181207:
    # '.tif'
    .short 46,116,105,102,0

    .section .rdata,"dr",discard,W_tiff_cef5d3ff
    .globl W_tiff_cef5d3ff
    .p2align 1, 0x0
W_tiff_cef5d3ff:
    # '.tiff'
    .short 46,116,105,102,102,0

    .section .rdata,"dr",discard,W_heic_d3fdfc05
    .globl W_heic_d3fdfc05
    .p2align 1, 0x0
W_heic_d3fdfc05:
    # '.heic'
    .short 46,104,101,105,99,0

    .section .rdata,"dr",discard,W_heif_30a0531b
    .globl W_heif_30a0531b
    .p2align 1, 0x0
W_heif_30a0531b:
    # '.heif'
    .short 46,104,101,105,102,0

    .section .rdata,"dr",discard,W_avif_764558e5
    .globl W_avif_764558e5
    .p2align 1, 0x0
W_avif_764558e5:
    # '.avif'
    .short 46,97,118,105,102,0

    .section .rdata,"dr",discard,W_jxl_59260056
    .globl W_jxl_59260056
    .p2align 1, 0x0
W_jxl_59260056:
    # '.jxl'
    .short 46,106,120,108,0

    .section .rdata,"dr",discard,W_ico_e7beae2f
    .globl W_ico_e7beae2f
    .p2align 1, 0x0
W_ico_e7beae2f:
    # '.ico'
    .short 46,105,99,111,0

    .section .rdata,"dr",discard,W_cur_6ca89468
    .globl W_cur_6ca89468
    .p2align 1, 0x0
W_cur_6ca89468:
    # '.cur'
    .short 46,99,117,114,0

    .section .rdata,"dr",discard,W_tga_5a65b486
    .globl W_tga_5a65b486
    .p2align 1, 0x0
W_tga_5a65b486:
    # '.tga'
    .short 46,116,103,97,0

    .section .rdata,"dr",discard,W_pcx_d54ed8c1
    .globl W_pcx_d54ed8c1
    .p2align 1, 0x0
W_pcx_d54ed8c1:
    # '.pcx'
    .short 46,112,99,120,0

    .section .rdata,"dr",discard,W_psd_63d3e47d
    .globl W_psd_63d3e47d
    .p2align 1, 0x0
W_psd_63d3e47d:
    # '.psd'
    .short 46,112,115,100,0

    .section .rdata,"dr",discard,W_psb_9f2cb2e3
    .globl W_psb_9f2cb2e3
    .p2align 1, 0x0
W_psb_9f2cb2e3:
    # '.psb'
    .short 46,112,115,98,0

    .section .rdata,"dr",discard,W_jp2_93292874
    .globl W_jp2_93292874
    .p2align 1, 0x0
W_jp2_93292874:
    # '.jp2'
    .short 46,106,112,50,0

    .section .rdata,"dr",discard,W_wdp_a8731834
    .globl W_wdp_a8731834
    .p2align 1, 0x0
W_wdp_a8731834:
    # '.wdp'
    .short 46,119,100,112,0

    .section .rdata,"dr",discard,W_jxr_af263085
    .globl W_jxr_af263085
    .p2align 1, 0x0
W_jxr_af263085:
    # '.jxr'
    .short 46,106,120,114,0

    .section .rdata,"dr",discard,W_dds_76e0abf4
    .globl W_dds_76e0abf4
    .p2align 1, 0x0
W_dds_76e0abf4:
    # '.dds'
    .short 46,100,100,115,0

    .section .rdata,"dr",discard,W_ppm_4bda6beb
    .globl W_ppm_4bda6beb
    .p2align 1, 0x0
W_ppm_4bda6beb:
    # '.ppm'
    .short 46,112,112,109,0

    .section .rdata,"dr",discard,W_pgm_645a19b1
    .globl W_pgm_645a19b1
    .p2align 1, 0x0
W_pgm_645a19b1:
    # '.pgm'
    .short 46,112,103,109,0

    .section .rdata,"dr",discard,W_wmf_96397fd7
    .globl W_wmf_96397fd7
    .p2align 1, 0x0
W_wmf_96397fd7:
    # '.wmf'
    .short 46,119,109,102,0

    .section .rdata,"dr",discard,W_emf_0320c202
    .globl W_emf_0320c202
    .p2align 1, 0x0
W_emf_0320c202:
    # '.emf'
    .short 46,101,109,102,0

    .section .rdata,"dr",discard,W_svg_5e6966f1
    .globl W_svg_5e6966f1
    .p2align 1, 0x0
W_svg_5e6966f1:
    # '.svg'
    .short 46,115,118,103,0

    .section .rdata,"dr",discard,W_cr2_2c41905f
    .globl W_cr2_2c41905f
    .p2align 1, 0x0
W_cr2_2c41905f:
    # '.cr2'
    .short 46,99,114,50,0

    .section .rdata,"dr",discard,W_cr3_194441d1
    .globl W_cr3_194441d1
    .p2align 1, 0x0
W_cr3_194441d1:
    # '.cr3'
    .short 46,99,114,51,0

    .section .rdata,"dr",discard,W_crw_049ad416
    .globl W_crw_049ad416
    .p2align 1, 0x0
W_crw_049ad416:
    # '.crw'
    .short 46,99,114,119,0

    .section .rdata,"dr",discard,W_nef_3ede1250
    .globl W_nef_3ede1250
    .p2align 1, 0x0
W_nef_3ede1250:
    # '.nef'
    .short 46,110,101,102,0

    .section .rdata,"dr",discard,W_nrw_889d2b16
    .globl W_nrw_889d2b16
    .p2align 1, 0x0
W_nrw_889d2b16:
    # '.nrw'
    .short 46,110,114,119,0

    .section .rdata,"dr",discard,W_pef_fcac1c6f
    .globl W_pef_fcac1c6f
    .p2align 1, 0x0
W_pef_fcac1c6f:
    # '.pef'
    .short 46,112,101,102,0

    .section .rdata,"dr",discard,W_raf_a3be050c
    .globl W_raf_a3be050c
    .p2align 1, 0x0
W_raf_a3be050c:
    # '.raf'
    .short 46,114,97,102,0

    .section .rdata,"dr",discard,W_rwl_cdcdd4cb
    .globl W_rwl_cdcdd4cb
    .p2align 1, 0x0
W_rwl_cdcdd4cb:
    # '.rwl'
    .short 46,114,119,108,0

    .section .rdata,"dr",discard,W_mrw_2b8ea50d
    .globl W_mrw_2b8ea50d
    .p2align 1, 0x0
W_mrw_2b8ea50d:
    # '.mrw'
    .short 46,109,114,119,0

    .section .rdata,"dr",discard,W_orf_a1aa41f8
    .globl W_orf_a1aa41f8
    .p2align 1, 0x0
W_orf_a1aa41f8:
    # '.orf'
    .short 46,111,114,102,0

    .section .rdata,"dr",discard,W_srw_9d4daa45
    .globl W_srw_9d4daa45
    .p2align 1, 0x0
W_srw_9d4daa45:
    # '.srw'
    .short 46,115,114,119,0

    .section .rdata,"dr",discard,W_x3f_9ddab5eb
    .globl W_x3f_9ddab5eb
    .p2align 1, 0x0
W_x3f_9ddab5eb:
    # '.x3f'
    .short 46,120,51,102,0

    .section .rdata,"dr",discard,W_arw_c9c25114
    .globl W_arw_c9c25114
    .p2align 1, 0x0
W_arw_c9c25114:
    # '.arw'
    .short 46,97,114,119,0

    .section .rdata,"dr",discard,W_sr2_bbbdeb14
    .globl W_sr2_bbbdeb14
    .p2align 1, 0x0
W_sr2_bbbdeb14:
    # '.sr2'
    .short 46,115,114,50,0

    .section .rdata,"dr",discard,W_srf_b868003c
    .globl W_srf_b868003c
    .p2align 1, 0x0
W_srf_b868003c:
    # '.srf'
    .short 46,115,114,102,0

    .section .rdata,"dr",discard,W_rw2_5f06b0d4
    .globl W_rw2_5f06b0d4
    .p2align 1, 0x0
W_rw2_5f06b0d4:
    # '.rw2'
    .short 46,114,119,50,0

    .section .rdata,"dr",discard,W_dng_916e8ba5
    .globl W_dng_916e8ba5
    .p2align 1, 0x0
W_dng_916e8ba5:
    # '.dng'
    .short 46,100,110,103,0

    .section .rdata,"dr",discard,W_ms_settings_defaultapps_register_455ba5f8
    .globl W_ms_settings_defaultapps_register_455ba5f8
    .p2align 1, 0x0
W_ms_settings_defaultapps_register_455ba5f8:
    # 'ms-settings:defaultapps?registeredAppUser=xImageMachine'
    .short 109,115,45,115,101,116,116,105,110,103,115,58,100,101,102,97
    .short 117,108,116,97,112,112,115,63,114,101,103,105,115,116,101,114
    .short 101,100,65,112,112,85,115,101,114,61,120,73,109,97,103,101
    .short 77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_open_e494eeef
    .globl W_open_e494eeef
    .p2align 1, 0x0
W_open_e494eeef:
    # 'open'
    .short 111,112,101,110,0

    .section .rdata,"dr",discard,W_ms_settings_defaultapps_c3f59096
    .globl W_ms_settings_defaultapps_c3f59096
    .p2align 1, 0x0
W_ms_settings_defaultapps_c3f59096:
    # 'ms-settings:defaultapps'
    .short 109,115,45,115,101,116,116,105,110,103,115,58,100,101,102,97
    .short 117,108,116,97,112,112,115,0
    .globl _fltused
