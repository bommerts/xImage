# xImageMachine | Windows x64
# Colors, system theme and shared Windows controls.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "theme.s"

# xtheme_detect_windows_system
    .def xtheme_detect_windows_system; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xtheme_detect_windows_system
    .globl xtheme_detect_windows_system
    .p2align 2
xtheme_detect_windows_system:
    .seh_proc xtheme_detect_windows_system
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 1
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0x48,0x8d,0x44,0x24,0x38             # lea rax, [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_96986630-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_96986630]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB0_3
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x34             # lea rax, [rsp + 52]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_AppsUseLightTheme_8a9fd5aa-.-4 # lea rdx, [rip + W_AppsUseLightTheme_8a9fd5aa]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB0_3
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x83,0x7c,0x24,0x34,0x00             # cmp dword ptr [rsp + 52], 0
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
.LBB0_3:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB0_5
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB0_5:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc
    .text

# xtheme_resolve(mode)
    .def xtheme_resolve; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xtheme_resolve
    .globl xtheme_resolve
    .p2align 2
xtheme_resolve:
    .seh_proc xtheme_resolve
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    je .LBB1_1
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    jne .LBB1_4
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    jmp .LBB1_7
.LBB1_1:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB1_7
.LBB1_4:
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 1
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0x48,0x8d,0x44,0x24,0x38             # lea rax, [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_96986630-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_96986630]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB1_7
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x34             # lea rax, [rsp + 52]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_AppsUseLightTheme_8a9fd5aa-.-4 # lea rdx, [rip + W_AppsUseLightTheme_8a9fd5aa]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB1_7
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x83,0x7c,0x24,0x34,0x00             # cmp dword ptr [rsp + 52], 0
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
.LBB1_7:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB1_9
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_9:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc
    .text

# xtheme_init(mode)
    .def xtheme_init; .scl 2; .type 32; .endef
    .globl xtheme_init
    .p2align 2
xtheme_init:
    .seh_proc xtheme_init
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme-.-4   # movaps xmmword ptr [rip + g_theme], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+16-.-4 # movaps xmmword ptr [rip + g_theme+16], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+32-.-4 # movaps xmmword ptr [rip + g_theme+32], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+48-.-4 # movaps xmmword ptr [rip + g_theme+48], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+64-.-4 # movaps xmmword ptr [rip + g_theme+64], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+80-.-4 # movaps xmmword ptr [rip + g_theme+80], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+96-.-4 # movaps xmmword ptr [rip + g_theme+96], xmm0
    .byte 0x0f,0x29,0x05 ; .long g_theme+112-.-4 # movaps xmmword ptr [rip + g_theme+112], xmm0
    .byte 0x48,0xc7,0x05 ; .long g_theme+128-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+128], 0
    .byte 0x89,0x0d ; .long g_settings-.-4     # mov dword ptr [rip + g_settings], ecx
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    je .LBB2_1
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    jne .LBB2_4
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    jmp .LBB2_7
.LBB2_1:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB2_7
.LBB2_4:
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 1
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0x48,0x8d,0x44,0x24,0x38             # lea rax, [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_96986630-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_96986630]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_7
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x34             # lea rax, [rsp + 52]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_AppsUseLightTheme_8a9fd5aa-.-4 # lea rdx, [rip + W_AppsUseLightTheme_8a9fd5aa]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB2_7
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x83,0x7c,0x24,0x34,0x00             # cmp dword ptr [rsp + 52], 0
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
.LBB2_7:
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long rebuild_palette-.-4     # call rebuild_palette
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB2_9
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB2_9:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# rebuild_palette(eff)
    .def rebuild_palette; .scl 3; .type 32; .endef
    .globl __xmm@00181311003328230028201c001f1916

    .section .rdata,"dr",discard,__xmm@00181311003328230028201c001f1916
    .p2align 4, 0x0
__xmm@00181311003328230028201c001f1916:
    .long 2038038                         # 0x1f1916
    .long 2629660                         # 0x28201c
    .long 3352611                         # 0x332823
    .long 1577745                         # 0x181311
    .globl __xmm@00ece7e400f4efec00ffffff00f8f6f5

    .section .rdata,"dr",discard,__xmm@00ece7e400f4efec00ffffff00f8f6f5
    .p2align 4, 0x0
__xmm@00ece7e400f4efec00ffffff00f8f6f5:
    .long 16316149                        # 0xf8f6f5
    .long 16777215                        # 0xffffff
    .long 16052204                        # 0xf4efec
    .long 15525860                        # 0xece7e4
    .globl __xmm@00b2a49a00f3ede6004c3e3600271f1b

    .section .rdata,"dr",discard,__xmm@00b2a49a00f3ede6004c3e3600271f1b
    .p2align 4, 0x0
__xmm@00b2a49a00f3ede6004c3e3600271f1b:
    .long 2563867                         # 0x271f1b
    .long 4996662                         # 0x4c3e36
    .long 15986150                        # 0xf3ede6
    .long 11707546                        # 0xb2a49a
    .globl __xmm@006a6057002c1f1a00dbd3cc00fbfaf9

    .section .rdata,"dr",discard,__xmm@006a6057002c1f1a00dbd3cc00fbfaf9
    .p2align 4, 0x0
__xmm@006a6057002c1f1a00dbd3cc00fbfaf9:
    .long 16513785                        # 0xfbfaf9
    .long 14406604                        # 0xdbd3cc
    .long 2891546                         # 0x2c1f1a
    .long 6971479                         # 0x6a6057
    .globl __xmm@001d17140046383000553b2400f89344

    .section .rdata,"dr",discard,__xmm@001d17140046383000553b2400f89344
    .p2align 4, 0x0
