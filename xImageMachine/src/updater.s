# xImageMachine | Windows x64
# Release lookup, package selection, digest checks and update handoff.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "updater.s"

# Compare the three signed components in order. The last two arguments
# follow the caller's four home slots on the Windows x64 stack.
    .text
# xupdate_is_newer(maj, min, pat, cur_maj, cur_min, cur_pat)
    .def xupdate_is_newer; .scl 2; .type 32; .endef
    .globl xupdate_is_newer
    .p2align 2
xupdate_is_newer:
    .byte 0x31,0xc0                            # xor eax,eax
    .byte 0x44,0x39,0xc9                       # cmp ecx,r9d
    jne .LversionResult
    .byte 0x3b,0x54,0x24,0x28                  # cmp edx,[rsp+40]
    jne .LversionResult
    .byte 0x44,0x3b,0x44,0x24,0x30             # cmp r8d,[rsp+48]
.LversionResult:
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0xc3                                 # ret

# A zero interval means once at startup. If the clock moved back, allow
# another check instead of waiting for the old timestamp to pass.
# xupdate_should_check(enabled, interval_hours, last_check_unix, now_unix, is_startup)
    .def xupdate_should_check; .scl 2; .type 32; .endef
    .globl xupdate_should_check
    .p2align 2
xupdate_should_check:
    .byte 0x31,0xc0                            # xor eax,eax
    .byte 0x84,0xc9                            # test cl,cl
    je .LcheckDone
    .byte 0x85,0xd2                            # test edx,edx
    jg .Linterval
    .byte 0x8a,0x44,0x24,0x28                  # mov al,[rsp+40]
    .byte 0xc3
.Linterval:
    .byte 0xb0,0x01                            # mov al,1
    .byte 0x4d,0x85,0xc0                       # test r8,r8
    jle .LcheckDone
    .byte 0x4d,0x39,0xc1                       # cmp r9,r8
    jl .LcheckDone
    .byte 0x48,0x63,0xd2                       # movsxd rdx,edx
    .byte 0x48,0x69,0xd2,0x10,0x0e,0x00,0x00   # imul rdx,rdx,3600
    .byte 0x4d,0x29,0xc1                       # sub r9,r8
    .byte 0x49,0x39,0xd1                       # cmp r9,rdx
    .byte 0x0f,0x9d,0xc0                       # setge al
.LcheckDone:
    .byte 0xc3

# xupdate_parse_semver(tag, maj, min, pat)
    .def xupdate_parse_semver; .scl 2; .type 32; .endef
    .section .text,"xr",one_only,xupdate_parse_semver
    .globl xupdate_parse_semver
    .p2align 2
xupdate_parse_semver:
    .seh_proc xupdate_parse_semver
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x4c,0x89,0xc0                       # mov rax, r8
    .byte 0x41,0xc7,0x01,0x00,0x00,0x00,0x00   # mov dword ptr [r9], 0
    .byte 0x41,0xc7,0x00,0x00,0x00,0x00,0x00   # mov dword ptr [r8], 0
    .byte 0xc7,0x02,0x00,0x00,0x00,0x00        # mov dword ptr [rdx], 0
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB0_7
    .byte 0x49,0x89,0xd0                       # mov r8, rdx
    jmp .LBB0_2
.LBB0_5:
    .byte 0x48,0xff,0xc1                       # inc rcx
.LBB0_2:  # inner loop
    .byte 0x0f,0xb6,0x11                       # movzx edx, byte ptr [rcx]
    .byte 0x83,0xfa,0x20                       # cmp edx, 32
    je .LBB0_5
    .byte 0x83,0xfa,0x76                       # cmp edx, 118
    je .LBB0_5
    .byte 0x83,0xfa,0x56                       # cmp edx, 86
    je .LBB0_5
    .byte 0x4c,0x89,0x4c,0x24,0x20             # mov qword ptr [rsp + 32], r9
    .byte 0x48,0x8d,0x15 ; .long A_d_d_d_7122f8da-.-4 # lea rdx, [rip + A_d_d_d_7122f8da]
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long sscanf-.-4              # call sscanf
    .byte 0x90                                 # nop
.LBB0_7:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc
    .text

# sscanf
    .def sscanf; .scl 2; .type 32; .endef

    .section .text,"xr",discard,sscanf
    .globl sscanf
    .p2align 2
sscanf:
    .seh_proc sscanf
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
    .byte 0xe8 ; .long __local_stdio_scanf_options-.-4 # call __local_stdio_scanf_options
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long __stdio_common_vsscanf-.-4 # call __stdio_common_vsscanf
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB1_2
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

# xupdate_parse_release_json(json, cur_maj, cur_min, cur_pat, out_rel, installed)
    .def xupdate_parse_release_json; .scl 2; .type 32; .endef
    .text
    .globl xupdate_parse_release_json
    .p2align 2
xupdate_parse_release_json:
    .seh_proc xupdate_parse_release_json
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
    .byte 0x48,0x81,0xec,0x18,0x03,0x00,0x00   # sub rsp, 792
    .seh_stackalloc 792
    .seh_endprologue
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0xb4,0x24,0x80,0x03,0x00,0x00 # mov rsi, qword ptr [rsp + 896]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x10,0x03,0x00,0x00 # mov qword ptr [rsp + 784], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB2_25
    .byte 0x44,0x89,0xcf                       # mov edi, r9d
    .byte 0x44,0x89,0x44,0x24,0x38             # mov dword ptr [rsp + 56], r8d
    .byte 0x89,0x54,0x24,0x3c                  # mov dword ptr [rsp + 60], edx
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x41,0xb8,0xa0,0x14,0x00,0x00        # mov r8d, 5280
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x15 ; .long A_tag_name_4b247e11-.-4 # lea rdx, [rip + A_tag_name_4b247e11]
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x84,0xc0                            # test al, al
    je .LBB2_26
    .byte 0x4c,0x8d,0x46,0x4c                  # lea r8, [rsi + 76]
    .byte 0x48,0x8d,0x15 ; .long A_name_3fd8fe23-.-4 # lea rdx, [rip + A_name_3fd8fe23]
    .byte 0x41,0xb9,0x80,0x00,0x00,0x00        # mov r9d, 128
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x4c,0x8d,0x86,0xcc,0x00,0x00,0x00   # lea r8, [rsi + 204]
    .byte 0x48,0x8d,0x15 ; .long A_body_b2f141ec-.-4 # lea rdx, [rip + A_body_b2f141ec]
    .byte 0x41,0xb9,0x00,0x10,0x00,0x00        # mov r9d, 4096
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x4c,0x8d,0x86,0xcc,0x10,0x00,0x00   # lea r8, [rsi + 4300]
    .byte 0x48,0x8d,0x15 ; .long A_html_url_75b17ede-.-4 # lea rdx, [rip + A_html_url_75b17ede]
    .byte 0x41,0xb9,0x00,0x01,0x00,0x00        # mov r9d, 256
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x0f,0xb6,0x06                       # movzx eax, byte ptr [rsi]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x83,0xc9,0x20                       # or ecx, 32
    .byte 0x83,0xf9,0x76                       # cmp ecx, 118
    jne .LBB2_28
    .byte 0x4c,0x8d,0x76,0x01                  # lea r14, [rsi + 1]
    .byte 0x0f,0xb6,0x46,0x01                  # movzx eax, byte ptr [rsi + 1]
    .byte 0x84,0xc0                            # test al, al
    jne .LBB2_4
    jmp .LBB2_25
.LBB2_28:
    .byte 0x49,0x89,0xf6                       # mov r14, rsi
    .byte 0x84,0xc0                            # test al, al
    je .LBB2_25
