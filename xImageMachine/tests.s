# xImageMachine | Windows x64
# Regression suite for the Windows x64 machine edition.
# Instructions are encoded as bytes. Symbols keep branches and addresses relocatable.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "tests.s"

# main
    .def main; .scl 2; .type 32; .endef
    .globl __xmm@0000038e000005f00000005000000078

    .section .rdata,"dr",discard,__xmm@0000038e000005f00000005000000078
    .p2align 4, 0x0
__xmm@0000038e000005f00000005000000078:
    .long 120                             # 0x78
    .long 80                              # 0x50
    .long 1520                            # 0x5f0
    .long 910                             # 0x38e
    .globl __xmm@4061400000000000404d000000000000

    .section .rdata,"dr",discard,__xmm@4061400000000000404d000000000000
    .p2align 4, 0x0
__xmm@4061400000000000404d000000000000:
    .quad 0x404d000000000000              # double 58
    .quad 0x4061400000000000              # double 138
    .globl __xmm@406fe000000000004069000000000000

    .section .rdata,"dr",discard,__xmm@406fe000000000004069000000000000
    .p2align 4, 0x0
__xmm@406fe000000000004069000000000000:
    .quad 0x4069000000000000              # double 200
    .quad 0x406fe00000000000              # double 255
    .globl __xmm@0000000000ffffff0000001e00000008

    .section .rdata,"dr",discard,__xmm@0000000000ffffff0000001e00000008
    .p2align 4, 0x0
__xmm@0000000000ffffff0000001e00000008:
    .long 8                               # 0x8
    .long 30                              # 0x1e
    .long 16777215                        # 0xffffff
    .long 0                               # 0x0
    .globl __xmm@0021746e656d6d6f63204745504a2073

    .section .rdata,"dr",discard,__xmm@0021746e656d6d6f63204745504a2073
    .p2align 4, 0x0
__xmm@0021746e656d6d6f63204745504a2073:
    .byte 115                             # 0x73
    .byte 32                              # 0x20
    .byte 74                              # 0x4a
    .byte 80                              # 0x50
    .byte 69                              # 0x45
    .byte 71                              # 0x47
    .byte 32                              # 0x20
    .byte 99                              # 0x63
    .byte 111                             # 0x6f
    .byte 109                             # 0x6d
    .byte 109                             # 0x6d
    .byte 101                             # 0x65
    .byte 110                             # 0x6e
    .byte 116                             # 0x74
    .byte 33                              # 0x21
    .byte 0                               # 0x0
    .globl __xmm@6f63204745504a207373656c73736f4c

    .section .rdata,"dr",discard,__xmm@6f63204745504a207373656c73736f4c
    .p2align 4, 0x0
__xmm@6f63204745504a207373656c73736f4c:
    .byte 76                              # 0x4c
    .byte 111                             # 0x6f
    .byte 115                             # 0x73
    .byte 115                             # 0x73
    .byte 108                             # 0x6c
    .byte 101                             # 0x65
    .byte 115                             # 0x73
    .byte 115                             # 0x73
    .byte 32                              # 0x20
    .byte 74                              # 0x4a
    .byte 80                              # 0x50
    .byte 69                              # 0x45
    .byte 71                              # 0x47
    .byte 32                              # 0x20
    .byte 99                              # 0x63
    .byte 111                             # 0x6f
    .globl __xmm@00000003000000020000000100000000

    .section .rdata,"dr",discard,__xmm@00000003000000020000000100000000
    .p2align 4, 0x0
__xmm@00000003000000020000000100000000:
    .long 0                               # 0x0
    .long 1                               # 0x1
    .long 2                               # 0x2
    .long 3                               # 0x3
    .globl __xmm@00010003000100030001000300010003

    .section .rdata,"dr",discard,__xmm@00010003000100030001000300010003
    .p2align 4, 0x0
__xmm@00010003000100030001000300010003:
    .long 65539                           # 0x10003
    .long 65539                           # 0x10003
    .long 65539                           # 0x10003
    .long 65539                           # 0x10003
    .globl __xmm@0004000c0004000c0004000c0004000c

    .section .rdata,"dr",discard,__xmm@0004000c0004000c0004000c0004000c
    .p2align 4, 0x0
__xmm@0004000c0004000c0004000c0004000c:
    .long 262156                          # 0x4000c
    .long 262156                          # 0x4000c
    .long 262156                          # 0x4000c
    .long 262156                          # 0x4000c
    .globl __xmm@ff000000ff000000ff000000ff000000

    .section .rdata,"dr",discard,__xmm@ff000000ff000000ff000000ff000000
    .p2align 4, 0x0
__xmm@ff000000ff000000ff000000ff000000:
    .long 4278190080                      # 0xff000000
    .long 4278190080                      # 0xff000000
    .long 4278190080                      # 0xff000000
    .long 4278190080                      # 0xff000000
    .globl __xmm@00ffffff00ffffff00ffffff00ffffff

    .section .rdata,"dr",discard,__xmm@00ffffff00ffffff00ffffff00ffffff
    .p2align 4, 0x0
__xmm@00ffffff00ffffff00ffffff00ffffff:
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .long 16777215                        # 0xffffff
    .globl __xmm@00000008000000080000000800000008

    .section .rdata,"dr",discard,__xmm@00000008000000080000000800000008
    .p2align 4, 0x0
__xmm@00000008000000080000000800000008:
    .long 8                               # 0x8
    .long 8                               # 0x8
    .long 8                               # 0x8
    .long 8                               # 0x8
    .globl __xmm@00000001000000020000000300000004

    .section .rdata,"dr",discard,__xmm@00000001000000020000000300000004
    .p2align 4, 0x0
__xmm@00000001000000020000000300000004:
    .long 4                               # 0x4
    .long 3                               # 0x3
    .long 2                               # 0x2
    .long 1                               # 0x1
    .globl __xmm@80000000800000008000000080000000

    .section .rdata,"dr",discard,__xmm@80000000800000008000000080000000
    .p2align 4, 0x0
__xmm@80000000800000008000000080000000:
    .long 2147483648                      # 0x80000000
    .long 2147483648                      # 0x80000000
    .long 2147483648                      # 0x80000000
    .long 2147483648                      # 0x80000000
    .globl __xmm@00000320000002580000000200000002

    .section .rdata,"dr",discard,__xmm@00000320000002580000000200000002
    .p2align 4, 0x0
__xmm@00000320000002580000000200000002:
    .long 2                               # 0x2
    .long 2                               # 0x2
    .long 600                             # 0x258
    .long 800                             # 0x320
    .globl __xmm@0014141400ffffff000000100000001e

    .section .rdata,"dr",discard,__xmm@0014141400ffffff000000100000001e
    .p2align 4, 0x0
__xmm@0014141400ffffff000000100000001e:
    .long 30                              # 0x1e
    .long 16                              # 0x10
    .long 16777215                        # 0xffffff
    .long 1315860                         # 0x141414
    .globl __xmm@0070697a2e3436782d6e69772d342e33

    .section .rdata,"dr",discard,__xmm@0070697a2e3436782d6e69772d342e33
    .p2align 4, 0x0
__xmm@0070697a2e3436782d6e69772d342e33:
    .byte 51                              # 0x33
    .byte 46                              # 0x2e
    .byte 52                              # 0x34
    .byte 45                              # 0x2d
    .byte 119                             # 0x77
    .byte 105                             # 0x69
    .byte 110                             # 0x6e
    .byte 45                              # 0x2d
    .byte 120                             # 0x78
    .byte 54                              # 0x36
    .byte 52                              # 0x34
    .byte 46                              # 0x2e
    .byte 122                             # 0x7a
    .byte 105                             # 0x69
    .byte 112                             # 0x70
    .byte 0                               # 0x0
    .globl __xmm@2e322d656e696863614d6567616d4978

    .section .rdata,"dr",discard,__xmm@2e322d656e696863614d6567616d4978
    .p2align 4, 0x0
__xmm@2e322d656e696863614d6567616d4978:
    .byte 120                             # 0x78
    .byte 73                              # 0x49
    .byte 109                             # 0x6d
    .byte 97                              # 0x61
    .byte 103                             # 0x67
    .byte 101                             # 0x65
    .byte 77                              # 0x4d
    .byte 97                              # 0x61
    .byte 99                              # 0x63
    .byte 104                             # 0x68
    .byte 105                             # 0x69
    .byte 110                             # 0x6e
    .byte 101                             # 0x65
    .byte 45                              # 0x2d
    .byte 50                              # 0x32
    .byte 46                              # 0x2e
    .globl __xmm@006578652e342e332e322d7075746553

    .section .rdata,"dr",discard,__xmm@006578652e342e332e322d7075746553
    .p2align 4, 0x0
__xmm@006578652e342e332e322d7075746553:
    .byte 83                              # 0x53
    .byte 101                             # 0x65
    .byte 116                             # 0x74
    .byte 117                             # 0x75
    .byte 112                             # 0x70
    .byte 45                              # 0x2d
    .byte 50                              # 0x32
    .byte 46                              # 0x2e
    .byte 51                              # 0x33
    .byte 46                              # 0x2e
    .byte 52                              # 0x34
    .byte 46                              # 0x2e
    .byte 101                             # 0x65
    .byte 120                             # 0x78
    .byte 101                             # 0x65
    .byte 0                               # 0x0
    .globl __xmm@65532d656e696863614d6567616d4978

    .section .rdata,"dr",discard,__xmm@65532d656e696863614d6567616d4978
    .p2align 4, 0x0
__xmm@65532d656e696863614d6567616d4978:
    .byte 120                             # 0x78
    .byte 73                              # 0x49
    .byte 109                             # 0x6d
    .byte 97                              # 0x61
    .byte 103                             # 0x67
    .byte 101                             # 0x65
    .byte 77                              # 0x4d
    .byte 97                              # 0x61
    .byte 99                              # 0x63
    .byte 104                             # 0x68
    .byte 105                             # 0x69
    .byte 110                             # 0x6e
    .byte 101                             # 0x65
    .byte 45                              # 0x2d
    .byte 83                              # 0x53
    .byte 101                             # 0x65
    .text
    .globl main
    .p2align 4
main:
    .seh_proc main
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
    .byte 0xb8,0xb8,0x9f,0x01,0x00             # mov eax, 106424
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 106424
    .byte 0x66,0x0f,0x7f,0xbc,0x24,0xa0,0x9f,0x01,0x00 # movdqa xmmword ptr [rsp + 106400], xmm7
    .seh_savexmm xmm7, 106400
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x9f,0x01,0x00 # movaps xmmword ptr [rsp + 106384], xmm6
    .seh_savexmm xmm6, 106384
    .seh_endprologue
    .byte 0x48,0x89,0x54,0x24,0x60             # mov qword ptr [rsp + 96], rdx
    .byte 0x89,0x4c,0x24,0x5c                  # mov dword ptr [rsp + 92], ecx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x9f,0x01,0x00 # mov qword ptr [rsp + 106376], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_CoInitializeEx-.-4 # call qword ptr [rip + __imp_CoInitializeEx]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0xff,0x15 ; .long __imp_GetTickCount-.-4 # call qword ptr [rip + __imp_GetTickCount]
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_sxImageMachine_CTest_u_d75dcb7c-.-4 # lea r9, [rip + W_sxImageMachine_CTest_u_d75dcb7c]
    .byte 0x48,0x8d,0xb4,0x24,0x58,0xcf,0x00,0x00 # lea rsi, [rsp + 53080]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CreateDirectoryW-.-4 # call qword ptr [rip + __imp_CreateDirectoryW]
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x8f,0x00,0x00 # lea rcx, [rsp + 36632]
    .byte 0xe8 ; .long xsettings_init_defaults-.-4 # call xsettings_init_defaults
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x83,0xbc,0x24,0x18,0x8f,0x00,0x00,0x00 # cmp dword ptr [rsp + 36632], 0
    .byte 0x0f,0x84 ; .long .LBB0_2-.-4         # je .LBB0_2
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Default_theme_must_be_Follow_Sys_cf470c8e-.-4 # lea rcx, [rip + A_Default_theme_must_be_Follow_Sys_cf470c8e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa1,0x00,0x00,0x00        # mov r9d, 161
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_2:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x80,0xbc,0x24,0x1c,0x8f,0x00,0x00,0x00 # cmp byte ptr [rsp + 36636], 0
    .byte 0x0f,0x85 ; .long .LBB0_4-.-4         # jne .LBB0_4
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Auto_update_should_default_to_en_0c0e216b-.-4 # lea rcx, [rip + A_Auto_update_should_default_to_en_0c0e216b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa2,0x00,0x00,0x00        # mov r9d, 162
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_4:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x83,0xbc,0x24,0x20,0x90,0x00,0x00,0x18 # cmp dword ptr [rsp + 36896], 24
    .byte 0x0f,0x84 ; .long .LBB0_6-.-4         # je .LBB0_6
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Auto_update_interval_should_defa_3addfe51-.-4 # lea rcx, [rip + A_Auto_update_interval_should_defa_3addfe51]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa3,0x00,0x00,0x00        # mov r9d, 163
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_6:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x80,0xbc,0x24,0x66,0x92,0x00,0x00,0x00 # cmp byte ptr [rsp + 37478], 0
    .byte 0x0f,0x85 ; .long .LBB0_8-.-4         # jne .LBB0_8
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Esc_key_to_exit_should_default_t_d5683a19-.-4 # lea rcx, [rip + A_Esc_key_to_exit_should_default_t_d5683a19]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa4,0x00,0x00,0x00        # mov r9d, 164
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_8:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x48,0x8d,0x8c,0x24,0x1e,0x8f,0x00,0x00 # lea rcx, [rsp + 36638]
    .byte 0x48,0x8d,0x15 ; .long W_bommerts_c3d93f83-.-4 # lea rdx, [rip + W_bommerts_c3d93f83]
    .byte 0xe8 ; .long wcscmp-.-4              # call wcscmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_10-.-4        # je .LBB0_10
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_GitHub_owner_is_bommerts_0ae3287c-.-4 # lea rcx, [rip + A_GitHub_owner_is_bommerts_0ae3287c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa5,0x00,0x00,0x00        # mov r9d, 165
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_10:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0x48,0x8d,0x8c,0x24,0x9e,0x8f,0x00,0x00 # lea rcx, [rsp + 36766]
    .byte 0x48,0x8d,0x15 ; .long W_xImage_df4c79df-.-4 # lea rdx, [rip + W_xImage_df4c79df]
    .byte 0xe8 ; .long wcscmp-.-4              # call wcscmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_12-.-4        # je .LBB0_12
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_GitHub_repo_is_xImage_557ffdd7-.-4 # lea rcx, [rip + A_GitHub_repo_is_xImage_557ffdd7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa6,0x00,0x00,0x00        # mov r9d, 166
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x35 ; .long g_tests_run-.-4    # mov esi, dword ptr [rip + g_tests_run]
.LBB0_12:
    .byte 0xff,0xc6                            # inc esi
    .byte 0x89,0x35 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], esi
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long xtheme_resolve-.-4      # call xtheme_resolve
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_14-.-4        # je .LBB0_14
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Light_theme_resolves_to_Light_cc2a6969-.-4 # lea rcx, [rip + A_Light_theme_resolves_to_Light_cc2a6969]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa9,0x00,0x00,0x00        # mov r9d, 169
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_14:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long xtheme_resolve-.-4      # call xtheme_resolve
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x0f,0x84 ; .long .LBB0_16-.-4        # je .LBB0_16
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Dark_theme_resolves_to_Dark_17599f97-.-4 # lea rcx, [rip + A_Dark_theme_resolves_to_Dark_17599f97]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xaa,0x00,0x00,0x00        # mov r9d, 170
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_16:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long xtheme_init-.-4         # call xtheme_init
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0x3d ; .long g_effective_theme-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_effective_theme], 1
    .byte 0x0f,0x84 ; .long .LBB0_18-.-4        # je .LBB0_18
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Switch_to_Dark_updates_effective_2d0e6428-.-4 # lea rcx, [rip + A_Switch_to_Dark_updates_effective_2d0e6428]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xad,0x00,0x00,0x00        # mov r9d, 173
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_18:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0x3d ; .long g_effective_theme-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_effective_theme], 0
    .byte 0x0f,0x84 ; .long .LBB0_20-.-4        # je .LBB0_20
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Switch_to_Light_updates_effectiv_da5152a3-.-4 # lea rcx, [rip + A_Switch_to_Light_updates_effectiv_da5152a3]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xaf,0x00,0x00,0x00        # mov r9d, 175
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_20:
    .byte 0xe8 ; .long xtheme_cleanup-.-4      # call xtheme_cleanup
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x8f,0x00,0x00 # lea rcx, [rsp + 36632]
    .byte 0x48,0x8d,0xb4,0x24,0x58,0xcf,0x00,0x00 # lea rsi, [rsp + 53080]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xsettings_set_portable-.-4 # call xsettings_set_portable
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsettings_detect_portable-.-4 # call xsettings_detect_portable
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_22-.-4        # jne .LBB0_22
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Portable_marker_created_d7f46d5c-.-4 # lea rcx, [rip + A_Portable_marker_created_d7f46d5c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb4,0x00,0x00,0x00        # mov r9d, 180
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_22:
    .byte 0x48,0x8d,0xb4,0x24,0x10,0x8d,0x00,0x00 # lea rsi, [rsp + 36112]
    .byte 0x48,0x8d,0x9c,0x24,0x58,0xcf,0x00,0x00 # lea rbx, [rsp + 53080]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long xsettings_get_data_dir-.-4 # call xsettings_get_data_dir
    .byte 0xc7,0x84,0x24,0x18,0x8f,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 36632], 2
    .byte 0xc6,0x84,0x24,0x66,0x92,0x00,0x00,0x00 # mov byte ptr [rsp + 37478], 0
    .byte 0xc7,0x84,0x24,0x20,0x90,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 36896], 0
    .byte 0x48,0xc7,0x84,0x24,0x28,0x90,0x00,0x00,0x7b,0xf1,0x53,0x65 # mov qword ptr [rsp + 36904], 1700000123
    .byte 0xc6,0x84,0x24,0x40,0xcf,0x00,0x00,0x01 # mov byte ptr [rsp + 53056], 1
    .byte 0x0f,0x28,0x05 ; .long __xmm@0000038e000005f00000005000000078-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@0000038e000005f00000005000000078]
    .byte 0x0f,0x11,0x84,0x24,0x44,0xcf,0x00,0x00 # movups xmmword ptr [rsp + 53060], xmm0
    .byte 0xc6,0x84,0x24,0x54,0xcf,0x00,0x00,0x01 # mov byte ptr [rsp + 53076], 1
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x8f,0x00,0x00 # lea rcx, [rsp + 36632]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0x4c,0x00,0x00 # lea rcx, [rsp + 19664]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_load-.-4      # call xsettings_load
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x83,0xbc,0x24,0xd0,0x4c,0x00,0x00,0x02 # cmp dword ptr [rsp + 19664], 2
    .byte 0x0f,0x84 ; .long .LBB0_24-.-4        # je .LBB0_24
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_theme_reloaded_cleanly_14f551a2-.-4 # lea rcx, [rip + A_Persisted_theme_reloaded_cleanly_14f551a2]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc0,0x00,0x00,0x00        # mov r9d, 192
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_24:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x80,0xbc,0x24,0x1e,0x50,0x00,0x00,0x00 # cmp byte ptr [rsp + 20510], 0
    .byte 0x0f,0x84 ; .long .LBB0_26-.-4        # je .LBB0_26
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_esc_to_exit_false_relo_bad06d7a-.-4 # lea rcx, [rip + A_Persisted_esc_to_exit_false_relo_bad06d7a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc1,0x00,0x00,0x00        # mov r9d, 193
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_26:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x83,0xbc,0x24,0xd8,0x4d,0x00,0x00,0x00 # cmp dword ptr [rsp + 19928], 0
    .byte 0x0f,0x84 ; .long .LBB0_28-.-4        # je .LBB0_28
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_interval_0_Every_Launc_6e6afef0-.-4 # lea rcx, [rip + A_Persisted_interval_0_Every_Launc_6e6afef0]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc2,0x00,0x00,0x00        # mov r9d, 194
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_28:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x81,0xbc,0x24,0xe0,0x4d,0x00,0x00,0x7b,0xf1,0x53,0x65 # cmp qword ptr [rsp + 19936], 1700000123
    .byte 0x0f,0x84 ; .long .LBB0_30-.-4        # je .LBB0_30
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_last_update_check_unix_7c0e4ed3-.-4 # lea rcx, [rip + A_Persisted_last_update_check_unix_7c0e4ed3]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc3,0x00,0x00,0x00        # mov r9d, 195
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_30:
    .byte 0xc7,0x84,0x24,0x20,0x90,0x00,0x00,0xa8,0x00,0x00,0x00 # mov dword ptr [rsp + 36896], 168
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x8f,0x00,0x00 # lea rcx, [rsp + 36632]
    .byte 0x48,0x8d,0xb4,0x24,0x10,0x8d,0x00,0x00 # lea rsi, [rsp + 36112]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0x4c,0x00,0x00 # lea rcx, [rsp + 19664]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_load-.-4      # call xsettings_load
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x81,0xbc,0x24,0xd8,0x4d,0x00,0x00,0xa8,0x00,0x00,0x00 # cmp dword ptr [rsp + 19928], 168
    .byte 0x0f,0x84 ; .long .LBB0_32-.-4        # je .LBB0_32
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_weekly_interval_168h_r_a98120b7-.-4 # lea rcx, [rip + A_Persisted_weekly_interval_168h_r_a98120b7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc7,0x00,0x00,0x00        # mov r9d, 199
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_32:
    .byte 0xc7,0x84,0x24,0x20,0x90,0x00,0x00,0xfb,0xff,0xff,0xff # mov dword ptr [rsp + 36896], -5
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x8f,0x00,0x00 # lea rcx, [rsp + 36632]
    .byte 0x48,0x8d,0xb4,0x24,0x10,0x8d,0x00,0x00 # lea rsi, [rsp + 36112]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0x4c,0x00,0x00 # lea rcx, [rsp + 19664]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_load-.-4      # call xsettings_load
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x83,0xbc,0x24,0xd8,0x4d,0x00,0x00,0x18 # cmp dword ptr [rsp + 19928], 24
    .byte 0x0f,0x84 ; .long .LBB0_34-.-4        # je .LBB0_34
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Negative_update_interval_falls_b_ea789d9a-.-4 # lea rcx, [rip + A_Negative_update_interval_falls_b_ea789d9a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xcb,0x00,0x00,0x00        # mov r9d, 203
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_34:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0xf3,0x0f,0x6f,0x84,0x24,0xfc,0x8c,0x00,0x00 # movdqu xmm0, xmmword ptr [rsp + 36092]
    .byte 0x66,0x0f,0x76,0x05 ; .long __xmm@0000038e000005f00000005000000078-.-4 # pcmpeqd xmm0, xmmword ptr [rip + __xmm@0000038e000005f00000005000000078]
    .byte 0x0f,0x50,0xc0                       # movmskps eax, xmm0
    .byte 0x83,0xf0,0x0f                       # xor eax, 15
    .byte 0x0f,0x85 ; .long .LBB0_37-.-4        # jne .LBB0_37
    .byte 0x80,0xbc,0x24,0xf8,0x8c,0x00,0x00,0x00 # cmp byte ptr [rsp + 36088], 0
    .byte 0x0f,0x84 ; .long .LBB0_37-.-4        # je .LBB0_37
    .byte 0x80,0xbc,0x24,0x0c,0x8d,0x00,0x00,0x00 # cmp byte ptr [rsp + 36108], 0
    .byte 0x0f,0x85 ; .long .LBB0_38-.-4        # jne .LBB0_38
.LBB0_37:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Persisted_window_size_position_a_405cb39c-.-4 # lea rcx, [rip + A_Persisted_window_size_position_a_405cb39c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xce,0x00,0x00,0x00        # mov r9d, 206
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_38:
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_a_jpg_80cc9bad-.-4 # lea r9, [rip + W_s_a_jpg_80cc9bad]
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_b_jpg_9f5609cc-.-4 # lea r9, [rip + W_s_b_jpg_9f5609cc]
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x48,0x00,0x00 # lea rcx, [rsp + 18624]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xImage_meta_db_ed9aec16-.-4 # lea r9, [rip + W_s_xImage_meta_db_ed9aec16]
    .byte 0x48,0x8d,0xb4,0x24,0xb8,0x46,0x00,0x00 # lea rsi, [rsp + 18104]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_40-.-4       # je .LBB0_40
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0xbc,0x24,0xa0,0x5b,0x01,0x00 # lea rdi, [rsp + 88992]
    .byte 0x41,0xb8,0x14,0x02,0x00,0x00        # mov r8d, 532
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x4a,0x00,0x00 # lea r8, [rsp + 19144]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc6,0x84,0x24,0xa8,0x5d,0x01,0x00,0x01 # mov byte ptr [rsp + 89512], 1
    .byte 0x48,0xb8,0x03,0x00,0x00,0x00,0x09,0x00,0x00,0x00 # movabs rax, 38654705667
    .byte 0x48,0x89,0x84,0x24,0xac,0x5d,0x01,0x00 # mov qword ptr [rsp + 89516], rax
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.header-.-4 # lea rcx, [rip + .L__const.main.header]
    .byte 0xba,0x0c,0x00,0x00,0x00             # mov edx, 12
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xba,0x14,0x02,0x00,0x00             # mov edx, 532
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_40:
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x8d,0x00,0x00 # lea rcx, [rsp + 36112]
    .byte 0xe8 ; .long xdb_init-.-4            # call xdb_init
    .byte 0xc6,0x84,0x24,0x73,0x01,0x00,0x00,0x00 # mov byte ptr [rsp + 371], 0
    .byte 0xc7,0x84,0x24,0x6c,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 364], 0
    .byte 0xc7,0x84,0x24,0x68,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 360], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x01 # cmp byte ptr [rsp + 371], 1
    .byte 0x0f,0x85 ; .long .LBB0_43-.-4        # jne .LBB0_43
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x03 # cmp dword ptr [rsp + 364], 3
    .byte 0x0f,0x85 ; .long .LBB0_43-.-4        # jne .LBB0_43
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x09 # cmp dword ptr [rsp + 360], 9
    .byte 0x0f,0x84 ; .long .LBB0_44-.-4        # je .LBB0_44
.LBB0_43:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Imports_existing_tags_ratings_an_b87052ca-.-4 # lea rcx, [rip + A_Imports_existing_tags_ratings_an_b87052ca]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xe3,0x00,0x00,0x00        # mov r9d, 227
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_44:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0xe8 ; .long xdb_begin-.-4           # call xdb_begin
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_47-.-4        # je .LBB0_47
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_47-.-4        # je .LBB0_47
    .byte 0xe8 ; .long xdb_end-.-4             # call xdb_end
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_48-.-4        # jne .LBB0_48
.LBB0_47:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Rating_only_change_commits_cb8179b7-.-4 # lea rcx, [rip + A_Rating_only_change_commits_cb8179b7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xe5,0x00,0x00,0x00        # mov r9d, 229
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_48:
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x01 # cmp byte ptr [rsp + 371], 1
    .byte 0x0f,0x85 ; .long .LBB0_51-.-4        # jne .LBB0_51
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x04 # cmp dword ptr [rsp + 364], 4
    .byte 0x0f,0x85 ; .long .LBB0_51-.-4        # jne .LBB0_51
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x09 # cmp dword ptr [rsp + 360], 9
    .byte 0x0f,0x84 ; .long .LBB0_52-.-4        # je .LBB0_52
.LBB0_51:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_DB_persists_tag_rating_custom_or_ec3f2ddd-.-4 # lea rcx, [rip + A_DB_persists_tag_rating_custom_or_ec3f2ddd]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xe7,0x00,0x00,0x00        # mov r9d, 231
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_52:
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x48,0x00,0x00 # lea rsi, [rsp + 18624]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x01 # cmp byte ptr [rsp + 371], 1
    .byte 0x0f,0x85 ; .long .LBB0_55-.-4        # jne .LBB0_55
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x04 # cmp dword ptr [rsp + 364], 4
    .byte 0x0f,0x85 ; .long .LBB0_55-.-4        # jne .LBB0_55
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x09 # cmp dword ptr [rsp + 360], 9
    .byte 0x0f,0x84 ; .long .LBB0_56-.-4        # je .LBB0_56
.LBB0_55:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_DB_tracks_renamed_file_entry_6d56d774-.-4 # lea rcx, [rip + A_DB_tracks_renamed_file_entry_6d56d774]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xea,0x00,0x00,0x00        # mov r9d, 234
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_56:
    .byte 0xe8 ; .long xdb_shutdown-.-4        # call xdb_shutdown
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x8d,0x00,0x00 # lea rcx, [rsp + 36112]
    .byte 0xe8 ; .long xdb_init-.-4            # call xdb_init
    .byte 0x48,0x8d,0x8c,0x24,0xc8,0x4a,0x00,0x00 # lea rcx, [rsp + 19144]
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 371], 0
    .byte 0x0f,0x85 ; .long .LBB0_59-.-4        # jne .LBB0_59
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x00 # cmp dword ptr [rsp + 364], 0
    .byte 0x0f,0x85 ; .long .LBB0_59-.-4        # jne .LBB0_59
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x00 # cmp dword ptr [rsp + 360], 0
    .byte 0x0f,0x84 ; .long .LBB0_60-.-4        # je .LBB0_60
.LBB0_59:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Reopening_does_not_reimport_old__d5b85545-.-4 # lea rcx, [rip + A_Reopening_does_not_reimport_old__d5b85545]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xee,0x00,0x00,0x00        # mov r9d, 238
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_60:
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x48,0x00,0x00 # lea rcx, [rsp + 18624]
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x01 # cmp byte ptr [rsp + 371], 1
    .byte 0x0f,0x85 ; .long .LBB0_63-.-4        # jne .LBB0_63
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x04 # cmp dword ptr [rsp + 364], 4
    .byte 0x0f,0x85 ; .long .LBB0_63-.-4        # jne .LBB0_63
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x09 # cmp dword ptr [rsp + 360], 9
    .byte 0x0f,0x84 ; .long .LBB0_64-.-4        # je .LBB0_64
.LBB0_63:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_New_metadata_survives_reopening_05e8b383-.-4 # lea rcx, [rip + A_New_metadata_survives_reopening_05e8b383]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xf0,0x00,0x00,0x00        # mov r9d, 240
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_64:
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x48,0x00,0x00 # lea rsi, [rsp + 18624]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xdb_remove-.-4          # call xdb_remove
    .byte 0x48,0x8d,0x94,0x24,0x73,0x01,0x00,0x00 # lea rdx, [rsp + 371]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x01,0x00,0x00 # lea r9, [rsp + 360]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x73,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 371], 0
    .byte 0x0f,0x85 ; .long .LBB0_67-.-4        # jne .LBB0_67
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x00 # cmp dword ptr [rsp + 364], 0
    .byte 0x0f,0x85 ; .long .LBB0_67-.-4        # jne .LBB0_67
    .byte 0x83,0xbc,0x24,0x68,0x01,0x00,0x00,0x00 # cmp dword ptr [rsp + 360], 0
    .byte 0x0f,0x84 ; .long .LBB0_68-.-4        # je .LBB0_68
.LBB0_67:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Deleted_image_metadata_is_remove_9397bc76-.-4 # lea rcx, [rip + A_Deleted_image_metadata_is_remove_9397bc76]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xf3,0x00,0x00,0x00        # mov r9d, 243
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_68:
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_1_jpg_06400957-.-4 # lea r9, [rip + W_s_1_jpg_06400957]
    .byte 0x48,0x8d,0xb4,0x24,0xb0,0x44,0x00,0x00 # lea rsi, [rsp + 17584]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_2_jpg_69973d86-.-4 # lea r9, [rip + W_s_2_jpg_69973d86]
    .byte 0x48,0x8d,0xbc,0x24,0xa8,0x42,0x00,0x00 # lea rdi, [rsp + 17064]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xbc,0x24,0x98,0x42,0x00,0x00 # mov qword ptr [rsp + 17048], rdi
    .byte 0x48,0x89,0xb4,0x24,0xa0,0x42,0x00,0x00 # mov qword ptr [rsp + 17056], rsi
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_70-.-4        # je .LBB0_70
    .byte 0xb9,0x61,0x00,0x00,0x00             # mov ecx, 97
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fputc-.-4               # call fputc
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_70:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17048]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x03,0x00,0x00,0x00        # mov r8d, 3
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_set_meta-.-4        # call xdb_set_meta
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17056]
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_72-.-4        # je .LBB0_72
    .byte 0xb9,0x62,0x00,0x00,0x00             # mov ecx, 98
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fputc-.-4               # call fputc
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_72:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17056]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_set_meta-.-4        # call xdb_set_meta
    .byte 0x48,0x8d,0xb4,0x24,0x8c,0x40,0x00,0x00 # lea rsi, [rsp + 16524]
    .byte 0x41,0xb8,0x0c,0x02,0x00,0x00        # mov r8d, 524
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0x05 ; .long W_symbol_476bb091-.-4 # lea r8, [rip + W_symbol_476bb091]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc7,0x84,0x24,0x8c,0x41,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 16780], 1
    .byte 0xc7,0x84,0x24,0x64,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 356], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x42,0x00,0x00 # lea rcx, [rsp + 17048]
    .byte 0x4c,0x8d,0x8c,0x24,0x64,0x01,0x00,0x00 # lea r9, [rsp + 356]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xbatch_rename-.-4       # call xbatch_rename
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x0f,0x85 ; .long .LBB0_74-.-4        # jne .LBB0_74
    .byte 0x83,0xbc,0x24,0x64,0x01,0x00,0x00,0x00 # cmp dword ptr [rsp + 356], 0
    .byte 0x0f,0x84 ; .long .LBB0_75-.-4        # je .LBB0_75
.LBB0_74:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Batch_renames_can_swap_names_33dc4a06-.-4 # lea rcx, [rip + A_Batch_renames_can_swap_names_33dc4a06]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x01,0x01,0x00,0x00        # mov r9d, 257
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_75:
    .byte 0x4c,0x8d,0x05 ; .long W_conflict_a2516d08-.-4 # lea r8, [rip + W_conflict_a2516d08]
    .byte 0x48,0x8d,0xb4,0x24,0x8c,0x40,0x00,0x00 # lea rsi, [rsp + 16524]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x42,0x00,0x00 # lea rcx, [rsp + 17048]
    .byte 0x4c,0x8d,0x8c,0x24,0x64,0x01,0x00,0x00 # lea r9, [rsp + 356]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xbatch_rename-.-4       # call xbatch_rename
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_77-.-4        # jne .LBB0_77
    .byte 0x83,0xbc,0x24,0x64,0x01,0x00,0x00,0x02 # cmp dword ptr [rsp + 356], 2
    .byte 0x0f,0x84 ; .long .LBB0_78-.-4        # je .LBB0_78
.LBB0_77:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Duplicate_destinations_cancel_th_26164bce-.-4 # lea rcx, [rip + A_Duplicate_destinations_cancel_th_26164bce]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x03,0x01,0x00,0x00        # mov r9d, 259
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_78:
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17048]
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x8c,0x24,0x98,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17048]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x84 ; .long .LBB0_83-.-4        # je .LBB0_83
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fgetc-.-4               # call fgetc
    .byte 0x83,0xf8,0x62                       # cmp eax, 98
    .byte 0x0f,0x85 ; .long .LBB0_81-.-4        # jne .LBB0_81
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x04 # cmp dword ptr [rsp + 364], 4
    .byte 0x0f,0x84 ; .long .LBB0_82-.-4        # je .LBB0_82
.LBB0_81:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Both_contents_and_ratings_surviv_f609a723-.-4 # lea rcx, [rip + A_Both_contents_and_ratings_surviv_f609a723]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x01,0x00,0x00        # mov r9d, 263
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_82:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xe9 ; .long .LBB0_84-.-4             # jmp .LBB0_84
.LBB0_83:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Both_contents_and_ratings_surviv_f609a723-.-4 # lea rcx, [rip + A_Both_contents_and_ratings_surviv_f609a723]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x01,0x00,0x00        # mov r9d, 263
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_84:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17056]
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x42,0x00,0x00 # mov rcx, qword ptr [rsp + 17056]
    .byte 0x4c,0x8d,0x84,0x24,0x6c,0x01,0x00,0x00 # lea r8, [rsp + 364]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x84 ; .long .LBB0_89-.-4        # je .LBB0_89
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fgetc-.-4               # call fgetc
    .byte 0x83,0xf8,0x61                       # cmp eax, 97
    .byte 0x0f,0x85 ; .long .LBB0_87-.-4        # jne .LBB0_87
    .byte 0x83,0xbc,0x24,0x6c,0x01,0x00,0x00,0x03 # cmp dword ptr [rsp + 364], 3
    .byte 0x0f,0x84 ; .long .LBB0_88-.-4        # je .LBB0_88
.LBB0_87:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Both_contents_and_ratings_surviv_f609a723-.-4 # lea rcx, [rip + A_Both_contents_and_ratings_surviv_f609a723]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x01,0x00,0x00        # mov r9d, 263
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_88:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xe9 ; .long .LBB0_90-.-4             # jmp .LBB0_90
.LBB0_89:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Both_contents_and_ratings_surviv_f609a723-.-4 # lea rcx, [rip + A_Both_contents_and_ratings_surviv_f609a723]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x01,0x00,0x00        # mov r9d, 263
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_90:
    .byte 0xe8 ; .long xdb_shutdown-.-4        # call xdb_shutdown
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.ids-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.ids]
    .byte 0x0f,0x29,0x84,0x24,0x70,0x40,0x00,0x00 # movaps xmmword ptr [rsp + 16496], xmm0
    .byte 0xc7,0x84,0x24,0x74,0x01,0x00,0x00,0x01,0x00,0x01,0x00 # mov dword ptr [rsp + 372], 65537
    .byte 0xc7,0x44,0x24,0x28,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 3
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x40,0x00,0x00 # lea rcx, [rsp + 16496]
    .byte 0x48,0x8d,0x94,0x24,0x74,0x01,0x00,0x00 # lea rdx, [rsp + 372]
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xbrowser_reorder-.-4    # call xbrowser_reorder
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    .byte 0x0f,0x85 ; .long .LBB0_96-.-4        # jne .LBB0_96
    .byte 0x83,0xbc,0x24,0x7c,0x40,0x00,0x00,0x00 # cmp dword ptr [rsp + 16508], 0
    .byte 0x0f,0x85 ; .long .LBB0_96-.-4        # jne .LBB0_96
    .byte 0x80,0xbc,0x24,0x75,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 373], 0
    .byte 0x0f,0x84 ; .long .LBB0_96-.-4        # je .LBB0_96
    .byte 0x80,0xbc,0x24,0x77,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 375], 0
    .byte 0x0f,0x84 ; .long .LBB0_96-.-4        # je .LBB0_96
    .byte 0x80,0xbc,0x24,0x74,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 372], 0
    .byte 0x0f,0x85 ; .long .LBB0_96-.-4        # jne .LBB0_96
    .byte 0x80,0xbc,0x24,0x76,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 374], 0
    .byte 0x0f,0x84 ; .long .LBB0_97-.-4        # je .LBB0_97
.LBB0_96:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Dragging_keeps_selected_flags_wi_7804d058-.-4 # lea rcx, [rip + A_Dragging_keeps_selected_flags_wi_7804d058]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x10,0x01,0x00,0x00        # mov r9d, 272
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_97:
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x03,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 3
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x40,0x00,0x00 # lea rcx, [rsp + 16496]
    .byte 0x48,0x8d,0x94,0x24,0x74,0x01,0x00,0x00 # lea rdx, [rsp + 372]
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xe8 ; .long xbrowser_reorder-.-4    # call xbrowser_reorder
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x0f,0x85 ; .long .LBB0_100-.-4       # jne .LBB0_100
    .byte 0x83,0xbc,0x24,0x78,0x40,0x00,0x00,0x02 # cmp dword ptr [rsp + 16504], 2
    .byte 0x0f,0x85 ; .long .LBB0_100-.-4       # jne .LBB0_100
    .byte 0x80,0xbc,0x24,0x76,0x01,0x00,0x00,0x00 # cmp byte ptr [rsp + 374], 0
    .byte 0x0f,0x85 ; .long .LBB0_101-.-4       # jne .LBB0_101
.LBB0_100:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Shifted_active_file_stays_select_52ea960e-.-4 # lea rcx, [rip + A_Shifted_active_file_stays_select_52ea960e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x12,0x01,0x00,0x00        # mov r9d, 274
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_101:
    .byte 0xb9,0x64,0x00,0x00,0x00             # mov ecx, 100
    .byte 0xba,0x50,0x00,0x00,0x00             # mov edx, 80
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .p2align 4
.LBB0_102:  # loop
    .byte 0x8d,0x14,0x09                       # lea edx, [rcx + rcx]
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .p2align 4
.LBB0_103:                              .byte 0x45,0x8b,0x56,0x08                  # mov r10d, dword ptr [r14 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x56,0x10                  # add r10, qword ptr [r14 + 16]
    .byte 0x47,0x88,0x0c,0x4a                  # mov byte ptr [r10 + 2*r9], r9b
    .byte 0x43,0x88,0x54,0x4a,0x01             # mov byte ptr [r10 + 2*r9 + 1], dl
    .byte 0x47,0x88,0x44,0x4a,0x02             # mov byte ptr [r10 + 2*r9 + 2], r8b
    .byte 0x43,0xc6,0x44,0x4a,0x03,0xff        # mov byte ptr [r10 + 2*r9 + 3], -1
    .byte 0x45,0x8b,0x56,0x08                  # mov r10d, dword ptr [r14 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x56,0x10                  # add r10, qword ptr [r14 + 16]
    .byte 0x45,0x8d,0x59,0x02                  # lea r11d, [r9 + 2]
    .byte 0x47,0x88,0x5c,0x4a,0x04             # mov byte ptr [r10 + 2*r9 + 4], r11b
    .byte 0x43,0x88,0x54,0x4a,0x05             # mov byte ptr [r10 + 2*r9 + 5], dl
    .byte 0x45,0x8d,0x58,0x01                  # lea r11d, [r8 + 1]
    .byte 0x47,0x88,0x5c,0x4a,0x06             # mov byte ptr [r10 + 2*r9 + 6], r11b
    .byte 0x43,0xc6,0x44,0x4a,0x07,0xff        # mov byte ptr [r10 + 2*r9 + 7], -1
    .byte 0x49,0x83,0xc1,0x04                  # add r9, 4
    .byte 0x41,0x80,0xc0,0x02                  # add r8b, 2
    .byte 0x49,0x81,0xf9,0xc8,0x00,0x00,0x00   # cmp r9, 200
    .byte 0x0f,0x85 ; .long .LBB0_103-.-4       # jne .LBB0_103
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x83,0xf9,0x50                  # cmp rcx, 80
    .byte 0x0f,0x85 ; .long .LBB0_102-.-4       # jne .LBB0_102
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x4c,0x8d,0x25 ; .long A_Resample_algorithm_succeeds_c305d465-.-4 # lea r12, [rip + A_Resample_algorithm_succeeds_c305d465]
    .byte 0x48,0x8d,0x3d ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdi, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x48,0x8d,0x1d ; .long A_regression_3a88aa95-.-4 # lea rbx, [rip + A_regression_3a88aa95]
    .byte 0xe9 ; .long .LBB0_106-.-4            # jmp .LBB0_106
    .p2align 4
.LBB0_109:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x19,0x01,0x00,0x00        # mov r9d, 281
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_110:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0xc6                            # inc esi
    .byte 0x83,0xfe,0x0b                       # cmp esi, 11
    .byte 0x0f,0x84 ; .long .LBB0_111-.-4       # je .LBB0_111
.LBB0_106:  # inner loop
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xb8,0x24,0x00,0x00,0x00        # mov r8d, 36
    .byte 0x41,0x89,0xf1                       # mov r9d, esi
    .byte 0xe8 ; .long xedit_resize-.-4        # call xedit_resize
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_109-.-4       # je .LBB0_109
    .byte 0x41,0x83,0x3f,0x30                  # cmp dword ptr [r15], 48
    .byte 0x0f,0x85 ; .long .LBB0_109-.-4       # jne .LBB0_109
    .byte 0x41,0x83,0x7f,0x04,0x24             # cmp dword ptr [r15 + 4], 36
    .byte 0x0f,0x85 ; .long .LBB0_109-.-4       # jne .LBB0_109
    .byte 0xe9 ; .long .LBB0_110-.-4            # jmp .LBB0_110
.LBB0_111:
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x3c,0x00,0x00 # lea rsi, [rsp + 15464]
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x4a,0x00,0x00 # lea r8, [rsp + 19144]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xsession_init-.-4       # call xsession_init
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x3c,0x00,0x00 # mov rcx, qword ptr [rsp + 15464]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x3c,0x00,0x00 # mov rcx, qword ptr [rsp + 15464]
    .byte 0x83,0x39,0x50                       # cmp dword ptr [rcx], 80
    .byte 0x0f,0x85 ; .long .LBB0_113-.-4       # jne .LBB0_113
    .byte 0x83,0x79,0x04,0x64                  # cmp dword ptr [rcx + 4], 100
    .byte 0x0f,0x84 ; .long .LBB0_114-.-4       # je .LBB0_114
.LBB0_113:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Rotate_90_swaps_dimensions_daaf19c1-.-4 # lea rcx, [rip + A_Rotate_90_swaps_dimensions_daaf19c1]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x21,0x01,0x00,0x00        # mov r9d, 289
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_114:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_116-.-4       # je .LBB0_116
    .byte 0x48,0x8b,0x84,0x24,0x68,0x3c,0x00,0x00 # mov rax, qword ptr [rsp + 15464]
    .byte 0x83,0x38,0x64                       # cmp dword ptr [rax], 100
    .byte 0x0f,0x84 ; .long .LBB0_117-.-4       # je .LBB0_117
.LBB0_116:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Undo_restores_previous_snapshot_ff58d104-.-4 # lea rcx, [rip + A_Undo_restores_previous_snapshot_ff58d104]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x22,0x01,0x00,0x00        # mov r9d, 290
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_117:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_redo-.-4       # call xsession_redo
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_119-.-4       # je .LBB0_119
    .byte 0x48,0x8b,0x84,0x24,0x68,0x3c,0x00,0x00 # mov rax, qword ptr [rsp + 15464]
    .byte 0x83,0x38,0x50                       # cmp dword ptr [rax], 80
    .byte 0x0f,0x84 ; .long .LBB0_120-.-4       # je .LBB0_120
.LBB0_119:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Redo_re_applies_snapshot_b9dbbd88-.-4 # lea rcx, [rip + A_Redo_re_applies_snapshot_b9dbbd88]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x23,0x01,0x00,0x00        # mov r9d, 291
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_120:
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x64,0x40,0x00,0x00,0x00 # cmp byte ptr [rsp + 16484], 0
    .byte 0x0f,0x84 ; .long .LBB0_121-.-4       # je .LBB0_121
.LBB0_123:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Undo_after_save_has_unsaved_chan_93f86d33-.-4 # lea rcx, [rip + A_Undo_after_save_has_unsaved_chan_93f86d33]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x25,0x01,0x00,0x00        # mov r9d, 293
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0xe9 ; .long .LBB0_124-.-4            # jmp .LBB0_124
.LBB0_121:
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_123-.-4       # je .LBB0_123
    .byte 0x80,0xbc,0x24,0x64,0x40,0x00,0x00,0x00 # cmp byte ptr [rsp + 16484], 0
    .byte 0x0f,0x84 ; .long .LBB0_123-.-4       # je .LBB0_123
.LBB0_124:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_redo-.-4       # call xsession_redo
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_126-.-4       # je .LBB0_126
    .byte 0x80,0xbc,0x24,0x64,0x40,0x00,0x00,0x00 # cmp byte ptr [rsp + 16484], 0
    .byte 0x0f,0x84 ; .long .LBB0_127-.-4       # je .LBB0_127
.LBB0_126:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Redo_to_saved_version_is_clean_6c59de58-.-4 # lea rcx, [rip + A_Redo_to_saved_version_is_clean_6c59de58]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x26,0x01,0x00,0x00        # mov r9d, 294
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_127:
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x3c,0x00,0x00 # lea rsi, [rsp + 15464]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x48,0x8b,0x8c,0x24,0x68,0x3c,0x00,0x00 # mov rcx, qword ptr [rsp + 15464]
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xbc,0x24,0x64,0x40,0x00,0x00,0x01 # cmp byte ptr [rsp + 16484], 1
    .byte 0x0f,0x85 ; .long .LBB0_129-.-4       # jne .LBB0_129
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_redo-.-4       # call xsession_redo
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_130-.-4       # je .LBB0_130
.LBB0_129:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_A_different_edit_at_the_saved_de_be944379-.-4 # lea rcx, [rip + A_A_different_edit_at_the_saved_de_be944379]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x29,0x01,0x00,0x00        # mov r9d, 297
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_130:
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x3c,0x00,0x00 # lea rcx, [rsp + 15464]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xc7,0x44,0x24,0x20,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 40
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x0a,0x00,0x00,0x00             # mov edx, 10
    .byte 0x41,0xb8,0x0a,0x00,0x00,0x00        # mov r8d, 10
    .byte 0x41,0xb9,0x32,0x00,0x00,0x00        # mov r9d, 50
    .byte 0xe8 ; .long xedit_crop-.-4          # call xedit_crop
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_133-.-4       # je .LBB0_133
    .byte 0x83,0x3e,0x32                       # cmp dword ptr [rsi], 50
    .byte 0x0f,0x85 ; .long .LBB0_133-.-4       # jne .LBB0_133
    .byte 0x83,0x7e,0x04,0x28                  # cmp dword ptr [rsi + 4], 40
    .byte 0x0f,0x84 ; .long .LBB0_134-.-4       # je .LBB0_134
.LBB0_133:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Crop_produces_exact_size_16156c37-.-4 # lea rcx, [rip + A_Crop_produces_exact_size_16156c37]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x2d,0x01,0x00,0x00        # mov r9d, 301
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_134:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.lo+16-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.lo+16]
    .byte 0x0f,0x29,0x84,0x24,0x50,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 336], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.lo-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.lo]
    .byte 0x0f,0x29,0x84,0x24,0x40,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 320], xmm0
    .byte 0x48,0x8d,0x94,0x24,0x40,0x01,0x00,0x00 # lea rdx, [rsp + 320]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_lighting-.-4      # call xedit_lighting
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_136-.-4       # jne .LBB0_136
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Lighting_adjustment_works_13f8770c-.-4 # lea rcx, [rip + A_Lighting_adjustment_works_13f8770c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x31,0x01,0x00,0x00        # mov r9d, 305
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_136:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.co+48-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.co+48]
    .byte 0x0f,0x29,0x84,0x24,0x20,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 288], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.co+32-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.co+32]
    .byte 0x0f,0x29,0x84,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.co+16-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.co+16]
    .byte 0x0f,0x29,0x84,0x24,0x00,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 256], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.co-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.co]
    .byte 0x0f,0x29,0x84,0x24,0xf0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 240], xmm0
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0x14,0x40 # movabs rax, 4617315517961601024
    .byte 0x48,0x89,0x84,0x24,0x30,0x01,0x00,0x00 # mov qword ptr [rsp + 304], rax
    .byte 0x48,0x8d,0x94,0x24,0xf0,0x00,0x00,0x00 # lea rdx, [rsp + 240]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_colors-.-4        # call xedit_colors
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_138-.-4       # jne .LBB0_138
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Color_adjustment_works_6fc7b4db-.-4 # lea rcx, [rip + A_Color_adjustment_works_6fc7b4db]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x33,0x01,0x00,0x00        # mov r9d, 307
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_138:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.lv+16-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.lv+16]
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 224], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.lv-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.lv]
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 208], xmm0
    .byte 0x48,0x8d,0x94,0x24,0xd0,0x00,0x00,0x00 # lea rdx, [rsp + 208]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_levels-.-4        # call xedit_levels
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_140-.-4       # jne .LBB0_140
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Levels_adjustment_works_846b0b9e-.-4 # lea rcx, [rip + A_Levels_adjustment_works_846b0b9e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x35,0x01,0x00,0x00        # mov r9d, 309
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_140:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x84,0x24,0x40,0x3c,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 15424], 0
    .byte 0x0f,0x28,0x05 ; .long __xmm@4061400000000000404d000000000000-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@4061400000000000404d000000000000]
    .byte 0x0f,0x11,0x84,0x24,0x48,0x3c,0x00,0x00 # movups xmmword ptr [rsp + 15432], xmm0
    .byte 0x0f,0x28,0x05 ; .long __xmm@406fe000000000004069000000000000-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@406fe000000000004069000000000000]
    .byte 0x0f,0x11,0x84,0x24,0x58,0x3c,0x00,0x00 # movups xmmword ptr [rsp + 15448], xmm0
    .byte 0x48,0x8d,0x94,0x24,0x40,0x3c,0x00,0x00 # lea rdx, [rsp + 15424]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_curves-.-4        # call xedit_curves
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_142-.-4       # jne .LBB0_142
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Curves_adjustment_works_3179c18b-.-4 # lea rcx, [rip + A_Curves_adjustment_works_3179c18b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x37,0x01,0x00,0x00        # mov r9d, 311
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_142:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x66,0x0f,0x6f,0x35 ; .long __xmm@0000000000ffffff0000001e00000008-.-4 # movdqa xmm6, xmmword ptr [rip + __xmm@0000000000ffffff0000001e00000008]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0x4c,0x8d,0x25 ; .long A_Special_effect_succeeds_ca6944e5-.-4 # lea r12, [rip + A_Special_effect_succeeds_ca6944e5]
    .byte 0x48,0x8d,0x3d ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdi, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x48,0x8d,0x1d ; .long A_regression_3a88aa95-.-4 # lea rbx, [rip + A_regression_3a88aa95]
    .byte 0xe9 ; .long .LBB0_143-.-4            # jmp .LBB0_143
    .p2align 4
.LBB0_145:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x3c,0x01,0x00,0x00        # mov r9d, 316
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_146:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0xc5                            # inc ebp
    .byte 0x83,0xfd,0x06                       # cmp ebp, 6
    .byte 0x0f,0x84 ; .long .LBB0_147-.-4       # je .LBB0_147
.LBB0_143:  # inner loop
    .byte 0x89,0xac,0x24,0xa0,0x5b,0x01,0x00   # mov dword ptr [rsp + 88992], ebp
    .byte 0xf3,0x0f,0x7f,0xb4,0x24,0xa4,0x5b,0x01,0x00 # movdqu xmmword ptr [rsp + 88996], xmm6
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xedit_special_effect-.-4 # call xedit_special_effect
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_145-.-4       # je .LBB0_145
    .byte 0x41,0x8b,0x07                       # mov eax, dword ptr [r15]
    .byte 0x41,0x3b,0x06                       # cmp eax, dword ptr [r14]
    .byte 0x0f,0x8c ; .long .LBB0_145-.-4       # jl .LBB0_145
    .byte 0xe9 ; .long .LBB0_146-.-4            # jmp .LBB0_146
.LBB0_147:
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.st+32-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.st+32]
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.st+16-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.st+16]
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0xf3,0x0f,0x6f,0x05 ; .long .L__const.main.st-.-4 # movdqu xmm0, xmmword ptr [rip + .L__const.main.st]
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xa0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 160], xmm0
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x00,0x00,0x00 # lea rdx, [rsp + 160]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xedit_clone_or_heal-.-4 # call xedit_clone_or_heal
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_149-.-4       # jne .LBB0_149
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Healing_brush_succeeds_b4b03e9f-.-4 # lea rcx, [rip + A_Healing_brush_succeeds_b4b03e9f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x42,0x01,0x00,0x00        # mov r9d, 322
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_149:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xb9,0x28,0x00,0x00,0x00             # mov ecx, 40
    .byte 0xba,0x28,0x00,0x00,0x00             # mov edx, 40
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x8d,0x9c,0x24,0x58,0xcf,0x00,0x00 # lea rbx, [rsp + 53080]
    .p2align 4
.LBB0_150:  # inner loop
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x04,0x01,0x19                  # mov byte ptr [rcx + rax], 25
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x01,0x19             # mov byte ptr [rcx + rax + 1], 25
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x02,0xdc             # mov byte ptr [rcx + rax + 2], -36
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x03,0xff             # mov byte ptr [rcx + rax + 3], -1
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x04,0x19             # mov byte ptr [rcx + rax + 4], 25
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x05,0x19             # mov byte ptr [rcx + rax + 5], 25
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x06,0xdc             # mov byte ptr [rcx + rax + 6], -36
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x07,0xff             # mov byte ptr [rcx + rax + 7], -1
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
    .byte 0x48,0x3d,0x00,0x19,0x00,0x00        # cmp rax, 6400
    .byte 0x0f,0x85 ; .long .LBB0_150-.-4       # jne .LBB0_150
    .byte 0xc7,0x44,0x24,0x20,0x1e,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 30
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x1e,0x00,0x00,0x00        # mov r9d, 30
    .byte 0xe8 ; .long xedit_redeye_removal-.-4 # call xedit_redeye_removal
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8b,0x40,0x10                  # mov rax, qword ptr [rax + 16]
    .byte 0x80,0xb8,0xd2,0x0c,0x00,0x00,0x8c   # cmp byte ptr [rax + 3282], -116
    .byte 0x0f,0x82 ; .long .LBB0_153-.-4       # jb .LBB0_153
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Red_eye_removal_suppresses_red_p_8f673bd7-.-4 # lea rcx, [rip + A_Red_eye_removal_suppresses_red_p_8f673bd7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x47,0x01,0x00,0x00        # mov r9d, 327
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_153:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xb9,0x14,0x00,0x00,0x00             # mov ecx, 20
    .byte 0xba,0x14,0x00,0x00,0x00             # mov edx, 20
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .p2align 4
.LBB0_154:  # inner loop
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x04,0x01,0xc8                  # mov byte ptr [rcx + rax], -56
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x01,0x64             # mov byte ptr [rcx + rax + 1], 100
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x02,0x32             # mov byte ptr [rcx + rax + 2], 50
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x03,0xff             # mov byte ptr [rcx + rax + 3], -1
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x04,0xc8             # mov byte ptr [rcx + rax + 4], -56
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x05,0x64             # mov byte ptr [rcx + rax + 5], 100
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x06,0x32             # mov byte ptr [rcx + rax + 6], 50
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0xc6,0x44,0x01,0x07,0xff             # mov byte ptr [rcx + rax + 7], -1
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
    .byte 0x48,0x3d,0x40,0x06,0x00,0x00        # cmp rax, 1600
    .byte 0x0f,0x85 ; .long .LBB0_154-.-4       # jne .LBB0_154
    .byte 0x48,0x8d,0x94,0x24,0x28,0x2c,0x00,0x00 # lea rdx, [rsp + 11304]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xedit_compute_histogram-.-4 # call xedit_compute_histogram
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xbc,0x24,0x2c,0x3c,0x00,0x00,0x01 # cmp dword ptr [rsp + 15404], 1
    .byte 0x0f,0x85 ; .long .LBB0_158-.-4       # jne .LBB0_158
    .byte 0x48,0x81,0xbc,0x24,0x30,0x3c,0x00,0x00,0x90,0x01,0x00,0x00 # cmp qword ptr [rsp + 15408], 400
    .byte 0x0f,0x85 ; .long .LBB0_158-.-4       # jne .LBB0_158
    .byte 0x81,0xbc,0x24,0xf0,0x2c,0x00,0x00,0x90,0x01,0x00,0x00 # cmp dword ptr [rsp + 11504], 400
    .byte 0x0f,0x84 ; .long .LBB0_159-.-4       # je .LBB0_159
.LBB0_158:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Histogram_exact_unique_colors_657b8d69-.-4 # lea rcx, [rip + A_Histogram_exact_unique_colors_657b8d69]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x4f,0x01,0x00,0x00        # mov r9d, 335
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_159:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_jpg_0acd5d96-.-4 # lea r9, [rip + W_s_test_jpg_0acd5d96]
    .byte 0x48,0x8d,0xb4,0x24,0x20,0x2a,0x00,0x00 # lea rsi, [rsp + 10784]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_tga_43c6cf69-.-4 # lea r9, [rip + W_s_test_tga_43c6cf69]
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x28,0x00,0x00 # lea rcx, [rsp + 10264]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_pdf_71b296ca-.-4 # lea r9, [rip + W_s_test_pdf_71b296ca]
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x26,0x00,0x00 # lea rcx, [rsp + 9744]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x5c,0x00,0x00,0x00        # mov r8d, 92
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_161-.-4       # jne .LBB0_161
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_JPEG_via_WIC_de6ed338-.-4 # lea rcx, [rip + A_Save_JPEG_via_WIC_de6ed338]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x58,0x01,0x00,0x00        # mov r9d, 344
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_161:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0x18,0x28,0x00,0x00 # lea rdx, [rsp + 10264]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x64,0x00,0x00,0x00        # mov r8d, 100
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_163-.-4       # jne .LBB0_163
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_TGA_native_1f718f30-.-4 # lea rcx, [rip + A_Save_TGA_native_1f718f30]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x59,0x01,0x00,0x00        # mov r9d, 345
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_163:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0x10,0x26,0x00,0x00 # lea rdx, [rsp + 9744]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_165-.-4       # jne .LBB0_165
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_PDF_native_84ef3f76-.-4 # lea rcx, [rip + A_Save_PDF_native_84ef3f76]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x5a,0x01,0x00,0x00        # mov r9d, 346
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_165:
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x28,0x00,0x00 # lea rcx, [rsp + 10264]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_168-.-4       # je .LBB0_168
    .byte 0x83,0x3e,0x64                       # cmp dword ptr [rsi], 100
    .byte 0x0f,0x85 ; .long .LBB0_168-.-4       # jne .LBB0_168
    .byte 0x83,0x7e,0x04,0x50                  # cmp dword ptr [rsi + 4], 80
    .byte 0x0f,0x84 ; .long .LBB0_169-.-4       # je .LBB0_169
.LBB0_168:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Reload_TGA_native_b21e002a-.-4 # lea rcx, [rip + A_Reload_TGA_native_b21e002a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x5d,0x01,0x00,0x00        # mov r9d, 349
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_169:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x15 ; .long A_Lossless_JPEG_comment_017e3e89-.-4 # lea rdx, [rip + A_Lossless_JPEG_comment_017e3e89]
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x2a,0x00,0x00 # lea rcx, [rsp + 10784]
    .byte 0xe8 ; .long xmeta_write_jpeg_comment_lossless-.-4 # call xmeta_write_jpeg_comment_lossless
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_171-.-4       # jne .LBB0_171
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Write_lossless_JPEG_comment_fca32dd6-.-4 # lea rcx, [rip + A_Write_lossless_JPEG_comment_fca32dd6]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x60,0x01,0x00,0x00        # mov r9d, 352
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_171:
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x00,0x26,0x00,0x00 # movdqa xmmword ptr [rsp + 9728], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xf0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9712], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xe0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9696], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9680], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9664], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xb0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9648], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xa0,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9632], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x90,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9616], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x80,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9600], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x70,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9584], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x60,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9568], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x50,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9552], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x40,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9536], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x30,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9520], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x20,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9504], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x10,0x25,0x00,0x00 # movdqa xmmword ptr [rsp + 9488], xmm0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x2a,0x00,0x00 # lea rcx, [rsp + 10784]
    .byte 0x48,0x8d,0x94,0x24,0x10,0x25,0x00,0x00 # lea rdx, [rsp + 9488]
    .byte 0x41,0xb8,0x00,0x01,0x00,0x00        # mov r8d, 256
    .byte 0xe8 ; .long xmeta_read_jpeg_comment-.-4 # call xmeta_read_jpeg_comment
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_173-.-4       # je .LBB0_173
    .byte 0x66,0x0f,0x6f,0x84,0x24,0x10,0x25,0x00,0x00 # movdqa xmm0, xmmword ptr [rsp + 9488]
    .byte 0xf3,0x0f,0x6f,0x8c,0x24,0x17,0x25,0x00,0x00 # movdqu xmm1, xmmword ptr [rsp + 9495]
    .byte 0x66,0x0f,0x74,0x0d ; .long __xmm@0021746e656d6d6f63204745504a2073-.-4 # pcmpeqb xmm1, xmmword ptr [rip + __xmm@0021746e656d6d6f63204745504a2073]
    .byte 0x66,0x0f,0x74,0x05 ; .long __xmm@6f63204745504a207373656c73736f4c-.-4 # pcmpeqb xmm0, xmmword ptr [rip + __xmm@6f63204745504a207373656c73736f4c]
    .byte 0x66,0x0f,0xdb,0xc1                  # pand xmm0, xmm1
    .byte 0x66,0x0f,0xd7,0xc0                  # pmovmskb eax, xmm0
    .byte 0x3d,0xff,0xff,0x00,0x00             # cmp eax, 65535
    .byte 0x0f,0x84 ; .long .LBB0_174-.-4       # je .LBB0_174
.LBB0_173:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Read_lossless_JPEG_comment_3ef52879-.-4 # lea rcx, [rip + A_Read_lossless_JPEG_comment_3ef52879]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x63,0x01,0x00,0x00        # mov r9d, 355
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_174:
    .byte 0x66,0x0f,0x6f,0x05 ; .long __xmm@00000003000000020000000100000000-.-4 # movdqa xmm0, xmmword ptr [rip + __xmm@00000003000000020000000100000000]
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    .byte 0x66,0x0f,0x6f,0x0d ; .long __xmm@00010003000100030001000300010003-.-4 # movdqa xmm1, xmmword ptr [rip + __xmm@00010003000100030001000300010003]
    .byte 0x66,0x0f,0x6f,0x15 ; .long __xmm@0004000c0004000c0004000c0004000c-.-4 # movdqa xmm2, xmmword ptr [rip + __xmm@0004000c0004000c0004000c0004000c]
    .byte 0x66,0x0f,0x6f,0x1d ; .long __xmm@ff000000ff000000ff000000ff000000-.-4 # movdqa xmm3, xmmword ptr [rip + __xmm@ff000000ff000000ff000000ff000000]
    .byte 0x66,0x0f,0x6f,0x25 ; .long __xmm@00ffffff00ffffff00ffffff00ffffff-.-4 # movdqa xmm4, xmmword ptr [rip + __xmm@00ffffff00ffffff00ffffff00ffffff]
    .byte 0x66,0x0f,0x6f,0x2d ; .long __xmm@00000008000000080000000800000008-.-4 # movdqa xmm5, xmmword ptr [rip + __xmm@00000008000000080000000800000008]
    .p2align 4
.LBB0_175:  # inner loop
    .byte 0x66,0x0f,0x6f,0xf0                  # movdqa xmm6, xmm0
    .byte 0x66,0x0f,0xf4,0xf1                  # pmuludq xmm6, xmm1
    .byte 0x66,0x0f,0x70,0xf6,0xe8             # pshufd xmm6, xmm6, 232
    .byte 0x66,0x0f,0x70,0xf8,0xf5             # pshufd xmm7, xmm0, 245
    .byte 0x66,0x0f,0xf4,0xf9                  # pmuludq xmm7, xmm1
    .byte 0x66,0x0f,0x70,0xff,0xe8             # pshufd xmm7, xmm7, 232
    .byte 0x66,0x0f,0x62,0xf7                  # punpckldq xmm6, xmm7
    .byte 0x66,0x0f,0x6f,0xfe                  # movdqa xmm7, xmm6
    .byte 0x66,0x0f,0xfe,0xfa                  # paddd xmm7, xmm2
    .byte 0x66,0x0f,0xeb,0xf3                  # por xmm6, xmm3
    .byte 0x66,0x0f,0xeb,0xfb                  # por xmm7, xmm3
    .byte 0xf3,0x0f,0x7f,0xb4,0x84,0x90,0x5b,0x01,0x00 # movdqu xmmword ptr [rsp + 4*rax + 88976], xmm6
    .byte 0xf3,0x0f,0x7f,0xbc,0x84,0xa0,0x5b,0x01,0x00 # movdqu xmmword ptr [rsp + 4*rax + 88992], xmm7
    .byte 0x66,0x0f,0xef,0xf4                  # pxor xmm6, xmm4
    .byte 0x66,0x0f,0xef,0xfc                  # pxor xmm7, xmm4
    .byte 0xf3,0x0f,0x7f,0xb4,0x84,0xac,0x17,0x01,0x00 # movdqu xmmword ptr [rsp + 4*rax + 71596], xmm6
    .byte 0xf3,0x0f,0x7f,0xbc,0x84,0xbc,0x17,0x01,0x00 # movdqu xmmword ptr [rsp + 4*rax + 71612], xmm7
    .byte 0x66,0x0f,0xfe,0xc5                  # paddd xmm0, xmm5
    .byte 0x48,0x83,0xc0,0x08                  # add rax, 8
    .byte 0x48,0x3d,0xfc,0x10,0x00,0x00        # cmp rax, 4348
    .byte 0x0f,0x85 ; .long .LBB0_175-.-4       # jne .LBB0_175
    .byte 0xc7,0x84,0x24,0x80,0x9f,0x01,0x00,0xe8,0x32,0xf8,0xff # mov dword ptr [rsp + 106368], -511256
    .byte 0xc7,0x84,0x24,0x9c,0x5b,0x01,0x00,0x17,0xcd,0x07,0xff # mov dword ptr [rsp + 88988], -16265961
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xe8 ; .long xslide_get_transition_count-.-4 # call xslide_get_transition_count
    .byte 0x3d,0x9c,0x00,0x00,0x00             # cmp eax, 156
    .byte 0x0f,0x84 ; .long .LBB0_178-.-4       # je .LBB0_178
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_All_156_transitions_are_availabl_62770338-.-4 # lea rcx, [rip + A_All_156_transitions_are_availabl_62770338]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x6b,0x00,0x00,0x00        # mov r9d, 107
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_178:
    .byte 0xbd,0xff,0xff,0xff,0xff             # mov ebp, -1
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0xa4,0x24,0xa0,0x5b,0x01,0x00 # lea r12, [rsp + 88992]
    .byte 0x48,0x8d,0xb4,0x24,0xd0,0xd3,0x00,0x00 # lea rsi, [rsp + 54224]
    .byte 0x66,0x0f,0x6f,0x35 ; .long __xmm@00000001000000020000000300000004-.-4 # movdqa xmm6, xmmword ptr [rip + __xmm@00000001000000020000000300000004]
    .byte 0x66,0x0f,0x6f,0x3d ; .long __xmm@80000000800000008000000080000000-.-4 # movdqa xmm7, xmmword ptr [rip + __xmm@80000000800000008000000080000000]
    .byte 0xe9 ; .long .LBB0_179-.-4            # jmp .LBB0_179
    .p2align 4
.LBB0_204:
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x81,0xfb,0x9c,0x00,0x00,0x00   # cmp rbx, 156
    .byte 0x4c,0x8d,0xa4,0x24,0xa0,0x5b,0x01,0x00 # lea r12, [rsp + 88992]
    .byte 0x0f,0x84 ; .long .LBB0_205-.-4      # je .LBB0_205
.LBB0_179:  # loop
    .byte 0x89,0xd9                            # mov ecx, ebx
    .byte 0xe8 ; .long xslide_get_transition-.-4 # call xslide_get_transition
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 55
    .byte 0xc7,0x44,0x24,0x20,0x4f,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 79
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4c,0x8d,0x84,0x24,0xbc,0x17,0x01,0x00 # lea r8, [rsp + 71612]
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xb8,0xe4,0x43,0x00,0x00        # mov r8d, 17380
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long memcmp-.-4              # call memcmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_181-.-4       # je .LBB0_181
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Transition_starts_on_previous_fr_1b88c948-.-4 # lea rcx, [rip + A_Transition_starts_on_previous_fr_1b88c948]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x41,0xb9,0x6f,0x00,0x00,0x00        # mov r9d, 111
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_181:
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0xf0,0x3f # movabs rax, 4607182418800017408
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xc7,0x44,0x24,0x28,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 55
    .byte 0xc7,0x44,0x24,0x20,0x4f,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 79
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x8d,0xbc,0x24,0xbc,0x17,0x01,0x00 # lea rdi, [rsp + 71612]
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xb8,0xe4,0x43,0x00,0x00        # mov r8d, 17380
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long memcmp-.-4              # call memcmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_183-.-4       # je .LBB0_183
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Transition_ends_on_current_frame_037cb6fb-.-4 # lea rcx, [rip + A_Transition_ends_on_current_frame_037cb6fb]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x41,0xb9,0x71,0x00,0x00,0x00        # mov r9d, 113
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_183:
    .byte 0x49,0x89,0xdd                       # mov r13, rbx
    .byte 0x49,0x83,0xe5,0xfc                  # and r13, -4
    .byte 0xff,0xc5                            # inc ebp
    .byte 0x48,0xb8,0x71,0x3d,0x0a,0xd7,0xa3,0x70,0xcd,0x3f # movabs rax, 4597454643604897137
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xc7,0x44,0x24,0x28,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 55
    .byte 0xc7,0x44,0x24,0x20,0x4f,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 79
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4c,0x8d,0x84,0x24,0xbc,0x17,0x01,0x00 # lea r8, [rsp + 71612]
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0xbf,0xc5,0x9d,0x1c,0x81             # mov edi, -2128831035
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    .p2align 4
.LBB0_184:                              .byte 0x33,0xbc,0x84,0xc0,0xd3,0x00,0x00   # xor edi, dword ptr [rsp + 4*rax + 54208]
    .byte 0x69,0xcf,0x93,0x01,0x00,0x01        # imul ecx, edi, 16777619
    .byte 0x33,0x8c,0x84,0xc4,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54212]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xc8,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54216]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xcc,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54220]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xd0,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54224]
    .byte 0x69,0xf9,0x93,0x01,0x00,0x01        # imul edi, ecx, 16777619
    .byte 0x48,0x83,0xc0,0x05                  # add rax, 5
    .byte 0x48,0x3d,0xfd,0x10,0x00,0x00        # cmp rax, 4349
    .byte 0x0f,0x85 ; .long .LBB0_184-.-4       # jne .LBB0_184
    .byte 0x48,0xb8,0x71,0x3d,0x0a,0xd7,0xa3,0x70,0xdd,0x3f # movabs rax, 4601958243232267633
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xc7,0x44,0x24,0x28,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 55
    .byte 0xc7,0x44,0x24,0x20,0x4f,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 79
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4c,0x8d,0x84,0x24,0xbc,0x17,0x01,0x00 # lea r8, [rsp + 71612]
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    .p2align 4
.LBB0_186:                              .byte 0x33,0xbc,0x84,0xc0,0xd3,0x00,0x00   # xor edi, dword ptr [rsp + 4*rax + 54208]
    .byte 0x69,0xcf,0x93,0x01,0x00,0x01        # imul ecx, edi, 16777619
    .byte 0x33,0x8c,0x84,0xc4,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54212]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xc8,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54216]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xcc,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54220]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xd0,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54224]
    .byte 0x69,0xf9,0x93,0x01,0x00,0x01        # imul edi, ecx, 16777619
    .byte 0x48,0x83,0xc0,0x05                  # add rax, 5
    .byte 0x48,0x3d,0xfd,0x10,0x00,0x00        # cmp rax, 4349
    .byte 0x0f,0x85 ; .long .LBB0_186-.-4       # jne .LBB0_186
    .byte 0x48,0xb8,0x15,0xae,0x47,0xe1,0x7a,0x14,0xe6,0x3f # movabs rax, 4604390187031047701
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0xc7,0x44,0x24,0x28,0x37,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 55
    .byte 0xc7,0x44,0x24,0x20,0x4f,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 79
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4c,0x8d,0x84,0x24,0xbc,0x17,0x01,0x00 # lea r8, [rsp + 71612]
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long xslide_render-.-4       # call xslide_render
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    .p2align 4
.LBB0_188:                              .byte 0x33,0xbc,0x84,0xc0,0xd3,0x00,0x00   # xor edi, dword ptr [rsp + 4*rax + 54208]
    .byte 0x69,0xcf,0x93,0x01,0x00,0x01        # imul ecx, edi, 16777619
    .byte 0x33,0x8c,0x84,0xc4,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54212]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xc8,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54216]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xcc,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54220]
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x33,0x8c,0x84,0xd0,0xd3,0x00,0x00   # xor ecx, dword ptr [rsp + 4*rax + 54224]
    .byte 0x69,0xf9,0x93,0x01,0x00,0x01        # imul edi, ecx, 16777619
    .byte 0x48,0x83,0xc0,0x05                  # add rax, 5
    .byte 0x48,0x3d,0xfd,0x10,0x00,0x00        # cmp rax, 4349
    .byte 0x0f,0x85 ; .long .LBB0_188-.-4       # jne .LBB0_188
    .byte 0x89,0xbc,0x9c,0x60,0xd1,0x00,0x00   # mov dword ptr [rsp + 4*rbx + 53600], edi
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x84 ; .long .LBB0_190-.-4       # je .LBB0_190
    .byte 0x48,0x83,0xfb,0x04                  # cmp rbx, 4
    .byte 0x0f,0x83 ; .long .LBB0_193-.-4       # jae .LBB0_193
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0xe9 ; .long .LBB0_197-.-4           # jmp .LBB0_197
    .p2align 4
.LBB0_190:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0xe9 ; .long .LBB0_202-.-4           # jmp .LBB0_202
    .p2align 4
.LBB0_193:
    .byte 0x49,0x89,0xdc                       # mov r12, rbx
    .byte 0x48,0xb8,0xfc,0xff,0xff,0xff,0xff,0xff,0xff,0x7f # movabs rax, 9223372036854775804
    .byte 0x49,0x21,0xc4                       # and r12, rax
    .byte 0x66,0x0f,0x6e,0xc7                  # movd xmm0, edi
    .byte 0x66,0x0f,0x70,0xc8,0x00             # pshufd xmm1, xmm0, 0
    .byte 0x31,0xc0                            # xor eax, eax
    .p2align 4
.LBB0_194:                              .byte 0xf3,0x0f,0x6f,0x84,0x84,0x60,0xd1,0x00,0x00 # movdqu xmm0, xmmword ptr [rsp + 4*rax + 53600]
    .byte 0x66,0x0f,0x76,0xc1                  # pcmpeqd xmm0, xmm1
    .byte 0x0f,0x50,0xc8                       # movmskps ecx, xmm0
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x85 ; .long .LBB0_200-.-4       # jne .LBB0_200
    .byte 0x48,0x83,0xc0,0x04                  # add rax, 4
    .byte 0x49,0x39,0xc5                       # cmp r13, rax
    .byte 0x0f,0x85 ; .long .LBB0_194-.-4       # jne .LBB0_194
    .byte 0xe9 ; .long .LBB0_196-.-4            # jmp .LBB0_196
.LBB0_200:
    .byte 0x66,0x0f,0xdb,0xc6                  # pand xmm0, xmm6
    .byte 0x66,0x0f,0x6f,0xc8                  # movdqa xmm1, xmm0
    .byte 0x66,0x0f,0xeb,0xcf                  # por xmm1, xmm7
    .byte 0x66,0x0f,0x70,0xd0,0xee             # pshufd xmm2, xmm0, 238
    .byte 0x66,0x0f,0x6f,0xda                  # movdqa xmm3, xmm2
    .byte 0x66,0x0f,0xeb,0xdf                  # por xmm3, xmm7
    .byte 0x66,0x0f,0x66,0xcb                  # pcmpgtd xmm1, xmm3
    .byte 0x66,0x0f,0xdb,0xc1                  # pand xmm0, xmm1
    .byte 0x66,0x0f,0xdf,0xca                  # pandn xmm1, xmm2
    .byte 0x66,0x0f,0xeb,0xc8                  # por xmm1, xmm0
    .byte 0x66,0x0f,0x7e,0xc9                  # movd ecx, xmm1
    .byte 0x66,0x0f,0x70,0xc1,0x55             # pshufd xmm0, xmm1, 85
    .byte 0x66,0x0f,0x7e,0xc2                  # movd edx, xmm0
    .byte 0x39,0xd1                            # cmp ecx, edx
    .byte 0x0f,0x47,0xd1                       # cmova edx, ecx
    .byte 0x41,0xbc,0x04,0x00,0x00,0x00        # mov r12d, 4
    .byte 0x41,0x29,0xd4                       # sub r12d, edx
    .byte 0x49,0x01,0xc4                       # add r12, rax
    .byte 0xe9 ; .long .LBB0_201-.-4            # jmp .LBB0_201
    .p2align 4
.LBB0_196:
    .byte 0x4c,0x39,0xe3                       # cmp rbx, r12
    .byte 0x0f,0x84 ; .long .LBB0_199-.-4       # je .LBB0_199
.LBB0_197:
    .byte 0x42,0x39,0xbc,0xa4,0x60,0xd1,0x00,0x00 # cmp dword ptr [rsp + 4*r12 + 53600], edi
    .byte 0x0f,0x84 ; .long .LBB0_201-.-4       # je .LBB0_201
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0xe9 ; .long .LBB0_196-.-4            # jmp .LBB0_196
    .p2align 4
.LBB0_201:
    .byte 0x45,0x8d,0x7c,0x24,0x01             # lea r15d, [r12 + 1]
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x44,0x8d,0x4b,0x01                  # lea r9d, [rbx + 1]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x8d,0x15 ; .long A_Duplicate_effects_d_and_d_n_160e6e88-.-4 # lea rdx, [rip + A_Duplicate_effects_d_and_d_n_160e6e88]
    .byte 0x45,0x89,0xf8                       # mov r8d, r15d
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xe9 ; .long .LBB0_202-.-4            # jmp .LBB0_202
    .p2align 4
.LBB0_199:
    .byte 0x41,0x89,0xec                       # mov r12d, ebp
.LBB0_202:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x49,0x39,0xdc                       # cmp r12, rbx
    .byte 0x0f,0x84 ; .long .LBB0_204-.-4      # je .LBB0_204
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Transition_draws_distinct_interm_6d38da0a-.-4 # lea rcx, [rip + A_Transition_draws_distinct_interm_6d38da0a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x41,0xb9,0x7a,0x00,0x00,0x00        # mov r9d, 122
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0xe9 ; .long .LBB0_204-.-4           # jmp .LBB0_204
.LBB0_205:
    .byte 0x48,0x8d,0xac,0x24,0x58,0xcf,0x00,0x00 # lea rbp, [rsp + 53080]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_original_nef_b49f637d-.-4 # lea r9, [rip + W_s_original_nef_b49f637d]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_207-.-4       # je .LBB0_207
    .byte 0x48,0x8d,0x0d ; .long A_original_09e79370-.-4 # lea rcx, [rip + A_original_09e79370]
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_207:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x5b,0x01,0x00 # lea rdx, [rsp + 88992]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_209-.-4       # je .LBB0_209
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Unsupported_RAW_format_cannot_be_7eefe931-.-4 # lea rcx, [rip + A_Unsupported_RAW_format_cannot_be_7eefe931]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x83,0x00,0x00,0x00        # mov r9d, 131
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_209:
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x5b,0x01,0x00 # lea rcx, [rsp + 88992]
    .byte 0x48,0x8d,0x94,0x24,0xbc,0x17,0x01,0x00 # lea rdx, [rsp + 71612]
    .byte 0xe8 ; .long xfile_stage-.-4         # call xfile_stage
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_212-.-4       # je .LBB0_212
    .byte 0x48,0x8d,0x0d ; .long A_partial_4ef3e840-.-4 # lea rcx, [rip + A_partial_4ef3e840]
    .byte 0xba,0x07,0x00,0x00,0x00             # mov edx, 7
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0x48,0x8d,0x94,0x24,0xbc,0x17,0x01,0x00 # lea rdx, [rsp + 71612]
    .byte 0x4c,0x8d,0x84,0x24,0xa0,0x5b,0x01,0x00 # lea r8, [rsp + 88992]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xfile_finish-.-4        # call xfile_finish
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_213-.-4       # jne .LBB0_213
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    .byte 0x0f,0x85 ; .long .LBB0_213-.-4       # jne .LBB0_213
    .byte 0xe9 ; .long .LBB0_214-.-4            # jmp .LBB0_214
.LBB0_212:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
.LBB0_213:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Aborted_writes_discard_their_tem_3ea56330-.-4 # lea rcx, [rip + A_Aborted_writes_discard_their_tem_3ea56330]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x87,0x00,0x00,0x00        # mov r9d, 135
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_214:
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x5b,0x01,0x00 # lea rcx, [rsp + 88992]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0xd3,0x00,0x00 # movdqa xmmword ptr [rsp + 54224], xmm0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_219-.-4      # je .LBB0_219
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0xd3,0x00,0x00 # lea rcx, [rsp + 54224]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x48,0x83,0xf8,0x08                  # cmp rax, 8
    .byte 0x0f,0x85 ; .long .LBB0_217-.-4       # jne .LBB0_217
    .byte 0x48,0xb8,0x6f,0x72,0x69,0x67,0x69,0x6e,0x61,0x6c # movabs rax, 7809644627822735983
    .byte 0x48,0x33,0x84,0x24,0xd0,0xd3,0x00,0x00 # xor rax, qword ptr [rsp + 54224]
    .byte 0x0f,0xb6,0x8c,0x24,0xd8,0xd3,0x00,0x00 # movzx ecx, byte ptr [rsp + 54232]
    .byte 0x48,0x09,0xc1                       # or rcx, rax
    .byte 0x0f,0x84 ; .long .LBB0_218-.-4       # je .LBB0_218
.LBB0_217:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Previous_file_stays_intact_adc9bc2b-.-4 # lea rcx, [rip + A_Previous_file_stays_intact_adc9bc2b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8a,0x00,0x00,0x00        # mov r9d, 138
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_218:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xe9 ; .long .LBB0_220-.-4            # jmp .LBB0_220
.LBB0_219:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Previous_file_stays_intact_adc9bc2b-.-4 # lea rcx, [rip + A_Previous_file_stays_intact_adc9bc2b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8a,0x00,0x00,0x00        # mov r9d, 138
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_220:
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_two_gif_3e49737e-.-4 # lea r9, [rip + W_s_two_gif_3e49737e]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_222-.-4       # je .LBB0_222
    .byte 0x48,0x8d,0x0d ; .long test_save_guards.gif-.-4 # lea rcx, [rip + test_save_guards.gif]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x32,0x00,0x00,0x00        # mov r8d, 50
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_222:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x0f,0x85 ; .long .LBB0_225-.-4       # jne .LBB0_225
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x5b,0x01,0x00 # lea rdx, [rsp + 88992]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_225-.-4       # jne .LBB0_225
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x5b,0x01,0x00 # lea rcx, [rsp + 88992]
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x0f,0x84 ; .long .LBB0_226-.-4       # je .LBB0_226
.LBB0_225:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Saving_one_frame_cannot_flatten__b95c2ad6-.-4 # lea rcx, [rip + A_Saving_one_frame_cannot_flatten__b95c2ad6]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x96,0x00,0x00,0x00        # mov r9d, 150
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_226:
    .byte 0x48,0x8d,0x84,0x24,0x20,0x2a,0x00,0x00 # lea rax, [rsp + 10784]
    .byte 0x48,0x89,0x84,0x24,0x08,0x25,0x00,0x00 # mov qword ptr [rsp + 9480], rax
    .byte 0x48,0x8d,0xbc,0x24,0xd0,0xd3,0x00,0x00 # lea rdi, [rsp + 54224]
    .byte 0x41,0xb8,0x48,0x03,0x00,0x00        # mov r8d, 840
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_conv_e4ce0446-.-4 # lea r9, [rip + W_s_conv_e4ce0446]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0xd5,0x00,0x00 # lea rcx, [rsp + 54744]
    .byte 0x4c,0x8d,0x05 ; .long W_png_14eb3afd-.-4 # lea r8, [rip + W_png_14eb3afd]
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc7,0x84,0x24,0xf8,0xd5,0x00,0x00,0x5a,0x00,0x00,0x00 # mov dword ptr [rsp + 54776], 90
    .byte 0x66,0xc7,0x84,0x24,0xfc,0xd5,0x00,0x00,0x01,0x01 # mov word ptr [rsp + 54780], 257
    .byte 0x48,0xb8,0x32,0x00,0x00,0x00,0x28,0x00,0x00,0x00 # movabs rax, 171798691890
    .byte 0x48,0x89,0x84,0x24,0x00,0xd6,0x00,0x00 # mov qword ptr [rsp + 54784], rax
    .byte 0xc7,0x84,0x24,0x0c,0xd6,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 54796], 2
    .byte 0xc7,0x84,0x24,0x9c,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 156], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x08,0x25,0x00,0x00 # lea rcx, [rsp + 9480]
    .byte 0x4c,0x8d,0x8c,0x24,0x9c,0x00,0x00,0x00 # lea r9, [rsp + 156]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long xbatch_convert-.-4      # call xbatch_convert
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x0f,0x85 ; .long .LBB0_228-.-4       # jne .LBB0_228
    .byte 0x83,0xbc,0x24,0x9c,0x00,0x00,0x00,0x00 # cmp dword ptr [rsp + 156], 0
    .byte 0x0f,0x84 ; .long .LBB0_229-.-4       # je .LBB0_229
.LBB0_228:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Batch_convert_succeeds_2c2b0e1b-.-4 # lea rcx, [rip + A_Batch_convert_succeeds_2c2b0e1b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x6f,0x01,0x00,0x00        # mov r9d, 367
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_229:
    .byte 0xc6,0x84,0x24,0xfc,0xd5,0x00,0x00,0x00 # mov byte ptr [rsp + 54780], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x08,0x25,0x00,0x00 # lea rcx, [rsp + 9480]
    .byte 0x4c,0x8d,0x84,0x24,0xd0,0xd3,0x00,0x00 # lea r8, [rsp + 54224]
    .byte 0x4c,0x8d,0x8c,0x24,0x9c,0x00,0x00,0x00 # lea r9, [rsp + 156]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xbatch_convert-.-4      # call xbatch_convert
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_231-.-4       # jne .LBB0_231
    .byte 0x83,0xbc,0x24,0x9c,0x00,0x00,0x00,0x01 # cmp dword ptr [rsp + 156], 1
    .byte 0x0f,0x84 ; .long .LBB0_232-.-4       # je .LBB0_232
.LBB0_231:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Batch_conversion_skips_existing__42ad6a0e-.-4 # lea rcx, [rip + A_Batch_conversion_skips_existing__42ad6a0e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x72,0x01,0x00,0x00        # mov r9d, 370
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_232:
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_sheet_pdf_312e4950-.-4 # lea r9, [rip + W_s_sheet_pdf_312e4950]
    .byte 0x48,0x8d,0xbc,0x24,0x00,0x23,0x00,0x00 # lea rdi, [rsp + 8960]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x8c,0x24,0x80,0xd1,0x00,0x00 # lea rcx, [rsp + 53632]
    .byte 0x41,0xb8,0x04,0x02,0x00,0x00        # mov r8d, 516
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x0f,0x28,0x05 ; .long __xmm@00000320000002580000000200000002-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@00000320000002580000000200000002]
    .byte 0x0f,0x29,0x84,0x24,0x60,0xd1,0x00,0x00 # movaps xmmword ptr [rsp + 53600], xmm0
    .byte 0x0f,0x28,0x05 ; .long __xmm@0014141400ffffff000000100000001e-.-4 # movaps xmm0, xmmword ptr [rip + __xmm@0014141400ffffff000000100000001e]
    .byte 0x0f,0x29,0x84,0x24,0x70,0xd1,0x00,0x00 # movaps xmmword ptr [rsp + 53616], xmm0
    .byte 0xc6,0x84,0x24,0x80,0xd3,0x00,0x00,0x01 # mov byte ptr [rsp + 54144], 1
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x08,0x25,0x00,0x00 # lea rcx, [rsp + 9480]
    .byte 0x4c,0x8d,0x84,0x24,0x60,0xd1,0x00,0x00 # lea r8, [rsp + 53600]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long xcreate_save_contact_sheet-.-4 # call xcreate_save_contact_sheet
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_234-.-4       # jne .LBB0_234
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Contact_sheet_PDF_export_d03d0f42-.-4 # lea rcx, [rip + A_Contact_sheet_PDF_export_d03d0f42]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x78,0x01,0x00,0x00        # mov r9d, 376
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_234:
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.mo+12-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.mo+12]
    .byte 0x0f,0x11,0x84,0x24,0x8c,0x00,0x00,0x00 # movups xmmword ptr [rsp + 140], xmm0
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.mo-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.mo]
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x48,0x8d,0x8c,0x24,0x08,0x25,0x00,0x00 # lea rcx, [rsp + 9480]
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea r8, [rsp + 128]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xcreate_montage-.-4     # call xcreate_montage
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_237-.-4       # je .LBB0_237
    .byte 0x81,0x3f,0x80,0x02,0x00,0x00        # cmp dword ptr [rdi], 640
    .byte 0x0f,0x85 ; .long .LBB0_237-.-4       # jne .LBB0_237
    .byte 0x81,0x7f,0x04,0xe0,0x01,0x00,0x00   # cmp dword ptr [rdi + 4], 480
    .byte 0x0f,0x84 ; .long .LBB0_238-.-4       # je .LBB0_238
.LBB0_237:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Artistic_montage_builds_cleanly_37962863-.-4 # lea rcx, [rip + A_Artistic_montage_builds_cleanly_37962863]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x7c,0x01,0x00,0x00        # mov r9d, 380
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_238:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xc6,0x44,0x24,0x28,0x00             # mov byte ptr [rsp + 40], 0
    .byte 0x48,0x8d,0x0d ; .long A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d-.-4 # lea rcx, [rip + A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xupdate_parse_release_json-.-4 # call xupdate_parse_release_json
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_240-.-4       # jne .LBB0_240
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Parse_GitHub_release_JSON_6c290aa6-.-4 # lea rcx, [rip + A_Parse_GitHub_release_JSON_6c290aa6]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8e,0x01,0x00,0x00        # mov r9d, 398
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_240:
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x80,0xbc,0x24,0x39,0x70,0x01,0x00,0x01 # cmp byte ptr [rsp + 94265], 1
    .byte 0x0f,0x85 ; .long .LBB0_244-.-4       # jne .LBB0_244
    .byte 0x83,0xbc,0x24,0xe0,0x5b,0x01,0x00,0x02 # cmp dword ptr [rsp + 89056], 2
    .byte 0x0f,0x85 ; .long .LBB0_244-.-4       # jne .LBB0_244
    .byte 0x83,0xbc,0x24,0xe4,0x5b,0x01,0x00,0x03 # cmp dword ptr [rsp + 89060], 3
    .byte 0x0f,0x85 ; .long .LBB0_244-.-4       # jne .LBB0_244
    .byte 0x83,0xbc,0x24,0xe8,0x5b,0x01,0x00,0x04 # cmp dword ptr [rsp + 89064], 4
    .byte 0x0f,0x84 ; .long .LBB0_245-.-4       # je .LBB0_245
.LBB0_244:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Detect_newer_SemVer_439aaa15-.-4 # lea rcx, [rip + A_Detect_newer_SemVer_439aaa15]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8f,0x01,0x00,0x00        # mov r9d, 399
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_245:
    .byte 0xff,0xc0                            # inc eax
    .byte 0xf3,0x0f,0x6f,0x84,0x24,0x6c,0x6f,0x01,0x00 # movdqu xmm0, xmmword ptr [rsp + 94060]
    .byte 0xf3,0x0f,0x6f,0x8c,0x24,0x7c,0x6f,0x01,0x00 # movdqu xmm1, xmmword ptr [rsp + 94076]
    .byte 0x66,0x0f,0x74,0x0d ; .long __xmm@0070697a2e3436782d6e69772d342e33-.-4 # pcmpeqb xmm1, xmmword ptr [rip + __xmm@0070697a2e3436782d6e69772d342e33]
    .byte 0x66,0x0f,0x74,0x05 ; .long __xmm@2e322d656e696863614d6567616d4978-.-4 # pcmpeqb xmm0, xmmword ptr [rip + __xmm@2e322d656e696863614d6567616d4978]
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x66,0x0f,0xdb,0xc1                  # pand xmm0, xmm1
    .byte 0x66,0x0f,0xd7,0xc0                  # pmovmskb eax, xmm0
    .byte 0x3d,0xff,0xff,0x00,0x00             # cmp eax, 65535
    .byte 0x0f,0x84 ; .long .LBB0_247-.-4       # je .LBB0_247
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Updater_selects_xImageMachine_x6_62bd9bee-.-4 # lea rcx, [rip + A_Updater_selects_xImageMachine_x6_62bd9bee]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x93,0x01,0x00,0x00        # mov r9d, 403
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_247:
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_download_zip_aa529bfc-.-4 # lea r9, [rip + W_s_download_zip_aa529bfc]
    .byte 0x48,0x8d,0xb4,0x24,0xf8,0x20,0x00,0x00 # lea rsi, [rsp + 8440]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_249-.-4       # je .LBB0_249
    .byte 0x48,0x8d,0x0d ; .long A_abc_a4d066d9-.-4 # lea rcx, [rip + A_abc_a4d066d9]
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
.LBB0_249:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x83,0xbc,0x24,0xf0,0x6f,0x01,0x00,0x03 # cmp qword ptr [rsp + 94192], 3
    .byte 0x0f,0x85 ; .long .LBB0_251-.-4       # jne .LBB0_251
    .byte 0x48,0x8d,0x8c,0x24,0xf8,0x20,0x00,0x00 # lea rcx, [rsp + 8440]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x5b,0x01,0x00 # lea rdx, [rsp + 88992]
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_252-.-4       # jne .LBB0_252
.LBB0_251:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Selected_asset_digest_and_length_d9a9c225-.-4 # lea rcx, [rip + A_Selected_asset_digest_and_length_d9a9c225]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x9a,0x01,0x00,0x00        # mov r9d, 410
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_252:
    .byte 0x48,0xff,0x84,0x24,0xf0,0x6f,0x01,0x00 # inc qword ptr [rsp + 94192]
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xf8,0x20,0x00,0x00 # lea rcx, [rsp + 8440]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x5b,0x01,0x00 # lea rdx, [rsp + 88992]
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_254-.-4       # je .LBB0_254
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Truncated_update_is_rejected_82537f10-.-4 # lea rcx, [rip + A_Truncated_update_is_rejected_82537f10]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x9c,0x01,0x00,0x00        # mov r9d, 412
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_254:
    .byte 0x48,0xff,0x8c,0x24,0xf0,0x6f,0x01,0x00 # dec qword ptr [rsp + 94192]
    .byte 0xc6,0x84,0x24,0xf8,0x6f,0x01,0x00,0x30 # mov byte ptr [rsp + 94200], 48
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xf8,0x20,0x00,0x00 # lea rcx, [rsp + 8440]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x5b,0x01,0x00 # lea rdx, [rsp + 88992]
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_256-.-4       # je .LBB0_256
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Wrong_update_digest_is_rejected_76e73008-.-4 # lea rcx, [rip + A_Wrong_update_digest_is_rejected_76e73008]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x9f,0x01,0x00,0x00        # mov r9d, 415
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_256:
    .byte 0xc6,0x84,0x24,0xf8,0x6f,0x01,0x00,0x00 # mov byte ptr [rsp + 94200], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xf8,0x20,0x00,0x00 # lea rcx, [rsp + 8440]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x5b,0x01,0x00 # lea rsi, [rsp + 88992]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_258-.-4       # je .LBB0_258
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Missing_update_digest_is_rejecte_a5084c23-.-4 # lea rcx, [rip + A_Missing_update_digest_is_rejecte_a5084c23]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa1,0x01,0x00,0x00        # mov r9d, 417
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_258:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xc6,0x44,0x24,0x28,0x01             # mov byte ptr [rsp + 40], 1
    .byte 0x48,0x8d,0x0d ; .long A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d-.-4 # lea rcx, [rip + A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xupdate_parse_release_json-.-4 # call xupdate_parse_release_json
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_260-.-4       # jne .LBB0_260
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Installed_updater_parses_release_2f7f0fcf-.-4 # lea rcx, [rip + A_Installed_updater_parses_release_2f7f0fcf]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa3,0x01,0x00,0x00        # mov r9d, 419
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_260:
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0xf3,0x0f,0x6f,0x84,0x24,0x6c,0x6f,0x01,0x00 # movdqu xmm0, xmmword ptr [rsp + 94060]
    .byte 0xf3,0x0f,0x6f,0x8c,0x24,0x7a,0x6f,0x01,0x00 # movdqu xmm1, xmmword ptr [rsp + 94074]
    .byte 0x66,0x0f,0x74,0x0d ; .long __xmm@006578652e342e332e322d7075746553-.-4 # pcmpeqb xmm1, xmmword ptr [rip + __xmm@006578652e342e332e322d7075746553]
    .byte 0x66,0x0f,0x74,0x05 ; .long __xmm@65532d656e696863614d6567616d4978-.-4 # pcmpeqb xmm0, xmmword ptr [rip + __xmm@65532d656e696863614d6567616d4978]
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x66,0x0f,0xdb,0xc1                  # pand xmm0, xmm1
    .byte 0x66,0x0f,0xd7,0xc8                  # pmovmskb ecx, xmm0
    .byte 0x81,0xf9,0xff,0xff,0x00,0x00        # cmp ecx, 65535
    .byte 0x0f,0x84 ; .long .LBB0_262-.-4       # je .LBB0_262
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Installed_x64_selects_x64_instal_8433beb5-.-4 # lea rcx, [rip + A_Installed_x64_selects_x64_instal_8433beb5]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa7,0x01,0x00,0x00        # mov r9d, 423
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_262:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x80,0xbc,0x24,0xf8,0x6f,0x01,0x00,0x00 # cmp byte ptr [rsp + 94200], 0
    .byte 0x0f,0x85 ; .long .LBB0_264-.-4       # jne .LBB0_264
    .byte 0x48,0x83,0xbc,0x24,0xf0,0x6f,0x01,0x00,0x00 # cmp qword ptr [rsp + 94192], 0
    .byte 0x0f,0x84 ; .long .LBB0_265-.-4       # je .LBB0_265
.LBB0_264:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Installer_cannot_inherit_a_diffe_e89e4650-.-4 # lea rcx, [rip + A_Installer_cannot_inherit_a_diffe_e89e4650]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xa9,0x01,0x00,0x00        # mov r9d, 425
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_265:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xc6,0x44,0x24,0x28,0x00             # mov byte ptr [rsp + 40], 0
    .byte 0x48,0x8d,0x0d ; .long A_tag_name_v2_3_4_assets_browser_d_f89841bb-.-4 # lea rcx, [rip + A_tag_name_v2_3_4_assets_browser_d_f89841bb]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xupdate_parse_release_json-.-4 # call xupdate_parse_release_json
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_268-.-4       # je .LBB0_268
    .byte 0x80,0xbc,0x24,0x39,0x70,0x01,0x00,0x00 # cmp byte ptr [rsp + 94265], 0
    .byte 0x0f,0x85 ; .long .LBB0_268-.-4       # jne .LBB0_268
    .byte 0x80,0xbc,0x24,0x6c,0x6d,0x01,0x00,0x00 # cmp byte ptr [rsp + 93548], 0
    .byte 0x0f,0x84 ; .long .LBB0_269-.-4       # je .LBB0_269
.LBB0_268:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Standard_xImage_releases_cannot__cdaed49f-.-4 # lea rcx, [rip + A_Standard_xImage_releases_cannot__cdaed49f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xac,0x01,0x00,0x00        # mov r9d, 428
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_269:
    .byte 0x48,0x8d,0x15 ; .long .L__const.main.pbuf-.-4 # lea rdx, [rip + .L__const.main.pbuf]
    .byte 0x48,0x8d,0xb4,0x24,0xbc,0x17,0x01,0x00 # lea rsi, [rsp + 71612]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_271-.-4       # jne .LBB0_271
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_In_place_path_normalization_succ_e6a10a69-.-4 # lea rcx, [rip + A_In_place_path_normalization_succ_e6a10a69]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb0,0x01,0x00,0x00        # mov r9d, 432
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_271:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x15 ; .long W_C_Users_Sample_User_OneDrive_Exa_cd431411-.-4 # lea rdx, [rip + W_C_Users_Sample_User_OneDrive_Exa_cd431411]
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_273-.-4       # je .LBB0_273
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_In_place_normalized_path_preserv_4e0f1d59-.-4 # lea rcx, [rip + A_In_place_normalized_path_preserv_4e0f1d59]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb2,0x01,0x00,0x00        # mov r9d, 434
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_273:
    .byte 0x48,0x8d,0x15 ; .long .L__const.main.fbuf-.-4 # lea rdx, [rip + .L__const.main.fbuf]
    .byte 0x48,0x8d,0xb4,0x24,0xf0,0x1e,0x00,0x00 # lea rsi, [rsp + 7920]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x48,0x8d,0xbc,0x24,0xe0,0x1c,0x00,0x00 # lea rdi, [rsp + 7392]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_275-.-4       # jne .LBB0_275
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Parent_dir_extraction_succeeds_f_cf2f9bc8-.-4 # lea rcx, [rip + A_Parent_dir_extraction_succeeds_f_cf2f9bc8]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb6,0x01,0x00,0x00        # mov r9d, 438
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_275:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x15 ; .long W_C_Users_Sample_User_OneDrive_Exa_cd431411-.-4 # lea rdx, [rip + W_C_Users_Sample_User_OneDrive_Exa_cd431411]
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x1c,0x00,0x00 # lea rcx, [rsp + 7392]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_277-.-4       # je .LBB0_277
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Parent_dir_matches_containing_fo_d1ba042c-.-4 # lea rcx, [rip + A_Parent_dir_matches_containing_fo_d1ba042c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb8,0x01,0x00,0x00        # mov r9d, 440
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_277:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x1e,0x00,0x00 # lea rcx, [rsp + 7920]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_279-.-4       # jne .LBB0_279
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_In_place_parent_dir_extraction_s_6c94bd3d-.-4 # lea rcx, [rip + A_In_place_parent_dir_extraction_s_6c94bd3d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xbb,0x01,0x00,0x00        # mov r9d, 443
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_279:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x1e,0x00,0x00 # lea rcx, [rsp + 7920]
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x1c,0x00,0x00 # lea rdx, [rsp + 7392]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_281-.-4       # je .LBB0_281
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_In_place_parent_dir_matches_out__2d61547e-.-4 # lea rcx, [rip + A_In_place_parent_dir_matches_out__2d61547e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xbc,0x01,0x00,0x00        # mov r9d, 444
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_281:
    .byte 0x48,0x8d,0x15 ; .long .L__const.main.root_file-.-4 # lea rdx, [rip + .L__const.main.root_file]
    .byte 0x4c,0x8d,0xbc,0x24,0xd8,0x1a,0x00,0x00 # lea r15, [rsp + 6872]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_283-.-4       # je .LBB0_283
    .byte 0x48,0x8d,0x15 ; .long W_C_4f07e6f9-.-4 # lea rdx, [rip + W_C_4f07e6f9]
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x1a,0x00,0x00 # lea rcx, [rsp + 6872]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_284-.-4       # je .LBB0_284
.LBB0_283:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Drive_root_file_resolves_to_driv_1f06b984-.-4 # lea rcx, [rip + A_Drive_root_file_resolves_to_driv_1f06b984]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc1,0x01,0x00,0x00        # mov r9d, 449
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_284:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0x41,0xb9,0x40,0x42,0x0f,0x00        # mov r9d, 1000000
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_286-.-4       # je .LBB0_286
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Auto_update_disabled_skips_check_1b69b831-.-4 # lea rcx, [rip + A_Auto_update_disabled_skips_check_1b69b831]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc4,0x01,0x00,0x00        # mov r9d, 452
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_286:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0x41,0xb8,0x40,0x42,0x0f,0x00        # mov r8d, 1000000
    .byte 0x41,0xb9,0x41,0x42,0x0f,0x00        # mov r9d, 1000001
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_288-.-4       # jne .LBB0_288
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Every_Launch_checks_on_startup_4e335d7f-.-4 # lea rcx, [rip + A_Every_Launch_checks_on_startup_4e335d7f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc5,0x01,0x00,0x00        # mov r9d, 453
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_288:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x00             # mov byte ptr [rsp + 32], 0
    .byte 0x41,0xb8,0x40,0x42,0x0f,0x00        # mov r8d, 1000000
    .byte 0x41,0xb9,0xc8,0x55,0x0f,0x00        # mov r9d, 1005000
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_290-.-4       # je .LBB0_290
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Every_Launch_does_not_re_check_o_973d6ffa-.-4 # lea rcx, [rip + A_Every_Launch_does_not_re_check_o_973d6ffa]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc6,0x01,0x00,0x00        # mov r9d, 454
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_290:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x00             # mov byte ptr [rsp + 32], 0
    .byte 0x41,0xb9,0x40,0x42,0x0f,0x00        # mov r9d, 1000000
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_292-.-4       # jne .LBB0_292
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Never_checked_triggers_immediate_f0f771ff-.-4 # lea rcx, [rip + A_Never_checked_triggers_immediate_f0f771ff]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc7,0x01,0x00,0x00        # mov r9d, 455
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_292:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x01             # mov byte ptr [rsp + 32], 1
    .byte 0x41,0xb8,0x40,0x42,0x0f,0x00        # mov r8d, 1000000
    .byte 0x41,0xb9,0xb0,0x85,0x10,0x00        # mov r9d, 1082800
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_294-.-4       # je .LBB0_294
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Interval_not_elapsed_skips_check_13ccba8d-.-4 # lea rcx, [rip + A_Interval_not_elapsed_skips_check_13ccba8d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc8,0x01,0x00,0x00        # mov r9d, 456
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_294:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x00             # mov byte ptr [rsp + 32], 0
    .byte 0x41,0xb8,0x40,0x42,0x0f,0x00        # mov r8d, 1000000
    .byte 0x41,0xb9,0xc0,0x93,0x10,0x00        # mov r9d, 1086400
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_296-.-4       # jne .LBB0_296
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Interval_elapsed_triggers_check_5e4c9764-.-4 # lea rcx, [rip + A_Interval_elapsed_triggers_check_5e4c9764]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc9,0x01,0x00,0x00        # mov r9d, 457
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_296:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0xc6,0x44,0x24,0x20,0x00             # mov byte ptr [rsp + 32], 0
    .byte 0x41,0xb8,0x40,0x42,0x0f,0x00        # mov r8d, 1000000
    .byte 0x41,0xb9,0x58,0x3e,0x0f,0x00        # mov r9d, 999000
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xba,0xa8,0x00,0x00,0x00             # mov edx, 168
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_298-.-4       # jne .LBB0_298
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Backward_clock_jump_triggers_che_08b67b3f-.-4 # lea rcx, [rip + A_Backward_clock_jump_triggers_che_08b67b3f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xca,0x01,0x00,0x00        # mov r9d, 458
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_298:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0xf0,0x1e,0x00,0x00 # lea rdx, [rsp + 7920]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xb9,0x9f,0x86,0x01,0x00             # mov ecx, 99999
    .byte 0xe8 ; .long xupdate_create_apply_script-.-4 # call xupdate_create_apply_script
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_300-.-4       # jne .LBB0_300
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Generate_self_update_apply_scrip_df8917e4-.-4 # lea rcx, [rip + A_Generate_self_update_apply_scrip_df8917e4]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xce,0x01,0x00,0x00        # mov r9d, 462
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_300:
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x1e,0x00,0x00 # lea rcx, [rsp + 7920]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0xff,0x15 ; .long __imp_GetTickCount-.-4 # call qword ptr [rip + __imp_GetTickCount]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x8d,0x0d ; .long W_Software_xImageMachine_TestSandb_6a3d5ab4-.-4 # lea r9, [rip + W_Software_xImageMachine_TestSandb_6a3d5ab4]
    .byte 0x48,0x8d,0xb4,0x24,0xd8,0x19,0x00,0x00 # lea rsi, [rsp + 6616]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x0d ; .long W_C_Program_Files_xImageMachine_xI_3b24019f-.-4 # lea rcx, [rip + W_C_Program_Files_xImageMachine_xI_3b24019f]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_register_file_assocs-.-4 # call xsettings_register_file_assocs
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_302-.-4       # jne .LBB0_302
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Register_Windows_file_associatio_d9bed8fa-.-4 # lea rcx, [rip + A_Register_Windows_file_associatio_d9bed8fa]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xd5,0x01,0x00,0x00        # mov r9d, 469
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_302:
    .byte 0x48,0x8d,0xbc,0x24,0xbc,0x17,0x01,0x00 # lea rdi, [rsp + 71612]
    .byte 0x41,0xb8,0x00,0x04,0x00,0x00        # mov r8d, 1024
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xc7,0x84,0x24,0xd0,0x17,0x00,0x00,0x00,0x04,0x00,0x00 # mov dword ptr [rsp + 6096], 1024
    .byte 0xc7,0x84,0x24,0xc8,0x15,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 5576], 0
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_jpg_OpenWithProgids_dcb50fdf-.-4 # lea r9, [rip + W_s_Classes_jpg_OpenWithProgids_dcb50fdf]
    .byte 0x48,0x8d,0x9c,0x24,0xe0,0x1c,0x00,0x00 # lea rbx, [rsp + 7392]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_304-.-4       # jne .LBB0_304
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x44,0x24,0x20        # movdqu xmmword ptr [rsp + 32], xmm0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_Image_53d18813-.-4 # lea rdx, [rip + W_xImageMachine_Image_53d18813]
    .byte 0x4c,0x8d,0x8c,0x24,0xc8,0x15,0x00,0x00 # lea r9, [rsp + 5576]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_305-.-4       # je .LBB0_305
.LBB0_304:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_jpg_OpenWithProgids_contains_xIm_cbf4628f-.-4 # lea rcx, [rip + A_jpg_OpenWithProgids_contains_xIm_cbf4628f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xdd,0x01,0x00,0x00        # mov r9d, 477
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_305:
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x84 ; .long .LBB0_307-.-4       # je .LBB0_307
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
.LBB0_307:
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_RegisteredApplications_71e759dd-.-4 # lea r9, [rip + W_s_RegisteredApplications_71e759dd]
    .byte 0x48,0x8d,0x9c,0x24,0xe0,0x1c,0x00,0x00 # lea rbx, [rsp + 7392]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x4c,0x8d,0xa4,0x24,0xd0,0x17,0x00,0x00 # lea r12, [rsp + 6096]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_310-.-4       # jne .LBB0_310
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_a3b5be7f-.-4 # lea rdx, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4c,0x8d,0x8c,0x24,0xc8,0x15,0x00,0x00 # lea r9, [rsp + 5576]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_309-.-4      # je .LBB0_309
.LBB0_310:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_RegisteredApplications_points_to_e1227908-.-4 # lea rcx, [rip + A_RegisteredApplications_points_to_e1227908]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xe4,0x01,0x00,0x00        # mov r9d, 484
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_311:
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x84 ; .long .LBB0_313-.-4       # je .LBB0_313
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
.LBB0_313:
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_xImageMachine_Image_sh_6ba9b0a6-.-4 # lea r9, [rip + W_s_Classes_xImageMachine_Image_sh_6ba9b0a6]
    .byte 0x48,0x8d,0x9c,0x24,0xe0,0x1c,0x00,0x00 # lea rbx, [rsp + 7392]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc7,0x84,0x24,0xd0,0x17,0x00,0x00,0x00,0x04,0x00,0x00 # mov dword ptr [rsp + 6096], 1024
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_317-.-4       # jne .LBB0_317
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x4c,0x89,0x64,0x24,0x28             # mov qword ptr [rsp + 40], r12
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x8c,0x24,0xc8,0x15,0x00,0x00 # lea r9, [rsp + 5576]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_315-.-4      # je .LBB0_315
.LBB0_317:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_ProgID_open_command_includes_exe_71800440-.-4 # lea rcx, [rip + A_ProgID_open_command_includes_exe_71800440]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xec,0x01,0x00,0x00        # mov r9d, 492
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_318:
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x84 ; .long .LBB0_320-.-4       # je .LBB0_320
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
.LBB0_320:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsettings_unregister_file_assocs-.-4 # call xsettings_unregister_file_assocs
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Classes_xImageMachine_Image_b0b2fe4c-.-4 # lea r9, [rip + W_s_Classes_xImageMachine_Image_b0b2fe4c]
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x1c,0x00,0x00 # lea rsi, [rsp + 7392]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x85 ; .long .LBB0_322-.-4       # jne .LBB0_322
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Unregister_removes_xImageMachine_60c9380b-.-4 # lea rcx, [rip + A_Unregister_removes_xImageMachine_60c9380b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xf2,0x01,0x00,0x00        # mov r9d, 498
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_322:
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6872]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x84 ; .long .LBB0_324-.-4       # je .LBB0_324
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
.LBB0_324:
    .byte 0x48,0x8d,0x94,0x24,0xd8,0x19,0x00,0x00 # lea rdx, [rsp + 6616]
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0xff,0x15 ; .long __imp_RegDeleteTreeW-.-4 # call qword ptr [rip + __imp_RegDeleteTreeW]
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_dim_test_png_ae44368e-.-4 # lea r9, [rip + W_s_dim_test_png_ae44368e]
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x1c,0x00,0x00 # lea rcx, [rsp + 7392]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_dim_test_bmp_e408b08f-.-4 # lea r9, [rip + W_s_dim_test_bmp_e408b08f]
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x1a,0x00,0x00 # lea rcx, [rsp + 6872]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_portrait_test_jpg_ab580ba3-.-4 # lea r9, [rip + W_s_portrait_test_jpg_ab580ba3]
    .byte 0x48,0x8d,0x8c,0x24,0xd0,0x17,0x00,0x00 # lea rcx, [rsp + 6096]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xb9,0x40,0x01,0x00,0x00             # mov ecx, 320
    .byte 0xba,0xb4,0x00,0x00,0x00             # mov edx, 180
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .p2align 4
.LBB0_325:  # loop
    .byte 0x8d,0x14,0x09                       # lea edx, [rcx + rcx]
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .p2align 4
.LBB0_326:                              .byte 0x45,0x8b,0x57,0x08                  # mov r10d, dword ptr [r15 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x57,0x10                  # add r10, qword ptr [r15 + 16]
    .byte 0x47,0x88,0x0c,0x4a                  # mov byte ptr [r10 + 2*r9], r9b
    .byte 0x43,0x88,0x54,0x4a,0x01             # mov byte ptr [r10 + 2*r9 + 1], dl
    .byte 0x47,0x88,0x44,0x4a,0x02             # mov byte ptr [r10 + 2*r9 + 2], r8b
    .byte 0x43,0xc6,0x44,0x4a,0x03,0xff        # mov byte ptr [r10 + 2*r9 + 3], -1
    .byte 0x45,0x8b,0x57,0x08                  # mov r10d, dword ptr [r15 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x57,0x10                  # add r10, qword ptr [r15 + 16]
    .byte 0x45,0x8d,0x59,0x02                  # lea r11d, [r9 + 2]
    .byte 0x47,0x88,0x5c,0x4a,0x04             # mov byte ptr [r10 + 2*r9 + 4], r11b
    .byte 0x43,0x88,0x54,0x4a,0x05             # mov byte ptr [r10 + 2*r9 + 5], dl
    .byte 0x45,0x8d,0x58,0x01                  # lea r11d, [r8 + 1]
    .byte 0x47,0x88,0x5c,0x4a,0x06             # mov byte ptr [r10 + 2*r9 + 6], r11b
    .byte 0x43,0xc6,0x44,0x4a,0x07,0xff        # mov byte ptr [r10 + 2*r9 + 7], -1
    .byte 0x49,0x83,0xc1,0x04                  # add r9, 4
    .byte 0x41,0x80,0xc0,0x02                  # add r8b, 2
    .byte 0x49,0x81,0xf9,0x80,0x02,0x00,0x00   # cmp r9, 640
    .byte 0x0f,0x85 ; .long .LBB0_326-.-4       # jne .LBB0_326
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x81,0xf9,0xb4,0x00,0x00,0x00   # cmp rcx, 180
    .byte 0x0f,0x85 ; .long .LBB0_325-.-4       # jne .LBB0_325
    .byte 0xb9,0xb4,0x00,0x00,0x00             # mov ecx, 180
    .byte 0xba,0x40,0x01,0x00,0x00             # mov edx, 320
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .p2align 4
.LBB0_329:  # loop
    .byte 0x8d,0x14,0x09                       # lea edx, [rcx + rcx]
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .p2align 4
.LBB0_330:                              .byte 0x45,0x8b,0x54,0x24,0x08             # mov r10d, dword ptr [r12 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x54,0x24,0x10             # add r10, qword ptr [r12 + 16]
    .byte 0x47,0x88,0x0c,0x4a                  # mov byte ptr [r10 + 2*r9], r9b
    .byte 0x43,0x88,0x54,0x4a,0x01             # mov byte ptr [r10 + 2*r9 + 1], dl
    .byte 0x47,0x88,0x44,0x4a,0x02             # mov byte ptr [r10 + 2*r9 + 2], r8b
    .byte 0x43,0xc6,0x44,0x4a,0x03,0xff        # mov byte ptr [r10 + 2*r9 + 3], -1
    .byte 0x45,0x8b,0x54,0x24,0x08             # mov r10d, dword ptr [r12 + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x03,0x54,0x24,0x10             # add r10, qword ptr [r12 + 16]
    .byte 0x45,0x8d,0x59,0x02                  # lea r11d, [r9 + 2]
    .byte 0x47,0x88,0x5c,0x4a,0x04             # mov byte ptr [r10 + 2*r9 + 4], r11b
    .byte 0x43,0x88,0x54,0x4a,0x05             # mov byte ptr [r10 + 2*r9 + 5], dl
    .byte 0x45,0x8d,0x58,0x01                  # lea r11d, [r8 + 1]
    .byte 0x47,0x88,0x5c,0x4a,0x06             # mov byte ptr [r10 + 2*r9 + 6], r11b
    .byte 0x43,0xc6,0x44,0x4a,0x07,0xff        # mov byte ptr [r10 + 2*r9 + 7], -1
    .byte 0x49,0x83,0xc1,0x04                  # add r9, 4
    .byte 0x41,0x80,0xc0,0x02                  # add r8b, 2
    .byte 0x49,0x81,0xf9,0x68,0x01,0x00,0x00   # cmp r9, 360
    .byte 0x0f,0x85 ; .long .LBB0_330-.-4       # jne .LBB0_330
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x81,0xf9,0x40,0x01,0x00,0x00   # cmp rcx, 320
    .byte 0x0f,0x85 ; .long .LBB0_329-.-4      # jne .LBB0_329
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x1c,0x00,0x00 # lea rdx, [rsp + 7392]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_334-.-4       # jne .LBB0_334
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_PNG_for_dimension_thumbnail_b546281a-.-4 # lea rcx, [rip + A_Save_PNG_for_dimension_thumbnail_b546281a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x00,0x02,0x00,0x00        # mov r9d, 512
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_334:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0xd8,0x1a,0x00,0x00 # lea rdx, [rsp + 6872]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_336-.-4       # jne .LBB0_336
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_BMP_for_dimension_tests_fabc27b3-.-4 # lea rcx, [rip + A_Save_BMP_for_dimension_tests_fabc27b3]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x01,0x02,0x00,0x00        # mov r9d, 513
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_336:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x8d,0xac,0x24,0xd0,0x17,0x00,0x00 # lea r13, [rsp + 6096]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_338-.-4       # jne .LBB0_338
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Save_portrait_JPEG_for_thumbnail_4ba9da07-.-4 # lea rcx, [rip + A_Save_portrait_JPEG_for_thumbnail_4ba9da07]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x02,0x02,0x00,0x00        # mov r9d, 514
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_338:
    .byte 0xc7,0x84,0x24,0xa0,0x0b,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2976], 0
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x2a,0x00,0x00 # lea rcx, [rsp + 10784]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x0b,0x00,0x00 # lea rdx, [rsp + 2976]
    .byte 0x4c,0x8d,0x84,0x24,0x98,0x09,0x00,0x00 # lea r8, [rsp + 2456]
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_341-.-4       # je .LBB0_341
    .byte 0x83,0xbc,0x24,0xa0,0x0b,0x00,0x00,0x64 # cmp dword ptr [rsp + 2976], 100
    .byte 0x0f,0x85 ; .long .LBB0_341-.-4       # jne .LBB0_341
    .byte 0x83,0xbc,0x24,0x98,0x09,0x00,0x00,0x50 # cmp dword ptr [rsp + 2456], 80
    .byte 0x0f,0x84 ; .long .LBB0_342-.-4       # je .LBB0_342
.LBB0_341:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_JPEG_header_dimensions_36ed25cb-.-4 # lea rcx, [rip + A_Fast_JPEG_header_dimensions_36ed25cb]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x05,0x02,0x00,0x00        # mov r9d, 517
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_342:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x1c,0x00,0x00 # lea rsi, [rsp + 7392]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x0b,0x00,0x00 # lea rdx, [rsp + 2976]
    .byte 0x4c,0x8d,0x84,0x24,0x98,0x09,0x00,0x00 # lea r8, [rsp + 2456]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_345-.-4       # je .LBB0_345
    .byte 0x81,0xbc,0x24,0xa0,0x0b,0x00,0x00,0x40,0x01,0x00,0x00 # cmp dword ptr [rsp + 2976], 320
    .byte 0x0f,0x85 ; .long .LBB0_345-.-4       # jne .LBB0_345
    .byte 0x81,0xbc,0x24,0x98,0x09,0x00,0x00,0xb4,0x00,0x00,0x00 # cmp dword ptr [rsp + 2456], 180
    .byte 0x0f,0x84 ; .long .LBB0_346-.-4       # je .LBB0_346
.LBB0_345:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_PNG_header_dimensions_bc75389f-.-4 # lea rcx, [rip + A_Fast_PNG_header_dimensions_bc75389f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x06,0x02,0x00,0x00        # mov r9d, 518
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_346:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x1a,0x00,0x00 # lea rcx, [rsp + 6872]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x0b,0x00,0x00 # lea rdx, [rsp + 2976]
    .byte 0x4c,0x8d,0x84,0x24,0x98,0x09,0x00,0x00 # lea r8, [rsp + 2456]
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_349-.-4       # je .LBB0_349
    .byte 0x81,0xbc,0x24,0xa0,0x0b,0x00,0x00,0x40,0x01,0x00,0x00 # cmp dword ptr [rsp + 2976], 320
    .byte 0x0f,0x85 ; .long .LBB0_349-.-4       # jne .LBB0_349
    .byte 0x81,0xbc,0x24,0x98,0x09,0x00,0x00,0xb4,0x00,0x00,0x00 # cmp dword ptr [rsp + 2456], 180
    .byte 0x0f,0x84 ; .long .LBB0_350-.-4       # je .LBB0_350
.LBB0_349:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_BMP_header_dimensions_a40ab3d3-.-4 # lea rcx, [rip + A_Fast_BMP_header_dimensions_a40ab3d3]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x02,0x00,0x00        # mov r9d, 519
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_350:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x28,0x00,0x00 # lea rcx, [rsp + 10264]
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x0b,0x00,0x00 # lea rdx, [rsp + 2976]
    .byte 0x4c,0x8d,0x84,0x24,0x98,0x09,0x00,0x00 # lea r8, [rsp + 2456]
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_353-.-4       # je .LBB0_353
    .byte 0x83,0xbc,0x24,0xa0,0x0b,0x00,0x00,0x64 # cmp dword ptr [rsp + 2976], 100
    .byte 0x0f,0x85 ; .long .LBB0_353-.-4       # jne .LBB0_353
    .byte 0x83,0xbc,0x24,0x98,0x09,0x00,0x00,0x50 # cmp dword ptr [rsp + 2456], 80
    .byte 0x0f,0x84 ; .long .LBB0_354-.-4       # je .LBB0_354
.LBB0_353:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_TGA_header_dimensions_c840b48c-.-4 # lea rcx, [rip + A_Fast_TGA_header_dimensions_c840b48c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x08,0x02,0x00,0x00        # mov r9d, 520
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_354:
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_tcache_test_a8a03641-.-4 # lea r9, [rip + W_s_tcache_test_a8a03641]
    .byte 0x48,0x8d,0xbc,0x24,0xc8,0x15,0x00,0x00 # lea rdi, [rsp + 5576]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xb9,0x00,0x00,0x00,0x08             # mov ecx, 134217728
    .byte 0xba,0x80,0x3e,0x00,0x00             # mov edx, 16000
    .byte 0xe8 ; .long xthumb_cache_set_limits-.-4 # call xthumb_cache_set_limits
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xthumb_cache_init-.-4   # call xthumb_cache_init
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xc7,0x84,0x24,0x88,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1416], 0
    .byte 0x48,0x8d,0xbc,0x24,0x88,0x05,0x00,0x00 # lea rdi, [rsp + 1416]
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x8d,0x9c,0x24,0x90,0x07,0x00,0x00 # lea rbx, [rsp + 1936]
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x44,0x24,0x28        # movdqu xmmword ptr [rsp + 40], xmm0
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0xc7,0x44,0x24,0x40,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 146
    .byte 0xc7,0x44,0x24,0x38,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 160
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_generate_thumbnail_ex-.-4 # call ximg_generate_thumbnail_ex
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_359-.-4       # je .LBB0_359
    .byte 0x81,0xbc,0x24,0x90,0x07,0x00,0x00,0x40,0x01,0x00,0x00 # cmp dword ptr [rsp + 1936], 320
    .byte 0x0f,0x85 ; .long .LBB0_359-.-4       # jne .LBB0_359
    .byte 0x81,0xbc,0x24,0x88,0x05,0x00,0x00,0xb4,0x00,0x00,0x00 # cmp dword ptr [rsp + 1416], 180
    .byte 0x0f,0x85 ; .long .LBB0_359-.-4       # jne .LBB0_359
    .byte 0x81,0x3e,0xa0,0x00,0x00,0x00        # cmp dword ptr [rsi], 160
    .byte 0x0f,0x85 ; .long .LBB0_359-.-4       # jne .LBB0_359
    .byte 0x83,0x7e,0x04,0x5a                  # cmp dword ptr [rsi + 4], 90
    .byte 0x0f,0x84 ; .long .LBB0_360-.-4       # je .LBB0_360
.LBB0_359:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Landscape_thumbnail_fits_160x146_08effd8b-.-4 # lea rcx, [rip + A_Landscape_thumbnail_fits_160x146_08effd8b]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x13,0x02,0x00,0x00        # mov r9d, 531
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_360:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xc7,0x84,0x24,0x88,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1416], 0
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x44,0x24,0x28        # movdqu xmmword ptr [rsp + 40], xmm0
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0xc7,0x44,0x24,0x40,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 146
    .byte 0xc7,0x44,0x24,0x38,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 160
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_generate_thumbnail_ex-.-4 # call ximg_generate_thumbnail_ex
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_365-.-4       # je .LBB0_365
    .byte 0x81,0xbc,0x24,0x90,0x07,0x00,0x00,0xb4,0x00,0x00,0x00 # cmp dword ptr [rsp + 1936], 180
    .byte 0x0f,0x85 ; .long .LBB0_365-.-4       # jne .LBB0_365
    .byte 0x81,0xbc,0x24,0x88,0x05,0x00,0x00,0x40,0x01,0x00,0x00 # cmp dword ptr [rsp + 1416], 320
    .byte 0x0f,0x85 ; .long .LBB0_365-.-4       # jne .LBB0_365
    .byte 0x81,0x3e,0xa0,0x00,0x00,0x00        # cmp dword ptr [rsi], 160
    .byte 0x0f,0x8f ; .long .LBB0_365-.-4       # jg .LBB0_365
    .byte 0x81,0x7e,0x04,0x92,0x00,0x00,0x00   # cmp dword ptr [rsi + 4], 146
    .byte 0x0f,0x84 ; .long .LBB0_366-.-4       # je .LBB0_366
.LBB0_365:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Portrait_thumbnail_fits_160x146__38ef87f7-.-4 # lea rcx, [rip + A_Portrait_thumbnail_fits_160x146__38ef87f7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x19,0x02,0x00,0x00        # mov r9d, 537
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_366:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0x48,0x8d,0xb4,0x24,0xc8,0x15,0x00,0x00 # lea rsi, [rsp + 5576]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xthumb_cache_init-.-4   # call xthumb_cache_init
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 896], 0
    .byte 0x48,0xc7,0x84,0x24,0xb0,0x0f,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 4016], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x0f,0x00,0x00 # lea rdx, [rsp + 4016]
    .byte 0xe8 ; .long xthumb_cache_stats-.-4  # call xthumb_cache_stats
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xbc,0x24,0x80,0x03,0x00,0x00,0x02 # cmp dword ptr [rsp + 896], 2
    .byte 0x0f,0x8c ; .long .LBB0_368-.-4       # jl .LBB0_368
    .byte 0x48,0x83,0xbc,0x24,0xb0,0x0f,0x00,0x00,0x00 # cmp qword ptr [rsp + 4016], 0
    .byte 0x0f,0x85 ; .long .LBB0_369-.-4       # jne .LBB0_369
.LBB0_368:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Disk_thumbnail_cache_persists_en_f029ffdc-.-4 # lea rcx, [rip + A_Disk_thumbnail_cache_persists_en_f029ffdc]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x21,0x02,0x00,0x00        # mov r9d, 545
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_369:
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xc7,0x84,0x24,0x88,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1416], 0
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x89,0x5c,0x24,0x48             # mov qword ptr [rsp + 72], rbx
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x44,0x24,0x28        # movdqu xmmword ptr [rsp + 40], xmm0
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0xc7,0x44,0x24,0x40,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 64], 146
    .byte 0xc7,0x44,0x24,0x38,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 160
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_generate_thumbnail_ex-.-4 # call ximg_generate_thumbnail_ex
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_373-.-4       # je .LBB0_373
    .byte 0x81,0xbc,0x24,0x90,0x07,0x00,0x00,0xb4,0x00,0x00,0x00 # cmp dword ptr [rsp + 1936], 180
    .byte 0x0f,0x85 ; .long .LBB0_373-.-4       # jne .LBB0_373
    .byte 0x81,0xbc,0x24,0x88,0x05,0x00,0x00,0x40,0x01,0x00,0x00 # cmp dword ptr [rsp + 1416], 320
    .byte 0x0f,0x85 ; .long .LBB0_373-.-4       # jne .LBB0_373
    .byte 0x81,0x7f,0x04,0x92,0x00,0x00,0x00   # cmp dword ptr [rdi + 4], 146
    .byte 0x0f,0x84 ; .long .LBB0_374-.-4       # je .LBB0_374
.LBB0_373:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Cached_thumbnail_reload_returns__8a3eb390-.-4 # lea rcx, [rip + A_Cached_thumbnail_reload_returns__8a3eb390]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x26,0x02,0x00,0x00        # mov r9d, 550
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_374:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xe8 ; .long xthumb_cache_clear-.-4  # call xthumb_cache_clear
    .byte 0xb9,0x00,0x80,0x00,0x00             # mov ecx, 32768
    .byte 0xba,0x0c,0x00,0x00,0x00             # mov edx, 12
    .byte 0xe8 ; .long xthumb_cache_set_limits-.-4 # call xthumb_cache_set_limits
    .byte 0x48,0x8d,0xbc,0x24,0xbc,0x17,0x01,0x00 # lea rdi, [rsp + 71612]
    .byte 0x41,0xb8,0x00,0x10,0x00,0x00        # mov r8d, 4096
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xb2,0x5a                            # mov dl, 90
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x48,0x8d,0x1d ; .long W_C_photos_img_03d_jpg_6b4b22e5-.-4 # lea rbx, [rip + W_C_photos_img_03d_jpg_6b4b22e5]
    .byte 0x4c,0x8d,0xac,0x24,0xc0,0x13,0x00,0x00 # lea r13, [rsp + 5056]
    .p2align 4
.LBB0_375:  # inner loop
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x85,0x50,0xc3,0x00,0x00   # lea r8, [rbp + 50000]
    .byte 0x48,0x8d,0x95,0x10,0x27,0x00,0x00   # lea rdx, [rbp + 10000]
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x66,0xc7,0x44,0x24,0x40,0x00,0x01   # mov word ptr [rsp + 64], 256
    .byte 0x66,0xc7,0x44,0x24,0x38,0x00,0x00   # mov word ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0xb8,0x0b,0x00,0x00 # mov dword ptr [rsp + 48], 3000
    .byte 0xc7,0x44,0x24,0x28,0xa0,0x0f,0x00,0x00 # mov dword ptr [rsp + 40], 4000
    .byte 0xc7,0x44,0x24,0x20,0x00,0x10,0x00,0x00 # mov dword ptr [rsp + 32], 4096
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long xthumb_cache_store-.-4  # call xthumb_cache_store
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x48,0x83,0xfd,0x14                  # cmp rbp, 20
    .byte 0x0f,0x85 ; .long .LBB0_375-.-4       # jne .LBB0_375
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x0f,0x00,0x00 # lea rdx, [rsp + 4016]
    .byte 0xe8 ; .long xthumb_cache_stats-.-4  # call xthumb_cache_stats
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xbc,0x24,0x80,0x03,0x00,0x00,0x0c # cmp dword ptr [rsp + 896], 12
    .byte 0x0f,0x8f ; .long .LBB0_378-.-4       # jg .LBB0_378
    .byte 0x48,0x81,0xbc,0x24,0xb0,0x0f,0x00,0x00,0x01,0x80,0x00,0x00 # cmp qword ptr [rsp + 4016], 32769
    .byte 0x0f,0x82 ; .long .LBB0_379-.-4       # jb .LBB0_379
.LBB0_378:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Bounded_cache_enforces_max_entri_fc909156-.-4 # lea rcx, [rip + A_Bounded_cache_enforces_max_entri_fc909156]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x35,0x02,0x00,0x00        # mov r9d, 565
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_379:
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_xthumbs_v1_dat_98652149-.-4 # lea r9, [rip + W_s_xthumbs_v1_dat_98652149]
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x13,0x00,0x00 # lea rsi, [rsp + 5056]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x84,0x24,0xb8,0x11,0x00,0x00 # lea r8, [rsp + 4536]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesExW-.-4 # call qword ptr [rip + __imp_GetFileAttributesExW]
    .byte 0x44,0x8b,0x84,0x24,0xd4,0x11,0x00,0x00 # mov r8d, dword ptr [rsp + 4564]
    .byte 0x8b,0x94,0x24,0xd8,0x11,0x00,0x00   # mov edx, dword ptr [rsp + 4568]
    .byte 0x8b,0x0d ; .long g_tests_run-.-4    # mov ecx, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x89,0x0d ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], ecx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x48,0x8d,0xac,0x24,0x58,0xcf,0x00,0x00 # lea rbp, [rsp + 53080]
    .byte 0x0f,0x84 ; .long .LBB0_381-.-4       # je .LBB0_381
    .byte 0x49,0xc1,0xe0,0x20                  # shl r8, 32
    .byte 0x4c,0x09,0xc2                       # or rdx, r8
    .byte 0x48,0x81,0xfa,0x01,0x80,0x00,0x00   # cmp rdx, 32769
    .byte 0x0f,0x82 ; .long .LBB0_382-.-4       # jb .LBB0_382
.LBB0_381:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Disk_cache_compaction_reclaims_r_ecc1d0f3-.-4 # lea rcx, [rip + A_Disk_cache_compaction_reclaims_r_ecc1d0f3]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x3d,0x02,0x00,0x00        # mov r9d, 573
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x0d ; .long g_tests_run-.-4    # mov ecx, dword ptr [rip + g_tests_run]
.LBB0_382:
    .byte 0x48,0xc7,0x84,0x24,0xa8,0x0d,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 3496], 0
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0xc7,0x44,0x24,0x7c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 0
    .byte 0xc7,0x44,0x24,0x78,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 120], 0
    .byte 0x66,0xc7,0x44,0x24,0x74,0x00,0x00   # mov word ptr [rsp + 116], 0
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x89,0x0d ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], ecx
    .byte 0x48,0x8d,0x74,0x24,0x74             # lea rsi, [rsp + 116]
    .byte 0x48,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], rsi
    .byte 0x48,0x8d,0x7c,0x24,0x78             # lea rdi, [rsp + 120]
    .byte 0x48,0x89,0x7c,0x24,0x30             # mov qword ptr [rsp + 48], rdi
    .byte 0x48,0x8d,0x5c,0x24,0x7c             # lea rbx, [rsp + 124]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x4c,0x8d,0xac,0x24,0x78,0x01,0x00,0x00 # lea r13, [rsp + 376]
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0x8d,0x0d ; .long W_C_photos_img_019_jpg_23acfafd-.-4 # lea rcx, [rip + W_C_photos_img_019_jpg_23acfafd]
    .byte 0x4c,0x8d,0x8c,0x24,0xa8,0x0d,0x00,0x00 # lea r9, [rsp + 3496]
    .byte 0xba,0x9f,0x86,0x01,0x00             # mov edx, 99999
    .byte 0x41,0xb8,0x63,0xc3,0x00,0x00        # mov r8d, 50019
    .byte 0xe8 ; .long xthumb_cache_lookup-.-4 # call xthumb_cache_lookup
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_384-.-4       # je .LBB0_384
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Cache_invalidates_when_file_size_e1288393-.-4 # lea rcx, [rip + A_Cache_invalidates_when_file_size_e1288393]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x42,0x02,0x00,0x00        # mov r9d, 578
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_384:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], rsi
    .byte 0x48,0x89,0x7c,0x24,0x30             # mov qword ptr [rsp + 48], rdi
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x4c,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], r13
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0x8d,0x0d ; .long W_C_photos_img_019_jpg_23acfafd-.-4 # lea rcx, [rip + W_C_photos_img_019_jpg_23acfafd]
    .byte 0x4c,0x8d,0x8c,0x24,0xa8,0x0d,0x00,0x00 # lea r9, [rsp + 3496]
    .byte 0xba,0x23,0x27,0x00,0x00             # mov edx, 10019
    .byte 0x41,0xb8,0x63,0xc3,0x00,0x00        # mov r8d, 50019
    .byte 0xe8 ; .long xthumb_cache_lookup-.-4 # call xthumb_cache_lookup
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_389-.-4       # je .LBB0_389
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x0d,0x00,0x00 # mov rcx, qword ptr [rsp + 3496]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x84 ; .long .LBB0_389-.-4       # je .LBB0_389
    .byte 0x81,0xbc,0x24,0x78,0x01,0x00,0x00,0x00,0x10,0x00,0x00 # cmp dword ptr [rsp + 376], 4096
    .byte 0x0f,0x85 ; .long .LBB0_389-.-4       # jne .LBB0_389
    .byte 0x81,0x7c,0x24,0x7c,0xa0,0x0f,0x00,0x00 # cmp dword ptr [rsp + 124], 4000
    .byte 0x0f,0x85 ; .long .LBB0_389-.-4       # jne .LBB0_389
    .byte 0x81,0x7c,0x24,0x78,0xb8,0x0b,0x00,0x00 # cmp dword ptr [rsp + 120], 3000
    .byte 0x0f,0x84 ; .long .LBB0_390-.-4       # je .LBB0_390
.LBB0_389:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Cache_hits_for_newest_un_evicted_a286a27e-.-4 # lea rcx, [rip + A_Cache_hits_for_newest_un_evicted_a286a27e]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x45,0x02,0x00,0x00        # mov r9d, 581
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x0d,0x00,0x00 # mov rcx, qword ptr [rsp + 3496]
.LBB0_390:
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xe8 ; .long xthumb_cache_clear-.-4  # call xthumb_cache_clear
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x0f,0x00,0x00 # lea rdx, [rsp + 4016]
    .byte 0xe8 ; .long xthumb_cache_stats-.-4  # call xthumb_cache_stats
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x83,0xbc,0x24,0x80,0x03,0x00,0x00,0x00 # cmp dword ptr [rsp + 896], 0
    .byte 0x0f,0x85 ; .long .LBB0_392-.-4       # jne .LBB0_392
    .byte 0x48,0x83,0xbc,0x24,0xb0,0x0f,0x00,0x00,0x00 # cmp qword ptr [rsp + 4016], 0
    .byte 0x0f,0x84 ; .long .LBB0_393-.-4       # je .LBB0_393
.LBB0_392:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Clear_cache_removes_all_entries__6cd54144-.-4 # lea rcx, [rip + A_Clear_cache_removes_all_entries__6cd54144]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x4a,0x02,0x00,0x00        # mov r9d, 586
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_393:
    .byte 0xe8 ; .long xthumb_cache_shutdown-.-4 # call xthumb_cache_shutdown
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x40,0x10                  # mov rax, qword ptr [rax + 16]
    .byte 0xc6,0x00,0x0b                       # mov byte ptr [rax], 11
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x01,0x16                  # mov byte ptr [rax + 1], 22
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x02,0x21                  # mov byte ptr [rax + 2], 33
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x03,0xff                  # mov byte ptr [rax + 3], -1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_398-.-4       # je .LBB0_398
    .byte 0x83,0x3f,0x02                       # cmp dword ptr [rdi], 2
    .byte 0x0f,0x85 ; .long .LBB0_398-.-4       # jne .LBB0_398
    .byte 0x83,0x7f,0x04,0x04                  # cmp dword ptr [rdi + 4], 4
    .byte 0x0f,0x85 ; .long .LBB0_398-.-4       # jne .LBB0_398
    .byte 0x48,0x8b,0x47,0x10                  # mov rax, qword ptr [rdi + 16]
    .byte 0x80,0x78,0x04,0x0b                  # cmp byte ptr [rax + 4], 11
    .byte 0x0f,0x85 ; .long .LBB0_398-.-4       # jne .LBB0_398
    .byte 0x80,0x78,0x06,0x21                  # cmp byte ptr [rax + 6], 33
    .byte 0x0f,0x84 ; .long .LBB0_399-.-4       # je .LBB0_399
.LBB0_398:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Tiled_rotate90_CW_preserves_exac_70e54940-.-4 # lea rcx, [rip + A_Tiled_rotate90_CW_preserves_exac_70e54940]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x53,0x02,0x00,0x00        # mov r9d, 595
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_399:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_404-.-4       # je .LBB0_404
    .byte 0x83,0x3b,0x04                       # cmp dword ptr [rbx], 4
    .byte 0x0f,0x85 ; .long .LBB0_404-.-4       # jne .LBB0_404
    .byte 0x83,0x7b,0x04,0x02                  # cmp dword ptr [rbx + 4], 2
    .byte 0x0f,0x85 ; .long .LBB0_404-.-4       # jne .LBB0_404
    .byte 0x48,0x8b,0x43,0x10                  # mov rax, qword ptr [rbx + 16]
    .byte 0x80,0x38,0x0b                       # cmp byte ptr [rax], 11
    .byte 0x0f,0x85 ; .long .LBB0_404-.-4       # jne .LBB0_404
    .byte 0x80,0x78,0x02,0x21                  # cmp byte ptr [rax + 2], 33
    .byte 0x0f,0x84 ; .long .LBB0_405-.-4       # je .LBB0_405
.LBB0_404:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Tiled_rotate90_CCW_restores_exac_8b574371-.-4 # lea rcx, [rip + A_Tiled_rotate90_CCW_restores_exac_8b574371]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x57,0x02,0x00,0x00        # mov r9d, 599
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_405:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x0d ; .long W_C_art_design_psd_69ccad0b-.-4 # lea rcx, [rip + W_C_art_design_psd_69ccad0b]
    .byte 0xe8 ; .long ximg_is_supported_file-.-4 # call ximg_is_supported_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_407-.-4       # jne .LBB0_407
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_psd_is_recognized_as_supported_6fb4a885-.-4 # lea rcx, [rip + A_psd_is_recognized_as_supported_6fb4a885]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x61,0x02,0x00,0x00        # mov r9d, 609
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_407:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x0d ; .long W_C_art_poster_psb_a64da059-.-4 # lea rcx, [rip + W_C_art_poster_psb_a64da059]
    .byte 0xe8 ; .long ximg_is_supported_file-.-4 # call ximg_is_supported_file
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_409-.-4       # jne .LBB0_409
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_psb_is_recognized_as_supported_50b0eb4d-.-4 # lea rcx, [rip + A_psb_is_recognized_as_supported_50b0eb4d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x62,0x02,0x00,0x00        # mov r9d, 610
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_409:
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_rgb_psd_a05d8000-.-4 # lea r9, [rip + W_s_test_rgb_psd_a05d8000]
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x1c,0x00,0x00 # lea rsi, [rsp + 7392]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.r-.-4 # lea rcx, [rip + .L__const.main.r]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.g-.-4 # lea rcx, [rip + .L__const.main.g]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.b-.-4 # lea rcx, [rip + .L__const.main.b]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xc7,0x44,0x24,0x7c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 0
    .byte 0xc7,0x44,0x24,0x78,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 120], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x54,0x24,0x7c             # lea rdx, [rsp + 124]
    .byte 0x4c,0x8d,0x44,0x24,0x78             # lea r8, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_412-.-4       # je .LBB0_412
    .byte 0x83,0x7c,0x24,0x7c,0x02             # cmp dword ptr [rsp + 124], 2
    .byte 0x0f,0x85 ; .long .LBB0_412-.-4       # jne .LBB0_412
    .byte 0x83,0x7c,0x24,0x78,0x02             # cmp dword ptr [rsp + 120], 2
    .byte 0x0f,0x84 ; .long .LBB0_413-.-4       # je .LBB0_413
.LBB0_412:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_PSD_header_dimensions_cc5d8ed7-.-4 # lea rcx, [rip + A_Fast_PSD_header_dimensions_cc5d8ed7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x75,0x02,0x00,0x00        # mov r9d, 629
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_413:
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x1c,0x00,0x00 # lea rcx, [rsp + 7392]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x84 ; .long .LBB0_429-.-4       # je .LBB0_429
    .byte 0x83,0x3e,0x02                       # cmp dword ptr [rsi], 2
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x83,0x7e,0x04,0x02                  # cmp dword ptr [rsi + 4], 2
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x48,0x8b,0x4e,0x10                  # mov rcx, qword ptr [rsi + 16]
    .byte 0x80,0x39,0x00                       # cmp byte ptr [rcx], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x01,0x00                  # cmp byte ptr [rcx + 1], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x02,0xff                  # cmp byte ptr [rcx + 2], -1
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x03,0xff                  # cmp byte ptr [rcx + 3], -1
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x04,0x00                  # cmp byte ptr [rcx + 4], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x05,0xff                  # cmp byte ptr [rcx + 5], -1
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x06,0x00                  # cmp byte ptr [rcx + 6], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x08,0xff                  # cmp byte ptr [rcx + 8], -1
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x09,0x00                  # cmp byte ptr [rcx + 9], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x0a,0x00                  # cmp byte ptr [rcx + 10], 0
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x0c,0x64                  # cmp byte ptr [rcx + 12], 100
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x0d,0x96                  # cmp byte ptr [rcx + 13], -106
    .byte 0x0f,0x85 ; .long .LBB0_429-.-4       # jne .LBB0_429
    .byte 0x80,0x79,0x0e,0xc8                  # cmp byte ptr [rcx + 14], -56
    .byte 0x0f,0x84 ; .long .LBB0_430-.-4       # je .LBB0_430
.LBB0_429:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_8_bit_RGB_Raw_PSD_decodes_exact__b5bcff26-.-4 # lea rcx, [rip + A_8_bit_RGB_Raw_PSD_decodes_exact__b5bcff26]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x7c,0x02,0x00,0x00        # mov r9d, 636
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x05 ; .long g_tests_run-.-4    # mov eax, dword ptr [rip + g_tests_run]
.LBB0_430:
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_tests_run-.-4    # mov dword ptr [rip + g_tests_run], eax
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x1c,0x00,0x00 # lea rdx, [rsp + 7392]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x5a,0x00,0x00,0x00        # mov r8d, 90
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_432-.-4       # je .LBB0_432
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_ximg_save_refuses_to_overwrite_P_ef3d41ad-.-4 # lea rcx, [rip + A_ximg_save_refuses_to_overwrite_P_ef3d41ad]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x7d,0x02,0x00,0x00        # mov r9d, 637
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_432:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_rle_alpha_psd_4ac476fb-.-4 # lea r9, [rip + W_s_test_rle_alpha_psd_4ac476fb]
    .byte 0x48,0x8d,0xb4,0x24,0xd8,0x1a,0x00,0x00 # lea rsi, [rsp + 6872]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x04,0x00             # mov r8w, 4
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x06 # mov dword ptr [rsp + 71612], 100663296
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 71612], 33554432
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xff,0xff # mov word ptr [rsp + 71612], -1
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x01 # mov word ptr [rsp + 71612], 256
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0x48,0x8d,0x9c,0x24,0xbc,0x17,0x01,0x00 # lea rbx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x02 # mov word ptr [rsp + 71612], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x0a # mov word ptr [rsp + 71612], 2813
    .byte 0x48,0x8d,0x9c,0x24,0xbc,0x17,0x01,0x00 # lea rbx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x14 # mov word ptr [rsp + 71612], 5373
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x1e # mov word ptr [rsp + 71612], 7933
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x28 # mov word ptr [rsp + 71612], 10493
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x32 # mov word ptr [rsp + 71612], 13053
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x3c # mov word ptr [rsp + 71612], 15613
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0x80 # mov word ptr [rsp + 71612], -32515
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xfd,0xff # mov word ptr [rsp + 71612], -3
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_443-.-4       # je .LBB0_443
    .byte 0x83,0x3e,0x04                       # cmp dword ptr [rsi], 4
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x83,0x7e,0x04,0x02                  # cmp dword ptr [rsi + 4], 2
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0x0a                  # cmp byte ptr [rax + 2], 10
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x80,0x78,0x01,0x1e                  # cmp byte ptr [rax + 1], 30
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x80,0x38,0x32                       # cmp byte ptr [rax], 50
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x3a,0x48,0x03                       # cmp cl, byte ptr [rax + 3]
    .byte 0x0f,0x81 ; .long .LBB0_443-.-4       # jno .LBB0_443
    .byte 0x80,0x78,0x12,0x14                  # cmp byte ptr [rax + 18], 20
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x80,0x78,0x11,0x28                  # cmp byte ptr [rax + 17], 40
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x80,0x78,0x10,0x3c                  # cmp byte ptr [rax + 16], 60
    .byte 0x0f,0x85 ; .long .LBB0_443-.-4       # jne .LBB0_443
    .byte 0x80,0x78,0x13,0xff                  # cmp byte ptr [rax + 19], -1
    .byte 0x0f,0x84 ; .long .LBB0_444-.-4       # je .LBB0_444
.LBB0_443:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_8_bit_RGBA_RLE_PSD_with_negative_a729fdba-.-4 # lea rcx, [rip + A_8_bit_RGBA_RLE_PSD_with_negative_a729fdba]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x9b,0x02,0x00,0x00        # mov r9d, 667
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_444:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_user_alpha_psd_06bfe228-.-4 # lea r9, [rip + W_s_test_user_alpha_psd_06bfe228]
    .byte 0x48,0x8d,0xb4,0x24,0xd0,0x17,0x00,0x00 # lea rsi, [rsp + 6096]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x04,0x00             # mov r8w, 4
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x06 # mov dword ptr [rsp + 71612], 100663296
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 71612], 33554432
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x01 # mov word ptr [rsp + 71612], 256
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.data-.-4 # lea rcx, [rip + .L__const.main.data]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x08,0x00,0x00,0x00        # mov r8d, 8
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_449-.-4       # je .LBB0_449
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0x50                  # cmp byte ptr [rax + 2], 80
    .byte 0x0f,0x85 ; .long .LBB0_449-.-4       # jne .LBB0_449
    .byte 0x80,0x78,0x01,0x64                  # cmp byte ptr [rax + 1], 100
    .byte 0x0f,0x85 ; .long .LBB0_449-.-4       # jne .LBB0_449
    .byte 0x80,0x38,0x78                       # cmp byte ptr [rax], 120
    .byte 0x0f,0x85 ; .long .LBB0_449-.-4       # jne .LBB0_449
    .byte 0x80,0x78,0x03,0xff                  # cmp byte ptr [rax + 3], -1
    .byte 0x0f,0x84 ; .long .LBB0_450-.-4       # je .LBB0_450
.LBB0_449:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Positive_layer_count_treats_extr_b6c92f02-.-4 # lea rcx, [rip + A_Positive_layer_count_treats_extr_b6c92f02]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb1,0x02,0x00,0x00        # mov r9d, 689
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_450:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_16bit_psd_ad6b23e2-.-4 # lea r9, [rip + W_s_test_16bit_psd_ad6b23e2]
    .byte 0x48,0x8d,0xb4,0x24,0xc8,0x15,0x00,0x00 # lea rsi, [rsp + 5576]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x10,0x00   # mov word ptr [rsp + 40], 16
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xff,0xff # mov word ptr [rsp + 71612], -1
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x80,0x00 # mov word ptr [rsp + 71612], 128
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0xff,0xff # mov word ptr [rsp + 71612], -1
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x80,0x00 # mov word ptr [rsp + 71612], 128
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_457-.-4       # je .LBB0_457
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0xff                  # cmp byte ptr [rax + 2], -1
    .byte 0x0f,0x85 ; .long .LBB0_457-.-4       # jne .LBB0_457
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x3a,0x48,0x01                       # cmp cl, byte ptr [rax + 1]
    .byte 0x0f,0x81 ; .long .LBB0_457-.-4       # jno .LBB0_457
    .byte 0x80,0x38,0x00                       # cmp byte ptr [rax], 0
    .byte 0x0f,0x85 ; .long .LBB0_457-.-4       # jne .LBB0_457
    .byte 0x80,0x78,0x06,0x00                  # cmp byte ptr [rax + 6], 0
    .byte 0x0f,0x85 ; .long .LBB0_457-.-4       # jne .LBB0_457
    .byte 0x80,0x78,0x05,0xff                  # cmp byte ptr [rax + 5], -1
    .byte 0x0f,0x85 ; .long .LBB0_457-.-4       # jne .LBB0_457
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x3a,0x48,0x04                       # cmp cl, byte ptr [rax + 4]
    .byte 0x0f,0x80 ; .long .LBB0_458-.-4       # jo .LBB0_458
.LBB0_457:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_16_bit_RGB_PSD_converts_big_endi_8c7208f9-.-4 # lea rcx, [rip + A_16_bit_RGB_PSD_converts_big_endi_8c7208f9]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xc4,0x02,0x00,0x00        # mov r9d, 708
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_458:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_32bit_zip_pred_psd_c81de41e-.-4 # lea r9, [rip + W_s_test_32bit_zip_pred_psd_c81de41e]
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x13,0x00,0x00 # lea rsi, [rsp + 5056]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x20,0x00   # mov word ptr [rsp + 40], 32
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x03 # mov word ptr [rsp + 71612], 768
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xb8,0x3f,0xc1,0x80,0x80             # mov eax, 2155921727
    .byte 0x48,0x89,0x84,0x24,0xbc,0x17,0x01,0x00 # mov qword ptr [rsp + 71612], rax
    .byte 0xc6,0x84,0x24,0xc4,0x17,0x01,0x00,0x00 # mov byte ptr [rsp + 71620], 0
    .byte 0x48,0xb8,0x3f,0xc1,0x80,0x80,0x00,0x00,0x00,0x3e # movabs rax, 4467570832507453759
    .byte 0x48,0x89,0x84,0x24,0xc5,0x17,0x01,0x00 # mov qword ptr [rsp + 71621], rax
    .byte 0xc7,0x84,0x24,0xcd,0x17,0x01,0x00,0xc2,0x5b,0xa5,0x2d # mov dword ptr [rsp + 71629], 765811650
    .byte 0x66,0xc7,0x84,0x24,0xd1,0x17,0x01,0x00,0xd3,0x90 # mov word ptr [rsp + 71633], -28461
    .byte 0xc6,0x84,0x24,0xd3,0x17,0x01,0x00,0x70 # mov byte ptr [rsp + 71635], 112
    .byte 0x48,0x8d,0x0d ; .long .L__const.wr_zlib_stored.hdr-.-4 # lea rcx, [rip + .L__const.wr_zlib_stored.hdr]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xbb,0x01,0x00,0x00,0x00             # mov ebx, 1
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long fputc-.-4               # call fputc
    .byte 0xc7,0x84,0x24,0xb8,0x11,0x00,0x00,0x18,0x00,0xe7,0xff # mov dword ptr [rsp + 4536], -1638376
    .byte 0x48,0x8d,0x8c,0x24,0xb8,0x11,0x00,0x00 # lea rcx, [rsp + 4536]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x18,0x00,0x00,0x00        # mov r8d, 24
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xb9,0x71,0x80,0x07,0x80             # mov ecx, 2147975281
    .byte 0x31,0xd2                            # xor edx, edx
    .p2align 4
.LBB0_459:  # inner loop
    .byte 0x44,0x0f,0xb6,0x84,0x14,0xbc,0x17,0x01,0x00 # movzx r8d, byte ptr [rsp + rdx + 71612]
    .byte 0x44,0x01,0xc3                       # add ebx, r8d
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4c,0x0f,0xaf,0xc1                  # imul r8, rcx
    .byte 0x49,0xc1,0xe8,0x2f                  # shr r8, 47
    .byte 0x45,0x69,0xc0,0xf1,0xff,0x00,0x00   # imul r8d, r8d, 65521
    .byte 0x44,0x29,0xc3                       # sub ebx, r8d
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x4c,0x0f,0xaf,0xc1                  # imul r8, rcx
    .byte 0x49,0xc1,0xe8,0x2f                  # shr r8, 47
    .byte 0x45,0x69,0xc0,0xf1,0xff,0x00,0x00   # imul r8d, r8d, 65521
    .byte 0x44,0x29,0xc0                       # sub eax, r8d
    .byte 0x44,0x0f,0xb6,0x84,0x14,0xbd,0x17,0x01,0x00 # movzx r8d, byte ptr [rsp + rdx + 71613]
    .byte 0x41,0x01,0xd8                       # add r8d, ebx
    .byte 0x4d,0x69,0xc8,0x1f,0x00,0x02,0x00   # imul r9, r8, 131103
    .byte 0x49,0xc1,0xe9,0x21                  # shr r9, 33
    .byte 0x45,0x69,0xc9,0xf1,0xff,0x00,0x00   # imul r9d, r9d, 65521
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x44,0x29,0xcb                       # sub ebx, r9d
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x4c,0x69,0xc0,0x1f,0x00,0x02,0x00   # imul r8, rax, 131103
    .byte 0x49,0xc1,0xe8,0x21                  # shr r8, 33
    .byte 0x45,0x69,0xc0,0xf1,0xff,0x00,0x00   # imul r8d, r8d, 65521
    .byte 0x44,0x29,0xc0                       # sub eax, r8d
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x48,0x83,0xfa,0x18                  # cmp rdx, 24
    .byte 0x0f,0x85 ; .long .LBB0_459-.-4       # jne .LBB0_459
    .byte 0x88,0xa4,0x24,0xb8,0x11,0x00,0x00   # mov byte ptr [rsp + 4536], ah
    .byte 0x88,0x84,0x24,0xb9,0x11,0x00,0x00   # mov byte ptr [rsp + 4537], al
    .byte 0x88,0xbc,0x24,0xba,0x11,0x00,0x00   # mov byte ptr [rsp + 4538], bh
    .byte 0x88,0x9c,0x24,0xbb,0x11,0x00,0x00   # mov byte ptr [rsp + 4539], bl
    .byte 0x48,0x8d,0x8c,0x24,0xb8,0x11,0x00,0x00 # lea rcx, [rsp + 4536]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x13,0x00,0x00 # lea rcx, [rsp + 5056]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_467-.-4       # je .LBB0_467
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0xff                  # cmp byte ptr [rax + 2], -1
    .byte 0x0f,0x85 ; .long .LBB0_467-.-4       # jne .LBB0_467
    .byte 0x80,0x78,0x01,0x00                  # cmp byte ptr [rax + 1], 0
    .byte 0x0f,0x85 ; .long .LBB0_467-.-4       # jne .LBB0_467
    .byte 0x0f,0xb6,0x08                       # movzx ecx, byte ptr [rax]
    .byte 0x80,0xc1,0x83                       # add cl, -125
    .byte 0x80,0xf9,0x05                       # cmp cl, 5
    .byte 0x0f,0x87 ; .long .LBB0_467-.-4       # ja .LBB0_467
    .byte 0x80,0x78,0x06,0x00                  # cmp byte ptr [rax + 6], 0
    .byte 0x0f,0x85 ; .long .LBB0_467-.-4       # jne .LBB0_467
    .byte 0x80,0x78,0x05,0xff                  # cmp byte ptr [rax + 5], -1
    .byte 0x0f,0x85 ; .long .LBB0_467-.-4       # jne .LBB0_467
    .byte 0x80,0x78,0x04,0x00                  # cmp byte ptr [rax + 4], 0
    .byte 0x0f,0x84 ; .long .LBB0_468-.-4       # je .LBB0_468
.LBB0_467:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_32_bit_float_HDR_RGB_PSD_with_ZI_ce046d95-.-4 # lea rcx, [rip + A_32_bit_float_HDR_RGB_PSD_with_ZI_ce046d95]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xe9,0x02,0x00,0x00        # mov r9d, 745
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_468:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_cmyk_psd_13125f70-.-4 # lea r9, [rip + W_s_test_cmyk_psd_13125f70]
    .byte 0x48,0x8d,0xb4,0x24,0xb8,0x11,0x00,0x00 # lea rsi, [rsp + 4536]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x04,0x00   # mov word ptr [rsp + 48], 4
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x04,0x00             # mov r8w, 4
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.c_ch-.-4 # lea rcx, [rip + .L__const.main.c_ch]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x1d ; .long .L__const.main.y_ch-.-4 # lea rbx, [rip + .L__const.main.y_ch]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.k_ch-.-4 # lea rcx, [rip + .L__const.main.k_ch]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_481-.-4       # je .LBB0_481
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x38,0xff                       # cmp byte ptr [rax], -1
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x01,0xff                  # cmp byte ptr [rax + 1], -1
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x02,0xff                  # cmp byte ptr [rax + 2], -1
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x04,0x00                  # cmp byte ptr [rax + 4], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x05,0x00                  # cmp byte ptr [rax + 5], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x06,0x00                  # cmp byte ptr [rax + 6], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x08,0xff                  # cmp byte ptr [rax + 8], -1
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x09,0xff                  # cmp byte ptr [rax + 9], -1
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x0a,0x00                  # cmp byte ptr [rax + 10], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x0c,0x00                  # cmp byte ptr [rax + 12], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x0d,0x00                  # cmp byte ptr [rax + 13], 0
    .byte 0x0f,0x85 ; .long .LBB0_481-.-4       # jne .LBB0_481
    .byte 0x80,0x78,0x0e,0xff                  # cmp byte ptr [rax + 14], -1
    .byte 0x0f,0x84 ; .long .LBB0_482-.-4       # je .LBB0_482
.LBB0_481:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_8_bit_CMYK_PSD_converts_inverted_e3ad6d3d-.-4 # lea rcx, [rip + A_8_bit_CMYK_PSD_converts_inverted_e3ad6d3d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x02,0x03,0x00,0x00        # mov r9d, 770
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_482:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_idx_psd_74bb4b29-.-4 # lea r9, [rip + W_s_test_idx_psd_74bb4b29]
    .byte 0x48,0x8d,0xb4,0x24,0xb0,0x0f,0x00,0x00 # lea rsi, [rsp + 4016]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_bmp_psd_314494e9-.-4 # lea r9, [rip + W_s_test_bmp_psd_314494e9]
    .byte 0x48,0x8d,0x8c,0x24,0xa8,0x0d,0x00,0x00 # lea rcx, [rsp + 3496]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_lab_psd_ffae9d43-.-4 # lea r9, [rip + W_s_test_lab_psd_ffae9d43]
    .byte 0x48,0x8d,0x8c,0x24,0xa0,0x0b,0x00,0x00 # lea rcx, [rsp + 2976]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x02,0x00   # mov word ptr [rsp + 48], 2
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x01,0x00             # mov r8w, 1
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x03,0x00 # mov dword ptr [rsp + 71612], 196608
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x9c,0x24,0xbc,0x17,0x01,0x00 # lea rbx, [rsp + 71612]
    .byte 0x41,0xb8,0x00,0x03,0x00,0x00        # mov r8d, 768
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0xc7,0x84,0x24,0xbd,0x17,0x01,0x00,0x0a,0x28 # mov word ptr [rsp + 71613], 10250
    .byte 0x66,0xc7,0x84,0x24,0xbd,0x18,0x01,0x00,0x14,0x32 # mov word ptr [rsp + 71869], 12820
    .byte 0x66,0xc7,0x84,0x24,0xbd,0x19,0x01,0x00,0x1e,0x3c # mov word ptr [rsp + 72125], 15390
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x00,0x03,0x00,0x00        # mov r8d, 768
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x0e # mov dword ptr [rsp + 2456], 234881024
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long A_8BIM_8725d652-.-4 # lea rcx, [rip + A_8BIM_8725d652]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x04,0x17 # mov word ptr [rsp + 2456], 5892
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 2456], 33554432
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x02 # mov word ptr [rsp + 2456], 512
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.idx_px-.-4 # lea rcx, [rip + .L__const.main.idx_px]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_488-.-4       # je .LBB0_488
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0x0a                  # cmp byte ptr [rax + 2], 10
    .byte 0x0f,0x85 ; .long .LBB0_488-.-4       # jne .LBB0_488
    .byte 0x80,0x78,0x01,0x14                  # cmp byte ptr [rax + 1], 20
    .byte 0x0f,0x85 ; .long .LBB0_488-.-4       # jne .LBB0_488
    .byte 0x80,0x38,0x1e                       # cmp byte ptr [rax], 30
    .byte 0x0f,0x85 ; .long .LBB0_488-.-4       # jne .LBB0_488
    .byte 0x80,0x78,0x03,0xff                  # cmp byte ptr [rax + 3], -1
    .byte 0x0f,0x85 ; .long .LBB0_488-.-4       # jne .LBB0_488
    .byte 0x80,0x78,0x07,0x00                  # cmp byte ptr [rax + 7], 0
    .byte 0x0f,0x84 ; .long .LBB0_489-.-4       # je .LBB0_489
.LBB0_488:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Indexed_PSD_decodes_768_byte_pal_1d2af848-.-4 # lea rcx, [rip + A_Indexed_PSD_decodes_768_byte_pal_1d2af848]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x22,0x03,0x00,0x00        # mov r9d, 802
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_489:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0xb4,0x24,0xa8,0x0d,0x00,0x00 # lea rsi, [rsp + 3496]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x00,0x00   # mov word ptr [rsp + 48], 0
    .byte 0x66,0xc7,0x44,0x24,0x28,0x01,0x00   # mov word ptr [rsp + 40], 1
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x01,0x00             # mov r8w, 1
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xb9,0xa0,0xff,0xff,0xff             # mov ecx, -96
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long fputc-.-4               # call fputc
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_494-.-4       # je .LBB0_494
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x38,0x00                       # cmp byte ptr [rax], 0
    .byte 0x0f,0x85 ; .long .LBB0_494-.-4       # jne .LBB0_494
    .byte 0x80,0x78,0x04,0xff                  # cmp byte ptr [rax + 4], -1
    .byte 0x0f,0x85 ; .long .LBB0_494-.-4       # jne .LBB0_494
    .byte 0x80,0x78,0x08,0x00                  # cmp byte ptr [rax + 8], 0
    .byte 0x0f,0x85 ; .long .LBB0_494-.-4       # jne .LBB0_494
    .byte 0x80,0x78,0x0c,0xff                  # cmp byte ptr [rax + 12], -1
    .byte 0x0f,0x84 ; .long .LBB0_495-.-4       # je .LBB0_495
.LBB0_494:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_1_bit_Bitmap_PSD_unpacks_MSB_fir_4222c908-.-4 # lea rcx, [rip + A_1_bit_Bitmap_PSD_unpacks_MSB_fir_4222c908]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x31,0x03,0x00,0x00        # mov r9d, 817
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_495:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0xb4,0x24,0xa0,0x0b,0x00,0x00 # lea rsi, [rsp + 2976]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x09,0x00   # mov word ptr [rsp + 48], 9
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0xbc,0x17,0x01,0x00,0x00,0x00 # mov word ptr [rsp + 71612], 0
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.lp-.-4 # lea rcx, [rip + .L__const.main.lp]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x1d ; .long .L__const.main.bp-.-4 # lea rbx, [rip + .L__const.main.bp]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_502-.-4       # je .LBB0_502
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x38,0xfd                       # cmp byte ptr [rax], -3
    .byte 0x0f,0x82 ; .long .LBB0_502-.-4       # jb .LBB0_502
    .byte 0x80,0x78,0x01,0xfd                  # cmp byte ptr [rax + 1], -3
    .byte 0x0f,0x82 ; .long .LBB0_502-.-4       # jb .LBB0_502
    .byte 0x80,0x78,0x02,0xfd                  # cmp byte ptr [rax + 2], -3
    .byte 0x0f,0x82 ; .long .LBB0_502-.-4       # jb .LBB0_502
    .byte 0x80,0x78,0x04,0x00                  # cmp byte ptr [rax + 4], 0
    .byte 0x0f,0x85 ; .long .LBB0_502-.-4       # jne .LBB0_502
    .byte 0x80,0x78,0x05,0x00                  # cmp byte ptr [rax + 5], 0
    .byte 0x0f,0x85 ; .long .LBB0_502-.-4       # jne .LBB0_502
    .byte 0x80,0x78,0x06,0x00                  # cmp byte ptr [rax + 6], 0
    .byte 0x0f,0x84 ; .long .LBB0_503-.-4       # je .LBB0_503
.LBB0_502:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_8_bit_CIE_Lab_PSD_converts_white_7879cea5-.-4 # lea rcx, [rip + A_8_bit_CIE_Lab_PSD_converts_white_7879cea5]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x40,0x03,0x00,0x00        # mov r9d, 832
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_503:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_big_psb_b6b9425c-.-4 # lea r9, [rip + W_s_test_big_psb_b6b9425c]
    .byte 0x48,0x8d,0xb4,0x24,0xbc,0x17,0x01,0x00 # lea rsi, [rsp + 71612]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x01,0x00   # mov word ptr [rsp + 48], 1
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x02,0x00                  # mov dx, 2
    .byte 0x66,0x41,0xb8,0x01,0x00             # mov r8w, 1
    .byte 0x41,0xb9,0x03,0x00,0x00,0x00        # mov r9d, 3
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 2456], 0
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x01 # mov word ptr [rsp + 2456], 256
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x09,0x00,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 2456], 33554432
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.run-.-4 # lea rcx, [rip + .L__const.main.run]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x54,0x24,0x7c             # lea rdx, [rsp + 124]
    .byte 0x4c,0x8d,0x44,0x24,0x78             # lea r8, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_506-.-4       # je .LBB0_506
    .byte 0x83,0x7c,0x24,0x7c,0x03             # cmp dword ptr [rsp + 124], 3
    .byte 0x0f,0x85 ; .long .LBB0_506-.-4       # jne .LBB0_506
    .byte 0x83,0x7c,0x24,0x78,0x01             # cmp dword ptr [rsp + 120], 1
    .byte 0x0f,0x84 ; .long .LBB0_507-.-4       # je .LBB0_507
.LBB0_506:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fast_PSB_header_dimensions_05c3dda7-.-4 # lea rcx, [rip + A_Fast_PSB_header_dimensions_05c3dda7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x52,0x03,0x00,0x00        # mov r9d, 850
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_507:
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_511-.-4       # je .LBB0_511
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x38,0xb1                       # cmp byte ptr [rax], -79
    .byte 0x0f,0x85 ; .long .LBB0_511-.-4       # jne .LBB0_511
    .byte 0x80,0x78,0x01,0xb1                  # cmp byte ptr [rax + 1], -79
    .byte 0x0f,0x85 ; .long .LBB0_511-.-4       # jne .LBB0_511
    .byte 0x80,0x78,0x02,0xb1                  # cmp byte ptr [rax + 2], -79
    .byte 0x0f,0x84 ; .long .LBB0_512-.-4       # je .LBB0_512
.LBB0_511:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_PSB_v2_with_64_bit_lengths_and_3_350f9e6d-.-4 # lea rcx, [rip + A_PSB_v2_with_64_bit_lengths_and_3_350f9e6d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x55,0x03,0x00,0x00        # mov r9d, 853
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_512:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_nocompat_psd_49f66235-.-4 # lea r9, [rip + W_s_test_nocompat_psd_49f66235]
    .byte 0x48,0x8d,0xb4,0x24,0x98,0x09,0x00,0x00 # lea rsi, [rsp + 2456]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0x48,0x8d,0xb4,0x24,0x90,0x07,0x00,0x00 # lea rsi, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x12 # mov dword ptr [rsp + 1936], 301989888
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long A_8BIM_8725d652-.-4 # lea rcx, [rip + A_8BIM_8725d652]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x04,0x21 # mov word ptr [rsp + 1936], 8452
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x05 # mov dword ptr [rsp + 1936], 83886080
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x01 # mov dword ptr [rsp + 1936], 16777216
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 896], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0xaa # mov dword ptr [rsp + 1936], -1442840576
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0xa6 # mov dword ptr [rsp + 1936], -1509949440
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x02 # mov word ptr [rsp + 1936], 512
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x48,0x8d,0x3d ; .long A_8BIMnorm_09eb7678-.-4 # lea rdi, [rip + A_8BIMnorm_09eb7678]
    .byte 0x48,0x8d,0x9c,0x24,0x88,0x05,0x00,0x00 # lea rbx, [rsp + 1416]
    .p2align 4
.LBB0_513:  # inner loop
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 1936], 33554432
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x02 # mov dword ptr [rsp + 1936], 33554432
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x03 # mov word ptr [rsp + 1936], 768
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x06 # mov dword ptr [rsp + 1936], 100663296
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x01 # mov word ptr [rsp + 1936], 256
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x06 # mov dword ptr [rsp + 1936], 100663296
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x02 # mov word ptr [rsp + 1936], 512
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x06 # mov dword ptr [rsp + 1936], 100663296
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x08,0x00,0x00,0x00        # mov r8d, 8
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x88,0x05,0x00,0x00,0xff,0x00 # mov word ptr [rsp + 1416], 255
    .byte 0x44,0x88,0xa4,0x24,0x8a,0x05,0x00,0x00 # mov byte ptr [rsp + 1418], r12b
    .byte 0xc6,0x84,0x24,0x8b,0x05,0x00,0x00,0x00 # mov byte ptr [rsp + 1419], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x0c # mov dword ptr [rsp + 1936], 201326592
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x41,0xb4,0x02                       # mov r12b, 2
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x40,0xf6,0xc5,0x01                  # test bpl, 1
    .byte 0x0f,0x85 ; .long .LBB0_513-.-4      # jne .LBB0_513
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0x48,0x8d,0xb4,0x24,0x90,0x07,0x00,0x00 # lea rsi, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l0-.-4 # lea rcx, [rip + .L__const.main.l0]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l0+4-.-4 # lea rcx, [rip + .L__const.main.l0+4]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l0+8-.-4 # lea rcx, [rip + .L__const.main.l0+8]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0x48,0x8d,0xb4,0x24,0x90,0x07,0x00,0x00 # lea rsi, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l1-.-4 # lea rcx, [rip + .L__const.main.l1]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l1+4-.-4 # lea rcx, [rip + .L__const.main.l1+4]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.l1+8-.-4 # lea rcx, [rip + .L__const.main.l1+8]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1936], 0
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x98,0x07,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rsp + 1944], -1
    .byte 0x48,0xc7,0x84,0x24,0x90,0x07,0x00,0x00,0xff,0xff,0xff,0xff # mov qword ptr [rsp + 1936], -1
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x0c,0x00,0x00,0x00        # mov r8d, 12
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x09,0x00,0x00 # lea rcx, [rsp + 2456]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_518-.-4       # je .LBB0_518
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0x00                  # cmp byte ptr [rax + 2], 0
    .byte 0x0f,0x85 ; .long .LBB0_518-.-4       # jne .LBB0_518
    .byte 0x80,0x78,0x01,0xc8                  # cmp byte ptr [rax + 1], -56
    .byte 0x0f,0x85 ; .long .LBB0_518-.-4       # jne .LBB0_518
    .byte 0x80,0x38,0x32                       # cmp byte ptr [rax], 50
    .byte 0x0f,0x84 ; .long .LBB0_519-.-4       # je .LBB0_519
.LBB0_518:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Maximize_Compatibility_OFF_PSD_f_ac01eec2-.-4 # lea rcx, [rip + A_Maximize_Compatibility_OFF_PSD_f_ac01eec2]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8a,0x03,0x00,0x00        # mov r9d, 906
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_519:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x84,0x24,0x58,0xcf,0x00,0x00 # lea rax, [rsp + 53080]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_thumb_psd_932de2dc-.-4 # lea r9, [rip + W_s_test_thumb_psd_932de2dc]
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xb9,0xa0,0x00,0x00,0x00             # mov ecx, 160
    .byte 0xba,0x78,0x00,0x00,0x00             # mov edx, 120
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .p2align 4
.LBB0_520:  # loop
    .byte 0x8d,0x14,0x09                       # lea edx, [rcx + rcx]
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .p2align 4
.LBB0_521:                              .byte 0x44,0x8b,0x57,0x08                  # mov r10d, dword ptr [rdi + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4c,0x03,0x57,0x10                  # add r10, qword ptr [rdi + 16]
    .byte 0x47,0x88,0x0c,0x4a                  # mov byte ptr [r10 + 2*r9], r9b
    .byte 0x43,0x88,0x54,0x4a,0x01             # mov byte ptr [r10 + 2*r9 + 1], dl
    .byte 0x47,0x88,0x44,0x4a,0x02             # mov byte ptr [r10 + 2*r9 + 2], r8b
    .byte 0x43,0xc6,0x44,0x4a,0x03,0xff        # mov byte ptr [r10 + 2*r9 + 3], -1
    .byte 0x44,0x8b,0x57,0x08                  # mov r10d, dword ptr [rdi + 8]
    .byte 0x44,0x0f,0xaf,0xd0                  # imul r10d, eax
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4c,0x03,0x57,0x10                  # add r10, qword ptr [rdi + 16]
    .byte 0x45,0x8d,0x59,0x02                  # lea r11d, [r9 + 2]
    .byte 0x47,0x88,0x5c,0x4a,0x04             # mov byte ptr [r10 + 2*r9 + 4], r11b
    .byte 0x43,0x88,0x54,0x4a,0x05             # mov byte ptr [r10 + 2*r9 + 5], dl
    .byte 0x45,0x8d,0x58,0x01                  # lea r11d, [r8 + 1]
    .byte 0x47,0x88,0x5c,0x4a,0x06             # mov byte ptr [r10 + 2*r9 + 6], r11b
    .byte 0x43,0xc6,0x44,0x4a,0x07,0xff        # mov byte ptr [r10 + 2*r9 + 7], -1
    .byte 0x49,0x83,0xc1,0x04                  # add r9, 4
    .byte 0x41,0x80,0xc0,0x02                  # add r8b, 2
    .byte 0x49,0x81,0xf9,0x40,0x01,0x00,0x00   # cmp r9, 320
    .byte 0x0f,0x85 ; .long .LBB0_521-.-4       # jne .LBB0_521
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x83,0xf9,0x78                  # cmp rcx, 120
    .byte 0x0f,0x85 ; .long .LBB0_520-.-4       # jne .LBB0_520
    .byte 0x48,0xc7,0x84,0x24,0x88,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1416], 0
    .byte 0x48,0x8d,0x15 ; .long W_jpg_9ba26105-.-4 # lea rdx, [rip + W_jpg_9ba26105]
    .byte 0x4c,0x8d,0x8c,0x24,0x88,0x05,0x00,0x00 # lea r9, [rsp + 1416]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb8,0x55,0x00,0x00,0x00        # mov r8d, 85
    .byte 0xe8 ; .long ximg_encode_memory-.-4  # call ximg_encode_memory
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0xe0,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 480
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x80,0x02,0x00,0x00        # mov r9d, 640
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 896], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x8b,0x9c,0x24,0x88,0x05,0x00,0x00   # mov ebx, dword ptr [rsp + 1416]
    .byte 0x8d,0x6b,0x1c                       # lea ebp, [rbx + 28]
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x83,0xe3,0x01                       # and ebx, 1
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x83,0xc0,0x28                       # add eax, 40
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x89,0x84,0x24,0x80,0x03,0x00,0x00   # mov dword ptr [rsp + 896], eax
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long A_8BIM_8725d652-.-4 # lea rcx, [rip + A_8BIM_8725d652]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x04,0x0c # mov word ptr [rsp + 896], 3076
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 896], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x0f,0xcd                            # bswap ebp
    .byte 0x89,0xac,0x24,0x80,0x03,0x00,0x00   # mov dword ptr [rsp + 896], ebp
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0x01 # mov dword ptr [rsp + 896], 16777216
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0xa0 # mov dword ptr [rsp + 896], -1610612736
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0x78 # mov dword ptr [rsp + 896], 2013265920
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x01,0xe0 # mov dword ptr [rsp + 896], -536805376
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0xe1,0x00 # mov dword ptr [rsp + 896], 14745600
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x8b,0x84,0x24,0x88,0x05,0x00,0x00   # mov eax, dword ptr [rsp + 1416]
    .byte 0x0f,0xc8                            # bswap eax
    .byte 0x89,0x84,0x24,0x80,0x03,0x00,0x00   # mov dword ptr [rsp + 896], eax
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x18 # mov word ptr [rsp + 896], 6144
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x01 # mov word ptr [rsp + 896], 256
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x4c,0x8b,0x84,0x24,0x88,0x05,0x00,0x00 # mov r8, qword ptr [rsp + 1416]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x84 ; .long .LBB0_525-.-4       # je .LBB0_525
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long fputc-.-4               # call fputc
.LBB0_525:
    .byte 0xc7,0x84,0x24,0x80,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 896], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xc7,0x44,0x24,0x74,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 0
    .byte 0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 0
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x07,0x00,0x00 # lea rcx, [rsp + 1936]
    .byte 0x4c,0x8d,0x44,0x24,0x74             # lea r8, [rsp + 116]
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0xba,0xa0,0x00,0x00,0x00             # mov edx, 160
    .byte 0xe8 ; .long ximg_generate_thumbnail-.-4 # call ximg_generate_thumbnail
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_530-.-4       # je .LBB0_530
    .byte 0x81,0x7c,0x24,0x74,0x80,0x02,0x00,0x00 # cmp dword ptr [rsp + 116], 640
    .byte 0x0f,0x85 ; .long .LBB0_530-.-4       # jne .LBB0_530
    .byte 0x81,0x7c,0x24,0x70,0xe0,0x01,0x00,0x00 # cmp dword ptr [rsp + 112], 480
    .byte 0x0f,0x85 ; .long .LBB0_530-.-4       # jne .LBB0_530
    .byte 0x81,0x3e,0xa0,0x00,0x00,0x00        # cmp dword ptr [rsi], 160
    .byte 0x0f,0x85 ; .long .LBB0_530-.-4       # jne .LBB0_530
    .byte 0x83,0x7e,0x04,0x78                  # cmp dword ptr [rsi + 4], 120
    .byte 0x0f,0x84 ; .long .LBB0_531-.-4       # je .LBB0_531
.LBB0_530:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_PSD_fast_thumbnail_extraction_us_1b101aaa-.-4 # lea rcx, [rip + A_PSD_fast_thumbnail_extraction_us_1b101aaa]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb0,0x03,0x00,0x00        # mov r9d, 944
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_531:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xc7,0x44,0x24,0x74,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 116], 0
    .byte 0xc7,0x44,0x24,0x70,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 0
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x1c,0x00,0x00 # lea rcx, [rsp + 7392]
    .byte 0x4c,0x8d,0x44,0x24,0x74             # lea r8, [rsp + 116]
    .byte 0x4c,0x8d,0x4c,0x24,0x70             # lea r9, [rsp + 112]
    .byte 0xba,0xa0,0x00,0x00,0x00             # mov edx, 160
    .byte 0xe8 ; .long ximg_generate_thumbnail-.-4 # call ximg_generate_thumbnail
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8d,0x9c,0x24,0x58,0xcf,0x00,0x00 # lea rbx, [rsp + 53080]
    .byte 0x0f,0x84 ; .long .LBB0_536-.-4       # je .LBB0_536
    .byte 0x83,0x7c,0x24,0x74,0x02             # cmp dword ptr [rsp + 116], 2
    .byte 0x0f,0x85 ; .long .LBB0_536-.-4       # jne .LBB0_536
    .byte 0x83,0x7c,0x24,0x70,0x02             # cmp dword ptr [rsp + 112], 2
    .byte 0x0f,0x85 ; .long .LBB0_536-.-4       # jne .LBB0_536
    .byte 0x83,0x3e,0x02                       # cmp dword ptr [rsi], 2
    .byte 0x0f,0x85 ; .long .LBB0_536-.-4       # jne .LBB0_536
    .byte 0x83,0x7e,0x04,0x02                  # cmp dword ptr [rsi + 4], 2
    .byte 0x0f,0x84 ; .long .LBB0_537-.-4       # je .LBB0_537
.LBB0_536:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_PSD_without_embedded_thumbnail_g_4ca9a86c-.-4 # lea rcx, [rip + A_PSD_without_embedded_thumbnail_g_4ca9a86c]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xb7,0x03,0x00,0x00        # mov r9d, 951
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_537:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_zip_fixed_psd_063b80a1-.-4 # lea r9, [rip + W_s_test_zip_fixed_psd_063b80a1]
    .byte 0x48,0x8d,0xb4,0x24,0x88,0x05,0x00,0x00 # lea rsi, [rsp + 1416]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_zip_dyn_psd_a3bfa982-.-4 # lea r9, [rip + W_s_test_zip_dyn_psd_a3bfa982]
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x03,0x00,0x00 # lea rcx, [rsp + 896]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x01,0x00   # mov word ptr [rsp + 48], 1
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 8
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x01,0x00             # mov r8w, 1
    .byte 0x41,0xb9,0x08,0x00,0x00,0x00        # mov r9d, 8
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x02 # mov word ptr [rsp + 376], 512
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.zhdr.1-.-4 # lea rcx, [rip + .L__const.main.zhdr.1]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long main.defl_fixed-.-4 # lea rcx, [rip + main.defl_fixed]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x09,0x00,0x00,0x00        # mov r8d, 9
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_545-.-4       # je .LBB0_545
    .byte 0x83,0x3e,0x08                       # cmp dword ptr [rsi], 8
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x83,0x7e,0x04,0x08                  # cmp dword ptr [rsi + 4], 8
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x38,0x0a                       # cmp byte ptr [rax], 10
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x80,0x78,0x04,0x14                  # cmp byte ptr [rax + 4], 20
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x80,0x78,0x08,0x1e                  # cmp byte ptr [rax + 8], 30
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x80,0x78,0x0c,0x28                  # cmp byte ptr [rax + 12], 40
    .byte 0x0f,0x85 ; .long .LBB0_545-.-4       # jne .LBB0_545
    .byte 0x80,0xb8,0xfc,0x00,0x00,0x00,0x28   # cmp byte ptr [rax + 252], 40
    .byte 0x0f,0x84 ; .long .LBB0_546-.-4       # je .LBB0_546
.LBB0_545:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Fixed_Huffman_btype_1_LZ77_ZIP_P_5f622384-.-4 # lea rcx, [rip + A_Fixed_Huffman_btype_1_LZ77_ZIP_P_5f622384]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xd1,0x03,0x00,0x00        # mov r9d, 977
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_546:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x8d,0xb4,0x24,0x80,0x03,0x00,0x00 # lea rsi, [rsp + 896]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x03,0x00   # mov word ptr [rsp + 48], 3
    .byte 0x66,0xc7,0x44,0x24,0x28,0x08,0x00   # mov word ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 16
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x01,0x00                  # mov dx, 1
    .byte 0x66,0x41,0xb8,0x03,0x00             # mov r8w, 3
    .byte 0x41,0xb9,0x10,0x00,0x00,0x00        # mov r9d, 16
    .byte 0xe8 ; .long wr_psd_hdr-.-4          # call wr_psd_hdr
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x02 # mov word ptr [rsp + 376], 512
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long .L__const.main.zhdr.1-.-4 # lea rcx, [rip + .L__const.main.zhdr.1]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x0d ; .long main.defl_dyn-.-4 # lea rcx, [rip + main.defl_dyn]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x51,0x01,0x00,0x00        # mov r8d, 337
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc7,0x84,0x24,0x78,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 376], 0
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_555-.-4       # je .LBB0_555
    .byte 0x83,0x3e,0x10                       # cmp dword ptr [rsi], 16
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x83,0x7e,0x04,0x10                  # cmp dword ptr [rsi + 4], 16
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0x80,0x78,0x02,0xa0                  # cmp byte ptr [rax + 2], -96
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x80,0x78,0x01,0x00                  # cmp byte ptr [rax + 1], 0
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x80,0x38,0x28                       # cmp byte ptr [rax], 40
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x80,0xb8,0xfe,0x03,0x00,0x00,0xc8   # cmp byte ptr [rax + 1022], -56
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x80,0xb8,0xfd,0x03,0x00,0x00,0x50   # cmp byte ptr [rax + 1021], 80
    .byte 0x0f,0x85 ; .long .LBB0_555-.-4       # jne .LBB0_555
    .byte 0x80,0xb8,0xfc,0x03,0x00,0x00,0x28   # cmp byte ptr [rax + 1020], 40
    .byte 0x0f,0x84 ; .long .LBB0_556-.-4       # je .LBB0_556
.LBB0_555:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Dynamic_Huffman_btype_2_LZ77_ZIP_26088eb2-.-4 # lea rcx, [rip + A_Dynamic_Huffman_btype_2_LZ77_ZIP_26088eb2]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0xfb,0x03,0x00,0x00        # mov r9d, 1019
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_556:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_s_test_bad_psd_295acf5e-.-4 # lea r9, [rip + W_s_test_bad_psd_295acf5e]
    .byte 0x48,0x8d,0xb4,0x24,0x78,0x01,0x00,0x00 # lea rsi, [rsp + 376]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x15 ; .long W_wb_ee8926ad-.-4 # lea rdx, [rip + W_wb_ee8926ad]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x8d,0x0d ; .long A_8BPS_000_001_000_000_000_000_000_3b02d77c-.-4 # lea rcx, [rip + A_8BPS_000_001_000_000_000_000_000_3b02d77c]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x0e,0x00,0x00,0x00        # mov r8d, 14
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x54,0x24,0x7c             # lea rdx, [rsp + 124]
    .byte 0x4c,0x8d,0x44,0x24,0x78             # lea r8, [rsp + 120]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_dimensions-.-4 # call ximg_get_dimensions
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_558-.-4       # je .LBB0_558
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Truncated_PSD_dimensions_fails_s_560c6a66-.-4 # lea rcx, [rip + A_Truncated_PSD_dimensions_fails_s_560c6a66]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x06,0x04,0x00,0x00        # mov r9d, 1030
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_558:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x8c,0x24,0x78,0x01,0x00,0x00 # lea rcx, [rsp + 376]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_560-.-4       # je .LBB0_560
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Truncated_PSD_load_returns_NULL__3b64c7af-.-4 # lea rcx, [rip + A_Truncated_PSD_load_returns_NULL__3b64c7af]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x07,0x04,0x00,0x00        # mov r9d, 1031
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_560:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_has_alpha-.-4      # call ximg_has_alpha
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x84 ; .long .LBB0_562-.-4       # je .LBB0_562
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Opaque_image_reports_ximg_has_al_c3c07c7f-.-4 # lea rcx, [rip + A_Opaque_image_reports_ximg_has_al_c3c07c7f]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x0c,0x04,0x00,0x00        # mov r9d, 1036
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_562:
    .byte 0xb9,0x40,0x00,0x00,0x00             # mov ecx, 64
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long ximg_has_alpha-.-4      # call ximg_has_alpha
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_564-.-4       # jne .LBB0_564
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Transparent_image_reports_ximg_h_e26be7f4-.-4 # lea rcx, [rip + A_Transparent_image_reports_ximg_h_e26be7f4]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x10,0x04,0x00,0x00        # mov r9d, 1040
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_564:
    .byte 0xb8,0x08,0x00,0x00,0x00             # mov eax, 8
    .p2align 4
.LBB0_565:  # inner loop
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xa0,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 160], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xa4,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 164], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xa8,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 168], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xac,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 172], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xb0,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 176], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xb4,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 180], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xb8,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 184], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xbc,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 188], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xc0,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 192], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xc4,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 196], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xc8,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 200], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xcc,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 204], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xd0,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 208], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xd4,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 212], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xd8,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 216], -16777216
    .byte 0x48,0x8b,0x4b,0x10                  # mov rcx, qword ptr [rbx + 16]
    .byte 0x8b,0x53,0x08                       # mov edx, dword ptr [rbx + 8]
    .byte 0x0f,0xaf,0xd0                       # imul edx, eax
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0xc7,0x84,0x11,0xdc,0x00,0x00,0x00,0x00,0x00,0x00,0xff # mov dword ptr [rcx + rdx + 220], -16777216
    .byte 0xff,0xc0                            # inc eax
    .byte 0x83,0xf8,0x18                       # cmp eax, 24
    .byte 0x0f,0x85 ; .long .LBB0_565-.-4      # jne .LBB0_565
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetDC-.-4    # call qword ptr [rip + __imp_GetDC]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x84,0x24,0xd0,0x17,0x01,0x00 # movdqu xmmword ptr [rsp + 71632], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xe0,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 71648], 0
    .byte 0x48,0xb8,0x28,0x00,0x00,0x00,0x80,0x00,0x00,0x00 # movabs rax, 549755813928
    .byte 0x48,0x89,0x84,0x24,0xbc,0x17,0x01,0x00 # mov qword ptr [rsp + 71612], rax
    .byte 0x48,0xb8,0xc0,0xff,0xff,0xff,0x01,0x00,0x20,0x00 # movabs rax, 9007207844675520
    .byte 0x48,0x89,0x84,0x24,0xc4,0x17,0x01,0x00 # mov qword ptr [rsp + 71620], rax
    .byte 0xc7,0x84,0x24,0xcc,0x17,0x01,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 71628], 0
    .byte 0x48,0xc7,0x84,0x24,0xd8,0x1a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 6872], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x94,0x24,0xbc,0x17,0x01,0x00 # lea rdx, [rsp + 71612]
    .byte 0x4c,0x8d,0x8c,0x24,0xd8,0x1a,0x00,0x00 # lea r9, [rsp + 6872]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_CreateDIBSection-.-4 # call qword ptr [rip + __imp_CreateDIBSection]
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xb9,0x11,0x13,0x18,0x00             # mov ecx, 1577745
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x0f,0x10,0x05 ; .long .L__const.main.full_rc-.-4 # movups xmm0, xmmword ptr [rip + .L__const.main.full_rc]
    .byte 0x0f,0x29,0x84,0x24,0xe0,0x1c,0x00,0x00 # movaps xmmword ptr [rsp + 7392], xmm0
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x1c,0x00,0x00 # lea rdx, [rsp + 7392]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0xc7,0x44,0x24,0x28,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 32
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x4c,0x8b,0x25 ; .long __imp_GetPixel-.-4 # mov r12, qword ptr [rip + __imp_GetPixel]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x41,0x89,0xc5                       # mov r13d, eax
    .byte 0x41,0xf7,0xd5                       # not r13d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x0a,0x00,0x00,0x00             # mov edx, 10
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x41,0xf7,0xc5,0xff,0xff,0xff,0x00   # test r13d, 16777215
    .byte 0x0f,0x85 ; .long .LBB0_569-.-4       # jne .LBB0_569
    .byte 0x81,0xe5,0xff,0xff,0xff,0x00        # and ebp, 16777215
    .byte 0x81,0xfd,0xd4,0xd4,0xd4,0x00        # cmp ebp, 13948116
    .byte 0x0f,0x85 ; .long .LBB0_569-.-4       # jne .LBB0_569
    .byte 0x25,0xff,0xff,0xff,0x00             # and eax, 16777215
    .byte 0x0f,0x84 ; .long .LBB0_570-.-4       # je .LBB0_570
.LBB0_569:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_1_1_transparent_draw_renders_che_b604d62a-.-4 # lea rcx, [rip + A_1_1_transparent_draw_renders_che_b604d62a]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x33,0x04,0x00,0x00        # mov r9d, 1075
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_570:
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0xc7,0x44,0x24,0x28,0x10,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 16
    .byte 0xc7,0x44,0x24,0x20,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 32
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x40,0x00,0x00,0x00        # mov r8d, 64
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x42,0x00,0x00,0x00             # mov edx, 66
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x58,0x00,0x00,0x00             # mov edx, 88
    .byte 0x41,0xb8,0x08,0x00,0x00,0x00        # mov r8d, 8
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x81,0xe5,0xf8,0x00,0x00,0x00        # and ebp, 248
    .byte 0x81,0xfd,0xc8,0x00,0x00,0x00        # cmp ebp, 200
    .byte 0x0f,0x82 ; .long .LBB0_572-.-4       # jb .LBB0_572
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_573-.-4       # je .LBB0_573
.LBB0_572:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Downscaled_transparent_draw_pres_209bc909-.-4 # lea rcx, [rip + A_Downscaled_transparent_draw_pres_209bc909]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x3a,0x04,0x00,0x00        # mov r9d, 1082
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_573:
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0xc7,0x44,0x24,0x28,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 64
    .byte 0xc7,0x44,0x24,0x20,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 128
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x60,0x00,0x00,0x00             # mov edx, 96
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x81,0xe5,0xf8,0x00,0x00,0x00        # and ebp, 248
    .byte 0x81,0xfd,0xc8,0x00,0x00,0x00        # cmp ebp, 200
    .byte 0x0f,0x82 ; .long .LBB0_575-.-4       # jb .LBB0_575
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_576-.-4       # je .LBB0_576
.LBB0_575:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Upscaled_transparent_draw_preser_f18345e7-.-4 # lea rcx, [rip + A_Upscaled_transparent_draw_preser_f18345e7]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x41,0x04,0x00,0x00        # mov r9d, 1089
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_576:
    .byte 0xb9,0xf0,0xc8,0xb4,0x00             # mov ecx, 11847920
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x1c,0x00,0x00 # lea rdx, [rsp + 7392]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0xc6,0x44,0x24,0x38,0x00             # mov byte ptr [rsp + 56], 0
    .byte 0xc6,0x44,0x24,0x30,0x01             # mov byte ptr [rsp + 48], 1
    .byte 0xc7,0x44,0x24,0x28,0x20,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 32
    .byte 0xc7,0x44,0x24,0x20,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 64
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long ximg_draw_to_hdc_ex-.-4 # call ximg_draw_to_hdc_ex
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x81,0xe5,0xff,0xff,0xff,0x00        # and ebp, 16777215
    .byte 0x81,0xfd,0xf0,0xc8,0xb4,0x00        # cmp ebp, 11847920
    .byte 0x0f,0x85 ; .long .LBB0_578-.-4       # jne .LBB0_578
    .byte 0x25,0xff,0xff,0xff,0x00             # and eax, 16777215
    .byte 0x0f,0x84 ; .long .LBB0_579-.-4       # je .LBB0_579
.LBB0_578:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Non_checkerboard_alpha_draw_blen_d9191528-.-4 # lea rcx, [rip + A_Non_checkerboard_alpha_draw_blen_d9191528]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x4c,0x04,0x00,0x00        # mov r9d, 1100
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_579:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x8b,0x54,0x24,0x68             # mov rdx, qword ptr [rsp + 104]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_ReleaseDC-.-4 # call qword ptr [rip + __imp_ReleaseDC]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x83,0x7c,0x24,0x5c,0x02             # cmp dword ptr [rsp + 92], 2
    .byte 0x0f,0x8c ; .long .LBB0_581-.-4       # jl .LBB0_581
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x8b,0x48,0x08                  # mov rcx, qword ptr [rax + 8]
    .byte 0x48,0x8d,0x15 ; .long A_preserve_clipboard_17d3582d-.-4 # lea rdx, [rip + A_preserve_clipboard_17d3582d]
    .byte 0xe8 ; .long strcmp-.-4              # call strcmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_625-.-4      # je .LBB0_625
.LBB0_581:
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long ximg_create-.-4         # call ximg_create
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x40,0x10                  # mov rax, qword ptr [rax + 16]
    .byte 0xc6,0x00,0x0a                       # mov byte ptr [rax], 10
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x01,0x14                  # mov byte ptr [rax + 1], 20
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x02,0xc8                  # mov byte ptr [rax + 2], -56
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x03,0xff                  # mov byte ptr [rax + 3], -1
    .byte 0x48,0x8b,0x46,0x10                  # mov rax, qword ptr [rsi + 16]
    .byte 0xc6,0x40,0x0f,0x00                  # mov byte ptr [rax + 15], 0
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long ximg_copy_to_clipboard-.-4 # call ximg_copy_to_clipboard
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_583-.-4       # jne .LBB0_583
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Copy_image_to_clipboard_succeeds_894c1480-.-4 # lea rcx, [rip + A_Copy_image_to_clipboard_succeeds_894c1480]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x5c,0x04,0x00,0x00        # mov r9d, 1116
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_583:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_605-.-4      # je .LBB0_605
    .byte 0x48,0x8d,0x0d ; .long W_PNG_fc46f528-.-4 # lea rcx, [rip + W_PNG_fc46f528]
    .byte 0xff,0x15 ; .long __imp_RegisterClipboardFormatW-.-4 # call qword ptr [rip + __imp_RegisterClipboardFormatW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_585-.-4       # je .LBB0_585
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xff,0x15 ; .long __imp_GetClipboardData-.-4 # call qword ptr [rip + __imp_GetClipboardData]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0xe9 ; .long .LBB0_587-.-4            # jmp .LBB0_587
.LBB0_585:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB0_587:
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0xff,0x15 ; .long __imp_GetClipboardData-.-4 # call qword ptr [rip + __imp_GetClipboardData]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x0f,0x84 ; .long .LBB0_589-.-4       # je .LBB0_589
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GlobalSize-.-4 # call qword ptr [rip + __imp_GlobalSize]
    .byte 0x48,0x83,0xf8,0x10                  # cmp rax, 16
    .byte 0x0f,0x87 ; .long .LBB0_590-.-4       # ja .LBB0_590
.LBB0_589:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Clipboard_contains_PNG_format_wi_9dbaae60-.-4 # lea rcx, [rip + A_Clipboard_contains_PNG_format_wi_9dbaae60]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x61,0x04,0x00,0x00        # mov r9d, 1121
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_590:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x84 ; .long .LBB0_602-.-4       # je .LBB0_602
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_602-.-4       # je .LBB0_602
    .byte 0x83,0x78,0x04,0x04                  # cmp dword ptr [rax + 4], 4
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x83,0x78,0x08,0x02                  # cmp dword ptr [rax + 8], 2
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x66,0x83,0x78,0x0e,0x18             # cmp word ptr [rax + 14], 24
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x80,0x78,0x34,0x0a                  # cmp byte ptr [rax + 52], 10
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x80,0x78,0x35,0x14                  # cmp byte ptr [rax + 53], 20
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x80,0x78,0x36,0xc8                  # cmp byte ptr [rax + 54], -56
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x80,0x78,0x3d,0xff                  # cmp byte ptr [rax + 61], -1
    .byte 0x0f,0x85 ; .long .LBB0_601-.-4       # jne .LBB0_601
    .byte 0x80,0x78,0x3e,0xff                  # cmp byte ptr [rax + 62], -1
    .byte 0x0f,0x84 ; .long .LBB0_600-.-4      # je .LBB0_600
.LBB0_601:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
.LBB0_602:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
.LBB0_603:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Clipboard_CF_DIB_is_valid_24_bit_78762c7d-.-4 # lea rcx, [rip + A_Clipboard_CF_DIB_is_valid_24_bit_78762c7d]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x6f,0x04,0x00,0x00        # mov r9d, 1135
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_604:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
.LBB0_605:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0x20,0x2a,0x00,0x00 # lea rdx, [rsp + 10784]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long ximg_copy_file_to_clipboard-.-4 # call ximg_copy_file_to_clipboard
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_607-.-4       # jne .LBB0_607
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Copy_file_CF_HDROP_to_clipboard__574d5d91-.-4 # lea rcx, [rip + A_Copy_file_CF_HDROP_to_clipboard__574d5d91]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x74,0x04,0x00,0x00        # mov r9d, 1140
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_607:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_616-.-4      # je .LBB0_616
    .byte 0xb9,0x0f,0x00,0x00,0x00             # mov ecx, 15
    .byte 0xff,0x15 ; .long __imp_GetClipboardData-.-4 # call qword ptr [rip + __imp_GetClipboardData]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_613-.-4      # je .LBB0_613
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_613-.-4      # je .LBB0_613
    .byte 0x83,0x78,0x10,0x00                  # cmp dword ptr [rax + 16], 0
    .byte 0x0f,0x84 ; .long .LBB0_612-.-4      # je .LBB0_612
    .byte 0x8b,0x08                            # mov ecx, dword ptr [rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0x48,0x8d,0x94,0x24,0x20,0x2a,0x00,0x00 # lea rdx, [rsp + 10784]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x85 ; .long .LBB0_614-.-4       # jne .LBB0_614
    .byte 0xe9 ; .long .LBB0_615-.-4           # jmp .LBB0_615
.LBB0_309:
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_Capabilities_a91bbb4a-.-4 # lea rdx, [rip + W_xImageMachine_Capabilities_a91bbb4a]
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xe8 ; .long wcsstr-.-4              # call wcsstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_311-.-4      # jne .LBB0_311
    .byte 0xe9 ; .long .LBB0_310-.-4           # jmp .LBB0_310
.LBB0_315:
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_exe_e87f79f2-.-4 # lea rdx, [rip + W_xImageMachine_exe_e87f79f2]
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xe8 ; .long wcsstr-.-4              # call wcsstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_317-.-4      # je .LBB0_317
    .byte 0x48,0x8d,0x15 ; .long W_1_1f9b8064-.-4 # lea rdx, [rip + W_1_1f9b8064]
    .byte 0x48,0x8d,0x8c,0x24,0xbc,0x17,0x01,0x00 # lea rcx, [rsp + 71612]
    .byte 0xe8 ; .long wcsstr-.-4              # call wcsstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x85 ; .long .LBB0_318-.-4      # jne .LBB0_318
    .byte 0xe9 ; .long .LBB0_317-.-4           # jmp .LBB0_317
.LBB0_612:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
.LBB0_613:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
.LBB0_614:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Clipboard_CF_HDROP_holds_exact_w_2d9bd502-.-4 # lea rcx, [rip + A_Clipboard_CF_HDROP_holds_exact_w_2d9bd502]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x80,0x04,0x00,0x00        # mov r9d, 1152
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_615:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
.LBB0_616:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x94,0x24,0x20,0x2a,0x00,0x00 # lea rdx, [rsp + 10784]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long ximg_copy_text_to_clipboard-.-4 # call ximg_copy_text_to_clipboard
    .byte 0x84,0xc0                            # test al, al
    .byte 0x0f,0x85 ; .long .LBB0_618-.-4       # jne .LBB0_618
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Copy_file_path_CF_UNICODETEXT_su_a6408c37-.-4 # lea rcx, [rip + A_Copy_file_path_CF_UNICODETEXT_su_a6408c37]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x84,0x04,0x00,0x00        # mov r9d, 1156
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_618:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_OpenClipboard-.-4 # call qword ptr [rip + __imp_OpenClipboard]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x84 ; .long .LBB0_625-.-4      # je .LBB0_625
    .byte 0xb9,0x0d,0x00,0x00,0x00             # mov ecx, 13
    .byte 0xff,0x15 ; .long __imp_GetClipboardData-.-4 # call qword ptr [rip + __imp_GetClipboardData]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_622-.-4       # je .LBB0_622
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GlobalLock-.-4 # call qword ptr [rip + __imp_GlobalLock]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x84 ; .long .LBB0_622-.-4       # je .LBB0_622
    .byte 0x48,0x8d,0x94,0x24,0x20,0x2a,0x00,0x00 # lea rdx, [rsp + 10784]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long wcscmp-.-4              # call wcscmp
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x85 ; .long .LBB0_623-.-4       # jne .LBB0_623
    .byte 0xe9 ; .long .LBB0_624-.-4            # jmp .LBB0_624
.LBB0_622:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
.LBB0_623:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x8d,0x0d ; .long A_Clipboard_CF_UNICODETEXT_matches_e265d352-.-4 # lea rcx, [rip + A_Clipboard_CF_UNICODETEXT_matches_e265d352]
    .byte 0x48,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], rcx
    .byte 0x48,0x8d,0x15 ; .long A_FAIL_s_d_s_n_31c0b19a-.-4 # lea rdx, [rip + A_FAIL_s_d_s_n_31c0b19a]
    .byte 0x4c,0x8d,0x05 ; .long A_regression_3a88aa95-.-4 # lea r8, [rip + A_regression_3a88aa95]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb9,0x8f,0x04,0x00,0x00        # mov r9d, 1167
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip + g_tests_failed]
.LBB0_624:
    .byte 0xff,0x15 ; .long __imp_CloseClipboard-.-4 # call qword ptr [rip + __imp_CloseClipboard]
.LBB0_625:
    .byte 0xe8 ; .long machine_regression-.-4
    .byte 0xe8 ; .long .LreleaseClipboard-.-4
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xff,0x15 ; .long __imp_CoUninitialize-.-4 # call qword ptr [rip + __imp_CoUninitialize]
    .byte 0x44,0x8b,0x05 ; .long g_tests_failed-.-4 # mov r8d, dword ptr [rip + g_tests_failed]
    .byte 0x8b,0x15 ; .long g_tests_run-.-4    # mov edx, dword ptr [rip + g_tests_run]
    .byte 0x48,0x8d,0x0d ; .long A_xImageMachine_Test_Suite_d_check_d34ee92a-.-4 # lea rcx, [rip + A_xImageMachine_Test_Suite_d_check_d34ee92a]
    .byte 0xe8 ; .long printf-.-4              # call printf
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x83,0x3d ; .long g_tests_failed-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_tests_failed], 0
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x48,0x8b,0x94,0x24,0x88,0x9f,0x01,0x00 # mov rdx, qword ptr [rsp + 106376]
    .byte 0x48,0x31,0xe2                       # xor rdx, rsp
    .byte 0x4c,0x8b,0x05 ; .long __security_cookie-.-4 # mov r8, qword ptr [rip + __security_cookie]
    .byte 0x49,0x39,0xd0                       # cmp r8, rdx
    .byte 0x0f,0x85 ; .long .LBB0_627-.-4       # jne .LBB0_627
    .byte 0x88,0xc8                            # mov al, cl
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x9f,0x01,0x00 # movaps xmm6, xmmword ptr [rsp + 106384]
    .byte 0x0f,0x28,0xbc,0x24,0xa0,0x9f,0x01,0x00 # movaps xmm7, xmmword ptr [rsp + 106400]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x9f,0x01,0x00   # add rsp, 106424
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
.LBB0_600:
    .byte 0x0f,0xb6,0x58,0x3f                  # movzx ebx, byte ptr [rax + 63]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GlobalUnlock-.-4 # call qword ptr [rip + __imp_GlobalUnlock]
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip + g_tests_run]
    .byte 0x80,0xfb,0xff                       # cmp bl, -1
    .byte 0x0f,0x85 ; .long .LBB0_603-.-4      # jne .LBB0_603
    .byte 0xe9 ; .long .LBB0_604-.-4           # jmp .LBB0_604
.LBB0_627:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x9f,0x01,0x00 # mov rcx, qword ptr [rsp + 106376]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fprintf
    .def fprintf; .scl 2; .type 32; .endef

    .section .text,"xr",discard,fprintf
    .globl fprintf
    .p2align 4
fprintf:
    .seh_proc fprintf
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x4c,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], r8
    .byte 0x4c,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], r9
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0x8d,0x5c,0x24,0x70             # lea rbx, [rsp + 112]
    .byte 0x48,0x89,0x5c,0x24,0x30             # mov qword ptr [rsp + 48], rbx
    .byte 0xe8 ; .long __local_stdio_printf_options-.-4 # call __local_stdio_printf_options
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long __stdio_common_vfprintf-.-4 # call __stdio_common_vfprintf
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    .byte 0x0f,0x85 ; .long .LBB1_2-.-4         # jne .LBB1_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_2:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# _snwprintf_s
    .def _snwprintf_s; .scl 2; .type 32; .endef

    .section .text,"xr",discard,_snwprintf_s
    .globl _snwprintf_s
    .p2align 4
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
    .byte 0x0f,0x85 ; .long .LBB2_2-.-4         # jne .LBB2_2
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
.LBB2_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# wr_psd_hdr
    .def wr_psd_hdr; .scl 3; .type 32; .endef
    .text
    .p2align 4
wr_psd_hdr:
    .seh_proc wr_psd_hdr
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
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x45,0x89,0xcf                       # mov r15d, r9d
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x0f,0xb6,0xac,0x24,0xb0,0x00,0x00,0x00 # movzx ebp, byte ptr [rsp + 176]
    .byte 0x44,0x0f,0xb6,0xb4,0x24,0xa8,0x00,0x00,0x00 # movzx r14d, byte ptr [rsp + 168]
    .byte 0x44,0x8b,0xa4,0x24,0xa0,0x00,0x00,0x00 # mov r12d, dword ptr [rsp + 160]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x66,0xc7,0x44,0x24,0x30,0x00,0x00   # mov word ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x2c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 44], 0
    .byte 0x48,0x8d,0x0d ; .long A_8BPS_d47405c4-.-4 # lea rcx, [rip + A_8BPS_d47405c4]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc6,0x44,0x24,0x34,0x00             # mov byte ptr [rsp + 52], 0
    .byte 0x88,0x5c,0x24,0x35                  # mov byte ptr [rsp + 53], bl
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8d,0x4c,0x24,0x2c             # lea rcx, [rsp + 44]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x06,0x00,0x00,0x00        # mov r8d, 6
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc6,0x44,0x24,0x34,0x00             # mov byte ptr [rsp + 52], 0
    .byte 0x40,0x88,0x7c,0x24,0x35             # mov byte ptr [rsp + 53], dil
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x44,0x24,0x34,0x00,0x00   # mov word ptr [rsp + 52], 0
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x88,0x64,0x24,0x36                  # mov byte ptr [rsp + 54], ah
    .byte 0x88,0x44,0x24,0x37                  # mov byte ptr [rsp + 55], al
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x66,0xc7,0x44,0x24,0x34,0x00,0x00   # mov word ptr [rsp + 52], 0
    .byte 0x44,0x89,0xf8                       # mov eax, r15d
    .byte 0x88,0x64,0x24,0x36                  # mov byte ptr [rsp + 54], ah
    .byte 0x88,0x44,0x24,0x37                  # mov byte ptr [rsp + 55], al
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc6,0x44,0x24,0x34,0x00             # mov byte ptr [rsp + 52], 0
    .byte 0x44,0x88,0x74,0x24,0x35             # mov byte ptr [rsp + 53], r14b
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0xc6,0x44,0x24,0x34,0x00             # mov byte ptr [rsp + 52], 0
    .byte 0x40,0x88,0x6c,0x24,0x35             # mov byte ptr [rsp + 53], bpl
    .byte 0x48,0x8d,0x4c,0x24,0x34             # lea rcx, [rsp + 52]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    .byte 0x0f,0x85 ; .long .LBB3_2-.-4         # jne .LBB3_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_2:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# printf
    .def printf; .scl 2; .type 32; .endef

    .section .text,"xr",discard,printf
    .globl printf
    .p2align 4
printf:
    .seh_proc printf
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0x54,0x24,0x68             # mov qword ptr [rsp + 104], rdx
    .byte 0x4c,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], r8
    .byte 0x4c,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], r9
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0x8d,0x5c,0x24,0x68             # lea rbx, [rsp + 104]
    .byte 0x48,0x89,0x5c,0x24,0x30             # mov qword ptr [rsp + 48], rbx
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long __acrt_iob_func-.-4     # call __acrt_iob_func
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xe8 ; .long __local_stdio_printf_options-.-4 # call __local_stdio_printf_options
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long __stdio_common_vfprintf-.-4 # call __stdio_common_vfprintf
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    .byte 0x0f,0x85 ; .long .LBB4_2-.-4         # jne .LBB4_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB4_2:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 4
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
    .lcomm g_tests_run,4,4                 # @g_tests_run

    .section .rdata,"dr",discard,A_Default_theme_must_be_Follow_Sys_cf470c8e
    .globl A_Default_theme_must_be_Follow_Sys_cf470c8e
    .p2align 3, 0x0
A_Default_theme_must_be_Follow_Sys_cf470c8e:
    .asciz	"Default theme must be Follow System"

    .section .rdata,"dr",discard,A_regression_3a88aa95
    .globl A_regression_3a88aa95
    .p2align 3, 0x0
A_regression_3a88aa95:
    .asciz	"regression"

    .section .rdata,"dr",discard,A_FAIL_s_d_s_n_31c0b19a
    .globl A_FAIL_s_d_s_n_31c0b19a
    .p2align 3, 0x0
A_FAIL_s_d_s_n_31c0b19a:
    .asciz	"FAIL [%s:%d]: %s\n"
    .lcomm g_tests_failed,4,4              # @g_tests_failed

    .section .rdata,"dr",discard,A_Auto_update_should_default_to_en_0c0e216b
    .globl A_Auto_update_should_default_to_en_0c0e216b
    .p2align 3, 0x0
A_Auto_update_should_default_to_en_0c0e216b:
    .asciz	"Auto-update should default to enabled"

    .section .rdata,"dr",discard,A_Auto_update_interval_should_defa_3addfe51
    .globl A_Auto_update_interval_should_defa_3addfe51
    .p2align 3, 0x0
A_Auto_update_interval_should_defa_3addfe51:
    .asciz	"Auto-update interval should default to 24 hours"

    .section .rdata,"dr",discard,A_Esc_key_to_exit_should_default_t_d5683a19
    .globl A_Esc_key_to_exit_should_default_t_d5683a19
    .p2align 3, 0x0
A_Esc_key_to_exit_should_default_t_d5683a19:
    .asciz	"Esc key to exit should default to enabled"

    .section .rdata,"dr",discard,W_bommerts_c3d93f83
    .globl W_bommerts_c3d93f83
    .p2align 3, 0x0
W_bommerts_c3d93f83:
    # 'bommerts'
    .short 98,111,109,109,101,114,116,115,0

    .section .rdata,"dr",discard,A_GitHub_owner_is_bommerts_0ae3287c
    .globl A_GitHub_owner_is_bommerts_0ae3287c
    .p2align 3, 0x0
A_GitHub_owner_is_bommerts_0ae3287c:
    .asciz	"GitHub owner is bommerts"

    .section .rdata,"dr",discard,W_xImage_df4c79df
    .globl W_xImage_df4c79df
    .p2align 3, 0x0
W_xImage_df4c79df:
    # 'xImage'
    .short 120,73,109,97,103,101,0

    .section .rdata,"dr",discard,A_GitHub_repo_is_xImage_557ffdd7
    .globl A_GitHub_repo_is_xImage_557ffdd7
    .p2align 3, 0x0
A_GitHub_repo_is_xImage_557ffdd7:
    .asciz	"GitHub repo is xImage"

    .section .rdata,"dr",discard,A_Light_theme_resolves_to_Light_cc2a6969
    .globl A_Light_theme_resolves_to_Light_cc2a6969
    .p2align 3, 0x0
A_Light_theme_resolves_to_Light_cc2a6969:
    .asciz	"Light theme resolves to Light"

    .section .rdata,"dr",discard,A_Dark_theme_resolves_to_Dark_17599f97
    .globl A_Dark_theme_resolves_to_Dark_17599f97
    .p2align 3, 0x0
A_Dark_theme_resolves_to_Dark_17599f97:
    .asciz	"Dark theme resolves to Dark"

    .section .rdata,"dr",discard,A_Switch_to_Dark_updates_effective_2d0e6428
    .globl A_Switch_to_Dark_updates_effective_2d0e6428
    .p2align 3, 0x0
A_Switch_to_Dark_updates_effective_2d0e6428:
    .asciz	"Switch to Dark updates effective theme"

    .section .rdata,"dr",discard,A_Switch_to_Light_updates_effectiv_da5152a3
    .globl A_Switch_to_Light_updates_effectiv_da5152a3
    .p2align 3, 0x0
A_Switch_to_Light_updates_effectiv_da5152a3:
    .asciz	"Switch to Light updates effective theme"

    .section .rdata,"dr",discard,A_Portable_marker_created_d7f46d5c
    .globl A_Portable_marker_created_d7f46d5c
    .p2align 3, 0x0
A_Portable_marker_created_d7f46d5c:
    .asciz	"Portable marker created"

    .section .rdata,"dr",discard,A_Persisted_theme_reloaded_cleanly_14f551a2
    .globl A_Persisted_theme_reloaded_cleanly_14f551a2
    .p2align 3, 0x0
A_Persisted_theme_reloaded_cleanly_14f551a2:
    .asciz	"Persisted theme reloaded cleanly"

    .section .rdata,"dr",discard,A_Persisted_esc_to_exit_false_relo_bad06d7a
    .globl A_Persisted_esc_to_exit_false_relo_bad06d7a
    .p2align 3, 0x0
A_Persisted_esc_to_exit_false_relo_bad06d7a:
    .asciz	"Persisted esc_to_exit=false reloaded cleanly"

    .section .rdata,"dr",discard,A_Persisted_interval_0_Every_Launc_6e6afef0
    .globl A_Persisted_interval_0_Every_Launc_6e6afef0
    .p2align 3, 0x0
A_Persisted_interval_0_Every_Launc_6e6afef0:
    .asciz	"Persisted interval 0 (Every Launch) reloaded cleanly"

    .section .rdata,"dr",discard,A_Persisted_last_update_check_unix_7c0e4ed3
    .globl A_Persisted_last_update_check_unix_7c0e4ed3
    .p2align 3, 0x0
A_Persisted_last_update_check_unix_7c0e4ed3:
    .asciz	"Persisted last_update_check_unix reloaded cleanly"

    .section .rdata,"dr",discard,A_Persisted_weekly_interval_168h_r_a98120b7
    .globl A_Persisted_weekly_interval_168h_r_a98120b7
    .p2align 3, 0x0
A_Persisted_weekly_interval_168h_r_a98120b7:
    .asciz	"Persisted weekly interval (168h) reloaded cleanly"

    .section .rdata,"dr",discard,A_Negative_update_interval_falls_b_ea789d9a
    .globl A_Negative_update_interval_falls_b_ea789d9a
    .p2align 3, 0x0
A_Negative_update_interval_falls_b_ea789d9a:
    .asciz	"Negative update interval falls back to 24h default"

    .section .rdata,"dr",discard,A_Persisted_window_size_position_a_405cb39c
    .globl A_Persisted_window_size_position_a_405cb39c
    .p2align 4, 0x0
A_Persisted_window_size_position_a_405cb39c:
    .asciz	"Persisted window size, position, and maximized state reloaded cleanly"

    .section .rdata,"dr",discard,W_s_a_jpg_80cc9bad
    .globl W_s_a_jpg_80cc9bad
    .p2align 3, 0x0
W_s_a_jpg_80cc9bad:
    # '%s\\a.jpg'
    .short 37,115,92,97,46,106,112,103,0

    .section .rdata,"dr",discard,W_s_b_jpg_9f5609cc
    .globl W_s_b_jpg_9f5609cc
    .p2align 3, 0x0
W_s_b_jpg_9f5609cc:
    # '%s\\b.jpg'
    .short 37,115,92,98,46,106,112,103,0

    .section .rdata,"dr",discard,W_s_xImage_meta_db_ed9aec16
    .globl W_s_xImage_meta_db_ed9aec16
    .p2align 3, 0x0
W_s_xImage_meta_db_ed9aec16:
    # '%s\\xImage_meta.db'
    .short 37,115,92,120,73,109,97,103,101,95,109,101,116,97,46,100
    .short 98,0

    .section .rdata,"dr",discard,W_wb_ee8926ad
    .globl W_wb_ee8926ad
    .p2align 2, 0x0
W_wb_ee8926ad:
    # 'wb'
    .short 119,98,0
    .section .rdata,"dr"
    .p2align 2, 0x0
.L__const.main.header:
    .long 1481458754                      # 0x584d4442
    .long 1                               # 0x1
    .long 1                               # 0x1

    .section .rdata,"dr",discard,A_Imports_existing_tags_ratings_an_b87052ca
    .globl A_Imports_existing_tags_ratings_an_b87052ca
    .p2align 3, 0x0
A_Imports_existing_tags_ratings_an_b87052ca:
    .asciz	"Imports existing tags, ratings and custom order"

    .section .rdata,"dr",discard,A_Rating_only_change_commits_cb8179b7
    .globl A_Rating_only_change_commits_cb8179b7
    .p2align 3, 0x0
A_Rating_only_change_commits_cb8179b7:
    .asciz	"Rating-only change commits"

    .section .rdata,"dr",discard,A_DB_persists_tag_rating_custom_or_ec3f2ddd
    .globl A_DB_persists_tag_rating_custom_or_ec3f2ddd
    .p2align 3, 0x0
A_DB_persists_tag_rating_custom_or_ec3f2ddd:
    .asciz	"DB persists tag, rating, custom order"

    .section .rdata,"dr",discard,A_DB_tracks_renamed_file_entry_6d56d774
    .globl A_DB_tracks_renamed_file_entry_6d56d774
    .p2align 3, 0x0
A_DB_tracks_renamed_file_entry_6d56d774:
    .asciz	"DB tracks renamed file entry"

    .section .rdata,"dr",discard,A_Reopening_does_not_reimport_old__d5b85545
    .globl A_Reopening_does_not_reimport_old__d5b85545
    .p2align 3, 0x0
A_Reopening_does_not_reimport_old__d5b85545:
    .asciz	"Reopening does not reimport old metadata"

    .section .rdata,"dr",discard,A_New_metadata_survives_reopening_05e8b383
    .globl A_New_metadata_survives_reopening_05e8b383
    .p2align 3, 0x0
A_New_metadata_survives_reopening_05e8b383:
    .asciz	"New metadata survives reopening"

    .section .rdata,"dr",discard,A_Deleted_image_metadata_is_remove_9397bc76
    .globl A_Deleted_image_metadata_is_remove_9397bc76
    .p2align 3, 0x0
A_Deleted_image_metadata_is_remove_9397bc76:
    .asciz	"Deleted image metadata is removed"

    .section .rdata,"dr",discard,W_s_1_jpg_06400957
    .globl W_s_1_jpg_06400957
    .p2align 3, 0x0
W_s_1_jpg_06400957:
    # '%s\\1.jpg'
    .short 37,115,92,49,46,106,112,103,0

    .section .rdata,"dr",discard,W_s_2_jpg_69973d86
    .globl W_s_2_jpg_69973d86
    .p2align 3, 0x0
W_s_2_jpg_69973d86:
    # '%s\\2.jpg'
    .short 37,115,92,50,46,106,112,103,0

    .section .rdata,"dr",discard,W_symbol_476bb091
    .globl W_symbol_476bb091
    .p2align 2, 0x0
W_symbol_476bb091:
    # '#'
    .short 35,0

    .section .rdata,"dr",discard,A_Batch_renames_can_swap_names_33dc4a06
    .globl A_Batch_renames_can_swap_names_33dc4a06
    .p2align 3, 0x0
A_Batch_renames_can_swap_names_33dc4a06:
    .asciz	"Batch renames can swap names"

    .section .rdata,"dr",discard,W_conflict_a2516d08
    .globl W_conflict_a2516d08
    .p2align 3, 0x0
W_conflict_a2516d08:
    # 'conflict'
    .short 99,111,110,102,108,105,99,116,0

    .section .rdata,"dr",discard,A_Duplicate_destinations_cancel_th_26164bce
    .globl A_Duplicate_destinations_cancel_th_26164bce
    .p2align 3, 0x0
A_Duplicate_destinations_cancel_th_26164bce:
    .asciz	"Duplicate destinations cancel the batch"

    .section .rdata,"dr",discard,W_rb_240a8f29
    .globl W_rb_240a8f29
    .p2align 2, 0x0
W_rb_240a8f29:
    # 'rb'
    .short 114,98,0

    .section .rdata,"dr",discard,A_Both_contents_and_ratings_surviv_f609a723
    .globl A_Both_contents_and_ratings_surviv_f609a723
    .p2align 3, 0x0
A_Both_contents_and_ratings_surviv_f609a723:
    .asciz	"Both contents and ratings survive swap and rollback"
    .section .rdata,"dr"
    .p2align 2, 0x0
.L__const.main.ids:
    .long 0                               # 0x0
    .long 1                               # 0x1
    .long 2                               # 0x2
    .long 3                               # 0x3

    .section .rdata,"dr",discard,A_Dragging_keeps_selected_flags_wi_7804d058
    .globl A_Dragging_keeps_selected_flags_wi_7804d058
    .p2align 3, 0x0
A_Dragging_keeps_selected_flags_wi_7804d058:
    .asciz	"Dragging keeps selected flags with the files"

    .section .rdata,"dr",discard,A_Shifted_active_file_stays_select_52ea960e
    .globl A_Shifted_active_file_stays_select_52ea960e
    .p2align 3, 0x0
A_Shifted_active_file_stays_select_52ea960e:
    .asciz	"Shifted active file stays selected"

    .section .rdata,"dr",discard,A_Resample_algorithm_succeeds_c305d465
    .globl A_Resample_algorithm_succeeds_c305d465
    .p2align 3, 0x0
A_Resample_algorithm_succeeds_c305d465:
    .asciz	"Resample algorithm succeeds"

    .section .rdata,"dr",discard,A_Rotate_90_swaps_dimensions_daaf19c1
    .globl A_Rotate_90_swaps_dimensions_daaf19c1
    .p2align 3, 0x0
A_Rotate_90_swaps_dimensions_daaf19c1:
    .asciz	"Rotate 90 swaps dimensions"

    .section .rdata,"dr",discard,A_Undo_restores_previous_snapshot_ff58d104
    .globl A_Undo_restores_previous_snapshot_ff58d104
    .p2align 3, 0x0
A_Undo_restores_previous_snapshot_ff58d104:
    .asciz	"Undo restores previous snapshot"

    .section .rdata,"dr",discard,A_Redo_re_applies_snapshot_b9dbbd88
    .globl A_Redo_re_applies_snapshot_b9dbbd88
    .p2align 3, 0x0
A_Redo_re_applies_snapshot_b9dbbd88:
    .asciz	"Redo re-applies snapshot"

    .section .rdata,"dr",discard,A_Undo_after_save_has_unsaved_chan_93f86d33
    .globl A_Undo_after_save_has_unsaved_chan_93f86d33
    .p2align 3, 0x0
A_Undo_after_save_has_unsaved_chan_93f86d33:
    .asciz	"Undo after save has unsaved changes"

    .section .rdata,"dr",discard,A_Redo_to_saved_version_is_clean_6c59de58
    .globl A_Redo_to_saved_version_is_clean_6c59de58
    .p2align 3, 0x0
A_Redo_to_saved_version_is_clean_6c59de58:
    .asciz	"Redo to saved version is clean"

    .section .rdata,"dr",discard,A_A_different_edit_at_the_saved_de_be944379
    .globl A_A_different_edit_at_the_saved_de_be944379
    .p2align 3, 0x0
A_A_different_edit_at_the_saved_de_be944379:
    .asciz	"A different edit at the saved depth stays dirty"

    .section .rdata,"dr",discard,A_Crop_produces_exact_size_16156c37
    .globl A_Crop_produces_exact_size_16156c37
    .p2align 3, 0x0
A_Crop_produces_exact_size_16156c37:
    .asciz	"Crop produces exact size"
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.main.lo:
    .quad 0x4039000000000000              # double 25
    .quad 0xc02e000000000000              # double -15
    .quad 0x4024000000000000              # double 10
    .quad 0x402e000000000000              # double 15

    .section .rdata,"dr",discard,A_Lighting_adjustment_works_13f8770c
    .globl A_Lighting_adjustment_works_13f8770c
    .p2align 3, 0x0
A_Lighting_adjustment_works_13f8770c:
    .asciz	"Lighting adjustment works"
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.main.co:
    .quad 0x4024000000000000              # double 10
    .quad 0x4024000000000000              # double 10
    .quad 0x3ff3333333333333              # double 1.2
    .quad 0x402e000000000000              # double 15
    .quad 0x4024000000000000              # double 10
    .quad 0x4014000000000000              # double 5
    .quad 0x4024000000000000              # double 10
    .quad 0xc014000000000000              # double -5
    .quad 0x4014000000000000              # double 5

    .section .rdata,"dr",discard,A_Color_adjustment_works_6fc7b4db
    .globl A_Color_adjustment_works_6fc7b4db
    .p2align 3, 0x0
A_Color_adjustment_works_6fc7b4db:
    .asciz	"Color adjustment works"
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.main.lv:
    .long 10                              # 0xa
    .zero 4
    .quad 0x3ff199999999999a              # double 1.1000000000000001
    .long 240                             # 0xf0
    .long 0                               # 0x0
    .long 255                             # 0xff
    .long 0                               # 0x0

    .section .rdata,"dr",discard,A_Levels_adjustment_works_846b0b9e
    .globl A_Levels_adjustment_works_846b0b9e
    .p2align 3, 0x0
A_Levels_adjustment_works_846b0b9e:
    .asciz	"Levels adjustment works"

    .section .rdata,"dr",discard,A_Curves_adjustment_works_3179c18b
    .globl A_Curves_adjustment_works_3179c18b
    .p2align 3, 0x0
A_Curves_adjustment_works_3179c18b:
    .asciz	"Curves adjustment works"

    .section .rdata,"dr",discard,A_Special_effect_succeeds_ca6944e5
    .globl A_Special_effect_succeeds_ca6944e5
    .p2align 3, 0x0
A_Special_effect_succeeds_ca6944e5:
    .asciz	"Special effect succeeds"
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.main.st:
    .long 20                              # 0x14
    .long 20                              # 0x14
    .long 60                              # 0x3c
    .long 45                              # 0x2d
    .long 10                              # 0xa
    .zero 4
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3ff0000000000000              # double 1
    .byte 1                               # 0x1
    .zero 7

    .section .rdata,"dr",discard,A_Healing_brush_succeeds_b4b03e9f
    .globl A_Healing_brush_succeeds_b4b03e9f
    .p2align 3, 0x0
A_Healing_brush_succeeds_b4b03e9f:
    .asciz	"Healing brush succeeds"

    .section .rdata,"dr",discard,A_Red_eye_removal_suppresses_red_p_8f673bd7
    .globl A_Red_eye_removal_suppresses_red_p_8f673bd7
    .p2align 3, 0x0
A_Red_eye_removal_suppresses_red_p_8f673bd7:
    .asciz	"Red-eye removal suppresses red pupil"

    .section .rdata,"dr",discard,A_Histogram_exact_unique_colors_657b8d69
    .globl A_Histogram_exact_unique_colors_657b8d69
    .p2align 3, 0x0
A_Histogram_exact_unique_colors_657b8d69:
    .asciz	"Histogram & exact unique colors"

    .section .rdata,"dr",discard,W_s_test_jpg_0acd5d96
    .globl W_s_test_jpg_0acd5d96
    .p2align 3, 0x0
W_s_test_jpg_0acd5d96:
    # '%s\\test.jpg'
    .short 37,115,92,116,101,115,116,46,106,112,103,0

    .section .rdata,"dr",discard,W_s_test_tga_43c6cf69
    .globl W_s_test_tga_43c6cf69
    .p2align 3, 0x0
W_s_test_tga_43c6cf69:
    # '%s\\test.tga'
    .short 37,115,92,116,101,115,116,46,116,103,97,0

    .section .rdata,"dr",discard,W_s_test_pdf_71b296ca
    .globl W_s_test_pdf_71b296ca
    .p2align 3, 0x0
W_s_test_pdf_71b296ca:
    # '%s\\test.pdf'
    .short 37,115,92,116,101,115,116,46,112,100,102,0

    .section .rdata,"dr",discard,A_Save_JPEG_via_WIC_de6ed338
    .globl A_Save_JPEG_via_WIC_de6ed338
    .p2align 3, 0x0
A_Save_JPEG_via_WIC_de6ed338:
    .asciz	"Save JPEG via WIC"

    .section .rdata,"dr",discard,A_Save_TGA_native_1f718f30
    .globl A_Save_TGA_native_1f718f30
    .p2align 3, 0x0
A_Save_TGA_native_1f718f30:
    .asciz	"Save TGA native"

    .section .rdata,"dr",discard,A_Save_PDF_native_84ef3f76
    .globl A_Save_PDF_native_84ef3f76
    .p2align 3, 0x0
A_Save_PDF_native_84ef3f76:
    .asciz	"Save PDF native"

    .section .rdata,"dr",discard,A_Reload_TGA_native_b21e002a
    .globl A_Reload_TGA_native_b21e002a
    .p2align 3, 0x0
A_Reload_TGA_native_b21e002a:
    .asciz	"Reload TGA native"

    .section .rdata,"dr",discard,A_Lossless_JPEG_comment_017e3e89
    .globl A_Lossless_JPEG_comment_017e3e89
    .p2align 3, 0x0
A_Lossless_JPEG_comment_017e3e89:
    .asciz	"Lossless JPEG comment!"

    .section .rdata,"dr",discard,A_Write_lossless_JPEG_comment_fca32dd6
    .globl A_Write_lossless_JPEG_comment_fca32dd6
    .p2align 3, 0x0
A_Write_lossless_JPEG_comment_fca32dd6:
    .asciz	"Write lossless JPEG comment"

    .section .rdata,"dr",discard,A_Read_lossless_JPEG_comment_3ef52879
    .globl A_Read_lossless_JPEG_comment_3ef52879
    .p2align 3, 0x0
A_Read_lossless_JPEG_comment_3ef52879:
    .asciz	"Read lossless JPEG comment"

    .section .rdata,"dr",discard,W_s_conv_e4ce0446
    .globl W_s_conv_e4ce0446
    .p2align 3, 0x0
W_s_conv_e4ce0446:
    # '%s\\conv'
    .short 37,115,92,99,111,110,118,0

    .section .rdata,"dr",discard,W_png_14eb3afd
    .globl W_png_14eb3afd
    .p2align 3, 0x0
W_png_14eb3afd:
    # 'png'
    .short 112,110,103,0

    .section .rdata,"dr",discard,A_Batch_convert_succeeds_2c2b0e1b
    .globl A_Batch_convert_succeeds_2c2b0e1b
    .p2align 3, 0x0
A_Batch_convert_succeeds_2c2b0e1b:
    .asciz	"Batch convert succeeds"

    .section .rdata,"dr",discard,A_Batch_conversion_skips_existing__42ad6a0e
    .globl A_Batch_conversion_skips_existing__42ad6a0e
    .p2align 3, 0x0
A_Batch_conversion_skips_existing__42ad6a0e:
    .asciz	"Batch conversion skips existing output"

    .section .rdata,"dr",discard,W_s_sheet_pdf_312e4950
    .globl W_s_sheet_pdf_312e4950
    .p2align 3, 0x0
W_s_sheet_pdf_312e4950:
    # '%s\\sheet.pdf'
    .short 37,115,92,115,104,101,101,116,46,112,100,102,0

    .section .rdata,"dr",discard,A_Contact_sheet_PDF_export_d03d0f42
    .globl A_Contact_sheet_PDF_export_d03d0f42
    .p2align 3, 0x0
A_Contact_sheet_PDF_export_d03d0f42:
    .asciz	"Contact sheet PDF export"
    .section .rdata,"dr"
    .p2align 2, 0x0
.L__const.main.mo:
    .long 640                             # 0x280
    .long 480                             # 0x1e0
    .long 1972244                         # 0x1e1814
    .long 16777215                        # 0xffffff
    .long 8                               # 0x8
    .byte 1                               # 0x1
    .byte 1                               # 0x1
    .zero 2
    .long 42                              # 0x2a

    .section .rdata,"dr",discard,A_Artistic_montage_builds_cleanly_37962863
    .globl A_Artistic_montage_builds_cleanly_37962863
    .p2align 3, 0x0
A_Artistic_montage_builds_cleanly_37962863:
    .asciz	"Artistic montage builds cleanly"

    .section .rdata,"dr",discard,A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d
    .globl A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d
    .p2align 4, 0x0
A_tag_name_v2_3_4_name_xImage_2_3__c3da7c7d:
    .asciz	"{\"tag_name\":\"v2.3.4\",\"name\":\"xImage 2.3.4\",\"body\":\"Lightning-fast C release\",\"html_url\":\"https://github.com/bommerts/xImage/releases/tag/v2.3.4\",\"assets\":[{\"name\":\"xImage-2.3.4-macos-universal.dmg\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-macos-universal.dmg\"},{\"name\":\"xImage-2.3.4-x86_64.AppImage\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-x86_64.AppImage\"},{\"name\":\"xImage-ARM64-2.3.4-win.zip\",\"size\":3,\"uploader\":{\"login\":\"test\"},\"digest\":\"sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-ARM64-2.3.4-win.zip\"},{\"name\":\"xImage-Portable-2.3.4-win-x64.zip\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Portable-2.3.4-win-x64.zip\"},{\"name\":\"xImageMachine-2.3.4-win-x64.zip\",\"size\":3,\"uploader\":{\"login\":\"test\"},\"digest\":\"sha256:ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImageMachine-2.3.4-win-x64.zip\"},{\"name\":\"xImage-Setup-2.3.4-arm64.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-Setup-2.3.4-arm64.exe\"},{\"name\":\"xImageMachine-Setup-2.3.4.exe\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImageMachine-Setup-2.3.4.exe\"},{\"name\":\"ximage-2.3.4-1.x86_64.rpm\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage-2.3.4-1.x86_64.rpm\"},{\"name\":\"ximage_2.3.4_amd64.deb\",\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/ximage_2.3.4_amd64.deb\"}]}"

    .section .rdata,"dr",discard,A_Parse_GitHub_release_JSON_6c290aa6
    .globl A_Parse_GitHub_release_JSON_6c290aa6
    .p2align 3, 0x0
A_Parse_GitHub_release_JSON_6c290aa6:
    .asciz	"Parse GitHub release JSON"

    .section .rdata,"dr",discard,A_Detect_newer_SemVer_439aaa15
    .globl A_Detect_newer_SemVer_439aaa15
    .p2align 3, 0x0
A_Detect_newer_SemVer_439aaa15:
    .asciz	"Detect newer SemVer"

    .section .rdata,"dr",discard,A_Updater_selects_xImageMachine_x6_62bd9bee
    .globl A_Updater_selects_xImageMachine_x6_62bd9bee
    .p2align 4, 0x0
A_Updater_selects_xImageMachine_x6_62bd9bee:
    .asciz	"Updater selects xImageMachine x64 Windows ZIP over ARM64/portable/macOS/Linux"

    .section .rdata,"dr",discard,W_s_download_zip_aa529bfc
    .globl W_s_download_zip_aa529bfc
    .p2align 3, 0x0
W_s_download_zip_aa529bfc:
    # '%s\\download.zip'
    .short 37,115,92,100,111,119,110,108,111,97,100,46,122,105,112,0

    .section .rdata,"dr",discard,A_abc_a4d066d9
    .globl A_abc_a4d066d9
    .p2align 2, 0x0
A_abc_a4d066d9:
    .asciz	"abc"

    .section .rdata,"dr",discard,A_Selected_asset_digest_and_length_d9a9c225
    .globl A_Selected_asset_digest_and_length_d9a9c225
    .p2align 3, 0x0
A_Selected_asset_digest_and_length_d9a9c225:
    .asciz	"Selected asset digest and length verify"

    .section .rdata,"dr",discard,A_Truncated_update_is_rejected_82537f10
    .globl A_Truncated_update_is_rejected_82537f10
    .p2align 3, 0x0
A_Truncated_update_is_rejected_82537f10:
    .asciz	"Truncated update is rejected"

    .section .rdata,"dr",discard,A_Wrong_update_digest_is_rejected_76e73008
    .globl A_Wrong_update_digest_is_rejected_76e73008
    .p2align 3, 0x0
A_Wrong_update_digest_is_rejected_76e73008:
    .asciz	"Wrong update digest is rejected"

    .section .rdata,"dr",discard,A_Missing_update_digest_is_rejecte_a5084c23
    .globl A_Missing_update_digest_is_rejecte_a5084c23
    .p2align 3, 0x0
A_Missing_update_digest_is_rejecte_a5084c23:
    .asciz	"Missing update digest is rejected"

    .section .rdata,"dr",discard,A_Installed_updater_parses_release_2f7f0fcf
    .globl A_Installed_updater_parses_release_2f7f0fcf
    .p2align 3, 0x0
A_Installed_updater_parses_release_2f7f0fcf:
    .asciz	"Installed updater parses release"

    .section .rdata,"dr",discard,A_Installed_x64_selects_x64_instal_8433beb5
    .globl A_Installed_x64_selects_x64_instal_8433beb5
    .p2align 3, 0x0
A_Installed_x64_selects_x64_instal_8433beb5:
    .asciz	"Installed x64 selects x64 installer"

    .section .rdata,"dr",discard,A_Installer_cannot_inherit_a_diffe_e89e4650
    .globl A_Installer_cannot_inherit_a_diffe_e89e4650
    .p2align 3, 0x0
A_Installer_cannot_inherit_a_diffe_e89e4650:
    .asciz	"Installer cannot inherit a different asset's digest or size"

    .section .rdata,"dr",discard,A_tag_name_v2_3_4_assets_browser_d_f89841bb
    .globl A_tag_name_v2_3_4_assets_browser_d_f89841bb
    .p2align 4, 0x0
A_tag_name_v2_3_4_assets_browser_d_f89841bb:
    .asciz	"{\"tag_name\":\"v2.3.4\",\"assets\":[{\"browser_download_url\":\"https://github.com/bommerts/xImage/releases/download/v2.3.4/xImage-2.3.4-win-x64.zip\"}]}"

    .section .rdata,"dr",discard,A_Standard_xImage_releases_cannot__cdaed49f
    .globl A_Standard_xImage_releases_cannot__cdaed49f
    .p2align 3, 0x0
A_Standard_xImage_releases_cannot__cdaed49f:
    .asciz	"Standard xImage releases cannot replace the machine edition"
    .section .rdata,"dr"
    .p2align 1, 0x0
.L__const.main.pbuf:
    .short 34                              # 0x22
    .short 67                              # 0x43
    .short 58                              # 0x3a
    .short 47                              # 0x2f
    .short 85                              # 0x55
    .short 115                             # 0x73
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 115                             # 0x73
    .short 47                              # 0x2f
    .short 83                              # 0x53
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 112                             # 0x70
    .short 108                             # 0x6c
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 85                              # 0x55
    .short 115                             # 0x73
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 47                              # 0x2f
    .short 79                              # 0x4f
    .short 110                             # 0x6e
    .short 101                             # 0x65
    .short 68                              # 0x44
    .short 114                             # 0x72
    .short 105                             # 0x69
    .short 118                             # 0x76
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 45                              # 0x2d
    .short 32                              # 0x20
    .short 69                              # 0x45
    .short 120                             # 0x78
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 112                             # 0x70
    .short 108                             # 0x6c
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 80                              # 0x50
    .short 104                             # 0x68
    .short 111                             # 0x6f
    .short 116                             # 0x74
    .short 111                             # 0x6f
    .short 115                             # 0x73
    .short 47                              # 0x2f
    .short 80                              # 0x50
    .short 105                             # 0x69
    .short 99                              # 0x63
    .short 116                             # 0x74
    .short 117                             # 0x75
    .short 114                             # 0x72
    .short 101                             # 0x65
    .short 115                             # 0x73
    .short 47                              # 0x2f
    .short 67                              # 0x43
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 97                              # 0x61
    .short 32                              # 0x20
    .short 82                              # 0x52
    .short 111                             # 0x6f
    .short 108                             # 0x6c
    .short 108                             # 0x6c
    .short 47                              # 0x2f
    .short 50                              # 0x32
    .short 48                              # 0x30
    .short 50                              # 0x32
    .short 54                              # 0x36
    .short 47                              # 0x2f
    .short 34                              # 0x22
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0

    .section .rdata,"dr",discard,A_In_place_path_normalization_succ_e6a10a69
    .globl A_In_place_path_normalization_succ_e6a10a69
    .p2align 3, 0x0
A_In_place_path_normalization_succ_e6a10a69:
    .asciz	"In-place path normalization succeeds"

    .section .rdata,"dr",discard,W_C_Users_Sample_User_OneDrive_Exa_cd431411
    .globl W_C_Users_Sample_User_OneDrive_Exa_cd431411
    .p2align 4, 0x0
W_C_Users_Sample_User_OneDrive_Exa_cd431411:
    # 'C:\\Users\\Sample User\\OneDrive - Example Photos\\Pictures\\Camera Roll\\2026'
    .short 67,58,92,85,115,101,114,115,92,83,97,109,112,108,101,32
    .short 85,115,101,114,92,79,110,101,68,114,105,118,101,32,45,32
    .short 69,120,97,109,112,108,101,32,80,104,111,116,111,115,92,80
    .short 105,99,116,117,114,101,115,92,67,97,109,101,114,97,32,82
    .short 111,108,108,92,50,48,50,54,0

    .section .rdata,"dr",discard,A_In_place_normalized_path_preserv_4e0f1d59
    .globl A_In_place_normalized_path_preserv_4e0f1d59
    .p2align 4, 0x0
A_In_place_normalized_path_preserv_4e0f1d59:
    .asciz	"In-place normalized path preserves spaces, hyphens, and strips quotes/trailing slash"
    .section .rdata,"dr"
    .p2align 1, 0x0
.L__const.main.fbuf:
    .short 67                              # 0x43
    .short 58                              # 0x3a
    .short 92                              # 0x5c
    .short 85                              # 0x55
    .short 115                             # 0x73
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 115                             # 0x73
    .short 92                              # 0x5c
    .short 83                              # 0x53
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 112                             # 0x70
    .short 108                             # 0x6c
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 85                              # 0x55
    .short 115                             # 0x73
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 92                              # 0x5c
    .short 79                              # 0x4f
    .short 110                             # 0x6e
    .short 101                             # 0x65
    .short 68                              # 0x44
    .short 114                             # 0x72
    .short 105                             # 0x69
    .short 118                             # 0x76
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 45                              # 0x2d
    .short 32                              # 0x20
    .short 69                              # 0x45
    .short 120                             # 0x78
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 112                             # 0x70
    .short 108                             # 0x6c
    .short 101                             # 0x65
    .short 32                              # 0x20
    .short 80                              # 0x50
    .short 104                             # 0x68
    .short 111                             # 0x6f
    .short 116                             # 0x74
    .short 111                             # 0x6f
    .short 115                             # 0x73
    .short 92                              # 0x5c
    .short 80                              # 0x50
    .short 105                             # 0x69
    .short 99                              # 0x63
    .short 116                             # 0x74
    .short 117                             # 0x75
    .short 114                             # 0x72
    .short 101                             # 0x65
    .short 115                             # 0x73
    .short 92                              # 0x5c
    .short 67                              # 0x43
    .short 97                              # 0x61
    .short 109                             # 0x6d
    .short 101                             # 0x65
    .short 114                             # 0x72
    .short 97                              # 0x61
    .short 32                              # 0x20
    .short 82                              # 0x52
    .short 111                             # 0x6f
    .short 108                             # 0x6c
    .short 108                             # 0x6c
    .short 92                              # 0x5c
    .short 50                              # 0x32
    .short 48                              # 0x30
    .short 50                              # 0x32
    .short 54                              # 0x36
    .short 92                              # 0x5c
    .short 80                              # 0x50
    .short 88                              # 0x58
    .short 76                              # 0x4c
    .short 95                              # 0x5f
    .short 50                              # 0x32
    .short 48                              # 0x30
    .short 50                              # 0x32
    .short 54                              # 0x36
    .short 49                              # 0x31
    .short 50                              # 0x32
    .short 48                              # 0x30
    .short 50                              # 0x32
    .short 95                              # 0x5f
    .short 50                              # 0x32
    .short 49                              # 0x31
    .short 49                              # 0x31
    .short 57                              # 0x39
    .short 53                              # 0x35
    .short 51                              # 0x33
    .short 48                              # 0x30
    .short 53                              # 0x35
    .short 48                              # 0x30
    .short 46                              # 0x2e
    .short 106                             # 0x6a
    .short 112                             # 0x70
    .short 103                             # 0x67
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0

    .section .rdata,"dr",discard,A_Parent_dir_extraction_succeeds_f_cf2f9bc8
    .globl A_Parent_dir_extraction_succeeds_f_cf2f9bc8
    .p2align 3, 0x0
A_Parent_dir_extraction_succeeds_f_cf2f9bc8:
    .asciz	"Parent dir extraction succeeds for Explorer image path"

    .section .rdata,"dr",discard,A_Parent_dir_matches_containing_fo_d1ba042c
    .globl A_Parent_dir_matches_containing_fo_d1ba042c
    .p2align 3, 0x0
A_Parent_dir_matches_containing_fo_d1ba042c:
    .asciz	"Parent dir matches containing folder of opened image"

    .section .rdata,"dr",discard,A_In_place_parent_dir_extraction_s_6c94bd3d
    .globl A_In_place_parent_dir_extraction_s_6c94bd3d
    .p2align 3, 0x0
A_In_place_parent_dir_extraction_s_6c94bd3d:
    .asciz	"In-place parent dir extraction succeeds"

    .section .rdata,"dr",discard,A_In_place_parent_dir_matches_out__2d61547e
    .globl A_In_place_parent_dir_matches_out__2d61547e
    .p2align 3, 0x0
A_In_place_parent_dir_matches_out__2d61547e:
    .asciz	"In-place parent dir matches out-of-place result"
    .section .rdata,"dr"
    .p2align 1, 0x0
.L__const.main.root_file:
    .short 67                              # 0x43
    .short 58                              # 0x3a
    .short 92                              # 0x5c
    .short 112                             # 0x70
    .short 104                             # 0x68
    .short 111                             # 0x6f
    .short 116                             # 0x74
    .short 111                             # 0x6f
    .short 46                              # 0x2e
    .short 106                             # 0x6a
    .short 112                             # 0x70
    .short 103                             # 0x67
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0
    .short 0                               # 0x0

    .section .rdata,"dr",discard,W_C_4f07e6f9
    .globl W_C_4f07e6f9
    .p2align 3, 0x0
W_C_4f07e6f9:
    # 'C:\\'
    .short 67,58,92,0

    .section .rdata,"dr",discard,A_Drive_root_file_resolves_to_driv_1f06b984
    .globl A_Drive_root_file_resolves_to_driv_1f06b984
    .p2align 3, 0x0
A_Drive_root_file_resolves_to_driv_1f06b984:
    .asciz	"Drive root file resolves to drive root folder"

    .section .rdata,"dr",discard,A_Auto_update_disabled_skips_check_1b69b831
    .globl A_Auto_update_disabled_skips_check_1b69b831
    .p2align 3, 0x0
A_Auto_update_disabled_skips_check_1b69b831:
    .asciz	"Auto-update disabled skips check"

    .section .rdata,"dr",discard,A_Every_Launch_checks_on_startup_4e335d7f
    .globl A_Every_Launch_checks_on_startup_4e335d7f
    .p2align 3, 0x0
A_Every_Launch_checks_on_startup_4e335d7f:
    .asciz	"Every Launch checks on startup"

    .section .rdata,"dr",discard,A_Every_Launch_does_not_re_check_o_973d6ffa
    .globl A_Every_Launch_does_not_re_check_o_973d6ffa
    .p2align 3, 0x0
A_Every_Launch_does_not_re_check_o_973d6ffa:
    .asciz	"Every Launch does not re-check on timer"

    .section .rdata,"dr",discard,A_Never_checked_triggers_immediate_f0f771ff
    .globl A_Never_checked_triggers_immediate_f0f771ff
    .p2align 3, 0x0
A_Never_checked_triggers_immediate_f0f771ff:
    .asciz	"Never checked triggers immediately"

    .section .rdata,"dr",discard,A_Interval_not_elapsed_skips_check_13ccba8d
    .globl A_Interval_not_elapsed_skips_check_13ccba8d
    .p2align 3, 0x0
A_Interval_not_elapsed_skips_check_13ccba8d:
    .asciz	"Interval not elapsed skips check"

    .section .rdata,"dr",discard,A_Interval_elapsed_triggers_check_5e4c9764
    .globl A_Interval_elapsed_triggers_check_5e4c9764
    .p2align 3, 0x0
A_Interval_elapsed_triggers_check_5e4c9764:
    .asciz	"Interval elapsed triggers check"

    .section .rdata,"dr",discard,A_Backward_clock_jump_triggers_che_08b67b3f
    .globl A_Backward_clock_jump_triggers_che_08b67b3f
    .p2align 3, 0x0
A_Backward_clock_jump_triggers_che_08b67b3f:
    .asciz	"Backward clock jump triggers check"

    .section .rdata,"dr",discard,A_Generate_self_update_apply_scrip_df8917e4
    .globl A_Generate_self_update_apply_scrip_df8917e4
    .p2align 3, 0x0
A_Generate_self_update_apply_scrip_df8917e4:
    .asciz	"Generate self-update apply script"

    .section .rdata,"dr",discard,W_Software_xImageMachine_TestSandb_6a3d5ab4
    .globl W_Software_xImageMachine_TestSandb_6a3d5ab4
    .p2align 4, 0x0
W_Software_xImageMachine_TestSandb_6a3d5ab4:
    # 'Software\\xImageMachine_TestSandbox_%u'
    .short 83,111,102,116,119,97,114,101,92,120,73,109,97,103,101,77
    .short 97,99,104,105,110,101,95,84,101,115,116,83,97,110,100,98
    .short 111,120,95,37,117,0

    .section .rdata,"dr",discard,W_C_Program_Files_xImageMachine_xI_3b24019f
    .globl W_C_Program_Files_xImageMachine_xI_3b24019f
    .p2align 4, 0x0
W_C_Program_Files_xImageMachine_xI_3b24019f:
    # 'C:\\Program Files\\xImageMachine\\xImageMachine.exe'
    .short 67,58,92,80,114,111,103,114,97,109,32,70,105,108,101,115
    .short 92,120,73,109,97,103,101,77,97,99,104,105,110,101,92,120
    .short 73,109,97,103,101,77,97,99,104,105,110,101,46,101,120,101
    .short 0

    .section .rdata,"dr",discard,A_Register_Windows_file_associatio_d9bed8fa
    .globl A_Register_Windows_file_associatio_d9bed8fa
    .p2align 3, 0x0
A_Register_Windows_file_associatio_d9bed8fa:
    .asciz	"Register Windows file associations in sandbox"

    .section .rdata,"dr",discard,W_s_Classes_jpg_OpenWithProgids_dcb50fdf
    .globl W_s_Classes_jpg_OpenWithProgids_dcb50fdf
    .p2align 4, 0x0
W_s_Classes_jpg_OpenWithProgids_dcb50fdf:
    # '%s\\Classes\\.jpg\\OpenWithProgids'
    .short 37,115,92,67,108,97,115,115,101,115,92,46,106,112,103,92
    .short 79,112,101,110,87,105,116,104,80,114,111,103,105,100,115,0

    .section .rdata,"dr",discard,W_xImageMachine_Image_53d18813
    .globl W_xImageMachine_Image_53d18813
    .p2align 3, 0x0
W_xImageMachine_Image_53d18813:
    # 'xImageMachine.Image'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,46,73,109
    .short 97,103,101,0

    .section .rdata,"dr",discard,A_jpg_OpenWithProgids_contains_xIm_cbf4628f
    .globl A_jpg_OpenWithProgids_contains_xIm_cbf4628f
    .p2align 3, 0x0
A_jpg_OpenWithProgids_contains_xIm_cbf4628f:
    .asciz	".jpg OpenWithProgids contains xImageMachine.Image"

    .section .rdata,"dr",discard,W_s_RegisteredApplications_71e759dd
    .globl W_s_RegisteredApplications_71e759dd
    .p2align 3, 0x0
W_s_RegisteredApplications_71e759dd:
    # '%s\\RegisteredApplications'
    .short 37,115,92,82,101,103,105,115,116,101,114,101,100,65,112,112
    .short 108,105,99,97,116,105,111,110,115,0

    .section .rdata,"dr",discard,W_xImageMachine_a3b5be7f
    .globl W_xImageMachine_a3b5be7f
    .p2align 3, 0x0
W_xImageMachine_a3b5be7f:
    # 'xImageMachine'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_xImageMachine_Capabilities_a91bbb4a
    .globl W_xImageMachine_Capabilities_a91bbb4a
    .p2align 3, 0x0
W_xImageMachine_Capabilities_a91bbb4a:
    # 'xImageMachine\\Capabilities'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,92,67,97
    .short 112,97,98,105,108,105,116,105,101,115,0

    .section .rdata,"dr",discard,A_RegisteredApplications_points_to_e1227908
    .globl A_RegisteredApplications_points_to_e1227908
    .p2align 3, 0x0
A_RegisteredApplications_points_to_e1227908:
    .asciz	"RegisteredApplications points to xImageMachine Capabilities"

    .section .rdata,"dr",discard,W_s_Classes_xImageMachine_Image_sh_6ba9b0a6
    .globl W_s_Classes_xImageMachine_Image_sh_6ba9b0a6
    .p2align 4, 0x0
W_s_Classes_xImageMachine_Image_sh_6ba9b0a6:
    # '%s\\Classes\\xImageMachine.Image\\shell\\open\\command'
    .short 37,115,92,67,108,97,115,115,101,115,92,120,73,109,97,103
    .short 101,77,97,99,104,105,110,101,46,73,109,97,103,101,92,115
    .short 104,101,108,108,92,111,112,101,110,92,99,111,109,109,97,110
    .short 100,0

    .section .rdata,"dr",discard,W_xImageMachine_exe_e87f79f2
    .globl W_xImageMachine_exe_e87f79f2
    .p2align 3, 0x0
W_xImageMachine_exe_e87f79f2:
    # 'xImageMachine.exe'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,46,101,120
    .short 101,0

    .section .rdata,"dr",discard,W_1_1f9b8064
    .globl W_1_1f9b8064
    .p2align 2, 0x0
W_1_1f9b8064:
    # '%1'
    .short 37,49,0

    .section .rdata,"dr",discard,A_ProgID_open_command_includes_exe_71800440
    .globl A_ProgID_open_command_includes_exe_71800440
    .p2align 3, 0x0
A_ProgID_open_command_includes_exe_71800440:
    .asciz	"ProgID open command includes exe path and %1"

    .section .rdata,"dr",discard,W_s_Classes_xImageMachine_Image_b0b2fe4c
    .globl W_s_Classes_xImageMachine_Image_b0b2fe4c
    .p2align 3, 0x0
W_s_Classes_xImageMachine_Image_b0b2fe4c:
    # '%s\\Classes\\xImageMachine.Image'
    .short 37,115,92,67,108,97,115,115,101,115,92,120,73,109,97,103
    .short 101,77,97,99,104,105,110,101,46,73,109,97,103,101,0

    .section .rdata,"dr",discard,A_Unregister_removes_xImageMachine_60c9380b
    .globl A_Unregister_removes_xImageMachine_60c9380b
    .p2align 3, 0x0
A_Unregister_removes_xImageMachine_60c9380b:
    .asciz	"Unregister removes xImageMachine.Image ProgID"

    .section .rdata,"dr",discard,W_s_dim_test_png_ae44368e
    .globl W_s_dim_test_png_ae44368e
    .p2align 3, 0x0
W_s_dim_test_png_ae44368e:
    # '%s\\dim_test.png'
    .short 37,115,92,100,105,109,95,116,101,115,116,46,112,110,103,0

    .section .rdata,"dr",discard,W_s_dim_test_bmp_e408b08f
    .globl W_s_dim_test_bmp_e408b08f
    .p2align 3, 0x0
W_s_dim_test_bmp_e408b08f:
    # '%s\\dim_test.bmp'
    .short 37,115,92,100,105,109,95,116,101,115,116,46,98,109,112,0

    .section .rdata,"dr",discard,W_s_portrait_test_jpg_ab580ba3
    .globl W_s_portrait_test_jpg_ab580ba3
    .p2align 3, 0x0
W_s_portrait_test_jpg_ab580ba3:
    # '%s\\portrait_test.jpg'
    .short 37,115,92,112,111,114,116,114,97,105,116,95,116,101,115,116
    .short 46,106,112,103,0

    .section .rdata,"dr",discard,A_Save_PNG_for_dimension_thumbnail_b546281a
    .globl A_Save_PNG_for_dimension_thumbnail_b546281a
    .p2align 3, 0x0
A_Save_PNG_for_dimension_thumbnail_b546281a:
    .asciz	"Save PNG for dimension & thumbnail tests"

    .section .rdata,"dr",discard,A_Save_BMP_for_dimension_tests_fabc27b3
    .globl A_Save_BMP_for_dimension_tests_fabc27b3
    .p2align 3, 0x0
A_Save_BMP_for_dimension_tests_fabc27b3:
    .asciz	"Save BMP for dimension tests"

    .section .rdata,"dr",discard,A_Save_portrait_JPEG_for_thumbnail_4ba9da07
    .globl A_Save_portrait_JPEG_for_thumbnail_4ba9da07
    .p2align 3, 0x0
A_Save_portrait_JPEG_for_thumbnail_4ba9da07:
    .asciz	"Save portrait JPEG for thumbnail tests"

    .section .rdata,"dr",discard,A_Fast_JPEG_header_dimensions_36ed25cb
    .globl A_Fast_JPEG_header_dimensions_36ed25cb
    .p2align 3, 0x0
A_Fast_JPEG_header_dimensions_36ed25cb:
    .asciz	"Fast JPEG header dimensions"

    .section .rdata,"dr",discard,A_Fast_PNG_header_dimensions_bc75389f
    .globl A_Fast_PNG_header_dimensions_bc75389f
    .p2align 3, 0x0
A_Fast_PNG_header_dimensions_bc75389f:
    .asciz	"Fast PNG header dimensions"

    .section .rdata,"dr",discard,A_Fast_BMP_header_dimensions_a40ab3d3
    .globl A_Fast_BMP_header_dimensions_a40ab3d3
    .p2align 3, 0x0
A_Fast_BMP_header_dimensions_a40ab3d3:
    .asciz	"Fast BMP header dimensions"

    .section .rdata,"dr",discard,A_Fast_TGA_header_dimensions_c840b48c
    .globl A_Fast_TGA_header_dimensions_c840b48c
    .p2align 3, 0x0
A_Fast_TGA_header_dimensions_c840b48c:
    .asciz	"Fast TGA header dimensions"

    .section .rdata,"dr",discard,W_s_tcache_test_a8a03641
    .globl W_s_tcache_test_a8a03641
    .p2align 3, 0x0
W_s_tcache_test_a8a03641:
    # '%s\\tcache_test'
    .short 37,115,92,116,99,97,99,104,101,95,116,101,115,116,0

    .section .rdata,"dr",discard,A_Landscape_thumbnail_fits_160x146_08effd8b
    .globl A_Landscape_thumbnail_fits_160x146_08effd8b
    .p2align 3, 0x0
A_Landscape_thumbnail_fits_160x146_08effd8b:
    .asciz	"Landscape thumbnail fits 160x146 box with exact aspect ratio"

    .section .rdata,"dr",discard,A_Portrait_thumbnail_fits_160x146__38ef87f7
    .globl A_Portrait_thumbnail_fits_160x146__38ef87f7
    .p2align 3, 0x0
A_Portrait_thumbnail_fits_160x146__38ef87f7:
    .asciz	"Portrait thumbnail fits 160x146 box for 1:1 blit"

    .section .rdata,"dr",discard,A_Disk_thumbnail_cache_persists_en_f029ffdc
    .globl A_Disk_thumbnail_cache_persists_en_f029ffdc
    .p2align 3, 0x0
A_Disk_thumbnail_cache_persists_en_f029ffdc:
    .asciz	"Disk thumbnail cache persists entries across restart"

    .section .rdata,"dr",discard,A_Cached_thumbnail_reload_returns__8a3eb390
    .globl A_Cached_thumbnail_reload_returns__8a3eb390
    .p2align 3, 0x0
A_Cached_thumbnail_reload_returns__8a3eb390:
    .asciz	"Cached thumbnail reload returns exact dimensions and pixels"

    .section .rdata,"dr",discard,W_C_photos_img_03d_jpg_6b4b22e5
    .globl W_C_photos_img_03d_jpg_6b4b22e5
    .p2align 3, 0x0
W_C_photos_img_03d_jpg_6b4b22e5:
    # 'C:\\photos\\img_%03d.jpg'
    .short 67,58,92,112,104,111,116,111,115,92,105,109,103,95,37,48
    .short 51,100,46,106,112,103,0

    .section .rdata,"dr",discard,A_Bounded_cache_enforces_max_entri_fc909156
    .globl A_Bounded_cache_enforces_max_entri_fc909156
    .p2align 3, 0x0
A_Bounded_cache_enforces_max_entri_fc909156:
    .asciz	"Bounded cache enforces max entries and byte cap"

    .section .rdata,"dr",discard,W_s_xthumbs_v1_dat_98652149
    .globl W_s_xthumbs_v1_dat_98652149
    .p2align 3, 0x0
W_s_xthumbs_v1_dat_98652149:
    # '%s\\xthumbs_v1.dat'
    .short 37,115,92,120,116,104,117,109,98,115,95,118,49,46,100,97
    .short 116,0

    .section .rdata,"dr",discard,A_Disk_cache_compaction_reclaims_r_ecc1d0f3
    .globl A_Disk_cache_compaction_reclaims_r_ecc1d0f3
    .p2align 3, 0x0
A_Disk_cache_compaction_reclaims_r_ecc1d0f3:
    .asciz	"Disk cache compaction reclaims real file bytes on disk"

    .section .rdata,"dr",discard,W_C_photos_img_019_jpg_23acfafd
    .globl W_C_photos_img_019_jpg_23acfafd
    .p2align 3, 0x0
W_C_photos_img_019_jpg_23acfafd:
    # 'C:\\photos\\img_019.jpg'
    .short 67,58,92,112,104,111,116,111,115,92,105,109,103,95,48,49
    .short 57,46,106,112,103,0

    .section .rdata,"dr",discard,A_Cache_invalidates_when_file_size_e1288393
    .globl A_Cache_invalidates_when_file_size_e1288393
    .p2align 3, 0x0
A_Cache_invalidates_when_file_size_e1288393:
    .asciz	"Cache invalidates when file size changes"

    .section .rdata,"dr",discard,A_Cache_hits_for_newest_un_evicted_a286a27e
    .globl A_Cache_hits_for_newest_un_evicted_a286a27e
    .p2align 4, 0x0
A_Cache_hits_for_newest_un_evicted_a286a27e:
    .asciz	"Cache hits for newest un-evicted entry with matching size and mtime"

    .section .rdata,"dr",discard,A_Clear_cache_removes_all_entries__6cd54144
    .globl A_Clear_cache_removes_all_entries__6cd54144
    .p2align 3, 0x0
A_Clear_cache_removes_all_entries__6cd54144:
    .asciz	"Clear cache removes all entries and resets bytes"

    .section .rdata,"dr",discard,A_Tiled_rotate90_CW_preserves_exac_70e54940
    .globl A_Tiled_rotate90_CW_preserves_exac_70e54940
    .p2align 3, 0x0
A_Tiled_rotate90_CW_preserves_exac_70e54940:
    .asciz	"Tiled rotate90 CW preserves exact pixel placement"

    .section .rdata,"dr",discard,A_Tiled_rotate90_CCW_restores_exac_8b574371
    .globl A_Tiled_rotate90_CCW_restores_exac_8b574371
    .p2align 3, 0x0
A_Tiled_rotate90_CCW_restores_exac_8b574371:
    .asciz	"Tiled rotate90 CCW restores exact pixel placement"

    .section .rdata,"dr",discard,W_C_art_design_psd_69ccad0b
    .globl W_C_art_design_psd_69ccad0b
    .p2align 3, 0x0
W_C_art_design_psd_69ccad0b:
    # 'C:\\art\\design.psd'
    .short 67,58,92,97,114,116,92,100,101,115,105,103,110,46,112,115
    .short 100,0

    .section .rdata,"dr",discard,A_psd_is_recognized_as_supported_6fb4a885
    .globl A_psd_is_recognized_as_supported_6fb4a885
    .p2align 3, 0x0
A_psd_is_recognized_as_supported_6fb4a885:
    .asciz	".psd is recognized as supported"

    .section .rdata,"dr",discard,W_C_art_poster_psb_a64da059
    .globl W_C_art_poster_psb_a64da059
    .p2align 3, 0x0
W_C_art_poster_psb_a64da059:
    # 'C:\\art\\poster.psb'
    .short 67,58,92,97,114,116,92,112,111,115,116,101,114,46,112,115
    .short 98,0

    .section .rdata,"dr",discard,A_psb_is_recognized_as_supported_50b0eb4d
    .globl A_psb_is_recognized_as_supported_50b0eb4d
    .p2align 3, 0x0
A_psb_is_recognized_as_supported_50b0eb4d:
    .asciz	".psb is recognized as supported"

    .section .rdata,"dr",discard,W_s_test_rgb_psd_a05d8000
    .globl W_s_test_rgb_psd_a05d8000
    .p2align 3, 0x0
W_s_test_rgb_psd_a05d8000:
    # '%s\\test_rgb.psd'
    .short 37,115,92,116,101,115,116,95,114,103,98,46,112,115,100,0
    .section .rdata,"dr"
.L__const.main.r:                       # @__const.main.r
    .ascii	"\377\000\000\310"
.L__const.main.g:                       # @__const.main.g
    .ascii	"\000\377\000\226"
.L__const.main.b:                       # @__const.main.b
    .ascii	"\000\000\377d"

    .section .rdata,"dr",discard,A_Fast_PSD_header_dimensions_cc5d8ed7
    .globl A_Fast_PSD_header_dimensions_cc5d8ed7
    .p2align 3, 0x0
A_Fast_PSD_header_dimensions_cc5d8ed7:
    .asciz	"Fast PSD header dimensions"

    .section .rdata,"dr",discard,A_8_bit_RGB_Raw_PSD_decodes_exact__b5bcff26
    .globl A_8_bit_RGB_Raw_PSD_decodes_exact__b5bcff26
    .p2align 3, 0x0
A_8_bit_RGB_Raw_PSD_decodes_exact__b5bcff26:
    .asciz	"8-bit RGB Raw PSD decodes exact BGRA pixels"

    .section .rdata,"dr",discard,A_ximg_save_refuses_to_overwrite_P_ef3d41ad
    .globl A_ximg_save_refuses_to_overwrite_P_ef3d41ad
    .p2align 3, 0x0
A_ximg_save_refuses_to_overwrite_P_ef3d41ad:
    .asciz	"ximg_save refuses to overwrite PSD with flat PNG"

    .section .rdata,"dr",discard,W_s_test_rle_alpha_psd_4ac476fb
    .globl W_s_test_rle_alpha_psd_4ac476fb
    .p2align 3, 0x0
W_s_test_rle_alpha_psd_4ac476fb:
    # '%s\\test_rle_alpha.psd'
    .short 37,115,92,116,101,115,116,95,114,108,101,95,97,108,112,104
    .short 97,46,112,115,100,0

    .section .rdata,"dr",discard,A_8_bit_RGBA_RLE_PSD_with_negative_a729fdba
    .globl A_8_bit_RGBA_RLE_PSD_with_negative_a729fdba
    .p2align 4, 0x0
A_8_bit_RGBA_RLE_PSD_with_negative_a729fdba:
    .asciz	"8-bit RGBA RLE PSD with negative layer_count preserves merged alpha"

    .section .rdata,"dr",discard,W_s_test_user_alpha_psd_06bfe228
    .globl W_s_test_user_alpha_psd_06bfe228
    .p2align 3, 0x0
W_s_test_user_alpha_psd_06bfe228:
    # '%s\\test_user_alpha.psd'
    .short 37,115,92,116,101,115,116,95,117,115,101,114,95,97,108,112
    .short 104,97,46,112,115,100,0
    .section .rdata,"dr"
.L__const.main.data:                    # @__const.main.data
    .asciz	"PZdnx\202\000"

    .section .rdata,"dr",discard,A_Positive_layer_count_treats_extr_b6c92f02
    .globl A_Positive_layer_count_treats_extr_b6c92f02
    .p2align 4, 0x0
A_Positive_layer_count_treats_extr_b6c92f02:
    .asciz	"Positive layer_count treats extra channel as non-transparency (alpha stays 255)"

    .section .rdata,"dr",discard,W_s_test_16bit_psd_ad6b23e2
    .globl W_s_test_16bit_psd_ad6b23e2
    .p2align 3, 0x0
W_s_test_16bit_psd_ad6b23e2:
    # '%s\\test_16bit.psd'
    .short 37,115,92,116,101,115,116,95,49,54,98,105,116,46,112,115
    .short 100,0

    .section .rdata,"dr",discard,A_16_bit_RGB_PSD_converts_big_endi_8c7208f9
    .globl A_16_bit_RGB_PSD_converts_big_endi_8c7208f9
    .p2align 3, 0x0
A_16_bit_RGB_PSD_converts_big_endi_8c7208f9:
    .asciz	"16-bit RGB PSD converts big-endian 16-bit channels cleanly"

    .section .rdata,"dr",discard,W_s_test_32bit_zip_pred_psd_c81de41e
    .globl W_s_test_32bit_zip_pred_psd_c81de41e
    .p2align 3, 0x0
W_s_test_32bit_zip_pred_psd_c81de41e:
    # '%s\\test_32bit_zip_pred.psd'
    .short 37,115,92,116,101,115,116,95,51,50,98,105,116,95,122,105
    .short 112,95,112,114,101,100,46,112,115,100,0

    .section .rdata,"dr",discard,A_32_bit_float_HDR_RGB_PSD_with_ZI_ce046d95
    .globl A_32_bit_float_HDR_RGB_PSD_with_ZI_ce046d95
    .p2align 4, 0x0
A_32_bit_float_HDR_RGB_PSD_with_ZI_ce046d95:
    .asciz	"32-bit float HDR RGB PSD with ZIP+prediction decodes & gamma-maps cleanly"

    .section .rdata,"dr",discard,W_s_test_cmyk_psd_13125f70
    .globl W_s_test_cmyk_psd_13125f70
    .p2align 3, 0x0
W_s_test_cmyk_psd_13125f70:
    # '%s\\test_cmyk.psd'
    .short 37,115,92,116,101,115,116,95,99,109,121,107,46,112,115,100
    .short 0
    .section .rdata,"dr"
.L__const.main.c_ch:                    # @__const.main.c_ch
    .ascii	"\377\377\000\377"
.L__const.main.y_ch:                    # @__const.main.y_ch
    .asciz	"\377\377\377"
.L__const.main.k_ch:                    # @__const.main.k_ch
    .ascii	"\377\000\377\377"

    .section .rdata,"dr",discard,A_8_bit_CMYK_PSD_converts_inverted_e3ad6d3d
    .globl A_8_bit_CMYK_PSD_converts_inverted_e3ad6d3d
    .p2align 3, 0x0
A_8_bit_CMYK_PSD_converts_inverted_e3ad6d3d:
    .asciz	"8-bit CMYK PSD converts inverted CMYK channels to exact RGB"

    .section .rdata,"dr",discard,W_s_test_idx_psd_74bb4b29
    .globl W_s_test_idx_psd_74bb4b29
    .p2align 3, 0x0
W_s_test_idx_psd_74bb4b29:
    # '%s\\test_idx.psd'
    .short 37,115,92,116,101,115,116,95,105,100,120,46,112,115,100,0

    .section .rdata,"dr",discard,W_s_test_bmp_psd_314494e9
    .globl W_s_test_bmp_psd_314494e9
    .p2align 3, 0x0
W_s_test_bmp_psd_314494e9:
    # '%s\\test_bmp.psd'
    .short 37,115,92,116,101,115,116,95,98,109,112,46,112,115,100,0

    .section .rdata,"dr",discard,W_s_test_lab_psd_ffae9d43
    .globl W_s_test_lab_psd_ffae9d43
    .p2align 3, 0x0
W_s_test_lab_psd_ffae9d43:
    # '%s\\test_lab.psd'
    .short 37,115,92,116,101,115,116,95,108,97,98,46,112,115,100,0

    .section .rdata,"dr",discard,A_8BIM_8725d652
    .globl A_8BIM_8725d652
    .p2align 2, 0x0
A_8BIM_8725d652:
    .asciz	"8BIM"
    .section .rdata,"dr"
.L__const.main.idx_px:                  # @__const.main.idx_px
    .ascii	"\001\002"

    .section .rdata,"dr",discard,A_Indexed_PSD_decodes_768_byte_pal_1d2af848
    .globl A_Indexed_PSD_decodes_768_byte_pal_1d2af848
    .p2align 4, 0x0
A_Indexed_PSD_decodes_768_byte_pal_1d2af848:
    .asciz	"Indexed PSD decodes 768-byte palette and Resource 1047 transparency index"

    .section .rdata,"dr",discard,A_1_bit_Bitmap_PSD_unpacks_MSB_fir_4222c908
    .globl A_1_bit_Bitmap_PSD_unpacks_MSB_fir_4222c908
    .p2align 3, 0x0
A_1_bit_Bitmap_PSD_unpacks_MSB_fir_4222c908:
    .asciz	"1-bit Bitmap PSD unpacks MSB-first monochrome pixels"
    .section .rdata,"dr"
.L__const.main.lp:                      # @__const.main.lp
    .asciz	"\377"
.L__const.main.bp:                      # @__const.main.bp
    .zero 2,128

    .section .rdata,"dr",discard,A_8_bit_CIE_Lab_PSD_converts_white_7879cea5
    .globl A_8_bit_CIE_Lab_PSD_converts_white_7879cea5
    .p2align 3, 0x0
A_8_bit_CIE_Lab_PSD_converts_white_7879cea5:
    .asciz	"8-bit CIE Lab PSD converts white and black accurately"

    .section .rdata,"dr",discard,W_s_test_big_psb_b6b9425c
    .globl W_s_test_big_psb_b6b9425c
    .p2align 3, 0x0
W_s_test_big_psb_b6b9425c:
    # '%s\\test_big.psb'
    .short 37,115,92,116,101,115,116,95,98,105,103,46,112,115,98,0
    .section .rdata,"dr"
.L__const.main.run:                     # @__const.main.run
    .ascii	"\376\261"

    .section .rdata,"dr",discard,A_Fast_PSB_header_dimensions_05c3dda7
    .globl A_Fast_PSB_header_dimensions_05c3dda7
    .p2align 3, 0x0
A_Fast_PSB_header_dimensions_05c3dda7:
    .asciz	"Fast PSB header dimensions"

    .section .rdata,"dr",discard,A_PSB_v2_with_64_bit_lengths_and_3_350f9e6d
    .globl A_PSB_v2_with_64_bit_lengths_and_3_350f9e6d
    .p2align 4, 0x0
A_PSB_v2_with_64_bit_lengths_and_3_350f9e6d:
    .asciz	"PSB v2 with 64-bit lengths and 32-bit RLE row counts decodes cleanly"

    .section .rdata,"dr",discard,W_s_test_nocompat_psd_49f66235
    .globl W_s_test_nocompat_psd_49f66235
    .p2align 3, 0x0
W_s_test_nocompat_psd_49f66235:
    # '%s\\test_nocompat.psd'
    .short 37,115,92,116,101,115,116,95,110,111,99,111,109,112,97,116
    .short 46,112,115,100,0

    .section .rdata,"dr",discard,A_8BIMnorm_09eb7678
    .globl A_8BIMnorm_09eb7678
    .p2align 3, 0x0
A_8BIMnorm_09eb7678:
    .asciz	"8BIMnorm"
    .section .rdata,"dr"
.L__const.main.l0:                      # @__const.main.l0
    .zero 4
    .zero 4,200
    .zero 4,50
.L__const.main.l1:                      # @__const.main.l1
    .zero 4,255
    .zero 4
    .zero 4

    .section .rdata,"dr",discard,A_Maximize_Compatibility_OFF_PSD_f_ac01eec2
    .globl A_Maximize_Compatibility_OFF_PSD_f_ac01eec2
    .p2align 4, 0x0
A_Maximize_Compatibility_OFF_PSD_f_ac01eec2:
    .asciz	"Maximize Compatibility OFF PSD falls back to compositing visible layers and skips hidden layers"

    .section .rdata,"dr",discard,W_s_test_thumb_psd_932de2dc
    .globl W_s_test_thumb_psd_932de2dc
    .p2align 3, 0x0
W_s_test_thumb_psd_932de2dc:
    # '%s\\test_thumb.psd'
    .short 37,115,92,116,101,115,116,95,116,104,117,109,98,46,112,115
    .short 100,0

    .section .rdata,"dr",discard,W_jpg_9ba26105
    .globl W_jpg_9ba26105
    .p2align 3, 0x0
W_jpg_9ba26105:
    # '.jpg'
    .short 46,106,112,103,0

    .section .rdata,"dr",discard,A_PSD_fast_thumbnail_extraction_us_1b101aaa
    .globl A_PSD_fast_thumbnail_extraction_us_1b101aaa
    .p2align 3, 0x0
A_PSD_fast_thumbnail_extraction_us_1b101aaa:
    .asciz	"PSD fast thumbnail extraction uses embedded JPEG resource 1036"

    .section .rdata,"dr",discard,A_PSD_without_embedded_thumbnail_g_4ca9a86c
    .globl A_PSD_without_embedded_thumbnail_g_4ca9a86c
    .p2align 4, 0x0
A_PSD_without_embedded_thumbnail_g_4ca9a86c:
    .asciz	"PSD without embedded thumbnail generates thumbnail from native decoder"

    .section .rdata,"dr",discard,W_s_test_zip_fixed_psd_063b80a1
    .globl W_s_test_zip_fixed_psd_063b80a1
    .p2align 3, 0x0
W_s_test_zip_fixed_psd_063b80a1:
    # '%s\\test_zip_fixed.psd'
    .short 37,115,92,116,101,115,116,95,122,105,112,95,102,105,120,101
    .short 100,46,112,115,100,0

    .section .rdata,"dr",discard,W_s_test_zip_dyn_psd_a3bfa982
    .globl W_s_test_zip_dyn_psd_a3bfa982
    .p2align 3, 0x0
W_s_test_zip_dyn_psd_a3bfa982:
    # '%s\\test_zip_dyn.psd'
    .short 37,115,92,116,101,115,116,95,122,105,112,95,100,121,110,46
    .short 112,115,100,0
    .section .rdata,"dr"
    .p2align 3, 0x0
main.defl_fixed:
    .asciz	"\343\022\221\323\340\242\000\003"

    .section .rdata,"dr",discard,A_Fixed_Huffman_btype_1_LZ77_ZIP_P_5f622384
    .globl A_Fixed_Huffman_btype_1_LZ77_ZIP_P_5f622384
    .p2align 3, 0x0
A_Fixed_Huffman_btype_1_LZ77_ZIP_P_5f622384:
    .asciz	"Fixed-Huffman (btype=1) + LZ77 ZIP PSD inflates exact pixels"
    .section .rdata,"dr"
    .p2align 4, 0x0
main.defl_dyn:
    .ascii	"\035\222\t\025D1\b\003+'r\220\203\034\344 \2533\274\275\376\026\b9:\357u2\235I:\225~\323\365\336\f\017o9\177\351y=\303!\245G_3\322\257\254U\350\2527\305\314\320\320o\267\212\242\345\3122\272\033*\345W\272w\006\200\245c_\304\256\267\0242\224\351\344\335\r\037*\273\314\302\311\355\005\350\026\303\254\310\336\266\245\265\016\217\237a\023C\302\316\016\024vQ\345\350Xl\250\336\026{\252\240F\207\355\000C\204U\220\201\272\005\340_\235\tuT\020\313Y\301\341Z\",T\250\016\370r\202\243\232\246\266A\273\316\255\024\206\2053\210\361Aq\000:\341\274\360\211=\343\236s\023\177[\342\250\204\275\326\353\232\035\320t\311\002\271Z\345\2166\024=\275\355\220\021M?X\272(\006#vA\001s\260L\272fH\271hR\222\361\360e.+O\235 ~\324\305\221\270\0265\206\0033j|P\377P\021\241=m\223\336\\\346\350P\241\021\270\375\344\237\r\272pk\312\004\340\254\262\366\031N\361Z\021s_D\f^8\357Re\013v\311H\367\r]\343\364\207[%\356\350\030\t\337\205\345/\340R\340\202\321pX\206\256p\236!\306\334U\261,^\344u&\037"
.L__const.main.zhdr.1:                  # @__const.main.zhdr.1
    .ascii	"x\234"

    .section .rdata,"dr",discard,A_Dynamic_Huffman_btype_2_LZ77_ZIP_26088eb2
    .globl A_Dynamic_Huffman_btype_2_LZ77_ZIP_26088eb2
    .p2align 3, 0x0
A_Dynamic_Huffman_btype_2_LZ77_ZIP_26088eb2:
    .asciz	"Dynamic-Huffman (btype=2) + LZ77 ZIP PSD inflates exact pixels"

    .section .rdata,"dr",discard,W_s_test_bad_psd_295acf5e
    .globl W_s_test_bad_psd_295acf5e
    .p2align 3, 0x0
W_s_test_bad_psd_295acf5e:
    # '%s\\test_bad.psd'
    .short 37,115,92,116,101,115,116,95,98,97,100,46,112,115,100,0

    .section .rdata,"dr",discard,A_8BPS_000_001_000_000_000_000_000_3b02d77c
    .globl A_8BPS_000_001_000_000_000_000_000_3b02d77c
    .p2align 3, 0x0
A_8BPS_000_001_000_000_000_000_000_3b02d77c:
    .asciz	"8BPS\000\001\000\000\000\000\000\000\000\003"

    .section .rdata,"dr",discard,A_Truncated_PSD_dimensions_fails_s_560c6a66
    .globl A_Truncated_PSD_dimensions_fails_s_560c6a66
    .p2align 3, 0x0
A_Truncated_PSD_dimensions_fails_s_560c6a66:
    .asciz	"Truncated PSD dimensions fails safely"

    .section .rdata,"dr",discard,A_Truncated_PSD_load_returns_NULL__3b64c7af
    .globl A_Truncated_PSD_load_returns_NULL__3b64c7af
    .p2align 3, 0x0
A_Truncated_PSD_load_returns_NULL__3b64c7af:
    .asciz	"Truncated PSD load returns NULL safely"

    .section .rdata,"dr",discard,A_Opaque_image_reports_ximg_has_al_c3c07c7f
    .globl A_Opaque_image_reports_ximg_has_al_c3c07c7f
    .p2align 3, 0x0
A_Opaque_image_reports_ximg_has_al_c3c07c7f:
    .asciz	"Opaque image reports ximg_has_alpha == false"

    .section .rdata,"dr",discard,A_Transparent_image_reports_ximg_h_e26be7f4
    .globl A_Transparent_image_reports_ximg_h_e26be7f4
    .p2align 3, 0x0
A_Transparent_image_reports_ximg_h_e26be7f4:
    .asciz	"Transparent image reports ximg_has_alpha == true"
    .section .rdata,"dr"
    .p2align 2, 0x0
.L__const.main.full_rc:
    .long 0                               # 0x0
    .long 0                               # 0x0
    .long 128                             # 0x80
    .long 64                              # 0x40

    .section .rdata,"dr",discard,A_1_1_transparent_draw_renders_che_b604d62a
    .globl A_1_1_transparent_draw_renders_che_b604d62a
    .p2align 4, 0x0
A_1_1_transparent_draw_renders_che_b604d62a:
    .asciz	"1:1 transparent draw renders checkerboard behind transparent pixels and preserves black artwork"

    .section .rdata,"dr",discard,A_Downscaled_transparent_draw_pres_209bc909
    .globl A_Downscaled_transparent_draw_pres_209bc909
    .p2align 4, 0x0
A_Downscaled_transparent_draw_pres_209bc909:
    .asciz	"Downscaled transparent draw preserves black artwork on light checkerboard"

    .section .rdata,"dr",discard,A_Upscaled_transparent_draw_preser_f18345e7
    .globl A_Upscaled_transparent_draw_preser_f18345e7
    .p2align 4, 0x0
A_Upscaled_transparent_draw_preser_f18345e7:
    .asciz	"Upscaled transparent draw preserves black artwork on light checkerboard"

    .section .rdata,"dr",discard,A_Non_checkerboard_alpha_draw_blen_d9191528
    .globl A_Non_checkerboard_alpha_draw_blen_d9191528
    .p2align 4, 0x0
A_Non_checkerboard_alpha_draw_blen_d9191528:
    .asciz	"Non-checkerboard alpha draw blends cleanly over page background"

    .section .rdata,"dr",discard,A_preserve_clipboard_17d3582d
    .globl A_preserve_clipboard_17d3582d
    .p2align 3, 0x0
A_preserve_clipboard_17d3582d:
    .asciz	"--preserve-clipboard"

    .section .rdata,"dr",discard,A_Copy_image_to_clipboard_succeeds_894c1480
    .globl A_Copy_image_to_clipboard_succeeds_894c1480
    .p2align 3, 0x0
A_Copy_image_to_clipboard_succeeds_894c1480:
    .asciz	"Copy image to clipboard succeeds"

    .section .rdata,"dr",discard,W_PNG_fc46f528
    .globl W_PNG_fc46f528
    .p2align 3, 0x0
W_PNG_fc46f528:
    # 'PNG'
    .short 80,78,71,0

    .section .rdata,"dr",discard,A_Clipboard_contains_PNG_format_wi_9dbaae60
    .globl A_Clipboard_contains_PNG_format_wi_9dbaae60
    .p2align 3, 0x0
A_Clipboard_contains_PNG_format_wi_9dbaae60:
    .asciz	"Clipboard contains PNG format with alpha"

    .section .rdata,"dr",discard,A_Clipboard_CF_DIB_is_valid_24_bit_78762c7d
    .globl A_Clipboard_CF_DIB_is_valid_24_bit_78762c7d
    .p2align 4, 0x0
A_Clipboard_CF_DIB_is_valid_24_bit_78762c7d:
    .asciz	"Clipboard CF_DIB is valid 24-bit bottom-up DIB with white-composited transparency"

    .section .rdata,"dr",discard,A_Copy_file_CF_HDROP_to_clipboard__574d5d91
    .globl A_Copy_file_CF_HDROP_to_clipboard__574d5d91
    .p2align 3, 0x0
A_Copy_file_CF_HDROP_to_clipboard__574d5d91:
    .asciz	"Copy file (CF_HDROP) to clipboard succeeds"

    .section .rdata,"dr",discard,A_Clipboard_CF_HDROP_holds_exact_w_2d9bd502
    .globl A_Clipboard_CF_HDROP_holds_exact_w_2d9bd502
    .p2align 3, 0x0
A_Clipboard_CF_HDROP_holds_exact_w_2d9bd502:
    .asciz	"Clipboard CF_HDROP holds exact wide file path"

    .section .rdata,"dr",discard,A_Copy_file_path_CF_UNICODETEXT_su_a6408c37
    .globl A_Copy_file_path_CF_UNICODETEXT_su_a6408c37
    .p2align 3, 0x0
A_Copy_file_path_CF_UNICODETEXT_su_a6408c37:
    .asciz	"Copy file path (CF_UNICODETEXT) succeeds"

    .section .rdata,"dr",discard,A_Clipboard_CF_UNICODETEXT_matches_e265d352
    .globl A_Clipboard_CF_UNICODETEXT_matches_e265d352
    .p2align 3, 0x0
A_Clipboard_CF_UNICODETEXT_matches_e265d352:
    .asciz	"Clipboard CF_UNICODETEXT matches copied path"

    .section .rdata,"dr",discard,A_xImageMachine_Test_Suite_d_check_d34ee92a
    .globl A_xImageMachine_Test_Suite_d_check_d34ee92a
    .p2align 3, 0x0
A_xImageMachine_Test_Suite_d_check_d34ee92a:
    .asciz	"xImageMachine Test Suite: %d checks run, %d failed.\n"
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_sxImageMachine_CTest_u_d75dcb7c
    .globl W_sxImageMachine_CTest_u_d75dcb7c
    .p2align 3, 0x0
W_sxImageMachine_CTest_u_d75dcb7c:
    # '%sxImageMachine_CTest_%u'
    .short 37,115,120,73,109,97,103,101,77,97,99,104,105,110,101,95
    .short 67,84,101,115,116,95,37,117,0

    .section .rdata,"dr",discard,A_All_156_transitions_are_availabl_62770338
    .globl A_All_156_transitions_are_availabl_62770338
    .p2align 3, 0x0
A_All_156_transitions_are_availabl_62770338:
    .asciz	"All 156 transitions are available"

    .section .rdata,"dr",discard,A_Transition_starts_on_previous_fr_1b88c948
    .globl A_Transition_starts_on_previous_fr_1b88c948
    .p2align 3, 0x0
A_Transition_starts_on_previous_fr_1b88c948:
    .asciz	"Transition starts on previous frame"

    .section .rdata,"dr",discard,A_Transition_ends_on_current_frame_037cb6fb
    .globl A_Transition_ends_on_current_frame_037cb6fb
    .p2align 3, 0x0
A_Transition_ends_on_current_frame_037cb6fb:
    .asciz	"Transition ends on current frame"

    .section .rdata,"dr",discard,A_Duplicate_effects_d_and_d_n_160e6e88
    .globl A_Duplicate_effects_d_and_d_n_160e6e88
    .p2align 3, 0x0
A_Duplicate_effects_d_and_d_n_160e6e88:
    .asciz	"Duplicate effects %d and %d\n"

    .section .rdata,"dr",discard,A_Transition_draws_distinct_interm_6d38da0a
    .globl A_Transition_draws_distinct_interm_6d38da0a
    .p2align 3, 0x0
A_Transition_draws_distinct_interm_6d38da0a:
    .asciz	"Transition draws distinct intermediate frames"

    .section .rdata,"dr",discard,W_s_original_nef_b49f637d
    .globl W_s_original_nef_b49f637d
    .p2align 3, 0x0
W_s_original_nef_b49f637d:
    # '%s\\original.nef'
    .short 37,115,92,111,114,105,103,105,110,97,108,46,110,101,102,0

    .section .rdata,"dr",discard,A_original_09e79370
    .globl A_original_09e79370
    .p2align 3, 0x0
A_original_09e79370:
    .asciz	"original"

    .section .rdata,"dr",discard,A_Unsupported_RAW_format_cannot_be_7eefe931
    .globl A_Unsupported_RAW_format_cannot_be_7eefe931
    .p2align 3, 0x0
A_Unsupported_RAW_format_cannot_be_7eefe931:
    .asciz	"Unsupported RAW format cannot be overwritten"

    .section .rdata,"dr",discard,A_partial_4ef3e840
    .globl A_partial_4ef3e840
    .p2align 3, 0x0
A_partial_4ef3e840:
    .asciz	"partial"

    .section .rdata,"dr",discard,A_Aborted_writes_discard_their_tem_3ea56330
    .globl A_Aborted_writes_discard_their_tem_3ea56330
    .p2align 3, 0x0
A_Aborted_writes_discard_their_tem_3ea56330:
    .asciz	"Aborted writes discard their temporary output"

    .section .rdata,"dr",discard,A_Previous_file_stays_intact_adc9bc2b
    .globl A_Previous_file_stays_intact_adc9bc2b
    .p2align 3, 0x0
A_Previous_file_stays_intact_adc9bc2b:
    .asciz	"Previous file stays intact"
    .section .rdata,"dr"
    .p2align 3, 0x0
test_save_guards.gif:
    .ascii	"GIF89a\001\000\001\000\200\000\000\000\000\000\377\377\377,\000\000\000\000\001\000\001\000\000\002\002D\001\000,\000\000\000\000\001\000\001\000\000\002\002L\001\000;"

    .section .rdata,"dr",discard,W_s_two_gif_3e49737e
    .globl W_s_two_gif_3e49737e
    .p2align 3, 0x0
W_s_two_gif_3e49737e:
    # '%s\\two.gif'
    .short 37,115,92,116,119,111,46,103,105,102,0

    .section .rdata,"dr",discard,A_Saving_one_frame_cannot_flatten__b95c2ad6
    .globl A_Saving_one_frame_cannot_flatten__b95c2ad6
    .p2align 3, 0x0
A_Saving_one_frame_cannot_flatten__b95c2ad6:
    .asciz	"Saving one frame cannot flatten an animated GIF"

    .section .rdata,"dr",discard,A_8BPS_d47405c4
    .globl A_8BPS_d47405c4
    .p2align 2, 0x0
A_8BPS_d47405c4:
    .asciz	"8BPS"
    .section .rdata,"dr"
.L__const.wr_zlib_stored.hdr:           # @__const.wr_zlib_stored.hdr
    .ascii	"x\001"
    .globl _fltused

# The test executable alone supplies an in-memory clipboard. Keep the real
# Windows memory handles and format IDs, including both PNG and DIB at once.
# The app links directly to USER32 and never links this test module.
    .section .rdata,"dr"
    .p2align 3
    .globl __imp_OpenClipboard, __imp_CloseClipboard, __imp_EmptyClipboard
    .globl __imp_SetClipboardData, __imp_GetClipboardData
__imp_OpenClipboard:  .quad .LopenClipboard
__imp_CloseClipboard: .quad .LcloseClipboard
__imp_EmptyClipboard: .quad .LemptyClipboard
__imp_SetClipboardData: .quad .LsetClipboard
__imp_GetClipboardData: .quad .LgetClipboard
    .bss
    .p2align 3
.Lclipboard:
    .zero 32                        # Two (format, padding, handle) records
.Lopened:
    .zero 1
    .text
.LopenClipboard:
    .byte 0xb8,1,0,0,0
    .byte 0x86,0x05 ; .long .Lopened-.-4       # xchg al,[opened]
    .byte 0x34,0x01                            # xor al,1
    .byte 0xc3
.LcloseClipboard:
    .byte 0x31,0xc0
    .byte 0x86,0x05 ; .long .Lopened-.-4
    .byte 0xc3
.LsetClipboard:
    .byte 0x31,0xc0
    .byte 0x80,0x3d ; .long .Lopened-.-5 ; .byte 0
    .byte 0x0f,0x84 ; .long .LclipboardEnd-.-4
    .byte 0x4c,0x8d,0x05 ; .long .Lclipboard-.-4
    .byte 0x41,0x83,0x38,0                     # cmp dword ptr [r8],0
    .byte 0x0f,0x84 ; .long .LstoreFormat-.-4
    .byte 0x49,0x83,0xc0,16                    # add r8,16
    .byte 0x41,0x83,0x38,0
    .byte 0x0f,0x85 ; .long .LclipboardEnd-.-4
.LstoreFormat:
    .byte 0x41,0x89,0x08                       # mov [r8],ecx
    .byte 0x49,0x89,0x50,8                     # mov [r8+8],rdx
    .byte 0x48,0x89,0xd0                       # mov rax,rdx
    .byte 0xc3
.LgetClipboard:
    .byte 0x31,0xc0
    .byte 0x80,0x3d ; .long .Lopened-.-5 ; .byte 0
    .byte 0x0f,0x84 ; .long .LclipboardEnd-.-4
    .byte 0x48,0x8d,0x15 ; .long .Lclipboard-.-4
    .byte 0x39,0x0a                            # cmp [rdx],ecx
    .byte 0x48,0x0f,0x44,0x42,8                # cmove rax,[rdx+8]
    .byte 0x39,0x4a,16                         # cmp [rdx+16],ecx
    .byte 0x48,0x0f,0x44,0x42,24               # cmove rax,[rdx+24]
.LclipboardEnd:
    .byte 0xc3
.LemptyClipboard:
    .byte 0x31,0xc0
    .byte 0x80,0x3d ; .long .Lopened-.-5 ; .byte 0
    .byte 0x0f,0x84 ; .long .LclipboardEnd-.-4
.LreleaseClipboard:
    .seh_proc .LreleaseClipboard
    .byte 0x48,0x83,0xec,40                    # sub rsp,40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long .Lclipboard+8-.-4
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4
    .byte 0x48,0x8b,0x0d ; .long .Lclipboard+24-.-4
    .byte 0xff,0x15 ; .long __imp_GlobalFree-.-4
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0,xmm0
    .byte 0xf3,0x0f,0x7f,0x05 ; .long .Lclipboard-.-4
    .byte 0xf3,0x0f,0x7f,0x05 ; .long .Lclipboard+16-.-4
    .byte 0xb8,1,0,0,0
    .byte 0x48,0x83,0xc4,40
    .byte 0xc3
    .seh_endproc

# Machine-specific tests

    .text
    # Compare each resulting BGRA byte against independently computed vectors.

# machine_regression
    .def machine_regression; .scl 2; .type 32; .endef
    .globl machine_regression
    .p2align 4
machine_regression:
    .seh_proc machine_regression
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x48,0x8d,0x35 ; .long .Lcases-.-4   # lea rsi,[rip+.Lcases]
.Lcase:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip+g_tests_run]
    .byte 0x48,0x8d,0x0d ; .long .LtestImage-.-4 # lea rcx,[rip+.LtestImage]
    .byte 0x8b,0x56,0x08                       # mov edx,[rsi+8]
    .byte 0x44,0x8b,0x46,0x0c                  # mov r8d,[rsi+12]
    .byte 0x44,0x8b,0x4e,0x10                  # mov r9d,[rsi+16]
    .byte 0x8b,0x46,0x14                       # mov eax,[rsi+20]
    .byte 0x89,0x44,0x24,0x20                  # mov [rsp+32],eax
    .byte 0xff,0x16                            # call qword ptr [rsi]
    .byte 0x48,0x89,0xc3                       # mov rbx,rax
    .byte 0x48,0x85,0xc0                       # test rax,rax
    .byte 0x0f,0x84 ; .long .Lbad-.-4           # jz .Lbad
    .byte 0x48,0x8b,0x7e,0x18                  # mov rdi,[rsi+24]
    .byte 0x48,0x39,0x38                       # cmp [rax],rdi
    .byte 0x0f,0x85 ; .long .Lbad-.-4           # jne .Lbad
    .byte 0x48,0x8b,0x48,0x10                  # mov rcx,[rax+16]
    .byte 0x48,0x8b,0x56,0x20                  # mov rdx,[rsi+32]
    .byte 0x44,0x8b,0x46,0x18                  # mov r8d,[rsi+24]
    .byte 0x41,0xc1,0xe0,0x02                  # shl r8d,2
    .byte 0x44,0x39,0x40,0x08                  # cmp [rax+8],r8d
    .byte 0x0f,0x85 ; .long .Lbad-.-4           # jne .Lbad
    .byte 0x44,0x0f,0xaf,0x46,0x1c             # imul r8d,[rsi+28]
    .byte 0xe8 ; .long memcmp-.-4              # call memcmp
    .byte 0x85,0xc0                            # test eax,eax
    .byte 0x0f,0x84 ; .long .Lgood-.-4          # jz .Lgood
.Lbad:
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip+g_tests_failed]
    .byte 0x48,0x8d,0x0d ; .long .LwrongPixels-.-4 # lea rcx,[rip+.LwrongPixels]
    .byte 0x48,0x8b,0x56,0x28                  # mov rdx,[rsi+40]
    .byte 0xe8 ; .long printf-.-4              # call printf
.Lgood:
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x83,0xc6,0x30                  # add rsi,48
    .byte 0x48,0x83,0x3e,0x00                  # cmp qword ptr [rsi],0
    .byte 0x0f,0x85 ; .long .Lcase-.-4          # jne .Lcase
    # Test both endpoints of the 24-bit bitset. Alpha does not affect RGB.
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip+g_tests_run]
    .byte 0x48,0x8d,0x35 ; .long .LtestHistogram-.-4 # lea rsi,[rip+.LtestHistogram]
    .byte 0x48,0x8d,0x0d ; .long .LbwImage-.-4 # lea rcx,[rip+.LbwImage]
    .byte 0x48,0x89,0xf2                       # mov rdx,rsi
    .byte 0xe8 ; .long xedit_compute_histogram-.-4 # call xedit_compute_histogram
    .byte 0x83,0xbe,0x04,0x10,0x00,0x00,0x02   # cmp dword ptr [rsi+4100],2
    .byte 0x0f,0x85 ; .long .LbadHist-.-4       # jne .LbadHist
    .byte 0x83,0xbe,0x00,0x10,0x00,0x00,0x03   # cmp dword ptr [rsi+4096],3
    .byte 0x0f,0x85 ; .long .LbadHist-.-4       # jne .LbadHist
    .byte 0x48,0x83,0xbe,0x08,0x10,0x00,0x00,0x05 # cmp qword ptr [rsi+4104],5
    .byte 0x0f,0x85 ; .long .LbadHist-.-4       # jne .LbadHist
    .byte 0x83,0xbe,0x00,0x0c,0x00,0x00,0x03   # cmp dword ptr [rsi+3072],3
    .byte 0x0f,0x85 ; .long .LbadHist-.-4       # jne .LbadHist
    .byte 0x83,0xbe,0xfc,0x0f,0x00,0x00,0x02   # cmp dword ptr [rsi+4092],2
    .byte 0x0f,0x85 ; .long .LbadHist-.-4       # jne .LbadHist
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0x00,0x80,0x59,0x40 # mov rax,0x4059800000000000
    .byte 0x48,0x39,0x86,0x10,0x10,0x00,0x00   # cmp [rsi+4112],rax
    .byte 0x0f,0x84 ; .long .Lhistory-.-4       # je .Lhistory
.LbadHist:
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip+g_tests_failed]
    .byte 0x48,0x8d,0x0d ; .long .LwrongHistogram-.-4 # lea rcx,[rip+.LwrongHistogram]
    .byte 0xe8 ; .long printf-.-4              # call printf
    # Push beyond the 30-entry limit. The original saved revision must
    # become unreachable, even if every remaining edit is undone.
.Lhistory:
    .byte 0xff,0x05 ; .long g_tests_run-.-4    # inc dword ptr [rip+g_tests_run]
    .byte 0x48,0x8d,0x1d ; .long .LtestSession-.-4 # lea rbx,[rip+.LtestSession]
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0x48,0x8d,0x15 ; .long .LtestImage-.-4 # lea rdx,[rip+.LtestImage]
    .byte 0x45,0x31,0xc0                       # xor r8d,r8d
    .byte 0xe8 ; .long xsession_init-.-4       # call xsession_init
    .byte 0xbf,0x25,0x00,0x00,0x00             # mov edi,37
.Lcommit:
    .byte 0x48,0x8d,0x0d ; .long .LtestImage-.-4 # lea rcx,[rip+.LtestImage]
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    .byte 0x48,0x85,0xc0                       # test rax,rax
    .byte 0x0f,0x84 ; .long .LbadHistory-.-4    # jz .LbadHistory
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0x48,0x89,0xc2                       # mov rdx,rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
    .byte 0xff,0xcf                            # dec edi
    .byte 0x0f,0x85 ; .long .Lcommit-.-4        # jnz .Lcommit
    .byte 0x83,0xbb,0xf8,0x00,0x00,0x00,0x1e   # cmp dword ptr [rbx+248],30
    .byte 0x0f,0x85 ; .long .LbadHistory-.-4    # jne .LbadHistory
    .byte 0x83,0xbb,0x00,0x04,0x00,0x00,0xff   # cmp dword ptr [rbx+1024],-1
    .byte 0x0f,0x85 ; .long .LbadHistory-.-4    # jne .LbadHistory
    .byte 0xbf,0x1e,0x00,0x00,0x00             # mov edi,30
.Lundo:
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x84,0xc0                            # test al,al
    .byte 0x0f,0x84 ; .long .LbadHistory-.-4    # jz .LbadHistory
    .byte 0xff,0xcf                            # dec edi
    .byte 0x0f,0x85 ; .long .Lundo-.-4          # jnz .Lundo
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x84,0xc0                            # test al,al
    .byte 0x0f,0x85 ; .long .LbadHistory-.-4    # jnz .LbadHistory
    .byte 0x83,0xbb,0xf0,0x01,0x00,0x00,0x1e   # cmp dword ptr [rbx+496],30
    .byte 0x0f,0x85 ; .long .LbadHistory-.-4    # jne .LbadHistory
    .byte 0x80,0xbb,0xfc,0x03,0x00,0x00,0x01   # cmp byte ptr [rbx+1020],1
    .byte 0x0f,0x84 ; .long .Ldone-.-4          # je .Ldone
.LbadHistory:
    .byte 0xff,0x05 ; .long g_tests_failed-.-4 # inc dword ptr [rip+g_tests_failed]
    .byte 0x48,0x8d,0x0d ; .long .LwrongHistory-.-4 # lea rcx,[rip+.LwrongHistory]
    .byte 0xe8 ; .long printf-.-4              # call printf
.Ldone:
    .byte 0x48,0x89,0xd9                       # mov rcx,rbx
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x5b                                 # pop rbx
    .byte 0xc3                                 # ret
    .seh_endproc
    # The little-endian words contain AARRGGBB. The input has an odd width and
    # height to cover the SIMD path and both tails, with mixed alpha and colors.
    .section .rdata,"dr"
    .p2align 3
.LtestImage:
    .long 5,7,20,0
    .quad .Linput
.Linput:
    .long 0x00001e00,0xfe40301c,0x0d55322f,0xff6a3543,0xc07f3700
    .long 0xfe3c3f0f,0x0d514122,0xff664436,0x16ff9d7f,0x00904906
    .long 0x0d4d5015,0xff625329,0xc077553c,0x008c5850,0xfea15a0d
    .long 0xff5e621c,0xc073642f,0x00886743,0xfe9d6900,0x0db26c13
    .long 0xc06f7322,0x00847636,0xfe997849,0x0dae7b06,0xffc37d1a
    .long 0x00808529,0xfe95873c,0x28fe330b,0xffbf8c0d,0xc0d48f20
    .long 0xfe911e2f,0x0da62043,0xffbb2300,0xc0d02513,0xff001e00
    # Function address, four arguments, size, expected pixels and case name.
    .p2align 3
.Lcases:
    .quad ximg_clone
    .long 0,0,0,0,5,7
    .quad .Linput,.Lname_copy
    .quad xedit_flip_h
    .long 0,0,0,0,5,7
    .quad .Lexpected_horizontal,.Lname_horizontal
    .quad xedit_flip_v
    .long 0,0,0,0,5,7
    .quad .Lexpected_vertical,.Lname_vertical
    .quad xedit_rotate90
    .long 1,0,0,0,7,5
    .quad .Lexpected_clockwise,.Lname_clockwise
    .quad xedit_rotate90
    .long 2,0,0,0,5,7
    .quad .Lexpected_half,.Lname_half
    .quad xedit_rotate90
    .long -1,0,0,0,7,5
    .quad .Lexpected_counterclockwise,.Lname_counterclockwise
    .quad xedit_rotate90
    .long 4,0,0,0,5,7
    .quad .Linput,.Lname_whole
    .quad xedit_crop
    .long 1,2,3,4,3,4
    .quad .Lexpected_crop,.Lname_crop
    .quad xedit_crop
    .long 50,-2,40,80,1,7
    .quad .Lexpected_edges,.Lname_edges
    .quad xedit_crop
    .long -1,60,0,-1,1,1
    .quad .Lexpected_single,.Lname_single
    .quad xedit_color_effect
    .long 0,0,0,0,5,7
    .quad .Lexpected_gray,.Lname_gray
    .quad xedit_color_effect
    .long 1,0,0,0,5,7
    .quad .Lexpected_sepia,.Lname_sepia
    .quad xedit_color_effect
    .long 2,0,0,0,5,7
    .quad .Lexpected_negative,.Lname_negative
    .quad xedit_color_effect
    .long 3,0,0,0,5,7
    .quad .Lexpected_color,.Lname_color
    .quad xedit_color_effect
    .long 4,0,0,0,5,7
    .quad .Linput,.Lname_contrast
    .quad xedit_resize
    .long 1,1,10,0,1,1
    .quad .Lexpected_nearest1x1,.Lname_nearest1x1
    .quad xedit_resize
    .long 2,3,10,0,2,3
    .quad .Lexpected_nearest2x3,.Lname_nearest2x3
    .quad xedit_resize
    .long 9,5,10,0,9,5
    .quad .Lexpected_nearest9x5,.Lname_nearest9x5
    .quad xedit_resize
    .long 3,9,10,0,3,9
    .quad .Lexpected_nearest3x9,.Lname_nearest3x9
    .quad 0
.Lexpected_horizontal:
    .long 0xc07f3700,0xff6a3543,0x0d55322f,0xfe40301c,0x00001e00
    .long 0x00904906,0x16ff9d7f,0xff664436,0x0d514122,0xfe3c3f0f
    .long 0xfea15a0d,0x008c5850,0xc077553c,0xff625329,0x0d4d5015
    .long 0x0db26c13,0xfe9d6900,0x00886743,0xc073642f,0xff5e621c
    .long 0xffc37d1a,0x0dae7b06,0xfe997849,0x00847636,0xc06f7322
    .long 0xc0d48f20,0xffbf8c0d,0x28fe330b,0xfe95873c,0x00808529
    .long 0xff001e00,0xc0d02513,0xffbb2300,0x0da62043,0xfe911e2f
.Lexpected_vertical:
    .long 0xfe911e2f,0x0da62043,0xffbb2300,0xc0d02513,0xff001e00
    .long 0x00808529,0xfe95873c,0x28fe330b,0xffbf8c0d,0xc0d48f20
    .long 0xc06f7322,0x00847636,0xfe997849,0x0dae7b06,0xffc37d1a
    .long 0xff5e621c,0xc073642f,0x00886743,0xfe9d6900,0x0db26c13
    .long 0x0d4d5015,0xff625329,0xc077553c,0x008c5850,0xfea15a0d
    .long 0xfe3c3f0f,0x0d514122,0xff664436,0x16ff9d7f,0x00904906
    .long 0x00001e00,0xfe40301c,0x0d55322f,0xff6a3543,0xc07f3700
.Lexpected_clockwise:
    .long 0xfe911e2f,0x00808529,0xc06f7322,0xff5e621c,0x0d4d5015,0xfe3c3f0f,0x00001e00
    .long 0x0da62043,0xfe95873c,0x00847636,0xc073642f,0xff625329,0x0d514122,0xfe40301c
    .long 0xffbb2300,0x28fe330b,0xfe997849,0x00886743,0xc077553c,0xff664436,0x0d55322f
    .long 0xc0d02513,0xffbf8c0d,0x0dae7b06,0xfe9d6900,0x008c5850,0x16ff9d7f,0xff6a3543
    .long 0xff001e00,0xc0d48f20,0xffc37d1a,0x0db26c13,0xfea15a0d,0x00904906,0xc07f3700
.Lexpected_half:
    .long 0xff001e00,0xc0d02513,0xffbb2300,0x0da62043,0xfe911e2f
    .long 0xc0d48f20,0xffbf8c0d,0x28fe330b,0xfe95873c,0x00808529
    .long 0xffc37d1a,0x0dae7b06,0xfe997849,0x00847636,0xc06f7322
    .long 0x0db26c13,0xfe9d6900,0x00886743,0xc073642f,0xff5e621c
    .long 0xfea15a0d,0x008c5850,0xc077553c,0xff625329,0x0d4d5015
    .long 0x00904906,0x16ff9d7f,0xff664436,0x0d514122,0xfe3c3f0f
    .long 0xc07f3700,0xff6a3543,0x0d55322f,0xfe40301c,0x00001e00
.Lexpected_counterclockwise:
    .long 0xc07f3700,0x00904906,0xfea15a0d,0x0db26c13,0xffc37d1a,0xc0d48f20,0xff001e00
    .long 0xff6a3543,0x16ff9d7f,0x008c5850,0xfe9d6900,0x0dae7b06,0xffbf8c0d,0xc0d02513
    .long 0x0d55322f,0xff664436,0xc077553c,0x00886743,0xfe997849,0x28fe330b,0xffbb2300
    .long 0xfe40301c,0x0d514122,0xff625329,0xc073642f,0x00847636,0xfe95873c,0x0da62043
    .long 0x00001e00,0xfe3c3f0f,0x0d4d5015,0xff5e621c,0xc06f7322,0x00808529,0xfe911e2f
.Lexpected_crop:
    .long 0xff625329,0xc077553c,0x008c5850
    .long 0xc073642f,0x00886743,0xfe9d6900
    .long 0x00847636,0xfe997849,0x0dae7b06
    .long 0xfe95873c,0x28fe330b,0xffbf8c0d
.Lexpected_edges:
    .long 0xc07f3700
    .long 0x00904906
    .long 0xfea15a0d
    .long 0x0db26c13
    .long 0xffc37d1a
    .long 0xc0d48f20
    .long 0xff001e00
.Lexpected_single:
    .long 0xfe911e2f
.Lexpected_gray:
    .long 0x00121212,0xfe333333,0x0d3c3c3c,0xff464646,0xc0464646
    .long 0xfe393939,0x0d424242,0xff4d4d4d,0x16b7b7b7,0x00575757
    .long 0x0d484848,0xff535353,0xc05c5c5c,0x00676767,0xfe666666
    .long 0xff595959,0xc0626262,0x006d6d6d,0xfe6d6d6d,0x0d777777
    .long 0xc0696969,0x00737373,0xfe7d7d7d,0x0d7d7d7d,0xff878787
    .long 0x00797979,0xfe838383,0x286b6b6b,0xff8d8d8d,0xc0979797
    .long 0xfe424242,0x0d4c4c4c,0xff4c4c4c,0xc0565656,0xff121212
.Lexpected_sepia:
    .long 0x00171510,0xfe433c2f,0x0d514838,0xff5f5542,0xc05c5240
    .long 0xfe4b4334,0x0d584f3d,0xff675b47,0x16f5daaa,0x0072654f
    .long 0x0d605542,0xff6e624c,0xc07b6e56,0x008a7b60,0xfe87785e
    .long 0xff766952,0xc083755b,0x00918165,0xfe8e7f63,0x0d9d8b6d
    .long 0xc08a7b60,0x0099886a,0xfea69473,0x0da49272,0xffb29e7b
    .long 0x00a08f6f,0xfeae9b78,0x288d7d62,0xffb9a580,0xc0c7b18a
    .long 0xfe594f3e,0x0d675b47,0xff645946,0xc072654f,0xff171510
.Lexpected_negative:
    .long 0x00ffe1ff,0xfebfcfe3,0x0daacdd0,0xff95cabc,0xc080c8ff
    .long 0xfec3c0f0,0x0daebedd,0xff99bbc9,0x16006280,0x006fb6f9
    .long 0x0db2afea,0xff9dacd6,0xc088aac3,0x0073a7af,0xfe5ea5f2
    .long 0xffa19de3,0xc08c9bd0,0x007798bc,0xfe6296ff,0x0d4d93ec
    .long 0xc0908cdd,0x007b89c9,0xfe6687b6,0x0d5184f9,0xff3c82e5
    .long 0x007f7ad6,0xfe6a78c3,0x2801ccf4,0xff4073f2,0xc02b70df
    .long 0xfe6ee1d0,0x0d59dfbc,0xff44dcff,0xc02fdaec,0xffffe1ff
.Lexpected_color:
    .long 0x00000000,0xfe402438,0x0d55285e,0xff6a2e87,0xc07f3200
    .long 0xfe3c421e,0x0d514644,0xff664c6c,0x16ffffff,0x0090560c
    .long 0x0d4d642a,0xff626a52,0xc0776e78,0x008c74a1,0xfea1781a
    .long 0xff5e8938,0xc0738d5e,0x00889387,0xfe9d9700,0x0db29d26
    .long 0xc06fab44,0x0084b16c,0xfe99b593,0x0daebb0c,0xffc3bf34
    .long 0x0080cf52,0xfe95d378,0x28fe2a16,0xffbfdd1a,0xc0d4e340
    .long 0xfe91005e,0x0da60487,0xffbb0a00,0xc0d00e26,0xff000000
.Lexpected_nearest1x1:
    .long 0x00886743
.Lexpected_nearest2x3:
    .long 0x0d514122,0x16ff9d7f
    .long 0xc073642f,0xfe9d6900
    .long 0xfe95873c,0xffbf8c0d
.Lexpected_nearest9x5:
    .long 0x00001e00,0x00001e00,0xfe40301c,0xfe40301c,0x0d55322f,0xff6a3543,0xff6a3543,0xc07f3700,0xc07f3700
    .long 0x0d4d5015,0x0d4d5015,0xff625329,0xff625329,0xc077553c,0x008c5850,0x008c5850,0xfea15a0d,0xfea15a0d
    .long 0xff5e621c,0xff5e621c,0xc073642f,0xc073642f,0x00886743,0xfe9d6900,0xfe9d6900,0x0db26c13,0x0db26c13
    .long 0xc06f7322,0xc06f7322,0x00847636,0x00847636,0xfe997849,0x0dae7b06,0x0dae7b06,0xffc37d1a,0xffc37d1a
    .long 0xfe911e2f,0xfe911e2f,0x0da62043,0x0da62043,0xffbb2300,0xc0d02513,0xc0d02513,0xff001e00,0xff001e00
.Lexpected_nearest3x9:
    .long 0x00001e00,0x0d55322f,0xc07f3700
    .long 0xfe3c3f0f,0xff664436,0x00904906
    .long 0xfe3c3f0f,0xff664436,0x00904906
    .long 0x0d4d5015,0xc077553c,0xfea15a0d
    .long 0xff5e621c,0x00886743,0x0db26c13
    .long 0xc06f7322,0xfe997849,0xffc37d1a
    .long 0x00808529,0x28fe330b,0xc0d48f20
    .long 0x00808529,0x28fe330b,0xc0d48f20
    .long 0xfe911e2f,0xffbb2300,0xff001e00
.Lname_copy:
    .asciz "copy"
.Lname_horizontal:
    .asciz "horizontal"
.Lname_vertical:
    .asciz "vertical"
.Lname_clockwise:
    .asciz "clockwise"
.Lname_half:
    .asciz "half"
.Lname_counterclockwise:
    .asciz "counterclockwise"
.Lname_whole:
    .asciz "whole"
.Lname_crop:
    .asciz "crop"
.Lname_edges:
    .asciz "edges"
.Lname_single:
    .asciz "single"
.Lname_gray:
    .asciz "gray"
.Lname_sepia:
    .asciz "sepia"
.Lname_negative:
    .asciz "negative"
.Lname_color:
    .asciz "color"
.Lname_contrast:
    .asciz "contrast"
.Lname_nearest1x1:
    .asciz "nearest1x1"
.Lname_nearest2x3:
    .asciz "nearest2x3"
.Lname_nearest9x5:
    .asciz "nearest9x5"
.Lname_nearest3x9:
    .asciz "nearest3x9"
.LwrongPixels:
    .asciz "FAIL: pixel comparison for %s\n"
.LwrongHistory:
    .asciz "FAIL: undo history eviction\n"
.LwrongHistogram:
    .asciz "FAIL: black and white histogram with repeated colors and mixed alpha\n"
    .p2align 3
.LbwImage:
    .long 5,1,20,0
    .quad .LbwPixels
.LbwPixels:
    .long 0,0xff000000,0xffffffff,0x00ffffff,0x7f000000
    .bss
    .p2align 3
.LtestSession:
    .zero 1032
.LtestHistogram:
    .zero 4120