__xmm@001d17140046383000553b2400f89344:
    .long 16290628                        # 0xf89344
    .long 5585700                         # 0x553b24
    .long 4601904                         # 0x463830
    .long 1906452                         # 0x1d1714
    .globl __xmm@00ffffff00f0e8e200ffebdc00da6909

    .section .rdata,"dr",discard,__xmm@00ffffff00f0e8e200ffebdc00da6909
    .p2align 4, 0x0
__xmm@00ffffff00f0e8e200ffebdc00da6909:
    .long 14313737                        # 0xda6909
    .long 16772060                        # 0xffebdc
    .long 15788258                        # 0xf0e8e2
    .long 16777215                        # 0xffffff
    .text
    .p2align 2
rebuild_palette:
    .seh_proc rebuild_palette
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x78                  # sub rsp, 120
    .seh_stackalloc 120
    .seh_endprologue
    .byte 0x89,0xce                            # mov esi, ecx
    .byte 0xe8 ; .long destroy_brushes-.-4     # call destroy_brushes
    .byte 0x89,0x35 ; .long g_effective_theme-.-4 # mov dword ptr [rip + g_effective_theme], esi
    .byte 0x48,0x8d,0x0d ; .long W_uxtheme_dll_6b38c4d8-.-4 # lea rcx, [rip + W_uxtheme_dll_6b38c4d8]
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB3_2
    .byte 0x48,0x8d,0x0d ; .long W_uxtheme_dll_6b38c4d8-.-4 # lea rcx, [rip + W_uxtheme_dll_6b38c4d8]
    .byte 0xff,0x15 ; .long __imp_LoadLibraryW-.-4 # call qword ptr [rip + __imp_LoadLibraryW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_6
.LBB3_2:
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetProcAddress-.-4 # mov r14, qword ptr [rip + __imp_GetProcAddress]
    .byte 0xba,0x87,0x00,0x00,0x00             # mov edx, 135
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xba,0x88,0x00,0x00,0x00             # mov edx, 136
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB3_4
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x83,0xfe,0x01                       # cmp esi, 1
    .byte 0x83,0xd1,0x02                       # adc ecx, 2
    .byte 0xff,0xd3                            # call rbx
.LBB3_4:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB3_6
    .byte 0xff,0xd7                            # call rdi
.LBB3_6:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0xba,0xd9,0x77,0x06,0x00             # mov edx, 423897
    .byte 0xb8,0xf5,0x9e,0x0b,0x00             # mov eax, 761589
    .byte 0x0f,0x44,0xc2                       # cmove eax, edx
    .byte 0x41,0xb8,0xcf,0x22,0x2e,0x00        # mov r8d, 3023567
    .byte 0xba,0xf8,0x51,0x49,0x00             # mov edx, 4805112
    .byte 0x41,0x0f,0x44,0xd0                  # cmove edx, r8d
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x66,0x0f,0x6e,0xc1                  # movd xmm0, ecx
    .byte 0x66,0x0f,0x70,0xc0,0x00             # pshufd xmm0, xmm0, 0
    .byte 0x66,0x0f,0x72,0xf0,0x1f             # pslld xmm0, 31
    .byte 0x66,0x0f,0x72,0xe0,0x1f             # psrad xmm0, 31
    .byte 0x66,0x0f,0x6f,0xc8                  # movdqa xmm1, xmm0
    .byte 0x66,0x0f,0xdf,0x0d ; .long __xmm@00181311003328230028201c001f1916-.-4 # pandn xmm1, xmmword ptr [rip + __xmm@00181311003328230028201c001f1916]
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@00ece7e400f4efec00ffffff00f8f6f5-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@00ece7e400f4efec00ffffff00f8f6f5]
    .byte 0x66,0x0f,0xdb,0xd0                  # pand xmm2, xmm0
    .byte 0x66,0x0f,0xeb,0xd1                  # por xmm2, xmm1
    .byte 0x41,0xb8,0xf5,0xf6,0xf8,0x00        # mov r8d, 16316149
    .byte 0xb9,0x16,0x19,0x1f,0x00             # mov ecx, 2038038
    .byte 0x41,0x0f,0x44,0xc8                  # cmove ecx, r8d
    .byte 0x66,0x0f,0x7f,0x15 ; .long g_theme-.-4 # movdqa xmmword ptr [rip + g_theme], xmm2
    .byte 0x66,0x0f,0x6f,0xc8                  # movdqa xmm1, xmm0
    .byte 0x66,0x0f,0xdf,0x0d ; .long __xmm@00b2a49a00f3ede6004c3e3600271f1b-.-4 # pandn xmm1, xmmword ptr [rip + __xmm@00b2a49a00f3ede6004c3e3600271f1b]
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@006a6057002c1f1a00dbd3cc00fbfaf9-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@006a6057002c1f1a00dbd3cc00fbfaf9]
    .byte 0x66,0x0f,0xdb,0xd0                  # pand xmm2, xmm0
    .byte 0x66,0x0f,0xeb,0xd1                  # por xmm2, xmm1
    .byte 0x66,0x0f,0x7f,0x15 ; .long g_theme+16-.-4 # movdqa xmmword ptr [rip + g_theme+16], xmm2
    .byte 0x66,0x0f,0x6f,0xc8                  # movdqa xmm1, xmm0
    .byte 0x66,0x0f,0xdf,0x0d ; .long __xmm@001d17140046383000553b2400f89344-.-4 # pandn xmm1, xmmword ptr [rip + __xmm@001d17140046383000553b2400f89344]
    .byte 0x66,0x0f,0xdb,0x05 ; .long __xmm@00ffffff00f0e8e200ffebdc00da6909-.-4 # pand xmm0, xmmword ptr [rip + __xmm@00ffffff00f0e8e200ffebdc00da6909]
    .byte 0x66,0x0f,0xeb,0xc1                  # por xmm0, xmm1
    .byte 0x66,0x0f,0x7f,0x05 ; .long g_theme+32-.-4 # movdqa xmmword ptr [rip + g_theme+32], xmm0
    .byte 0x89,0x05 ; .long g_theme+48-.-4     # mov dword ptr [rip + g_theme+48], eax
    .byte 0x89,0x15 ; .long g_theme+52-.-4     # mov dword ptr [rip + g_theme+52], edx
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateSolidBrush-.-4 # mov rsi, qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+56-.-4 # mov qword ptr [rip + g_theme+56], rax
    .byte 0x8b,0x0d ; .long g_theme+4-.-4      # mov ecx, dword ptr [rip + g_theme+4]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+64-.-4 # mov qword ptr [rip + g_theme+64], rax
    .byte 0x8b,0x0d ; .long g_theme+8-.-4      # mov ecx, dword ptr [rip + g_theme+8]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+72-.-4 # mov qword ptr [rip + g_theme+72], rax
    .byte 0x8b,0x0d ; .long g_theme+16-.-4     # mov ecx, dword ptr [rip + g_theme+16]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+80-.-4 # mov qword ptr [rip + g_theme+80], rax
    .byte 0x8b,0x0d ; .long g_theme+44-.-4     # mov ecx, dword ptr [rip + g_theme+44]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+88-.-4 # mov qword ptr [rip + g_theme+88], rax
    .byte 0x8b,0x0d ; .long g_theme+36-.-4     # mov ecx, dword ptr [rip + g_theme+36]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+96-.-4 # mov qword ptr [rip + g_theme+96], rax
    .byte 0x8b,0x0d ; .long g_theme+20-.-4     # mov ecx, dword ptr [rip + g_theme+20]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+104-.-4 # mov qword ptr [rip + g_theme+104], rax
    .byte 0x48,0x83,0x3d ; .long g_theme+112-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_theme+112], 0
    jne .LBB3_8
    .byte 0x48,0x8d,0x3d ; .long W_Segoe_UI_41019747-.-4 # lea rdi, [rip + W_Segoe_UI_41019747]
    .byte 0x48,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], rdi
    .byte 0xc7,0x44,0x24,0x60,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 32
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x90,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 400
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateFontW-.-4 # mov rsi, qword ptr [rip + __imp_CreateFontW]
    .byte 0xb9,0xf3,0xff,0xff,0xff             # mov ecx, -13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+112-.-4 # mov qword ptr [rip + g_theme+112], rax
    .byte 0x48,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], rdi
    .byte 0xc7,0x44,0x24,0x60,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 32
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x58,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 600
    .byte 0xb9,0xf3,0xff,0xff,0xff             # mov ecx, -13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+120-.-4 # mov qword ptr [rip + g_theme+120], rax
    .byte 0x48,0x89,0x7c,0x24,0x68             # mov qword ptr [rsp + 104], rdi
    .byte 0xc7,0x44,0x24,0x60,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 32
    .byte 0xc7,0x44,0x24,0x58,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 5
    .byte 0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x40,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 1
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x90,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 400
    .byte 0xb9,0xf4,0xff,0xff,0xff             # mov ecx, -12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_theme+128-.-4 # mov qword ptr [rip + g_theme+128], rax