.LBB2_4:
    .byte 0x48,0x8d,0x15 ; .long A_0123456789_fedf5e57-.-4 # lea rdx, [rip + A_0123456789_fedf5e57]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long strspn-.-4              # call strspn
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jne .LBB2_25
    .byte 0x48,0x8d,0x05 ; .long A_xImageMachine_Setup_s_exe_05df9dc5-.-4 # lea rax, [rip + A_xImageMachine_Setup_s_exe_05df9dc5]
    .byte 0x4c,0x8d,0x05 ; .long A_xImageMachine_s_win_x64_zip_2f8c6abb-.-4 # lea r8, [rip + A_xImageMachine_s_win_x64_zip_2f8c6abb]
    .byte 0x80,0xbc,0x24,0x88,0x03,0x00,0x00,0x00 # cmp byte ptr [rsp + 904], 0
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x48,0x8d,0x8c,0x24,0x90,0x02,0x00,0x00 # lea rcx, [rsp + 656]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long snprintf-.-4            # call snprintf
    .byte 0x48,0x8d,0x15 ; .long A_assets_56b975ae-.-4 # lea rdx, [rip + A_assets_56b975ae]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long strstr-.-4              # call strstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_33
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x5b,0x00,0x00,0x00             # mov edx, 91
    .byte 0xe8 ; .long strchr-.-4              # call strchr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_33
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x8d,0x15 ; .long A_t_r_n_00bc9345-.-4 # lea rdx, [rip + A_t_r_n_00bc9345]
    .byte 0x4c,0x8d,0xbc,0x24,0x90,0x00,0x00,0x00 # lea r15, [rsp + 144]
    .byte 0x4c,0x8d,0x25 ; .long A_browser_download_url_5892bbcb-.-4 # lea r12, [rip + A_browser_download_url_5892bbcb]
.LBB2_8:  # loop
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long strspn-.-4              # call strspn
    .byte 0x0f,0xb6,0x0c,0x03                  # movzx ecx, byte ptr [rbx + rax]
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x83,0xf9,0x7b                       # cmp ecx, 123
    jne .LBB2_32
    .byte 0x48,0x89,0xdd                       # mov rbp, rbx
    .byte 0x48,0x01,0xc5                       # add rbp, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x89,0xeb                       # mov rbx, rbp
    jmp .LBB2_13
.LBB2_10:
    .byte 0x80,0x7b,0x01,0x00                  # cmp byte ptr [rbx + 1], 0
    je .LBB2_14
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0xb0,0x01                            # mov al, 1
.LBB2_12:
    .byte 0x0f,0xb6,0x4b,0x01                  # movzx ecx, byte ptr [rbx + 1]
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB2_25
.LBB2_13:                               .byte 0x89,0xd0                            # mov eax, edx
    .byte 0xf6,0xd0                            # not al
    .byte 0x80,0xf9,0x5c                       # cmp cl, 92
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x08,0xc0                       # or r8b, al
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB2_10
.LBB2_14:
    .byte 0x80,0xf9,0x22                       # cmp cl, 34
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x44,0x38,0xc2                       # cmp dl, r8b
    jne .LBB2_12
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x80,0xf9,0x7b                       # cmp cl, 123
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x80,0xf9,0x7d                       # cmp cl, 125
    jne .LBB2_17
    .byte 0x41,0xff,0xcd                       # dec r13d
    jne .LBB2_18
    jmp .LBB2_19
.LBB2_17:
    .byte 0x88,0xd0                            # mov al, dl
    .byte 0x41,0x01,0xc5                       # add r13d, eax
.LBB2_18:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB2_12
.LBB2_19:
    .byte 0x4d,0x89,0xe6                       # mov r14, r12
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x49,0x89,0xdc                       # mov r12, rbx
    .byte 0x49,0x29,0xec                       # sub r12, rbp
    .byte 0x49,0x8d,0x4c,0x24,0x01             # lea rcx, [r12 + 1]
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_25
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0x43,0xc6,0x44,0x25,0x00,0x00        # mov byte ptr [r13 + r12], 0
    .byte 0x41,0xb8,0x00,0x02,0x00,0x00        # mov r8d, 512
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb9,0x00,0x02,0x00,0x00        # mov r9d, 512
    .byte 0x4c,0x89,0x6c,0x24,0x30             # mov qword ptr [rsp + 48], r13
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4d,0x89,0xf4                       # mov r12, r14
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x84,0xc0                            # test al, al
    .byte 0x4c,0x8d,0xb4,0x24,0x90,0x02,0x00,0x00 # lea r14, [rsp + 656]
    je .LBB2_24
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x2f,0x00,0x00,0x00             # mov edx, 47
    .byte 0xe8 ; .long strrchr-.-4             # call strrchr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_24
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long _stricmp-.-4            # call _stricmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB2_24
    .byte 0x41,0xb8,0x13,0x00,0x00,0x00        # mov r8d, 19
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8d,0x15 ; .long A_https_github_com_4580a4df-.-4 # lea rdx, [rip + A_https_github_com_4580a4df]
    .byte 0xe8 ; .long _strnicmp-.-4           # call _strnicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_43
.LBB2_24:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x15 ; .long A_t_r_n_00bc9345-.-4 # lea rdx, [rip + A_t_r_n_00bc9345]
    jmp .LBB2_8
.LBB2_25:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB2_26:
    .byte 0x48,0x8b,0x84,0x24,0x10,0x03,0x00,0x00 # mov rax, qword ptr [rsp + 784]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB2_52
    .byte 0x44,0x89,0xe8                       # mov eax, r13d
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x18,0x03,0x00,0x00   # add rsp, 792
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
.LBB2_32:
    .byte 0x83,0xf9,0x5d                       # cmp ecx, 93
    jne .LBB2_26
.LBB2_33:
    .byte 0x4c,0x8d,0x7e,0x48                  # lea r15, [rsi + 72]
    .byte 0x48,0x8d,0x5e,0x44                  # lea rbx, [rsi + 68]
    .byte 0x4c,0x8d,0x76,0x40                  # lea r14, [rsi + 64]
    .byte 0xc7,0x46,0x48,0x00,0x00,0x00,0x00   # mov dword ptr [rsi + 72], 0
    .byte 0x48,0xc7,0x46,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 64], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    jmp .LBB2_35
.LBB2_34:
    .byte 0x48,0xff,0xc1                       # inc rcx
.LBB2_35:  # inner loop
    .byte 0x0f,0xb6,0x01                       # movzx eax, byte ptr [rcx]
    .byte 0x83,0xf8,0x20                       # cmp eax, 32
    je .LBB2_34
    .byte 0x83,0xf8,0x76                       # cmp eax, 118
    je .LBB2_34
    .byte 0x83,0xf8,0x56                       # cmp eax, 86
    je .LBB2_34
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x48,0x8d,0x15 ; .long A_d_d_d_7122f8da-.-4 # lea rdx, [rip + A_d_d_d_7122f8da]
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xe8 ; .long sscanf-.-4              # call sscanf
    .byte 0x80,0xbe,0xcc,0x11,0x00,0x00,0x00   # cmp byte ptr [rsi + 4556], 0
    je .LBB2_40
    .byte 0x45,0x8b,0x07                       # mov r8d, dword ptr [r15]
    .byte 0x8b,0x13                            # mov edx, dword ptr [rbx]
    .byte 0x41,0x8b,0x0e                       # mov ecx, dword ptr [r14]
    .byte 0x89,0x7c,0x24,0x28                  # mov dword ptr [rsp + 40], edi
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x44,0x8b,0x4c,0x24,0x3c             # mov r9d, dword ptr [rsp + 60]
    .byte 0xe8 ; .long xupdate_is_newer-.-4    # call xupdate_is_newer
    # kill: def $al killed $al def $eax
    jmp .LBB2_41
.LBB2_40:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB2_41:
    .byte 0x88,0x86,0x99,0x14,0x00,0x00        # mov byte ptr [rsi + 5273], al
    .byte 0x41,0xb5,0x01                       # mov r13b, 1
    jmp .LBB2_26
.LBB2_43:
    .byte 0x48,0x8d,0x8e,0xcc,0x11,0x00,0x00   # lea rcx, [rsi + 4556]
    .byte 0x4c,0x8d,0x84,0x24,0x90,0x00,0x00,0x00 # lea r8, [rsp + 144]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0xe8 ; .long strcpy_s-.-4            # call strcpy_s
    .byte 0x48,0x8d,0x8e,0xcc,0x13,0x00,0x00   # lea rcx, [rsi + 5068]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x49,0x89,0xe8                       # mov r8, rbp
    .byte 0xe8 ; .long strcpy_s-.-4            # call strcpy_s
    .byte 0x48,0x8d,0x15 ; .long A_size_776a06c6-.-4 # lea rdx, [rip + A_size_776a06c6]
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0xe8 ; .long strstr-.-4              # call strstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_46
    .byte 0x48,0x83,0xc0,0x06                  # add rax, 6
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x3a,0x00,0x00,0x00             # mov edx, 58
    .byte 0xe8 ; .long strchr-.-4              # call strchr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB2_46
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x0a,0x00,0x00,0x00        # mov r8d, 10
    .byte 0xe8 ; .long _strtoi64-.-4           # call _strtoi64
    .byte 0x48,0x89,0x86,0x50,0x14,0x00,0x00   # mov qword ptr [rsi + 5200], rax