.LBB3_8:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xtheme_set_mode(mode)
    .def xtheme_set_mode; .scl 2; .type 32; .endef
    .globl xtheme_set_mode
    .p2align 2
xtheme_set_mode:
    .seh_proc xtheme_set_mode
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x89,0x0d ; .long g_settings-.-4     # mov dword ptr [rip + g_settings], ecx
    .byte 0x83,0xf9,0x01                       # cmp ecx, 1
    je .LBB4_1
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    jne .LBB4_4
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    jmp .LBB4_7
.LBB4_1:
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB4_7
.LBB4_4:
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 1
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0x48,0x8d,0x44,0x24,0x38             # lea rax, [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_96986630-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_96986630]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_7
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x34             # lea rax, [rsp + 52]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_AppsUseLightTheme_8a9fd5aa-.-4 # lea rdx, [rip + W_AppsUseLightTheme_8a9fd5aa]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB4_7
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x83,0x7c,0x24,0x34,0x00             # cmp dword ptr [rsp + 52], 0
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
.LBB4_7:
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long rebuild_palette-.-4     # call rebuild_palette
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_9
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB4_9:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xtheme_refresh_system
    .def xtheme_refresh_system; .scl 2; .type 32; .endef
    .globl xtheme_refresh_system
    .p2align 2
xtheme_refresh_system:
    .seh_proc xtheme_refresh_system
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x83,0x3d ; .long g_settings-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings], 0
    jne .LBB5_6
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x34,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 52], 1
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0x48,0x8d,0x44,0x24,0x38             # lea rax, [rsp + 56]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_Software_Microsoft_Windows_Curre_96986630-.-4 # lea rdx, [rip + W_Software_Microsoft_Windows_Curre_96986630]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB5_4
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x34             # lea rax, [rsp + 52]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_AppsUseLightTheme_8a9fd5aa-.-4 # lea rdx, [rip + W_AppsUseLightTheme_8a9fd5aa]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB5_4
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x83,0x7c,0x24,0x34,0x00             # cmp dword ptr [rsp + 52], 0
    .byte 0x40,0x0f,0x94,0xc6                  # sete sil
.LBB5_4:
    .byte 0x3b,0x35 ; .long g_effective_theme-.-4 # cmp esi, dword ptr [rip + g_effective_theme]
    je .LBB5_6
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long rebuild_palette-.-4     # call rebuild_palette
.LBB5_6:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_8
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB5_8:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xtheme_apply_window(hwnd)
    .def xtheme_apply_window; .scl 2; .type 32; .endef
    .globl xtheme_apply_window
    .p2align 2