.LBB2_46:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x48,0x8d,0x15 ; .long A_digest_5ba3b358-.-4 # lea rdx, [rip + A_digest_5ba3b358]
    .byte 0x4c,0x8d,0x44,0x24,0x40             # lea r8, [rsp + 64]
    .byte 0x41,0xb9,0x50,0x00,0x00,0x00        # mov r9d, 80
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0xe8 ; .long json_extract_string-.-4 # call json_extract_string
    .byte 0x84,0xc0                            # test al, al
    je .LBB2_51
    .byte 0xb8,0x73,0x68,0x61,0x32             # mov eax, 845244531
    .byte 0x33,0x44,0x24,0x40                  # xor eax, dword ptr [rsp + 64]
    .byte 0xb9,0x32,0x35,0x36,0x3a             # mov ecx, 976631090
    .byte 0x33,0x4c,0x24,0x43                  # xor ecx, dword ptr [rsp + 67]
    .byte 0x09,0xc1                            # or ecx, eax
    jne .LBB2_51
    .byte 0x48,0x8d,0x5c,0x24,0x47             # lea rbx, [rsp + 71]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x48,0x83,0xf8,0x40                  # cmp rax, 64
    jne .LBB2_51
    .byte 0x48,0x8d,0x15 ; .long A_0123456789abcdefABCDEF_aec1e31c-.-4 # lea rdx, [rip + A_0123456789abcdefABCDEF_aec1e31c]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long strspn-.-4              # call strspn
    .byte 0x48,0x83,0xf8,0x40                  # cmp rax, 64
    jne .LBB2_51
    .byte 0x48,0x8d,0x8e,0x58,0x14,0x00,0x00   # lea rcx, [rsi + 5208]
    .byte 0xba,0x41,0x00,0x00,0x00             # mov edx, 65
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long strcpy_s-.-4            # call strcpy_s
.LBB2_51:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB2_33
.LBB2_52:
    .byte 0x48,0x8b,0x8c,0x24,0x10,0x03,0x00,0x00 # mov rcx, qword ptr [rsp + 784]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# json_extract_string(json, key, out, cap)
    .def json_extract_string; .scl 3; .type 32; .endef
    .p2align 2
json_extract_string:
    .seh_proc json_extract_string
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xa8,0x00,0x00,0x00   # sub rsp, 168
    .seh_stackalloc 168
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB3_26
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x49,0x89,0xd1                       # mov r9, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x41,0xc6,0x00,0x00                  # mov byte ptr [r8], 0
    .byte 0x4c,0x8d,0x05 ; .long A_s_829224d9-.-4 # lea r8, [rip + A_s_829224d9]
    .byte 0x4c,0x8d,0x74,0x24,0x20             # lea r14, [rsp + 32]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long snprintf-.-4            # call snprintf
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long strstr-.-4              # call strstr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_26
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx, [rsp + 32]
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x48,0x01,0xd8                       # add rax, rbx
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x48,0xb9,0x00,0x26,0x00,0x00,0x01,0x00,0x00,0x00 # movabs rcx, 4294977024
.LBB3_3:  # inner loop
    .byte 0x0f,0xb6,0x50,0xfe                  # movzx edx, byte ptr [rax - 2]
    .byte 0x48,0x83,0xfa,0x3a                  # cmp rdx, 58
    ja .LBB3_26
    .byte 0x48,0x0f,0xa3,0xd1                  # bt rcx, rdx
    jae .LBB3_5
    .byte 0x48,0xff,0xc0                       # inc rax
    jmp .LBB3_3
.LBB3_5:
    .byte 0x48,0x83,0xfa,0x3a                  # cmp rdx, 58
    jne .LBB3_26
.LBB3_6:  # inner loop
    .byte 0x0f,0xb6,0x50,0xff                  # movzx edx, byte ptr [rax - 1]
    .byte 0x48,0x83,0xfa,0x22                  # cmp rdx, 34
    ja .LBB3_26
    .byte 0x48,0x0f,0xa3,0xd1                  # bt rcx, rdx
    jae .LBB3_8
    .byte 0x48,0xff,0xc0                       # inc rax
    jmp .LBB3_6
.LBB3_8:
    .byte 0x48,0x83,0xfa,0x22                  # cmp rdx, 34
    jne .LBB3_26
    .byte 0x48,0xff,0xcf                       # dec rdi
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB3_10
.LBB3_26:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB3_27:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB3_31
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x00,0x00,0x00   # add rsp, 168
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB3_25:
    .byte 0x48,0xff,0xc0                       # inc rax
    .byte 0x88,0x14,0x0e                       # mov byte ptr [rsi + rcx], dl
    .byte 0x48,0xff,0xc1                       # inc rcx
.LBB3_10:  # inner loop
    .byte 0x0f,0xb6,0x10                       # movzx edx, byte ptr [rax]
    .byte 0x85,0xd2                            # test edx, edx
    je .LBB3_14
    .byte 0x83,0xfa,0x22                       # cmp edx, 34
    je .LBB3_14
    .byte 0x48,0x39,0xcf                       # cmp rdi, rcx
    je .LBB3_13
    .byte 0x80,0xfa,0x5c                       # cmp dl, 92
    jne .LBB3_25
    .byte 0x44,0x0f,0xb6,0x40,0x01             # movzx r8d, byte ptr [rax + 1]
    .byte 0x45,0x0f,0xb6,0xc8                  # movzx r9d, r8b
    .byte 0x41,0x83,0xf9,0x71                  # cmp r9d, 113
    jg .LBB3_20
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    je .LBB3_25
    .byte 0xb2,0x0a                            # mov dl, 10
    .byte 0x41,0x83,0xf9,0x6e                  # cmp r9d, 110
    je .LBB3_24
    jmp .LBB3_19
.LBB3_20:
    .byte 0x41,0x83,0xf9,0x74                  # cmp r9d, 116
    je .LBB3_23
    .byte 0x41,0x83,0xf9,0x72                  # cmp r9d, 114
    jne .LBB3_19
    .byte 0xb2,0x0d                            # mov dl, 13
    jmp .LBB3_24
.LBB3_19:
    .byte 0x44,0x89,0xc2                       # mov edx, r8d
    jmp .LBB3_24
.LBB3_23:
    .byte 0xb2,0x09                            # mov dl, 9
.LBB3_24:
    .byte 0x88,0x14,0x0e                       # mov byte ptr [rsi + rcx], dl
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x48,0xff,0xc1                       # inc rcx
    jmp .LBB3_10
.LBB3_13:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
.LBB3_14:
    .byte 0xc6,0x04,0x0e,0x00                  # mov byte ptr [rsi + rcx], 0
    .byte 0x80,0x38,0x22                       # cmp byte ptr [rax], 34
    .byte 0x0f,0x94,0xc0                       # sete al
    jmp .LBB3_27
.LBB3_31:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 160]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# snprintf
    .def snprintf; .scl 2; .type 32; .endef

    .section .text,"xr",discard,snprintf
    .globl snprintf
    .p2align 2
snprintf:
    .seh_proc snprintf
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x48                  # sub rsp, 72
    .seh_stackalloc 72
    .seh_endprologue
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x4c,0x89,0x8c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r9
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x4c,0x8d,0xb4,0x24,0x88,0x00,0x00,0x00 # lea r14, [rsp + 136]
    .byte 0x4c,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], r14
    .byte 0xe8 ; .long __local_stdio_printf_options-.-4 # call __local_stdio_printf_options
    .byte 0x48,0x8b,0x08                       # mov rcx, qword ptr [rax]
    .byte 0x48,0x83,0xc9,0x02                  # or rcx, 2
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long __stdio_common_vsprintf-.-4 # call __stdio_common_vsprintf
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB4_2
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xf9,0x1f                       # sar ecx, 31
    .byte 0x09,0xc1                            # or ecx, eax
    .byte 0x89,0xc8                            # mov eax, ecx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB4_2:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xupdate_check_github(owner, repo, out_rel)
    .def xupdate_check_github; .scl 2; .type 32; .endef
    .text
    .globl xupdate_check_github
    .p2align 2
xupdate_check_github:
    .seh_proc xupdate_check_github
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
    .byte 0x48,0x81,0xec,0xc8,0x06,0x00,0x00   # sub rsp, 1736
    .seh_stackalloc 1736
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xc0,0x06,0x00,0x00 # mov qword ptr [rsp + 1728], rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB5_36
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB5_36
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB5_36
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB5_36
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB5_36
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x4c,0x89,0xc5                       # mov rbp, r8
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x0d ; .long W_xImageMachine_1_5_0_aeca5137-.-4 # lea rcx, [rip + W_xImageMachine_1_5_0_aeca5137]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpOpen-.-4 # call qword ptr [rip + __imp_WinHttpOpen]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_6
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xc7,0x44,0x24,0x20,0x98,0x3a,0x00,0x00 # mov dword ptr [rsp + 32], 15000
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x40,0x1f,0x00,0x00             # mov edx, 8000
    .byte 0x41,0xb8,0x40,0x1f,0x00,0x00        # mov r8d, 8000
    .byte 0x41,0xb9,0x10,0x27,0x00,0x00        # mov r9d, 10000
    .byte 0xff,0x15 ; .long __imp_WinHttpSetTimeouts-.-4 # call qword ptr [rip + __imp_WinHttpSetTimeouts]
    .byte 0x48,0x8d,0x15 ; .long W_api_github_com_03bd2555-.-4 # lea rdx, [rip + W_api_github_com_03bd2555]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x66,0x41,0xb8,0xbb,0x01             # mov r8w, 443
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpConnect-.-4 # call qword ptr [rip + __imp_WinHttpConnect]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_8
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x4c,0x8d,0x0d ; .long W_repos_s_s_releases_latest_703bd86a-.-4 # lea r9, [rip + W_repos_s_s_releases_latest_703bd86a]
    .byte 0x48,0x8d,0x5c,0x24,0x40             # lea rbx, [rsp + 64]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x20             # movups xmmword ptr [rsp + 32], xmm0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x80,0x00 # mov dword ptr [rsp + 48], 8388608
    .byte 0x48,0x8d,0x15 ; .long W_GET_c2d0f0ca-.-4 # lea rdx, [rip + W_GET_c2d0f0ca]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpOpenRequest-.-4 # call qword ptr [rip + __imp_WinHttpOpenRequest]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_35
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x15 ; .long W_Accept_application_vnd_github_js_1b0e6c53-.-4 # lea rdx, [rip + W_Accept_application_vnd_github_js_1b0e6c53]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xb9,0x00,0x00,0x00,0x20        # mov r9d, 536870912
    .byte 0xff,0x15 ; .long __imp_WinHttpAddRequestHeaders-.-4 # call qword ptr [rip + __imp_WinHttpAddRequestHeaders]
    .byte 0x4c,0x8d,0xb4,0x24,0xc0,0x04,0x00,0x00 # lea r14, [rsp + 1216]
    .byte 0x41,0xb8,0x00,0x02,0x00,0x00        # mov r8d, 512
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x0d ; .long W_XIMAGE_GITHUB_TOKEN_3e2ad87c-.-4 # lea rcx, [rip + W_XIMAGE_GITHUB_TOKEN_3e2ad87c]
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb8,0x00,0x01,0x00,0x00        # mov r8d, 256
    .byte 0xff,0x15 ; .long __imp_GetEnvironmentVariableW-.-4 # call qword ptr [rip + __imp_GetEnvironmentVariableW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB5_12
    .byte 0x48,0x8d,0x0d ; .long W_GITHUB_TOKEN_881a76af-.-4 # lea rcx, [rip + W_GITHUB_TOKEN_881a76af]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x04,0x00,0x00 # lea rdx, [rsp + 1216]
    .byte 0x41,0xb8,0x00,0x01,0x00,0x00        # mov r8d, 256
    .byte 0xff,0x15 ; .long __imp_GetEnvironmentVariableW-.-4 # call qword ptr [rip + __imp_GetEnvironmentVariableW]
.LBB5_12:
    .byte 0xff,0xc8                            # dec eax
    .byte 0x3d,0xfe,0x00,0x00,0x00             # cmp eax, 254
    ja .LBB5_14
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_Authorization_Bearer_s_24c38065-.-4 # lea r9, [rip + W_Authorization_Bearer_s_24c38065]
    .byte 0x4c,0x8d,0xbc,0x24,0x40,0x02,0x00,0x00 # lea r15, [rsp + 576]
    .byte 0xba,0x40,0x01,0x00,0x00             # mov edx, 320
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xb9,0x00,0x00,0x00,0x20        # mov r9d, 536870912
    .byte 0xff,0x15 ; .long __imp_WinHttpAddRequestHeaders-.-4 # call qword ptr [rip + __imp_WinHttpAddRequestHeaders]
.LBB5_14:
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpSendRequest-.-4 # call qword ptr [rip + __imp_WinHttpSendRequest]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_34
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_WinHttpReceiveResponse-.-4 # call qword ptr [rip + __imp_WinHttpReceiveResponse]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_34
    .byte 0xc7,0x84,0x24,0x40,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 576], 0
    .byte 0xc7,0x84,0x24,0xc0,0x04,0x00,0x00,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 1216], 4
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8d,0x8c,0x24,0x40,0x02,0x00,0x00 # lea r9, [rsp + 576]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x13,0x00,0x00,0x20             # mov edx, 536870931
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_WinHttpQueryHeaders-.-4 # call qword ptr [rip + __imp_WinHttpQueryHeaders]
    .byte 0x81,0xbc,0x24,0x40,0x02,0x00,0x00,0xc8,0x00,0x00,0x00 # cmp dword ptr [rsp + 576], 200
    jne .LBB5_34
    .byte 0x41,0xbf,0x00,0x00,0x01,0x00        # mov r15d, 65536
    .byte 0xb9,0x00,0x00,0x01,0x00             # mov ecx, 65536
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_18
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x4c,0x8d,0x64,0x24,0x3c             # lea r12, [rsp + 60]
.LBB5_20:  # inner loop
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0xff,0x15 ; .long __imp_WinHttpQueryDataAvailable-.-4 # call qword ptr [rip + __imp_WinHttpQueryDataAvailable]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_28
    .byte 0x44,0x8b,0x44,0x24,0x3c             # mov r8d, dword ptr [rsp + 60]
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB5_29
    .byte 0x4b,0x8d,0x04,0x28                  # lea rax, [r8 + r13]
    .byte 0x48,0x3d,0x00,0x00,0x40,0x00        # cmp rax, 4194304
    ja .LBB5_28
    .byte 0x4c,0x39,0xf8                       # cmp rax, r15
    jb .LBB5_26
    .byte 0x4c,0x8d,0x3c,0x45,0x02,0x00,0x00,0x00 # lea r15, [2*rax + 2]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB5_28
    .byte 0x44,0x8b,0x44,0x24,0x3c             # mov r8d, dword ptr [rsp + 60]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
.LBB5_26:
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0x4b,0x8d,0x14,0x2e                  # lea rdx, [r14 + r13]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    # kill: def $r8d killed $r8d killed $r8
    .byte 0x4c,0x8d,0x4c,0x24,0x38             # lea r9, [rsp + 56]
    .byte 0xff,0x15 ; .long __imp_WinHttpReadData-.-4 # call qword ptr [rip + __imp_WinHttpReadData]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB5_28
    .byte 0x8b,0x4c,0x24,0x38                  # mov ecx, dword ptr [rsp + 56]
    .byte 0x4a,0x8d,0x04,0x29                  # lea rax, [rcx + r13]
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB5_20
.LBB5_28:
    .byte 0x43,0xc6,0x04,0x2e,0x00             # mov byte ptr [r14 + r13], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB5_33
.LBB5_6:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB5_36
.LBB5_8:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_WinHttpCloseHandle-.-4 # call qword ptr [rip + __imp_WinHttpCloseHandle]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB5_36
.LBB5_18:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB5_34
.LBB5_29:
    .byte 0x43,0xc6,0x04,0x2e,0x00             # mov byte ptr [r14 + r13], 0
    .byte 0x80,0x3d ; .long g_settings+860-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+860 (portable_mode)], 0
    je .LBB5_31
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB5_32
.LBB5_31:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long xsettings_installed_copy-.-4 # call xsettings_installed_copy
    # kill: def $al killed $al def $eax