xtheme_apply_window:
    .seh_proc xtheme_apply_window
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_7
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x83,0x3d ; .long g_effective_theme-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_effective_theme], 1
    .byte 0x40,0x0f,0x94,0xc7                  # sete dil
    .byte 0x89,0x7c,0x24,0x3c                  # mov dword ptr [rsp + 60], edi
    .byte 0x48,0x8d,0x0d ; .long W_uxtheme_dll_6b38c4d8-.-4 # lea rcx, [rip + W_uxtheme_dll_6b38c4d8]
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_4
    .byte 0xba,0x85,0x00,0x00,0x00             # mov edx, 133
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetProcAddress-.-4 # call qword ptr [rip + __imp_GetProcAddress]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xff,0xd0                            # call rax
.LBB6_4:
    .byte 0x4c,0x8d,0x44,0x24,0x3c             # lea r8, [rsp + 60]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x14,0x00,0x00,0x00             # mov edx, 20
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xff,0x15 ; .long __imp_DwmSetWindowAttribute-.-4 # call qword ptr [rip + __imp_DwmSetWindowAttribute]
    .byte 0x85,0xc0                            # test eax, eax
    jns .LBB6_6
    .byte 0x4c,0x8d,0x44,0x24,0x3c             # lea r8, [rsp + 60]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x13,0x00,0x00,0x00             # mov edx, 19
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xff,0x15 ; .long __imp_DwmSetWindowAttribute-.-4 # call qword ptr [rip + __imp_DwmSetWindowAttribute]
.LBB6_6:
    .byte 0xc7,0x44,0x24,0x30,0x27,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 39
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetWindowPos-.-4 # call qword ptr [rip + __imp_SetWindowPos]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB6_7:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB6_9
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB6_9:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xtheme_style_control(ctrl, kind)
    .def xtheme_style_control; .scl 2; .type 32; .endef
    .globl xtheme_style_control
    .p2align 2
xtheme_style_control:
    .seh_proc xtheme_style_control
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB7_10
    .byte 0x83,0xfa,0x02                       # cmp edx, 2
    je .LBB7_7
    .byte 0x8b,0x05 ; .long g_effective_theme-.-4 # mov eax, dword ptr [rip + g_effective_theme]
    .byte 0x83,0xfa,0x01                       # cmp edx, 1
    je .LBB7_6
    .byte 0x85,0xd2                            # test edx, edx
    jne .LBB7_9
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x48,0x8d,0x05 ; .long W_DarkMode_Explorer_3ac3fa02-.-4 # lea rax, [rip + W_DarkMode_Explorer_3ac3fa02]
    .byte 0x48,0x8d,0x15 ; .long W_Explorer_15032047-.-4 # lea rdx, [rip + W_Explorer_15032047]
    jmp .LBB7_5
.LBB7_10:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_6:
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x48,0x8d,0x05 ; .long W_DarkMode_CFD_4b8302a9-.-4 # lea rax, [rip + W_DarkMode_CFD_4b8302a9]
    .byte 0x48,0x8d,0x15 ; .long W_CFD_19ce2ea2-.-4 # lea rdx, [rip + W_CFD_19ce2ea2]
.LBB7_5:
    .byte 0x48,0x0f,0x44,0xd0                  # cmove rdx, rax
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB7_8
.LBB7_7:
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x49,0x89,0xd0                       # mov r8, rdx
.LBB7_8:
    .byte 0xff,0x15 ; .long __imp_SetWindowTheme-.-4 # call qword ptr [rip + __imp_SetWindowTheme]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB7_9:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_InvalidateRect-.-4 # rex64 jmp qword ptr [rip + __imp_InvalidateRect]
    .seh_endproc

# xtheme_handle_menubar_msg(hwnd, msg, wp, lp, out_res)
    .def xtheme_handle_menubar_msg; .scl 2; .type 32; .endef
    .globl xtheme_handle_menubar_msg
    .p2align 2
xtheme_handle_menubar_msg:
    .seh_proc xtheme_handle_menubar_msg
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
    .byte 0x48,0x81,0xec,0xa0,0x01,0x00,0x00   # sub rsp, 416
    .seh_stackalloc 416
    .seh_endprologue
    # kill: def $edx killed $edx def $rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8b,0xb4,0x24,0x00,0x02,0x00,0x00 # mov r14, qword ptr [rsp + 512]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x98,0x01,0x00,0x00 # mov qword ptr [rsp + 408], rax
    .byte 0x8d,0x82,0x7b,0xff,0xff,0xff        # lea eax, [rdx - 133]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jb .LBB8_6
    .byte 0x81,0xfa,0x92,0x00,0x00,0x00        # cmp edx, 146
    je .LBB8_9
    .byte 0x81,0xfa,0x91,0x00,0x00,0x00        # cmp edx, 145
    jne .LBB8_15
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 48
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    je .LBB8_11
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea r9, [rsp + 144]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xfd,0xff,0xff,0xff             # mov edx, -3
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetMenuBarInfo-.-4 # call qword ptr [rip + __imp_GetMenuBarInfo]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_11
    .byte 0x48,0x8d,0x54,0x24,0x30             # lea rdx, [rsp + 48]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowRect-.-4 # call qword ptr [rip + __imp_GetWindowRect]
    .byte 0x0f,0x10,0x84,0x24,0x94,0x00,0x00,0x00 # movups xmm0, xmmword ptr [rsp + 148]
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x44,0x2b,0x44,0x24,0x34             # sub r8d, dword ptr [rsp + 52]
    .byte 0x2b,0x7c,0x24,0x30                  # sub edi, dword ptr [rsp + 48]
    .byte 0x48,0x8d,0xb4,0x24,0x80,0x00,0x00,0x00 # lea rsi, [rsp + 128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xff,0x15 ; .long __imp_OffsetRect-.-4 # call qword ptr [rip + __imp_OffsetRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+80-.-4 # mov r8, qword ptr [rip + g_theme+80]
    .byte 0x48,0x8b,0x4b,0x08                  # mov rcx, qword ptr [rbx + 8]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    jmp .LBB8_11