.LBB5_32:
    .byte 0x88,0x44,0x24,0x28                  # mov byte ptr [rsp + 40], al
    .byte 0x48,0x89,0x6c,0x24,0x20             # mov qword ptr [rsp + 32], rbp
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xupdate_parse_release_json-.-4 # call xupdate_parse_release_json
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
.LBB5_33:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
.LBB5_34:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_WinHttpCloseHandle-.-4 # call qword ptr [rip + __imp_WinHttpCloseHandle]
.LBB5_35:
    .byte 0x48,0x8b,0x1d ; .long __imp_WinHttpCloseHandle-.-4 # mov rbx, qword ptr [rip + __imp_WinHttpCloseHandle]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x89,0xf8                       # mov rax, r15
.LBB5_36:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1728]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB5_38
    # kill: def $al killed $al killed $rax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xc8,0x06,0x00,0x00   # add rsp, 1736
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
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1728]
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

# xupdate_verify_file(path, rel)
    .def xupdate_verify_file; .scl 2; .type 32; .endef
    .text
    .globl xupdate_verify_file
    .p2align 2
xupdate_verify_file:
    .seh_proc xupdate_verify_file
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
    .byte 0xb8,0xb8,0x80,0x00,0x00             # mov eax, 32952
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 32952
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x80,0x00,0x00 # mov qword ptr [rsp + 32944], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB7_19
    .byte 0x48,0x89,0xd3                       # mov rbx, rdx
    .byte 0x48,0x83,0xba,0x50,0x14,0x00,0x00,0x00 # cmp qword ptr [rdx + 5200], 0
    jle .LBB7_19
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8d,0xb3,0x58,0x14,0x00,0x00   # lea rsi, [rbx + 5208]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x48,0x83,0xf8,0x40                  # cmp rax, 64
    jne .LBB7_19
    .byte 0x48,0x8d,0x15 ; .long W_rb_240a8f29-.-4 # lea rdx, [rip + W_rb_240a8f29]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_19
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x48,0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 56], 0
    .byte 0x48,0x8d,0x15 ; .long W_SHA256_54f9e8aa-.-4 # lea rdx, [rip + W_SHA256_54f9e8aa]
    .byte 0x48,0x8d,0x4c,0x24,0x40             # lea rcx, [rsp + 64]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long BCryptOpenAlgorithmProvider-.-4 # call BCryptOpenAlgorithmProvider
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_10
.LBB7_5:
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    jmp .LBB7_11
.LBB7_10:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x8d,0x54,0x24,0x38             # lea rdx, [rsp + 56]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long BCryptCreateHash-.-4    # call BCryptCreateHash
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_22
.LBB7_11:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB7_13
    .byte 0xe8 ; .long BCryptDestroyHash-.-4   # call BCryptDestroyHash
.LBB7_13:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB7_15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long BCryptCloseAlgorithmProvider-.-4 # call BCryptCloseAlgorithmProvider
.LBB7_15:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x45,0x84,0xff                       # test r15b, r15b
    je .LBB7_19
    .byte 0x48,0x8d,0x7c,0x24,0x4f             # lea rdi, [rsp + 79]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x48,0x8d,0x1d ; .long A_02x_55f5fb3e-.-4 # lea rbx, [rip + A_02x_55f5fb3e]
.LBB7_17:  # inner loop
    .byte 0x46,0x0f,0xb6,0x8c,0x34,0x90,0x00,0x00,0x00 # movzx r9d, byte ptr [rsp + r14 + 144]
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long snprintf-.-4            # call snprintf
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x48,0x83,0xc7,0x02                  # add rdi, 2
    .byte 0x49,0x83,0xfe,0x20                  # cmp r14, 32
    jne .LBB7_17
    .byte 0x48,0x8d,0x4c,0x24,0x4f             # lea rcx, [rsp + 79]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _stricmp-.-4            # call _stricmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc0                       # sete al
    jmp .LBB7_20
.LBB7_19:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB7_20:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x80,0x00,0x00 # mov rcx, qword ptr [rsp + 32944]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB7_30
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x80,0x00,0x00   # add rsp, 32952
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_22:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x4c,0x8d,0xb4,0x24,0xb0,0x00,0x00,0x00 # lea r14, [rsp + 176]
.LBB7_23:  # inner loop
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb8,0x00,0x80,0x00,0x00        # mov r8d, 32768
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long fread-.-4               # call fread
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_26
    .byte 0x49,0x01,0xc4                       # add r12, rax
    .byte 0x4c,0x3b,0xa3,0x50,0x14,0x00,0x00   # cmp r12, qword ptr [rbx + 5200]
    jg .LBB7_5
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long BCryptHashData-.-4      # call BCryptHashData
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_23
    jmp .LBB7_11
.LBB7_26:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long feof-.-4                # call feof
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_5
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ferror-.-4              # call ferror
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB7_5
    .byte 0x4c,0x3b,0xa3,0x50,0x14,0x00,0x00   # cmp r12, qword ptr [rbx + 5200]
    jne .LBB7_5
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x8d,0x94,0x24,0x90,0x00,0x00,0x00 # lea rdx, [rsp + 144]
    .byte 0x41,0xb8,0x20,0x00,0x00,0x00        # mov r8d, 32
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long BCryptFinishHash-.-4    # call BCryptFinishHash
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x94,0xc7                  # sete r15b
    jmp .LBB7_11
.LBB7_30:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x80,0x00,0x00 # mov rcx, qword ptr [rsp + 32944]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xupdate_download_asset(rel, out_local_path, cap)
    .def xupdate_download_asset; .scl 2; .type 32; .endef
    .globl xupdate_download_asset
    .p2align 2
xupdate_download_asset:
    .seh_proc xupdate_download_asset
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
    .byte 0xb8,0x78,0x89,0x00,0x00             # mov eax, 35192
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 35192
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x70,0x89,0x00,0x00 # mov qword ptr [rsp + 35184], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x94,0xc1                  # sete r9b
    .byte 0x41,0x08,0xc1                       # or r9b, al
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x44,0x08,0xc8                       # or al, r9b
    jne .LBB8_17
    .byte 0x80,0xb9,0xcc,0x13,0x00,0x00,0x00   # cmp byte ptr [rcx + 5068], 0
    je .LBB8_17
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x81,0xc1,0x58,0x14,0x00,0x00   # add rcx, 5208
    .byte 0xe8 ; .long strlen-.-4              # call strlen
    .byte 0x48,0x83,0xf8,0x40                  # cmp rax, 64
    jne .LBB8_17
    .byte 0x48,0xc7,0xc1,0xff,0xff,0xff,0xf7   # mov rcx, -134217729
    .byte 0x48,0x03,0x8b,0x50,0x14,0x00,0x00   # add rcx, qword ptr [rbx + 5200]
    .byte 0x48,0x81,0xf9,0x00,0x00,0x00,0xf8   # cmp rcx, -134217728
    jb .LBB8_17
    .byte 0x4c,0x8d,0xbb,0xcc,0x11,0x00,0x00   # lea r15, [rbx + 4556]
    .byte 0x48,0x8d,0x15 ; .long A_https_github_com_4580a4df-.-4 # lea rdx, [rip + A_https_github_com_4580a4df]
    .byte 0x41,0xb8,0x13,0x00,0x00,0x00        # mov r8d, 19
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _strnicmp-.-4           # call _strnicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB8_17
    .byte 0x66,0xc7,0x06,0x00,0x00             # mov word ptr [rsi], 0
    .byte 0x4c,0x8d,0xb4,0x24,0x68,0x87,0x00,0x00 # lea r14, [rsp + 34664]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB8_17
    .byte 0x48,0x8d,0x84,0x24,0x68,0x83,0x00,0x00 # lea rax, [rsp + 33640]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x00,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 512
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_17
    .byte 0x4c,0x8d,0x83,0xcc,0x13,0x00,0x00   # lea r8, [rbx + 5068]
    .byte 0x4c,0x8d,0xbc,0x24,0x68,0x82,0x00,0x00 # lea r15, [rsp + 33384]
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0xc7,0x44,0x24,0x28,0x80,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 128
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_17
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x39,0xf8                       # cmp rax, r15
    je .LBB8_20
.LBB8_17:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB8_18:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x89,0x00,0x00 # mov rcx, qword ptr [rsp + 35184]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB8_49
    # kill: def $al killed $al killed $rax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x89,0x00,0x00   # add rsp, 35192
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
.LBB8_20:
    .byte 0xff,0x15 ; .long __imp_GetTickCount64-.-4 # call qword ptr [rip + __imp_GetTickCount64]
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0xff,0x15 ; .long __imp_GetCurrentProcessId-.-4 # call qword ptr [rip + __imp_GetCurrentProcessId]
    .byte 0x4c,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], r15
    .byte 0x4c,0x89,0x64,0x24,0x30             # mov qword ptr [rsp + 48], r12
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_s_lu_llu_s_f009c6a4-.-4 # lea r9, [rip + W_s_lu_llu_s_f009c6a4]
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x80,0x00,0x00 # lea rcx, [rsp + 32864]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB8_17
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x80,0x00,0x00 # lea rcx, [rsp + 32864]
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x39,0xf8                       # cmp rax, rdi
    jae .LBB8_17
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x0d ; .long W_xImageMachine_1_5_0_aeca5137-.-4 # lea rcx, [rip + W_xImageMachine_1_5_0_aeca5137]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpOpen-.-4 # call qword ptr [rip + __imp_WinHttpOpen]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_17
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xc7,0x44,0x24,0x20,0x30,0x75,0x00,0x00 # mov dword ptr [rsp + 32], 30000
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x40,0x1f,0x00,0x00             # mov edx, 8000
    .byte 0x41,0xb8,0x40,0x1f,0x00,0x00        # mov r8d, 8000
    .byte 0x41,0xb9,0x10,0x27,0x00,0x00        # mov r9d, 10000
    .byte 0xff,0x15 ; .long __imp_WinHttpSetTimeouts-.-4 # call qword ptr [rip + __imp_WinHttpSetTimeouts]
    .byte 0x48,0x8d,0x15 ; .long W_github_com_fa8d0e2c-.-4 # lea rdx, [rip + W_github_com_fa8d0e2c]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x66,0x41,0xb8,0xbb,0x01             # mov r8w, 443
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpConnect-.-4 # call qword ptr [rip + __imp_WinHttpConnect]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_39
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x4c,0x8d,0x84,0x24,0x8c,0x83,0x00,0x00 # lea r8, [rsp + 33676]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x20             # movups xmmword ptr [rsp + 32], xmm0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x80,0x00 # mov dword ptr [rsp + 48], 8388608
    .byte 0x48,0x8d,0x15 ; .long W_GET_c2d0f0ca-.-4 # lea rdx, [rip + W_GET_c2d0f0ca]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpOpenRequest-.-4 # call qword ptr [rip + __imp_WinHttpOpenRequest]
    .byte 0xc7,0x44,0x24,0x5c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 92], 0
    .byte 0xc7,0x44,0x24,0x58,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 4
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_47
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_WinHttpSendRequest-.-4 # call qword ptr [rip + __imp_WinHttpSendRequest]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_46
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_WinHttpReceiveResponse-.-4 # call qword ptr [rip + __imp_WinHttpReceiveResponse]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_46
    .byte 0x48,0x8d,0x44,0x24,0x58             # lea rax, [rsp + 88]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x4c,0x8d,0x4c,0x24,0x5c             # lea r9, [rsp + 92]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x13,0x00,0x00,0x20             # mov edx, 536870931
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_WinHttpQueryHeaders-.-4 # call qword ptr [rip + __imp_WinHttpQueryHeaders]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_46
    .byte 0x81,0x7c,0x24,0x5c,0xc8,0x00,0x00,0x00 # cmp dword ptr [rsp + 92], 200
    jne .LBB8_46
    .byte 0x48,0x8d,0x15 ; .long W_wbx_35b17994-.-4 # lea rdx, [rip + W_wbx_35b17994]
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x80,0x00,0x00 # lea rcx, [rsp + 32864]
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB8_46
    .byte 0xc7,0x44,0x24,0x54,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 84], 0
    .byte 0x48,0x8d,0x54,0x24,0x60             # lea rdx, [rsp + 96]
    .byte 0x4c,0x8d,0x4c,0x24,0x54             # lea r9, [rsp + 84]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x41,0xb8,0x00,0x80,0x00,0x00        # mov r8d, 32768
    .byte 0xff,0x15 ; .long __imp_WinHttpReadData-.-4 # call qword ptr [rip + __imp_WinHttpReadData]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB8_40
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB8_32:  # inner loop
    .byte 0x44,0x8b,0x44,0x24,0x54             # mov r8d, dword ptr [rsp + 84]
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    je .LBB8_41
    .byte 0x4c,0x01,0xc5                       # add rbp, r8
    .byte 0x48,0x3b,0xab,0x50,0x14,0x00,0x00   # cmp rbp, qword ptr [rbx + 5200]
    jg .LBB8_41
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x4c,0x8d,0x6c,0x24,0x60             # lea r13, [rsp + 96]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x8b,0x4c,0x24,0x48             # mov r9, qword ptr [rsp + 72]
    .byte 0xe8 ; .long fwrite-.-4              # call fwrite
    .byte 0x8b,0x4c,0x24,0x54                  # mov ecx, dword ptr [rsp + 84]
    .byte 0x48,0x39,0xc8                       # cmp rax, rcx
    jne .LBB8_41
    .byte 0xc7,0x44,0x24,0x54,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 84], 0
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb8,0x00,0x80,0x00,0x00        # mov r8d, 32768
    .byte 0x4c,0x8d,0x4c,0x24,0x54             # lea r9, [rsp + 84]
    .byte 0xff,0x15 ; .long __imp_WinHttpReadData-.-4 # call qword ptr [rip + __imp_WinHttpReadData]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB8_32
    jmp .LBB8_41
.LBB8_39:
    .byte 0xc7,0x44,0x24,0x5c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 92], 0
    .byte 0xc7,0x44,0x24,0x58,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 88], 4
    jmp .LBB8_48
.LBB8_40:
    .byte 0x48,0xc7,0x44,0x24,0x40,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 64], 0
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB8_41:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB8_45
    .byte 0x48,0x3b,0xab,0x50,0x14,0x00,0x00   # cmp rbp, qword ptr [rbx + 5200]
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x80,0xf1,0x01                       # xor cl, 1
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB8_45
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x80,0x00,0x00 # lea rcx, [rsp + 32864]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    je .LBB8_45
    .byte 0x4c,0x8d,0x84,0x24,0x60,0x80,0x00,0x00 # lea r8, [rsp + 32864]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB8_46
.LBB8_45:
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x80,0x00,0x00 # lea rcx, [rsp + 32864]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB8_46:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xff,0x15 ; .long __imp_WinHttpCloseHandle-.-4 # call qword ptr [rip + __imp_WinHttpCloseHandle]
.LBB8_47:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_WinHttpCloseHandle-.-4 # call qword ptr [rip + __imp_WinHttpCloseHandle]
.LBB8_48:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_WinHttpCloseHandle-.-4 # call qword ptr [rip + __imp_WinHttpCloseHandle]
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    .byte 0x0f,0x95,0xc0                       # setne al
    jmp .LBB8_18
.LBB8_49:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x89,0x00,0x00 # mov rcx, qword ptr [rsp + 35184]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xupdate_create_apply_script(pid, out_script_path, cap)
    .def xupdate_create_apply_script; .scl 2; .type 32; .endef
    .globl xupdate_create_apply_script
    .p2align 2