.LBB8_6:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    # kill: def $edx killed $edx killed $rdx
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
    .byte 0x49,0x89,0x06                       # mov qword ptr [r14], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 48
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x4c,0x8d,0x8c,0x24,0x90,0x00,0x00,0x00 # lea r9, [rsp + 144]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0xfd,0xff,0xff,0xff             # mov edx, -3
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_GetMenuBarInfo-.-4 # call qword ptr [rip + __imp_GetMenuBarInfo]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_12
    .byte 0x48,0x8d,0x54,0x24,0x30             # lea rdx, [rsp + 48]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowRect-.-4 # call qword ptr [rip + __imp_GetWindowRect]
    .byte 0x0f,0x10,0x84,0x24,0x94,0x00,0x00,0x00 # movups xmm0, xmmword ptr [rsp + 148]
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x44,0x2b,0x44,0x24,0x34             # sub r8d, dword ptr [rsp + 52]
    .byte 0x2b,0x7c,0x24,0x30                  # sub edi, dword ptr [rsp + 48]
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xff,0x15 ; .long __imp_OffsetRect-.-4 # call qword ptr [rip + __imp_OffsetRect]
    .byte 0x8b,0x84,0x24,0x8c,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 140]
    .byte 0x89,0x84,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], eax
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x84,0x24,0x8c,0x00,0x00,0x00   # mov dword ptr [rsp + 140], eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowDC-.-4 # call qword ptr [rip + __imp_GetWindowDC]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_12
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_ReleaseDC-.-4 # call qword ptr [rip + __imp_ReleaseDC]
    jmp .LBB8_12
.LBB8_9:
    .byte 0x4d,0x85,0xc9                       # test r9, r9
    je .LBB8_11
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 384], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x70,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 368], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x60,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 352], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x50,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 336], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 320], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x30,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 304], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x20,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 288], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x00,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 256], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x68             # movups xmmword ptr [rsp + 104], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x58             # movups xmmword ptr [rsp + 88], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x38             # movups xmmword ptr [rsp + 56], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x78,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 120], 0
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x40,0x00,0x00,0x00 # movabs rax, 274877907024
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x8d,0xb4,0x24,0x90,0x00,0x00,0x00 # lea rsi, [rsp + 144]
    .byte 0x48,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], rsi
    .byte 0xc7,0x44,0x24,0x70,0x7f,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 127
    .byte 0x41,0x8b,0x51,0x58                  # mov edx, dword ptr [r9 + 88]
    .byte 0x49,0x8b,0x49,0x40                  # mov rcx, qword ptr [r9 + 64]
    .byte 0x48,0x8d,0x44,0x24,0x30             # lea rax, [rsp + 48]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x4d,0x89,0xcf                       # mov r15, r9
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0x15 ; .long __imp_GetMenuItemInfoW-.-4 # call qword ptr [rip + __imp_GetMenuItemInfoW]
    .byte 0x41,0x8b,0x6f,0x10                  # mov ebp, dword ptr [r15 + 16]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x40,0xf6,0xc5,0x41                  # test bpl, 65
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8d,0x1d ; .long g_theme-.-4   # lea rbx, [rip + g_theme]
    .byte 0xc1,0xe0,0x04                       # shl eax, 4
    .byte 0x4c,0x8b,0x44,0x18,0x50             # mov r8, qword ptr [rax + rbx + 80]
    .byte 0x49,0x8d,0x7f,0x28                  # lea rdi, [r15 + 40]
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x40,0xf6,0xc5,0x86                  # test bpl, -122
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x8b,0x5c,0x83,0x18                  # mov ebx, dword ptr [rbx + 4*rax + 24]
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SelectObject-.-4 # mov r12, qword ptr [rip + __imp_SelectObject]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x81,0xe5,0x00,0x01,0x00,0x00        # and ebp, 256
    .byte 0xc1,0xe5,0x0c                       # shl ebp, 12
    .byte 0x83,0xcd,0x25                       # or ebp, 37
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x49,0x8b,0x4f,0x48                  # mov rcx, qword ptr [r15 + 72]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
.LBB8_11:
    .byte 0x49,0xc7,0x06,0x00,0x00,0x00,0x00   # mov qword ptr [r14], 0
.LBB8_12:
    .byte 0xb0,0x01                            # mov al, 1
.LBB8_13:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 408]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB8_16
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa0,0x01,0x00,0x00   # add rsp, 416
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB8_15:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB8_13
.LBB8_16:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 408]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xtheme_draw_button(dis)
    .def xtheme_draw_button; .scl 2; .type 32; .endef
    .globl xtheme_draw_button
    .p2align 2