xupdate_create_apply_script:
    .seh_proc xupdate_create_apply_script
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
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x89,0xcf                            # mov edi, ecx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x40,0x02,0x00,0x00 # mov qword ptr [rsp + 576], rax
    .byte 0x4c,0x8d,0x74,0x24,0x38             # lea r14, [rsp + 56]
    .byte 0xb9,0x04,0x01,0x00,0x00             # mov ecx, 260
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_GetTempPathW-.-4 # call qword ptr [rip + __imp_GetTempPathW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB9_6
    .byte 0xff,0x15 ; .long __imp_GetTickCount64-.-4 # call qword ptr [rip + __imp_GetTickCount64]
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x89,0x7c,0x24,0x28                  # mov dword ptr [rsp + 40], edi
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_sxImageMachine_apply_update_lu_l_e43a301e-.-4 # lea r9, [rip + W_sxImageMachine_apply_update_lu_l_e43a301e]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB9_6
    .byte 0x48,0x8d,0x15 ; .long W_wbx_35b17994-.-4 # lea rdx, [rip + W_wbx_35b17994]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wfopen-.-4             # call _wfopen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_6
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x15 ; .long A_param_string_asset_string_exe_st_535e0330-.-4 # lea rdx, [rip + A_param_string_asset_string_exe_st_535e0330]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0xe8 ; .long fprintf-.-4             # call fprintf
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ferror-.-4              # call ferror
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long fclose-.-4              # call fclose
    .byte 0x09,0xf8                            # or eax, edi
    je .LBB9_4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
.LBB9_6:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB9_7:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB9_9
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x02,0x00,0x00   # add rsp, 584
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB9_4:
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB9_7
.LBB9_9:
    .byte 0x48,0x8b,0x8c,0x24,0x40,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 576]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fprintf
    .def fprintf; .scl 2; .type 32; .endef

    .section .text,"xr",discard,fprintf
    .globl fprintf
    .p2align 2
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
    jne .LBB10_2
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB10_2:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xupdate_launch_installer(asset_path, rel)
    .def xupdate_launch_installer; .scl 2; .type 32; .endef
    .text
    .globl xupdate_launch_installer
    .p2align 2
xupdate_launch_installer:
    .seh_proc xupdate_launch_installer
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0xf8,0x0e,0x00,0x00   # sub rsp, 3832
    .seh_stackalloc 3832
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf0,0x0e,0x00,0x00 # mov qword ptr [rsp + 3824], rax
    .byte 0x48,0x8d,0x9c,0x24,0xe8,0x0c,0x00,0x00 # lea rbx, [rsp + 3304]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x05,0xfc,0xfe,0xff,0xff             # add eax, -260
    .byte 0x3d,0xfd,0xfe,0xff,0xff             # cmp eax, -259
    jb .LBB11_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xupdate_verify_file-.-4 # call xupdate_verify_file
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_3
    .byte 0xff,0x15 ; .long __imp_GetCurrentProcessId-.-4 # call qword ptr [rip + __imp_GetCurrentProcessId]
    .byte 0x4c,0x8d,0xb4,0x24,0xe0,0x0a,0x00,0x00 # lea r14, [rsp + 2784]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xupdate_create_apply_script-.-4 # call xupdate_create_apply_script
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_3
    .byte 0x48,0x81,0xc7,0x58,0x14,0x00,0x00   # add rdi, 5208
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x48,0x89,0x5c,0x24,0x30             # mov qword ptr [rsp + 48], rbx
    .byte 0x48,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], rsi
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x4c,0x8d,0x0d ; .long W_powershell_exe_NoProfile_Executi_67569f43-.-4 # lea r9, [rip + W_powershell_exe_NoProfile_Executi_67569f43]
    .byte 0x48,0x8d,0xbc,0x24,0xe0,0x00,0x00,0x00 # lea rdi, [rsp + 224]
    .byte 0xba,0x00,0x05,0x00,0x00             # mov edx, 1280
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x80,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 128], xmm0
    .byte 0x0f,0x29,0x84,0x24,0x90,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 144], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xd0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 208], 0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0xc7,0x44,0x24,0x70,0x68,0x00,0x00,0x00 # mov dword ptr [rsp + 112], 104
    .byte 0x48,0x8d,0x44,0x24,0x50             # lea rax, [rsp + 80]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x8d,0x44,0x24,0x70             # lea rax, [rsp + 112]
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x0f,0x11,0x44,0x24,0x30             # movups xmmword ptr [rsp + 48], xmm0
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x08 # mov dword ptr [rsp + 40], 134217728
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateProcessW-.-4 # call qword ptr [rip + __imp_CreateProcessW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x40,0x0f,0x95,0xc7                  # setne dil
    je .LBB11_6
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x8b,0x35 ; .long __imp_CloseHandle-.-4 # mov rsi, qword ptr [rip + __imp_CloseHandle]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0xff,0xd6                            # call rsi
    jmp .LBB11_7
.LBB11_3:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0x31,0xc0                            # xor eax, eax
.LBB11_8:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x0e,0x00,0x00 # mov rcx, qword ptr [rsp + 3824]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB11_10
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xf8,0x0e,0x00,0x00   # add rsp, 3832
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB11_6:
    .byte 0x48,0x8b,0x1d ; .long __imp_DeleteFileW-.-4 # mov rbx, qword ptr [rip + __imp_DeleteFileW]
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x0a,0x00,0x00 # lea rcx, [rsp + 2784]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
.LBB11_7:
    .byte 0x89,0xf8                            # mov eax, edi
    jmp .LBB11_8
.LBB11_10:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x0e,0x00,0x00 # mov rcx, qword ptr [rsp + 3824]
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

# __local_stdio_scanf_options
    .def __local_stdio_scanf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_scanf_options
    .globl __local_stdio_scanf_options
    .p2align 2
__local_stdio_scanf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_scanf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_scanf_options._OptionsStorage]
    .byte 0xc3                                 # ret

    .section .rdata,"dr",discard,A_d_d_d_7122f8da
    .globl A_d_d_d_7122f8da
    .p2align 1, 0x0
A_d_d_d_7122f8da:
    .asciz	"%d.%d.%d"

    .section .rdata,"dr",discard,A_tag_name_4b247e11
    .globl A_tag_name_4b247e11
    .p2align 1, 0x0
A_tag_name_4b247e11:
    .asciz	"tag_name"

    .section .rdata,"dr",discard,A_name_3fd8fe23
    .globl A_name_3fd8fe23
    .p2align 2, 0x0
A_name_3fd8fe23:
    .asciz	"name"

    .section .rdata,"dr",discard,A_body_b2f141ec
    .globl A_body_b2f141ec
    .p2align 2, 0x0
A_body_b2f141ec:
    .asciz	"body"

    .section .rdata,"dr",discard,A_html_url_75b17ede
    .globl A_html_url_75b17ede
    .p2align 1, 0x0
A_html_url_75b17ede:
    .asciz	"html_url"

    .section .rdata,"dr",discard,A_0123456789_fedf5e57
    .globl A_0123456789_fedf5e57
    .p2align 1, 0x0
A_0123456789_fedf5e57:
    .asciz	"0123456789."

    .section .rdata,"dr",discard,A_xImageMachine_Setup_s_exe_05df9dc5
    .globl A_xImageMachine_Setup_s_exe_05df9dc5
    .p2align 1, 0x0
A_xImageMachine_Setup_s_exe_05df9dc5:
    .asciz	"xImageMachine-Setup-%s.exe"

    .section .rdata,"dr",discard,A_xImageMachine_s_win_x64_zip_2f8c6abb
    .globl A_xImageMachine_s_win_x64_zip_2f8c6abb
    .p2align 1, 0x0
A_xImageMachine_s_win_x64_zip_2f8c6abb:
    .asciz	"xImageMachine-%s-win-x64.zip"

    .section .rdata,"dr",discard,A_assets_56b975ae
    .globl A_assets_56b975ae
    .p2align 1, 0x0
A_assets_56b975ae:
    .asciz	"\"assets\""

    .section .rdata,"dr",discard,A_t_r_n_00bc9345
    .globl A_t_r_n_00bc9345
    .p2align 2, 0x0
A_t_r_n_00bc9345:
    .asciz	" \t\r\n,"

    .section .rdata,"dr",discard,A_browser_download_url_5892bbcb
    .globl A_browser_download_url_5892bbcb
    .p2align 1, 0x0
A_browser_download_url_5892bbcb:
    .asciz	"browser_download_url"

    .section .rdata,"dr",discard,A_https_github_com_4580a4df
    .globl A_https_github_com_4580a4df
    .p2align 1, 0x0
A_https_github_com_4580a4df:
    .asciz	"https://github.com/"

    .section .rdata,"dr",discard,A_size_776a06c6
    .globl A_size_776a06c6
    .p2align 2, 0x0
A_size_776a06c6:
    .asciz	"\"size\""

    .section .rdata,"dr",discard,A_digest_5ba3b358
    .globl A_digest_5ba3b358
    .p2align 2, 0x0
A_digest_5ba3b358:
    .asciz	"digest"

    .section .rdata,"dr",discard,A_0123456789abcdefABCDEF_aec1e31c
    .globl A_0123456789abcdefABCDEF_aec1e31c
    .p2align 1, 0x0
A_0123456789abcdefABCDEF_aec1e31c:
    .asciz	"0123456789abcdefABCDEF"

    .section .rdata,"dr",discard,W_xImageMachine_1_5_0_aeca5137
    .globl W_xImageMachine_1_5_0_aeca5137
    .p2align 1, 0x0
W_xImageMachine_1_5_0_aeca5137:
    # 'xImageMachine/1.5.0'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,47,49,46
    .short 53,46,48,0

    .section .rdata,"dr",discard,W_api_github_com_03bd2555
    .globl W_api_github_com_03bd2555
    .p2align 1, 0x0
W_api_github_com_03bd2555:
    # 'api.github.com'
    .short 97,112,105,46,103,105,116,104,117,98,46,99,111,109,0

    .section .rdata,"dr",discard,W_repos_s_s_releases_latest_703bd86a
    .globl W_repos_s_s_releases_latest_703bd86a
    .p2align 1, 0x0
W_repos_s_s_releases_latest_703bd86a:
    # '/repos/%s/%s/releases/latest'
    .short 47,114,101,112,111,115,47,37,115,47,37,115,47,114,101,108
    .short 101,97,115,101,115,47,108,97,116,101,115,116,0

    .section .rdata,"dr",discard,W_GET_c2d0f0ca
    .globl W_GET_c2d0f0ca
    .p2align 1, 0x0
W_GET_c2d0f0ca:
    # 'GET'
    .short 71,69,84,0

    .section .rdata,"dr",discard,W_Accept_application_vnd_github_js_1b0e6c53
    .globl W_Accept_application_vnd_github_js_1b0e6c53
    .p2align 1, 0x0
W_Accept_application_vnd_github_js_1b0e6c53:
    # 'Accept: application/vnd.github+json\r\n'
    .short 65,99,99,101,112,116,58,32,97,112,112,108,105,99,97,116
    .short 105,111,110,47,118,110,100,46,103,105,116,104,117,98,43,106
    .short 115,111,110,13,10,0

    .section .rdata,"dr",discard,W_rb_240a8f29
    .globl W_rb_240a8f29
    .p2align 2, 0x0
W_rb_240a8f29:
    # 'rb'
    .short 114,98,0

    .section .rdata,"dr",discard,W_SHA256_54f9e8aa
    .globl W_SHA256_54f9e8aa
    .p2align 1, 0x0
W_SHA256_54f9e8aa:
    # 'SHA256'
    .short 83,72,65,50,53,54,0

    .section .rdata,"dr",discard,A_02x_55f5fb3e
    .globl A_02x_55f5fb3e
    .p2align 2, 0x0
A_02x_55f5fb3e:
    .asciz	"%02x"

    .section .rdata,"dr",discard,W_s_lu_llu_s_f009c6a4
    .globl W_s_lu_llu_s_f009c6a4
    .p2align 1, 0x0
W_s_lu_llu_s_f009c6a4:
    # '%s%lu-%llu-%s'
    .short 37,115,37,108,117,45,37,108,108,117,45,37,115,0

    .section .rdata,"dr",discard,W_github_com_fa8d0e2c
    .globl W_github_com_fa8d0e2c
    .p2align 1, 0x0
W_github_com_fa8d0e2c:
    # 'github.com'
    .short 103,105,116,104,117,98,46,99,111,109,0

    .section .rdata,"dr",discard,W_wbx_35b17994
    .globl W_wbx_35b17994
    .p2align 1, 0x0
W_wbx_35b17994:
    # 'wbx'
    .short 119,98,120,0

    .section .rdata,"dr",discard,W_sxImageMachine_apply_update_lu_l_e43a301e
    .globl W_sxImageMachine_apply_update_lu_l_e43a301e
    .p2align 1, 0x0
W_sxImageMachine_apply_update_lu_l_e43a301e:
    # '%sxImageMachine_apply_update_%lu_%llu.ps1'
    .short 37,115,120,73,109,97,103,101,77,97,99,104,105,110,101,95
    .short 97,112,112,108,121,95,117,112,100,97,116,101,95,37,108,117
    .short 95,37,108,108,117,46,112,115,49,0

    .section .rdata,"dr",discard,A_param_string_asset_string_exe_st_535e0330
    .globl A_param_string_asset_string_exe_st_535e0330
    .p2align 1, 0x0
A_param_string_asset_string_exe_st_535e0330:
    .asciz	"param([string]$asset,[string]$exe,[string]$digest)\r\n$ErrorActionPreference = 'Stop'\r\ntry {\r\n  if (Get-Process -Id %lu -ErrorAction SilentlyContinue) { Wait-Process -Id %lu -Timeout 60 }\r\n  if ((Get-FileHash -LiteralPath $asset -Algorithm SHA256).Hash -ne $digest) { throw 'Checksum mismatch' }\r\n  if ($asset.EndsWith('.zip')) {\r\n    $stage = Join-Path ([IO.Path]::GetDirectoryName($exe)) ([guid]::NewGuid().ToString('N'))\r\n    try {\r\n      Expand-Archive -LiteralPath $asset -DestinationPath $stage\r\n      [IO.File]::Replace((Join-Path $stage 'xImageMachine.exe'), $exe, (Join-Path $stage 'previous.exe'))\r\n    } finally { if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force } }\r\n  } else {\r\n    $p = Start-Process -FilePath $asset -ArgumentList '/S --update' -WindowStyle Hidden -Wait -PassThru\r\n    if ($p.ExitCode -ne 0) { throw 'Installation failed' }\r\n  }\r\n  Start-Process -FilePath $exe\r\n} finally { Remove-Item -LiteralPath $asset,$PSCommandPath -Force -ErrorAction SilentlyContinue }\r\n"

    .section .rdata,"dr",discard,W_powershell_exe_NoProfile_Executi_67569f43
    .globl W_powershell_exe_NoProfile_Executi_67569f43
    .p2align 1, 0x0
W_powershell_exe_NoProfile_Executi_67569f43:
    # 'powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%s" "%s" "%s" %hs'
    .short 112,111,119,101,114,115,104,101,108,108,46,101,120,101,32,45
    .short 78,111,80,114,111,102,105,108,101,32,45,69,120,101,99,117
    .short 116,105,111,110,80,111,108,105,99,121,32,66,121,112,97,115
    .short 115,32,45,87,105,110,100,111,119,83,116,121,108,101,32,72
    .short 105,100,100,101,110,32,45,70,105,108,101,32,34,37,115,34
    .short 32,34,37,115,34,32,34,37,115,34,32,37,104,115,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
    .lcomm __local_stdio_scanf_options._OptionsStorage,8,8 # @__local_stdio_scanf_options._OptionsStorage

    .section .rdata,"dr",discard,A_s_829224d9
    .globl A_s_829224d9
    .p2align 2, 0x0
A_s_829224d9:
    .asciz	"\"%s\""

    .section .rdata,"dr",discard,W_XIMAGE_GITHUB_TOKEN_3e2ad87c
    .globl W_XIMAGE_GITHUB_TOKEN_3e2ad87c
    .p2align 1, 0x0
W_XIMAGE_GITHUB_TOKEN_3e2ad87c:
    # 'XIMAGE_GITHUB_TOKEN'
    .short 88,73,77,65,71,69,95,71,73,84,72,85,66,95,84,79
    .short 75,69,78,0

    .section .rdata,"dr",discard,W_GITHUB_TOKEN_881a76af
    .globl W_GITHUB_TOKEN_881a76af
    .p2align 1, 0x0
W_GITHUB_TOKEN_881a76af:
    # 'GITHUB_TOKEN'
    .short 71,73,84,72,85,66,95,84,79,75,69,78,0

    .section .rdata,"dr",discard,W_Authorization_Bearer_s_24c38065
    .globl W_Authorization_Bearer_s_24c38065
    .p2align 1, 0x0
W_Authorization_Bearer_s_24c38065:
    # 'Authorization: Bearer %s\r\n'
    .short 65,117,116,104,111,114,105,122,97,116,105,111,110,58,32,66
    .short 101,97,114,101,114,32,37,115,13,10,0