xtheme_draw_button:
    .seh_proc xtheme_draw_button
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
    .byte 0x48,0x81,0xec,0x88,0x01,0x00,0x00   # sub rsp, 392
    .seh_stackalloc 392
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x80,0x01,0x00,0x00 # mov qword ptr [rsp + 384], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB9_13
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x83,0x39,0x04                       # cmp dword ptr [rcx], 4
    jne .LBB9_13
    .byte 0x48,0x8b,0x77,0x20                  # mov rsi, qword ptr [rdi + 32]
    .byte 0x0f,0x10,0x47,0x28                  # movups xmm0, xmmword ptr [rdi + 40]
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x44,0x8b,0x67,0x10                  # mov r12d, dword ptr [rdi + 16]
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0xff,0xc8                       # dec rax
    .byte 0x48,0x83,0xf8,0x01                  # cmp rax, 1
    ja .LBB9_6
    .byte 0x4c,0x89,0x64,0x24,0x48             # mov qword ptr [rsp + 72], r12
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x44,0x8b,0x44,0x24,0x70             # mov r8d, dword ptr [rsp + 112]
    .byte 0x4c,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], r8
    .byte 0x8b,0x44,0x24,0x74                  # mov eax, dword ptr [rsp + 116]
    .byte 0x8b,0x4c,0x24,0x7c                  # mov ecx, dword ptr [rsp + 124]
    .byte 0x29,0xc1                            # sub ecx, eax
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0x83,0xc1,0xf1                       # add ecx, -15
    .byte 0xc1,0xe9,0x1f                       # shr ecx, 31
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x83,0xc1,0xf1                       # add ecx, -15
    .byte 0xd1,0xf9                            # sar ecx
    .byte 0x8d,0x1c,0x01                       # lea ebx, [rcx + rax]
    .byte 0x41,0x8d,0x50,0x01                  # lea edx, [r8 + 1]
    .byte 0x89,0x54,0x24,0x40                  # mov dword ptr [rsp + 64], edx
    .byte 0x41,0x8d,0x50,0x10                  # lea edx, [r8 + 16]
    .byte 0x89,0x54,0x24,0x54                  # mov dword ptr [rsp + 84], edx
    .byte 0x49,0x83,0xfe,0x02                  # cmp r14, 2
    .byte 0x8d,0x44,0x01,0x0f                  # lea eax, [rcx + rax + 15]
    .byte 0x89,0x44,0x24,0x50                  # mov dword ptr [rsp + 80], eax
    .byte 0x48,0x8d,0x05 ; .long g_theme+32-.-4 # lea rax, [rip + g_theme+32]
    .byte 0x48,0x8d,0x0d ; .long g_theme+44-.-4 # lea rcx, [rip + g_theme+44]
    .byte 0x48,0x0f,0x44,0xc8                  # cmove rcx, rax
    .byte 0x8b,0x09                            # mov ecx, dword ptr [rcx]
    .byte 0x4c,0x8d,0x3d ; .long g_theme+20-.-4 # lea r15, [rip + g_theme+20]
    .byte 0x4c,0x0f,0x44,0xf8                  # cmove r15, rax
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x45,0x8b,0x07                       # mov r8d, dword ptr [r15]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8b,0x2d ; .long __imp_SelectObject-.-4 # mov rbp, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x8b,0x44,0x24,0x50                  # mov eax, dword ptr [rsp + 80]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x30,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 4
    .byte 0xc7,0x44,0x24,0x28,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x8b,0x54,0x24,0x40                  # mov edx, dword ptr [rsp + 64]
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x41,0x89,0xd8                       # mov r8d, ebx
    .byte 0x44,0x8b,0x4c,0x24,0x54             # mov r9d, dword ptr [rsp + 84]
    .byte 0xff,0x15 ; .long __imp_RoundRect-.-4 # call qword ptr [rip + __imp_RoundRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x48,0x8b,0x2d ; .long __imp_SelectObject-.-4 # mov rbp, qword ptr [rip + __imp_SelectObject]
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x1d ; .long __imp_DeleteObject-.-4 # mov rbx, qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x8b,0x64,0x24,0x58             # mov r12, qword ptr [rsp + 88]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x83,0xfe,0x02                  # cmp r14, 2
    jne .LBB9_5
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0xff,0xff,0xff,0x00        # mov r8d, 16777215
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0xd5                            # call rbp
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8b,0x6c,0x24,0x40             # mov r13, qword ptr [rsp + 64]
    .byte 0x45,0x8d,0x45,0x07                  # lea r8d, [r13 + 7]
    .byte 0x41,0x8d,0x54,0x24,0x04             # lea edx, [r12 + 4]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_MoveToEx-.-4 # call qword ptr [rip + __imp_MoveToEx]
    .byte 0x45,0x8d,0x45,0x0b                  # lea r8d, [r13 + 11]
    .byte 0x41,0x8d,0x54,0x24,0x07             # lea edx, [r12 + 7]
    .byte 0x48,0x8b,0x1d ; .long __imp_LineTo-.-4 # mov rbx, qword ptr [rip + __imp_LineTo]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x41,0x83,0xc5,0x04                  # add r13d, 4
    .byte 0x41,0x8d,0x54,0x24,0x0d             # lea edx, [r12 + 13]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB9_5:
    .byte 0x48,0x8b,0x5c,0x24,0x48             # mov rbx, qword ptr [rsp + 72]
    .byte 0x83,0xe3,0x04                       # and ebx, 4
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x70,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 368], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x60,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 352], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x50,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 336], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 320], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x30,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 304], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x20,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 288], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x00,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 256], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0x48,0x8d,0xbc,0x24,0x80,0x00,0x00,0x00 # lea rdi, [rsp + 128]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x48,0x8d,0x05 ; .long g_theme-.-4   # lea rax, [rip + g_theme]
    .byte 0x8b,0x54,0x03,0x18                  # mov edx, dword ptr [rbx + rax + 24]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x41,0x83,0xc4,0x16                  # add r12d, 22
    .byte 0x44,0x89,0x64,0x24,0x60             # mov dword ptr [rsp + 96], r12d
    .byte 0x48,0x8b,0x44,0x24,0x74             # mov rax, qword ptr [rsp + 116]
    .byte 0x48,0x89,0x44,0x24,0x64             # mov qword ptr [rsp + 100], rax
    .byte 0x8b,0x44,0x24,0x7c                  # mov eax, dword ptr [rsp + 124]
    .byte 0x89,0x44,0x24,0x6c                  # mov dword ptr [rsp + 108], eax
    .byte 0xc7,0x44,0x24,0x20,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 36
    .byte 0x4c,0x8d,0x4c,0x24,0x60             # lea r9, [rsp + 96]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0xd5                            # call rbp
    jmp .LBB9_13
.LBB9_6:
    .byte 0x48,0x8d,0x5c,0x24,0x60             # lea rbx, [rsp + 96]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetCursorPos-.-4 # call qword ptr [rip + __imp_GetCursorPos]
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_ScreenToClient-.-4 # call qword ptr [rip + __imp_ScreenToClient]
    .byte 0x41,0xf6,0xc4,0x04                  # test r12b, 4
    jne .LBB9_7
    .byte 0x48,0x8b,0x54,0x24,0x60             # mov rdx, qword ptr [rsp + 96]
    .byte 0x48,0x8d,0x4c,0x24,0x70             # lea rcx, [rsp + 112]
    .byte 0xff,0x15 ; .long __imp_PtInRect-.-4 # call qword ptr [rip + __imp_PtInRect]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x41,0xf6,0xc4,0x01                  # test r12b, 1
    jne .LBB9_10
.LBB9_11:
    .byte 0x48,0x8d,0x0d ; .long g_theme-.-4   # lea rcx, [rip + g_theme]
    .byte 0x48,0x8d,0x15 ; .long g_theme+40-.-4 # lea rdx, [rip + g_theme+40]
    .byte 0x41,0xf6,0xc4,0x10                  # test r12b, 16
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xb9,0x14,0x00,0x00,0x00        # mov r9d, 20
    .byte 0x4d,0x0f,0x45,0xc8                  # cmovne r9, r8
    .byte 0x4c,0x8d,0x15 ; .long g_theme+8-.-4 # lea r10, [rip + g_theme+8]
    .byte 0xa8,0x01                            # test al, 1
    .byte 0x4c,0x0f,0x45,0xd2                  # cmovne r10, rdx
    .byte 0x45,0x8b,0x32                       # mov r14d, dword ptr [r10]
    .byte 0x4d,0x0f,0x45,0xc8                  # cmovne r9, r8
    .byte 0x45,0x8b,0x3c,0x09                  # mov r15d, dword ptr [r9 + rcx]
    jmp .LBB9_12
.LBB9_7:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x41,0xf6,0xc4,0x01                  # test r12b, 1
    je .LBB9_11
.LBB9_10:
    .byte 0x44,0x8b,0x35 ; .long g_theme+36-.-4 # mov r14d, dword ptr [rip + g_theme+36]
    .byte 0x44,0x8b,0x3d ; .long g_theme+32-.-4 # mov r15d, dword ptr [rip + g_theme+32]
.LBB9_12:
    .byte 0x41,0x83,0xe4,0x04                  # and r12d, 4
    .byte 0x48,0x8d,0x05 ; .long g_theme-.-4   # lea rax, [rip + g_theme]
    .byte 0x41,0x8b,0x44,0x04,0x18             # mov eax, dword ptr [r12 + rax + 24]
    .byte 0x89,0x44,0x24,0x48                  # mov dword ptr [rsp + 72], eax
    .byte 0x8b,0x0d ; .long g_theme-.-4        # mov ecx, dword ptr [rip + g_theme]
    .byte 0x48,0x8b,0x1d ; .long __imp_CreateSolidBrush-.-4 # mov rbx, qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x8d,0x54,0x24,0x70             # lea rdx, [rsp + 112]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x8b,0x2d ; .long __imp_DeleteObject-.-4 # mov rbp, qword ptr [rip + __imp_DeleteObject]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0xd5                            # call rbp
    .byte 0x44,0x89,0xf1                       # mov ecx, r14d
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x89,0xf8                       # mov r8d, r15d
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x8b,0x1d ; .long __imp_SelectObject-.-4 # mov rbx, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x8b,0x44,0x24,0x7c                  # mov eax, dword ptr [rsp + 124]
    .byte 0x44,0x8b,0x4c,0x24,0x78             # mov r9d, dword ptr [rsp + 120]
    .byte 0x8b,0x54,0x24,0x70                  # mov edx, dword ptr [rsp + 112]
    .byte 0x44,0x8b,0x44,0x24,0x74             # mov r8d, dword ptr [rsp + 116]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x30,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 6
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 6
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_RoundRect-.-4 # call qword ptr [rip + __imp_RoundRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0xd5                            # call rbp
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x70,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 368], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x60,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 352], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x50,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 336], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 320], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x30,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 304], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x20,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 288], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x00,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 256], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x48,0x8b,0x4f,0x18                  # mov rcx, qword ptr [rdi + 24]
    .byte 0x48,0x8d,0xbc,0x24,0x80,0x00,0x00,0x00 # lea rdi, [rsp + 128]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x8b,0x54,0x24,0x48                  # mov edx, dword ptr [rsp + 72]
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0xd3                            # call rbx
.LBB9_13:
    .byte 0x48,0x8b,0x84,0x24,0x80,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 384]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB9_15
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x88,0x01,0x00,0x00   # add rsp, 392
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
.LBB9_15:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 384]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xtheme_cleanup
    .def xtheme_cleanup; .scl 2; .type 32; .endef
    .globl xtheme_cleanup
    .p2align 2
xtheme_cleanup:
    .seh_proc xtheme_cleanup
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0xe8 ; .long destroy_brushes-.-4     # call destroy_brushes
    .byte 0x48,0x8b,0x0d ; .long g_theme+112-.-4 # mov rcx, qword ptr [rip + g_theme+112]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB10_2
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+112-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+112], 0
.LBB10_2:
    .byte 0x48,0x8b,0x0d ; .long g_theme+120-.-4 # mov rcx, qword ptr [rip + g_theme+120]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB10_4
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+120-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+120], 0
.LBB10_4:
    .byte 0x48,0x8b,0x0d ; .long g_theme+128-.-4 # mov rcx, qword ptr [rip + g_theme+128]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB10_6
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+128-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+128], 0
.LBB10_6:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# destroy_brushes
    .def destroy_brushes; .scl 3; .type 32; .endef
    .p2align 2
destroy_brushes:
    .seh_proc destroy_brushes
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_theme+56-.-4 # mov rcx, qword ptr [rip + g_theme+56]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_2
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+56-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+56], 0
.LBB11_2:
    .byte 0x48,0x8b,0x0d ; .long g_theme+64-.-4 # mov rcx, qword ptr [rip + g_theme+64]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_4
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+64-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+64], 0
.LBB11_4:
    .byte 0x48,0x8b,0x0d ; .long g_theme+72-.-4 # mov rcx, qword ptr [rip + g_theme+72]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_6
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+72-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+72], 0
.LBB11_6:
    .byte 0x48,0x8b,0x0d ; .long g_theme+80-.-4 # mov rcx, qword ptr [rip + g_theme+80]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_8
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+80-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+80], 0
.LBB11_8:
    .byte 0x48,0x8b,0x0d ; .long g_theme+88-.-4 # mov rcx, qword ptr [rip + g_theme+88]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_10
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+88-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+88], 0
.LBB11_10:
    .byte 0x48,0x8b,0x0d ; .long g_theme+96-.-4 # mov rcx, qword ptr [rip + g_theme+96]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_12
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+96-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+96], 0
.LBB11_12:
    .byte 0x48,0x8b,0x0d ; .long g_theme+104-.-4 # mov rcx, qword ptr [rip + g_theme+104]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_theme+104-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_theme+104], 0
.LBB11_14:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

    .section .rdata,"dr",discard,c_DwmMaxQueuedBuffers
    .globl c_DwmMaxQueuedBuffers
    .p2align 2, 0x0
c_DwmMaxQueuedBuffers:
    .long 8                               # 0x8

    .section .rdata,"dr",discard,c_DwmMaxMonitors
    .globl c_DwmMaxMonitors
    .p2align 2, 0x0
c_DwmMaxMonitors:
    .long 16                              # 0x10

    .section .rdata,"dr",discard,c_DwmMaxAdapters
    .globl c_DwmMaxAdapters
    .p2align 2, 0x0
c_DwmMaxAdapters:
    .long 16                              # 0x10
    .bss
    .globl g_effective_theme
    .p2align 2, 0x0
g_effective_theme:
    .long 0                               # 0x0

    .section .rdata,"dr",discard,W_Software_Microsoft_Windows_Curre_96986630
    .globl W_Software_Microsoft_Windows_Curre_96986630
    .p2align 1, 0x0
W_Software_Microsoft_Windows_Curre_96986630:
    # 'Software\\Microsoft\\Windows\\CurrentVersion\\Themes\\Personalize'
    .short 83,111,102,116,119,97,114,101,92,77,105,99,114,111,115,111
    .short 102,116,92,87,105,110,100,111,119,115,92,67,117,114,114,101
    .short 110,116,86,101,114,115,105,111,110,92,84,104,101,109,101,115
    .short 92,80,101,114,115,111,110,97,108,105,122,101,0

    .section .rdata,"dr",discard,W_AppsUseLightTheme_8a9fd5aa
    .globl W_AppsUseLightTheme_8a9fd5aa
    .p2align 1, 0x0
W_AppsUseLightTheme_8a9fd5aa:
    # 'AppsUseLightTheme'
    .short 65,112,112,115,85,115,101,76,105,103,104,116,84,104,101,109
    .short 101,0
    .bss
    .globl g_theme
    .p2align 4, 0x0
g_theme:
    .zero 136

    .section .rdata,"dr",discard,W_uxtheme_dll_6b38c4d8
    .globl W_uxtheme_dll_6b38c4d8
    .p2align 1, 0x0
W_uxtheme_dll_6b38c4d8:
    # 'uxtheme.dll'
    .short 117,120,116,104,101,109,101,46,100,108,108,0

    .section .rdata,"dr",discard,W_DarkMode_Explorer_3ac3fa02
    .globl W_DarkMode_Explorer_3ac3fa02
    .p2align 1, 0x0
W_DarkMode_Explorer_3ac3fa02:
    # 'DarkMode_Explorer'
    .short 68,97,114,107,77,111,100,101,95,69,120,112,108,111,114,101
    .short 114,0

    .section .rdata,"dr",discard,W_Explorer_15032047
    .globl W_Explorer_15032047
    .p2align 1, 0x0
W_Explorer_15032047:
    # 'Explorer'
    .short 69,120,112,108,111,114,101,114,0

    .section .rdata,"dr",discard,W_DarkMode_CFD_4b8302a9
    .globl W_DarkMode_CFD_4b8302a9
    .p2align 1, 0x0
W_DarkMode_CFD_4b8302a9:
    # 'DarkMode_CFD'
    .short 68,97,114,107,77,111,100,101,95,67,70,68,0

    .section .rdata,"dr",discard,W_CFD_19ce2ea2
    .globl W_CFD_19ce2ea2
    .p2align 1, 0x0
W_CFD_19ce2ea2:
    # 'CFD'
    .short 67,70,68,0

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_Segoe_UI_41019747
    .globl W_Segoe_UI_41019747
    .p2align 1, 0x0
W_Segoe_UI_41019747:
    # 'Segoe UI'
    .short 83,101,103,111,101,32,85,73,0
