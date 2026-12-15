# xImageMachine | Windows x64
# Browser window, navigation, keyboard, menus and preview workers.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "main.s"

# handle_global_keydown(hwnd, vk, lp)
    .def handle_global_keydown; .scl 2; .type 32; .endef
    .text
    .globl handle_global_keydown
    .p2align 2
handle_global_keydown:
    .seh_proc handle_global_keydown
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
    .byte 0x48,0x81,0xec,0x30,0x02,0x00,0x00   # sub rsp, 560
    .seh_stackalloc 560
    .seh_endprologue
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x02,0x00,0x00 # mov qword ptr [rsp + 552], rax
    .byte 0xff,0x15 ; .long __imp_GetFocus-.-4 # call qword ptr [rip + __imp_GetFocus]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8b,0x25 ; .long __imp_GetKeyState-.-4 # mov r12, qword ptr [rip + __imp_GetKeyState]
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x41,0x89,0xc7                       # mov r15d, eax
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x12,0x00,0x00,0x00             # mov ecx, 18
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x25 ; .long g_app+16-.-4  # mov r12, qword ptr [rip + g_app+16 (addr_edit)]
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x4c,0x39,0xe3                       # cmp rbx, r12
    je .LBB0_4
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    je .LBB0_4
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x5a                  # cmp rdi, 90
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_12
    .byte 0x41,0xb8,0x4d,0x04,0x00,0x00        # mov r8d, 1101
    jmp .LBB0_41
.LBB0_4:
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x4c,0x31,0xe2                       # xor rdx, r12
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x83,0xf0,0x0d                  # xor r8, 13
    .byte 0x49,0x09,0xd0                       # or r8, rdx
    jne .LBB0_6
    .byte 0x41,0xb8,0xe0,0x07,0x00,0x00        # mov r8d, 2016
    jmp .LBB0_41
.LBB0_6:
    .byte 0x41,0x09,0xef                       # or r15d, ebp
    .byte 0x48,0x83,0xff,0x1b                  # cmp rdi, 27
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x66,0x41,0x09,0xc7                  # or r15w, ax
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x08,0xd0                            # or al, dl
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x80,0xf2,0x01                       # xor dl, 1
    .byte 0x41,0xf7,0xc6,0x00,0x00,0x00,0x40   # test r14d, 1073741824
    jne .LBB0_44
    .byte 0x84,0xc0                            # test al, al
    jne .LBB0_44
    .byte 0x4c,0x39,0xe3                       # cmp rbx, r12
    je .LBB0_18
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    jne .LBB0_22
    .byte 0xff,0x15 ; .long __imp_GetWindowTextLengthW-.-4 # call qword ptr [rip + __imp_GetWindowTextLengthW]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB0_22
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    jne .LBB0_21
    jmp .LBB0_44
.LBB0_12:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x59                  # cmp rdi, 89
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_14
    .byte 0x41,0xb8,0x4e,0x04,0x00,0x00        # mov r8d, 1102
    jmp .LBB0_41
.LBB0_14:
    .byte 0x44,0x89,0xf9                       # mov ecx, r15d
    .byte 0x21,0xe9                            # and ecx, ebp
    .byte 0x66,0x85,0xc9                       # test cx, cx
    .byte 0x0f,0x99,0xc2                       # setns dl
    .byte 0x48,0x83,0xff,0x43                  # cmp rdi, 67
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB0_16
    .byte 0x41,0xb8,0x5e,0x04,0x00,0x00        # mov r8d, 1118
    jmp .LBB0_41
.LBB0_16:
    .byte 0x48,0x83,0xff,0x43                  # cmp rdi, 67
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x41,0x0f,0x99,0xc0                  # setns r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB0_25
    .byte 0x41,0xb8,0x5d,0x04,0x00,0x00        # mov r8d, 1117
    jmp .LBB0_41
.LBB0_18:
    .byte 0x48,0x8d,0x7c,0x24,0x20             # lea rdi, [rsp + 32]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x66,0x83,0x3d ; .long g_app+128-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+128 (current_folder)], 0
    je .LBB0_22
    .byte 0x48,0x8d,0x15 ; .long g_app+128-.-4 # lea rdx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0x4c,0x24,0x20             # lea rcx, [rsp + 32]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_22
    .byte 0x48,0x8b,0x0d ; .long g_app+16-.-4  # mov rcx, qword ptr [rip + g_app+16 (addr_edit)]
    .byte 0x48,0x8d,0x15 ; .long g_app+128-.-4 # lea rdx, [rip + g_app+128 (current_folder)]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB0_43
.LBB0_21:
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    jmp .LBB0_43
.LBB0_22:
    .byte 0x80,0x3d ; .long g_settings+846-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_settings+846 (esc_to_exit)], 1
    jne .LBB0_24
.LBB0_23:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    jmp .LBB0_43
.LBB0_25:
    .byte 0x0f,0xb7,0xc9                       # movzx ecx, cx
    .byte 0xc1,0xe9,0x0f                       # shr ecx, 15
    .byte 0x48,0x83,0xff,0x53                  # cmp rdi, 83
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x80,0xf1,0x01                       # xor cl, 1
    .byte 0x08,0xd1                            # or cl, dl
    jne .LBB0_27
    .byte 0x41,0xb8,0xec,0x03,0x00,0x00        # mov r8d, 1004
    jmp .LBB0_41
.LBB0_27:
    .byte 0x48,0x83,0xff,0x53                  # cmp rdi, 83
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc2                       # setns dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_29
    .byte 0x41,0xb8,0xeb,0x03,0x00,0x00        # mov r8d, 1003
    jmp .LBB0_41
.LBB0_29:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x4f                  # cmp rdi, 79
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_31
    .byte 0x41,0xb8,0xe9,0x03,0x00,0x00        # mov r8d, 1001
    jmp .LBB0_41
.LBB0_31:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x52                  # cmp rdi, 82
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_33
    .byte 0x41,0xb8,0x4f,0x04,0x00,0x00        # mov r8d, 1103
    jmp .LBB0_41
.LBB0_33:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x44                  # cmp rdi, 68
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_35
    .byte 0x41,0xb8,0x51,0x04,0x00,0x00        # mov r8d, 1105
    jmp .LBB0_41
.LBB0_35:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x50                  # cmp rdi, 80
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_37
    .byte 0x41,0xb8,0xf2,0x03,0x00,0x00        # mov r8d, 1010
    jmp .LBB0_41
.LBB0_37:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x21                  # cmp rdi, 33
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_39
    .byte 0x41,0xb8,0x7d,0x05,0x00,0x00        # mov r8d, 1405
    jmp .LBB0_41
.LBB0_39:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x48,0x83,0xff,0x22                  # cmp rdi, 34
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x08,0xca                            # or dl, cl
    jne .LBB0_46
    .byte 0x41,0xb8,0x7e,0x05,0x00,0x00        # mov r8d, 1406
.LBB0_41:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
.LBB0_42:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB0_43:
    .byte 0xb2,0x01                            # mov dl, 1
.LBB0_44:
    .byte 0x48,0x8b,0x84,0x24,0x28,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 552]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB0_99
    .byte 0x89,0xd0                            # mov eax, edx
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x30,0x02,0x00,0x00   # add rsp, 560
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB0_46:
    .byte 0x66,0x45,0x85,0xff                  # test r15w, r15w
    js .LBB0_24
    .byte 0x4c,0x8b,0x05 ; .long g_app+40-.-4  # mov r8, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x48,0x3b,0x1d ; .long g_app+80-.-4  # cmp rbx, qword ptr [rip + g_app+80 (tree)]
    je .LBB0_56
    .byte 0x4c,0x39,0xc3                       # cmp rbx, r8
    je .LBB0_56
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    je .LBB0_56
    .byte 0x48,0x3b,0x1d ; .long g_app+64-.-4  # cmp rbx, qword ptr [rip + g_app+64 (thumb_slider)]
    je .LBB0_56
    .byte 0x48,0x8d,0x57,0xdf                  # lea rdx, [rdi - 33]
    .byte 0x48,0x83,0xfa,0x07                  # cmp rdx, 7
    ja .LBB0_56
    .byte 0x8b,0x0d ; .long g_app+1200-.-4     # mov ecx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc9                            # test ecx, ecx
    jle .LBB0_43
    .byte 0x48,0x8b,0x05 ; .long g_app+104-.-4 # mov rax, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x39,0xc3                       # cmp rbx, rax
    je .LBB0_60
    .byte 0x48,0x8d,0x05 ; .long .LJTI0_0-.-4  # lea rax, [rip + .LJTI0_0]
    .byte 0x48,0x63,0x14,0x90                  # movsxd rdx, dword ptr [rax + 4*rdx]
    .byte 0x48,0x01,0xc2                       # add rdx, rax
    .byte 0xff,0xe2                            # jmp rdx
.LBB0_55:
    .byte 0xb9,0xff,0xff,0xff,0xff             # mov ecx, -1
    .byte 0xe8 ; .long select_next_image-.-4   # call select_next_image
    jmp .LBB0_43
.LBB0_56:
    .byte 0x48,0x8d,0x57,0xf3                  # lea rdx, [rdi - 13]
    .byte 0x48,0x81,0xfa,0xcf,0x00,0x00,0x00   # cmp rdx, 207
    ja .LBB0_24
    .byte 0x4c,0x8d,0x0d ; .long .LJTI0_2-.-4  # lea r9, [rip + .LJTI0_2]
    .byte 0x4d,0x63,0x14,0x91                  # movsxd r10, dword ptr [r9 + 4*rdx]
    .byte 0x4d,0x01,0xca                       # add r10, r9
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xe2                       # jmp r10
.LBB0_58:
    .byte 0x48,0x81,0xc7,0x5c,0x05,0x00,0x00   # add rdi, 1372
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    jmp .LBB0_42
.LBB0_60:
    .byte 0x4c,0x8d,0x05 ; .long .LJTI0_1-.-4  # lea r8, [rip + .LJTI0_1]
    .byte 0x49,0x63,0x14,0x90                  # movsxd rdx, dword ptr [r8 + 4*rdx]
    .byte 0x4c,0x01,0xc2                       # add rdx, r8
    .byte 0xff,0xe2                            # jmp rdx
.LBB0_61:
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x0d ; .long g_settings+280-.-4 # mov ecx, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x83,0xc1,0x18                       # add ecx, 24
    .byte 0x8b,0x44,0x24,0x28                  # mov eax, dword ptr [rsp + 40]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x0f,0x4d,0xd0                       # cmovge edx, eax
    .byte 0x44,0x8b,0x0d ; .long g_app+1204-.-4 # mov r9d, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    .byte 0x41,0x0f,0x4f,0xc1                  # cmovg eax, r9d
    .byte 0x48,0x83,0xff,0x28                  # cmp rdi, 40
    je .LBB0_65
    .byte 0x48,0x83,0xff,0x26                  # cmp rdi, 38
    je .LBB0_64
    .byte 0x01,0xd2                            # add edx, edx
    .byte 0x48,0x83,0xff,0x22                  # cmp rdi, 34
    je .LBB0_65
.LBB0_64:
    .byte 0xf7,0xda                            # neg edx
.LBB0_65:
    .byte 0x01,0xc2                            # add edx, eax
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x41,0x0f,0x4e,0xc8                  # cmovle ecx, r8d
    .byte 0x48,0x83,0xff,0x26                  # cmp rdi, 38
    .byte 0x41,0x0f,0x45,0xc8                  # cmovne ecx, r8d
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x49,0xca                       # cmovns ecx, edx
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x39,0xd1                            # cmp ecx, edx
    jl .LBB0_67
    .byte 0xff,0xc0                            # inc eax
    .byte 0x8d,0x4a,0xff                       # lea ecx, [rdx - 1]
    .byte 0x39,0xd0                            # cmp eax, edx
    .byte 0x0f,0x4d,0xc1                       # cmovge eax, ecx
    .byte 0x48,0x83,0xff,0x28                  # cmp rdi, 40
    .byte 0x0f,0x45,0xc1                       # cmovne eax, ecx
    .byte 0x89,0xc1                            # mov ecx, eax
.LBB0_67:
    .byte 0xe8 ; .long select_vis_index-.-4    # call select_vis_index
    jmp .LBB0_43
.LBB0_68:
    .byte 0x41,0xf7,0xc6,0x00,0x00,0x00,0x40   # test r14d, 1073741824
    jne .LBB0_43
    .byte 0x41,0xb8,0x79,0x05,0x00,0x00        # mov r8d, 1401
    jmp .LBB0_41
.LBB0_70:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xe8 ; .long select_next_image-.-4   # call select_next_image
    jmp .LBB0_43
.LBB0_71:
    .byte 0x41,0xb8,0x55,0x04,0x00,0x00        # mov r8d, 1109
    jmp .LBB0_41
.LBB0_72:
    .byte 0x41,0xb8,0x85,0x05,0x00,0x00        # mov r8d, 1413
    jmp .LBB0_41
.LBB0_73:
    .byte 0x41,0xb8,0x53,0x04,0x00,0x00        # mov r8d, 1107
    jmp .LBB0_41
.LBB0_74:
    .byte 0x41,0xb8,0xf4,0x03,0x00,0x00        # mov r8d, 1012
    jmp .LBB0_41
.LBB0_75:
    .byte 0x41,0xb8,0xee,0x03,0x00,0x00        # mov r8d, 1006
    jmp .LBB0_41
.LBB0_76:
    .byte 0x41,0xb8,0xf0,0x03,0x00,0x00        # mov r8d, 1008
    jmp .LBB0_41
.LBB0_77:
    .byte 0x41,0xb8,0xdd,0x05,0x00,0x00        # mov r8d, 1501
    jmp .LBB0_41
.LBB0_78:
    .byte 0x41,0xb8,0x5c,0x04,0x00,0x00        # mov r8d, 1116
    jmp .LBB0_41
.LBB0_79:
    .byte 0x41,0xb8,0x52,0x04,0x00,0x00        # mov r8d, 1106
    jmp .LBB0_41
.LBB0_80:
    .byte 0x41,0xf7,0xc6,0x00,0x00,0x00,0x40   # test r14d, 1073741824
    jne .LBB0_24
    .byte 0x66,0x85,0xed                       # test bp, bp
    js .LBB0_24
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB0_24
    .byte 0x80,0x3d ; .long g_settings+846-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+846 (esc_to_exit)], 0
    .byte 0xba,0x00,0x00,0x00,0x00             # mov edx, 0
    je .LBB0_44
    .byte 0x4c,0x39,0xc3                       # cmp rbx, r8
    je .LBB0_86
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    jne .LBB0_23
.LBB0_86:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x57,0x01,0x00,0x00             # mov edx, 343
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB0_44
    jmp .LBB0_23
.LBB0_24:
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB0_44
.LBB0_87:
    .byte 0x41,0xb8,0xed,0x03,0x00,0x00        # mov r8d, 1005
    jmp .LBB0_41
.LBB0_88:
    .byte 0x41,0xb8,0xde,0x05,0x00,0x00        # mov r8d, 1502
    jmp .LBB0_41
.LBB0_89:
    .byte 0x41,0xb8,0x50,0x04,0x00,0x00        # mov r8d, 1104
    jmp .LBB0_41
.LBB0_90:
    .byte 0x41,0xb8,0x5b,0x04,0x00,0x00        # mov r8d, 1115
    jmp .LBB0_41
.LBB0_91:
    .byte 0x41,0xb8,0x09,0x07,0x00,0x00        # mov r8d, 1801
    jmp .LBB0_41
.LBB0_92:
    .byte 0x41,0xb8,0xdf,0x05,0x00,0x00        # mov r8d, 1503
    jmp .LBB0_41
.LBB0_93:
    .byte 0x41,0xb8,0xef,0x03,0x00,0x00        # mov r8d, 1007
    jmp .LBB0_41
.LBB0_94:
    .byte 0x41,0xb8,0x56,0x04,0x00,0x00        # mov r8d, 1110
    jmp .LBB0_41
.LBB0_95:
    .byte 0x41,0xb8,0x84,0x05,0x00,0x00        # mov r8d, 1412
    jmp .LBB0_41
.LBB0_96:
    .byte 0xff,0xc9                            # dec ecx
    .byte 0xe8 ; .long select_vis_index-.-4    # call select_vis_index
    jmp .LBB0_43
.LBB0_97:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long select_vis_index-.-4    # call select_vis_index
    jmp .LBB0_43
.LBB0_99:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 552]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
.LBB0_100:
    .byte 0x8b,0x05 ; .long g_app+1204-.-4     # mov eax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xf9,0x1f                       # sar ecx, 31
    .byte 0x09,0xc1                            # or ecx, eax
    .byte 0xff,0xc1                            # inc ecx
    .byte 0xe8 ; .long select_vis_index-.-4    # call select_vis_index
    jmp .LBB0_43
.LBB0_101:
    .byte 0x8b,0x05 ; .long g_app+1204-.-4     # mov eax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x8d,0x50,0xff                       # lea edx, [rax - 1]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x49,0xca                       # cmovns ecx, edx
    .byte 0xe8 ; .long select_vis_index-.-4    # call select_vis_index
    jmp .LBB0_43
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI0_0:
    .long .LBB0_55-.LJTI0_0
    .long .LBB0_70-.LJTI0_0
    .long .LBB0_96-.LJTI0_0
    .long .LBB0_97-.LJTI0_0
    .long .LBB0_55-.LJTI0_0
    .long .LBB0_55-.LJTI0_0
    .long .LBB0_70-.LJTI0_0
    .long .LBB0_70-.LJTI0_0
.LJTI0_1:
    .long .LBB0_61-.LJTI0_1
    .long .LBB0_61-.LJTI0_1
    .long .LBB0_96-.LJTI0_1
    .long .LBB0_97-.LJTI0_1
    .long .LBB0_101-.LJTI0_1
    .long .LBB0_61-.LJTI0_1
    .long .LBB0_100-.LJTI0_1
    .long .LBB0_61-.LJTI0_1
.LJTI0_2:
    .long .LBB0_68-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_80-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_76-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_58-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_87-.LJTI0_2
    .long .LBB0_90-.LJTI0_2
    .long .LBB0_78-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_71-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_79-.LJTI0_2
    .long .LBB0_75-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_77-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_73-.LJTI0_2
    .long .LBB0_88-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_94-.LJTI0_2
    .long .LBB0_74-.LJTI0_2
    .long .LBB0_89-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_93-.LJTI0_2
    .long .LBB0_92-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_95-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_68-.LJTI0_2
    .long .LBB0_91-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_44-.LJTI0_2
    .long .LBB0_72-.LJTI0_2
    .text
    .seh_endproc

# select_vis_index(idx)
    .def select_vis_index; .scl 3; .type 32; .endef
    .p2align 2
select_vis_index:
    .seh_proc select_vis_index
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB1_6
    .byte 0x8d,0x50,0xff                       # lea edx, [rax - 1]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x80,0x3d ; .long g_settings+824-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+824 (wrap_navigation)], 0
    .byte 0xbe,0x00,0x00,0x00,0x00             # mov esi, 0
    .byte 0x0f,0x45,0xf2                       # cmovne esi, edx
    .byte 0x44,0x0f,0x44,0xc2                  # cmove r8d, edx
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x49,0xf1                       # cmovns esi, ecx
    .byte 0x39,0xc6                            # cmp esi, eax
    .byte 0x41,0x0f,0x43,0xf0                  # cmovae esi, r8d
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long allow_selection-.-4     # call allow_selection
    .byte 0x84,0xc0                            # test al, al
    je .LBB1_6
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x4c,0x63,0x05 ; .long g_app+1200-.-4 # movsxd r8, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x89,0xf7                            # mov edi, esi
    .byte 0xc6,0x04,0x38,0x01                  # mov byte ptr [rax + rdi], 1
    .byte 0x89,0x35 ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], esi
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long ensure_vis_item_visible-.-4 # call ensure_vis_item_visible
    .byte 0x48,0x8b,0x15 ; .long g_app+1176-.-4 # mov rdx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0xb8                  # movsxd rax, dword ptr [rax + 4*rdi]
    .byte 0x48,0x69,0xc0,0x58,0x04,0x00,0x00   # imul rax, rax, 1112
    .byte 0x80,0xbc,0x02,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdx + rax + 1040], 0
    jne .LBB1_5
    .byte 0x48,0x01,0xc2                       # add rdx, rax
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_5
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
.LBB1_5:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x90                                 # nop
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long update_status_bar-.-4   # jmp update_status_bar
.LBB1_6:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# select_next_image(step)
    .def select_next_image; .scl 3; .type 32; .endef
    .p2align 2
select_next_image:
    .seh_proc select_next_image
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
    .seh_endprologue
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x9e,0xc2                       # setle dl
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    je .LBB2_1
.LBB2_5:
    .seh_startepilogue
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB2_1:
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x9f,0xc0                  # setg r8b
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0x0f,0x4e,0xd0                       # cmovle edx, eax
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x42,0xd1                       # cmovb edx, ecx
    .byte 0x47,0x8d,0x44,0x00,0xff             # lea r8d, [r8 + r8 - 1]
    .byte 0x44,0x0f,0xb6,0x0d ; .long g_settings+824-.-4 # movzx r9d, byte ptr [rip + g_settings+824 (wrap_navigation)]
    .byte 0x44,0x8d,0x50,0xff                  # lea r10d, [rax - 1]
    .byte 0x4c,0x8b,0x1d ; .long g_app+1176-.-4 # mov r11, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8b,0x3d ; .long g_app+1192-.-4 # mov rdi, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x89,0xd1                            # mov ecx, edx
.LBB2_3:  # inner loop
    .byte 0x44,0x01,0xc1                       # add ecx, r8d
    js .LBB2_4
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x40,0x0f,0x9c,0xc5                  # setl bpl
    .byte 0x0f,0x4d,0xce                       # cmovge ecx, esi
    .byte 0x44,0x08,0xcd                       # or bpl, r9b
    .byte 0x40,0xf6,0xc5,0x01                  # test bpl, 1
    jne .LBB2_7
    jmp .LBB2_5
.LBB2_4:
    .byte 0x44,0x89,0xd1                       # mov ecx, r10d
    .byte 0x45,0x84,0xc9                       # test r9b, r9b
    je .LBB2_5
.LBB2_7:
    .byte 0x41,0x89,0xce                       # mov r14d, ecx
    .byte 0x4e,0x63,0x34,0xb7                  # movsxd r14, dword ptr [rdi + 4*r14]
    .byte 0x4d,0x69,0xf6,0x58,0x04,0x00,0x00   # imul r14, r14, 1112
    .byte 0x43,0x80,0xbc,0x33,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r11 + r14 + 1040], 0
    je .LBB2_9
    .byte 0xff,0xc3                            # inc ebx
    .byte 0x39,0xd8                            # cmp eax, ebx
    jne .LBB2_3
    .byte 0x44,0x01,0xc2                       # add edx, r8d
    .byte 0x89,0xd1                            # mov ecx, edx
.LBB2_9:
    .seh_startepilogue
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xe9 ; .long select_vis_index-.-4    # jmp select_vis_index
    .seh_endproc

# machine_browser(hInst, hPrev, lpCmdLine, nCmdShow)
    .def machine_browser; .scl 2; .type 32; .endef
    .globl machine_browser
    .p2align 2
machine_browser:
    .seh_proc machine_browser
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
    .byte 0x48,0x81,0xec,0x98,0x09,0x00,0x00   # sub rsp, 2456
    .seh_stackalloc 2456
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x09,0x00,0x00 # movaps xmmword ptr [rsp + 2432], xmm6
    .seh_savexmm xmm6, 2432
    .seh_endprologue
    .byte 0x44,0x89,0xcf                       # mov edi, r9d
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x78,0x09,0x00,0x00 # mov qword ptr [rsp + 2424], rax
    .byte 0x48,0x8d,0x0d ; .long g_app-.-4     # lea rcx, [rip + g_app]
    .byte 0x41,0xb8,0xf8,0x3f,0x00,0x00        # mov r8d, 16376
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x1d ; .long g_app+8-.-4   # mov qword ptr [rip + g_app+8 (hInst)], rbx
    .byte 0xc7,0x05 ; .long g_app+1204-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+1204 (selected_vis)], -1
    .byte 0xc7,0x05 ; .long g_app+15084-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+15084 (ring_up)], -1
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_load-.-4      # call xsettings_load
    .byte 0x80,0x3d ; .long g_settings+860-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+860 (portable_mode)], 0
    jne .LBB3_2
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xe8 ; .long xsettings_installed_copy-.-4 # call xsettings_installed_copy
.LBB3_2:
    .byte 0x8b,0x0d ; .long g_settings-.-4     # mov ecx, dword ptr [rip + g_settings]
    .byte 0xe8 ; .long xtheme_init-.-4         # call xtheme_init
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x07,0x00,0x00 # lea r14, [rsp + 1904]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xc7,0x84,0x24,0x68,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1384], 0
    .byte 0xff,0x15 ; .long __imp_GetCommandLineW-.-4 # call qword ptr [rip + __imp_GetCommandLineW]
    .byte 0x48,0x8d,0x94,0x24,0x68,0x05,0x00,0x00 # lea rdx, [rsp + 1384]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_CommandLineToArgvW-.-4 # call qword ptr [rip + __imp_CommandLineToArgvW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_8
    .byte 0x83,0xbc,0x24,0x68,0x05,0x00,0x00,0x02 # cmp dword ptr [rsp + 1384], 2
    jl .LBB3_7
    .byte 0x48,0x8b,0x48,0x08                  # mov rcx, qword ptr [rax + 8]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB3_7
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB3_7
    .byte 0x48,0x8d,0x94,0x24,0x70,0x07,0x00,0x00 # lea rdx, [rsp + 1904]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
.LBB3_7:
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_LocalFree-.-4 # call qword ptr [rip + __imp_LocalFree]
.LBB3_11:
    .byte 0x80,0x3d ; .long g_settings+845-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+845 (allow_dual_instances)], 0
    je .LBB3_15
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    jmp .LBB3_13
.LBB3_15:
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_SingleInstance_fef31195-.-4 # lea r8, [rip + W_xImageMachine_SingleInstance_fef31195]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreateMutexW-.-4 # call qword ptr [rip + __imp_CreateMutexW]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x15 ; .long __imp_GetLastError-.-4 # call qword ptr [rip + __imp_GetLastError]
    .byte 0x3d,0xb7,0x00,0x00,0x00             # cmp eax, 183
    jne .LBB3_16
    .byte 0x48,0x8d,0x0d ; .long W_xImageMachineMainClass_3843f126-.-4 # lea rcx, [rip + W_xImageMachineMainClass_3843f126]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_FindWindowW-.-4 # call qword ptr [rip + __imp_FindWindowW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_27
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0xc7,0x84,0x24,0x60,0x03,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 864], 0
    .byte 0x48,0x8d,0x94,0x24,0x60,0x03,0x00,0x00 # lea rdx, [rsp + 864]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetWindowThreadProcessId-.-4 # call qword ptr [rip + __imp_GetWindowThreadProcessId]
    .byte 0x8b,0x8c,0x24,0x60,0x03,0x00,0x00   # mov ecx, dword ptr [rsp + 864]
    .byte 0x85,0xc9                            # test ecx, ecx
    je .LBB3_20
    .byte 0xff,0x15 ; .long __imp_AllowSetForegroundWindow-.-4 # call qword ptr [rip + __imp_AllowSetForegroundWindow]
.LBB3_20:
    .byte 0x66,0x83,0xbc,0x24,0x70,0x07,0x00,0x00,0x00 # cmp word ptr [rsp + 1904], 0
    je .LBB3_22
    .byte 0x48,0xc7,0x84,0x24,0x68,0x05,0x00,0x00,0x47,0x4d,0x49,0x58 # mov qword ptr [rsp + 1384], 1481198919
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x8d,0x04,0x45,0x02,0x00,0x00,0x00   # lea eax, [2*rax + 2]
    .byte 0x89,0x84,0x24,0x70,0x05,0x00,0x00   # mov dword ptr [rsp + 1392], eax
    .byte 0x4c,0x89,0xb4,0x24,0x78,0x05,0x00,0x00 # mov qword ptr [rsp + 1400], r14
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x05,0x00,0x00 # lea r9, [rsp + 1384]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x4a,0x00,0x00,0x00             # mov edx, 74
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    jne .LBB3_29
    jmp .LBB3_30
.LBB3_8:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB3_11
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    je .LBB3_11
    .byte 0x48,0x8d,0x94,0x24,0x70,0x07,0x00,0x00 # lea rdx, [rsp + 1904]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    jmp .LBB3_11
.LBB3_16:
    .byte 0x48,0x89,0x74,0x24,0x60             # mov qword ptr [rsp + 96], rsi
.LBB3_13:
    .byte 0x4c,0x8d,0xb4,0x24,0x68,0x05,0x00,0x00 # lea r14, [rsp + 1384]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long xsettings_get_data_dir-.-4 # call xsettings_get_data_dir
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xdb_init-.-4            # call xdb_init
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xui_canvas_register-.-4 # call xui_canvas_register
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xui_hist_register-.-4   # call xui_hist_register
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x18,0x01,0x00,0x00 # movups xmmword ptr [rsp + 280], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x48,0x01,0x00,0x00 # movups xmmword ptr [rsp + 328], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x38,0x01,0x00,0x00 # movups xmmword ptr [rsp + 312], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x28,0x01,0x00,0x00 # movups xmmword ptr [rsp + 296], xmm6
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x0b,0x00,0x00,0x00 # movabs rax, 47244640336
    .byte 0x48,0x89,0x84,0x24,0x08,0x01,0x00,0x00 # mov qword ptr [rsp + 264], rax
    .byte 0x48,0x8d,0x05 ; .long thumb_grid_proc-.-4 # lea rax, [rip + thumb_grid_proc]
    .byte 0x48,0x89,0x84,0x24,0x10,0x01,0x00,0x00 # mov qword ptr [rsp + 272], rax
    .byte 0x48,0x89,0x9c,0x24,0x20,0x01,0x00,0x00 # mov qword ptr [rsp + 288], rbx
    .byte 0x4c,0x8b,0x3d ; .long __imp_LoadCursorW-.-4 # mov r15, qword ptr [rip + __imp_LoadCursorW]
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x84,0x24,0x30,0x01,0x00,0x00 # mov qword ptr [rsp + 304], rax
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineThumbGridClass_009feb9c-.-4 # lea rax, [rip + W_xImageMachineThumbGridClass_009feb9c]
    .byte 0x48,0x89,0x84,0x24,0x48,0x01,0x00,0x00 # mov qword ptr [rsp + 328], rax
    .byte 0x4c,0x8b,0x25 ; .long __imp_RegisterClassExW-.-4 # mov r12, qword ptr [rip + __imp_RegisterClassExW]
    .byte 0x48,0x8d,0x8c,0x24,0x08,0x01,0x00,0x00 # lea rcx, [rsp + 264]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x0f,0x11,0xb4,0x24,0xc8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 200], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xf8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 248], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xe8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 232], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0xd8,0x00,0x00,0x00 # movups xmmword ptr [rsp + 216], xmm6
    .byte 0x48,0xb8,0x50,0x00,0x00,0x00,0x03,0x00,0x00,0x00 # movabs rax, 12884901968
    .byte 0x48,0x89,0x84,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rax
    .byte 0x48,0x8d,0x05 ; .long status_bar_proc-.-4 # lea rax, [rip + status_bar_proc]
    .byte 0x48,0x89,0x84,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rax
    .byte 0x48,0x89,0x9c,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rbx
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x84,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rax
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineStatusBarClass_88bffa48-.-4 # lea rax, [rip + W_xImageMachineStatusBarClass_88bffa48]
    .byte 0x48,0x89,0x84,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rax
    .byte 0x48,0x8d,0x8c,0x24,0xb8,0x00,0x00,0x00 # lea rcx, [rsp + 184]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetSystemMetrics-.-4 # mov r13, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0xb9,0x0c,0x00,0x00,0x00             # mov ecx, 12
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x0b,0x00,0x00,0x00             # mov ecx, 11
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0x8b,0x35 ; .long __imp_LoadImageW-.-4 # mov rsi, qword ptr [rip + __imp_LoadImageW]
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0xb9,0x32,0x00,0x00,0x00             # mov ecx, 50
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x31,0x00,0x00,0x00             # mov ecx, 49
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x11,0x74,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x88,0x00,0x00,0x00 # movups xmmword ptr [rsp + 136], xmm6
    .byte 0x0f,0x11,0xb4,0x24,0x98,0x00,0x00,0x00 # movups xmmword ptr [rsp + 152], xmm6
    .byte 0x48,0xc7,0x84,0x24,0xa8,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 168], 0
    .byte 0x48,0xc7,0x44,0x24,0x68,0x50,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 80
    .byte 0x48,0x8d,0x0d ; .long main_wndproc-.-4 # lea rcx, [rip + main_wndproc]
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0x48,0x89,0x9c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rbx
    .byte 0x4c,0x89,0xb4,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], r14
    .byte 0x48,0x89,0x84,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rax
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x84,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rax
    .byte 0x48,0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x64,0x00,0x00,0x00 # mov qword ptr [rsp + 160], 100
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineMainClass_3843f126-.-4 # lea rax, [rip + W_xImageMachineMainClass_3843f126]
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x2d ; .long g_settings+16436-.-4 # mov ebp, dword ptr [rip + g_settings+16436 (win_w)]
    .byte 0x81,0xfd,0xe0,0x01,0x00,0x00        # cmp ebp, 480
    .byte 0x0f,0x9d,0xc0                       # setge al
    .byte 0x22,0x05 ; .long g_settings+16424-.-4 # and al, byte ptr [rip + g_settings+16424 (has_win_placement)]
    .byte 0x44,0x8b,0x35 ; .long g_settings+16440-.-4 # mov r14d, dword ptr [rip + g_settings+16440 (win_h)]
    .byte 0x41,0x81,0xfe,0x68,0x01,0x00,0x00   # cmp r14d, 360
    .byte 0x0f,0x9d,0xc1                       # setge cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB3_14
    .byte 0x8b,0x05 ; .long g_settings+16428-.-4 # mov eax, dword ptr [rip + g_settings+16428 (win_x)]
    .byte 0x89,0x84,0x24,0x60,0x03,0x00,0x00   # mov dword ptr [rsp + 864], eax
    .byte 0x8b,0x0d ; .long g_settings+16432-.-4 # mov ecx, dword ptr [rip + g_settings+16432 (win_y)]
    .byte 0x89,0x8c,0x24,0x64,0x03,0x00,0x00   # mov dword ptr [rsp + 868], ecx
    .byte 0x01,0xe8                            # add eax, ebp
    .byte 0x89,0x84,0x24,0x68,0x03,0x00,0x00   # mov dword ptr [rsp + 872], eax
    .byte 0x44,0x01,0xf1                       # add ecx, r14d
    .byte 0x89,0x8c,0x24,0x6c,0x03,0x00,0x00   # mov dword ptr [rsp + 876], ecx
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_MonitorFromRect-.-4 # call qword ptr [rip + __imp_MonitorFromRect]
    .byte 0xb9,0x00,0x00,0x00,0x80             # mov ecx, -2147483648
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB3_33
    .byte 0x8b,0x0d ; .long g_settings+16428-.-4 # mov ecx, dword ptr [rip + g_settings+16428 (win_x)]
    .byte 0x8b,0x15 ; .long g_settings+16432-.-4 # mov edx, dword ptr [rip + g_settings+16432 (win_y)]
.LBB3_33:
    .byte 0x80,0x3d ; .long g_settings+16444-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+16444 (win_maximized)], 0
    .byte 0xb8,0x03,0x00,0x00,0x00             # mov eax, 3
    .byte 0x0f,0x45,0xf8                       # cmovne edi, eax
    jmp .LBB3_34
.LBB3_14:
    .byte 0x41,0xbe,0x48,0x03,0x00,0x00        # mov r14d, 840
    .byte 0xbd,0x3c,0x05,0x00,0x00             # mov ebp, 1340
    .byte 0xb9,0x00,0x00,0x00,0x80             # mov ecx, -2147483648
    .byte 0xba,0x00,0x00,0x00,0x80             # mov edx, -2147483648
.LBB3_34:
    .byte 0x48,0x8b,0x74,0x24,0x60             # mov rsi, qword ptr [rsp + 96]
    .byte 0x48,0x89,0x5c,0x24,0x50             # mov qword ptr [rsp + 80], rbx
    .byte 0x0f,0x11,0x74,0x24,0x40             # movups xmmword ptr [rsp + 64], xmm6
    .byte 0x44,0x89,0x74,0x24,0x38             # mov dword ptr [rsp + 56], r14d
    .byte 0x89,0x6c,0x24,0x30                  # mov dword ptr [rsp + 48], ebp
    .byte 0x89,0x54,0x24,0x28                  # mov dword ptr [rsp + 40], edx
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineMainClass_3843f126-.-4 # lea rdx, [rip + W_xImageMachineMainClass_3843f126]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0xcf,0x02        # mov r9d, 47120384
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x89,0x3d ; .long g_app+16368-.-4    # mov dword ptr [rip + g_app+16368 (pending_show_cmd)], edi
    .byte 0x4c,0x8d,0xb4,0x24,0x60,0x03,0x00,0x00 # lea r14, [rsp + 864]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x01,0x00,0x00 # lea rcx, [rsp + 344]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x0d ; .long g_settings+294-.-4 # lea rcx, [rip + g_settings+294 (last_folder)]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x66,0x83,0xbc,0x24,0x70,0x07,0x00,0x00,0x00 # cmp word ptr [rsp + 1904], 0
    je .LBB3_39
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x07,0x00,0x00 # lea rcx, [rsp + 1904]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB3_39
    .byte 0xa8,0x10                            # test al, 16
    jne .LBB3_37
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x01,0x00,0x00 # lea rcx, [rsp + 344]
    .byte 0x4c,0x8d,0xbc,0x24,0x70,0x07,0x00,0x00 # lea r15, [rsp + 1904]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x94,0x24,0x60,0x03,0x00,0x00 # lea rdx, [rsp + 864]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
.LBB3_39:
    .byte 0x66,0x83,0xbc,0x24,0x60,0x03,0x00,0x00,0x00 # cmp word ptr [rsp + 864], 0
    je .LBB3_41
.LBB3_40:
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    jne .LBB3_45
    jmp .LBB3_41
.LBB3_37:
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0x4c,0x8d,0x84,0x24,0x70,0x07,0x00,0x00 # lea r8, [rsp + 1904]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x66,0x83,0xbc,0x24,0x60,0x03,0x00,0x00,0x00 # cmp word ptr [rsp + 864], 0
    jne .LBB3_40
.LBB3_41:
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x27,0x00,0x00,0x00             # mov edx, 39
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB3_43
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    jne .LBB3_45
.LBB3_43:
    .byte 0x4c,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], r14
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x28,0x00,0x00,0x00             # mov edx, 40
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB3_44
.LBB3_45:
    .byte 0x66,0x83,0xbc,0x24,0x58,0x01,0x00,0x00,0x00 # cmp word ptr [rsp + 344], 0
    je .LBB3_47
.LBB3_46:
    .byte 0x48,0x8d,0x0d ; .long g_app+15848-.-4 # lea rcx, [rip + g_app+15848 (pending_open_path)]
    .byte 0x4c,0x8d,0x84,0x24,0x58,0x01,0x00,0x00 # lea r8, [rsp + 344]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x11,0x80,0x00,0x00             # mov edx, 32785
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    jmp .LBB3_48
.LBB3_44:
    .byte 0x4c,0x8d,0x05 ; .long W_C_4f07e6f9-.-4 # lea r8, [rip + W_C_4f07e6f9]
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x66,0x83,0xbc,0x24,0x58,0x01,0x00,0x00,0x00 # cmp word ptr [rsp + 344], 0
    jne .LBB3_46
.LBB3_47:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
    .byte 0x48,0x8d,0x8c,0x24,0x60,0x03,0x00,0x00 # lea rcx, [rsp + 864]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB3_48:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long maybe_start_auto_update_check-.-4 # call maybe_start_auto_update_check
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long machine_dispatch-.-4    # call machine_dispatch
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_50
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB3_50:
    .byte 0xe8 ; .long xtheme_cleanup-.-4      # call xtheme_cleanup
    .byte 0xe8 ; .long xdb_shutdown-.-4        # call xdb_shutdown
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB3_52
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    jmp .LBB3_52
.LBB3_27:
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_is_already_running_d220d71a-.-4 # lea rdx, [rip + W_xImageMachine_is_already_running_d220d71a]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB3_30
.LBB3_29:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB3_30:
    .byte 0xe8 ; .long xtheme_cleanup-.-4      # call xtheme_cleanup
    .byte 0x31,0xff                            # xor edi, edi
.LBB3_52:
    .byte 0x48,0x8b,0x84,0x24,0x78,0x09,0x00,0x00 # mov rax, qword ptr [rsp + 2424]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB3_54
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x0f,0x28,0xb4,0x24,0x80,0x09,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 2432]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x98,0x09,0x00,0x00   # add rsp, 2456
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
.LBB3_22:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB3_23
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsIconic-.-4 # call qword ptr [rip + __imp_IsIconic]
    .byte 0xba,0x09,0x00,0x00,0x00             # mov edx, 9
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB3_25
    jmp .LBB3_26
.LBB3_23:
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
.LBB3_25:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
.LBB3_26:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    jne .LBB3_29
    jmp .LBB3_30
.LBB3_54:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x09,0x00,0x00 # mov rcx, qword ptr [rsp + 2424]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# thumb_grid_proc(hwnd, msg, wp, lp)
    .def thumb_grid_proc; .scl 3; .type 32; .endef
    .globl __xmm@00000000000000000000000600000006

    .section .rdata,"dr",discard,__xmm@00000000000000000000000600000006
    .p2align 4, 0x0
__xmm@00000000000000000000000600000006:
    .long 6                               # 0x6
    .long 6                               # 0x6
    .zero 4
    .zero 4
    .globl __xmm@0000000000000000fffffffcfffffffc

    .section .rdata,"dr",discard,__xmm@0000000000000000fffffffcfffffffc
    .p2align 4, 0x0
__xmm@0000000000000000fffffffcfffffffc:
    .long 4294967292                      # 0xfffffffc
    .long 4294967292                      # 0xfffffffc
    .zero 4
    .zero 4
    .globl __xmm@0000000000000000fffffffafffffffa

    .section .rdata,"dr",discard,__xmm@0000000000000000fffffffafffffffa
    .p2align 4, 0x0
__xmm@0000000000000000fffffffafffffffa:
    .long 4294967290                      # 0xfffffffa
    .long 4294967290                      # 0xfffffffa
    .zero 4
    .zero 4
    .globl __xmm@3fe00000000000003fe0000000000000

    .section .rdata,"dr",discard,__xmm@3fe00000000000003fe0000000000000
    .p2align 4, 0x0
__xmm@3fe00000000000003fe0000000000000:
    .quad 0x3fe0000000000000              # double 0.5
    .quad 0x3fe0000000000000              # double 0.5
    .globl __xmm@00000016000000160000000800000008

    .section .rdata,"dr",discard,__xmm@00000016000000160000000800000008
    .p2align 4, 0x0
__xmm@00000016000000160000000800000008:
    .long 8                               # 0x8
    .long 8                               # 0x8
    .long 22                              # 0x16
    .long 22                              # 0x16
    .globl __xmm@fffffffefffffffefffffff0ffffffd4

    .section .rdata,"dr",discard,__xmm@fffffffefffffffefffffff0ffffffd4
    .p2align 4, 0x0
__xmm@fffffffefffffffefffffff0ffffffd4:
    .long 4294967252                      # 0xffffffd4
    .long 4294967280                      # 0xfffffff0
    .long 4294967294                      # 0xfffffffe
    .long 4294967294                      # 0xfffffffe
    .globl __xmm@00000000000000000000000700000002

    .section .rdata,"dr",discard,__xmm@00000000000000000000000700000002
    .p2align 4, 0x0
__xmm@00000000000000000000000700000002:
    .long 2                               # 0x2
    .long 7                               # 0x7
    .zero 4
    .zero 4
    .globl __real@3eb0000000000000

    .section .rdata,"dr",discard,__real@3eb0000000000000
    .p2align 3, 0x0
__real@3eb0000000000000:
    .quad 0x3eb0000000000000              # double 9.5367431640625E-7
    .globl __real@3f50000000000000

    .section .rdata,"dr",discard,__real@3f50000000000000
    .p2align 3, 0x0
__real@3f50000000000000:
    .quad 0x3f50000000000000              # double 9.765625E-4
    .globl __xmm@0000000000000000fffffffefffffffc

    .section .rdata,"dr",discard,__xmm@0000000000000000fffffffefffffffc
    .p2align 4, 0x0
__xmm@0000000000000000fffffffefffffffc:
    .long 4294967292                      # 0xfffffffc
    .long 4294967294                      # 0xfffffffe
    .zero 4
    .zero 4
    .text
    .p2align 2
thumb_grid_proc:
    .seh_proc thumb_grid_proc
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
    .byte 0xb8,0xb8,0x1a,0x00,0x00             # mov eax, 6840
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 6840
    .byte 0x66,0x44,0x0f,0x29,0xbc,0x24,0xa0,0x1a,0x00,0x00 # movapd xmmword ptr [rsp + 6816], xmm15
    .seh_savexmm xmm15, 6816
    .byte 0x66,0x44,0x0f,0x7f,0xb4,0x24,0x90,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6800], xmm14
    .seh_savexmm xmm14, 6800
    .byte 0x66,0x44,0x0f,0x7f,0xac,0x24,0x80,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6784], xmm13
    .seh_savexmm xmm13, 6784
    .byte 0x44,0x0f,0x29,0xa4,0x24,0x70,0x1a,0x00,0x00 # movaps xmmword ptr [rsp + 6768], xmm12
    .seh_savexmm xmm12, 6768
    .byte 0x66,0x44,0x0f,0x7f,0x9c,0x24,0x60,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6752], xmm11
    .seh_savexmm xmm11, 6752
    .byte 0x66,0x44,0x0f,0x29,0x94,0x24,0x50,0x1a,0x00,0x00 # movapd xmmword ptr [rsp + 6736], xmm10
    .seh_savexmm xmm10, 6736
    .byte 0x66,0x44,0x0f,0x7f,0x8c,0x24,0x40,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6720], xmm9
    .seh_savexmm xmm9, 6720
    .byte 0x66,0x44,0x0f,0x7f,0x84,0x24,0x30,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6704], xmm8
    .seh_savexmm xmm8, 6704
    .byte 0x66,0x0f,0x7f,0xbc,0x24,0x20,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6688], xmm7
    .seh_savexmm xmm7, 6688
    .byte 0x66,0x0f,0x7f,0xb4,0x24,0x10,0x1a,0x00,0x00 # movdqa xmmword ptr [rsp + 6672], xmm6
    .seh_savexmm xmm6, 6672
    .seh_endprologue
    # kill: def $edx killed $edx def $rdx
    .byte 0x49,0x89,0xcd                       # mov r13, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x08,0x1a,0x00,0x00 # mov qword ptr [rsp + 6664], rax
    .byte 0x81,0xfa,0x14,0x01,0x00,0x00        # cmp edx, 276
    jle .LBB4_15
    .byte 0x8d,0x82,0xff,0xfd,0xff,0xff        # lea eax, [rdx - 513]
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    ja .LBB4_21
    .byte 0x48,0x8d,0x0d ; .long .LJTI4_0-.-4  # lea rcx, [rip + .LJTI4_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB4_3:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x01,0x00,0x00 # lea rdx, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x49,0x89,0xf3                       # mov r11, rsi
    .byte 0x44,0x8b,0x0d ; .long g_settings+280-.-4 # mov r9d, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x45,0x8d,0x41,0x18                  # lea r8d, [r9 + 24]
    .byte 0x8b,0x84,0x24,0xc8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 456]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf8                       # idiv r8d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
    .byte 0x44,0x0f,0x4d,0xd0                  # cmovge r10d, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x41,0x83,0xfb,0x08             # cmp r11w, 8
    jl .LBB4_215
    .byte 0x44,0x89,0xd9                       # mov ecx, r11d
    .byte 0xc1,0xf9,0x10                       # sar ecx, 16
    .byte 0x8b,0x15 ; .long g_app+1216-.-4     # mov edx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x83,0xc1,0xf8                       # add ecx, -8
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB4_215
    .byte 0x41,0x0f,0xbf,0xc3                  # movsx eax, r11w
    .byte 0x83,0xc0,0xf8                       # add eax, -8
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf8                       # idiv r8d
    .byte 0x44,0x39,0xd0                       # cmp eax, r10d
    jge .LBB4_214
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x41,0x89,0xd3                       # mov r11d, edx
    .byte 0x41,0x83,0xc1,0x2c                  # add r9d, 44
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x41,0x0f,0xaf,0xfa                  # imul edi, r10d
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x44,0x01,0xc7                       # add edi, r8d
    js .LBB4_215
    .byte 0x3b,0x3d ; .long g_app+1200-.-4     # cmp edi, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB4_215
    .byte 0x41,0x83,0xc3,0xf6                  # add r11d, -10
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0xfe                            # mov esi, edi
    .byte 0x48,0x63,0x04,0xb0                  # movsxd rax, dword ptr [rax + 4*rsi]
    .byte 0x48,0x69,0xd8,0x58,0x04,0x00,0x00   # imul rbx, rax, 1112
    .byte 0x48,0x03,0x1d ; .long g_app+1176-.-4 # add rbx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x41,0x83,0xfb,0x12                  # cmp r11d, 18
    ja .LBB4_11
    .byte 0x83,0xc2,0xf6                       # add edx, -10
    .byte 0x83,0xfa,0x12                       # cmp edx, 18
    ja .LBB4_11
    .byte 0x80,0xbb,0x10,0x04,0x00,0x00,0x00   # cmp byte ptr [rbx + 1040], 0
    je .LBB4_230
.LBB4_11:
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0xe8 ; .long allow_selection-.-4     # call allow_selection
    .byte 0x84,0xc0                            # test al, al
    je .LBB4_214
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetKeyState-.-4 # mov r14, qword ptr [rip + __imp_GetKeyState]
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x66,0x85,0xed                       # test bp, bp
    js .LBB4_234
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB4_238
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x4c,0x63,0x05 ; .long g_app+1200-.-4 # movsxd r8, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    jmp .LBB4_241
.LBB4_15:
    .byte 0x83,0xfa,0x0f                       # cmp edx, 15
    je .LBB4_27
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x83,0xfa,0x14                       # cmp edx, 20
    je .LBB4_215
    .byte 0x81,0xfa,0x13,0x01,0x00,0x00        # cmp edx, 275
    jne .LBB4_25
    .byte 0x49,0x83,0xf8,0x58                  # cmp r8, 88
    jne .LBB4_25
    .byte 0x80,0x3d ; .long g_app+15065-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15065 (thumb_repaint_dirty)], 1
    jne .LBB4_88
    .byte 0xc6,0x05 ; .long g_app+15065-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15065 (thumb_repaint_dirty)], 0
    jmp .LBB4_95
.LBB4_21:
    .byte 0x81,0xfa,0x15,0x01,0x00,0x00        # cmp edx, 277
    je .LBB4_57
    .byte 0x81,0xfa,0x10,0x80,0x00,0x00        # cmp edx, 32784
    jne .LBB4_25
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x87,0x05 ; .long g_app+15060-.-4    # xchg dword ptr [rip + g_app+15060 (thumb_repaint_pending)], eax
    .byte 0x80,0x3d ; .long g_app+15064-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+15064 (thumb_repaint_timer_active)], 0
    je .LBB4_87
    .byte 0xc6,0x05 ; .long g_app+15065-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+15065 (thumb_repaint_dirty)], 1
    jmp .LBB4_214
.LBB4_25:
    .byte 0x48,0x8b,0x84,0x24,0x08,0x1a,0x00,0x00 # mov rax, qword ptr [rsp + 6664]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB4_255
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    # kill: def $edx killed $edx killed $rdx
    .byte 0x0f,0x28,0xb4,0x24,0x10,0x1a,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 6672]
    .byte 0x0f,0x28,0xbc,0x24,0x20,0x1a,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 6688]
    .byte 0x44,0x0f,0x28,0x84,0x24,0x30,0x1a,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 6704]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0x40,0x1a,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 6720]
    .byte 0x44,0x0f,0x28,0x94,0x24,0x50,0x1a,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 6736]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0x60,0x1a,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 6752]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0x70,0x1a,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 6768]
    .byte 0x44,0x0f,0x28,0xac,0x24,0x80,0x1a,0x00,0x00 # movaps xmm13, xmmword ptr [rsp + 6784]
    .byte 0x44,0x0f,0x28,0xb4,0x24,0x90,0x1a,0x00,0x00 # movaps xmm14, xmmword ptr [rsp + 6800]
    .byte 0x44,0x0f,0x28,0xbc,0x24,0xa0,0x1a,0x00,0x00 # movaps xmm15, xmmword ptr [rsp + 6816]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x1a,0x00,0x00   # add rsp, 6840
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
.LBB4_27:
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x19,0x00,0x00 # lea rdx, [rsp + 6592]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x94,0x24,0x00,0x01,0x00,0x00 # lea rdx, [rsp + 256]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0xbc,0x24,0x08,0x01,0x00,0x00   # mov edi, dword ptr [rsp + 264]
    .byte 0x8b,0xac,0x24,0x0c,0x01,0x00,0x00   # mov ebp, dword ptr [rsp + 268]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x0f,0x9e,0xc1                       # setle cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB4_60
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x19,0x00,0x00 # lea rdx, [rsp + 6592]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    jmp .LBB4_213
.LBB4_29:
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x01,0x00,0x00 # lea rdx, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x8b,0x0d ; .long g_settings+280-.-4 # mov r9d, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x45,0x8d,0x59,0x18                  # lea r11d, [r9 + 24]
    .byte 0x8b,0x84,0x24,0xc8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 456]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfb                       # idiv r11d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
    .byte 0x44,0x0f,0x4d,0xd0                  # cmovge r10d, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x83,0xf9,0x08                  # cmp cx, 8
    jl .LBB4_215
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0xc1,0xfa,0x10                       # sar edx, 16
    .byte 0x44,0x8b,0x05 ; .long g_app+1216-.-4 # mov r8d, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0x83,0xc0,0xf8                  # add r8d, -8
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB4_215
    .byte 0x81,0xe1,0xff,0x7f,0x00,0x00        # and ecx, 32767
    .byte 0x83,0xc1,0xf8                       # add ecx, -8
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfb                       # idiv r11d
    .byte 0x44,0x39,0xd0                       # cmp eax, r10d
    jge .LBB4_214
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x41,0x83,0xc1,0x2c                  # add r9d, 44
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x41,0x0f,0xaf,0xfa                  # imul edi, r10d
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x01,0xcf                            # add edi, ecx
    js .LBB4_215
    .byte 0x3b,0x3d ; .long g_app+1200-.-4     # cmp edi, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB4_215
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0xfe                            # mov esi, edi
    .byte 0x48,0x63,0x0c,0xb1                  # movsxd rcx, dword ptr [rcx + 4*rsi]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x80,0xbc,0x08,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rax + rcx + 1040], 0
    jne .LBB4_214
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0xe8 ; .long allow_selection-.-4     # call allow_selection
    .byte 0x84,0xc0                            # test al, al
    je .LBB4_214
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x80,0x3c,0x31,0x00                  # cmp byte ptr [rcx + rsi], 0
    jne .LBB4_38
    .byte 0x4c,0x63,0x05 ; .long g_app+1200-.-4 # movsxd r8, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xc6,0x04,0x30,0x01                  # mov byte ptr [rax + rsi], 1
.LBB4_38:
    .byte 0x89,0x3d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], edi
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0xb0                  # movsxd rax, dword ptr [rax + 4*rsi]
    .byte 0x48,0x69,0xd0,0x58,0x04,0x00,0x00   # imul rdx, rax, 1112
    .byte 0x48,0x03,0x15 ; .long g_app+1176-.-4 # add rdx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB4_40
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
.LBB4_40:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0xff,0x15 ; .long __imp_CreatePopupMenu-.-4 # call qword ptr [rip + __imp_CreatePopupMenu]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Open_in_Full_Screen_Enter_b74df12a-.-4 # lea r9, [rip + W_Open_in_Full_Screen_Enter_b74df12a]
    .byte 0x48,0x8b,0x3d ; .long __imp_AppendMenuW-.-4 # mov rdi, qword ptr [rip + __imp_AppendMenuW]
    .byte 0x41,0xb8,0x79,0x05,0x00,0x00        # mov r8d, 1401
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Compare_Selected_up_to_4_7a6442cb-.-4 # lea r9, [rip + W_Compare_Selected_up_to_4_7a6442cb]
    .byte 0x41,0xb8,0xdd,0x05,0x00,0x00        # mov r8d, 1501
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Start_Slideshow_c5dc927a-.-4 # lea r9, [rip + W_Start_Slideshow_c5dc927a]
    .byte 0x41,0xb8,0xde,0x05,0x00,0x00        # mov r8d, 1502
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_Image_Ctrl_C_9f831ca0-.-4 # lea r9, [rip + W_Copy_Image_Ctrl_C_9f831ca0]
    .byte 0x41,0xb8,0x5d,0x04,0x00,0x00        # mov r8d, 1117
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_File_Ctrl_Shift_C_3f036411-.-4 # lea r9, [rip + W_Copy_File_Ctrl_Shift_C_3f036411]
    .byte 0x41,0xb8,0x5e,0x04,0x00,0x00        # mov r8d, 1118
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_File_Path_49ed6c05-.-4 # lea r9, [rip + W_Copy_File_Path_49ed6c05]
    .byte 0x41,0xb8,0x5f,0x04,0x00,0x00        # mov r8d, 1119
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Tag_Untag_Selected_a0cb2570-.-4 # lea r9, [rip + W_Tag_Untag_Selected_a0cb2570]
    .byte 0x41,0xb8,0x85,0x05,0x00,0x00        # mov r8d, 1413
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Rate_5_Stars_2ebf5287-.-4 # lea r9, [rip + W_Rate_5_Stars_2ebf5287]
    .byte 0x41,0xb8,0x91,0x05,0x00,0x00        # mov r8d, 1425
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Clear_Rating_fcaf0a39-.-4 # lea r9, [rip + W_Clear_Rating_fcaf0a39]
    .byte 0x41,0xb8,0x8c,0x05,0x00,0x00        # mov r8d, 1420
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Rotate_Left_90_b5a3f529-.-4 # lea r9, [rip + W_Rotate_Left_90_b5a3f529]
    .byte 0x41,0xb8,0x52,0x04,0x00,0x00        # mov r8d, 1106
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Rotate_Right_90_f64bf803-.-4 # lea r9, [rip + W_Rotate_Right_90_f64bf803]
    .byte 0x41,0xb8,0x53,0x04,0x00,0x00        # mov r8d, 1107
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Crop_Board_256ef76a-.-4 # lea r9, [rip + W_Crop_Board_256ef76a]
    .byte 0x41,0xb8,0x50,0x04,0x00,0x00        # mov r8d, 1104
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Draw_Board_8140ec3a-.-4 # lea r9, [rip + W_Draw_Board_8140ec3a]
    .byte 0x41,0xb8,0x51,0x04,0x00,0x00        # mov r8d, 1105
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Batch_Convert_Rename_25d960b2-.-4 # lea r9, [rip + W_Batch_Convert_Rename_25d960b2]
    .byte 0x41,0xb8,0xdf,0x05,0x00,0x00        # mov r8d, 1503
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Edit_with_External_Program_E_a123662b-.-4 # lea r9, [rip + W_Edit_with_External_Program_E_a123662b]
    .byte 0x41,0xb8,0x5c,0x04,0x00,0x00        # mov r8d, 1116
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Copy_to_Folder_71afaee9-.-4 # lea r9, [rip + W_Copy_to_Folder_71afaee9]
    .byte 0x41,0xb8,0xed,0x03,0x00,0x00        # mov r8d, 1005
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Move_to_Folder_16a2e7a7-.-4 # lea r9, [rip + W_Move_to_Folder_16a2e7a7]
    .byte 0x41,0xb8,0xee,0x03,0x00,0x00        # mov r8d, 1006
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Rename_e614475d-.-4 # lea r9, [rip + W_Rename_e614475d]
    .byte 0x41,0xb8,0xef,0x03,0x00,0x00        # mov r8d, 1007
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Delete_92e9fb98-.-4 # lea r9, [rip + W_Delete_92e9fb98]
    .byte 0x41,0xb8,0xf0,0x03,0x00,0x00        # mov r8d, 1008
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x00,0x08,0x00,0x00             # mov edx, 2048
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Contact_Sheet_6bc95216-.-4 # lea r9, [rip + W_Contact_Sheet_6bc95216]
    .byte 0x41,0xb8,0x41,0x06,0x00,0x00        # mov r8d, 1601
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Photo_Montage_Wallpaper_Anywhere_a7ca0dc4-.-4 # lea r9, [rip + W_Photo_Montage_Wallpaper_Anywhere_a7ca0dc4]
    .byte 0x41,0xb8,0x42,0x06,0x00,0x00        # mov r8d, 1602
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Set_as_Desktop_Wallpaper_4136a3d8-.-4 # lea r9, [rip + W_Set_as_Desktop_Wallpaper_4136a3d8]
    .byte 0x41,0xb8,0x43,0x06,0x00,0x00        # mov r8d, 1603
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x8d,0x0d ; .long W_Open_in_Explorer_W_f5209ab6-.-4 # lea r9, [rip + W_Open_in_Explorer_W_f5209ab6]
    .byte 0x41,0xb8,0xf4,0x03,0x00,0x00        # mov r8d, 1012
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x01,0x00,0x00 # lea rcx, [rsp + 448]
    .byte 0xff,0x15 ; .long __imp_GetCursorPos-.-4 # call qword ptr [rip + __imp_GetCursorPos]
    .byte 0x48,0x8b,0x05 ; .long g_app-.-4     # mov rax, qword ptr [rip + g_app]
    .byte 0x44,0x8b,0x84,0x24,0xc0,0x01,0x00,0x00 # mov r8d, dword ptr [rsp + 448]
    .byte 0x44,0x8b,0x8c,0x24,0xc4,0x01,0x00,0x00 # mov r9d, dword ptr [rsp + 452]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_TrackPopupMenu-.-4 # call qword ptr [rip + __imp_TrackPopupMenu]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyMenu-.-4 # call qword ptr [rip + __imp_DestroyMenu]
    jmp .LBB4_214
.LBB4_41:
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x01,0x00,0x00 # lea rdx, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x8b,0x15 ; .long g_settings+280-.-4 # mov r10d, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x45,0x8d,0x4a,0x18                  # lea r9d, [r10 + 24]
    .byte 0x8b,0x84,0x24,0xc8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 456]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xbb,0x01,0x00,0x00,0x00        # mov r11d, 1
    .byte 0x44,0x0f,0x4d,0xd8                  # cmovge r11d, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x83,0xf9,0x08                  # cmp cx, 8
    jl .LBB4_215
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0xc1,0xfa,0x10                       # sar edx, 16
    .byte 0x44,0x8b,0x05 ; .long g_app+1216-.-4 # mov r8d, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x41,0x01,0xd0                       # add r8d, edx
    .byte 0x41,0x83,0xc0,0xf8                  # add r8d, -8
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB4_215
    .byte 0x81,0xe1,0xff,0x7f,0x00,0x00        # and ecx, 32767
    .byte 0x83,0xc1,0xf8                       # add ecx, -8
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x44,0x39,0xd8                       # cmp eax, r11d
    jge .LBB4_214
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0x83,0xc2,0x2c                  # add r10d, 44
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfa                       # idiv r10d
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x41,0x0f,0xaf,0xd3                  # imul edx, r11d
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x44,0x01,0xca                       # add edx, r9d
    js .LBB4_215
    .byte 0x3b,0x15 ; .long g_app+1200-.-4     # cmp edx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB4_215
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0xd2                            # mov edx, edx
    .byte 0x48,0x63,0x04,0x90                  # movsxd rax, dword ptr [rax + 4*rdx]
    .byte 0x48,0x69,0xc0,0x58,0x04,0x00,0x00   # imul rax, rax, 1112
    .byte 0x80,0xbc,0x01,0x10,0x04,0x00,0x00,0x01 # cmp byte ptr [rcx + rax + 1040], 1
    jne .LBB4_48
    .byte 0x48,0x01,0xc1                       # add rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    jmp .LBB4_214
.LBB4_48:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x41,0xb8,0x79,0x05,0x00,0x00        # mov r8d, 1401
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB4_214
.LBB4_49:
    .byte 0x83,0x3d ; .long thumb_grid_proc.drag_idx-.-5 ; .byte 0x00 # cmp dword ptr [rip + thumb_grid_proc.drag_idx], 0
    js .LBB4_214
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x01,0x00,0x00 # lea rdx, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x44,0x8b,0x0d ; .long g_settings+280-.-4 # mov r9d, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x45,0x8d,0x59,0x18                  # lea r11d, [r9 + 24]
    .byte 0x8b,0x84,0x24,0xc8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 456]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfb                       # idiv r11d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
    .byte 0x44,0x0f,0x4d,0xd0                  # cmovge r10d, eax
    .byte 0x66,0x83,0xf9,0x08                  # cmp cx, 8
    jl .LBB4_55
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0xc1,0xf8,0x10                       # sar eax, 16
    .byte 0x8b,0x15 ; .long g_app+1216-.-4     # mov edx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x44,0x8d,0x04,0x10                  # lea r8d, [rax + rdx]
    .byte 0x41,0x83,0xc0,0xf8                  # add r8d, -8
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB4_55
    .byte 0x81,0xe1,0xff,0x7f,0x00,0x00        # and ecx, 32767
    .byte 0x83,0xc1,0xf8                       # add ecx, -8
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfb                       # idiv r11d
    .byte 0x44,0x39,0xd0                       # cmp eax, r10d
    jge .LBB4_55
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x41,0x83,0xc1,0x2c                  # add r9d, 44
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf9                       # idiv r9d
    .byte 0x41,0x0f,0xaf,0xc2                  # imul eax, r10d
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x0f,0x99,0xc1                       # setns cl
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x39,0xd0                            # cmp eax, edx
    .byte 0x41,0x0f,0x9c,0xc0                  # setl r8b
    .byte 0x41,0x20,0xc8                       # and r8b, cl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB4_55
    .byte 0x48,0x63,0x0d ; .long thumb_grid_proc.drag_idx-.-4 # movsxd rcx, dword ptr [rip + thumb_grid_proc.drag_idx]
    .byte 0x39,0xc8                            # cmp eax, ecx
    jne .LBB4_220
.LBB4_55:
    .byte 0xc7,0x05 ; .long thumb_grid_proc.drag_idx-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + thumb_grid_proc.drag_idx], -1
    jmp .LBB4_214
.LBB4_56:
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0xc1,0xe8,0x10                       # shr eax, 16
    .byte 0x41,0xc1,0xe8,0x1f                  # shr r8d, 31
    .byte 0x41,0x01,0xc0                       # add r8d, eax
    .byte 0x41,0x0f,0xbf,0xc0                  # movsx eax, r8w
    .byte 0xd1,0xf8                            # sar eax
    .byte 0x8b,0x0d ; .long g_app+1216-.-4     # mov ecx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x29,0xc1                            # sub ecx, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x4e,0xc8                       # cmovle ecx, eax
    .byte 0x89,0x0d ; .long g_app+1216-.-4     # mov dword ptr [rip + g_app+1216 (scroll_y)], ecx
    jmp .LBB4_94
.LBB4_57:
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x84,0x24,0xc8,0x01,0x00,0x00 # movdqu xmmword ptr [rsp + 456], xmm0
    .byte 0xc7,0x84,0x24,0xd8,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 472], 0
    .byte 0x48,0xb8,0x1c,0x00,0x00,0x00,0x17,0x00,0x00,0x00 # movabs rax, 98784247836
    .byte 0x48,0x89,0x84,0x24,0xc0,0x01,0x00,0x00 # mov qword ptr [rsp + 448], rax
    .byte 0x48,0x8d,0x84,0x24,0xc0,0x01,0x00,0x00 # lea rax, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xff,0x15 ; .long __imp_GetScrollInfo-.-4 # call qword ptr [rip + __imp_GetScrollInfo]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x8b,0x84,0x24,0xd4,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 468]
    .byte 0x66,0x83,0xf9,0x05                  # cmp cx, 5
    ja .LBB4_93
    .byte 0x0f,0xb7,0xc9                       # movzx ecx, cx
    .byte 0x48,0x8d,0x15 ; .long .LJTI4_1-.-4  # lea rdx, [rip + .LJTI4_1]
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xe1                            # jmp rcx
.LBB4_59:
    .byte 0x83,0xc0,0xd8                       # add eax, -40
    jmp .LBB4_93
.LBB4_60:
    .byte 0x4c,0x8b,0x35 ; .long g_app+15728-.-4 # mov r14, qword ptr [rip + g_app+15728 (thumb_buf_dc)]
    .byte 0x48,0x8b,0x0d ; .long g_app+15736-.-4 # mov rcx, qword ptr [rip + g_app+15736 (thumb_buf_bm)]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x48,0x89,0xbc,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rdi
    je .LBB4_64
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB4_64
    .byte 0x39,0x3d ; .long g_app+15752-.-4    # cmp dword ptr [rip + g_app+15752 (thumb_buf_w)], edi
    jl .LBB4_64
    .byte 0x39,0x2d ; .long g_app+15756-.-4    # cmp dword ptr [rip + g_app+15756 (thumb_buf_h)], ebp
    jge .LBB4_71
.LBB4_64:
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x15 ; .long g_app+15744-.-4 # mov rdx, qword ptr [rip + g_app+15744 (thumb_buf_old)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x20,0xc0                       # and r8b, al
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB4_66
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x0d ; .long g_app+15736-.-4 # mov rcx, qword ptr [rip + g_app+15736 (thumb_buf_bm)]
.LBB4_66:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB4_68
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15736-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15736 (thumb_buf_bm)], 0
.LBB4_68:
    .byte 0x48,0x83,0x3d ; .long g_app+15728-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+15728 (thumb_buf_dc)], 0
    jne .LBB4_70
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0x05 ; .long g_app+15728-.-4 # mov qword ptr [rip + g_app+15728 (thumb_buf_dc)], rax
.LBB4_70:
    .byte 0x81,0xc7,0xa0,0x00,0x00,0x00        # add edi, 160
    .byte 0x8d,0x9d,0xa0,0x00,0x00,0x00        # lea ebx, [rbp + 160]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0x41,0x89,0xd8                       # mov r8d, ebx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x48,0x89,0x05 ; .long g_app+15736-.-4 # mov qword ptr [rip + g_app+15736 (thumb_buf_bm)], rax
    .byte 0x48,0x8b,0x0d ; .long g_app+15728-.-4 # mov rcx, qword ptr [rip + g_app+15728 (thumb_buf_dc)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0x05 ; .long g_app+15744-.-4 # mov qword ptr [rip + g_app+15744 (thumb_buf_old)], rax
    .byte 0x89,0x3d ; .long g_app+15752-.-4    # mov dword ptr [rip + g_app+15752 (thumb_buf_w)], edi
    .byte 0x89,0x1d ; .long g_app+15756-.-4    # mov dword ptr [rip + g_app+15756 (thumb_buf_h)], ebx
    .byte 0x4c,0x8b,0x35 ; .long g_app+15728-.-4 # mov r14, qword ptr [rip + g_app+15728 (thumb_buf_dc)]
.LBB4_71:
    .byte 0x4c,0x8b,0x05 ; .long g_theme+64-.-4 # mov r8, qword ptr [rip + g_theme+64]
    .byte 0x48,0x8d,0x94,0x24,0x00,0x01,0x00,0x00 # lea rdx, [rsp + 256]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x8d,0xbc,0x24,0xc0,0x01,0x00,0x00 # lea r15, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x05 ; .long g_settings+280-.-4 # mov eax, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x8d,0x48,0x18                       # lea ecx, [rax + 24]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x44,0x8d,0x40,0x2c                  # lea r8d, [rax + 44]
    .byte 0x8b,0x84,0x24,0xc8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 456]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0x89,0x8c,0x24,0x8c,0x00,0x00,0x00   # mov dword ptr [rsp + 140], ecx
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xbc,0x01,0x00,0x00,0x00        # mov r12d, 1
    .byte 0x44,0x0f,0x4d,0xe0                  # cmovge r12d, eax
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x44,0x01,0xe0                       # add eax, r12d
    .byte 0xff,0xc8                            # dec eax
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfc                       # idiv r12d
    .byte 0x44,0x89,0x44,0x24,0x64             # mov dword ptr [rsp + 100], r8d
    .byte 0x41,0x0f,0xaf,0xc0                  # imul eax, r8d
    .byte 0x83,0xc0,0x10                       # add eax, 16
    .byte 0x39,0xe8                            # cmp eax, ebp
    .byte 0x0f,0x4e,0xc5                       # cmovle eax, ebp
    .byte 0x8b,0x0d ; .long g_app+1216-.-4     # mov ecx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x89,0xc2                            # mov edx, eax
    .byte 0x29,0xea                            # sub edx, ebp
    .byte 0x39,0xd1                            # cmp ecx, edx
    .byte 0x0f,0x4c,0xd1                       # cmovl edx, ecx
    .byte 0x41,0x0f,0x9e,0xc0                  # setle r8b
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x41,0x0f,0x99,0xc1                  # setns r9b
    .byte 0x45,0x84,0xc8                       # test r8b, r9b
    jne .LBB4_73
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x4f,0xca                       # cmovg ecx, edx
    .byte 0x89,0x0d ; .long g_app+1216-.-4     # mov dword ptr [rip + g_app+1216 (scroll_y)], ecx
.LBB4_73:
    .byte 0x3b,0x05 ; .long g_app+15760-.-4    # cmp eax, dword ptr [rip + g_app+15760 (last_sb_max)]
    .byte 0x48,0x89,0xb4,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rsi
    jne .LBB4_76
    .byte 0x3b,0x2d ; .long g_app+15764-.-4    # cmp ebp, dword ptr [rip + g_app+15764 (last_sb_page)]
    jne .LBB4_76
    .byte 0x3b,0x0d ; .long g_app+15768-.-4    # cmp ecx, dword ptr [rip + g_app+15768 (last_sb_pos)]
    je .LBB4_77
.LBB4_76:
    .byte 0xc7,0x84,0x24,0xd8,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 472], 0
    .byte 0x48,0xba,0x1c,0x00,0x00,0x00,0x07,0x00,0x00,0x00 # movabs rdx, 30064771100
    .byte 0x48,0x89,0x94,0x24,0xc0,0x01,0x00,0x00 # mov qword ptr [rsp + 448], rdx
    .byte 0xc7,0x84,0x24,0xc8,0x01,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 456], 0
    .byte 0x89,0x84,0x24,0xcc,0x01,0x00,0x00   # mov dword ptr [rsp + 460], eax
    .byte 0x89,0xac,0x24,0xd0,0x01,0x00,0x00   # mov dword ptr [rsp + 464], ebp
    .byte 0x89,0x8c,0x24,0xd4,0x01,0x00,0x00   # mov dword ptr [rsp + 468], ecx
    .byte 0x4c,0x8d,0x84,0x24,0xc0,0x01,0x00,0x00 # lea r8, [rsp + 448]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0xff,0x15 ; .long __imp_SetScrollInfo-.-4 # call qword ptr [rip + __imp_SetScrollInfo]
    .byte 0x89,0x35 ; .long g_app+15760-.-4    # mov dword ptr [rip + g_app+15760 (last_sb_max)], esi
    .byte 0x89,0x2d ; .long g_app+15764-.-4    # mov dword ptr [rip + g_app+15764 (last_sb_page)], ebp
    .byte 0x8b,0x0d ; .long g_app+1216-.-4     # mov ecx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x89,0x0d ; .long g_app+15768-.-4    # mov dword ptr [rip + g_app+15768 (last_sb_pos)], ecx
.LBB4_77:
    .byte 0x89,0xc8                            # mov eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x44,0x8b,0x44,0x24,0x64             # mov r8d, dword ptr [rsp + 100]
    .byte 0x41,0xf7,0xf8                       # idiv r8d
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xf8                       # idiv r8d
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x0f,0x4e,0xf9                       # cmovle edi, ecx
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x0d ; .long g_app+15112-.-4 # lock  cmpxchg dword ptr [rip + g_app+15112 (in_live_resize)], ecx
    .byte 0x0f,0x94,0x44,0x24,0x57             # sete byte ptr [rsp + 87]
    .byte 0x48,0x83,0x3d ; .long g_app+15776-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+15776 (grid_pen_sel)], 0
    jne .LBB4_79
    .byte 0xe8 ; .long thumb_refresh_grid_gdi-.-4 # call thumb_refresh_grid_gdi
.LBB4_79:
    .byte 0xb9,0x05,0x00,0x00,0x00             # mov ecx, 5
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x48,0x89,0x84,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rax
    .byte 0x48,0x81,0x3d ; .long g_app+15088-.-8 ; .byte 0x01,0x00,0x00,0x10 # cmp qword ptr [rip + g_app+15088 (thumb_mem_bytes)], 268435457
    .byte 0x48,0x89,0xac,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rbp
    .byte 0x4c,0x89,0xac,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], r13
    jb .LBB4_127
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 0
    je .LBB4_127
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x48,0x81,0x3d ; .long g_app+15088-.-8 ; .byte 0x01,0x00,0x00,0x10 # cmp qword ptr [rip + g_app+15088 (thumb_mem_bytes)], 268435457
    jb .LBB4_116
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jle .LBB4_116
    .byte 0x48,0x83,0x3d ; .long g_app+1192-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1192 (vis_indices)], 0
    je .LBB4_116
    .byte 0x48,0x83,0x3d ; .long g_app+1176-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1176 (all_items)], 0
    je .LBB4_116
    .byte 0x44,0x8b,0x05 ; .long g_app+15072-.-4 # mov r8d, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x8b,0x0d ; .long g_app+15076-.-4    # mov ecx, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x48,0x8b,0x05 ; .long g_app+15088-.-4 # mov rax, qword ptr [rip + g_app+15088 (thumb_mem_bytes)]
    .byte 0x48,0x3d,0x01,0x00,0x00,0x0c        # cmp rax, 201326593
    jb .LBB4_116
    .byte 0x44,0x8d,0x49,0x40                  # lea r9d, [rcx + 64]
    .byte 0x44,0x01,0xc1                       # add ecx, r8d
    .byte 0x41,0x83,0xc0,0xc0                  # add r8d, -64
    .byte 0x41,0x89,0xca                       # mov r10d, ecx
    .byte 0x41,0xc1,0xea,0x1f                  # shr r10d, 31
    .byte 0x41,0x01,0xca                       # add r10d, ecx
    .byte 0x41,0xd1,0xfa                       # sar r10d
    .byte 0x8b,0x2d ; .long g_app+1200-.-4     # mov ebp, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0xff,0xcd                            # dec ebp
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x41,0xbb,0xff,0xff,0xff,0xff        # mov r11d, -1
    jmp .LBB4_99
.LBB4_87:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x66,0xc7,0x05 ; .long g_app+15064-.-6 ; .byte 0x01,0x00 # mov word ptr [rip + g_app+15064 (thumb_repaint_timer_active)], 1
    .byte 0xba,0x58,0x00,0x00,0x00             # mov edx, 88
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x10,0x00,0x00,0x00        # mov r8d, 16
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
    jmp .LBB4_214
.LBB4_88:
    .byte 0xba,0x58,0x00,0x00,0x00             # mov edx, 88
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0xc6,0x05 ; .long g_app+15064-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15064 (thumb_repaint_timer_active)], 0
    jmp .LBB4_214
.LBB4_89:
    .byte 0x2b,0x84,0x24,0xd0,0x01,0x00,0x00   # sub eax, dword ptr [rsp + 464]
    jmp .LBB4_93
.LBB4_90:
    .byte 0x83,0xc0,0x28                       # add eax, 40
    jmp .LBB4_93
.LBB4_91:
    .byte 0x03,0x84,0x24,0xd0,0x01,0x00,0x00   # add eax, dword ptr [rsp + 464]
    jmp .LBB4_93
.LBB4_92:
    .byte 0x8b,0x84,0x24,0xd8,0x01,0x00,0x00   # mov eax, dword ptr [rsp + 472]
.LBB4_93:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x4e,0xc1                       # cmovle eax, ecx
    .byte 0x89,0x05 ; .long g_app+1216-.-4     # mov dword ptr [rip + g_app+1216 (scroll_y)], eax
.LBB4_94:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long sync_scroll_viewport_hints-.-4 # call sync_scroll_viewport_hints
.LBB4_95:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB4_214
.LBB4_96:
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x15 ; .long g_app+15104-.-4    # mov dword ptr [rip + g_app+15104 (retired_count)], edx
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0x48,0x89,0x14,0xc8                  # mov qword ptr [rax + 8*rcx], rdx
.LBB4_97:
    .byte 0x49,0xc7,0x85,0x40,0x04,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [r13 + 1088], 0
    .byte 0x41,0xc7,0x85,0x48,0x04,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [r13 + 1096], 0
    .byte 0x41,0xc6,0x85,0x54,0x04,0x00,0x00,0x00 # mov byte ptr [r13 + 1108], 0
    .byte 0x48,0x8b,0x05 ; .long g_app+15088-.-4 # mov rax, qword ptr [rip + g_app+15088 (thumb_mem_bytes)]
.LBB4_98:
    .byte 0x48,0x3d,0x00,0x00,0x00,0x0c        # cmp rax, 201326592
    jbe .LBB4_116
.LBB4_99:  # inner loop
    .byte 0x44,0x39,0xc6                       # cmp esi, r8d
    jl .LBB4_101
    .byte 0x44,0x39,0xcd                       # cmp ebp, r9d
    jle .LBB4_116
.LBB4_101:
    .byte 0x44,0x89,0xd1                       # mov ecx, r10d
    .byte 0x29,0xf1                            # sub ecx, esi
    .byte 0x44,0x39,0xc6                       # cmp esi, r8d
    .byte 0x41,0x0f,0x4d,0xcb                  # cmovge ecx, r11d
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x44,0x29,0xd2                       # sub edx, r10d
    .byte 0x44,0x39,0xcd                       # cmp ebp, r9d
    .byte 0x41,0x0f,0x4e,0xd3                  # cmovle edx, r11d
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB4_104
    .byte 0x39,0xd1                            # cmp ecx, edx
    jl .LBB4_104
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x8d,0x56,0x01                       # lea edx, [rsi + 1]
    .byte 0x89,0xd6                            # mov esi, edx
    jmp .LBB4_106
.LBB4_104:
    .byte 0x85,0xd2                            # test edx, edx
    js .LBB4_116
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x8d,0x55,0xff                       # lea edx, [rbp - 1]
    .byte 0x89,0xd5                            # mov ebp, edx
.LBB4_106:
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB4_98
    .byte 0x3b,0x0d ; .long g_app+1200-.-4     # cmp ecx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB4_98
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0xc9                            # mov ecx, ecx
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    js .LBB4_98
    .byte 0x3b,0x0d ; .long g_app+1184-.-4     # cmp ecx, dword ptr [rip + g_app+1184 (all_count)]
    jge .LBB4_98
    .byte 0x4c,0x8b,0x2d ; .long g_app+1176-.-4 # mov r13, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x69,0xd1,0x58,0x04,0x00,0x00   # imul rdx, rcx, 1112
    .byte 0x49,0x8b,0x8c,0x15,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [r13 + rdx + 1088]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB4_98
    .byte 0x49,0x01,0xd5                       # add r13, rdx
    .byte 0x41,0x83,0xbd,0x48,0x04,0x00,0x00,0x02 # cmp dword ptr [r13 + 1096], 2
    jne .LBB4_98
    .byte 0x48,0x63,0x51,0x08                  # movsxd rdx, dword ptr [rcx + 8]
    .byte 0x48,0x63,0x49,0x04                  # movsxd rcx, dword ptr [rcx + 4]
    .byte 0x48,0x0f,0xaf,0xca                  # imul rcx, rdx
    .byte 0x48,0x29,0xc8                       # sub rax, rcx
    .byte 0xb9,0x00,0x00,0x00,0x00             # mov ecx, 0
    .byte 0x48,0x0f,0x43,0xc8                  # cmovae rcx, rax
    .byte 0x48,0x89,0x0d ; .long g_app+15088-.-4 # mov qword ptr [rip + g_app+15088 (thumb_mem_bytes)], rcx
    .byte 0x49,0x8b,0x85,0x40,0x04,0x00,0x00   # mov rax, qword ptr [r13 + 1088]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_97
    .byte 0x8b,0x0d ; .long g_app+15104-.-4    # mov ecx, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x8b,0x15 ; .long g_app+15108-.-4    # mov edx, dword ptr [rip + g_app+15108 (retired_cap)]
    .byte 0x48,0x8b,0x05 ; .long g_app+15096-.-4 # mov rax, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x39,0xd1                            # cmp ecx, edx
    jl .LBB4_96
    .byte 0x44,0x8d,0x1c,0x12                  # lea r11d, [rdx + rdx]
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0xb9,0x40,0x00,0x00,0x00             # mov ecx, 64
    .byte 0x44,0x0f,0x44,0xd9                  # cmove r11d, ecx
    .byte 0x44,0x89,0x9c,0x24,0x84,0x00,0x00,0x00 # mov dword ptr [rsp + 132], r11d
    .byte 0x49,0x63,0xd3                       # movsxd rdx, r11d
    .byte 0x48,0xc1,0xe2,0x03                  # shl rdx, 3
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x44,0x89,0x44,0x24,0x70             # mov dword ptr [rsp + 112], r8d
    .byte 0x44,0x89,0x4c,0x24,0x68             # mov dword ptr [rsp + 104], r9d
    .byte 0x44,0x89,0x94,0x24,0x88,0x00,0x00,0x00 # mov dword ptr [rsp + 136], r10d
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x41,0xbb,0xff,0xff,0xff,0xff        # mov r11d, -1
    .byte 0x44,0x8b,0x94,0x24,0x88,0x00,0x00,0x00 # mov r10d, dword ptr [rsp + 136]
    .byte 0x44,0x8b,0x4c,0x24,0x68             # mov r9d, dword ptr [rsp + 104]
    .byte 0x44,0x8b,0x44,0x24,0x70             # mov r8d, dword ptr [rsp + 112]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB4_97
    .byte 0x48,0x89,0x05 ; .long g_app+15096-.-4 # mov qword ptr [rip + g_app+15096 (retired_thumbs)], rax
    .byte 0x8b,0x8c,0x24,0x84,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 132]
    .byte 0x89,0x0d ; .long g_app+15108-.-4    # mov dword ptr [rip + g_app+15108 (retired_cap)], ecx
    .byte 0x8b,0x0d ; .long g_app+15104-.-4    # mov ecx, dword ptr [rip + g_app+15104 (retired_count)]
    jmp .LBB4_96
.LBB4_116:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB4_118
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB4_118:
    .byte 0x8b,0x35 ; .long g_app+15104-.-4    # mov esi, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x85,0xf6                            # test esi, esi
    jle .LBB4_120
    .byte 0x4c,0x8b,0x2d ; .long g_app+15096-.-4 # mov r13, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x05 ; .long g_app+15096-.-4 # movdqu xmmword ptr [rip + g_app+15096 (retired_thumbs)], xmm0
    jmp .LBB4_121
.LBB4_120:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x31,0xf6                            # xor esi, esi
.LBB4_121:
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB4_123
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB4_123:
    .byte 0x85,0xf6                            # test esi, esi
    je .LBB4_126
    .byte 0x89,0xf6                            # mov esi, esi
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB4_125:  # inner loop
    .byte 0x49,0x8b,0x4c,0xed,0x00             # mov rcx, qword ptr [r13 + 8*rbp]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x48,0x39,0xee                       # cmp rsi, rbp
    jne .LBB4_125
.LBB4_126:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long free-.-4                # call free
.LBB4_127:
    .byte 0x89,0xd8                            # mov eax, ebx
    .byte 0x29,0xf8                            # sub eax, edi
    .byte 0x83,0xc0,0x02                       # add eax, 2
    .byte 0x41,0x0f,0xaf,0xc4                  # imul eax, r12d
    .byte 0x3d,0x81,0x00,0x00,0x00             # cmp eax, 129
    jl .LBB4_129
    .byte 0x89,0xc0                            # mov eax, eax
    .byte 0x48,0xc1,0xe0,0x04                  # shl rax, 4
    .byte 0x48,0x8d,0x0c,0x40                  # lea rcx, [rax + 2*rax]
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x49,0x89,0xc7                       # mov r15, rax
.LBB4_129:
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB4_131
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB4_131:
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB4_135
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x45,0x0f,0xaf,0xc4                  # imul r8d, r12d
    .byte 0x8d,0x4b,0x02                       # lea ecx, [rbx + 2]
    .byte 0x41,0x0f,0xaf,0xcc                  # imul ecx, r12d
    .byte 0xff,0xc9                            # dec ecx
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    .byte 0x41,0x0f,0x4f,0xc0                  # cmovg eax, r8d
    .byte 0x44,0x8d,0x4a,0xff                  # lea r9d, [rdx - 1]
    .byte 0x41,0x39,0xd0                       # cmp r8d, edx
    .byte 0x41,0x0f,0x4d,0xc1                  # cmovge eax, r9d
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x4e,0xc8                       # cmovle ecx, eax
    .byte 0x39,0xd1                            # cmp ecx, edx
    .byte 0x41,0x0f,0x43,0xc9                  # cmovae ecx, r9d
    .byte 0x8b,0x15 ; .long g_app+15072-.-4    # mov edx, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x39,0xc2                            # cmp edx, eax
    jne .LBB4_134
    .byte 0x8b,0x15 ; .long g_app+15076-.-4    # mov edx, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x39,0xca                            # cmp edx, ecx
    je .LBB4_137
.LBB4_134:
    .byte 0x89,0x05 ; .long g_app+15072-.-4    # mov dword ptr [rip + g_app+15072 (vis_first_hint)], eax
    .byte 0x89,0x0d ; .long g_app+15076-.-4    # mov dword ptr [rip + g_app+15076 (vis_last_hint)], ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x89,0x0d ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], ecx
    .byte 0xff,0xc8                            # dec eax
    jmp .LBB4_136
.LBB4_135:
    .byte 0xc7,0x05 ; .long g_app+15072-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15076-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15076 (vis_last_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15080-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15080 (ring_down)], 0
    .byte 0xb8,0xff,0xff,0xff,0xff             # mov eax, -1
.LBB4_136:
    .byte 0x89,0x05 ; .long g_app+15084-.-4    # mov dword ptr [rip + g_app+15084 (ring_up)], eax
.LBB4_137:
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x4c,0x89,0xb4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r14
    je .LBB4_232
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB4_232
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB4_232
    .byte 0x48,0x8b,0x15 ; .long g_app+1176-.-4 # mov rdx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB4_232
    .byte 0xff,0xc3                            # inc ebx
    .byte 0x41,0xbe,0x00,0x00,0x00,0x00        # mov r14d, 0
    .byte 0x48,0x89,0x5c,0x24,0x58             # mov qword ptr [rsp + 88], rbx
    .byte 0x39,0xdf                            # cmp edi, ebx
    jg .LBB4_152
    .byte 0x44,0x8b,0x05 ; .long g_app+1184-.-4 # mov r8d, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x45,0x89,0xe1                       # mov r9d, r12d
    .byte 0x44,0x0f,0xaf,0xe7                  # imul r12d, edi
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x31,0xed                            # xor ebp, ebp
    jmp .LBB4_144
.LBB4_143:
    .byte 0xff,0xc7                            # inc edi
    .byte 0x4d,0x01,0xcc                       # add r12, r9
    .byte 0x3b,0x7c,0x24,0x58                  # cmp edi, dword ptr [rsp + 88]
    jg .LBB4_151
.LBB4_144:  # loop
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    jmp .LBB4_146
.LBB4_145:
    .byte 0x49,0xff,0xc2                       # inc r10
    .byte 0x4d,0x39,0xd1                       # cmp r9, r10
    je .LBB4_143
.LBB4_146:                              .byte 0x4f,0x8d,0x1c,0x14                  # lea r11, [r12 + r10]
    .byte 0x45,0x85,0xdb                       # test r11d, r11d
    .byte 0x41,0x0f,0x99,0xc5                  # setns r13b
    .byte 0x41,0x39,0xc3                       # cmp r11d, eax
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x44,0x20,0xeb                       # and bl, r13b
    .byte 0x80,0xfb,0x01                       # cmp bl, 1
    jne .LBB4_145
    .byte 0x44,0x89,0xdb                       # mov ebx, r11d
    .byte 0x4c,0x63,0x2c,0x99                  # movsxd r13, dword ptr [rcx + 4*rbx]
    .byte 0x4d,0x85,0xed                       # test r13, r13
    js .LBB4_145
    .byte 0x45,0x39,0xc5                       # cmp r13d, r8d
    jge .LBB4_145
    .byte 0x49,0x69,0xdd,0x58,0x04,0x00,0x00   # imul rbx, r13, 1112
    .byte 0x4c,0x8d,0x2c,0x1a                  # lea r13, [rdx + rbx]
    .byte 0x48,0x63,0xf5                       # movsxd rsi, ebp
    .byte 0xff,0xc5                            # inc ebp
    .byte 0x48,0x8d,0x34,0x76                  # lea rsi, [rsi + 2*rsi]
    .byte 0x48,0xc1,0xe6,0x04                  # shl rsi, 4
    .byte 0x45,0x89,0x1c,0x37                  # mov dword ptr [r15 + rsi], r11d
    .byte 0x41,0x89,0x7c,0x37,0x04             # mov dword ptr [r15 + rsi + 4], edi
    .byte 0x45,0x89,0x54,0x37,0x08             # mov dword ptr [r15 + rsi + 8], r10d
    .byte 0x4d,0x89,0x6c,0x37,0x10             # mov qword ptr [r15 + rsi + 16], r13
    .byte 0x4c,0x8b,0x9c,0x1a,0x40,0x04,0x00,0x00 # mov r11, qword ptr [rdx + rbx + 1088]
    .byte 0x4d,0x89,0x5c,0x37,0x18             # mov qword ptr [r15 + rsi + 24], r11
    .byte 0x44,0x8b,0x9c,0x1a,0x48,0x04,0x00,0x00 # mov r11d, dword ptr [rdx + rbx + 1096]
    .byte 0x45,0x89,0x5c,0x37,0x20             # mov dword ptr [r15 + rsi + 32], r11d
    .byte 0x4c,0x8b,0xac,0x1a,0x28,0x04,0x00,0x00 # mov r13, qword ptr [rdx + rbx + 1064]
    .byte 0x4d,0x89,0x6c,0x37,0x24             # mov qword ptr [r15 + rsi + 36], r13
    .byte 0x80,0xbc,0x1a,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdx + rbx + 1040], 0
    jne .LBB4_145
    .byte 0x41,0x83,0xfb,0x02                  # cmp r11d, 2
    .byte 0x41,0x0f,0x95,0xc3                  # setne r11b
    .byte 0x45,0x08,0xde                       # or r14b, r11b
    jmp .LBB4_145
.LBB4_151:
    .byte 0x44,0x22,0x74,0x24,0x57             # and r14b, byte ptr [rsp + 87]
    jmp .LBB4_152
.LBB4_232:
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
.LBB4_152:
    .byte 0x4c,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], r14
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB4_154
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB4_154:
    .byte 0x4c,0x8b,0xb4,0x24,0x90,0x00,0x00,0x00 # mov r14, qword ptr [rsp + 144]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jne .LBB4_156
    .byte 0x83,0x3d ; .long g_app+1184-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1184 (all_count)], 0
    .byte 0x48,0x8d,0x05 ; .long W_No_images_match_the_current_filt_c8f8f525-.-4 # lea rax, [rip + W_No_images_match_the_current_filt_c8f8f525]
    .byte 0x48,0x8d,0x3d ; .long W_No_supported_images_in_this_fold_98abe7ab-.-4 # lea rdi, [rip + W_No_supported_images_in_this_fold_98abe7ab]
    .byte 0x48,0x0f,0x4f,0xf8                  # cmovg rdi, rax
    .byte 0x48,0x8b,0x15 ; .long g_theme+112-.-4 # mov rdx, qword ptr [rip + g_theme+112]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x4c,0x8d,0x8c,0x24,0x00,0x01,0x00,0x00 # lea r9, [rsp + 256]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
.LBB4_156:
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB4_200
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x8d,0x48,0x1c                       # lea ecx, [rax + 28]
    .byte 0x89,0x4c,0x24,0x58                  # mov dword ptr [rsp + 88], ecx
    .byte 0x83,0xc0,0x28                       # add eax, 40
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x48,0xc1,0xe0,0x04                  # shl rax, 4
    .byte 0x48,0x8d,0x04,0x40                  # lea rax, [rax + 2*rax]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x48,0x8b,0x2d ; .long __imp_FillRect-.-4 # mov rbp, qword ptr [rip + __imp_FillRect]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SelectObject-.-4 # mov r12, qword ptr [rip + __imp_SelectObject]
    .byte 0x66,0x0f,0x6f,0x35 ; .long __xmm@00000000000000000000000600000006-.-4 # movdqa xmm6, xmmword ptr [rip + __xmm@00000000000000000000000600000006]
    .byte 0xf3,0x0f,0x7e,0x3d ; .long __xmm@00000000000000000000000700000002-.-4 # movq xmm7, qword ptr [rip + __xmm@00000000000000000000000700000002]
    .byte 0xf3,0x44,0x0f,0x7e,0x05 ; .long __xmm@0000000000000000fffffffefffffffc-.-4 # movq xmm8, qword ptr [rip + __xmm@0000000000000000fffffffefffffffc]
    .byte 0xf2,0x44,0x0f,0x10,0x15 ; .long __real@3eb0000000000000-.-4 # movsd xmm10, qword ptr [rip + 9.5367431640625e-07]
    .byte 0x66,0x44,0x0f,0x6f,0x1d ; .long __xmm@00000016000000160000000800000008-.-4 # movdqa xmm11, xmmword ptr [rip + __xmm@00000016000000160000000800000008]
    .byte 0x45,0x0f,0x57,0xe4                  # xorps xmm12, xmm12
    .byte 0x66,0x44,0x0f,0x6f,0x2d ; .long __xmm@fffffffefffffffefffffff0ffffffd4-.-4 # movdqa xmm13, xmmword ptr [rip + __xmm@fffffffefffffffefffffff0ffffffd4]
    .byte 0x66,0x44,0x0f,0x6f,0x35 ; .long __xmm@0000000000000000fffffffcfffffffc-.-4 # movdqa xmm14, xmmword ptr [rip + __xmm@0000000000000000fffffffcfffffffc]
    .byte 0x66,0x44,0x0f,0x28,0x3d ; .long __xmm@3fe00000000000003fe0000000000000-.-4 # movapd xmm15, xmmword ptr [rip + __xmm@3fe00000000000003fe0000000000000]
    .byte 0x66,0x44,0x0f,0x6f,0x0d ; .long __xmm@0000000000000000fffffffafffffffa-.-4 # movdqa xmm9, xmmword ptr [rip + __xmm@0000000000000000fffffffafffffffa]
    jmp .LBB4_161
.LBB4_158:
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x8d,0x84,0x24,0x10,0x01,0x00,0x00 # lea r8, [rsp + 272]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB4_159:
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x84,0x24,0xf0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 240]
    .byte 0x83,0xc0,0x04                       # add eax, 4
    .byte 0x89,0x84,0x24,0xc0,0x00,0x00,0x00   # mov dword ptr [rsp + 192], eax
    .byte 0x8b,0x84,0x24,0xec,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 236]
    .byte 0x83,0xc0,0x12                       # add eax, 18
    .byte 0x89,0x84,0x24,0xc4,0x00,0x00,0x00   # mov dword ptr [rsp + 196], eax
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xf8,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 248]
    .byte 0x66,0x41,0x0f,0xfe,0xc0             # paddd xmm0, xmm8
    .byte 0x66,0x0f,0xd6,0x84,0x24,0xc8,0x00,0x00,0x00 # movq qword ptr [rsp + 200], xmm0
    .byte 0xc7,0x44,0x24,0x20,0x21,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32801
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x8c,0x24,0xc0,0x00,0x00,0x00 # lea r9, [rsp + 192]
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
.LBB4_160:
    .byte 0x48,0x83,0xc3,0x30                  # add rbx, 48
    .byte 0x48,0x39,0x5c,0x24,0x70             # cmp qword ptr [rsp + 112], rbx
    je .LBB4_200
.LBB4_161:  # inner loop
    .byte 0x49,0x8b,0x7c,0x1f,0x10             # mov rdi, qword ptr [r15 + rbx + 16]
    .byte 0x49,0x63,0x04,0x1f                  # movsxd rax, dword ptr [r15 + rbx]
    .byte 0x41,0x8b,0x4c,0x1f,0x08             # mov ecx, dword ptr [r15 + rbx + 8]
    .byte 0x41,0x8b,0x54,0x1f,0x04             # mov edx, dword ptr [r15 + rbx + 4]
    .byte 0x0f,0xaf,0x54,0x24,0x64             # imul edx, dword ptr [rsp + 100]
    .byte 0x2b,0x15 ; .long g_app+1216-.-4     # sub edx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x0f,0xaf,0x8c,0x24,0x8c,0x00,0x00,0x00 # imul ecx, dword ptr [rsp + 140]
    .byte 0x44,0x8d,0x41,0x0c                  # lea r8d, [rcx + 12]
    .byte 0x44,0x89,0x84,0x24,0xf0,0x00,0x00,0x00 # mov dword ptr [rsp + 240], r8d
    .byte 0x44,0x8d,0x42,0x0c                  # lea r8d, [rdx + 12]
    .byte 0x44,0x89,0x84,0x24,0xf4,0x00,0x00,0x00 # mov dword ptr [rsp + 244], r8d
    .byte 0x03,0x4c,0x24,0x58                  # add ecx, dword ptr [rsp + 88]
    .byte 0x89,0x8c,0x24,0xf8,0x00,0x00,0x00   # mov dword ptr [rsp + 248], ecx
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x83,0xc1,0x08                       # add ecx, 8
    .byte 0x89,0x8c,0x24,0xfc,0x00,0x00,0x00   # mov dword ptr [rsp + 252], ecx
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x0f,0xb6,0x34,0x01                  # movzx esi, byte ptr [rcx + rax]
    .byte 0x40,0xf6,0xc6,0x01                  # test sil, 1
    .byte 0x48,0x8d,0x05 ; .long g_theme+72-.-4 # lea rax, [rip + g_theme+72]
    .byte 0x48,0x8d,0x0d ; .long g_theme+96-.-4 # lea rcx, [rip + g_theme+96]
    .byte 0x48,0x0f,0x45,0xc1                  # cmovne rax, rcx
    .byte 0x4c,0x8b,0x00                       # mov r8, qword ptr [rax]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x94,0x24,0xf0,0x00,0x00,0x00 # lea rdx, [rsp + 240]
    .byte 0xff,0xd5                            # call rbp
    .byte 0x40,0xf6,0xd6                       # not sil
    .byte 0x40,0x0f,0xb6,0xc6                  # movzx eax, sil
    .byte 0x83,0xe0,0x01                       # and eax, 1
    .byte 0x48,0x8d,0x0d ; .long g_app-.-4     # lea rcx, [rip + g_app]
    .byte 0x48,0x8b,0x94,0xc1,0xa0,0x3d,0x00,0x00 # mov rdx, qword ptr [rcx + 8*rax + 15776]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4d,0x89,0xe5                       # mov r13, r12
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8b,0x94,0x24,0xb8,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 184]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x89,0xee                       # mov rsi, rbp
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0x8b,0x84,0x24,0xfc,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 252]
    .byte 0x44,0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 248]
    .byte 0x8b,0x94,0x24,0xf0,0x00,0x00,0x00   # mov edx, dword ptr [rsp + 240]
    .byte 0x44,0x8b,0x84,0x24,0xf4,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 244]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_Rectangle-.-4 # call qword ptr [rip + __imp_Rectangle]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x48,0x89,0xf5                       # mov rbp, rsi
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4d,0x89,0xec                       # mov r12, r13
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x8b,0x05 ; .long g_settings+280-.-4 # mov eax, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xf0,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 240]
    .byte 0x66,0x0f,0xfe,0xc6                  # paddd xmm0, xmm6
    .byte 0x66,0x0f,0xd6,0x84,0x24,0xe0,0x00,0x00,0x00 # movq qword ptr [rsp + 224], xmm0
    .byte 0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 248]
    .byte 0x83,0xc1,0xfa                       # add ecx, -6
    .byte 0x89,0x8c,0x24,0xe8,0x00,0x00,0x00   # mov dword ptr [rsp + 232], ecx
    .byte 0x66,0x0f,0x70,0xc0,0x55             # pshufd xmm0, xmm0, 85
    .byte 0x66,0x0f,0x7e,0xc1                  # movd ecx, xmm0
    .byte 0x01,0xc8                            # add eax, ecx
    .byte 0x83,0xc0,0xf6                       # add eax, -10
    .byte 0x89,0x84,0x24,0xec,0x00,0x00,0x00   # mov dword ptr [rsp + 236], eax
    .byte 0x4c,0x8b,0x05 ; .long g_app+15792-.-4 # mov r8, qword ptr [rip + g_app+15792 (grid_br_cbg)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x94,0x24,0xe0,0x00,0x00,0x00 # lea rdx, [rsp + 224]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x80,0xbf,0x10,0x04,0x00,0x00,0x01   # cmp byte ptr [rdi + 1040], 1
    jne .LBB4_163
    .byte 0xf3,0x0f,0x7e,0x94,0x24,0xe8,0x00,0x00,0x00 # movq xmm2, qword ptr [rsp + 232]
    .byte 0xf3,0x0f,0x7e,0x8c,0x24,0xe0,0x00,0x00,0x00 # movq xmm1, qword ptr [rsp + 224]
    .byte 0x66,0x0f,0xfa,0xd1                  # psubd xmm2, xmm1
    .byte 0x66,0x0f,0x70,0xc2,0x55             # pshufd xmm0, xmm2, 85
    .byte 0x66,0x0f,0x7e,0xc0                  # movd eax, xmm0
    .byte 0x6b,0xc0,0x34                       # imul eax, eax, 52
    .byte 0x66,0x0f,0x7e,0xd1                  # movd ecx, xmm2
    .byte 0xc1,0xe1,0x06                       # shl ecx, 6
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x69,0xc0,0x1f,0x85,0xeb,0x51   # imul rax, rax, 1374389535
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x48,0xc1,0xea,0x3f                  # shr rdx, 63
    .byte 0x48,0xc1,0xf8,0x25                  # sar rax, 37
    .byte 0x01,0xd0                            # add eax, edx
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x48,0x69,0xc9,0x1f,0x85,0xeb,0x51   # imul rcx, rcx, 1374389535
    .byte 0x48,0x89,0xca                       # mov rdx, rcx
    .byte 0x48,0xc1,0xea,0x3f                  # shr rdx, 63
    .byte 0x48,0xc1,0xf9,0x25                  # sar rcx, 37
    .byte 0x01,0xd1                            # add ecx, edx
    .byte 0x66,0x0f,0x6e,0xc1                  # movd xmm0, ecx
    .byte 0x66,0x0f,0x6e,0xd8                  # movd xmm3, eax
    .byte 0x66,0x0f,0x62,0xc3                  # punpckldq xmm0, xmm3
    .byte 0x66,0x0f,0xfa,0xd0                  # psubd xmm2, xmm0
    .byte 0x66,0x0f,0x6f,0xc2                  # movdqa xmm0, xmm2
    .byte 0x66,0x0f,0x72,0xd0,0x1f             # psrld xmm0, 31
    .byte 0x66,0x0f,0xfe,0xc2                  # paddd xmm0, xmm2
    .byte 0x66,0x0f,0x72,0xe0,0x01             # psrad xmm0, 1
    .byte 0x66,0x0f,0xfe,0xc1                  # paddd xmm0, xmm1
    .byte 0x66,0x0f,0x70,0xc8,0x55             # pshufd xmm1, xmm0, 85
    .byte 0x66,0x0f,0x7e,0xca                  # movd edx, xmm1
    .byte 0x44,0x8d,0x4a,0x04                  # lea r9d, [rdx + 4]
    .byte 0x66,0x41,0x0f,0x7e,0xc0             # movd r8d, xmm0
    .byte 0x66,0x0f,0x7e,0x84,0x24,0x40,0x01,0x00,0x00 # movd dword ptr [rsp + 320], xmm0
    .byte 0x44,0x8d,0x52,0xf9                  # lea r10d, [rdx - 7]
    .byte 0x44,0x89,0x94,0x24,0x44,0x01,0x00,0x00 # mov dword ptr [rsp + 324], r10d
    .byte 0x44,0x6b,0xd1,0x2a                  # imul r10d, ecx, 42
    .byte 0x4d,0x63,0xd2                       # movsxd r10, r10d
    .byte 0x4d,0x69,0xd2,0x1f,0x85,0xeb,0x51   # imul r10, r10, 1374389535
    .byte 0x4d,0x89,0xd3                       # mov r11, r10
    .byte 0x49,0xc1,0xeb,0x3f                  # shr r11, 63
    .byte 0x49,0xc1,0xfa,0x25                  # sar r10, 37
    .byte 0x45,0x01,0xda                       # add r10d, r11d
    .byte 0x45,0x01,0xc2                       # add r10d, r8d
    .byte 0x44,0x89,0x94,0x24,0x48,0x01,0x00,0x00 # mov dword ptr [rsp + 328], r10d
    .byte 0x44,0x8d,0x52,0x06                  # lea r10d, [rdx + 6]
    .byte 0x44,0x89,0x94,0x24,0x4c,0x01,0x00,0x00 # mov dword ptr [rsp + 332], r10d
    .byte 0x66,0x0f,0x7e,0x84,0x24,0x10,0x01,0x00,0x00 # movd dword ptr [rsp + 272], xmm0
    .byte 0x44,0x89,0x8c,0x24,0x14,0x01,0x00,0x00 # mov dword ptr [rsp + 276], r9d
    .byte 0x45,0x8d,0x0c,0x08                  # lea r9d, [r8 + rcx]
    .byte 0x44,0x89,0x8c,0x24,0x18,0x01,0x00,0x00 # mov dword ptr [rsp + 280], r9d
    .byte 0x8d,0x44,0x02,0x04                  # lea eax, [rdx + rax + 4]
    .byte 0x89,0x84,0x24,0x1c,0x01,0x00,0x00   # mov dword ptr [rsp + 284], eax
    .byte 0x66,0x0f,0xfe,0xc7                  # paddd xmm0, xmm7
    .byte 0x66,0x0f,0xd6,0x84,0x24,0xd0,0x00,0x00,0x00 # movq qword ptr [rsp + 208], xmm0
    .byte 0x41,0x8d,0x04,0x08                  # lea eax, [r8 + rcx]
    .byte 0x83,0xc0,0xfe                       # add eax, -2
    .byte 0x89,0x84,0x24,0xd8,0x00,0x00,0x00   # mov dword ptr [rsp + 216], eax
    .byte 0x83,0xc2,0x0b                       # add edx, 11
    .byte 0x89,0x94,0x24,0xdc,0x00,0x00,0x00   # mov dword ptr [rsp + 220], edx
    .byte 0x4c,0x8b,0x05 ; .long g_app+15824-.-4 # mov r8, qword ptr [rip + g_app+15824 (grid_br_ftab)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0xb4,0x24,0x40,0x01,0x00,0x00 # lea rsi, [rsp + 320]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_app+15832-.-4 # mov r8, qword ptr [rip + g_app+15832 (grid_br_fbod)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x94,0x24,0x10,0x01,0x00,0x00 # lea rdx, [rsp + 272]
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_app+15840-.-4 # mov r8, qword ptr [rip + g_app+15840 (grid_br_fhi)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x8d,0xac,0x24,0xd0,0x00,0x00,0x00 # lea r13, [rsp + 208]
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd5                            # call rbp
    jmp .LBB4_192
.LBB4_163:
    .byte 0x49,0x8b,0x54,0x1f,0x18             # mov rdx, qword ptr [r15 + rbx + 24]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x48,0x8d,0xb4,0x24,0x40,0x01,0x00,0x00 # lea rsi, [rsp + 320]
    je .LBB4_174
    .byte 0xf3,0x0f,0x7e,0xa4,0x24,0xe8,0x00,0x00,0x00 # movq xmm4, qword ptr [rsp + 232]
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xe0,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 224]
    .byte 0x66,0x0f,0xfa,0xe0                  # psubd xmm4, xmm0
    .byte 0x66,0x0f,0x6f,0xdc                  # movdqa xmm3, xmm4
    .byte 0x66,0x41,0x0f,0xfe,0xde             # paddd xmm3, xmm14
    .byte 0xf3,0x0f,0x7e,0x12                  # movq xmm2, qword ptr [rdx]
    .byte 0x66,0x0f,0x6f,0xca                  # movdqa xmm1, xmm2
    .byte 0x66,0x0f,0x66,0xcb                  # pcmpgtd xmm1, xmm3
    .byte 0x66,0x0f,0x70,0xc9,0x50             # pshufd xmm1, xmm1, 80
    .byte 0x66,0x0f,0x50,0xc9                  # movmskpd ecx, xmm1
    .byte 0x66,0x0f,0x7e,0xd8                  # movd eax, xmm3
    .byte 0x66,0x0f,0x70,0xcb,0x55             # pshufd xmm1, xmm3, 85
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB4_166
    .byte 0x66,0x41,0x0f,0xfe,0xe1             # paddd xmm4, xmm9
    .byte 0x66,0x0f,0x66,0xe2                  # pcmpgtd xmm4, xmm2
    .byte 0x66,0x0f,0x70,0xe4,0x50             # pshufd xmm4, xmm4, 80
    .byte 0x66,0x0f,0x50,0xcc                  # movmskpd ecx, xmm4
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    jne .LBB4_181
.LBB4_166:
    .byte 0xf3,0x0f,0xe6,0xdb                  # cvtdq2pd xmm3, xmm3
    .byte 0xf3,0x0f,0xe6,0xe2                  # cvtdq2pd xmm4, xmm2
    .byte 0x66,0x0f,0x5e,0xdc                  # divpd xmm3, xmm4
    .byte 0x66,0x0f,0x28,0xd3                  # movapd xmm2, xmm3
    .byte 0x66,0x0f,0x15,0xd3                  # unpckhpd xmm2, xmm3
    .byte 0xf2,0x0f,0x5d,0xd3                  # minsd xmm2, xmm3
    .byte 0x66,0x0f,0x14,0xd2                  # unpcklpd xmm2, xmm2
    .byte 0x66,0x0f,0x59,0xd4                  # mulpd xmm2, xmm4
    .byte 0x66,0x41,0x0f,0x58,0xd7             # addpd xmm2, xmm15
    .byte 0xf2,0x0f,0x2c,0xca                  # cvttsd2si ecx, xmm2
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0x4c,0x8d,0xac,0x24,0xd0,0x00,0x00,0x00 # lea r13, [rsp + 208]
    jge .LBB4_168
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
.LBB4_168:
    .byte 0x66,0x0f,0x15,0xd2                  # unpckhpd xmm2, xmm2
    .byte 0xf2,0x44,0x0f,0x2c,0xd2             # cvttsd2si r10d, xmm2
    .byte 0x41,0x83,0xfa,0x02                  # cmp r10d, 2
    jge .LBB4_170
    .byte 0x41,0xba,0x01,0x00,0x00,0x00        # mov r10d, 1
.LBB4_170:
    .byte 0x39,0xc1                            # cmp ecx, eax
    jl .LBB4_172
    .byte 0x89,0xc1                            # mov ecx, eax
.LBB4_172:
    .byte 0x66,0x41,0x0f,0x7e,0xc8             # movd r8d, xmm1
    .byte 0x45,0x39,0xc2                       # cmp r10d, r8d
    jl .LBB4_182
    .byte 0x45,0x89,0xc2                       # mov r10d, r8d
    jmp .LBB4_182
.LBB4_174:
    .byte 0x41,0x83,0x7c,0x1f,0x20,0x02        # cmp dword ptr [r15 + rbx + 32], 2
    jne .LBB4_179
    .byte 0x48,0x8d,0x8f,0x08,0x02,0x00,0x00   # lea rcx, [rdi + 520]
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x8b,0x15 ; .long g_theme+120-.-4 # mov rdx, qword ptr [rip + g_theme+120]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd0                       # call r8
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x48,0x8d,0x15 ; .long W_IMG_a2b7b322-.-4 # lea rdx, [rip + W_IMG_a2b7b322]
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB4_178
    .byte 0x66,0x41,0x83,0x3c,0x24,0x00        # cmp word ptr [r12], 0
    .byte 0x48,0x8d,0x15 ; .long W_IMG_a2b7b322-.-4 # lea rdx, [rip + W_IMG_a2b7b322]
    je .LBB4_178
    .byte 0x49,0x83,0xc4,0x02                  # add r12, 2
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
.LBB4_178:
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x8c,0x24,0xe0,0x00,0x00,0x00 # lea r9, [rsp + 224]
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x4d,0x89,0xec                       # mov r12, r13
    jmp .LBB4_180
.LBB4_179:
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x15 ; .long W_symbol_bd8ee09e-.-4 # lea rdx, [rip + W_symbol_bd8ee09e]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x8c,0x24,0xe0,0x00,0x00,0x00 # lea r9, [rsp + 224]
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
.LBB4_180:
    .byte 0x4c,0x8d,0xac,0x24,0xd0,0x00,0x00,0x00 # lea r13, [rsp + 208]
    jmp .LBB4_183
.LBB4_181:
    .byte 0x66,0x0f,0x7e,0xd1                  # movd ecx, xmm2
    .byte 0x66,0x0f,0x70,0xd2,0x55             # pshufd xmm2, xmm2, 85
    .byte 0x66,0x41,0x0f,0x7e,0xd2             # movd r10d, xmm2
    .byte 0x4c,0x8d,0xac,0x24,0xd0,0x00,0x00,0x00 # lea r13, [rsp + 208]
.LBB4_182:
    .byte 0x66,0x0f,0x70,0xd0,0x55             # pshufd xmm2, xmm0, 85
    .byte 0x66,0x41,0x0f,0x7e,0xd0             # movd r8d, xmm2
    .byte 0x66,0x41,0x0f,0x7e,0xc9             # movd r9d, xmm1
    .byte 0x45,0x29,0xd1                       # sub r9d, r10d
    .byte 0x45,0x89,0xcb                       # mov r11d, r9d
    .byte 0x41,0xc1,0xeb,0x1f                  # shr r11d, 31
    .byte 0x45,0x01,0xcb                       # add r11d, r9d
    .byte 0x41,0xd1,0xfb                       # sar r11d
    .byte 0x47,0x8d,0x0c,0x18                  # lea r9d, [r8 + r11]
    .byte 0x41,0x83,0xc1,0x02                  # add r9d, 2
    .byte 0x66,0x41,0x0f,0x7e,0xc0             # movd r8d, xmm0
    .byte 0x29,0xc8                            # sub eax, ecx
    .byte 0x41,0x89,0xc3                       # mov r11d, eax
    .byte 0x41,0xc1,0xeb,0x1f                  # shr r11d, 31
    .byte 0x41,0x01,0xc3                       # add r11d, eax
    .byte 0x41,0xd1,0xfb                       # sar r11d
    .byte 0x45,0x01,0xd8                       # add r8d, r11d
    .byte 0x41,0x83,0xc0,0x02                  # add r8d, 2
    .byte 0x0f,0xb6,0x44,0x24,0x57             # movzx eax, byte ptr [rsp + 87]
    .byte 0x88,0x44,0x24,0x30                  # mov byte ptr [rsp + 48], al
    .byte 0x44,0x89,0x54,0x24,0x28             # mov dword ptr [rsp + 40], r10d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long ximg_draw_to_hdc-.-4    # call ximg_draw_to_hdc
.LBB4_183:
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xf0,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 240]
    .byte 0x66,0x0f,0x70,0xc0,0x44             # pshufd xmm0, xmm0, 68
    .byte 0x66,0x41,0x0f,0xfe,0xc3             # paddd xmm0, xmm11
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x40,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 320], xmm0
    .byte 0x0f,0xb6,0x87,0x30,0x04,0x00,0x00   # movzx eax, byte ptr [rdi + 1072]
    .byte 0xf6,0xd0                            # not al
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x83,0xe0,0x01                       # and eax, 1
    .byte 0x48,0x8d,0x0d ; .long g_app-.-4     # lea rcx, [rip + g_app]
    .byte 0x4c,0x8b,0x84,0xc1,0xb8,0x3d,0x00,0x00 # mov r8, qword ptr [rcx + 8*rax + 15800]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0xd5                            # call rbp
    .byte 0x80,0xbf,0x30,0x04,0x00,0x00,0x01   # cmp byte ptr [rdi + 1072], 1
    jne .LBB4_185
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0xff,0xff,0xff,0x00             # mov edx, 16777215
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x94,0x24,0x40,0x01,0x00,0x00   # mov edx, dword ptr [rsp + 320]
    .byte 0x44,0x8b,0x84,0x24,0x44,0x01,0x00,0x00 # mov r8d, dword ptr [rsp + 324]
    .byte 0x41,0xff,0xc8                       # dec r8d
    .byte 0x83,0xc2,0x03                       # add edx, 3
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x8d,0x0d ; .long W_T_95886bb8-.-4 # lea r9, [rip + W_T_95886bb8]
    .byte 0xff,0x15 ; .long __imp_TextOutW-.-4 # call qword ptr [rip + __imp_TextOutW]
.LBB4_185:
    .byte 0x83,0xbf,0x34,0x04,0x00,0x00,0x00   # cmp dword ptr [rdi + 1076], 0
    jle .LBB4_192
    .byte 0x44,0x0f,0x29,0xa4,0x24,0x10,0x01,0x00,0x00 # movaps xmmword ptr [rsp + 272], xmm12
    .byte 0x66,0xc7,0x84,0x24,0x10,0x01,0x00,0x00,0x2a,0x00 # mov word ptr [rsp + 272], 42
    .byte 0x83,0xbf,0x34,0x04,0x00,0x00,0x01   # cmp dword ptr [rdi + 1076], 1
    jle .LBB4_191
    .byte 0x66,0xc7,0x84,0x24,0x12,0x01,0x00,0x00,0x2a,0x00 # mov word ptr [rsp + 274], 42
    .byte 0x83,0xbf,0x34,0x04,0x00,0x00,0x03   # cmp dword ptr [rdi + 1076], 3
    jl .LBB4_191
    .byte 0x66,0xc7,0x84,0x24,0x14,0x01,0x00,0x00,0x2a,0x00 # mov word ptr [rsp + 276], 42
    .byte 0x83,0xbf,0x34,0x04,0x00,0x00,0x04   # cmp dword ptr [rdi + 1076], 4
    jl .LBB4_191
    .byte 0x66,0xc7,0x84,0x24,0x16,0x01,0x00,0x00,0x2a,0x00 # mov word ptr [rsp + 278], 42
    .byte 0x83,0xbf,0x34,0x04,0x00,0x00,0x05   # cmp dword ptr [rdi + 1076], 5
    jl .LBB4_191
    .byte 0x66,0xc7,0x84,0x24,0x18,0x01,0x00,0x00,0x2a,0x00 # mov word ptr [rsp + 280], 42
.LBB4_191:
    .byte 0xf3,0x0f,0x7e,0x84,0x24,0xe8,0x00,0x00,0x00 # movq xmm0, qword ptr [rsp + 232]
    .byte 0x66,0x0f,0x70,0xc0,0x44             # pshufd xmm0, xmm0, 68
    .byte 0x66,0x41,0x0f,0xfe,0xc5             # paddd xmm0, xmm13
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 208], xmm0
    .byte 0x4c,0x8b,0x05 ; .long g_app+15816-.-4 # mov r8, qword ptr [rip + g_app+15816 (grid_br_star)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x8b,0x15 ; .long g_theme+120-.-4 # mov rdx, qword ptr [rip + g_theme+120]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xba,0xfb,0xbf,0x24,0x00             # mov edx, 2408443
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0xc7,0x44,0x24,0x20,0x25,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 37
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x8d,0x94,0x24,0x10,0x01,0x00,0x00 # lea rdx, [rsp + 272]
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
.LBB4_192:
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x84,0x24,0xf0,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 240]
    .byte 0x8b,0x8c,0x24,0xf8,0x00,0x00,0x00   # mov ecx, dword ptr [rsp + 248]
    .byte 0x83,0xc0,0x04                       # add eax, 4
    .byte 0x89,0x84,0x24,0xd0,0x00,0x00,0x00   # mov dword ptr [rsp + 208], eax
    .byte 0x8b,0x84,0x24,0xec,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 236]
    .byte 0x8d,0x50,0x03                       # lea edx, [rax + 3]
    .byte 0x89,0x94,0x24,0xd4,0x00,0x00,0x00   # mov dword ptr [rsp + 212], edx
    .byte 0x83,0xc1,0xfc                       # add ecx, -4
    .byte 0x89,0x8c,0x24,0xd8,0x00,0x00,0x00   # mov dword ptr [rsp + 216], ecx
    .byte 0x83,0xc0,0x13                       # add eax, 19
    .byte 0x89,0x84,0x24,0xdc,0x00,0x00,0x00   # mov dword ptr [rsp + 220], eax
    .byte 0x48,0x8d,0x97,0x08,0x02,0x00,0x00   # lea rdx, [rdi + 520]
    .byte 0xc7,0x44,0x24,0x20,0x21,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32801
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x80,0xbf,0x10,0x04,0x00,0x00,0x00   # cmp byte ptr [rdi + 1040], 0
    jne .LBB4_160
    .byte 0x48,0x8b,0x87,0x18,0x04,0x00,0x00   # mov rax, qword ptr [rdi + 1048]
    .byte 0x48,0x3d,0xff,0x03,0x00,0x00        # cmp rax, 1023
    jg .LBB4_195
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x01,0x00,0x00 # lea rcx, [rsp + 272]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_lld_B_2b617a11-.-4 # lea r9, [rip + W_lld_B_2b617a11]
    jmp .LBB4_198
.LBB4_195:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x48,0x0f,0x2a,0xc0             # cvtsi2sd xmm0, rax
    .byte 0x48,0x3d,0xff,0xff,0x0f,0x00        # cmp rax, 1048575
    ja .LBB4_197
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3f50000000000000-.-4 # mulsd xmm0, qword ptr [rip + 0.0009765625]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x01,0x00,0x00 # lea rcx, [rsp + 272]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_1f_KB_7f41e6f7-.-4 # lea r9, [rip + W_1f_KB_7f41e6f7]
    jmp .LBB4_198
.LBB4_197:
    .byte 0xf2,0x41,0x0f,0x59,0xc2             # mulsd xmm0, xmm10
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0xba,0x18,0x00,0x00,0x00             # mov edx, 24
    .byte 0x48,0x8d,0x8c,0x24,0x10,0x01,0x00,0x00 # lea rcx, [rsp + 272]
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_2f_MB_0d9e2cb0-.-4 # lea r9, [rip + W_2f_MB_0d9e2cb0]
.LBB4_198:
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x41,0x8b,0x44,0x1f,0x24             # mov eax, dword ptr [r15 + rbx + 36]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB4_158
    .byte 0x41,0x8b,0x4c,0x1f,0x28             # mov ecx, dword ptr [r15 + rbx + 40]
    .byte 0x48,0x8d,0x94,0x24,0x10,0x01,0x00,0x00 # lea rdx, [rsp + 272]
    .byte 0x48,0x89,0x54,0x24,0x30             # mov qword ptr [rsp + 48], rdx
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_dx_d_s_c043580e-.-4 # lea r9, [rip + W_dx_d_s_c043580e]
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    jmp .LBB4_159
.LBB4_200:
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x01,0x00,0x00 # lea rcx, [rsp + 448]
    .byte 0x49,0x39,0xcf                       # cmp r15, rcx
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x84,0xc8                            # test al, cl
    je .LBB4_202
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
.LBB4_202:
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    .byte 0x48,0x8b,0xb4,0x24,0xb0,0x00,0x00,0x00 # mov rsi, qword ptr [rsp + 176]
    .byte 0x4c,0x8b,0xa4,0x24,0x98,0x00,0x00,0x00 # mov r12, qword ptr [rsp + 152]
    jne .LBB4_204
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB4_204:
    .byte 0x8b,0x1d ; .long g_app+15104-.-4    # mov ebx, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x85,0xdb                            # test ebx, ebx
    jle .LBB4_217
    .byte 0x48,0x8b,0x3d ; .long g_app+15096-.-4 # mov rdi, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0xf3,0x0f,0x7f,0x05 ; .long g_app+15096-.-4 # movdqu xmmword ptr [rip + g_app+15096 (retired_thumbs)], xmm0
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB4_207
.LBB4_206:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB4_207:
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB4_210
    .byte 0x89,0xdb                            # mov ebx, ebx
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
.LBB4_209:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xff                  # mov rcx, qword ptr [rdi + 8*r15]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x4c,0x39,0xfb                       # cmp rbx, r15
    jne .LBB4_209
.LBB4_210:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x22,0x05 ; .long g_app+14944-.-4    # and al, byte ptr [rip + g_app+14944 (thumb_cs_ready)]
    .byte 0xa8,0x01                            # test al, 1
    je .LBB4_212
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
.LBB4_212:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x44,0x89,0x64,0x24,0x20             # mov dword ptr [rsp + 32], r12d
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 168]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4c,0x8b,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 160]
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x19,0x00,0x00 # lea rdx, [rsp + 6592]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB4_213:
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
.LBB4_214:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB4_215:
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6664]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB4_255
    .byte 0x0f,0x28,0xb4,0x24,0x10,0x1a,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 6672]
    .byte 0x0f,0x28,0xbc,0x24,0x20,0x1a,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 6688]
    .byte 0x44,0x0f,0x28,0x84,0x24,0x30,0x1a,0x00,0x00 # movaps xmm8, xmmword ptr [rsp + 6704]
    .byte 0x44,0x0f,0x28,0x8c,0x24,0x40,0x1a,0x00,0x00 # movaps xmm9, xmmword ptr [rsp + 6720]
    .byte 0x44,0x0f,0x28,0x94,0x24,0x50,0x1a,0x00,0x00 # movaps xmm10, xmmword ptr [rsp + 6736]
    .byte 0x44,0x0f,0x28,0x9c,0x24,0x60,0x1a,0x00,0x00 # movaps xmm11, xmmword ptr [rsp + 6752]
    .byte 0x44,0x0f,0x28,0xa4,0x24,0x70,0x1a,0x00,0x00 # movaps xmm12, xmmword ptr [rsp + 6768]
    .byte 0x44,0x0f,0x28,0xac,0x24,0x80,0x1a,0x00,0x00 # movaps xmm13, xmmword ptr [rsp + 6784]
    .byte 0x44,0x0f,0x28,0xb4,0x24,0x90,0x1a,0x00,0x00 # movaps xmm14, xmmword ptr [rsp + 6800]
    .byte 0x44,0x0f,0x28,0xbc,0x24,0xa0,0x1a,0x00,0x00 # movaps xmm15, xmmword ptr [rsp + 6816]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x1a,0x00,0x00   # add rsp, 6840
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
.LBB4_217:
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    je .LBB4_206
    jmp .LBB4_207
.LBB4_220:
    .byte 0x39,0xd1                            # cmp ecx, edx
    jge .LBB4_55
    .byte 0x3b,0x0d ; .long g_app+1204-.-4     # cmp ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    jne .LBB4_55
    .byte 0x48,0x8b,0x15 ; .long g_app+1176-.-4 # mov rdx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x05 ; .long g_app+1192-.-4 # mov r8, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x49,0x63,0x0c,0x88                  # movsxd rcx, dword ptr [r8 + 4*rcx]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x80,0xbc,0x0a,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdx + rcx + 1040], 0
    jne .LBB4_55
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x49,0x63,0x0c,0x88                  # movsxd rcx, dword ptr [r8 + 4*rcx]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x80,0xbc,0x0a,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdx + rcx + 1040], 0
    jne .LBB4_55
    .byte 0x89,0xc6                            # mov esi, eax
    .byte 0xe8 ; .long xdb_begin-.-4           # call xdb_begin
    .byte 0x84,0xc0                            # test al, al
    je .LBB4_55
    .byte 0x48,0x8d,0x3d ; .long g_app+14896-.-4 # lea rdi, [rip + g_app+14896 (thumb_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x8b,0x05 ; .long thumb_grid_proc.drag_idx-.-4 # mov eax, dword ptr [rip + thumb_grid_proc.drag_idx]
    .byte 0x44,0x8b,0x0d ; .long g_app+1204-.-4 # mov r9d, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x44,0x8b,0x05 ; .long g_app+1200-.-4 # mov r8d, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0x74,0x24,0x28                  # mov dword ptr [rsp + 40], esi
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xe8 ; .long xbrowser_reorder-.-4    # call xbrowser_reorder
    .byte 0x89,0x05 ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], eax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB4_252
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB4_228
.LBB4_227:
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x4c,0x63,0xc0                       # movsxd r8, eax
    .byte 0x4c,0x39,0xc6                       # cmp rsi, r8
    jge .LBB4_252
.LBB4_228:  # inner loop
    .byte 0x4c,0x63,0x04,0xb2                  # movsxd r8, dword ptr [rdx + 4*rsi]
    .byte 0x4d,0x69,0xc0,0x58,0x04,0x00,0x00   # imul r8, r8, 1112
    .byte 0x42,0x80,0xbc,0x01,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + r8 + 1040], 0
    jne .LBB4_227
    .byte 0x4c,0x01,0xc1                       # add rcx, r8
    .byte 0x41,0x8d,0x79,0x01                  # lea edi, [r9 + 1]
    .byte 0x44,0x89,0x89,0x38,0x04,0x00,0x00   # mov dword ptr [rcx + 1080], r9d
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    # kill: def $r9d killed $r9d killed $r9
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    jmp .LBB4_227
.LBB4_230:
    .byte 0x0f,0xb6,0x93,0x30,0x04,0x00,0x00   # movzx edx, byte ptr [rbx + 1072]
    .byte 0x80,0xf2,0x01                       # xor dl, 1
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x84,0xc0                            # test al, al
    je .LBB4_237
    .byte 0x80,0xb3,0x30,0x04,0x00,0x00,0x01   # xor byte ptr [rbx + 1072], 1
    jmp .LBB4_95
.LBB4_234:
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x80,0x3c,0x30,0x01                  # cmp byte ptr [rax + rsi], 1
    jne .LBB4_242
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB4_214
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x0f,0xb6,0x0c,0x30                  # movzx ecx, byte ptr [rax + rsi]
    .byte 0x80,0xf1,0x01                       # xor cl, 1
    jmp .LBB4_242
.LBB4_237:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_tag_07de71a5-.-4 # lea rdx, [rip + W_Could_not_save_the_tag_07de71a5]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    jmp .LBB4_95
.LBB4_238:
    .byte 0x8b,0x05 ; .long g_app+1204-.-4     # mov eax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB4_241
    .byte 0x39,0xf8                            # cmp eax, edi
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0x0f,0x42,0xc8                       # cmovb ecx, eax
    .byte 0x0f,0x46,0xc7                       # cmovbe eax, edi
.LBB4_240:  # inner loop
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0xc6,0x04,0x0a,0x01                  # mov byte ptr [rdx + rcx], 1
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x39,0xc1                            # cmp ecx, eax
    jle .LBB4_240
.LBB4_241:
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
.LBB4_242:
    .byte 0x88,0x0c,0x30                       # mov byte ptr [rax + rsi], cl
    .byte 0x89,0x3d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], edi
    .byte 0x89,0x3d ; .long thumb_grid_proc.drag_idx-.-4 # mov dword ptr [rip + thumb_grid_proc.drag_idx], edi
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x80,0x3c,0x30,0x00                  # cmp byte ptr [rax + rsi], 0
    je .LBB4_245
    .byte 0x80,0xbb,0x10,0x04,0x00,0x00,0x00   # cmp byte ptr [rbx + 1040], 0
    jne .LBB4_251
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB4_250
    jmp .LBB4_251
.LBB4_245:
    .byte 0xc7,0x05 ; .long thumb_grid_proc.drag_idx-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + thumb_grid_proc.drag_idx], -1
    .byte 0xe8 ; .long clear_preview-.-4       # call clear_preview
    .byte 0xc7,0x05 ; .long g_app+1204-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+1204 (selected_vis)], -1
    .byte 0x48,0x63,0x05 ; .long g_app+1200-.-4 # movsxd rax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jle .LBB4_251
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x31,0xff                            # xor edi, edi
.LBB4_247:  # inner loop
    .byte 0x80,0x3c,0x39,0x01                  # cmp byte ptr [rcx + rdi], 1
    je .LBB4_249
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x39,0xf8                       # cmp rax, rdi
    jne .LBB4_247
    jmp .LBB4_251
.LBB4_249:
    .byte 0x89,0x3d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], edi
.LBB4_250:
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
.LBB4_251:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    jmp .LBB4_214
.LBB4_252:
    .byte 0xe8 ; .long xdb_end-.-4             # call xdb_end
    .byte 0x84,0xc0                            # test al, al
    jne .LBB4_254
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_new_order_7e14c4bb-.-4 # lea rdx, [rip + W_Could_not_save_the_new_order_7e14c4bb]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB4_254:
    .byte 0xc7,0x05 ; .long g_settings+288-.-8 ; .byte 0x05,0x00,0x00,0x00 # mov dword ptr [rip + g_settings+288 (sort_field)], 5
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB4_55
.LBB4_255:
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6664]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI4_0:
    .long .LBB4_3-.LJTI4_0
    .long .LBB4_49-.LJTI4_0
    .long .LBB4_41-.LJTI4_0
    .long .LBB4_25-.LJTI4_0
    .long .LBB4_29-.LJTI4_0
    .long .LBB4_25-.LJTI4_0
    .long .LBB4_48-.LJTI4_0
    .long .LBB4_25-.LJTI4_0
    .long .LBB4_25-.LJTI4_0
    .long .LBB4_56-.LJTI4_0
.LJTI4_1:
    .long .LBB4_59-.LJTI4_1
    .long .LBB4_90-.LJTI4_1
    .long .LBB4_89-.LJTI4_1
    .long .LBB4_91-.LJTI4_1
    .long .LBB4_93-.LJTI4_1
    .long .LBB4_92-.LJTI4_1
    .text
    .seh_endproc

# status_bar_proc(hwnd, msg, wp, lp)
    .def status_bar_proc; .scl 3; .type 32; .endef
    .p2align 2
status_bar_proc:
    .seh_proc status_bar_proc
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
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rax
    .byte 0x83,0xfa,0x14                       # cmp edx, 20
    je .LBB5_1
    .byte 0x83,0xfa,0x0f                       # cmp edx, 15
    jne .LBB5_6
    .byte 0x48,0x8d,0x94,0x24,0xa8,0x00,0x00,0x00 # lea rdx, [rsp + 168]
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0xff,0x15 ; .long __imp_BeginPaint-.-4 # call qword ptr [rip + __imp_BeginPaint]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0xb4,0x24,0x98,0x00,0x00,0x00 # lea rsi, [rsp + 152]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x44,0x8b,0xbc,0x24,0xa0,0x00,0x00,0x00 # mov r15d, dword ptr [rsp + 160]
    .byte 0x44,0x8b,0xb4,0x24,0xa4,0x00,0x00,0x00 # mov r14d, dword ptr [rsp + 164]
    .byte 0x48,0x89,0xdf                       # mov rdi, rbx
    .byte 0x48,0x89,0x5c,0x24,0x60             # mov qword ptr [rsp + 96], rbx
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleDC-.-4 # call qword ptr [rip + __imp_CreateCompatibleDC]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x41,0x83,0xfe,0x02                  # cmp r14d, 2
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x45,0x0f,0x4d,0xc6                  # cmovge r8d, r14d
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x41,0x83,0xff,0x02                  # cmp r15d, 2
    .byte 0x41,0x0f,0x4d,0xd7                  # cmovge edx, r15d
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_CreateCompatibleBitmap-.-4 # call qword ptr [rip + __imp_CreateCompatibleBitmap]
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0x48,0x8b,0x3d ; .long __imp_SelectObject-.-4 # mov rdi, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+80-.-4 # mov r8, qword ptr [rip + g_theme+80]
    .byte 0x4c,0x8b,0x25 ; .long __imp_FillRect-.-4 # mov r12, qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0xc7,0x84,0x24,0x88,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 136], 0
    .byte 0x44,0x89,0xbc,0x24,0x90,0x00,0x00,0x00 # mov dword ptr [rsp + 144], r15d
    .byte 0xc7,0x84,0x24,0x94,0x00,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 148], 1
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x8d,0x94,0x24,0x88,0x00,0x00,0x00 # lea rdx, [rsp + 136]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_SetBkMode-.-4 # call qword ptr [rip + __imp_SetBkMode]
    .byte 0x48,0x8b,0x15 ; .long g_theme+128-.-4 # mov rdx, qword ptr [rip + g_theme+128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x89,0x74,0x24,0x50             # mov qword ptr [rsp + 80], r14
    .byte 0x41,0x8d,0x7e,0xff                  # lea edi, [r14 - 1]
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x48,0xb8,0x08,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # movabs rax, 8589934600
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0xcc,0x00,0x00,0x00 # mov dword ptr [rsp + 128], 204
    .byte 0x89,0xbc,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], edi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0xc7,0x44,0x24,0x20,0x24,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32804
    .byte 0x48,0x8d,0x15 ; .long g_app+12842-.-4 # lea rdx, [rip + g_app+12842 (status_parts)]
    .byte 0x4c,0x8d,0x4c,0x24,0x78             # lea r9, [rsp + 120]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x41,0x8d,0x6e,0xfc                  # lea ebp, [r14 - 4]
    .byte 0x41,0x8d,0x87,0xfc,0xfe,0xff,0xff   # lea eax, [r15 - 260]
    .byte 0x3d,0x7d,0x01,0x00,0x00             # cmp eax, 381
    .byte 0x41,0xbe,0x7c,0x01,0x00,0x00        # mov r14d, 380
    .byte 0x44,0x0f,0x4d,0xf0                  # cmovge r14d, eax
    .byte 0x48,0xb8,0xd2,0x00,0x00,0x00,0x04,0x00,0x00,0x00 # movabs rax, 17179869394
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0xd3,0x00,0x00,0x00 # mov dword ptr [rsp + 128], 211
    .byte 0x89,0xac,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], ebp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0xb8,0xda,0x00,0x00,0x00,0x02,0x00,0x00,0x00 # movabs rax, 8589934810
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x44,0x01,0x00,0x00 # mov dword ptr [rsp + 128], 324
    .byte 0x89,0xbc,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], edi
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x35 ; .long __imp_SetTextColor-.-4 # mov rsi, qword ptr [rip + __imp_SetTextColor]
    .byte 0xff,0xd6                            # call rsi
    .byte 0xc7,0x44,0x24,0x20,0x24,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32804
    .byte 0x48,0x8d,0x15 ; .long g_app+13354-.-4 # lea rdx, [rip + g_app+13354]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4c,0x8d,0x6c,0x24,0x78             # lea r13, [rsp + 120]
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0xb8,0x4a,0x01,0x00,0x00,0x04,0x00,0x00,0x00 # movabs rax, 17179869514
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x4b,0x01,0x00,0x00 # mov dword ptr [rsp + 128], 331
    .byte 0x89,0xac,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], ebp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0xb8,0x52,0x01,0x00,0x00,0x02,0x00,0x00,0x00 # movabs rax, 8589934930
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x41,0x8d,0x46,0xfa                  # lea eax, [r14 - 6]
    .byte 0x89,0x84,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], eax
    .byte 0x89,0xbc,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], edi
    .byte 0x8b,0x15 ; .long g_theme+28-.-4     # mov edx, dword ptr [rip + g_theme+28]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0xd6                            # call rsi
    .byte 0xc7,0x44,0x24,0x20,0x24,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32804
    .byte 0x48,0x8d,0x15 ; .long g_app+13866-.-4 # lea rdx, [rip + g_app+13866]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x44,0x89,0x74,0x24,0x78             # mov dword ptr [rsp + 120], r14d
    .byte 0xc7,0x44,0x24,0x7c,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 4
    .byte 0x41,0x8d,0x46,0x01                  # lea eax, [r14 + 1]
    .byte 0x89,0x84,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], eax
    .byte 0x89,0xac,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], ebp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+104-.-4 # mov r8, qword ptr [rip + g_theme+104]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8d,0x54,0x24,0x78             # lea rdx, [rsp + 120]
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x41,0x83,0xc6,0x08                  # add r14d, 8
    .byte 0x44,0x89,0x74,0x24,0x78             # mov dword ptr [rsp + 120], r14d
    .byte 0xc7,0x44,0x24,0x7c,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 2
    .byte 0x41,0x8d,0x47,0xfa                  # lea eax, [r15 - 6]
    .byte 0x89,0x84,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], eax
    .byte 0x89,0xbc,0x24,0x84,0x00,0x00,0x00   # mov dword ptr [rsp + 132], edi
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0xd6                            # call rsi
    .byte 0xc7,0x44,0x24,0x20,0x24,0x80,0x00,0x00 # mov dword ptr [rsp + 32], 32804
    .byte 0x48,0x8d,0x15 ; .long g_app+14378-.-4 # lea rdx, [rip + g_app+14378]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x4d,0x89,0xe9                       # mov r9, r13
    .byte 0xff,0x15 ; .long __imp_DrawTextW-.-4 # call qword ptr [rip + __imp_DrawTextW]
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0x8b,0x44,0x24,0x50             # mov rax, qword ptr [rsp + 80]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x40,0x20,0x00,0xcc,0x00 # mov dword ptr [rsp + 64], 13369376
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 0
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xff,0x15 ; .long __imp_BitBlt-.-4   # call qword ptr [rip + __imp_BitBlt]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x8b,0x54,0x24,0x58             # mov rdx, qword ptr [rsp + 88]
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x8b,0x4c,0x24,0x68             # mov rcx, qword ptr [rsp + 104]
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x8d,0x94,0x24,0xa8,0x00,0x00,0x00 # lea rdx, [rsp + 168]
    .byte 0xff,0x15 ; .long __imp_EndPaint-.-4 # call qword ptr [rip + __imp_EndPaint]
    jmp .LBB5_4
.LBB5_1:
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
.LBB5_4:
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 240]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB5_5
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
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
.LBB5_6:
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 240]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x4c,0x8b,0x15 ; .long __security_cookie-.-4 # mov r10, qword ptr [rip + __security_cookie]
    .byte 0x49,0x39,0xc2                       # cmp r10, rax
    jne .LBB5_5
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
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB5_5:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 240]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# main_wndproc(hwnd, msg, wp, lp)
    .def main_wndproc; .scl 3; .type 32; .endef
    .globl __xmm@0000000000000000ffffffff0000fffe

    .section .rdata,"dr",discard,__xmm@0000000000000000ffffffff0000fffe
    .p2align 4, 0x0
__xmm@0000000000000000ffffffff0000fffe:
    .long 65534                           # 0xfffe
    .long 4294967295                      # 0xffffffff
    .zero 4
    .zero 4
    .globl __xmm@000007d300000579000007da000005df

    .section .rdata,"dr",discard,__xmm@000007d300000579000007da000005df
    .p2align 4, 0x0
__xmm@000007d300000579000007da000005df:
    .long 1503                            # 0x5df
    .long 2010                            # 0x7da
    .long 1401                            # 0x579
    .long 2003                            # 0x7d3
    .globl __xmm@000007d4000005dd000003f0000003ee

    .section .rdata,"dr",discard,__xmm@000007d4000005dd000003f0000003ee
    .p2align 4, 0x0
__xmm@000007d4000005dd000003f0000003ee:
    .long 1006                            # 0x3ee
    .long 1008                            # 0x3f0
    .long 1501                            # 0x5dd
    .long 2004                            # 0x7d4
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
main_wndproc:
    .seh_proc main_wndproc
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
    .byte 0xb8,0x78,0x1d,0x00,0x00             # mov eax, 7544
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 7544
    .seh_endprologue
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    # kill: def $edx killed $edx def $rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x70,0x1d,0x00,0x00 # mov qword ptr [rsp + 7536], rax
    .byte 0x48,0xc7,0x84,0x24,0x98,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 152], 0
    .byte 0x48,0x8d,0x84,0x24,0x98,0x00,0x00,0x00 # lea rax, [rsp + 152]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    # kill: def $edx killed $edx killed $rdx
    .byte 0xe8 ; .long xtheme_handle_menubar_msg-.-4 # call xtheme_handle_menubar_msg
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_4
    .byte 0x48,0x8b,0x84,0x24,0x98,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 152]
    jmp .LBB6_2
.LBB6_4:
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x81,0xfa,0x30,0x02,0x00,0x00        # cmp edx, 560
    jg .LBB6_11
    .byte 0x8d,0x42,0xff                       # lea eax, [rdx - 1]
    .byte 0x83,0xf8,0x4d                       # cmp eax, 77
    ja .LBB6_19
    .byte 0x48,0x8d,0x0d ; .long .LJTI6_0-.-4  # lea rcx, [rip + .LJTI6_0]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB6_7:
    .byte 0x48,0x89,0x35 ; .long g_app-.-4     # mov qword ptr [rip + g_app], rsi
    .byte 0x41,0xbc,0x06,0x00,0x00,0x00        # mov r12d, 6
    .byte 0x48,0x8b,0x3d ; .long g_app+8-.-4   # mov rdi, qword ptr [rip + g_app+8 (hInst)]
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x8d,0x2d ; .long .L__const.main_wndproc.tbtns-.-4 # lea rbp, [rip + .L__const.main_wndproc.tbtns]
    .byte 0x48,0x8d,0x1d ; .long W_BUTTON_474b80ab-.-4 # lea rbx, [rip + W_BUTTON_474b80ab]
    jmp .LBB6_9
.LBB6_8:
    .byte 0x45,0x01,0xfc                       # add r12d, r15d
    .byte 0x41,0x83,0xc4,0x03                  # add r12d, 3
    .byte 0x49,0x83,0xc5,0x10                  # add r13, 16
    .byte 0x49,0x81,0xfd,0xe0,0x00,0x00,0x00   # cmp r13, 224
    je .LBB6_78
.LBB6_9:  # inner loop
    .byte 0x49,0x63,0x44,0x2d,0x08             # movsxd rax, dword ptr [r13 + rbp + 8]
    .byte 0x45,0x8b,0x7c,0x2d,0x0c             # mov r15d, dword ptr [r13 + rbp + 12]
    .byte 0x4d,0x8b,0x44,0x2d,0x00             # mov r8, qword ptr [r13 + rbp]
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x44,0x89,0x64,0x24,0x20             # mov dword ptr [rsp + 32], r12d
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x28,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 5
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x49,0x81,0xfd,0xc0,0x00,0x00,0x00   # cmp r13, 192
    jne .LBB6_8
    .byte 0x4c,0x89,0x35 ; .long g_app+72-.-4  # mov qword ptr [rip + g_app+72 (btn_theme)], r14
    jmp .LBB6_8
.LBB6_11:
    .byte 0x81,0xfa,0x09,0x80,0x00,0x00        # cmp edx, 32777
    jle .LBB6_22
    .byte 0x8d,0x82,0xf6,0x7f,0xff,0xff        # lea eax, [rdx - 32778]
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    ja .LBB6_204
    .byte 0x48,0x8d,0x0d ; .long .LJTI6_2-.-4  # lea rcx, [rip + .LJTI6_2]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB6_14:
    .byte 0xc6,0x05 ; .long g_app+7553-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+7553 (update_check_inflight)], 0
    .byte 0x48,0x83,0xfb,0x01                  # cmp rbx, 1
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB6_249
    .byte 0x80,0xbf,0x99,0x14,0x00,0x00,0x00   # cmp byte ptr [rdi + 5273], 0
    je .LBB6_238
    .byte 0xe8 ; .long pick_update_prompt_owner-.-4 # call pick_update_prompt_owner
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x05 ; .long g_app+7554-.-4     # or al, byte ptr [rip + g_app+7554 (update_prompt_open)]
    jne .LBB6_248
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_IsWindowEnabled-.-4 # call qword ptr [rip + __imp_IsWindowEnabled]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_248
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long handle_update_prompt-.-4 # call handle_update_prompt
    jmp .LBB6_249
.LBB6_19:
    .byte 0x8d,0x82,0xef,0xfe,0xff,0xff        # lea eax, [rdx - 273]
    .byte 0x83,0xf8,0x27                       # cmp eax, 39
    ja .LBB6_204
    .byte 0x48,0x8d,0x0d ; .long .LJTI6_1-.-4  # lea rcx, [rip + .LJTI6_1]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB6_21:
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme+44-.-4     # mov edx, dword ptr [rip + g_theme+44]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+88-.-4 # mov rax, qword ptr [rip + g_theme+88]
    jmp .LBB6_2
.LBB6_22:
    .byte 0x81,0xfa,0x31,0x02,0x00,0x00        # cmp edx, 561
    je .LBB6_188
    .byte 0x81,0xfa,0x32,0x02,0x00,0x00        # cmp edx, 562
    je .LBB6_189
    .byte 0x81,0xfa,0x33,0x02,0x00,0x00        # cmp edx, 563
    jne .LBB6_204
    .byte 0x4c,0x8d,0x84,0x24,0xc0,0x06,0x00,0x00 # lea r8, [rsp + 1728]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0x04,0x01,0x00,0x00        # mov r9d, 260
    .byte 0xff,0x15 ; .long __imp_DragQueryFileW-.-4 # call qword ptr [rip + __imp_DragQueryFileW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_244
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB6_244
    .byte 0xa8,0x10                            # test al, 16
    jne .LBB6_242
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    jmp .LBB6_243
.LBB6_29:
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme-.-4        # mov edx, dword ptr [rip + g_theme]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+56-.-4 # mov rax, qword ptr [rip + g_theme+56]
    jmp .LBB6_2
.LBB6_30:
    .byte 0x48,0x8b,0x47,0x08                  # mov rax, qword ptr [rdi + 8]
    .byte 0x48,0x3d,0xe7,0x07,0x00,0x00        # cmp rax, 2023
    je .LBB6_228
    .byte 0x48,0x3d,0xe6,0x07,0x00,0x00        # cmp rax, 2022
    jne .LBB6_245
    .byte 0x83,0x7f,0x10,0xf4                  # cmp dword ptr [rdi + 16], -12
    jne .LBB6_245
    .byte 0x8b,0x47,0x18                       # mov eax, dword ptr [rdi + 24]
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    je .LBB6_269
    .byte 0x3d,0x01,0x00,0x01,0x00             # cmp eax, 65537
    jne .LBB6_245
    .byte 0x48,0x8b,0x47,0x38                  # mov rax, qword ptr [rdi + 56]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    je .LBB6_284
    .byte 0x48,0x83,0xf8,0x03                  # cmp rax, 3
    jne .LBB6_245
    .byte 0x8b,0x0d ; .long g_theme+20-.-4     # mov ecx, dword ptr [rip + g_theme+20]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xf3,0x0f,0x6f,0x47,0x28             # movdqu xmm0, xmmword ptr [rdi + 40]
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x06,0x00,0x00 # movdqa xmmword ptr [rsp + 1728], xmm0
    .byte 0x8b,0x84,0x24,0xcc,0x06,0x00,0x00   # mov eax, dword ptr [rsp + 1740]
    .byte 0x03,0x84,0x24,0xc4,0x06,0x00,0x00   # add eax, dword ptr [rsp + 1732]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x1f                       # shr ecx, 31
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0xd1,0xf9                            # sar ecx
    .byte 0x8d,0x41,0xfe                       # lea eax, [rcx - 2]
    .byte 0x89,0x84,0x24,0xc4,0x06,0x00,0x00   # mov dword ptr [rsp + 1732], eax
    .byte 0x83,0xc1,0x02                       # add ecx, 2
    .byte 0x89,0x8c,0x24,0xcc,0x06,0x00,0x00   # mov dword ptr [rsp + 1740], ecx
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x06,0x00,0x00 # lea rdx, [rsp + 1728]
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    jmp .LBB6_2
.LBB6_38:
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
.LBB6_39:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long save_window_placement-.-4 # call save_window_placement
.LBB6_40:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB6_245
.LBB6_41:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xtheme_draw_button-.-4  # call xtheme_draw_button
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB6_2
.LBB6_42:
    .byte 0xe8 ; .long layout_main_window-.-4  # call layout_main_window
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_218
    .byte 0x48,0x83,0xfb,0x02                  # cmp rbx, 2
    je .LBB6_46
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    jne .LBB6_2
    .byte 0x80,0x3d ; .long g_app+15116-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+15116 (last_was_maximized)], 0
    je .LBB6_2
.LBB6_46:
    .byte 0x48,0x83,0xfb,0x02                  # cmp rbx, 2
    .byte 0x0f,0x94,0x05 ; .long g_app+15116-.-4 # sete byte ptr [rip + g_app+15116 (last_was_maximized)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long save_window_placement-.-4 # call save_window_placement
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_47:
    .byte 0x48,0x8b,0x3d ; .long __imp_KillTimer-.-4 # mov rdi, qword ptr [rip + __imp_KillTimer]
    .byte 0xba,0x59,0x00,0x00,0x00             # mov edx, 89
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0xc6,0x05 ; .long g_app+12840-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+12840 (has_deferred_update)], 0
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x87,0x05 ; .long g_app+15056-.-4    # xchg dword ptr [rip + g_app+15056 (thumb_stop)], eax
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB6_49
    .byte 0x48,0x8d,0x3d ; .long g_app+14896-.-4 # lea rdi, [rip + g_app+14896 (thumb_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15052-.-4    # inc dword ptr [rip + g_app+15052 (thumb_gen)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
.LBB6_49:
    .byte 0x8b,0x05 ; .long g_app+15048-.-4    # mov eax, dword ptr [rip + g_app+15048 (thumb_worker_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_54
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x1d ; .long g_app-.-4     # lea rbx, [rip + g_app]
    .byte 0x4c,0x8b,0x35 ; .long __imp_WaitForSingleObject-.-4 # mov r14, qword ptr [rip + __imp_WaitForSingleObject]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CloseHandle-.-4 # mov r15, qword ptr [rip + __imp_CloseHandle]
    jmp .LBB6_52
.LBB6_51:
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x48,0x39,0xcf                       # cmp rdi, rcx
    jge .LBB6_54
.LBB6_52:  # inner loop
    .byte 0x48,0x8b,0x8c,0xfb,0x68,0x3a,0x00,0x00 # mov rcx, qword ptr [rbx + 8*rdi + 14952]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_51
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x8b,0x8c,0xfb,0x68,0x3a,0x00,0x00 # mov rcx, qword ptr [rbx + 8*rdi + 14952]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0xc7,0x84,0xfb,0x68,0x3a,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rbx + 8*rdi + 14952], 0
    .byte 0x8b,0x05 ; .long g_app+15048-.-4    # mov eax, dword ptr [rip + g_app+15048 (thumb_worker_count)]
    jmp .LBB6_51
.LBB6_54:
    .byte 0xc7,0x05 ; .long g_app+15048-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15048 (thumb_worker_count)], 0
    .byte 0xe8 ; .long thumb_drain_retired_ui-.-4 # call thumb_drain_retired_ui
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 0
    je .LBB6_56
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_DeleteCriticalSection-.-4 # call qword ptr [rip + __imp_DeleteCriticalSection]
    .byte 0xc6,0x05 ; .long g_app+14944-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+14944 (thumb_cs_ready)], 0
.LBB6_56:
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB6_63
    .byte 0x48,0x8d,0x3d ; .long g_app+15120-.-4 # lea rdi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xc6,0x05 ; .long g_app+15184-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+15184 (prev_stop)], 1
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8d,0x0d ; .long g_app+15160-.-4 # lea rcx, [rip + g_app+15160 (prev_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
    .byte 0x48,0x8b,0x0d ; .long g_app+15176-.-4 # mov rcx, qword ptr [rip + g_app+15176 (prev_thread)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_59
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0xff,0x15 ; .long __imp_WaitForSingleObject-.-4 # call qword ptr [rip + __imp_WaitForSingleObject]
    .byte 0x48,0x8b,0x0d ; .long g_app+15176-.-4 # mov rcx, qword ptr [rip + g_app+15176 (prev_thread)]
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0xc7,0x05 ; .long g_app+15176-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15176 (prev_thread)], 0
.LBB6_59:
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x12,0x80,0x00,0x00        # mov r8d, 32786
    .byte 0x41,0xb9,0x12,0x80,0x00,0x00        # mov r9d, 32786
    .byte 0xff,0x15 ; .long __imp_PeekMessageW-.-4 # call qword ptr [rip + __imp_PeekMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_62
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x4c,0x8b,0x35 ; .long __imp_PeekMessageW-.-4 # mov r14, qword ptr [rip + __imp_PeekMessageW]
.LBB6_61:  # inner loop
    # WM_QUIT bypasses the preview filter. WM_DESTROY posts it again after cleanup.
    .byte 0x81,0x7f,0x08,0x12,0x80,0x00,0x00   # cmp dword ptr [rdi+8], WM_APP_PREVIEW_READY
    jne .LnextPreview
    .byte 0x48,0x8b,0x9c,0x24,0xd8,0x06,0x00,0x00 # mov rbx, qword ptr [rsp + 1752]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LnextPreview
    .byte 0x48,0x8b,0x8b,0x18,0x02,0x00,0x00   # mov rcx, qword ptr [rbx + 536]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x8b,0x93,0x40,0x12,0x00,0x00        # mov edx, dword ptr [rbx + 4672]
    .byte 0x48,0x8b,0x8b,0x38,0x12,0x00,0x00   # mov rcx, qword ptr [rbx + 4664]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long free-.-4                # call free
.LnextPreview:
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x12,0x80,0x00,0x00        # mov r8d, 32786
    .byte 0x41,0xb9,0x12,0x80,0x00,0x00        # mov r9d, 32786
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_61
.LBB6_62:
    .byte 0x48,0x8d,0x0d ; .long g_app+15120-.-4 # lea rcx, [rip + g_app+15120 (prev_cs)]
    .byte 0xff,0x15 ; .long __imp_DeleteCriticalSection-.-4 # call qword ptr [rip + __imp_DeleteCriticalSection]
    .byte 0xc6,0x05 ; .long g_app+15168-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15168 (prev_cs_ready)], 0
.LBB6_63:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_66
    .byte 0x80,0x3d ; .long g_app+15064-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+15064 (thumb_repaint_timer_active)], 0
    je .LBB6_66
    .byte 0xba,0x58,0x00,0x00,0x00             # mov edx, 88
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0xc6,0x05 ; .long g_app+15064-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15064 (thumb_repaint_timer_active)], 0
.LBB6_66:
    .byte 0xe8 ; .long thumb_destroy_grid_gdi-.-4 # call thumb_destroy_grid_gdi
    .byte 0x48,0x8b,0x0d ; .long g_app+15728-.-4 # mov rcx, qword ptr [rip + g_app+15728 (thumb_buf_dc)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x15 ; .long g_app+15744-.-4 # mov rdx, qword ptr [rip + g_app+15744 (thumb_buf_old)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x41,0x20,0xc0                       # and r8b, al
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB6_68
    .byte 0xff,0x15 ; .long __imp_SelectObject-.-4 # call qword ptr [rip + __imp_SelectObject]
.LBB6_68:
    .byte 0x48,0x8b,0x0d ; .long g_app+15736-.-4 # mov rcx, qword ptr [rip + g_app+15736 (thumb_buf_bm)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_70
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15736-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15736 (thumb_buf_bm)], 0
.LBB6_70:
    .byte 0x48,0x8b,0x0d ; .long g_app+15728-.-4 # mov rcx, qword ptr [rip + g_app+15728 (thumb_buf_dc)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_72
    .byte 0xff,0x15 ; .long __imp_DeleteDC-.-4 # call qword ptr [rip + __imp_DeleteDC]
    .byte 0x48,0xc7,0x05 ; .long g_app+15728-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15728 (thumb_buf_dc)], 0
.LBB6_72:
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_74
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
.LBB6_74:
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long tree_free_params-.-4    # call tree_free_params
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x83,0x3d ; .long g_app+1184-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1184 (all_count)], 0
    jle .LBB6_77
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xff                            # xor edi, edi
.LBB6_76:  # inner loop
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x8c,0x30,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [rax + rsi + 1088]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x63,0x05 ; .long g_app+1184-.-4 # movsxd rax, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x48,0x81,0xc6,0x58,0x04,0x00,0x00   # add rsi, 1112
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jl .LBB6_76
.LBB6_77:
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_PostQuitMessage-.-4 # call qword ptr [rip + __imp_PostQuitMessage]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_78:
    .byte 0x48,0x89,0xfd                       # mov rbp, rdi
    .byte 0x48,0x89,0x7c,0x24,0x50             # mov qword ptr [rsp + 80], rdi
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xdf,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2015
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0xa4,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 420
    .byte 0xc7,0x44,0x24,0x28,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 5
    .byte 0xc7,0x44,0x24,0x20,0x02,0x03,0x00,0x00 # mov dword ptr [rsp + 32], 770
    .byte 0x4c,0x8d,0x25 ; .long W_EDIT_dadb7f0d-.-4 # lea r12, [rip + W_EDIT_dadb7f0d]
    .byte 0x48,0x8d,0x1d ; .long A_data_66d982d3-.-4 # lea rbx, [rip + A_data_66d982d3]
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x80,0x00,0x80,0x50        # mov r9d, 1350566016
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateWindowExW-.-4 # mov r15, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+16-.-4  # mov qword ptr [rip + g_app+16 (addr_edit)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe0,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2016
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x2a,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 42
    .byte 0xc7,0x44,0x24,0x28,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 5
    .byte 0xc7,0x44,0x24,0x20,0xb0,0x04,0x00,0x00 # mov dword ptr [rsp + 32], 1200
    .byte 0x4c,0x8d,0x35 ; .long W_BUTTON_474b80ab-.-4 # lea r14, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Go_bbf0178a-.-4 # lea r8, [rip + W_Go_bbf0178a]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x26,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 38
    .byte 0xc7,0x44,0x24,0x28,0x27,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 39
    .byte 0xc7,0x44,0x24,0x20,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 8
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long W_Filter_eb8a9fc1-.-4 # lea r8, [rip + W_Filter_eb8a9fc1]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe1,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2017
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x96,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 150
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 48
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x80,0x00,0x80,0x50        # mov r9d, 1350566016
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+24-.-4  # mov qword ptr [rip + g_app+24 (filter_edit)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe2,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2018
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x62,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 98
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0xd0,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 208
    .byte 0x4c,0x8d,0x05 ; .long W_Tagged_Only_6023cf94-.-4 # lea r8, [rip + W_Tagged_Only_6023cf94]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+32-.-4  # mov qword ptr [rip + g_app+32 (chk_tagged)], rax
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe3,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2019
    .byte 0xc7,0x44,0x24,0x38,0xa0,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 160
    .byte 0xc7,0x44,0x24,0x30,0x4b,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 75
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0x38,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 312
    .byte 0x4c,0x8d,0x25 ; .long W_COMBOBOX_64185edf-.-4 # lea r12, [rip + W_COMBOBOX_64185edf]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x03,0x00,0x00,0x50        # mov r9d, 1342177283
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+40-.-4  # mov qword ptr [rip + g_app+40 (cmb_rating)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_All_71fefd7f-.-4 # lea r9, [rip + W_All_71fefd7f]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_1_2f1f2585-.-4 # lea r9, [rip + W_1_2f1f2585]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_2_69f30e08-.-4 # lea r9, [rip + W_2_69f30e08]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_3_fe199d1e-.-4 # lea r9, [rip + W_3_fe199d1e]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_4_cc556af9-.-4 # lea r9, [rip + W_4_cc556af9]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x4c,0x8d,0x0d ; .long W_5_a08c15d3-.-4 # lea r9, [rip + W_5_a08c15d3]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe4,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2020
    .byte 0xc7,0x44,0x24,0x38,0xb4,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 180
    .byte 0xc7,0x44,0x24,0x30,0x7a,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 122
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0x8a,0x01,0x00,0x00 # mov dword ptr [rsp + 32], 394
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x03,0x00,0x00,0x50        # mov r9d, 1342177283
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+48-.-4  # mov qword ptr [rip + g_app+48 (cmb_sort)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Name_7184f9f9-.-4 # lea r9, [rip + W_Sort_Name_7184f9f9]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Modified_386d1d26-.-4 # lea r9, [rip + W_Sort_Modified_386d1d26]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Size_3f89efa5-.-4 # lea r9, [rip + W_Sort_Size_3f89efa5]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Type_90f75c66-.-4 # lea r9, [rip + W_Sort_Type_90f75c66]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Rating_703ce1ce-.-4 # lea r9, [rip + W_Sort_Rating_703ce1ce]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0x4c,0x8d,0x0d ; .long W_Sort_Custom_0261665c-.-4 # lea r9, [rip + W_Sort_Custom_0261665c]
    .byte 0xba,0x43,0x01,0x00,0x00             # mov edx, 323
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x63,0x05 ; .long g_settings+288-.-4 # movsxd r8, dword ptr [rip + g_settings+288 (sort_field)]
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8d,0x05 ; .long W_Desc_5125aa89-.-4 # lea rax, [rip + W_Desc_5125aa89]
    .byte 0x4c,0x8d,0x05 ; .long W_Asc_c3740867-.-4 # lea r8, [rip + W_Asc_c3740867]
    .byte 0x80,0x3d ; .long g_settings+292-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+292 (sort_desc)], 0
    .byte 0x4c,0x0f,0x45,0xc0                  # cmovne r8, rax
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe5,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2021
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x30,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 48
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 522
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+56-.-4  # mov qword ptr [rip + g_app+56 (btn_sortdir)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x2e,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 46
    .byte 0xc7,0x44,0x24,0x28,0x27,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 39
    .byte 0xc7,0x44,0x24,0x20,0x48,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 584
    .byte 0x4c,0x8d,0x05 ; .long W_Thumb_38545e9f-.-4 # lea r8, [rip + W_Thumb_38545e9f]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe6,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2022
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x30,0x78,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 120
    .byte 0xc7,0x44,0x24,0x28,0x24,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 36
    .byte 0xc7,0x44,0x24,0x20,0x78,0x02,0x00,0x00 # mov dword ptr [rsp + 32], 632
    .byte 0x48,0x8d,0x15 ; .long W_msctls_trackbar32_5860ba6e-.-4 # lea rdx, [rip + W_msctls_trackbar32_5860ba6e]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x10,0x00,0x00,0x50        # mov r9d, 1342177296
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+64-.-4  # mov qword ptr [rip + g_app+64 (thumb_slider)], rax
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0xb9,0x60,0x00,0x18,0x01        # mov r9d, 18350176
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x06,0x04,0x00,0x00             # mov edx, 1030
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x63,0x0d ; .long g_settings+280-.-4 # movsxd r9, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x48,0x8b,0x0d ; .long g_app+64-.-4  # mov rcx, qword ptr [rip + g_app+64 (thumb_slider)]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x05,0x04,0x00,0x00             # mov edx, 1029
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xe7,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2023
    .byte 0xc7,0x44,0x24,0x38,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 100
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_SysTreeView32_d6a31fdb-.-4 # lea rdx, [rip + W_SysTreeView32_d6a31fdb]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x27,0x00,0x80,0x50        # mov r9d, 1350565927
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+80-.-4  # mov qword ptr [rip + g_app+80 (tree)], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+112-.-4 # mov r8, qword ptr [rip + g_theme+112]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x0e,0x00,0x00,0x00        # mov r8d, 14
    .byte 0xba,0x07,0x11,0x00,0x00             # mov edx, 4359
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xb8,0xe8,0x07,0x00,0x00        # mov r8d, 2024
    .byte 0xe8 ; .long xui_canvas_create-.-4   # call xui_canvas_create
    .byte 0x48,0x89,0x05 ; .long g_app+88-.-4  # mov qword ptr [rip + g_app+88 (preview_canvas)], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xea                       # mov rdx, rbp
    .byte 0x41,0xb8,0xe9,0x07,0x00,0x00        # mov r8d, 2025
    .byte 0xe8 ; .long xui_hist_create-.-4     # call xui_hist_create
    .byte 0x48,0x89,0x05 ; .long g_app+96-.-4  # mov qword ptr [rip + g_app+96 (histogram)], rax
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xea,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2026
    .byte 0xc7,0x44,0x24,0x38,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 100
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineThumbGridClass_009feb9c-.-4 # lea rdx, [rip + W_xImageMachineThumbGridClass_009feb9c]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x00,0x00,0xa1,0x50        # mov r9d, 1352728576
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+104-.-4 # mov qword ptr [rip + g_app+104 (thumb_grid)], rax
    .byte 0x48,0x89,0x6c,0x24,0x50             # mov qword ptr [rsp + 80], rbp
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0xeb,0x07,0x00,0x00 # mov qword ptr [rsp + 72], 2027
    .byte 0xc7,0x44,0x24,0x38,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 24
    .byte 0xc7,0x44,0x24,0x30,0x64,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 100
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineStatusBarClass_88bffa48-.-4 # lea rdx, [rip + W_xImageMachineStatusBarClass_88bffa48]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0x05 ; .long g_app+112-.-4 # mov qword ptr [rip + g_app+112 (statusbar)], rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_DragAcceptFiles-.-4 # call qword ptr [rip + __imp_DragAcceptFiles]
    .byte 0xc7,0x05 ; .long g_app+1204-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+1204 (selected_vis)], -1
    .byte 0x48,0xb8,0x00,0x00,0x00,0x00,0xff,0xff,0xff,0xff # movabs rax, -4294967296
    .byte 0x48,0x89,0x05 ; .long g_app+15080-.-4 # mov qword ptr [rip + g_app+15080 (ring_down)], rax
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_InitializeCriticalSection-.-4 # call qword ptr [rip + __imp_InitializeCriticalSection]
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_InitializeConditionVariable-.-4 # call qword ptr [rip + __imp_InitializeConditionVariable]
    .byte 0xc6,0x05 ; .long g_app+14944-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xff,0x15 ; .long __imp_GetSystemInfo-.-4 # call qword ptr [rip + __imp_GetSystemInfo]
    .byte 0x8b,0x84,0x24,0xe0,0x06,0x00,0x00   # mov eax, dword ptr [rsp + 1760]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xc1,0xe9,0x1f                       # shr ecx, 31
    .byte 0x01,0xc1                            # add ecx, eax
    .byte 0xd1,0xf9                            # sar ecx
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    .byte 0xb8,0x02,0x00,0x00,0x00             # mov eax, 2
    .byte 0x0f,0x4d,0xc1                       # cmovge eax, ecx
    .byte 0x83,0xf8,0x0c                       # cmp eax, 12
    .byte 0x41,0xbe,0x0c,0x00,0x00,0x00        # mov r14d, 12
    .byte 0x44,0x0f,0x4c,0xf0                  # cmovl r14d, eax
    .byte 0x44,0x89,0x35 ; .long g_app+15048-.-4 # mov dword ptr [rip + g_app+15048 (thumb_worker_count)], r14d
    .byte 0x48,0x8d,0x3d ; .long thumb_worker_thread-.-4 # lea rdi, [rip + thumb_worker_thread]
    .byte 0x4c,0x8b,0x3d ; .long __imp_CreateThread-.-4 # mov r15, qword ptr [rip + __imp_CreateThread]
    .byte 0x4c,0x8d,0x25 ; .long g_app-.-4     # lea r12, [rip + g_app]
    .byte 0x48,0x8b,0x2d ; .long __imp_SetThreadPriority-.-4 # mov rbp, qword ptr [rip + __imp_SetThreadPriority]
    jmp .LBB6_80
.LBB6_79:
    .byte 0x4b,0x89,0x9c,0xec,0x68,0x3a,0x00,0x00 # mov qword ptr [r12 + 8*r13 + 14952], rbx
    .byte 0x49,0xff,0xc5                       # inc r13
    .byte 0x4d,0x39,0xee                       # cmp r14, r13
    je .LBB6_82
.LBB6_80:  # inner loop
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_79
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0xff,0xd5                            # call rbp
    jmp .LBB6_79
.LBB6_82:
    .byte 0x48,0x8d,0x0d ; .long g_app+15120-.-4 # lea rcx, [rip + g_app+15120 (prev_cs)]
    .byte 0xff,0x15 ; .long __imp_InitializeCriticalSection-.-4 # call qword ptr [rip + __imp_InitializeCriticalSection]
    .byte 0x48,0x8d,0x0d ; .long g_app+15160-.-4 # lea rcx, [rip + g_app+15160 (prev_cv)]
    .byte 0xff,0x15 ; .long __imp_InitializeConditionVariable-.-4 # call qword ptr [rip + __imp_InitializeConditionVariable]
    .byte 0xc6,0x05 ; .long g_app+15168-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x05 ; .long preview_worker_thread-.-4 # lea r8, [rip + preview_worker_thread]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateThread-.-4 # call qword ptr [rip + __imp_CreateThread]
    .byte 0x48,0x89,0x05 ; .long g_app+15176-.-4 # mov qword ptr [rip + g_app+15176 (prev_thread)], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long rebuild_folder_tree-.-4 # call rebuild_folder_tree
    .byte 0xe8 ; .long refresh_favorites_menu-.-4 # call refresh_favorites_menu
    .byte 0xe8 ; .long sync_theme_ui-.-4       # call sync_theme_ui
    .byte 0xe8 ; .long layout_main_window-.-4  # call layout_main_window
    .byte 0xba,0x59,0x00,0x00,0x00             # mov edx, 89
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0xe0,0x93,0x04,0x00        # mov r8d, 300000
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_83:
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+56-.-4 # mov r8, qword ptr [rip + g_theme+56]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB6_2
.LBB6_84:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_245
    .byte 0x48,0x8d,0x15 ; .long W_ImmersiveColorSet_714dc195-.-4 # lea rdx, [rip + W_ImmersiveColorSet_714dc195]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_245
    .byte 0xe8 ; .long xtheme_refresh_system-.-4 # call xtheme_refresh_system
.LBB6_509:
    .byte 0xe8 ; .long sync_theme_ui-.-4       # call sync_theme_ui
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_87:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_204
    .byte 0x48,0x81,0x3f,0x47,0x4d,0x49,0x58   # cmp qword ptr [rdi], 1481198919
    jne .LBB6_204
    .byte 0x4c,0x8b,0x77,0x10                  # mov r14, qword ptr [rdi + 16]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB6_204
    .byte 0x8b,0x6f,0x08                       # mov ebp, dword ptr [rdi + 8]
    .byte 0x83,0xfd,0x02                       # cmp ebp, 2
    jb .LBB6_204
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xd1,0xed                            # shr ebp
    .byte 0x81,0xfd,0x03,0x01,0x00,0x00        # cmp ebp, 259
    .byte 0x41,0xb9,0x03,0x01,0x00,0x00        # mov r9d, 259
    .byte 0x44,0x0f,0x42,0xcd                  # cmovb r9d, ebp
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x48,0x8d,0x9c,0x24,0x68,0x1b,0x00,0x00 # lea rbx, [rsp + 7016]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB6_2
    .byte 0xe8 ; .long xui_fullscreen_get_active-.-4 # call xui_fullscreen_get_active
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_285
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    jmp .LBB6_94
.LBB6_95:
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_245
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB6_103
    .byte 0x48,0x8d,0x35 ; .long g_app+15120-.-4 # lea rsi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x8b,0x1f                            # mov ebx, dword ptr [rdi]
    .byte 0x8b,0x2d ; .long g_app+15188-.-4    # mov ebp, dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x39,0xeb                            # cmp ebx, ebp
    jne .LBB6_103
    .byte 0x48,0x83,0xbf,0x18,0x02,0x00,0x00,0x00 # cmp qword ptr [rdi + 536], 0
    je .LBB6_103
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+2244], 0
    jne .LBB6_103
    .byte 0x8b,0x05 ; .long g_app+1204-.-4     # mov eax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB6_103
    .byte 0x3b,0x05 ; .long g_app+1200-.-4     # cmp eax, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_103
    .byte 0x48,0x8d,0x77,0x10                  # lea rsi, [rdi + 16]
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x69,0xc8,0x58,0x04,0x00,0x00   # imul rcx, rax, 1112
    .byte 0x48,0x03,0x0d ; .long g_app+1176-.-4 # add rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_270
.LBB6_103:
    .byte 0x48,0x8b,0x8f,0x18,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 536]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x8b,0x97,0x40,0x12,0x00,0x00        # mov edx, dword ptr [rdi + 4672]
    .byte 0x48,0x8b,0x8f,0x38,0x12,0x00,0x00   # mov rcx, qword ptr [rdi + 4664]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    jmp .LBB6_249
.LBB6_104:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x83,0x3d ; .long g_app+1224-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1224 (session)], 0
    je .LBB6_2
    .byte 0x0f,0xb7,0x1d ; .long g_app+1724-.-4 # movzx ebx, word ptr [rip + g_app+1724]
    .byte 0xc6,0x84,0x24,0xb0,0x04,0x00,0x00,0x00 # mov byte ptr [rsp + 1200], 0
    .byte 0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 1728], 0
    .byte 0xc7,0x84,0x24,0x68,0x1b,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 7016], 0
    .byte 0x66,0x85,0xdb                       # test bx, bx
    je .LBB6_239
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x8d,0x94,0x24,0xb0,0x04,0x00,0x00 # lea rdx, [rsp + 1200]
    .byte 0x4c,0x8d,0x84,0x24,0xc0,0x06,0x00,0x00 # lea r8, [rsp + 1728]
    .byte 0x4c,0x8d,0x8c,0x24,0x68,0x1b,0x00,0x00 # lea r9, [rsp + 7016]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0x8b,0x84,0x24,0xc0,0x06,0x00,0x00   # mov eax, dword ptr [rsp + 1728]
    .byte 0x0f,0xb6,0x8c,0x24,0xb0,0x04,0x00,0x00 # movzx ecx, byte ptr [rsp + 1200]
    jmp .LBB6_240
.LBB6_107:
    .byte 0x66,0x83,0x3d ; .long g_app+15848-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+15848 (pending_open_path)], 0
    je .LBB6_245
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x4c,0x8d,0x25 ; .long g_app+15848-.-4 # lea r12, [rip + g_app+15848 (pending_open_path)]
    .byte 0x4c,0x8d,0x35 ; .long g_app+1224-.-4 # lea r14, [rip + g_app+1224 (session)]
    jmp .LBB6_112
.LBB6_109:
    .byte 0x8b,0x15 ; .long g_app+16368-.-4    # mov edx, dword ptr [rip + g_app+16368 (pending_show_cmd)]
    .byte 0x83,0xfa,0x01                       # cmp edx, 1
    .byte 0x83,0xd2,0x00                       # adc edx, 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
.LBB6_110:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
.LBB6_111:
    .byte 0x66,0x83,0x3d ; .long g_app+15848-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+15848 (pending_open_path)], 0
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    je .LBB6_2
.LBB6_112:  # loop
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x66,0xc7,0x05 ; .long g_app+15848-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_app+15848 (pending_open_path)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB6_246
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB6_116
    .byte 0x4c,0x8d,0x3d ; .long g_app+15120-.-4 # lea r15, [rip + g_app+15120 (prev_cs)]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB6_116:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_app+2256-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+2256 (preview_thumb)], 0
    .byte 0xf6,0xc3,0x10                       # test bl, 16
    jne .LBB6_139
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x8d,0x9c,0x24,0x68,0x1b,0x00,0x00 # lea rbx, [rsp + 7016]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_120
    .byte 0xff,0x15 ; .long __imp_GetWindowTextLengthW-.-4 # call qword ptr [rip + __imp_GetWindowTextLengthW]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_120
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
.LBB6_120:
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_123
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x01                  # cmp rax, 1
    je .LBB6_123
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB6_123:
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_126
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_126
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0xba,0x4e,0x01,0x00,0x00             # mov edx, 334
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB6_126:
    .byte 0x66,0x83,0xbc,0x24,0x68,0x1b,0x00,0x00,0x00 # cmp word ptr [rsp + 7016], 0
    je .LBB6_128
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x1b,0x00,0x00 # lea rcx, [rsp + 7016]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB6_128:
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x83,0xc0,0x02                       # add eax, 2
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_143
    .byte 0x41,0xbf,0xff,0xff,0xff,0xff        # mov r15d, -1
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB6_133
.LBB6_130:
    .byte 0x41,0x89,0xef                       # mov r15d, ebp
.LBB6_131:
    .byte 0x48,0x63,0xc5                       # movsxd rax, ebp
    .byte 0xff,0xc5                            # inc ebp
    .byte 0x4d,0x89,0x64,0xc5,0x00             # mov qword ptr [r13 + 8*rax], r12
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
.LBB6_132:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x49,0x39,0xce                       # cmp r14, rcx
    jge .LBB6_142
.LBB6_133:                              .byte 0x4c,0x8b,0x25 ; .long g_app+1176-.-4 # mov r12, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4a,0x63,0x0c,0xb1                  # movsxd rcx, dword ptr [rcx + 4*r14]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x41,0x80,0xbc,0x0c,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r12 + rcx + 1040], 0
    jne .LBB6_132
    .byte 0x49,0x01,0xcc                       # add r12, rcx
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    jns .LBB6_131
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_130
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB6_131
    .byte 0x66,0x83,0x3b,0x00                  # cmp word ptr [rbx], 0
    je .LBB6_131
    .byte 0x49,0x8d,0x8c,0x24,0x08,0x02,0x00,0x00 # lea rcx, [r12 + 520]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_131
    jmp .LBB6_130
.LBB6_139:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_109
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsIconic-.-4 # call qword ptr [rip + __imp_IsIconic]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_110
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x09,0x00,0x00,0x00             # mov edx, 9
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    jmp .LBB6_110
.LBB6_142:
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    .byte 0x4c,0x8d,0x25 ; .long g_app+15848-.-4 # lea r12, [rip + g_app+15848 (pending_open_path)]
    .byte 0x4c,0x8d,0x35 ; .long g_app+1224-.-4 # lea r14, [rip + g_app+1224 (session)]
    jns .LBB6_145
    jmp .LBB6_144
.LBB6_143:
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB6_144:
    .byte 0x48,0x63,0xc5                       # movsxd rax, ebp
    .byte 0x41,0x89,0xef                       # mov r15d, ebp
    .byte 0x8d,0x4d,0x01                       # lea ecx, [rbp + 1]
    .byte 0x49,0x89,0x7c,0xc5,0x00             # mov qword ptr [r13 + 8*rax], rdi
    .byte 0x89,0xcd                            # mov ebp, ecx
.LBB6_145:
    .byte 0x66,0x83,0x3d ; .long g_app+128-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+128 (current_folder)], 0
    .byte 0x48,0x8d,0x05 ; .long g_app+128-.-4 # lea rax, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x1b,0x00,0x00 # lea rcx, [rsp + 7016]
    .byte 0x48,0x0f,0x44,0xc1                  # cmove rax, rcx
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xe8 ; .long xui_fullscreen_open-.-4 # call xui_fullscreen_open
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x4c,0x24,0x68             # lea rcx, [rsp + 104]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x41,0xb9,0x12,0x00,0x00,0x00        # mov r9d, 18
    .byte 0xff,0x15 ; .long __imp_PeekMessageW-.-4 # call qword ptr [rip + __imp_PeekMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_257
    .byte 0x66,0x83,0x3d ; .long g_app+15848-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+15848 (pending_open_path)], 0
    je .LBB6_148
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x04,0x00,0x00 # lea rcx, [rsp + 1200]
    .byte 0xe8 ; .long xui_fullscreen_take_last_image-.-4 # call xui_fullscreen_take_last_image
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB6_111
.LBB6_148:
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x8d,0x9c,0x24,0xb0,0x04,0x00,0x00 # lea rbx, [rsp + 1200]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xui_fullscreen_get_last_path-.-4 # call xui_fullscreen_get_last_path
    .byte 0x66,0x83,0xbc,0x24,0xb0,0x04,0x00,0x00,0x00 # cmp word ptr [rsp + 1200], 0
    .byte 0x48,0x0f,0x44,0xdf                  # cmove rbx, rdi
    .byte 0x66,0x83,0x3d ; .long g_app+128-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+128 (current_folder)], 0
    .byte 0x4c,0x8d,0x3d ; .long g_app+128-.-4 # lea r15, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0x84,0x24,0x68,0x1b,0x00,0x00 # lea rax, [rsp + 7016]
    .byte 0x4c,0x0f,0x44,0xf8                  # cmove r15, rax
    .byte 0xe8 ; .long xui_fullscreen_was_modified-.-4 # call xui_fullscreen_was_modified
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x8d,0xac,0x24,0xa8,0x02,0x00,0x00 # lea r13, [rsp + 680]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_fullscreen_take_last_image-.-4 # call xui_fullscreen_take_last_image
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB6_151
.LBB6_149:
    .byte 0x66,0x41,0x83,0x3f,0x00             # cmp word ptr [r15], 0
    je .LBB6_169
    .byte 0x4d,0x85,0xed                       # test r13, r13
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    jmp .LBB6_169
.LBB6_151:
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_149
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    je .LBB6_149
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x8d,0xb4,0x24,0xa0,0x00,0x00,0x00 # lea r14, [rsp + 160]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x66,0x83,0xbc,0x24,0xa0,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 160], 0
    je .LBB6_155
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    jmp .LBB6_156
.LBB6_155:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB6_156:
    .byte 0x8b,0x2d ; .long g_app+1204-.-4     # mov ebp, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jle .LBB6_165
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    jmp .LBB6_159
.LBB6_158:
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x48,0x63,0x05 ; .long g_app+1200-.-4 # movsxd rax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    jge .LBB6_165
.LBB6_159:                              .byte 0x4c,0x8b,0x3d ; .long g_app+1176-.-4 # mov r15, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4a,0x63,0x04,0xb0                  # movsxd rax, dword ptr [rax + 4*r14]
    .byte 0x48,0x69,0xc0,0x58,0x04,0x00,0x00   # imul rax, rax, 1112
    .byte 0x41,0x80,0xbc,0x07,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r15 + rax + 1040], 0
    jne .LBB6_158
    .byte 0x49,0x01,0xc7                       # add r15, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x8d,0x94,0x24,0xa0,0x00,0x00,0x00 # lea rdx, [rsp + 160]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_164
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB6_158
    .byte 0x66,0x83,0x3b,0x00                  # cmp word ptr [rbx], 0
    je .LBB6_158
    .byte 0x49,0x81,0xc7,0x08,0x02,0x00,0x00   # add r15, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_158
.LBB6_164:
    .byte 0x44,0x89,0xf5                       # mov ebp, r14d
    jmp .LBB6_166
.LBB6_165:
    .byte 0x85,0xed                            # test ebp, ebp
    js .LBB6_168
.LBB6_166:
    .byte 0x44,0x8b,0x05 ; .long g_app+1200-.-4 # mov r8d, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x44,0x39,0xc5                       # cmp ebp, r8d
    jge .LBB6_168
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0xc6,0x04,0x08,0x01                  # mov byte ptr [rax + rcx], 1
    .byte 0x89,0x2d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], ebp
.LBB6_168:
    .byte 0x4c,0x8d,0x35 ; .long g_app+1224-.-4 # lea r14, [rip + g_app+1224 (session)]
.LBB6_169:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_171
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsIconic-.-4 # call qword ptr [rip + __imp_IsIconic]
    .byte 0xba,0x09,0x00,0x00,0x00             # mov edx, 9
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_172
    jmp .LBB6_173
.LBB6_171:
    .byte 0x8b,0x15 ; .long g_app+16368-.-4    # mov edx, dword ptr [rip + g_app+16368 (pending_show_cmd)]
    .byte 0x83,0xfa,0x01                       # cmp edx, 1
    .byte 0x83,0xd2,0x00                       # adc edx, 0
.LBB6_172:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
.LBB6_173:
    .byte 0xe8 ; .long tree_ensure_sel_visible-.-4 # call tree_ensure_sel_visible
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB6_180
    .byte 0x3b,0x0d ; .long g_app+1200-.-4     # cmp ecx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_180
    .byte 0xe8 ; .long ensure_vis_item_visible-.-4 # call ensure_vis_item_visible
    .byte 0x4d,0x85,0xed                       # test r13, r13
    je .LBB6_177
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x0d ; .long g_app+1204-.-4 # movsxd rcx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x48,0x63,0x04,0x88                  # movsxd rax, dword ptr [rax + 4*rcx]
    .byte 0x48,0x69,0xc8,0x58,0x04,0x00,0x00   # imul rcx, rax, 1112
    .byte 0x48,0x03,0x0d ; .long g_app+1176-.-4 # add rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8d,0x94,0x24,0xa8,0x02,0x00,0x00 # lea rdx, [rsp + 680]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_178
.LBB6_177:
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
    jmp .LBB6_179
.LBB6_178:
    .byte 0x44,0x8b,0x05 ; .long g_app+1204-.-4 # mov r8d, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x8d,0x94,0x24,0xa8,0x02,0x00,0x00 # lea rdx, [rsp + 680]
    .byte 0xe8 ; .long install_handoff_preview-.-4 # call install_handoff_preview
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB6_179:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB6_180:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_111
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    jmp .LBB6_111
.LBB6_182:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x08,0xc2                            # or dl, al
    jne .LBB6_249
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xedit_clone_or_heal-.-4 # call xedit_clone_or_heal
    jmp .LBB6_186
.LBB6_184:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x08,0xc2                            # or dl, al
    jne .LBB6_249
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
    .byte 0x8b,0x17                            # mov edx, dword ptr [rdi]
    .byte 0x44,0x8b,0x47,0x04                  # mov r8d, dword ptr [rdi + 4]
    .byte 0x44,0x29,0xc0                       # sub eax, r8d
    .byte 0x44,0x8b,0x4f,0x08                  # mov r9d, dword ptr [rdi + 8]
    .byte 0x41,0x29,0xd1                       # sub r9d, edx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xe8 ; .long xedit_redeye_removal-.-4 # call xedit_redeye_removal
.LBB6_186:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_249
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    jmp .LBB6_249
.LBB6_188:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x87,0x05 ; .long g_app+15112-.-4    # xchg dword ptr [rip + g_app+15112 (in_live_resize)], eax
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_189:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x87,0x05 ; .long g_app+15112-.-4    # xchg dword ptr [rip + g_app+15112 (in_live_resize)], eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long save_window_placement-.-4 # call save_window_placement
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB6_191
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
.LBB6_191:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
.LBB6_192:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_193:
    .byte 0x48,0x8b,0x0d ; .long g_app+64-.-4  # mov rcx, qword ptr [rip + g_app+64 (thumb_slider)]
    .byte 0x48,0x39,0xf9                       # cmp rcx, rdi
    jne .LBB6_245
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x39,0x05 ; .long g_settings+280-.-4 # cmp dword ptr [rip + g_settings+280 (thumb_size)], eax
    je .LBB6_196
    .byte 0x89,0x05 ; .long g_settings+280-.-4 # mov dword ptr [rip + g_settings+280 (thumb_size)], eax
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB6_196:
    .byte 0x66,0x83,0xfb,0x08                  # cmp bx, 8
    jne .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x8b,0x0d ; .long g_settings+280-.-4 # mov ecx, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x83,0xf9,0x41                       # cmp ecx, 65
    .byte 0xbe,0x40,0x00,0x00,0x00             # mov esi, 64
    .byte 0x0f,0x4d,0xf1                       # cmovge esi, ecx
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB6_2
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x8b,0x05 ; .long g_app+1184-.-4     # mov eax, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_252
    .byte 0x8d,0x4e,0xf2                       # lea ecx, [rsi - 14]
    .byte 0xba,0x50,0x04,0x00,0x00             # mov edx, 1104
    .byte 0x4c,0x8b,0x05 ; .long g_app+1176-.-4 # mov r8, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    jmp .LBB6_222
.LBB6_200:
    .byte 0x48,0x83,0xfb,0x5a                  # cmp rbx, 90
    je .LBB6_234
    .byte 0x48,0x83,0xfb,0x59                  # cmp rbx, 89
    jne .LBB6_204
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB6_203:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long maybe_start_auto_update_check-.-4 # call maybe_start_auto_update_check
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_204:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    # kill: def $edx killed $edx killed $rdx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_DefWindowProcW-.-4 # call qword ptr [rip + __imp_DefWindowProcW]
    jmp .LBB6_2
.LBB6_205:
    .byte 0x89,0xdd                            # mov ebp, ebx
    .byte 0x0f,0xb7,0xfb                       # movzx edi, bx
    .byte 0x8d,0x87,0x15,0xfc,0xff,0xff        # lea eax, [rdi - 1003]
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    jbe .LBB6_208
.LBB6_206:
    .byte 0x8d,0x87,0x2a,0xf8,0xff,0xff        # lea eax, [rdi - 2006]
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    jb .LBB6_209
    .byte 0x8d,0x87,0xb3,0xfb,0xff,0xff        # lea eax, [rdi - 1101]
    .byte 0x3d,0xcf,0x00,0x00,0x00             # cmp eax, 207
    .byte 0x0f,0x92,0xc0                       # setb al
    .byte 0x8d,0x8f,0xbd,0xf9,0xff,0xff        # lea ecx, [rdi - 1603]
    .byte 0x83,0xf9,0x03                       # cmp ecx, 3
    .byte 0x0f,0x92,0xc1                       # setb cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    je .LBB6_209
    jmp .LBB6_210
.LBB6_220:
    .byte 0x41,0xc7,0x44,0x10,0xf8,0x00,0x00,0x00,0x00 # mov dword ptr [r8 + rdx - 8], 0
    .byte 0x4c,0x8b,0x05 ; .long g_app+1176-.-4 # mov r8, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x8b,0x05 ; .long g_app+1184-.-4     # mov eax, dword ptr [rip + g_app+1184 (all_count)]
.LBB6_221:
    .byte 0x49,0xff,0xc1                       # inc r9
    .byte 0x4c,0x63,0xd0                       # movsxd r10, eax
    .byte 0x48,0x81,0xc2,0x58,0x04,0x00,0x00   # add rdx, 1112
    .byte 0x4d,0x39,0xd1                       # cmp r9, r10
    jge .LBB6_252
.LBB6_222:  # inner loop
    .byte 0x41,0x80,0x7c,0x10,0xc0,0x00        # cmp byte ptr [r8 + rdx - 64], 0
    jne .LBB6_221
    .byte 0x41,0x39,0x74,0x10,0xfc             # cmp dword ptr [r8 + rdx - 4], esi
    jne .LBB6_220
    .byte 0x41,0x39,0x0c,0x10                  # cmp dword ptr [r8 + rdx], ecx
    jne .LBB6_220
    jmp .LBB6_221
.LBB6_208:
    .byte 0xb9,0x13,0x02,0x00,0x00             # mov ecx, 531
    .byte 0x0f,0xa3,0xc1                       # bt ecx, eax
    jae .LBB6_206
.LBB6_209:
    .byte 0xe8 ; .long ensure_selected_image-.-4 # call ensure_selected_image
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
.LBB6_210:
    .byte 0x66,0x0f,0x6e,0xc7                  # movd xmm0, edi
    .byte 0x66,0x0f,0x6e,0xcd                  # movd xmm1, ebp
    .byte 0x66,0x0f,0x62,0xc8                  # punpckldq xmm1, xmm0
    .byte 0x66,0x0f,0xdb,0x0d ; .long __xmm@0000000000000000ffffffff0000fffe-.-4 # pand xmm1, xmmword ptr [rip + __xmm@0000000000000000ffffffff0000fffe]
    .byte 0x66,0x0f,0x70,0xc1,0x54             # pshufd xmm0, xmm1, 84
    .byte 0x66,0x0f,0x70,0xc9,0x55             # pshufd xmm1, xmm1, 85
    .byte 0x66,0x0f,0x76,0x0d ; .long __xmm@000007d300000579000007da000005df-.-4 # pcmpeqd xmm1, xmmword ptr [rip + __xmm@000007d300000579000007da000005df]
    .byte 0x66,0x0f,0x76,0x05 ; .long __xmm@000007d4000005dd000003f0000003ee-.-4 # pcmpeqd xmm0, xmmword ptr [rip + __xmm@000007d4000005dd000003f0000003ee]
    .byte 0x66,0x0f,0x6b,0xc1                  # packssdw xmm0, xmm1
    .byte 0x66,0x0f,0xd7,0xc0                  # pmovmskb eax, xmm0
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_225
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+2244], 0
    je .LBB6_225
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+2244], 1
    jne .LBB6_225
    .byte 0xe8 ; .long clear_preview-.-4       # call clear_preview
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
    .byte 0x81,0xff,0xef,0x03,0x00,0x00        # cmp edi, 1007
    jne .LBB6_225
    .byte 0xe8 ; .long ensure_selected_image-.-4 # call ensure_selected_image
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    jmp .LBB6_216
.LBB6_218:
    .byte 0x48,0x83,0xfb,0x02                  # cmp rbx, 2
    jne .LBB6_245
    .byte 0xc6,0x05 ; .long g_app+15116-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+15116 (last_was_maximized)], 1
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_225:
    .byte 0xc1,0xed,0x10                       # shr ebp, 16
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x35,0xe1,0x07,0x00,0x00             # xor eax, 2017
    .byte 0x89,0xe9                            # mov ecx, ebp
    .byte 0x81,0xf1,0x00,0x03,0x00,0x00        # xor ecx, 768
    .byte 0x09,0xc1                            # or ecx, eax
    je .LBB6_283
    .byte 0x81,0xff,0xe2,0x07,0x00,0x00        # cmp edi, 2018
    jne .LBB6_254
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x41,0x0f,0x95,0xc0                  # setne r8b
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB6_283
.LBB6_228:
    .byte 0x8b,0x47,0x10                       # mov eax, dword ptr [rdi + 16]
    .byte 0x83,0xf8,0xfb                       # cmp eax, -5
    je .LBB6_268
    .byte 0x3d,0x3d,0xfe,0xff,0xff             # cmp eax, -451
    je .LBB6_264
    .byte 0x3d,0x3a,0xfe,0xff,0xff             # cmp eax, -454
    jne .LBB6_245
    .byte 0xf6,0x47,0x18,0x02                  # test byte ptr [rdi + 24], 2
    je .LBB6_245
    .byte 0x4c,0x8b,0x4f,0x60                  # mov r9, qword ptr [rdi + 96]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB6_245
    .byte 0x48,0x8b,0x57,0x60                  # mov rdx, qword ptr [rdi + 96]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xe8 ; .long tree_populate_children-.-4 # call tree_populate_children
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_234:
    .byte 0x80,0x3d ; .long g_app+12840-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+12840 (has_deferred_update)], 0
    je .LBB6_251
    .byte 0xe8 ; .long pick_update_prompt_owner-.-4 # call pick_update_prompt_owner
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x05 ; .long g_app+7554-.-4     # or al, byte ptr [rip + g_app+7554 (update_prompt_open)]
    jne .LBB6_245
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindowEnabled-.-4 # call qword ptr [rip + __imp_IsWindowEnabled]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
    .byte 0x48,0x8d,0x15 ; .long g_app+7560-.-4 # lea rdx, [rip + g_app+7560 (deferred_update)]
    .byte 0x48,0x8d,0x9c,0x24,0xc0,0x06,0x00,0x00 # lea rbx, [rsp + 1728]
    .byte 0x41,0xb8,0xa0,0x14,0x00,0x00        # mov r8d, 5280
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xc6,0x05 ; .long g_app+12840-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+12840 (has_deferred_update)], 0
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xe8 ; .long handle_update_prompt-.-4 # call handle_update_prompt
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_238:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x48,0x89,0x05 ; .long g_settings+272-.-4 # mov qword ptr [rip + g_settings+272 (last_update_check_unix)], rax
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    jmp .LBB6_249
.LBB6_239:
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB6_240:
    .byte 0x66,0x85,0xdb                       # test bx, bx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x83,0x3d ; .long g_app+1720-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1720], 0
    .byte 0x41,0x0f,0x9f,0xc1                  # setg r9b
    .byte 0x83,0x3d ; .long g_app+1472-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1472], 0
    .byte 0x41,0x0f,0x9f,0xc0                  # setg r8b
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x88,0x4c,0x24,0x20                  # mov byte ptr [rsp + 32], cl
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long xui_build_image_context_menu-.-4 # call xui_build_image_context_menu
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_245
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x41,0x89,0xf9                       # mov r9d, edi
    .byte 0x41,0xc1,0xf9,0x10                  # sar r9d, 16
    .byte 0x44,0x0f,0xbf,0xc7                  # movsx r8d, di
    .byte 0x48,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], rsi
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_TrackPopupMenu-.-4 # call qword ptr [rip + __imp_TrackPopupMenu]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DestroyMenu-.-4 # call qword ptr [rip + __imp_DestroyMenu]
    jmp .LBB6_245
.LBB6_242:
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
.LBB6_243:
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB6_244:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DragFinish-.-4 # call qword ptr [rip + __imp_DragFinish]
.LBB6_245:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_246:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_245
    .byte 0x8b,0x15 ; .long g_app+16368-.-4    # mov edx, dword ptr [rip + g_app+16368 (pending_show_cmd)]
    .byte 0x83,0xfa,0x01                       # cmp edx, 1
    .byte 0x83,0xd2,0x00                       # adc edx, 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_248:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x48,0x89,0x05 ; .long g_settings+272-.-4 # mov qword ptr [rip + g_settings+272 (last_update_check_unix)], rax
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x48,0x8d,0x0d ; .long g_app+2272-.-4 # lea rcx, [rip + g_app+2272 (pending_update)]
    .byte 0x41,0xb8,0xa0,0x14,0x00,0x00        # mov r8d, 5280
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xc6,0x05 ; .long g_app+7552-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+7552 (has_pending_update)], 1
    .byte 0x48,0x8d,0x0d ; .long g_app+7560-.-4 # lea rcx, [rip + g_app+7560 (deferred_update)]
    .byte 0x41,0xb8,0xa0,0x14,0x00,0x00        # mov r8d, 5280
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xc6,0x05 ; .long g_app+12840-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+12840 (has_deferred_update)], 1
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0xf4,0x01,0x00,0x00        # mov r8d, 500
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
.LBB6_249:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
.LBB6_250:
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_251:
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_252:
    .byte 0x8b,0x05 ; .long g_app+15076-.-4    # mov eax, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], eax
    .byte 0x8b,0x05 ; .long g_app+15072-.-4    # mov eax, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x89,0x05 ; .long g_app+15084-.-4    # mov dword ptr [rip + g_app+15084 (ring_up)], eax
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_254:
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x35,0xe3,0x07,0x00,0x00             # xor eax, 2019
    .byte 0x83,0xf5,0x01                       # xor ebp, 1
    .byte 0x09,0xe8                            # or eax, ebp
    je .LBB6_283
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x35,0xe4,0x07,0x00,0x00             # xor eax, 2020
    .byte 0x09,0xe8                            # or eax, ebp
    jne .LBB6_280
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x89,0x05 ; .long g_settings+288-.-4 # mov dword ptr [rip + g_settings+288 (sort_field)], eax
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    jmp .LBB6_282
.LBB6_257:
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x04,0x00,0x00 # lea rcx, [rsp + 1200]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long xui_fullscreen_take_last_image-.-4 # call xui_fullscreen_take_last_image
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x66,0xc7,0x05 ; .long g_app+15848-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_app+15848 (pending_open_path)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_40
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_40
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_40
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x84,0x24,0xbc,0x02,0x00,0x00 # movups xmmword ptr [rsp + 700], xmm0
    .byte 0x0f,0x11,0x84,0x24,0xac,0x02,0x00,0x00 # movups xmmword ptr [rsp + 684], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xcc,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 716], 0
    .byte 0xc7,0x84,0x24,0xa8,0x02,0x00,0x00,0x2c,0x00,0x00,0x00 # mov dword ptr [rsp + 680], 44
    .byte 0x48,0x8d,0x94,0x24,0xa8,0x02,0x00,0x00 # lea rdx, [rsp + 680]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowPlacement-.-4 # call qword ptr [rip + __imp_GetWindowPlacement]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_40
    .byte 0x8b,0x84,0x24,0xcc,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 716]
    .byte 0x44,0x8b,0x84,0x24,0xc4,0x02,0x00,0x00 # mov r8d, dword ptr [rsp + 708]
    .byte 0x44,0x8b,0x8c,0x24,0xc8,0x02,0x00,0x00 # mov r9d, dword ptr [rsp + 712]
    .byte 0x44,0x29,0xc0                       # sub eax, r8d
    .byte 0x8b,0x94,0x24,0xd0,0x02,0x00,0x00   # mov edx, dword ptr [rsp + 720]
    .byte 0x44,0x29,0xca                       # sub edx, r9d
    .byte 0x3d,0xe0,0x01,0x00,0x00             # cmp eax, 480
    .byte 0x0f,0x9c,0xc1                       # setl cl
    .byte 0x81,0xfa,0x68,0x01,0x00,0x00        # cmp edx, 360
    .byte 0x41,0x0f,0x9c,0xc2                  # setl r10b
    .byte 0x41,0x08,0xca                       # or r10b, cl
    jne .LBB6_40
    .byte 0xc6,0x05 ; .long g_settings+16424-.-5 ; .byte 0x01 # mov byte ptr [rip + g_settings+16424 (has_win_placement)], 1
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x44,0x89,0x05 ; .long g_settings+16428-.-4 # mov dword ptr [rip + g_settings+16428 (win_x)], r8d
    .byte 0x44,0x89,0x0d ; .long g_settings+16432-.-4 # mov dword ptr [rip + g_settings+16432 (win_y)], r9d
    .byte 0x89,0x05 ; .long g_settings+16436-.-4 # mov dword ptr [rip + g_settings+16436 (win_w)], eax
    .byte 0x83,0xbc,0x24,0xb0,0x02,0x00,0x00,0x03 # cmp dword ptr [rsp + 688], 3
    .byte 0x89,0x15 ; .long g_settings+16440-.-4 # mov dword ptr [rip + g_settings+16440 (win_h)], edx
    .byte 0x0f,0x94,0x05 ; .long g_settings+16444-.-4 # sete byte ptr [rip + g_settings+16444 (win_maximized)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    jmp .LBB6_40
.LBB6_264:
    .byte 0x80,0x3d ; .long g_app+1168-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+1168 (tree_syncing)], 0
    jne .LBB6_245
    .byte 0x48,0x8b,0xb7,0x88,0x00,0x00,0x00   # mov rsi, qword ptr [rdi + 136]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_245
    .byte 0x48,0x8d,0x15 ; .long g_app+128-.-4 # lea rdx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
    .byte 0xc6,0x05 ; .long g_app+1169-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+1169 (tree_user_nav)], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xc6,0x05 ; .long g_app+1169-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+1169 (tree_user_nav)], 0
    jmp .LBB6_2
.LBB6_268:
    .byte 0xff,0x15 ; .long __imp_CreatePopupMenu-.-4 # call qword ptr [rip + __imp_CreatePopupMenu]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x4c,0x8d,0x0d ; .long W_Set_Root_Here_a9a9ab1e-.-4 # lea r9, [rip + W_Set_Root_Here_a9a9ab1e]
    .byte 0x48,0x8b,0x1d ; .long __imp_AppendMenuW-.-4 # mov rbx, qword ptr [rip + __imp_AppendMenuW]
    .byte 0x41,0xb8,0x6d,0x07,0x00,0x00        # mov r8d, 1901
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Reset_Root_to_Computer_b3b6b3a2-.-4 # lea r9, [rip + W_Reset_Root_to_Computer_b3b6b3a2]
    .byte 0x41,0xb8,0x6e,0x07,0x00,0x00        # mov r8d, 1902
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Add_to_Favorites_39114297-.-4 # lea r9, [rip + W_Add_to_Favorites_39114297]
    .byte 0x41,0xb8,0xa5,0x06,0x00,0x00        # mov r8d, 1701
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd3                            # call rbx
    .byte 0x4c,0x8d,0x0d ; .long W_Open_in_Explorer_e634c326-.-4 # lea r9, [rip + W_Open_in_Explorer_e634c326]
    .byte 0x41,0xb8,0xf4,0x03,0x00,0x00        # mov r8d, 1012
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xff,0x15 ; .long __imp_GetCursorPos-.-4 # call qword ptr [rip + __imp_GetCursorPos]
    .byte 0x44,0x8b,0x84,0x24,0xc0,0x06,0x00,0x00 # mov r8d, dword ptr [rsp + 1728]
    .byte 0x44,0x8b,0x8c,0x24,0xc4,0x06,0x00,0x00 # mov r9d, dword ptr [rsp + 1732]
    .byte 0x48,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], rsi
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0x15 ; .long __imp_TrackPopupMenu-.-4 # call qword ptr [rip + __imp_TrackPopupMenu]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_DestroyMenu-.-4 # call qword ptr [rip + __imp_DestroyMenu]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_269:
    .byte 0xb8,0x20,0x00,0x00,0x00             # mov eax, 32
    jmp .LBB6_2
.LBB6_270:
    .byte 0x8b,0x47,0x08                       # mov eax, dword ptr [rdi + 8]
    .byte 0x89,0x05 ; .long g_app+2264-.-4     # mov dword ptr [rip + g_app+2264 (frame_idx)], eax
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
    .byte 0x89,0x05 ; .long g_app+2268-.-4     # mov dword ptr [rip + g_app+2268 (frame_cnt)], eax
    .byte 0x48,0x63,0x47,0x04                  # movsxd rax, dword ptr [rdi + 4]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    js .LBB6_274
    .byte 0x3b,0x05 ; .long g_app+1200-.-4     # cmp eax, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_274
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x69,0xd8,0x58,0x04,0x00,0x00   # imul rbx, rax, 1112
    .byte 0x48,0x03,0x1d ; .long g_app+1176-.-4 # add rbx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_274
    .byte 0x48,0x8b,0x87,0x18,0x02,0x00,0x00   # mov rax, qword ptr [rdi + 536]
    .byte 0x8b,0x00                            # mov eax, dword ptr [rax]
    .byte 0x89,0x83,0x28,0x04,0x00,0x00        # mov dword ptr [rbx + 1064], eax
    .byte 0x48,0x8b,0x87,0x18,0x02,0x00,0x00   # mov rax, qword ptr [rdi + 536]
    .byte 0x8b,0x40,0x04                       # mov eax, dword ptr [rax + 4]
    .byte 0x89,0x83,0x2c,0x04,0x00,0x00        # mov dword ptr [rbx + 1068], eax
.LBB6_274:
    .byte 0x48,0x8d,0x1d ; .long g_app+1224-.-4 # lea rbx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x8b,0x97,0x18,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 536]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xsession_init_take-.-4  # call xsession_init_take
    .byte 0x48,0xc7,0x87,0x18,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 536], 0
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x48,0x8d,0x97,0x20,0x02,0x00,0x00   # lea rdx, [rdi + 544]
    .byte 0x48,0x8b,0x0d ; .long g_app+96-.-4  # mov rcx, qword ptr [rip + g_app+96 (histogram)]
    .byte 0xe8 ; .long xui_hist_set_data-.-4   # call xui_hist_set_data
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0x48,0x8b,0x97,0x38,0x12,0x00,0x00   # mov rdx, qword ptr [rdi + 4664]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_277
    .byte 0x44,0x8b,0x87,0x40,0x12,0x00,0x00   # mov r8d, dword ptr [rdi + 4672]
    .byte 0x41,0x83,0xf8,0x02                  # cmp r8d, 2
    jl .LBB6_277
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xe8 ; .long xui_canvas_set_animation-.-4 # call xui_canvas_set_animation
    .byte 0x48,0xc7,0x87,0x38,0x12,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 4664], 0
    .byte 0xc7,0x87,0x40,0x12,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rdi + 4672], 0
.LBB6_277:
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_103
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_103
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xui_fullscreen_mirror_show-.-4 # call xui_fullscreen_mirror_show
    jmp .LBB6_103
.LBB6_280:
    .byte 0x81,0xff,0xe5,0x07,0x00,0x00        # cmp edi, 2021
    jne .LBB6_289
    .byte 0x48,0x8d,0x35 ; .long g_settings-.-4 # lea rsi, [rip + g_settings]
    .byte 0x0f,0xb6,0x05 ; .long g_settings+292-.-4 # movzx eax, byte ptr [rip + g_settings+292 (sort_desc)]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x80,0xf1,0x01                       # xor cl, 1
    .byte 0x88,0x0d ; .long g_settings+292-.-4 # mov byte ptr [rip + g_settings+292 (sort_desc)], cl
    .byte 0x48,0x8d,0x0d ; .long W_Asc_c3740867-.-4 # lea rcx, [rip + W_Asc_c3740867]
    .byte 0x48,0x8d,0x15 ; .long W_Desc_5125aa89-.-4 # lea rdx, [rip + W_Desc_5125aa89]
    .byte 0x84,0xc0                            # test al, al
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
    .byte 0x48,0x8b,0x0d ; .long g_app+56-.-4  # mov rcx, qword ptr [rip + g_app+56 (btn_sortdir)]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB6_282:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
.LBB6_283:
    .byte 0xe8 ; .long apply_filter_and_sort-.-4 # call apply_filter_and_sort
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_284:
    .byte 0x8b,0x0d ; .long g_theme+32-.-4     # mov ecx, dword ptr [rip + g_theme+32]
    .byte 0xff,0x15 ; .long __imp_CreateSolidBrush-.-4 # call qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x44,0x8b,0x05 ; .long g_theme+32-.-4 # mov r8d, dword ptr [rip + g_theme+32]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_CreatePen-.-4 # call qword ptr [rip + __imp_CreatePen]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x4c,0x8b,0x25 ; .long __imp_SelectObject-.-4 # mov r12, qword ptr [rip + __imp_SelectObject]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x8b,0x47,0x34                       # mov eax, dword ptr [rdi + 52]
    .byte 0x83,0xc0,0xfe                       # add eax, -2
    .byte 0x44,0x8b,0x4f,0x30                  # mov r9d, dword ptr [rdi + 48]
    .byte 0x41,0xff,0xc9                       # dec r9d
    .byte 0x44,0x8b,0x47,0x2c                  # mov r8d, dword ptr [rdi + 44]
    .byte 0x41,0x83,0xc0,0x02                  # add r8d, 2
    .byte 0x8b,0x57,0x28                       # mov edx, dword ptr [rdi + 40]
    .byte 0xff,0xc2                            # inc edx
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0xc7,0x44,0x24,0x30,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 6
    .byte 0xc7,0x44,0x24,0x28,0x06,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 6
    .byte 0xff,0x15 ; .long __imp_RoundRect-.-4 # call qword ptr [rip + __imp_RoundRect]
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x4f,0x20                  # mov rcx, qword ptr [rdi + 32]
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x3d ; .long __imp_DeleteObject-.-4 # mov rdi, qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0xd7                            # call rdi
    .byte 0xb8,0x04,0x00,0x00,0x00             # mov eax, 4
    jmp .LBB6_2
.LBB6_285:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB6_94:
    .byte 0xff,0x15 ; .long __imp_IsWindowEnabled-.-4 # call qword ptr [rip + __imp_IsWindowEnabled]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
    .byte 0xe8 ; .long xui_fullscreen_close_active-.-4 # call xui_fullscreen_close_active
    .byte 0xe8 ; .long xui_fullscreen_get_active-.-4 # call xui_fullscreen_get_active
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_288
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_288:
    .byte 0x48,0x8d,0x0d ; .long g_app+15848-.-4 # lea rcx, [rip + g_app+15848 (pending_open_path)]
    .byte 0x4c,0x8d,0x84,0x24,0x68,0x1b,0x00,0x00 # lea r8, [rsp + 7016]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x11,0x80,0x00,0x00             # mov edx, 32785
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    jmp .LBB6_2
.LBB6_289:
    .byte 0x8d,0x87,0x52,0xf9,0xff,0xff        # lea eax, [rdi - 1710]
    .byte 0x83,0xf8,0x0f                       # cmp eax, 15
    ja .LBB6_216
    .byte 0x3b,0x05 ; .long g_settings+864-.-4 # cmp eax, dword ptr [rip + g_settings+864 (fav_count)]
    jge .LBB6_245
    .byte 0x89,0xc0                            # mov eax, eax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe1,0x09                  # shl rcx, 9
    .byte 0x48,0x8d,0x04,0xc1                  # lea rax, [rcx + 8*rax]
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x48,0x01,0xc1                       # add rcx, rax
    .byte 0x48,0x81,0xc1,0x64,0x03,0x00,0x00   # add rcx, 868
.LBB6_292:
    .byte 0x31,0xd2                            # xor edx, edx
.LBB6_293:
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_216:
    .byte 0x0f,0xb7,0xcb                       # movzx ecx, bx
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x81,0xc1,0x17,0xfc,0xff,0xff        # add ecx, -1001
    .byte 0x81,0xf9,0xf7,0x03,0x00,0x00        # cmp ecx, 1015
    ja .LBB6_2
    .byte 0x48,0x8d,0x15 ; .long .LJTI6_3-.-4  # lea rdx, [rip + .LJTI6_3]
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xe1                            # jmp rcx
.LBB6_294:
    .byte 0xe8 ; .long xdb_begin-.-4           # call xdb_begin
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_485
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_487
    .byte 0x81,0xc7,0x74,0xfa,0xff,0xff        # add edi, -1420
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x31,0xdb                            # xor ebx, ebx
    jmp .LBB6_301
.LBB6_297:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    jmp .LBB6_299
.LBB6_298:
    .byte 0xb9,0xff,0xff,0xff,0xff             # mov ecx, -1
.LBB6_299:
    .byte 0xe8 ; .long select_next_image-.-4   # call select_next_image
    .byte 0x31,0xc0                            # xor eax, eax
.LBB6_2:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x1d,0x00,0x00 # mov rcx, qword ptr [rsp + 7536]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB6_547
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x78,0x1d,0x00,0x00   # add rsp, 7544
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
.LBB6_300:
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    jge .LBB6_487
.LBB6_301:  # inner loop
    .byte 0x80,0x3c,0x1a,0x01                  # cmp byte ptr [rdx + rbx], 1
    jne .LBB6_300
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x05 ; .long g_app+1192-.-4 # mov r8, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4d,0x63,0x04,0x98                  # movsxd r8, dword ptr [r8 + 4*rbx]
    .byte 0x4d,0x69,0xc0,0x58,0x04,0x00,0x00   # imul r8, r8, 1112
    .byte 0x42,0x80,0xbc,0x01,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + r8 + 1040], 0
    jne .LBB6_300
    .byte 0x4c,0x01,0xc1                       # add rcx, r8
    .byte 0x89,0xb9,0x34,0x04,0x00,0x00        # mov dword ptr [rcx + 1076], edi
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    jmp .LBB6_300
.LBB6_304:
    .byte 0x4c,0x8b,0x35 ; .long __imp_ShowWindow-.-4 # mov r14, qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x06,0x00,0x00,0x00             # mov edx, 6
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0xb9,0x2c,0x01,0x00,0x00             # mov ecx, 300
    .byte 0xff,0x15 ; .long __imp_Sleep-.-4    # call qword ptr [rip + __imp_Sleep]
    .byte 0xe8 ; .long xcapture_all_monitors-.-4 # call xcapture_all_monitors
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x81,0xff,0xe4,0x05,0x00,0x00        # cmp edi, 1508
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xui_dlg_capture_overlay-.-4 # call xui_dlg_capture_overlay
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x09,0x00,0x00,0x00             # mov edx, 9
    .byte 0x41,0xff,0xd6                       # call r14
    jmp .LBB6_494
.LBB6_305:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x48,0x8d,0x1d ; .long g_app+128-.-4 # lea rbx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xe8 ; .long xui_dlg_batch-.-4       # call xui_dlg_batch
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    jmp .LBB6_292
.LBB6_306:
    .byte 0x0f,0xb7,0x0d ; .long g_app+1724-.-4 # movzx ecx, word ptr [rip + g_app+1724]
    .byte 0x48,0x63,0x05 ; .long g_app+1204-.-4 # movsxd rax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    js .LBB6_497
    .byte 0x3b,0x05 ; .long g_app+1200-.-4     # cmp eax, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_497
    .byte 0x66,0x85,0xc9                       # test cx, cx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x48,0x8b,0x15 ; .long g_app+1176-.-4 # mov rdx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x05 ; .long g_app+1192-.-4 # mov r8, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x49,0x63,0x04,0x80                  # movsxd rax, dword ptr [r8 + 4*rax]
    .byte 0x48,0x69,0xc0,0x58,0x04,0x00,0x00   # imul rax, rax, 1112
    .byte 0x4c,0x8d,0x04,0x02                  # lea r8, [rdx + rax]
    .byte 0x0f,0xb6,0x84,0x02,0x10,0x04,0x00,0x00 # movzx eax, byte ptr [rdx + rax + 1040]
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0x84,0xc0                            # test al, al
    .byte 0x49,0x0f,0x44,0xd0                  # cmove rdx, r8
    .byte 0x84,0xc8                            # test al, cl
    jne .LBB6_245
    jmp .LBB6_499
.LBB6_309:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jg .LBB6_311
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1728]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_536
.LBB6_311:
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long xui_dlg_slideshow-.-4   # call xui_dlg_slideshow
    jmp .LBB6_249
.LBB6_312:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    jmp .LBB6_466
.LBB6_314:
    .byte 0x48,0xc7,0x84,0x24,0xa8,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 680], 0
    .byte 0x48,0x8d,0x8c,0x24,0xa8,0x02,0x00,0x00 # lea rcx, [rsp + 680]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8b,0x8c,0x24,0xa8,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 680]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB6_245
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x44,0x8b,0x1d ; .long g_app+1200-.-4 # mov r11d, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x45,0x85,0xdb                       # test r11d, r11d
    jle .LBB6_527
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x41,0x83,0xfb,0x01                  # cmp r11d, 1
    jne .LBB6_516
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB6_523
.LBB6_318:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_249
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long xui_dlg_print-.-4       # call xui_dlg_print
    jmp .LBB6_249
.LBB6_320:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_dlg_crop-.-4        # call xui_dlg_crop
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB6_466
    jmp .LBB6_245
.LBB6_322:
    .byte 0x48,0xc7,0x84,0x24,0xb0,0x04,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1200], 0
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x04,0x00,0x00 # lea rcx, [rsp + 1200]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x85,0xed                            # test ebp, ebp
    jle .LBB6_505
    .byte 0x81,0xff,0xed,0x03,0x00,0x00        # cmp edi, 1005
    .byte 0x48,0x8d,0x05 ; .long W_Copy_To_Folder_0a1e1e07-.-4 # lea rax, [rip + W_Copy_To_Folder_0a1e1e07]
    .byte 0x48,0x8d,0x15 ; .long W_Move_To_Folder_2eac5d48-.-4 # lea rdx, [rip + W_Move_To_Folder_2eac5d48]
    .byte 0x48,0x0f,0x44,0xd0                  # cmove rdx, rax
    .byte 0x4c,0x8d,0x84,0x24,0xc0,0x06,0x00,0x00 # lea r8, [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_browse_folder-.-4   # call xui_browse_folder
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_505
    .byte 0x4c,0x8b,0xa4,0x24,0xb0,0x04,0x00,0x00 # mov r12, qword ptr [rsp + 1200]
    .byte 0x41,0x89,0xed                       # mov r13d, ebp
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x48,0x8b,0x1d ; .long __imp_PathFindFileNameW-.-4 # mov rbx, qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x8d,0x35 ; .long W_s_s_7b622107-.-4 # lea r14, [rip + W_s_s_7b622107]
    .byte 0x4c,0x8d,0xbc,0x24,0x68,0x1b,0x00,0x00 # lea r15, [rsp + 7016]
    jmp .LBB6_326
.LBB6_325:
    .byte 0x48,0xff,0xc5                       # inc rbp
    .byte 0x49,0x39,0xed                       # cmp r13, rbp
    je .LBB6_503
.LBB6_326:  # inner loop
    .byte 0x49,0x8b,0x0c,0xec                  # mov rcx, qword ptr [r12 + 8*rbp]
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x84,0x24,0xc0,0x06,0x00,0x00 # lea rax, [rsp + 1728]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB6_325
    .byte 0x81,0xff,0xee,0x03,0x00,0x00        # cmp edi, 1006
    .byte 0x41,0x0f,0x94,0xc1                  # sete r9b
    .byte 0x49,0x8b,0x14,0xec                  # mov rdx, qword ptr [r12 + 8*rbp]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long xui_transfer_file-.-4   # call xui_transfer_file
    jmp .LBB6_325
.LBB6_328:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_dlg_draw-.-4        # call xui_dlg_draw
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB6_466
    jmp .LBB6_245
.LBB6_330:
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    .byte 0x48,0x0f,0x44,0xd0                  # cmove rdx, rax
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    jmp .LBB6_293
.LBB6_331:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    jmp .LBB6_466
.LBB6_333:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jg .LBB6_335
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1728]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jl .LBB6_513
.LBB6_335:
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x44,0x0f,0x42,0xc0                  # cmovb r8d, eax
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xui_dlg_compare-.-4     # call xui_dlg_compare
    jmp .LBB6_514
.LBB6_336:
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_dlg_settings-.-4    # call xui_dlg_settings
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0xe8 ; .long sync_theme_ui-.-4       # call sync_theme_ui
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    jmp .LBB6_203
.LBB6_338:
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachine_v1_5_0_Desktop_ima_be5e9d0c-.-4 # lea rdx, [rip + W_xImageMachine_v1_5_0_Desktop_ima_be5e9d0c]
    .byte 0x4c,0x8d,0x05 ; .long W_About_xImageMachine_8e48df46-.-4 # lea r8, [rip + W_About_xImageMachine_8e48df46]
    jmp .LBB6_343
.LBB6_339:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xe8 ; .long xui_canvas_actual_size-.-4 # call xui_canvas_actual_size
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_340:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_249
    .byte 0x4c,0x8d,0x0d ; .long g_app+128-.-4 # lea r9, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long xui_dlg_montage-.-4     # call xui_dlg_montage
    jmp .LBB6_249
.LBB6_342:
    .byte 0xe8 ; .long xdb_clear_thumb_cache-.-4 # call xdb_clear_thumb_cache
    .byte 0x48,0x8d,0x15 ; .long W_Thumbnail_cache_cleared_74930360-.-4 # lea rdx, [rip + W_Thumbnail_cache_cleared_74930360]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
.LBB6_343:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    jmp .LBB6_486
.LBB6_344:
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x80,0x35 ; .long g_settings+284-.-5 ; .byte 0x01 # xor byte ptr [rip + g_settings+284 (show_folders)], 1
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0xe8 ; .long sync_theme_ui-.-4       # call sync_theme_ui
    jmp .LBB6_515
.LBB6_345:
    .byte 0x48,0x63,0x05 ; .long g_settings+864-.-4 # movsxd rax, dword ptr [rip + g_settings+864 (fav_count)]
    .byte 0x48,0x83,0xf8,0x0f                  # cmp rax, 15
    jg .LBB6_245
    .byte 0x8d,0x48,0x01                       # lea ecx, [rax + 1]
    .byte 0x89,0x0d ; .long g_settings+864-.-4 # mov dword ptr [rip + g_settings+864 (fav_count)], ecx
    .byte 0x48,0x8d,0x35 ; .long g_settings-.-4 # lea rsi, [rip + g_settings]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0xc1,0xe1,0x09                  # shl rcx, 9
    .byte 0x48,0x8d,0x04,0xc1                  # lea rax, [rcx + 8*rax]
    .byte 0x48,0x8d,0x0c,0x06                  # lea rcx, [rsi + rax]
    .byte 0x48,0x81,0xc1,0x64,0x03,0x00,0x00   # add rcx, 868
    .byte 0x4c,0x8d,0x05 ; .long g_app+128-.-4 # lea r8, [rip + g_app+128 (current_folder)]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0xe8 ; .long refresh_favorites_menu-.-4 # call refresh_favorites_menu
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_347:
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x80,0x35 ; .long g_settings+844-.-5 ; .byte 0x01 # xor byte ptr [rip + g_settings+844 (dual_monitor_preview)], 1
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x80,0x3d ; .long g_settings+844-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_settings+844 (dual_monitor_preview)], 1
    jne .LBB6_507
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x06,0x00,0x00 # movdqa xmmword ptr [rsp + 1728], xmm0
    .byte 0x4c,0x8d,0x05 ; .long enum_secondary_mon-.-4 # lea r8, [rip + enum_secondary_mon]
    .byte 0x4c,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea r9, [rsp + 1728]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_EnumDisplayMonitors-.-4 # call qword ptr [rip + __imp_EnumDisplayMonitors]
    .byte 0x8b,0x84,0x24,0xc8,0x06,0x00,0x00   # mov eax, dword ptr [rsp + 1736]
    .byte 0x3b,0x84,0x24,0xc0,0x06,0x00,0x00   # cmp eax, dword ptr [rsp + 1728]
    jle .LBB6_548
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x06,0x00,0x00 # lea rdx, [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_fullscreen_open_mirror-.-4 # call xui_fullscreen_open_mirror
    .byte 0x48,0x89,0x05 ; .long g_app+120-.-4 # mov qword ptr [rip + g_app+120 (mirror_fs)], rax
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_509
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long xui_fullscreen_mirror_show-.-4 # call xui_fullscreen_mirror_show
    jmp .LBB6_509
.LBB6_351:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x05,0x00,0x00,0x00        # mov r9d, 5
    jmp .LBB6_361
.LBB6_353:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB6_399
.LBB6_355:
    .byte 0x48,0x8b,0x1d ; .long __imp_ShowWindow-.-4 # mov rbx, qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x06,0x00,0x00,0x00             # mov edx, 6
    .byte 0xff,0xd3                            # call rbx
    .byte 0xb9,0x2c,0x01,0x00,0x00             # mov ecx, 300
    .byte 0xff,0x15 ; .long __imp_Sleep-.-4    # call qword ptr [rip + __imp_Sleep]
    .byte 0xe8 ; .long xcapture_all_monitors-.-4 # call xcapture_all_monitors
    jmp .LBB6_493
.LBB6_356:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB6_466
.LBB6_358:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB6_360
.LBB6_362:
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB6_245
    .byte 0x83,0x3d ; .long g_app+2268-.-5 ; .byte 0x02 # cmp dword ptr [rip + g_app+2268 (frame_cnt)], 2
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    jl .LBB6_2
    .byte 0x8b,0x15 ; .long g_app+2264-.-4     # mov edx, dword ptr [rip + g_app+2264 (frame_idx)]
    .byte 0xff,0xc2                            # inc edx
    jmp .LBB6_475
.LBB6_365:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    jmp .LBB6_360
.LBB6_367:
    .byte 0x48,0x8b,0x0d ; .long g_app+16-.-4  # mov rcx, qword ptr [rip + g_app+16 (addr_edit)]
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x06,0x00,0x00 # lea rsi, [rsp + 1728]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x48,0x8d,0x94,0x24,0x68,0x1b,0x00,0x00 # lea rdx, [rsp + 7016]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x1b,0x00,0x00 # lea rcx, [rsp + 7016]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB6_245
    .byte 0x48,0x8d,0x8c,0x24,0x68,0x1b,0x00,0x00 # lea rcx, [rsp + 7016]
    jmp .LBB6_370
.LBB6_372:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    jmp .LBB6_361
.LBB6_374:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_249
    .byte 0x4c,0x8d,0x0d ; .long g_app+128-.-4 # lea r9, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long xui_dlg_contact_sheet-.-4 # call xui_dlg_contact_sheet
    jmp .LBB6_249
.LBB6_376:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB6_394
.LBB6_377:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    jmp .LBB6_399
.LBB6_379:
    .byte 0x48,0x63,0x05 ; .long g_app+1204-.-4 # movsxd rax, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    js .LBB6_510
    .byte 0x3b,0x05 ; .long g_app+1200-.-4     # cmp eax, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_510
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0x82                  # movsxd rax, dword ptr [rdx + 4*rax]
    .byte 0x48,0x69,0xd0,0x58,0x04,0x00,0x00   # imul rdx, rax, 1112
    .byte 0x48,0x8d,0x3c,0x11                  # lea rdi, [rcx + rdx]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x80,0xbc,0x11,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + rdx + 1040], 0
    .byte 0x48,0x0f,0x44,0xc7                  # cmove rax, rdi
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_550
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_511
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+2244], 0
    jne .LBB6_511
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_551
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    jmp .LBB6_511
.LBB6_386:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    jmp .LBB6_394
.LBB6_387:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    jmp .LBB6_394
.LBB6_388:
    .byte 0x4c,0x8d,0x05 ; .long g_app+128-.-4 # lea r8, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0xb4,0x24,0xc0,0x06,0x00,0x00 # lea rsi, [rsp + 1728]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
    .byte 0x66,0x83,0xbc,0x24,0xc0,0x06,0x00,0x00,0x00 # cmp word ptr [rsp + 1728], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
.LBB6_370:
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB6_371
.LBB6_391:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_533
    .byte 0x48,0x8d,0x05 ; .long g_app+1724-.-4 # lea rax, [rip + g_app+1724]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_select_s_e773caaf-.-4 # lea r9, [rip + W_select_s_e773caaf]
    jmp .LBB6_534
.LBB6_393:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
.LBB6_394:
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_395:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
    jmp .LBB6_466
.LBB6_397:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
.LBB6_399:
    .byte 0xe8 ; .long xcreate_set_wallpaper-.-4 # call xcreate_set_wallpaper
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_400:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_249
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xc0                       # mov r8d, eax
    .byte 0xe8 ; .long xui_dlg_email-.-4       # call xui_dlg_email
    jmp .LBB6_249
.LBB6_402:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB6_466
.LBB6_404:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x03,0x00,0x00,0x00        # mov r9d, 3
    jmp .LBB6_361
.LBB6_406:
    .byte 0x48,0x8d,0x3d ; .long g_app+128-.-4 # lea rdi, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xui_dlg_scanner-.-4     # call xui_dlg_scanner
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    jmp .LBB6_292
.LBB6_407:
    .byte 0x48,0x8b,0x3d ; .long g_app+1224-.-4 # mov rdi, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB6_245
    .byte 0x48,0x8d,0x9c,0x24,0xc0,0x06,0x00,0x00 # lea rbx, [rsp + 1728]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0x05 ; .long g_app+1724-.-4 # lea r8, [rip + g_app+1724]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0xe8 ; .long xui_dlg_save_as_compare-.-4 # call xui_dlg_save_as_compare
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0x66,0x83,0xbc,0x24,0xc0,0x06,0x00,0x00,0x00 # cmp word ptr [rsp + 1728], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    jmp .LBB6_416
.LBB6_411:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov qword ptr [rsp + 32], 260
    .byte 0x48,0x8d,0x15 ; .long W_Rename_Image_ae346bbb-.-4 # lea rdx, [rip + W_Rename_Image_ae346bbb]
    .byte 0x4c,0x8d,0x05 ; .long W_New_filename_c0996587-.-4 # lea r8, [rip + W_New_filename_c0996587]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xe8 ; .long xui_dlg_input_text-.-4  # call xui_dlg_input_text
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x48,0x8d,0x05 ; .long g_app+128-.-4 # lea rax, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0x15 ; .long __imp_MoveFileW-.-4 # call qword ptr [rip + __imp_MoveFileW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    jmp .LBB6_371
.LBB6_415:
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xb0,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1200], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1216], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xe0,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1248], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x10,0x05,0x00,0x00 # movdqa xmmword ptr [rsp + 1296], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x30,0x05,0x00,0x00 # movdqa xmmword ptr [rsp + 1328], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x20,0x05,0x00,0x00 # movdqa xmmword ptr [rsp + 1312], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x00,0x05,0x00,0x00 # movdqa xmmword ptr [rsp + 1280], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xf0,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1264], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0x04,0x00,0x00 # movdqa xmmword ptr [rsp + 1232], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x40,0x05,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1344], 0
    .byte 0xc7,0x84,0x24,0xb0,0x04,0x00,0x00,0x98,0x00,0x00,0x00 # mov dword ptr [rsp + 1200], 152
    .byte 0x48,0x89,0xb4,0x24,0xb8,0x04,0x00,0x00 # mov qword ptr [rsp + 1208], rsi
    .byte 0x48,0x8d,0x05 ; .long W_Images_jpg_jpeg_png_bmp_gif_tif__086474fd-.-4 # lea rax, [rip + W_Images_jpg_jpeg_png_bmp_gif_tif__086474fd]
    .byte 0x48,0x89,0x84,0x24,0xc8,0x04,0x00,0x00 # mov qword ptr [rsp + 1224], rax
    .byte 0x48,0x89,0xbc,0x24,0xe0,0x04,0x00,0x00 # mov qword ptr [rsp + 1248], rdi
    .byte 0xc7,0x84,0x24,0xe8,0x04,0x00,0x00,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 1256], 260
    .byte 0xc7,0x84,0x24,0x10,0x05,0x00,0x00,0x00,0x10,0x00,0x00 # mov dword ptr [rsp + 1296], 4096
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x04,0x00,0x00 # lea rcx, [rsp + 1200]
    .byte 0xff,0x15 ; .long __imp_GetOpenFileNameW-.-4 # call qword ptr [rip + __imp_GetOpenFileNameW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_245
.LBB6_416:
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
.LBB6_371:
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    jmp .LBB6_245
.LBB6_417:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_418:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xf3,0x0f,0x7e,0x0d ; .long __real@3ff4000000000000-.-4 # movq xmm1, qword ptr [rip + 1.25]
    jmp .LBB6_477
.LBB6_419:
    .byte 0x48,0xc7,0x84,0x24,0xc0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1728], 0
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long collect_selected_files-.-4 # call collect_selected_files
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_540
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8d,0x15 ; .long W_Delete_selected_image_s_155be9ec-.-4 # lea rdx, [rip + W_Delete_selected_image_s_155be9ec]
    .byte 0x4c,0x8d,0x05 ; .long W_Confirm_Delete_f6fd8c85-.-4 # lea r8, [rip + W_Confirm_Delete_f6fd8c85]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x34,0x00,0x00,0x00        # mov r9d, 52
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB6_540
    .byte 0x48,0x8b,0x9c,0x24,0xc0,0x06,0x00,0x00 # mov rbx, qword ptr [rsp + 1728]
    .byte 0x89,0xff                            # mov edi, edi
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x4c,0x8b,0x3d ; .long __imp_DeleteFileW-.-4 # mov r15, qword ptr [rip + __imp_DeleteFileW]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    jmp .LBB6_424
.LBB6_422:
    .byte 0x41,0xff,0xc6                       # inc r14d
.LBB6_423:
    .byte 0x49,0xff,0xc4                       # inc r12
    .byte 0x4c,0x39,0xe7                       # cmp rdi, r12
    je .LBB6_537
.LBB6_424:  # inner loop
    .byte 0x4a,0x8b,0x0c,0xe3                  # mov rcx, qword ptr [rbx + 8*r12]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_422
    .byte 0x4a,0x8b,0x0c,0xe3                  # mov rcx, qword ptr [rbx + 8*r12]
    .byte 0xe8 ; .long xdb_remove-.-4          # call xdb_remove
    jmp .LBB6_423
.LBB6_426:
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xff,0x15 ; .long __imp_GetModuleFileNameW-.-4 # call qword ptr [rip + __imp_GetModuleFileNameW]
    .byte 0x48,0x8d,0x05 ; .long g_app+128-.-4 # lea rax, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_a57a5573-.-4 # lea r9, [rip + W_s_a57a5573]
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0xba,0x08,0x01,0x00,0x00             # mov edx, 264
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    jmp .LBB6_535
.LBB6_427:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    jmp .LBB6_361
.LBB6_429:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    je .LBB6_2
    .byte 0x44,0x8b,0x05 ; .long g_settings+848-.-4 # mov r8d, dword ptr [rip + g_settings+848 (default_jpeg_quality)]
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_549
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    jmp .LBB6_293
.LBB6_433:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    jmp .LBB6_360
.LBB6_435:
    .byte 0x48,0x8b,0x1d ; .long __imp_ShowWindow-.-4 # mov rbx, qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x06,0x00,0x00,0x00             # mov edx, 6
    .byte 0xff,0xd3                            # call rbx
    .byte 0xb9,0x2c,0x01,0x00,0x00             # mov ecx, 300
    .byte 0xff,0x15 ; .long __imp_Sleep-.-4    # call qword ptr [rip + __imp_Sleep]
    .byte 0xe8 ; .long xcapture_primary_screen-.-4 # call xcapture_primary_screen
    jmp .LBB6_493
.LBB6_436:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_redo-.-4       # call xsession_redo
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    jmp .LBB6_467
.LBB6_437:
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0xe8 ; .long xui_dlg_exif_comment-.-4 # call xui_dlg_exif_comment
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_439:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    jmp .LBB6_360
.LBB6_441:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_dlg_resize-.-4      # call xui_dlg_resize
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB6_466
    jmp .LBB6_245
.LBB6_443:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_245
    jmp .LBB6_467
.LBB6_444:
    .byte 0xb9,0x02,0x00,0x00,0x00             # mov ecx, 2
    jmp .LBB6_470
.LBB6_445:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB6_466
.LBB6_447:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xe8 ; .long xedit_flip_v-.-4        # call xedit_flip_v
    jmp .LBB6_466
.LBB6_449:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xe8 ; .long xedit_flip_h-.-4        # call xedit_flip_h
    jmp .LBB6_466
.LBB6_451:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xe8 ; .long xui_canvas_fit-.-4      # call xui_canvas_fit
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_452:
    .byte 0x83,0x3d ; .long g_settings+9188-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings+9188 (editor_count)], 0
    jle .LBB6_245
    .byte 0x66,0x83,0x3d ; .long g_app+1724-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+1724], 0
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    je .LBB6_2
    .byte 0x48,0x8d,0x0d ; .long g_settings+9192-.-4 # lea rcx, [rip + g_settings+9192 (editors)]
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0xe8 ; .long xexternal_launch-.-4    # call xexternal_launch
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_455:
    .byte 0x48,0x8d,0x35 ; .long g_app+128-.-4 # lea rsi, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long rebuild_folder_tree-.-4 # call rebuild_folder_tree
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    jmp .LBB6_502
.LBB6_456:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x03,0x00,0x00,0x00        # mov r8d, 3
    jmp .LBB6_360
.LBB6_458:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    jmp .LBB6_361
.LBB6_460:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB6_466
.LBB6_462:
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_245
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB6_466
.LBB6_464:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
.LBB6_360:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB6_361:
    .byte 0xe8 ; .long xui_dlg_adjust_effects-.-4 # call xui_dlg_adjust_effects
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_245
.LBB6_466:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
.LBB6_467:
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_468:
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB6_470
.LBB6_469:
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
.LBB6_470:
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    jmp .LBB6_496
.LBB6_471:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xe8 ; .long xui_canvas_toggle_fit_actual-.-4 # call xui_canvas_toggle_fit_actual
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_472:
    .byte 0x8b,0x0d ; .long g_app+1204-.-4     # mov ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB6_245
    .byte 0x83,0x3d ; .long g_app+2268-.-5 ; .byte 0x02 # cmp dword ptr [rip + g_app+2268 (frame_cnt)], 2
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    jl .LBB6_2
    .byte 0x8b,0x15 ; .long g_app+2264-.-4     # mov edx, dword ptr [rip + g_app+2264 (frame_idx)]
    .byte 0xff,0xca                            # dec edx
.LBB6_475:
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_476:
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0xf3,0x0f,0x7e,0x0d ; .long __real@3fe999999999999a-.-4 # movq xmm1, qword ptr [rip + 0.8]
.LBB6_477:
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_478:
    .byte 0xe8 ; .long xdb_begin-.-4           # call xdb_begin
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_485
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB6_487
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB6_482
.LBB6_481:
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0x48,0x39,0xcf                       # cmp rdi, rcx
    jge .LBB6_487
.LBB6_482:  # inner loop
    .byte 0x80,0x3c,0x3a,0x01                  # cmp byte ptr [rdx + rdi], 1
    jne .LBB6_481
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x05 ; .long g_app+1192-.-4 # mov r8, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4d,0x63,0x04,0xb8                  # movsxd r8, dword ptr [r8 + 4*rdi]
    .byte 0x4d,0x69,0xc0,0x58,0x04,0x00,0x00   # imul r8, r8, 1112
    .byte 0x42,0x80,0xbc,0x01,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + r8 + 1040], 0
    jne .LBB6_481
    .byte 0x4c,0x01,0xc1                       # add rcx, r8
    .byte 0x0f,0xb6,0x91,0x30,0x04,0x00,0x00   # movzx edx, byte ptr [rcx + 1072]
    .byte 0x80,0xf2,0x01                       # xor dl, 1
    .byte 0x88,0x91,0x30,0x04,0x00,0x00        # mov byte ptr [rcx + 1072], dl
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    jmp .LBB6_481
.LBB6_485:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_tags_or_ratings_f02406f2-.-4 # lea rdx, [rip + W_Could_not_save_tags_or_ratings_f02406f2]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
.LBB6_486:
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_487:
    .byte 0xe8 ; .long xdb_end-.-4             # call xdb_end
    .byte 0x84,0xc0                            # test al, al
    jne .LBB6_489
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_tags_or_ratings_f02406f2-.-4 # lea rdx, [rip + W_Could_not_save_tags_or_ratings_f02406f2]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB6_489:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    jmp .LBB6_192
.LBB6_490:
    .byte 0x48,0x8d,0x0d ; .long g_settings+6-.-4 # lea rcx, [rip + g_settings+6 (github_owner)]
    .byte 0x48,0x8d,0x15 ; .long g_settings+134-.-4 # lea rdx, [rip + g_settings+134 (github_repo)]
    .byte 0x4c,0x8d,0x84,0x24,0xc0,0x06,0x00,0x00 # lea r8, [rsp + 1728]
    .byte 0xe8 ; .long xupdate_check_github-.-4 # call xupdate_check_github
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_512
    .byte 0xc6,0x05 ; .long g_app+12840-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+12840 (has_deferred_update)], 0
    .byte 0xba,0x5a,0x00,0x00,0x00             # mov edx, 90
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x48,0x8d,0x94,0x24,0xc0,0x06,0x00,0x00 # lea rdx, [rsp + 1728]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long handle_update_prompt-.-4 # call handle_update_prompt
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_492:
    .byte 0x48,0x8b,0x1d ; .long __imp_ShowWindow-.-4 # mov rbx, qword ptr [rip + __imp_ShowWindow]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x06,0x00,0x00,0x00             # mov edx, 6
    .byte 0xff,0xd3                            # call rbx
    .byte 0xb9,0xb8,0x0b,0x00,0x00             # mov ecx, 3000
    .byte 0xff,0x15 ; .long __imp_Sleep-.-4    # call qword ptr [rip + __imp_Sleep]
    .byte 0xe8 ; .long xcapture_active_window-.-4 # call xcapture_active_window
.LBB6_493:
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x09,0x00,0x00,0x00             # mov edx, 9
    .byte 0xff,0xd3                            # call rbx
.LBB6_494:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long save_captured_and_select-.-4 # call save_captured_and_select
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_495:
    .byte 0x48,0x8d,0x35 ; .long g_settings-.-4 # lea rsi, [rip + g_settings]
    .byte 0x8b,0x05 ; .long g_settings-.-4     # mov eax, dword ptr [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x01,0xd2                            # add edx, edx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x45,0xca                       # cmovne ecx, edx
    .byte 0xe8 ; .long xtheme_set_mode-.-4     # call xtheme_set_mode
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB6_496:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    jmp .LBB6_509
.LBB6_497:
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB6_245
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
.LBB6_499:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x81,0xff,0x5e,0x04,0x00,0x00        # cmp edi, 1118
    jne .LBB6_506
    .byte 0xe8 ; .long ximg_copy_file_to_clipboard-.-4 # call ximg_copy_file_to_clipboard
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_501:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long rebuild_folder_tree-.-4 # call rebuild_folder_tree
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
.LBB6_502:
    .byte 0xe8 ; .long tree_sync_to_folder-.-4 # call tree_sync_to_folder
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_503:
    .byte 0x81,0xff,0xee,0x03,0x00,0x00        # cmp edi, 1006
    jne .LBB6_505
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB6_505:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1200]
    jmp .LBB6_250
.LBB6_506:
    .byte 0xe8 ; .long ximg_copy_text_to_clipboard-.-4 # call ximg_copy_text_to_clipboard
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_507:
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB6_509
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    .byte 0x48,0xc7,0x05 ; .long g_app+120-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+120 (mirror_fs)], 0
    jmp .LBB6_509
.LBB6_510:
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB6_245
.LBB6_511:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_copy_to_clipboard-.-4 # call ximg_copy_to_clipboard
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_512:
    .byte 0x48,0x8d,0x15 ; .long W_No_published_GitHub_releases_fou_075c7a99-.-4 # lea rdx, [rip + W_No_published_GitHub_releases_fou_075c7a99]
    .byte 0x4c,0x8d,0x05 ; .long W_Check_for_Updates_e1a93933-.-4 # lea r8, [rip + W_Check_for_Updates_e1a93933]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_513:
    .byte 0x48,0x8d,0x15 ; .long W_Select_2_to_4_images_to_compare_d367761e-.-4 # lea rdx, [rip + W_Select_2_to_4_images_to_compare_d367761e]
    .byte 0x4c,0x8d,0x05 ; .long W_Compare_b2d02582-.-4 # lea r8, [rip + W_Compare_b2d02582]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
.LBB6_514:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB6_515:
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    jmp .LBB6_292
.LBB6_516:
    .byte 0x44,0x89,0xdb                       # mov ebx, r11d
    .byte 0x81,0xe3,0xfe,0xff,0xff,0x7f        # and ebx, 2147483646
    .byte 0x4c,0x8d,0x71,0xff                  # lea r14, [rcx - 1]
    .byte 0x45,0x31,0xd2                       # xor r10d, r10d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB6_518
.LBB6_517:
    .byte 0x49,0x83,0xc2,0x02                  # add r10, 2
    .byte 0x4c,0x39,0xd3                       # cmp rbx, r10
    je .LBB6_522
.LBB6_518:  # inner loop
    .byte 0x4e,0x63,0x3c,0x92                  # movsxd r15, dword ptr [rdx + 4*r10]
    .byte 0x4d,0x69,0xff,0x58,0x04,0x00,0x00   # imul r15, r15, 1112
    .byte 0x42,0x80,0xbc,0x38,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rax + r15 + 1040], 0
    jne .LBB6_520
    .byte 0x49,0x01,0xc7                       # add r15, rax
    .byte 0x4c,0x39,0xd1                       # cmp rcx, r10
    .byte 0x45,0x0f,0x44,0xc8                  # cmove r9d, r8d
    .byte 0x4d,0x63,0xe0                       # movsxd r12, r8d
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x4e,0x89,0x3c,0xe7                  # mov qword ptr [rdi + 8*r12], r15
.LBB6_520:
    .byte 0x4e,0x63,0x7c,0x92,0x04             # movsxd r15, dword ptr [rdx + 4*r10 + 4]
    .byte 0x4d,0x69,0xff,0x58,0x04,0x00,0x00   # imul r15, r15, 1112
    .byte 0x42,0x80,0xbc,0x38,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rax + r15 + 1040], 0
    jne .LBB6_517
    .byte 0x49,0x01,0xc7                       # add r15, rax
    .byte 0x4d,0x39,0xd6                       # cmp r14, r10
    .byte 0x45,0x0f,0x44,0xc8                  # cmove r9d, r8d
    .byte 0x4d,0x63,0xe0                       # movsxd r12, r8d
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x4e,0x89,0x3c,0xe7                  # mov qword ptr [rdi + 8*r12], r15
    jmp .LBB6_517
.LBB6_522:
    .byte 0x41,0xf6,0xc3,0x01                  # test r11b, 1
    je .LBB6_525
.LBB6_523:
    .byte 0x4a,0x63,0x14,0x92                  # movsxd rdx, dword ptr [rdx + 4*r10]
    .byte 0x48,0x69,0xd2,0x58,0x04,0x00,0x00   # imul rdx, rdx, 1112
    .byte 0x80,0xbc,0x10,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rax + rdx + 1040], 0
    jne .LBB6_525
    .byte 0x48,0x01,0xd0                       # add rax, rdx
    .byte 0x49,0x39,0xca                       # cmp r10, rcx
    .byte 0x45,0x0f,0x44,0xc8                  # cmove r9d, r8d
    .byte 0x49,0x63,0xc8                       # movsxd rcx, r8d
    .byte 0x41,0xff,0xc0                       # inc r8d
    .byte 0x48,0x89,0x04,0xcf                  # mov qword ptr [rdi + 8*rcx], rax
.LBB6_525:
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB6_527
    .byte 0x48,0x8d,0x05 ; .long g_app+128-.-4 # lea rax, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xui_fullscreen_open-.-4 # call xui_fullscreen_open
.LBB6_527:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x04,0x00,0x00 # lea rcx, [rsp + 1200]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x41,0xb9,0x12,0x00,0x00,0x00        # mov r9d, 18
    .byte 0xff,0x15 ; .long __imp_PeekMessageW-.-4 # call qword ptr [rip + __imp_PeekMessageW]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_531
    .byte 0x66,0x83,0x3d ; .long g_app+15848-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+15848 (pending_open_path)], 0
    jne .LBB6_531
    .byte 0x48,0x8d,0xbc,0x24,0xc0,0x06,0x00,0x00 # lea rdi, [rsp + 1728]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xui_fullscreen_get_last_path-.-4 # call xui_fullscreen_get_last_path
    .byte 0x48,0x8d,0xb4,0x24,0x68,0x1b,0x00,0x00 # lea rsi, [rsp + 7016]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xui_fullscreen_take_last_image-.-4 # call xui_fullscreen_take_last_image
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xui_fullscreen_was_modified-.-4 # call xui_fullscreen_was_modified
    .byte 0x84,0xc0                            # test al, al
    je .LBB6_541
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x66,0x83,0xbc,0x24,0xc0,0x06,0x00,0x00,0x00 # cmp word ptr [rsp + 1728], 0
    .byte 0x48,0x0f,0x44,0xf8                  # cmove rdi, rax
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
    jmp .LBB6_554
.LBB6_531:
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long xui_fullscreen_take_last_image-.-4 # call xui_fullscreen_take_last_image
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x85,0xff                            # test edi, edi
    je .LBB6_245
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB6_39
    jmp .LBB6_40
.LBB6_533:
    .byte 0x48,0x8d,0x05 ; .long g_app+128-.-4 # lea rax, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_a57a5573-.-4 # lea r9, [rip + W_s_a57a5573]
.LBB6_534:
    .byte 0x48,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea rcx, [rsp + 1728]
    .byte 0xba,0x14,0x01,0x00,0x00             # mov edx, 276
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x05 ; .long W_explorer_exe_3149293b-.-4 # lea r8, [rip + W_explorer_exe_3149293b]
    .byte 0x4c,0x8d,0x8c,0x24,0xc0,0x06,0x00,0x00 # lea r9, [rsp + 1728]
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB6_535:
    .byte 0xff,0x15 ; .long __imp_ShellExecuteW-.-4 # call qword ptr [rip + __imp_ShellExecuteW]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_536:
    .byte 0x48,0x8b,0xbc,0x24,0xc0,0x06,0x00,0x00 # mov rdi, qword ptr [rsp + 1728]
    jmp .LBB6_249
.LBB6_537:
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    je .LBB6_539
    .byte 0x48,0x8d,0x15 ; .long W_Some_files_could_not_be_deleted_94cc8980-.-4 # lea rdx, [rip + W_Some_files_could_not_be_deleted_94cc8980]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB6_539:
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB6_540:
    .byte 0x48,0x8b,0x8c,0x24,0xc0,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1728]
    jmp .LBB6_250
.LBB6_541:
    .byte 0x66,0x83,0xbc,0x24,0xc0,0x06,0x00,0x00,0x00 # cmp word ptr [rsp + 1728], 0
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_554
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x9c,0x24,0xc0,0x06,0x00,0x00 # lea rbx, [rsp + 1728]
    jmp .LBB6_544
.LBB6_543:
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x4c,0x63,0xc2                       # movsxd r8, edx
    .byte 0x4c,0x39,0xc7                       # cmp rdi, r8
    jge .LBB6_554
.LBB6_544:  # inner loop
    .byte 0x4c,0x63,0x04,0xb8                  # movsxd r8, dword ptr [rax + 4*rdi]
    .byte 0x4d,0x69,0xc0,0x58,0x04,0x00,0x00   # imul r8, r8, 1112
    .byte 0x42,0x80,0xbc,0x01,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + r8 + 1040], 0
    jne .LBB6_543
    .byte 0x4c,0x01,0xc1                       # add rcx, r8
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_553
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    jmp .LBB6_543
.LBB6_547:
    .byte 0x48,0x8b,0x8c,0x24,0x70,0x1d,0x00,0x00 # mov rcx, qword ptr [rsp + 7536]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
.LBB6_548:
    .byte 0x48,0x8d,0x15 ; .long W_Only_one_monitor_detected_cebe31fb-.-4 # lea rdx, [rip + W_Only_one_monitor_detected_cebe31fb]
    .byte 0x4c,0x8d,0x05 ; .long W_Dual_Monitor_5b8385e3-.-4 # lea r8, [rip + W_Dual_Monitor_5b8385e3]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0xc6,0x05 ; .long g_settings+844-.-5 ; .byte 0x00 # mov byte ptr [rip + g_settings+844 (dual_monitor_preview)], 0
    jmp .LBB6_509
.LBB6_549:
    .byte 0x41,0xb8,0xec,0x03,0x00,0x00        # mov r8d, 1004
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_550:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_245
.LBB6_551:
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_245
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long ximg_copy_to_clipboard-.-4 # call ximg_copy_to_clipboard
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
.LBB6_553:
    .byte 0x4c,0x63,0xc2                       # movsxd r8, edx
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xc6,0x04,0x38,0x01                  # mov byte ptr [rax + rdi], 1
    .byte 0x89,0x3d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], edi
    .byte 0x89,0xf9                            # mov ecx, edi
    .byte 0xe8 ; .long ensure_vis_item_visible-.-4 # call ensure_vis_item_visible
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB6_554:
    .byte 0x44,0x8b,0x05 ; .long g_app+1204-.-4 # mov r8d, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_558
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB6_558
    .byte 0x44,0x3b,0x05 ; .long g_app+1200-.-4 # cmp r8d, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB6_558
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4a,0x63,0x04,0x80                  # movsxd rax, dword ptr [rax + 4*r8]
    .byte 0x48,0x69,0xc8,0x58,0x04,0x00,0x00   # imul rcx, rax, 1112
    .byte 0x48,0x03,0x0d ; .long g_app+1176-.-4 # add rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8d,0x94,0x24,0x68,0x1b,0x00,0x00 # lea rdx, [rsp + 7016]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x44,0x8b,0x05 ; .long g_app+1204-.-4 # mov r8d, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_560
.LBB6_558:
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB6_561
    .byte 0x44,0x89,0xc1                       # mov ecx, r8d
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
    jmp .LBB6_561
.LBB6_560:
    .byte 0x48,0x8d,0x94,0x24,0x68,0x1b,0x00,0x00 # lea rdx, [rsp + 7016]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    # kill: def $r8d killed $r8d killed $r8
    .byte 0xe8 ; .long install_handoff_preview-.-4 # call install_handoff_preview
    .byte 0x31,0xf6                            # xor esi, esi
.LBB6_561:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB6_2
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI6_0:
    .long .LBB6_7-.LJTI6_0
    .long .LBB6_47-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_42-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_38-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_83-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_84-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_41-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_87-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_204-.LJTI6_0
    .long .LBB6_30-.LJTI6_0
.LJTI6_1:
    .long .LBB6_205-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_200-.LJTI6_1
    .long .LBB6_193-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_21-.LJTI6_1
    .long .LBB6_21-.LJTI6_1
    .long .LBB6_29-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_204-.LJTI6_1
    .long .LBB6_29-.LJTI6_1
.LJTI6_2:
    .long .LBB6_14-.LJTI6_2
    .long .LBB6_297-.LJTI6_2
    .long .LBB6_298-.LJTI6_2
    .long .LBB6_182-.LJTI6_2
    .long .LBB6_184-.LJTI6_2
    .long .LBB6_204-.LJTI6_2
    .long .LBB6_204-.LJTI6_2
    .long .LBB6_107-.LJTI6_2
    .long .LBB6_95-.LJTI6_2
    .long .LBB6_104-.LJTI6_2
.LJTI6_3:
    .long .LBB6_415-.LJTI6_3
    .long .LBB6_426-.LJTI6_3
    .long .LBB6_429-.LJTI6_3
    .long .LBB6_407-.LJTI6_3
    .long .LBB6_322-.LJTI6_3
    .long .LBB6_322-.LJTI6_3
    .long .LBB6_411-.LJTI6_3
    .long .LBB6_419-.LJTI6_3
    .long .LBB6_400-.LJTI6_3
    .long .LBB6_318-.LJTI6_3
    .long .LBB6_406-.LJTI6_3
    .long .LBB6_391-.LJTI6_3
    .long .LBB6_417-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_443-.LJTI6_3
    .long .LBB6_436-.LJTI6_3
    .long .LBB6_441-.LJTI6_3
    .long .LBB6_320-.LJTI6_3
    .long .LBB6_328-.LJTI6_3
    .long .LBB6_312-.LJTI6_3
    .long .LBB6_331-.LJTI6_3
    .long .LBB6_395-.LJTI6_3
    .long .LBB6_449-.LJTI6_3
    .long .LBB6_447-.LJTI6_3
    .long .LBB6_387-.LJTI6_3
    .long .LBB6_386-.LJTI6_3
    .long .LBB6_393-.LJTI6_3
    .long .LBB6_376-.LJTI6_3
    .long .LBB6_437-.LJTI6_3
    .long .LBB6_452-.LJTI6_3
    .long .LBB6_379-.LJTI6_3
    .long .LBB6_306-.LJTI6_3
    .long .LBB6_306-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_358-.LJTI6_3
    .long .LBB6_439-.LJTI6_3
    .long .LBB6_433-.LJTI6_3
    .long .LBB6_456-.LJTI6_3
    .long .LBB6_460-.LJTI6_3
    .long .LBB6_356-.LJTI6_3
    .long .LBB6_402-.LJTI6_3
    .long .LBB6_445-.LJTI6_3
    .long .LBB6_462-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_464-.LJTI6_3
    .long .LBB6_365-.LJTI6_3
    .long .LBB6_458-.LJTI6_3
    .long .LBB6_427-.LJTI6_3
    .long .LBB6_404-.LJTI6_3
    .long .LBB6_372-.LJTI6_3
    .long .LBB6_351-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_314-.LJTI6_3
    .long .LBB6_471-.LJTI6_3
    .long .LBB6_418-.LJTI6_3
    .long .LBB6_476-.LJTI6_3
    .long .LBB6_472-.LJTI6_3
    .long .LBB6_362-.LJTI6_3
    .long .LBB6_344-.LJTI6_3
    .long .LBB6_347-.LJTI6_3
    .long .LBB6_468-.LJTI6_3
    .long .LBB6_469-.LJTI6_3
    .long .LBB6_444-.LJTI6_3
    .long .LBB6_330-.LJTI6_3
    .long .LBB6_478-.LJTI6_3
    .long .LBB6_339-.LJTI6_3
    .long .LBB6_451-.LJTI6_3
    .long .LBB6_297-.LJTI6_3
    .long .LBB6_298-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_294-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_333-.LJTI6_3
    .long .LBB6_309-.LJTI6_3
    .long .LBB6_305-.LJTI6_3
    .long .LBB6_435-.LJTI6_3
    .long .LBB6_355-.LJTI6_3
    .long .LBB6_492-.LJTI6_3
    .long .LBB6_304-.LJTI6_3
    .long .LBB6_304-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_374-.LJTI6_3
    .long .LBB6_340-.LJTI6_3
    .long .LBB6_353-.LJTI6_3
    .long .LBB6_377-.LJTI6_3
    .long .LBB6_397-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_345-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_336-.LJTI6_3
    .long .LBB6_490-.LJTI6_3
    .long .LBB6_342-.LJTI6_3
    .long .LBB6_338-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_455-.LJTI6_3
    .long .LBB6_501-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_388-.LJTI6_3
    .long .LBB6_330-.LJTI6_3
    .long .LBB6_314-.LJTI6_3
    .long .LBB6_333-.LJTI6_3
    .long .LBB6_309-.LJTI6_3
    .long .LBB6_312-.LJTI6_3
    .long .LBB6_331-.LJTI6_3
    .long .LBB6_320-.LJTI6_3
    .long .LBB6_328-.LJTI6_3
    .long .LBB6_305-.LJTI6_3
    .long .LBB6_304-.LJTI6_3
    .long .LBB6_318-.LJTI6_3
    .long .LBB6_495-.LJTI6_3
    .long .LBB6_336-.LJTI6_3
    .long .LBB6_2-.LJTI6_3
    .long .LBB6_367-.LJTI6_3
    .text
    .seh_endproc

# maybe_start_auto_update_check(hwnd, is_startup)
    .def maybe_start_auto_update_check; .scl 3; .type 32; .endef
    .p2align 2
maybe_start_auto_update_check:
    .seh_proc maybe_start_auto_update_check
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB7_8
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB7_8
    .byte 0x80,0x3d ; .long g_app+7553-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+7553 (update_check_inflight)], 0
    jne .LBB7_8
    .byte 0x80,0x3d ; .long g_app+7554-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+7554 (update_prompt_open)], 0
    jne .LBB7_8
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x4c,0x8b,0x05 ; .long g_settings+272-.-4 # mov r8, qword ptr [rip + g_settings+272 (last_update_check_unix)]
    .byte 0x8b,0x15 ; .long g_settings+264-.-4 # mov edx, dword ptr [rip + g_settings+264 (update_check_interval_hours)]
    .byte 0x0f,0xb6,0x0d ; .long g_settings+4-.-4 # movzx ecx, byte ptr [rip + g_settings+4 (auto_update_enabled)]
    .byte 0x88,0x5c,0x24,0x20                  # mov byte ptr [rsp + 32], bl
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xe8 ; .long xupdate_should_check-.-4 # call xupdate_should_check
    .byte 0x84,0xc0                            # test al, al
    je .LBB7_8
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x08,0x01,0x00,0x00             # mov edx, 264
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_8
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0x30                       # mov qword ptr [rax], rsi
    .byte 0x48,0x8d,0x48,0x08                  # lea rcx, [rax + 8]
    .byte 0x4c,0x8d,0x05 ; .long g_settings+6-.-4 # lea r8, [rip + g_settings+6 (github_owner)]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x81,0xc1,0x88,0x00,0x00,0x00   # add rcx, 136
    .byte 0x4c,0x8d,0x05 ; .long g_settings+134-.-4 # lea r8, [rip + g_settings+134 (github_repo)]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0xc6,0x05 ; .long g_app+7553-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+7553 (update_check_inflight)], 1
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x05 ; .long update_check_thread-.-4 # lea r8, [rip + update_check_thread]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_CreateThread-.-4 # call qword ptr [rip + __imp_CreateThread]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB7_7
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_CloseHandle-.-4 # rex64 jmp qword ptr [rip + __imp_CloseHandle]
.LBB7_8:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_7:
    .byte 0xc6,0x05 ; .long g_app+7553-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+7553 (update_check_inflight)], 0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long free-.-4                # jmp free
    .seh_endproc

# __local_stdio_printf_options
    .def __local_stdio_printf_options; .scl 2; .type 32; .endef

    .section .text,"xr",discard,__local_stdio_printf_options
    .globl __local_stdio_printf_options
    .p2align 2
__local_stdio_printf_options:
    .byte 0x48,0x8d,0x05 ; .long __local_stdio_printf_options._OptionsStorage-.-4 # lea rax, [rip + __local_stdio_printf_options._OptionsStorage]
    .byte 0xc3                                 # ret

# allow_selection(index)
    .def allow_selection; .scl 3; .type 32; .endef
    .text
    .p2align 2
allow_selection:
    .seh_proc allow_selection
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x89,0xce                            # mov esi, ecx
    .byte 0x3b,0x0d ; .long g_app+1204-.-4     # cmp ecx, dword ptr [rip + g_app+1204 (selected_vis)]
    jne .LBB9_3
    .byte 0x48,0x83,0x3d ; .long g_app+1224-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1224 (session)], 0
    je .LBB9_3
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0xce                       # movsxd rcx, esi
    .byte 0x48,0x63,0x04,0x88                  # movsxd rax, dword ptr [rax + 4*rcx]
    .byte 0x48,0x69,0xc8,0x58,0x04,0x00,0x00   # imul rcx, rax, 1112
    .byte 0x48,0x03,0x0d ; .long g_app+1176-.-4 # add rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8d,0x15 ; .long g_app+1724-.-4 # lea rdx, [rip + g_app+1724]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB9_10
.LBB9_3:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB9_4
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+2244], 0
    jne .LBB9_7
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0xd6                       # movsxd rdx, esi
    .byte 0x48,0x63,0x04,0x90                  # movsxd rax, dword ptr [rax + 4*rdx]
    .byte 0x48,0x69,0xd0,0x58,0x04,0x00,0x00   # imul rdx, rax, 1112
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x80,0xbc,0x11,0x10,0x04,0x00,0x00,0x01 # cmp byte ptr [rcx + rdx + 1040], 1
    jne .LBB9_11
.LBB9_7:
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB9_9
    .byte 0x48,0x8d,0x35 ; .long g_app+15120-.-4 # lea rsi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB9_9:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_app+2256-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+2256 (preview_thumb)], 0
.LBB9_10:
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB9_11
.LBB9_4:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB9_11:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ensure_vis_item_visible(idx)
    .def ensure_vis_item_visible; .scl 3; .type 32; .endef
    .p2align 2
ensure_vis_item_visible:
    .seh_proc ensure_vis_item_visible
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
    .byte 0x48,0x83,0xec,0x40                  # sub rsp, 64
    .seh_stackalloc 64
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB10_9
    .byte 0x48,0x8b,0x05 ; .long g_app+104-.-4 # mov rax, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB10_9
    .byte 0x3b,0x0d ; .long g_app+1200-.-4     # cmp ecx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB10_9
    .byte 0x89,0xce                            # mov esi, ecx
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetClientRect-.-4 # mov r15, qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x44,0x8b,0x35 ; .long g_settings+280-.-4 # mov r14d, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x41,0x8d,0x5e,0x2c                  # lea ebx, [r14 + 44]
    .byte 0x8b,0x7c,0x24,0x30                  # mov edi, dword ptr [rsp + 48]
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x8b,0x4c,0x24,0x34                  # mov ecx, dword ptr [rsp + 52]
    .byte 0x2b,0x4c,0x24,0x2c                  # sub ecx, dword ptr [rsp + 44]
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x9e,0xc0                       # setle al
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x9e,0xc2                       # setle dl
    .byte 0x08,0xc2                            # or dl, al
    jne .LBB10_9
    .byte 0x83,0xc7,0xf0                       # add edi, -16
    .byte 0x41,0x83,0xc6,0x18                  # add r14d, 24
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x99                                 # cdq
    .byte 0x41,0xf7,0xfe                       # idiv r14d
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x44,0x0f,0x4d,0xc8                  # cmovge r9d, eax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xf7,0xf1                       # div r9d
    # kill: def $eax killed $eax def $rax
    .byte 0x0f,0xaf,0xc3                       # imul eax, ebx
    .byte 0x44,0x8d,0x48,0x08                  # lea r9d, [rax + 8]
    .byte 0x8b,0x15 ; .long g_app+1216-.-4     # mov edx, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x41,0x39,0xd1                       # cmp r9d, edx
    jl .LBB10_7
    .byte 0x01,0xd8                            # add eax, ebx
    .byte 0x83,0xc0,0x08                       # add eax, 8
    .byte 0x01,0xca                            # add edx, ecx
    .byte 0x39,0xd0                            # cmp eax, edx
    jle .LBB10_8
    .byte 0x29,0xc8                            # sub eax, ecx
    .byte 0x83,0xc0,0x08                       # add eax, 8
.LBB10_7:
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x44,0x0f,0x4f,0xc0                  # cmovg r8d, eax
    .byte 0x44,0x89,0x05 ; .long g_app+1216-.-4 # mov dword ptr [rip + g_app+1216 (scroll_y)], r8d
.LBB10_8:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0xe8 ; .long sync_scroll_viewport_hints-.-4 # call sync_scroll_viewport_hints
.LBB10_9:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB10_11
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x40                  # add rsp, 64
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB10_11:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# load_preview_for_vis_index(vis_idx, frame)
    .def load_preview_for_vis_index; .scl 3; .type 32; .endef
    .p2align 2
load_preview_for_vis_index:
    .seh_proc load_preview_for_vis_index
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x85,0xc9                            # test ecx, ecx
    js .LBB11_21
    .byte 0x3b,0x0d ; .long g_app+1200-.-4     # cmp ecx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB11_21
    .byte 0x48,0x8b,0x35 ; .long g_app+1176-.-4 # mov rsi, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x41,0x89,0xc8                       # mov r8d, ecx
    .byte 0x4a,0x63,0x04,0x80                  # movsxd rax, dword ptr [rax + 4*r8]
    .byte 0x48,0x69,0xf8,0x58,0x04,0x00,0x00   # imul rdi, rax, 1112
    .byte 0x80,0xbc,0x3e,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rsi + rdi + 1040], 0
    jne .LBB11_21
    .byte 0x48,0x8b,0x05 ; .long g_app-.-4     # mov rax, qword ptr [rip + g_app]
    .byte 0x4c,0x8d,0x05 ; .long g_app+1224-.-4 # lea r8, [rip + g_app+1224 (session)]
    .byte 0x89,0xcd                            # mov ebp, ecx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x4c,0x89,0xc2                       # mov rdx, r8
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_21
    .byte 0x48,0x01,0xfe                       # add rsi, rdi
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB11_6
    .byte 0x48,0x8d,0x3d ; .long g_app+15120-.-4 # lea rdi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB11_6:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_app+2256-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+2256 (preview_thumb)], 0
    .byte 0x48,0x8d,0x3d ; .long g_app+14896-.-4 # lea rdi, [rip + g_app+14896 (thumb_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x48,0x8b,0x8e,0x40,0x04,0x00,0x00   # mov rcx, qword ptr [rsi + 1088]
    .byte 0xe8 ; .long ximg_clone-.-4          # call ximg_clone
    .byte 0x48,0x89,0x05 ; .long g_app+2256-.-4 # mov qword ptr [rip + g_app+2256 (preview_thumb)], rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8b,0x15 ; .long g_app+2256-.-4 # mov rdx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_8
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
.LBB11_8:
    .byte 0x48,0x83,0x3d ; .long g_app+15176-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+15176 (prev_thread)], 0
    je .LBB11_11
    .byte 0x48,0x8d,0x3d ; .long g_app+15120-.-4 # lea rdi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0x48,0x8d,0x0d ; .long g_app+15194-.-4 # lea rcx, [rip + g_app+15194 (prev_req_path)]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x89,0x1d ; .long g_app+15716-.-4    # mov dword ptr [rip + g_app+15716 (prev_req_frame)], ebx
    .byte 0x89,0x2d ; .long g_app+15720-.-4    # mov dword ptr [rip + g_app+15720 (prev_req_vis_idx)], ebp
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+15192 (prev_pending)], 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB11_23
    .byte 0x48,0x8d,0x0d ; .long g_app+15160-.-4 # lea rcx, [rip + g_app+15160 (prev_cv)]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_WakeConditionVariable-.-4 # rex64 jmp qword ptr [rip + __imp_WakeConditionVariable]
.LBB11_11:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long is_multiframe_ext-.-4   # call is_multiframe_ext
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB11_13
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
    # kill: def $eax killed $eax def $rax
.LBB11_13:
    .byte 0x89,0x05 ; .long g_app+2268-.-4     # mov dword ptr [rip + g_app+2268 (frame_cnt)], eax
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x49,0xcb                       # cmovns ecx, ebx
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x4c,0xf9                       # cmovl edi, ecx
    .byte 0x89,0x3d ; .long g_app+2264-.-4     # mov dword ptr [rip + g_app+2264 (frame_idx)], edi
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xfa                            # mov edx, edi
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB11_21
    .byte 0x8b,0x03                            # mov eax, dword ptr [rbx]
    .byte 0x89,0x86,0x28,0x04,0x00,0x00        # mov dword ptr [rsi + 1064], eax
    .byte 0x8b,0x43,0x04                       # mov eax, dword ptr [rbx + 4]
    .byte 0x89,0x86,0x2c,0x04,0x00,0x00        # mov dword ptr [rsi + 1068], eax
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xsession_init_take-.-4  # call xsession_init_take
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB11_18
    .byte 0x83,0x3d ; .long g_app+2268-.-5 ; .byte 0x02 # cmp dword ptr [rip + g_app+2268 (frame_cnt)], 2
    jl .LBB11_18
    .byte 0xc7,0x44,0x24,0x2c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 44], 0
    .byte 0x48,0x8d,0x54,0x24,0x2c             # lea rdx, [rsp + 44]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_load_animation-.-4 # call ximg_load_animation
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x44,0x8b,0x44,0x24,0x2c             # mov r8d, dword ptr [rsp + 44]
    .byte 0x41,0x83,0xf8,0x02                  # cmp r8d, 2
    .byte 0x0f,0x9d,0xc2                       # setge dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB11_18
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xui_canvas_set_animation-.-4 # call xui_canvas_set_animation
.LBB11_18:
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_21
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB11_21
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xui_fullscreen_mirror_show-.-4 # call xui_fullscreen_mirror_show
.LBB11_21:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB11_23
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB11_23:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# update_status_bar
    .def update_status_bar; .scl 3; .type 32; .endef
    .p2align 2
update_status_bar:
    .seh_proc update_status_bar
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
    .byte 0x48,0x81,0xec,0x20,0x05,0x00,0x00   # sub rsp, 1312
    .seh_stackalloc 1312
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x18,0x05,0x00,0x00 # mov qword ptr [rsp + 1304], rax
    .byte 0x44,0x8b,0x05 ; .long g_app+1184-.-4 # mov r8d, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB12_1
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x41,0x83,0xf8,0x01                  # cmp r8d, 1
    jne .LBB12_16
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB12_5
.LBB12_1:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x31,0xf6                            # xor esi, esi
    jmp .LBB12_7
.LBB12_16:
    .byte 0x45,0x89,0xc1                       # mov r9d, r8d
    .byte 0x41,0x81,0xe1,0xfe,0xff,0xff,0x7f   # and r9d, 2147483646
    .byte 0x4c,0x8d,0x91,0x70,0x08,0x00,0x00   # lea r10, [rcx + 2160]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB12_17
.LBB12_21:
    .byte 0x48,0x83,0xc2,0x02                  # add rdx, 2
    .byte 0x49,0x81,0xc2,0xb0,0x08,0x00,0x00   # add r10, 2224
    .byte 0x49,0x39,0xd1                       # cmp r9, rdx
    je .LBB12_4
.LBB12_17:  # inner loop
    .byte 0x41,0x80,0xba,0xa0,0xfb,0xff,0xff,0x00 # cmp byte ptr [r10 - 1120], 0
    jne .LBB12_19
    .byte 0xff,0xc6                            # inc esi
    .byte 0x49,0x03,0x82,0xa8,0xfb,0xff,0xff   # add rax, qword ptr [r10 - 1112]
.LBB12_19:
    .byte 0x41,0x80,0x7a,0xf8,0x00             # cmp byte ptr [r10 - 8], 0
    jne .LBB12_21
    .byte 0xff,0xc6                            # inc esi
    .byte 0x49,0x03,0x02                       # add rax, qword ptr [r10]
    jmp .LBB12_21
.LBB12_4:
    .byte 0x41,0xf6,0xc0,0x01                  # test r8b, 1
    je .LBB12_7
.LBB12_5:
    .byte 0x48,0x69,0xd2,0x58,0x04,0x00,0x00   # imul rdx, rdx, 1112
    .byte 0x80,0xbc,0x11,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rcx + rdx + 1040], 0
    jne .LBB12_7
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xc6                            # inc esi
    .byte 0x48,0x03,0x81,0x18,0x04,0x00,0x00   # add rax, qword ptr [rcx + 1048]
.LBB12_7:
    .byte 0x8b,0x0d ; .long g_app+1200-.-4     # mov ecx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc9                            # test ecx, ecx
    jle .LBB12_14
    .byte 0x48,0x8b,0x15 ; .long g_app+1208-.-4 # mov rdx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x83,0xf9,0x08                       # cmp ecx, 8
    jae .LBB12_11
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB12_10
.LBB12_11:
    .byte 0x41,0x89,0xc8                       # mov r8d, ecx
    .byte 0x41,0x81,0xe0,0xf8,0xff,0xff,0x7f   # and r8d, 2147483640
    .byte 0x66,0x0f,0xef,0xc9                  # pxor xmm1, xmm1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x66,0x0f,0xef,0xd2                  # pxor xmm2, xmm2
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
.LBB12_12:  # inner loop
    .byte 0x66,0x42,0x0f,0x6e,0x1c,0x0a        # movd xmm3, dword ptr [rdx + r9]
    .byte 0x66,0x42,0x0f,0x6e,0x64,0x0a,0x04   # movd xmm4, dword ptr [rdx + r9 + 4]
    .byte 0x66,0x0f,0x60,0xd9                  # punpcklbw xmm3, xmm1
    .byte 0x66,0x0f,0x61,0xd9                  # punpcklwd xmm3, xmm1
    .byte 0x66,0x0f,0xfe,0xd3                  # paddd xmm2, xmm3
    .byte 0x66,0x0f,0x60,0xe1                  # punpcklbw xmm4, xmm1
    .byte 0x66,0x0f,0x61,0xe1                  # punpcklwd xmm4, xmm1
    .byte 0x66,0x0f,0xfe,0xc4                  # paddd xmm0, xmm4
    .byte 0x49,0x83,0xc1,0x08                  # add r9, 8
    .byte 0x4d,0x39,0xc8                       # cmp r8, r9
    jne .LBB12_12
    .byte 0x66,0x0f,0xfe,0xc2                  # paddd xmm0, xmm2
    .byte 0x66,0x0f,0x70,0xc8,0xee             # pshufd xmm1, xmm0, 238
    .byte 0x66,0x0f,0xfe,0xc8                  # paddd xmm1, xmm0
    .byte 0x66,0x0f,0x70,0xc1,0x55             # pshufd xmm0, xmm1, 85
    .byte 0x66,0x0f,0xfe,0xc1                  # paddd xmm0, xmm1
    .byte 0x66,0x0f,0x7e,0xc7                  # movd edi, xmm0
    .byte 0x41,0x39,0xc8                       # cmp r8d, ecx
    je .LBB12_14
.LBB12_10:  # inner loop
    .byte 0x46,0x0f,0xb6,0x0c,0x02             # movzx r9d, byte ptr [rdx + r8]
    .byte 0x44,0x01,0xcf                       # add edi, r9d
    .byte 0x49,0xff,0xc0                       # inc r8
    .byte 0x4c,0x39,0xc1                       # cmp rcx, r8
    jne .LBB12_10
.LBB12_14:
    .byte 0x48,0x3d,0xff,0x03,0x00,0x00        # cmp rax, 1023
    jg .LBB12_22
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_lld_B_2b617a11-.-4 # lea r9, [rip + W_lld_B_2b617a11]
    jmp .LBB12_25
.LBB12_22:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0xf2,0x48,0x0f,0x2a,0xc0             # cvtsi2sd xmm0, rax
    .byte 0x48,0x3d,0xff,0xff,0x0f,0x00        # cmp rax, 1048575
    ja .LBB12_24
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3f50000000000000-.-4 # mulsd xmm0, qword ptr [rip + 0.0009765625]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0x4c,0x8d,0x0d ; .long W_1f_KB_7f41e6f7-.-4 # lea r9, [rip + W_1f_KB_7f41e6f7]
    jmp .LBB12_25
.LBB12_24:
    .byte 0xf2,0x0f,0x59,0x05 ; .long __real@3eb0000000000000-.-4 # mulsd xmm0, qword ptr [rip + 9.5367431640625e-07]
    .byte 0xf2,0x0f,0x11,0x44,0x24,0x20        # movsd qword ptr [rsp + 32], xmm0
    .byte 0x4c,0x8d,0x0d ; .long W_2f_MB_0d9e2cb0-.-4 # lea r9, [rip + W_2f_MB_0d9e2cb0]
.LBB12_25:
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x04,0x00,0x00 # lea rcx, [rsp + 1240]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x84,0x24,0xd8,0x04,0x00,0x00 # lea rax, [rsp + 1240]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x89,0x74,0x24,0x20                  # mov dword ptr [rsp + 32], esi
    .byte 0x4c,0x8d,0x0d ; .long W_d_images_s_a09203c9-.-4 # lea r9, [rip + W_d_images_s_a09203c9]
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x03,0x00,0x00 # lea rcx, [rsp + 984]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0x4c,0x8d,0x0d ; .long W_d_selected_e0a34b3e-.-4 # lea r9, [rip + W_d_selected_e0a34b3e]
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x03,0x00,0x00 # lea rcx, [rsp + 856]
    .byte 0xba,0x40,0x00,0x00,0x00             # mov edx, 64
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x05 ; .long g_app+1224-.-4 # mov rax, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB12_27
    .byte 0x8b,0x0d ; .long g_app+2268-.-4     # mov ecx, dword ptr [rip + g_app+2268 (frame_cnt)]
    .byte 0x83,0xf9,0x02                       # cmp ecx, 2
    .byte 0xbe,0x01,0x00,0x00,0x00             # mov esi, 1
    .byte 0x0f,0x4d,0xf1                       # cmovge esi, ecx
    .byte 0x8b,0x3d ; .long g_app+2264-.-4     # mov edi, dword ptr [rip + g_app+2264 (frame_idx)]
    .byte 0xff,0xc7                            # inc edi
    .byte 0x8b,0x18                            # mov ebx, dword ptr [rax]
    .byte 0x8b,0x68,0x04                       # mov ebp, dword ptr [rax + 4]
    .byte 0x48,0x8d,0x05 ; .long W_symbol_8feeb8b4-.-4 # lea rax, [rip + W_symbol_8feeb8b4]
    .byte 0x4c,0x8d,0x35 ; .long A_data_66d982d3-.-4 # lea r14, [rip + A_data_66d982d3]
    .byte 0x80,0x3d ; .long g_app+2244-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+2244], 0
    .byte 0x4c,0x0f,0x45,0xf0                  # cmovne r14, rax
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x89,0x74,0x24,0x48                  # mov dword ptr [rsp + 72], esi
    .byte 0x89,0x7c,0x24,0x40                  # mov dword ptr [rsp + 64], edi
    .byte 0x89,0x6c,0x24,0x38                  # mov dword ptr [rsp + 56], ebp
    .byte 0x89,0x5c,0x24,0x30                  # mov dword ptr [rsp + 48], ebx
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_dx_d_Page_d_d_db32dc1e-.-4 # lea r9, [rip + W_s_s_dx_d_Page_d_d_db32dc1e]
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x01,0x00,0x00 # lea rcx, [rsp + 344]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    jmp .LBB12_28
.LBB12_27:
    .byte 0x4c,0x8d,0x05 ; .long W_Ready_d315cb48-.-4 # lea r8, [rip + W_Ready_d315cb48]
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x01,0x00,0x00 # lea rcx, [rsp + 344]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB12_28:
    .byte 0x8b,0x05 ; .long g_settings-.-4     # mov eax, dword ptr [rip + g_settings]
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    je .LBB12_29
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jne .LBB12_31
    .byte 0x48,0x8d,0x05 ; .long W_Dark_e9ac00d2-.-4 # lea rax, [rip + W_Dark_e9ac00d2]
    jmp .LBB12_33
.LBB12_29:
    .byte 0x48,0x8d,0x05 ; .long W_Light_606bf482-.-4 # lea rax, [rip + W_Light_606bf482]
    jmp .LBB12_33
.LBB12_31:
    .byte 0x83,0x3d ; .long g_effective_theme-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_effective_theme], 1
    .byte 0x48,0x8d,0x0d ; .long W_Follow_System_Dark_6605ebac-.-4 # lea rcx, [rip + W_Follow_System_Dark_6605ebac]
    .byte 0x48,0x8d,0x05 ; .long W_Follow_System_Light_f3d6ff1e-.-4 # lea rax, [rip + W_Follow_System_Light_f3d6ff1e]
    .byte 0x48,0x0f,0x44,0xc1                  # cmove rax, rcx
.LBB12_33:
    .byte 0x48,0x8d,0x0d ; .long W_UPDATE_READY_bb1ae078-.-4 # lea rcx, [rip + W_UPDATE_READY_bb1ae078]
    .byte 0x80,0x3d ; .long g_app+7552-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+7552 (has_pending_update)], 0
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0x48,0x0f,0x44,0xca                  # cmove rcx, rdx
    .byte 0x4c,0x8d,0x05 ; .long W_PORTABLE_bfb53691-.-4 # lea r8, [rip + W_PORTABLE_bfb53691]
    .byte 0x80,0x3d ; .long g_settings+860-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+860 (portable_mode)], 0
    .byte 0x4c,0x0f,0x44,0xc2                  # cmove r8, rdx
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x89,0x4c,0x24,0x28             # mov qword ptr [rsp + 40], rcx
    .byte 0x4c,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], r8
    .byte 0x4c,0x8d,0x0d ; .long W_s_sTheme_s_f967e907-.-4 # lea r9, [rip + W_s_sTheme_s_f967e907]
    .byte 0x48,0x8d,0x74,0x24,0x58             # lea rsi, [rsp + 88]
    .byte 0xba,0x80,0x00,0x00,0x00             # mov edx, 128
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8d,0x0d ; .long g_app+12842-.-4 # lea rcx, [rip + g_app+12842 (status_parts)]
    .byte 0x4c,0x8d,0x84,0x24,0xd8,0x03,0x00,0x00 # lea r8, [rsp + 984]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x0d ; .long g_app+13354-.-4 # lea rcx, [rip + g_app+13354]
    .byte 0x4c,0x8d,0x84,0x24,0x58,0x03,0x00,0x00 # lea r8, [rsp + 856]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x0d ; .long g_app+13866-.-4 # lea rcx, [rip + g_app+13866]
    .byte 0x4c,0x8d,0x84,0x24,0x58,0x01,0x00,0x00 # lea r8, [rsp + 344]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x0d ; .long g_app+14378-.-4 # lea rcx, [rip + g_app+14378]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8b,0x0d ; .long g_app+112-.-4 # mov rcx, qword ptr [rip + g_app+112 (statusbar)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB12_35
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB12_35:
    .byte 0x48,0x8b,0x84,0x24,0x18,0x05,0x00,0x00 # mov rax, qword ptr [rsp + 1304]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB12_37
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x20,0x05,0x00,0x00   # add rsp, 1312
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB12_37:
    .byte 0x48,0x8b,0x8c,0x24,0x18,0x05,0x00,0x00 # mov rcx, qword ptr [rsp + 1304]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# clear_preview
    .def clear_preview; .scl 3; .type 32; .endef
    .p2align 2
clear_preview:
    .seh_proc clear_preview
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB13_2
    .byte 0x48,0x8d,0x35 ; .long g_app+15120-.-4 # lea rsi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB13_2:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_app+2256-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+2256 (preview_thumb)], 0
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# refresh_preview_session
    .def refresh_preview_session; .scl 3; .type 32; .endef
    .p2align 2
refresh_preview_session:
    .seh_proc refresh_preview_session
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0xb8,0x40,0x10,0x00,0x00             # mov eax, 4160
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 4160
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x38,0x10,0x00,0x00 # mov qword ptr [rsp + 4152], rax
    .byte 0x48,0x8b,0x15 ; .long g_app+1224-.-4 # mov rdx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x8b,0x0d ; .long g_app+88-.-4  # mov rcx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB14_1
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x48,0x8b,0x0d ; .long g_app+1224-.-4 # mov rcx, qword ptr [rip + g_app+1224 (session)]
    .byte 0x48,0x8d,0x74,0x24,0x20             # lea rsi, [rsp + 32]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xedit_compute_histogram-.-4 # call xedit_compute_histogram
    .byte 0x48,0x8b,0x0d ; .long g_app+96-.-4  # mov rcx, qword ptr [rip + g_app+96 (histogram)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xui_hist_set_data-.-4   # call xui_hist_set_data
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0x48,0x8b,0x84,0x24,0x38,0x10,0x00,0x00 # mov rax, qword ptr [rsp + 4152]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB14_5
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x40,0x10,0x00,0x00   # add rsp, 4160
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB14_1:
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x48,0x8b,0x0d ; .long g_app+96-.-4  # mov rcx, qword ptr [rip + g_app+96 (histogram)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xui_hist_set_data-.-4   # call xui_hist_set_data
    .byte 0x48,0x8b,0x84,0x24,0x38,0x10,0x00,0x00 # mov rax, qword ptr [rsp + 4152]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB14_5
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x40,0x10,0x00,0x00   # add rsp, 4160
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long update_status_bar-.-4   # jmp update_status_bar
.LBB14_5:
    .byte 0x48,0x8b,0x8c,0x24,0x38,0x10,0x00,0x00 # mov rcx, qword ptr [rsp + 4152]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# sync_scroll_viewport_hints(hwnd)
    .def sync_scroll_viewport_hints; .scl 3; .type 32; .endef
    .p2align 2
sync_scroll_viewport_hints:
    .seh_proc sync_scroll_viewport_hints
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x55                                 # push rbp
    .seh_pushreg rbp
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_13
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jle .LBB15_13
    .byte 0x48,0x8b,0x3d ; .long __imp_GetClientRect-.-4 # mov rdi, qword ptr [rip + __imp_GetClientRect]
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xff,0xd7                            # call rdi
    .byte 0x8b,0x1d ; .long g_settings+280-.-4 # mov ebx, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x8d,0x4b,0x18                       # lea ecx, [rbx + 24]
    .byte 0x83,0xc3,0x2c                       # add ebx, 44
    .byte 0x8b,0x44,0x24,0x28                  # mov eax, dword ptr [rsp + 40]
    .byte 0x83,0xc0,0xf0                       # add eax, -16
    .byte 0x99                                 # cdq
    .byte 0xf7,0xf9                            # idiv ecx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xbd,0x01,0x00,0x00,0x00             # mov ebp, 1
    .byte 0x0f,0x4d,0xe8                       # cmovge ebp, eax
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0x85,0xdb                            # test ebx, ebx
    jle .LBB15_13
    .byte 0x8b,0x74,0x24,0x2c                  # mov esi, dword ptr [rsp + 44]
    .byte 0x2b,0x74,0x24,0x24                  # sub esi, dword ptr [rsp + 36]
    .byte 0x85,0xf6                            # test esi, esi
    jle .LBB15_13
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 0
    je .LBB15_13
    .byte 0x8b,0x3d ; .long g_app+1216-.-4     # mov edi, dword ptr [rip + g_app+1216 (scroll_y)]
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x44,0x8b,0x0d ; .long g_app+1200-.-4 # mov r9d, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    jle .LBB15_6
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x99                                 # cdq
    .byte 0xf7,0xfb                            # idiv ebx
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x4e,0xc8                  # cmovle ecx, r8d
    .byte 0x0f,0xaf,0xcd                       # imul ecx, ebp
    .byte 0x01,0xfe                            # add esi, edi
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x99                                 # cdq
    .byte 0xf7,0xfb                            # idiv ebx
    .byte 0x83,0xc0,0x02                       # add eax, 2
    .byte 0x0f,0xaf,0xc5                       # imul eax, ebp
    .byte 0xff,0xc8                            # dec eax
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x44,0x0f,0x4f,0xc1                  # cmovg r8d, ecx
    .byte 0x41,0x8d,0x51,0xff                  # lea edx, [r9 - 1]
    .byte 0x44,0x39,0xc9                       # cmp ecx, r9d
    .byte 0x44,0x0f,0x4d,0xc2                  # cmovge r8d, edx
    .byte 0x44,0x39,0xc0                       # cmp eax, r8d
    .byte 0x41,0x0f,0x4e,0xc0                  # cmovle eax, r8d
    .byte 0x44,0x39,0xc8                       # cmp eax, r9d
    .byte 0x0f,0x43,0xc2                       # cmovae eax, edx
    .byte 0x8b,0x0d ; .long g_app+15072-.-4    # mov ecx, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x44,0x39,0xc1                       # cmp ecx, r8d
    jne .LBB15_9
    .byte 0x8b,0x0d ; .long g_app+15076-.-4    # mov ecx, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x39,0xc1                            # cmp ecx, eax
    je .LBB15_11
.LBB15_9:
    .byte 0x44,0x89,0x05 ; .long g_app+15072-.-4 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], r8d
    .byte 0x89,0x05 ; .long g_app+15076-.-4    # mov dword ptr [rip + g_app+15076 (vis_last_hint)], eax
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], eax
    .byte 0x41,0xff,0xc8                       # dec r8d
    jmp .LBB15_10
.LBB15_6:
    .byte 0xc7,0x05 ; .long g_app+15072-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15076-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15076 (vis_last_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15080-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15080 (ring_down)], 0
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
.LBB15_10:
    .byte 0x44,0x89,0x05 ; .long g_app+15084-.-4 # mov dword ptr [rip + g_app+15084 (ring_up)], r8d
.LBB15_11:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB15_13
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
.LBB15_13:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB15_15
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB15_15:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# is_multiframe_ext(path)
    .def is_multiframe_ext; .scl 3; .type 32; .endef
    .p2align 2
is_multiframe_ext:
    .seh_proc is_multiframe_ext
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB16_11
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    je .LBB16_11
    .byte 0x48,0x8d,0x15 ; .long W_gif_58375eac-.-4 # lea rdx, [rip + W_gif_58375eac]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb0,0x01                            # mov al, 1
    .byte 0x85,0xc9                            # test ecx, ecx
    je .LBB16_17
    .byte 0x48,0x8d,0x15 ; .long W_tif_0a181207-.-4 # lea rdx, [rip + W_tif_0a181207]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_16
    .byte 0x48,0x8d,0x15 ; .long W_tiff_cef5d3ff-.-4 # lea rdx, [rip + W_tiff_cef5d3ff]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_16
    .byte 0x48,0x8d,0x15 ; .long W_webp_51e8bb06-.-4 # lea rdx, [rip + W_webp_51e8bb06]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_16
    .byte 0x48,0x8d,0x15 ; .long W_heic_d3fdfc05-.-4 # lea rdx, [rip + W_heic_d3fdfc05]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_16
    .byte 0x48,0x8d,0x15 ; .long W_heif_30a0531b-.-4 # lea rdx, [rip + W_heif_30a0531b]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB16_16
    .byte 0x48,0x8d,0x15 ; .long W_ico_e7beae2f-.-4 # lea rdx, [rip + W_ico_e7beae2f]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0xb0,0x01                            # mov al, 1
    je .LBB16_17
    .byte 0x48,0x8d,0x15 ; .long W_cur_6ca89468-.-4 # lea rdx, [rip + W_cur_6ca89468]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc0                       # sete al
    jmp .LBB16_17
.LBB16_11:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB16_17
.LBB16_16:
    .byte 0xb0,0x01                            # mov al, 1
.LBB16_17:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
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
    jne .LBB17_2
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
.LBB17_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# thumb_refresh_grid_gdi
    .def thumb_refresh_grid_gdi; .scl 3; .type 32; .endef
    .text
    .p2align 2
thumb_refresh_grid_gdi:
    .seh_proc thumb_refresh_grid_gdi
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_app+15776-.-4 # mov rcx, qword ptr [rip + g_app+15776 (grid_pen_sel)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_2
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_2:
    .byte 0x48,0x8b,0x0d ; .long g_app+15784-.-4 # mov rcx, qword ptr [rip + g_app+15784 (grid_pen_norm)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_4
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_4:
    .byte 0x48,0x8b,0x0d ; .long g_app+15792-.-4 # mov rcx, qword ptr [rip + g_app+15792 (grid_br_cbg)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_6
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_6:
    .byte 0x48,0x8b,0x0d ; .long g_app+15800-.-4 # mov rcx, qword ptr [rip + g_app+15800 (grid_br_tag1)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_8
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_8:
    .byte 0x48,0x8b,0x0d ; .long g_app+15808-.-4 # mov rcx, qword ptr [rip + g_app+15808 (grid_br_tag0)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_10
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_10:
    .byte 0x48,0x8b,0x0d ; .long g_app+15816-.-4 # mov rcx, qword ptr [rip + g_app+15816 (grid_br_star)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_12
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_12:
    .byte 0x48,0x8b,0x0d ; .long g_app+15824-.-4 # mov rcx, qword ptr [rip + g_app+15824 (grid_br_ftab)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_14:
    .byte 0x48,0x8b,0x0d ; .long g_app+15832-.-4 # mov rcx, qword ptr [rip + g_app+15832 (grid_br_fbod)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_16
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_16:
    .byte 0x48,0x8b,0x0d ; .long g_app+15840-.-4 # mov rcx, qword ptr [rip + g_app+15840 (grid_br_fhi)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB18_18
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
.LBB18_18:
    .byte 0x44,0x8b,0x05 ; .long g_theme+32-.-4 # mov r8d, dword ptr [rip + g_theme+32]
    .byte 0x48,0x8b,0x35 ; .long __imp_CreatePen-.-4 # mov rsi, qword ptr [rip + __imp_CreatePen]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15776-.-4 # mov qword ptr [rip + g_app+15776 (grid_pen_sel)], rax
    .byte 0x44,0x8b,0x05 ; .long g_theme+20-.-4 # mov r8d, dword ptr [rip + g_theme+20]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15784-.-4 # mov qword ptr [rip + g_app+15784 (grid_pen_norm)], rax
    .byte 0x8b,0x0d ; .long g_theme+12-.-4     # mov ecx, dword ptr [rip + g_theme+12]
    .byte 0x48,0x8b,0x35 ; .long __imp_CreateSolidBrush-.-4 # mov rsi, qword ptr [rip + __imp_CreateSolidBrush]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15792-.-4 # mov qword ptr [rip + g_app+15792 (grid_br_cbg)], rax
    .byte 0x8b,0x0d ; .long g_theme+48-.-4     # mov ecx, dword ptr [rip + g_theme+48]
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15800-.-4 # mov qword ptr [rip + g_app+15800 (grid_br_tag1)], rax
    .byte 0xb9,0x32,0x37,0x41,0x00             # mov ecx, 4273970
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15808-.-4 # mov qword ptr [rip + g_app+15808 (grid_br_tag0)], rax
    .byte 0xb9,0x14,0x14,0x19,0x00             # mov ecx, 1643540
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15816-.-4 # mov qword ptr [rip + g_app+15816 (grid_br_star)], rax
    .byte 0xb9,0xca,0x8a,0x04,0x00             # mov ecx, 297674
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15824-.-4 # mov qword ptr [rip + g_app+15824 (grid_br_ftab)], rax
    .byte 0xb9,0xea,0xb3,0x08,0x00             # mov ecx, 570346
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15832-.-4 # mov qword ptr [rip + g_app+15832 (grid_br_fbod)], rax
    .byte 0xb9,0xfa,0xcc,0x15,0x00             # mov ecx, 1428730
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0x05 ; .long g_app+15840-.-4 # mov qword ptr [rip + g_app+15840 (grid_br_fhi)], rax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# thumb_drain_retired_ui
    .def thumb_drain_retired_ui; .scl 3; .type 32; .endef
    .p2align 2
thumb_drain_retired_ui:
    .seh_proc thumb_drain_retired_ui
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB19_2
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB19_2:
    .byte 0x8b,0x3d ; .long g_app+15104-.-4    # mov edi, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB19_3
    .byte 0x48,0x8b,0x35 ; .long g_app+15096-.-4 # mov rsi, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x05 ; .long g_app+15096-.-4 # movups xmmword ptr [rip + g_app+15096 (retired_thumbs)], xmm0
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB19_7
.LBB19_6:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB19_7:
    .byte 0x85,0xff                            # test edi, edi
    je .LBB19_10
    .byte 0x89,0xff                            # mov edi, edi
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB19_9:  # inner loop
    .byte 0x48,0x8b,0x0c,0xde                  # mov rcx, qword ptr [rsi + 8*rbx]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x39,0xdf                       # cmp rdi, rbx
    jne .LBB19_9
.LBB19_10:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long free-.-4                # jmp free
.LBB19_3:
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    je .LBB19_6
    jmp .LBB19_7
    .seh_endproc

# thumb_worker_thread(param)
    .def thumb_worker_thread; .scl 3; .type 32; .endef
    .p2align 2
thumb_worker_thread:
    .seh_proc thumb_worker_thread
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
    .byte 0x48,0x81,0xec,0xa8,0x02,0x00,0x00   # sub rsp, 680
    .seh_stackalloc 680
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x02,0x00,0x00 # mov qword ptr [rsp + 672], rax
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CoInitializeEx-.-4 # call qword ptr [rip + __imp_CoInitializeEx]
    .byte 0x48,0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 144], 0
    .byte 0x48,0x8d,0x84,0x24,0x90,0x00,0x00,0x00 # lea rax, [rsp + 144]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x0d ; .long CLSID_WICImagingFactory2-.-4 # lea rcx, [rip + CLSID_WICImagingFactory2]
    .byte 0x4c,0x8d,0x0d ; .long IID_IWICImagingFactory-.-4 # lea r9, [rip + IID_IWICImagingFactory]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_CoCreateInstance-.-4 # call qword ptr [rip + __imp_CoCreateInstance]
    .byte 0xb9,0x00,0x00,0x04,0x00             # mov ecx, 262144
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x40,0x0f,0x95,0xc7                  # setne dil
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_CreateEventW-.-4 # call qword ptr [rip + __imp_CreateEventW]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0xc1,0xe7,0x12                       # shl edi, 18
    .byte 0x48,0x89,0xbc,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rdi
    .byte 0x4c,0x8d,0x3d ; .long g_app+14896-.-4 # lea r15, [rip + g_app+14896 (thumb_cs)]
    .byte 0x4c,0x8d,0x25 ; .long g_app+14936-.-4 # lea r12, [rip + g_app+14936 (thumb_cv)]
.LBB20_1:  # loop
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x00,0x00,0x00 # lea rcx, [rsp + 152]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x35 ; .long g_app+15056-.-4 # lock  cmpxchg dword ptr [rip + g_app+15056 (thumb_stop)], esi
    jne .LBB20_2
    .byte 0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 0
    .byte 0xc7,0x44,0x24,0x5c,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 92], 146
    .byte 0xb8,0xa0,0x00,0x00,0x00             # mov eax, 160
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
.LBB20_4:                               .byte 0x48,0x8b,0x3d ; .long __imp_SleepConditionVariableCS-.-4 # mov rdi, qword ptr [rip + __imp_SleepConditionVariableCS]
.LBB20_5:                               .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x35 ; .long g_app+15112-.-4 # lock  cmpxchg dword ptr [rip + g_app+15112 (in_live_resize)], esi
    je .LBB20_8
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0x1e,0x00,0x00,0x00        # mov r8d, 30
    .byte 0xff,0xd7                            # call rdi
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x35 ; .long g_app+15056-.-4 # lock  cmpxchg dword ptr [rip + g_app+15056 (thumb_stop)], esi
    je .LBB20_5
    jmp .LBB20_7
.LBB20_8:
    .byte 0x8b,0x05 ; .long g_app+15052-.-4    # mov eax, dword ptr [rip + g_app+15052 (thumb_gen)]
    .byte 0x89,0x44,0x24,0x60                  # mov dword ptr [rsp + 96], eax
    .byte 0x8b,0x0d ; .long g_settings+280-.-4 # mov ecx, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x83,0xf9,0x41                       # cmp ecx, 65
    .byte 0xb8,0x40,0x00,0x00,0x00             # mov eax, 64
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x48,0x89,0x4c,0x24,0x68             # mov qword ptr [rsp + 104], rcx
    .byte 0x8d,0x41,0xf2                       # lea eax, [rcx - 14]
    .byte 0x89,0x44,0x24,0x5c                  # mov dword ptr [rsp + 92], eax
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jle .LBB20_36
    .byte 0x48,0x83,0x3d ; .long g_app+1192-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1192 (vis_indices)], 0
    je .LBB20_36
    .byte 0x48,0x83,0x3d ; .long g_app+1176-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1176 (all_items)], 0
    je .LBB20_36
    .byte 0x83,0x3d ; .long g_app+1184-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1184 (all_count)], 0
    jle .LBB20_36
    .byte 0x44,0x8b,0x15 ; .long g_app+15072-.-4 # mov r10d, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x44,0x8b,0x0d ; .long g_app+15076-.-4 # mov r9d, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x45,0x85,0xd2                       # test r10d, r10d
    .byte 0x44,0x0f,0x4e,0xd6                  # cmovle r10d, esi
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x41,0x39,0xc1                       # cmp r9d, eax
    .byte 0x44,0x0f,0x4d,0xc9                  # cmovge r9d, ecx
    .byte 0x45,0x39,0xca                       # cmp r10d, r9d
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x41,0x39,0xc2                       # cmp r10d, eax
    .byte 0x41,0x0f,0x9d,0xc0                  # setge r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB20_20
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x44,0x8b,0x05 ; .long g_app+1184-.-4 # mov r8d, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x4c,0x8b,0x2d ; .long g_app+1176-.-4 # mov r13, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x45,0x89,0xd6                       # mov r14d, r10d
    .byte 0x45,0x89,0xc9                       # mov r9d, r9d
.LBB20_14:                              .byte 0x4a,0x63,0x2c,0xb2                  # movsxd rbp, dword ptr [rdx + 4*r14]
    .byte 0x48,0x85,0xed                       # test rbp, rbp
    js .LBB20_18
    .byte 0x44,0x39,0xc5                       # cmp ebp, r8d
    jge .LBB20_18
    .byte 0x4c,0x69,0xd5,0x58,0x04,0x00,0x00   # imul r10, rbp, 1112
    .byte 0x43,0x80,0xbc,0x15,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r13 + r10 + 1040], 0
    jne .LBB20_18
    .byte 0x4d,0x01,0xea                       # add r10, r13
    .byte 0x41,0x83,0xba,0x48,0x04,0x00,0x00,0x00 # cmp dword ptr [r10 + 1096], 0
    je .LBB20_42
.LBB20_18:
    .byte 0x4d,0x39,0xce                       # cmp r14, r9
    jae .LBB20_20
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    jb .LBB20_14
.LBB20_20:
    .byte 0x48,0x81,0x3d ; .long g_app+15088-.-8 ; .byte 0xff,0xff,0xff,0x0f # cmp qword ptr [rip + g_app+15088 (thumb_mem_bytes)], 268435455
    ja .LBB20_36
    .byte 0x44,0x8b,0x0d ; .long g_app+15084-.-4 # mov r9d, dword ptr [rip + g_app+15084 (ring_up)]
    .byte 0x41,0x39,0xc1                       # cmp r9d, eax
    jl .LBB20_23
    .byte 0x89,0x0d ; .long g_app+15084-.-4    # mov dword ptr [rip + g_app+15084 (ring_up)], ecx
    .byte 0x41,0x89,0xc9                       # mov r9d, ecx
.LBB20_23:
    .byte 0x8b,0x0d ; .long g_app+15080-.-4    # mov ecx, dword ptr [rip + g_app+15080 (ring_down)]
    .byte 0x85,0xc9                            # test ecx, ecx
    jns .LBB20_25
    .byte 0xc7,0x05 ; .long g_app+15080-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15080 (ring_down)], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB20_25:
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x41,0x0f,0x99,0xc3                  # setns r11b
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x44,0x08,0xda                       # or dl, r11b
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB20_36
    .byte 0x48,0x8b,0x15 ; .long g_app+1192-.-4 # mov rdx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x44,0x8b,0x05 ; .long g_app+1184-.-4 # mov r8d, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x4c,0x8b,0x2d ; .long g_app+1176-.-4 # mov r13, qword ptr [rip + g_app+1176 (all_items)]
.LBB20_27:                              .byte 0x45,0x89,0xca                       # mov r10d, r9d
    .byte 0x41,0x89,0xce                       # mov r14d, ecx
    .byte 0xf6,0xc3,0x01                       # test bl, 1
    je .LBB20_28
    .byte 0x41,0x8d,0x4e,0x01                  # lea ecx, [r14 + 1]
    .byte 0x89,0x0d ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], ecx
    .byte 0x45,0x89,0xf1                       # mov r9d, r14d
    .byte 0x42,0x8b,0x3c,0x8a                  # mov edi, dword ptr [rdx + 4*r9]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x41,0x0f,0x99,0xc1                  # setns r9b
    .byte 0x44,0x39,0xc7                       # cmp edi, r8d
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x44,0x20,0xcb                       # and bl, r9b
    .byte 0x80,0xfb,0x01                       # cmp bl, 1
    jne .LBB20_32
    .byte 0x89,0xfd                            # mov ebp, edi
    .byte 0x4c,0x69,0xcd,0x58,0x04,0x00,0x00   # imul r9, rbp, 1112
    .byte 0x43,0x80,0xbc,0x0d,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r13 + r9 + 1040], 0
    jne .LBB20_32
    .byte 0x4d,0x01,0xe9                       # add r9, r13
    .byte 0x41,0x83,0xb9,0x48,0x04,0x00,0x00,0x00 # cmp dword ptr [r9 + 1096], 0
    je .LBB20_43
.LBB20_32:
    .byte 0x41,0xf6,0xc3,0x01                  # test r11b, 1
    je .LBB20_33
.LBB20_37:
    .byte 0x45,0x8d,0x4a,0xff                  # lea r9d, [r10 - 1]
    .byte 0x44,0x89,0x0d ; .long g_app+15084-.-4 # mov dword ptr [rip + g_app+15084 (ring_up)], r9d
    .byte 0x41,0x39,0xc2                       # cmp r10d, eax
    jge .LBB20_34
    .byte 0x45,0x89,0xd3                       # mov r11d, r10d
    .byte 0x42,0x8b,0x3c,0x9a                  # mov edi, dword ptr [rdx + 4*r11]
    .byte 0x85,0xff                            # test edi, edi
    .byte 0x41,0x0f,0x99,0xc3                  # setns r11b
    .byte 0x44,0x39,0xc7                       # cmp edi, r8d
    .byte 0x0f,0x9c,0xc3                       # setl bl
    .byte 0x44,0x20,0xdb                       # and bl, r11b
    .byte 0x80,0xfb,0x01                       # cmp bl, 1
    jne .LBB20_34
    .byte 0x89,0xfd                            # mov ebp, edi
    .byte 0x4c,0x69,0xdd,0x58,0x04,0x00,0x00   # imul r11, rbp, 1112
    .byte 0x43,0x80,0xbc,0x1d,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r13 + r11 + 1040], 0
    jne .LBB20_34
    .byte 0x4d,0x01,0xeb                       # add r11, r13
    .byte 0x41,0x83,0xbb,0x48,0x04,0x00,0x00,0x00 # cmp dword ptr [r11 + 1096], 0
    jne .LBB20_34
    jmp .LBB20_41
.LBB20_28:
    .byte 0x44,0x89,0xf1                       # mov ecx, r14d
    .byte 0x41,0xf6,0xc3,0x01                  # test r11b, 1
    jne .LBB20_37
.LBB20_33:
    .byte 0x45,0x89,0xd1                       # mov r9d, r10d
.LBB20_34:
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    .byte 0x41,0x0f,0x99,0xc3                  # setns r11b
    .byte 0x39,0xc1                            # cmp ecx, eax
    .byte 0x0f,0x9c,0xc3                       # setl bl
    jl .LBB20_27
    .byte 0x45,0x85,0xc9                       # test r9d, r9d
    jns .LBB20_27
.LBB20_36:
    .byte 0x41,0xbe,0xff,0xff,0xff,0xff        # mov r14d, -1
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0x15 ; .long __imp_SleepConditionVariableCS-.-4 # call qword ptr [rip + __imp_SleepConditionVariableCS]
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x35 ; .long g_app+15056-.-4 # lock  cmpxchg dword ptr [rip + g_app+15056 (thumb_stop)], esi
    .byte 0xbf,0xff,0xff,0xff,0xff             # mov edi, -1
    .byte 0x41,0xbd,0x00,0x00,0x00,0x00        # mov r13d, 0
    .byte 0xbb,0x00,0x00,0x00,0x00             # mov ebx, 0
    je .LBB20_4
    jmp .LBB20_44
.LBB20_2:
    .byte 0xb8,0xa0,0x00,0x00,0x00             # mov eax, 160
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xc7,0x44,0x24,0x5c,0x92,0x00,0x00,0x00 # mov dword ptr [rsp + 92], 146
    .byte 0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 96], 0
.LBB20_7:
    .byte 0x41,0xbe,0xff,0xff,0xff,0xff        # mov r14d, -1
    .byte 0xbf,0xff,0xff,0xff,0xff             # mov edi, -1
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB20_44:
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf0,0x0f,0xb1,0x35 ; .long g_app+15056-.-4 # lock  cmpxchg dword ptr [rip + g_app+15056 (thumb_stop)], esi
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x85,0xff                            # test edi, edi
    js .LBB20_82
    .byte 0x85,0xed                            # test ebp, ebp
    jne .LBB20_82
    .byte 0xc7,0x84,0x24,0x8c,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 140], 0
    .byte 0xc7,0x84,0x24,0x88,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 136], 0
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x48,0x8d,0x84,0x24,0x88,0x00,0x00,0x00 # lea rax, [rsp + 136]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x8d,0x84,0x24,0x8c,0x00,0x00,0x00 # lea rax, [rsp + 140]
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x89,0x44,0x24,0x40                  # mov dword ptr [rsp + 64], eax
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x89,0x44,0x24,0x38                  # mov dword ptr [rsp + 56], eax
    .byte 0x4c,0x89,0x6c,0x24,0x30             # mov qword ptr [rsp + 48], r13
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0x8d,0x84,0x24,0x98,0x00,0x00,0x00 # lea rax, [rsp + 152]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8b,0x54,0x24,0x78             # mov rdx, qword ptr [rsp + 120]
    .byte 0x4c,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 128]
    .byte 0x4c,0x8b,0x4c,0x24,0x70             # mov r9, qword ptr [rsp + 112]
    .byte 0xe8 ; .long ximg_generate_thumbnail_ex-.-4 # call ximg_generate_thumbnail_ex
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x0d ; .long g_app+15068-.-4    # dec dword ptr [rip + g_app+15068 (thumb_active_workers)]
    .byte 0x8b,0x05 ; .long g_app+15052-.-4    # mov eax, dword ptr [rip + g_app+15052 (thumb_gen)]
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x39,0x44,0x24,0x60                  # cmp dword ptr [rsp + 96], eax
    jne .LBB20_47
    .byte 0x41,0xbd,0x00,0x00,0x00,0x00        # mov r13d, 0
    .byte 0x3b,0x3d ; .long g_app+1184-.-4     # cmp edi, dword ptr [rip + g_app+1184 (all_count)]
    jge .LBB20_71
    .byte 0x48,0x89,0x5c,0x24,0x60             # mov qword ptr [rsp + 96], rbx
    .byte 0x89,0xf8                            # mov eax, edi
    .byte 0x48,0x69,0xd8,0x58,0x04,0x00,0x00   # imul rbx, rax, 1112
    .byte 0x48,0x8b,0x0d ; .long g_app+1176-.-4 # mov rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x01,0xd9                       # add rcx, rbx
    .byte 0x48,0x8d,0x94,0x24,0x98,0x00,0x00,0x00 # lea rdx, [rsp + 152]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB20_51
    .byte 0x31,0xed                            # xor ebp, ebp
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
    jmp .LBB20_71
.LBB20_47:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
.LBB20_71:
    .byte 0x83,0x3d ; .long g_app+15068-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+15068 (thumb_active_workers)], 0
    je .LBB20_73
    .byte 0x31,0xff                            # xor edi, edi
    jmp .LBB20_74
.LBB20_73:
    .byte 0x8b,0x05 ; .long g_app+15080-.-4    # mov eax, dword ptr [rip + g_app+15080 (ring_down)]
    .byte 0x3b,0x05 ; .long g_app+1200-.-4     # cmp eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x0f,0x9d,0xc0                       # setge al
    .byte 0x83,0x3d ; .long g_app+15084-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+15084 (ring_up)], 0
    .byte 0x40,0x0f,0x98,0xc7                  # sets dil
    .byte 0x40,0x20,0xc7                       # and dil, al
.LBB20_74:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB20_75
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x41,0x20,0xc5                       # and r13b, al
    .byte 0x41,0x80,0xfd,0x01                  # cmp r13b, 1
    jne .LBB20_80
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB20_80
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x87,0x05 ; .long g_app+15060-.-4    # xchg dword ptr [rip + g_app+15060 (thumb_repaint_pending)], eax
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB20_80
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0xba,0x10,0x80,0x00,0x00             # mov edx, 32784
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    jmp .LBB20_80
.LBB20_75:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
.LBB20_80:
    .byte 0x40,0x84,0xff                       # test dil, dil
    je .LBB20_1
    .byte 0xe8 ; .long xthumb_cache_flush_index-.-4 # call xthumb_cache_flush_index
    jmp .LBB20_1
.LBB20_51:
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8d,0x2c,0x18                  # lea rbp, [rax + rbx]
    .byte 0x48,0x8b,0x84,0x18,0x40,0x04,0x00,0x00 # mov rax, qword ptr [rax + rbx + 1088]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB20_57
    .byte 0x48,0x63,0x48,0x08                  # movsxd rcx, dword ptr [rax + 8]
    .byte 0x48,0x63,0x40,0x04                  # movsxd rax, dword ptr [rax + 4]
    .byte 0x48,0x0f,0xaf,0xc1                  # imul rax, rcx
    .byte 0x48,0x8b,0x0d ; .long g_app+15088-.-4 # mov rcx, qword ptr [rip + g_app+15088 (thumb_mem_bytes)]
    .byte 0x48,0x29,0xc1                       # sub rcx, rax
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    .byte 0x48,0x0f,0x43,0xc1                  # cmovae rax, rcx
    .byte 0x48,0x89,0x05 ; .long g_app+15088-.-4 # mov qword ptr [rip + g_app+15088 (thumb_mem_bytes)], rax
    .byte 0x48,0x8b,0x9d,0x40,0x04,0x00,0x00   # mov rbx, qword ptr [rbp + 1088]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB20_57
    .byte 0x8b,0x0d ; .long g_app+15104-.-4    # mov ecx, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x8b,0x15 ; .long g_app+15108-.-4    # mov edx, dword ptr [rip + g_app+15108 (retired_cap)]
    .byte 0x48,0x8b,0x05 ; .long g_app+15096-.-4 # mov rax, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x39,0xd1                            # cmp ecx, edx
    jl .LBB20_56
    .byte 0x44,0x8d,0x2c,0x12                  # lea r13d, [rdx + rdx]
    .byte 0x85,0xd2                            # test edx, edx
    .byte 0xb9,0x40,0x00,0x00,0x00             # mov ecx, 64
    .byte 0x44,0x0f,0x44,0xe9                  # cmove r13d, ecx
    .byte 0x49,0x63,0xd5                       # movsxd rdx, r13d
    .byte 0x48,0xc1,0xe2,0x03                  # shl rdx, 3
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB20_57
    .byte 0x48,0x89,0x05 ; .long g_app+15096-.-4 # mov qword ptr [rip + g_app+15096 (retired_thumbs)], rax
    .byte 0x44,0x89,0x2d ; .long g_app+15108-.-4 # mov dword ptr [rip + g_app+15108 (retired_cap)], r13d
    .byte 0x8b,0x0d ; .long g_app+15104-.-4    # mov ecx, dword ptr [rip + g_app+15104 (retired_count)]
.LBB20_56:
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x15 ; .long g_app+15104-.-4    # mov dword ptr [rip + g_app+15104 (retired_count)], edx
    .byte 0x48,0x63,0xc9                       # movsxd rcx, ecx
    .byte 0x48,0x89,0x1c,0xc8                  # mov qword ptr [rax + 8*rcx], rbx
.LBB20_57:
    .byte 0x48,0x8b,0x5c,0x24,0x60             # mov rbx, qword ptr [rsp + 96]
    .byte 0x48,0x89,0x9d,0x40,0x04,0x00,0x00   # mov qword ptr [rbp + 1088], rbx
    .byte 0x8b,0x84,0x24,0x8c,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 140]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB20_59
    .byte 0x89,0x85,0x28,0x04,0x00,0x00        # mov dword ptr [rbp + 1064], eax
.LBB20_59:
    .byte 0x8b,0x84,0x24,0x88,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 136]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB20_61
    .byte 0x89,0x85,0x2c,0x04,0x00,0x00        # mov dword ptr [rbp + 1068], eax
.LBB20_61:
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
    .byte 0x89,0x85,0x4c,0x04,0x00,0x00        # mov dword ptr [rbp + 1100], eax
    .byte 0x8b,0x44,0x24,0x5c                  # mov eax, dword ptr [rsp + 92]
    .byte 0x89,0x85,0x50,0x04,0x00,0x00        # mov dword ptr [rbp + 1104], eax
    .byte 0xc7,0x85,0x48,0x04,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rbp + 1096], 2
    .byte 0xc6,0x85,0x54,0x04,0x00,0x00,0x01   # mov byte ptr [rbp + 1108], 1
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB20_63
    .byte 0x48,0x63,0x43,0x08                  # movsxd rax, dword ptr [rbx + 8]
    .byte 0x48,0x63,0x4b,0x04                  # movsxd rcx, dword ptr [rbx + 4]
    .byte 0x48,0x0f,0xaf,0xc8                  # imul rcx, rax
    .byte 0x48,0x01,0x0d ; .long g_app+15088-.-4 # add qword ptr [rip + g_app+15088 (thumb_mem_bytes)], rcx
.LBB20_63:
    .byte 0x8b,0x05 ; .long g_app+15072-.-4    # mov eax, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x41,0x39,0xc6                       # cmp r14d, eax
    jge .LBB20_64
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    jns .LBB20_66
    .byte 0x40,0xb5,0x01                       # mov bpl, 1
    .byte 0x41,0xb5,0x01                       # mov r13b, 1
    jmp .LBB20_71
.LBB20_64:
    .byte 0x8b,0x05 ; .long g_app+15076-.-4    # mov eax, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x40,0xb5,0x01                       # mov bpl, 1
    .byte 0x41,0xb5,0x01                       # mov r13b, 1
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    js .LBB20_71
    .byte 0x41,0x39,0xc6                       # cmp r14d, eax
    jle .LBB20_71
.LBB20_66:
    .byte 0x40,0xb5,0x01                       # mov bpl, 1
    .byte 0x44,0x3b,0x35 ; .long g_app+1200-.-4 # cmp r14d, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB20_67
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x44,0x89,0xf1                       # mov ecx, r14d
    .byte 0x39,0x3c,0x88                       # cmp dword ptr [rax + 4*rcx], edi
    .byte 0x41,0x0f,0x95,0xc5                  # setne r13b
    jmp .LBB20_71
.LBB20_67:
    .byte 0x41,0xb5,0x01                       # mov r13b, 1
    jmp .LBB20_71
.LBB20_42:
    .byte 0x89,0xef                            # mov edi, ebp
.LBB20_43:
    .byte 0x48,0x69,0xed,0x58,0x04,0x00,0x00   # imul rbp, rbp, 1112
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x49,0x01,0xe8                       # add r8, rbp
    .byte 0x41,0xc7,0x84,0x2d,0x48,0x04,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [r13 + rbp + 1096], 1
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x8c,0x24,0x98,0x00,0x00,0x00 # lea rcx, [rsp + 152]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x49,0x8b,0x9c,0x2d,0x18,0x04,0x00,0x00 # mov rbx, qword ptr [r13 + rbp + 1048]
    .byte 0x4d,0x8b,0xac,0x2d,0x20,0x04,0x00,0x00 # mov r13, qword ptr [r13 + rbp + 1056]
    .byte 0xff,0x05 ; .long g_app+15068-.-4    # inc dword ptr [rip + g_app+15068 (thumb_active_workers)]
    jmp .LBB20_44
.LBB20_41:
    .byte 0x45,0x89,0xd6                       # mov r14d, r10d
    jmp .LBB20_43
.LBB20_82:
    .byte 0x48,0x8b,0x4c,0x24,0x70             # mov rcx, qword ptr [rsp + 112]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB20_84
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
.LBB20_84:
    .byte 0x48,0x8b,0x4c,0x24,0x78             # mov rcx, qword ptr [rsp + 120]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x8c,0x24,0x90,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 144]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB20_86
    .byte 0x48,0x8b,0x01                       # mov rax, qword ptr [rcx]
    .byte 0xff,0x50,0x10                       # call qword ptr [rax + 16]
.LBB20_86:
    .byte 0xff,0x15 ; .long __imp_CoUninitialize-.-4 # call qword ptr [rip + __imp_CoUninitialize]
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 672]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB20_88
    .byte 0x31,0xc0                            # xor eax, eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x02,0x00,0x00   # add rsp, 680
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
.LBB20_88:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 672]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# preview_worker_thread(param)
    .def preview_worker_thread; .scl 3; .type 32; .endef
    .p2align 2
preview_worker_thread:
    .seh_proc preview_worker_thread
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
    .byte 0x48,0x81,0xec,0x38,0x02,0x00,0x00   # sub rsp, 568
    .seh_stackalloc 568
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x30,0x02,0x00,0x00 # mov qword ptr [rsp + 560], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CoInitializeEx-.-4 # call qword ptr [rip + __imp_CoInitializeEx]
    .byte 0x48,0x8d,0x74,0x24,0x28             # lea rsi, [rsp + 40]
    .byte 0x48,0x8d,0x3d ; .long g_app+15120-.-4 # lea rdi, [rip + g_app+15120 (prev_cs)]
    .byte 0x4c,0x8d,0x35 ; .long g_app+15160-.-4 # lea r14, [rip + g_app+15160 (prev_cv)]
    .byte 0x48,0x8b,0x1d ; .long __imp_SleepConditionVariableCS-.-4 # mov rbx, qword ptr [rip + __imp_SleepConditionVariableCS]
    jmp .LBB21_1
.LBB21_12:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8d,0x74,0x24,0x28             # lea rsi, [rsp + 40]
.LBB21_1:  # loop
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB21_2:                               .byte 0x0f,0xb6,0x05 ; .long g_app+15184-.-4 # movzx eax, byte ptr [rip + g_app+15184 (prev_stop)]
    .byte 0x84,0xc0                            # test al, al
    jne .LBB21_5
    .byte 0x80,0x3d ; .long g_app+15192-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+15192 (prev_pending)], 0
    jne .LBB21_5
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0xff,0xd3                            # call rbx
    jmp .LBB21_2
.LBB21_5:
    .byte 0x84,0xc0                            # test al, al
    jne .LBB21_22
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x4c,0x8d,0x05 ; .long g_app+15194-.-4 # lea r8, [rip + g_app+15194 (prev_req_path)]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x44,0x8b,0x2d ; .long g_app+15716-.-4 # mov r13d, dword ptr [rip + g_app+15716 (prev_req_frame)]
    .byte 0x8b,0x05 ; .long g_app+15720-.-4    # mov eax, dword ptr [rip + g_app+15720 (prev_req_vis_idx)]
    .byte 0x89,0x44,0x24,0x24                  # mov dword ptr [rsp + 36], eax
    .byte 0x8b,0x05 ; .long g_app+15188-.-4    # mov eax, dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x44,0x0f,0xb6,0x3d ; .long g_settings+821-.-4 # movzx r15d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x66,0x83,0x7c,0x24,0x28,0x00        # cmp word ptr [rsp + 40], 0
    je .LBB21_1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long is_multiframe_ext-.-4   # call is_multiframe_ext
    .byte 0x41,0xbc,0x01,0x00,0x00,0x00        # mov r12d, 1
    .byte 0x84,0xc0                            # test al, al
    je .LBB21_9
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
.LBB21_9:
    .byte 0x41,0x8d,0x6c,0x24,0xff             # lea ebp, [r12 - 1]
    .byte 0x45,0x85,0xed                       # test r13d, r13d
    .byte 0x41,0x0f,0x49,0xed                  # cmovns ebp, r13d
    .byte 0x44,0x39,0xe5                       # cmp ebp, r12d
    .byte 0xb8,0x00,0x00,0x00,0x00             # mov eax, 0
    .byte 0x0f,0x4d,0xe8                       # cmovge ebp, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x89,0xea                            # mov edx, ebp
    .byte 0x45,0x89,0xf8                       # mov r8d, r15d
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB21_1
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x44,0x8b,0x3d ; .long g_app+15188-.-4 # mov r15d, dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0x0f,0xb6,0x35 ; .long g_app+15184-.-4 # movzx esi, byte ptr [rip + g_app+15184 (prev_stop)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x40,0x84,0xf6                       # test sil, sil
    jne .LBB21_12
    .byte 0x44,0x39,0x7c,0x24,0x20             # cmp dword ptr [rsp + 32], r15d
    jne .LBB21_12
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x48,0x12,0x00,0x00             # mov edx, 4680
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8d,0x74,0x24,0x28             # lea rsi, [rsp + 40]
    je .LBB21_14
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x8b,0x44,0x24,0x20                  # mov eax, dword ptr [rsp + 32]
    .byte 0x41,0x89,0x07                       # mov dword ptr [r15], eax
    .byte 0x8b,0x44,0x24,0x24                  # mov eax, dword ptr [rsp + 36]
    .byte 0x41,0x89,0x47,0x04                  # mov dword ptr [r15 + 4], eax
    .byte 0x41,0x89,0x6f,0x08                  # mov dword ptr [r15 + 8], ebp
    .byte 0x45,0x89,0x67,0x0c                  # mov dword ptr [r15 + 12], r12d
    .byte 0x49,0x8d,0x4f,0x10                  # lea rcx, [r15 + 16]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4d,0x89,0xaf,0x18,0x02,0x00,0x00   # mov qword ptr [r15 + 536], r13
    .byte 0x49,0x8d,0x97,0x20,0x02,0x00,0x00   # lea rdx, [r15 + 544]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xedit_compute_histogram-.-4 # call xedit_compute_histogram
    .byte 0x41,0x83,0xfc,0x02                  # cmp r12d, 2
    jl .LBB21_18
    .byte 0x85,0xed                            # test ebp, ebp
    jne .LBB21_18
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x48,0x81,0xc2,0x40,0x12,0x00,0x00   # add rdx, 4672
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_load_animation-.-4 # call ximg_load_animation
    .byte 0x49,0x89,0x87,0x38,0x12,0x00,0x00   # mov qword ptr [r15 + 4664], rax
.LBB21_18:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB21_21
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB21_21
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xba,0x12,0x80,0x00,0x00             # mov edx, 32786
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB21_1
.LBB21_21:
    .byte 0x49,0x8b,0x8f,0x18,0x02,0x00,0x00   # mov rcx, qword ptr [r15 + 536]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x41,0x8b,0x97,0x40,0x12,0x00,0x00   # mov edx, dword ptr [r15 + 4672]
    .byte 0x49,0x8b,0x8f,0x38,0x12,0x00,0x00   # mov rcx, qword ptr [r15 + 4664]
    .byte 0xe8 ; .long ximg_free_animation-.-4 # call ximg_free_animation
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB21_1
.LBB21_14:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB21_1
.LBB21_22:
    .byte 0x48,0x8d,0x0d ; .long g_app+15120-.-4 # lea rcx, [rip + g_app+15120 (prev_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0xff,0x15 ; .long __imp_CoUninitialize-.-4 # call qword ptr [rip + __imp_CoUninitialize]
    .byte 0x48,0x8b,0x84,0x24,0x30,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB21_24
    .byte 0x31,0xc0                            # xor eax, eax
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x38,0x02,0x00,0x00   # add rsp, 568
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
.LBB21_24:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# rebuild_folder_tree(custom_root)
    .def rebuild_folder_tree; .scl 3; .type 32; .endef
    .globl __xmm@ffffffffffff0002ffffffffffff0000

    .section .rdata,"dr",discard,__xmm@ffffffffffff0002ffffffffffff0000
    .p2align 4, 0x0
__xmm@ffffffffffff0002ffffffffffff0000:
    .quad -65536                          # 0xffffffffffff0000
    .quad -65534                          # 0xffffffffffff0002
    .text
    .p2align 2
rebuild_folder_tree:
    .seh_proc rebuild_folder_tree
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
    .byte 0x48,0x81,0xec,0x08,0x05,0x00,0x00   # sub rsp, 1288
    .seh_stackalloc 1288
    .byte 0x0f,0x29,0xbc,0x24,0xf0,0x04,0x00,0x00 # movaps xmmword ptr [rsp + 1264], xmm7
    .seh_savexmm xmm7, 1264
    .byte 0x0f,0x29,0xb4,0x24,0xe0,0x04,0x00,0x00 # movaps xmmword ptr [rsp + 1248], xmm6
    .seh_savexmm xmm6, 1248
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xd8,0x04,0x00,0x00 # mov qword ptr [rsp + 1240], rax
    .byte 0xc6,0x05 ; .long g_app+1168-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+1168 (tree_syncing)], 1
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long tree_free_params-.-4    # call tree_free_params
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x01,0x11,0x00,0x00             # mov edx, 4353
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0xc7,0xc1,0x00,0x00,0xff,0xff   # mov r9, -65536
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB22_5
    .byte 0x66,0x83,0x3e,0x00                  # cmp word ptr [rsi], 0
    je .LBB22_5
    .byte 0x48,0x8d,0x7c,0x24,0x28             # lea rdi, [rsp + 40]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    jne .LBB22_4
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB22_4:
    .byte 0x48,0x8d,0x0d ; .long g_app+648-.-4 # lea rcx, [rip + g_app+648 (tree_root)]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8b,0x35 ; .long g_app+80-.-4  # mov rsi, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x84,0x24,0x80,0x02,0x00,0x00 # movups xmmword ptr [rsp + 640], xmm0
    .byte 0x0f,0x11,0x84,0x24,0x90,0x02,0x00,0x00 # movups xmmword ptr [rsp + 656], xmm0
    .byte 0x0f,0x11,0x84,0x24,0xc0,0x02,0x00,0x00 # movups xmmword ptr [rsp + 704], xmm0
    .byte 0x0f,0x11,0x84,0x24,0xb0,0x02,0x00,0x00 # movups xmmword ptr [rsp + 688], xmm0
    .byte 0x0f,0x11,0x84,0x24,0xa0,0x02,0x00,0x00 # movups xmmword ptr [rsp + 672], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x70,0x02,0x00,0x00,0x00,0x00,0xff,0xff # mov qword ptr [rsp + 624], -65536
    .byte 0x48,0xc7,0x84,0x24,0x78,0x02,0x00,0x00,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 632], -65534
    .byte 0xc7,0x84,0x24,0x80,0x02,0x00,0x00,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 640], 69
    .byte 0x48,0x89,0xbc,0x24,0x98,0x02,0x00,0x00 # mov qword ptr [rsp + 664], rdi
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xb0,0x02,0x00,0x00 # mov qword ptr [rsp + 688], rax
    .byte 0xc7,0x84,0x24,0xac,0x02,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 684], 1
    .byte 0x4c,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea r9, [rsp + 624]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB22_22:
    .byte 0xc6,0x05 ; .long g_app+1168-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+1168 (tree_syncing)], 0
    .byte 0x48,0x8b,0x84,0x24,0xd8,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1240]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB22_24
    .byte 0x0f,0x28,0xb4,0x24,0xe0,0x04,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1248]
    .byte 0x0f,0x28,0xbc,0x24,0xf0,0x04,0x00,0x00 # movaps xmm7, xmmword ptr [rsp + 1264]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x08,0x05,0x00,0x00   # add rsp, 1288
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
.LBB22_5:
    .byte 0x66,0xc7,0x05 ; .long g_app+648-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_app+648 (tree_root)], 0
    .byte 0x48,0x8d,0x9c,0x24,0x88,0x04,0x00,0x00 # lea rbx, [rsp + 1160]
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x74,0x24,0x28             # lea rsi, [rsp + 40]
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x27,0x00,0x00,0x00             # mov edx, 39
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB22_9
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x48,0x8d,0x94,0x24,0x70,0x02,0x00,0x00 # lea rdx, [rsp + 624]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    jne .LBB22_8
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB22_8:
    .byte 0x48,0x8b,0x3d ; .long g_app+80-.-4  # mov rdi, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x43,0x40                  # movups xmmword ptr [rbx + 64], xmm0
    .byte 0x0f,0x11,0x43,0x30                  # movups xmmword ptr [rbx + 48], xmm0
    .byte 0x0f,0x11,0x43,0x20                  # movups xmmword ptr [rbx + 32], xmm0
    .byte 0x0f,0x11,0x43,0x10                  # movups xmmword ptr [rbx + 16], xmm0
    .byte 0x0f,0x11,0x03                       # movups xmmword ptr [rbx], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x78,0x04,0x00,0x00,0x00,0x00,0xff,0xff # mov qword ptr [rsp + 1144], -65536
    .byte 0x48,0xc7,0x84,0x24,0x80,0x04,0x00,0x00,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 1152], -65534
    .byte 0xc7,0x84,0x24,0x88,0x04,0x00,0x00,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 1160], 69
    .byte 0x48,0x8d,0x05 ; .long W_Pictures_e973272d-.-4 # lea rax, [rip + W_Pictures_e973272d]
    .byte 0x48,0x89,0x84,0x24,0xa0,0x04,0x00,0x00 # mov qword ptr [rsp + 1184], rax
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xb8,0x04,0x00,0x00 # mov qword ptr [rsp + 1208], rax
    .byte 0xc7,0x84,0x24,0xb4,0x04,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 1204], 1
    .byte 0x4c,0x8d,0x8c,0x24,0x78,0x04,0x00,0x00 # lea r9, [rsp + 1144]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB22_9:
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB22_13
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x48,0x8d,0x94,0x24,0x70,0x02,0x00,0x00 # lea rdx, [rsp + 624]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    jne .LBB22_12
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB22_12:
    .byte 0x48,0x8b,0x3d ; .long g_app+80-.-4  # mov rdi, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x43,0x40                  # movups xmmword ptr [rbx + 64], xmm0
    .byte 0x0f,0x11,0x43,0x30                  # movups xmmword ptr [rbx + 48], xmm0
    .byte 0x0f,0x11,0x43,0x20                  # movups xmmword ptr [rbx + 32], xmm0
    .byte 0x0f,0x11,0x43,0x10                  # movups xmmword ptr [rbx + 16], xmm0
    .byte 0x0f,0x11,0x03                       # movups xmmword ptr [rbx], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x78,0x04,0x00,0x00,0x00,0x00,0xff,0xff # mov qword ptr [rsp + 1144], -65536
    .byte 0x48,0xc7,0x84,0x24,0x80,0x04,0x00,0x00,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 1152], -65534
    .byte 0xc7,0x84,0x24,0x88,0x04,0x00,0x00,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 1160], 69
    .byte 0x48,0x8d,0x05 ; .long W_Desktop_b9a10e25-.-4 # lea rax, [rip + W_Desktop_b9a10e25]
    .byte 0x48,0x89,0x84,0x24,0xa0,0x04,0x00,0x00 # mov qword ptr [rsp + 1184], rax
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xb8,0x04,0x00,0x00 # mov qword ptr [rsp + 1208], rax
    .byte 0xc7,0x84,0x24,0xb4,0x04,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 1204], 1
    .byte 0x4c,0x8d,0x8c,0x24,0x78,0x04,0x00,0x00 # lea r9, [rsp + 1144]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB22_13:
    .byte 0x45,0x31,0xed                       # xor r13d, r13d
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SHGetFolderPathW-.-4 # call qword ptr [rip + __imp_SHGetFolderPathW]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB22_17
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x48,0x8d,0x94,0x24,0x70,0x02,0x00,0x00 # lea rdx, [rsp + 624]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    jne .LBB22_16
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0x4c,0x8d,0x44,0x24,0x28             # lea r8, [rsp + 40]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB22_16:
    .byte 0x48,0x8b,0x3d ; .long g_app+80-.-4  # mov rdi, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x43,0x40                  # movups xmmword ptr [rbx + 64], xmm0
    .byte 0x0f,0x11,0x43,0x30                  # movups xmmword ptr [rbx + 48], xmm0
    .byte 0x0f,0x11,0x43,0x20                  # movups xmmword ptr [rbx + 32], xmm0
    .byte 0x0f,0x11,0x43,0x10                  # movups xmmword ptr [rbx + 16], xmm0
    .byte 0x0f,0x11,0x03                       # movups xmmword ptr [rbx], xmm0
    .byte 0x48,0xc7,0x84,0x24,0x78,0x04,0x00,0x00,0x00,0x00,0xff,0xff # mov qword ptr [rsp + 1144], -65536
    .byte 0x48,0xc7,0x84,0x24,0x80,0x04,0x00,0x00,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 1152], -65534
    .byte 0xc7,0x84,0x24,0x88,0x04,0x00,0x00,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 1160], 69
    .byte 0x48,0x8d,0x05 ; .long W_Documents_371b4261-.-4 # lea rax, [rip + W_Documents_371b4261]
    .byte 0x48,0x89,0x84,0x24,0xa0,0x04,0x00,0x00 # mov qword ptr [rsp + 1184], rax
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x02,0x00,0x00 # lea rcx, [rsp + 624]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xb8,0x04,0x00,0x00 # mov qword ptr [rsp + 1208], rax
    .byte 0xc7,0x84,0x24,0xb4,0x04,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 1204], 1
    .byte 0x4c,0x8d,0x8c,0x24,0x78,0x04,0x00,0x00 # lea r9, [rsp + 1144]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB22_17:
    .byte 0xff,0x15 ; .long __imp_GetLogicalDrives-.-4 # call qword ptr [rip + __imp_GetLogicalDrives]
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x8d,0xac,0x24,0x80,0x02,0x00,0x00 # lea rbp, [rsp + 640]
    .byte 0x48,0x8d,0x9c,0x24,0x78,0x04,0x00,0x00 # lea rbx, [rsp + 1144]
    .byte 0x4c,0x8b,0x25 ; .long __imp_GetDriveTypeW-.-4 # mov r12, qword ptr [rip + __imp_GetDriveTypeW]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x28,0x3d ; .long __xmm@ffffffffffff0002ffffffffffff0000-.-4 # movaps xmm7, xmmword ptr [rip + __xmm@ffffffffffff0002ffffffffffff0000]
    .byte 0x4c,0x8d,0xb4,0x24,0x70,0x02,0x00,0x00 # lea r14, [rsp + 624]
    jmp .LBB22_18
.LBB22_21:
    .byte 0x41,0xff,0xc5                       # inc r13d
    .byte 0x41,0x83,0xfd,0x1a                  # cmp r13d, 26
    je .LBB22_22
.LBB22_18:  # inner loop
    .byte 0x44,0x0f,0xa3,0xef                  # bt edi, r13d
    jae .LBB22_21
    .byte 0x41,0x8d,0x45,0x41                  # lea eax, [r13 + 65]
    .byte 0x66,0x89,0x84,0x24,0x78,0x04,0x00,0x00 # mov word ptr [rsp + 1144], ax
    .byte 0xc7,0x84,0x24,0x7a,0x04,0x00,0x00,0x3a,0x00,0x5c,0x00 # mov dword ptr [rsp + 1146], 6029370
    .byte 0x66,0xc7,0x84,0x24,0x7e,0x04,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 1150], 0
    .byte 0x48,0xc7,0x84,0x24,0x80,0x04,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 1152], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    je .LBB22_21
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long tree_format_drive_label-.-4 # call tree_format_drive_label
    .byte 0x4c,0x8b,0x3d ; .long g_app+80-.-4  # mov r15, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x29,0x75,0x40                  # movaps xmmword ptr [rbp + 64], xmm6
    .byte 0x0f,0x29,0x75,0x30                  # movaps xmmword ptr [rbp + 48], xmm6
    .byte 0x0f,0x29,0x75,0x20                  # movaps xmmword ptr [rbp + 32], xmm6
    .byte 0x0f,0x29,0x75,0x10                  # movaps xmmword ptr [rbp + 16], xmm6
    .byte 0x0f,0x29,0x75,0x00                  # movaps xmmword ptr [rbp], xmm6
    .byte 0x0f,0x29,0xbc,0x24,0x70,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 624], xmm7
    .byte 0xc7,0x84,0x24,0x80,0x02,0x00,0x00,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 640], 69
    .byte 0x48,0x89,0xb4,0x24,0x98,0x02,0x00,0x00 # mov qword ptr [rsp + 664], rsi
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xb0,0x02,0x00,0x00 # mov qword ptr [rsp + 688], rax
    .byte 0xc7,0x84,0x24,0xac,0x02,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 684], 1
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB22_21
.LBB22_24:
    .byte 0x48,0x8b,0x8c,0x24,0xd8,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1240]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# refresh_favorites_menu
    .def refresh_favorites_menu; .scl 3; .type 32; .endef
    .p2align 2
refresh_favorites_menu:
    .seh_proc refresh_favorites_menu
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
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xff,0x15 ; .long __imp_GetMenu-.-4  # call qword ptr [rip + __imp_GetMenu]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x06,0x00,0x00,0x00             # mov edx, 6
    .byte 0xff,0x15 ; .long __imp_GetSubMenu-.-4 # call qword ptr [rip + __imp_GetSubMenu]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB23_7
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetMenuItemCount-.-4 # call qword ptr [rip + __imp_GetMenuItemCount]
    .byte 0x83,0xf8,0x03                       # cmp eax, 3
    jl .LBB23_4
    .byte 0x48,0x8b,0x3d ; .long __imp_DeleteMenu-.-4 # mov rdi, qword ptr [rip + __imp_DeleteMenu]
    .byte 0x48,0x8b,0x1d ; .long __imp_GetMenuItemCount-.-4 # mov rbx, qword ptr [rip + __imp_GetMenuItemCount]
.LBB23_3:  # inner loop
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0xb8,0x00,0x04,0x00,0x00        # mov r8d, 1024
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jg .LBB23_3
.LBB23_4:
    .byte 0x83,0x3d ; .long g_settings+864-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings+864 (fav_count)], 0
    jle .LBB23_7
    .byte 0x48,0xbb,0x00,0x00,0x00,0x00,0xae,0x06,0x00,0x00 # movabs rbx, 7344394076160
    .byte 0x48,0x8d,0x3d ; .long g_settings+868-.-4 # lea rdi, [rip + g_settings+868 (favorites)]
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0x4c,0x8b,0x3d ; .long __imp_AppendMenuW-.-4 # mov r15, qword ptr [rip + __imp_AppendMenuW]
    .byte 0x49,0xbc,0x00,0x00,0x00,0x00,0x01,0x00,0x00,0x00 # movabs r12, 4294967296
.LBB23_6:  # inner loop
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x49,0xc1,0xf8,0x20                  # sar r8, 32
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x49,0xff,0xc6                       # inc r14
    .byte 0x48,0x63,0x05 ; .long g_settings+864-.-4 # movsxd rax, dword ptr [rip + g_settings+864 (fav_count)]
    .byte 0x4c,0x01,0xe3                       # add rbx, r12
    .byte 0x48,0x81,0xc7,0x08,0x02,0x00,0x00   # add rdi, 520
    .byte 0x49,0x39,0xc6                       # cmp r14, rax
    jl .LBB23_6
.LBB23_7:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# sync_theme_ui
    .def sync_theme_ui; .scl 3; .type 32; .endef
    .p2align 2
sync_theme_ui:
    .seh_proc sync_theme_ui
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0xe8 ; .long thumb_refresh_grid_gdi-.-4 # call thumb_refresh_grid_gdi
    .byte 0x44,0x8b,0x0d ; .long g_theme+4-.-4 # mov r9d, dword ptr [rip + g_theme+4]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov rsi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x1d,0x11,0x00,0x00             # mov edx, 4381
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x44,0x8b,0x0d ; .long g_theme+24-.-4 # mov r9d, dword ptr [rip + g_theme+24]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x1e,0x11,0x00,0x00             # mov edx, 4382
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x44,0x8b,0x0d ; .long g_theme+20-.-4 # mov r9d, dword ptr [rip + g_theme+20]
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x28,0x11,0x00,0x00             # mov edx, 4392
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app+64-.-4  # mov rcx, qword ptr [rip + g_app+64 (thumb_slider)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app+48-.-4  # mov rcx, qword ptr [rip + g_app+48 (cmb_sort)]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xff,0x15 ; .long __imp_GetMenu-.-4  # call qword ptr [rip + __imp_GetMenu]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x83,0x3d ; .long g_settings-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings], 0
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0xc1,0xe0,0x03                  # shl r8d, 3
    .byte 0x48,0x8b,0x3d ; .long __imp_CheckMenuItem-.-4 # mov rdi, qword ptr [rip + __imp_CheckMenuItem]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x81,0x05,0x00,0x00             # mov edx, 1409
    .byte 0xff,0xd7                            # call rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x83,0x3d ; .long g_settings-.-5 ; .byte 0x01 # cmp dword ptr [rip + g_settings], 1
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0xc1,0xe0,0x03                  # shl r8d, 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x82,0x05,0x00,0x00             # mov edx, 1410
    .byte 0xff,0xd7                            # call rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x83,0x3d ; .long g_settings-.-5 ; .byte 0x02 # cmp dword ptr [rip + g_settings], 2
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0xc1,0xe0,0x03                  # shl r8d, 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x83,0x05,0x00,0x00             # mov edx, 1411
    .byte 0xff,0xd7                            # call rdi
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+284-.-4 # movzx r8d, byte ptr [rip + g_settings+284 (show_folders)]
    .byte 0x41,0xc1,0xe0,0x03                  # shl r8d, 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x7f,0x05,0x00,0x00             # mov edx, 1407
    .byte 0xff,0xd7                            # call rdi
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+844-.-4 # movzx r8d, byte ptr [rip + g_settings+844 (dual_monitor_preview)]
    .byte 0x41,0xc1,0xe0,0x03                  # shl r8d, 3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x80,0x05,0x00,0x00             # mov edx, 1408
    .byte 0xff,0xd7                            # call rdi
    .byte 0x8b,0x05 ; .long g_settings-.-4     # mov eax, dword ptr [rip + g_settings]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0x48,0x8d,0x0d ; .long W_Dark_e9ac00d2-.-4 # lea rcx, [rip + W_Dark_e9ac00d2]
    .byte 0x4c,0x8d,0x05 ; .long W_System_7a0a2f39-.-4 # lea r8, [rip + W_System_7a0a2f39]
    .byte 0x4c,0x0f,0x44,0xc1                  # cmove r8, rcx
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    .byte 0x48,0x8d,0x15 ; .long W_Light_606bf482-.-4 # lea rdx, [rip + W_Light_606bf482]
    .byte 0x49,0x0f,0x45,0xd0                  # cmovne rdx, r8
    .byte 0x48,0x8b,0x0d ; .long g_app+72-.-4  # mov rcx, qword ptr [rip + g_app+72 (btn_theme)]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xff,0x15 ; .long __imp_DrawMenuBar-.-4 # call qword ptr [rip + __imp_DrawMenuBar]
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x81,0x01,0x00,0x00        # mov r9d, 385
    .byte 0xff,0x15 ; .long __imp_RedrawWindow-.-4 # call qword ptr [rip + __imp_RedrawWindow]
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB24_3
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB24_3
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x81,0x01,0x00,0x00        # mov r9d, 385
    .byte 0xff,0x15 ; .long __imp_RedrawWindow-.-4 # call qword ptr [rip + __imp_RedrawWindow]
    .byte 0x90                                 # nop
.LBB24_3:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long update_status_bar-.-4   # jmp update_status_bar
    .seh_endproc

# layout_main_window
    .def layout_main_window; .scl 3; .type 32; .endef
    .p2align 2
layout_main_window:
    .seh_proc layout_main_window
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
    .byte 0x48,0x83,0xec,0x60                  # sub rsp, 96
    .seh_stackalloc 96
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x54,0x24,0x48             # lea rdx, [rsp + 72]
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x5c,0x24,0x50                  # mov ebx, dword ptr [rsp + 80]
    .byte 0x8b,0x7c,0x24,0x54                  # mov edi, dword ptr [rsp + 84]
    .byte 0x44,0x8d,0x77,0xa4                  # lea r14d, [rdi - 92]
    .byte 0x41,0x83,0xfe,0x65                  # cmp r14d, 101
    .byte 0xbd,0x64,0x00,0x00,0x00             # mov ebp, 100
    .byte 0x44,0x0f,0x4c,0xf5                  # cmovl r14d, ebp
    .byte 0x43,0x8d,0x04,0xf6                  # lea eax, [r14 + 8*r14]
    .byte 0x8d,0x04,0x80                       # lea eax, [rax + 4*rax]
    .byte 0x48,0x98                            # cdqe
    .byte 0x4c,0x69,0xf8,0x1f,0x85,0xeb,0x51   # imul r15, rax, 1374389535
    .byte 0x4c,0x89,0xf8                       # mov rax, r15
    .byte 0x48,0xc1,0xe8,0x3f                  # shr rax, 63
    .byte 0x49,0xc1,0xff,0x25                  # sar r15, 37
    .byte 0x41,0x01,0xc7                       # add r15d, eax
    .byte 0x44,0x89,0xf0                       # mov eax, r14d
    .byte 0x44,0x29,0xf8                       # sub eax, r15d
    .byte 0x05,0x71,0xff,0xff,0xff             # add eax, -143
    .byte 0x83,0xf8,0x51                       # cmp eax, 81
    .byte 0x41,0xbc,0x50,0x00,0x00,0x00        # mov r12d, 80
    .byte 0x44,0x0f,0x4d,0xe0                  # cmovge r12d, eax
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xba,0xe0,0x07,0x00,0x00             # mov edx, 2016
    .byte 0xff,0x15 ; .long __imp_GetDlgItem-.-4 # call qword ptr [rip + __imp_GetDlgItem]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xb9,0x07,0x00,0x00,0x00             # mov ecx, 7
    .byte 0xff,0x15 ; .long __imp_BeginDeferWindowPos-.-4 # call qword ptr [rip + __imp_BeginDeferWindowPos]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB25_4
    .byte 0x8d,0x8b,0xc4,0xfc,0xff,0xff        # lea ecx, [rbx - 828]
    .byte 0x83,0xf9,0x65                       # cmp ecx, 101
    .byte 0x0f,0x4d,0xe9                       # cmovge ebp, ecx
    .byte 0x48,0x8b,0x15 ; .long g_app+16-.-4  # mov rdx, qword ptr [rip + g_app+16 (addr_edit)]
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 24
    .byte 0xc7,0x44,0x24,0x20,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 5
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x06,0x03,0x00,0x00        # mov r9d, 774
    .byte 0xff,0x15 ; .long __imp_DeferWindowPos-.-4 # call qword ptr [rip + __imp_DeferWindowPos]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB25_3
    .byte 0x44,0x8d,0x4b,0xd0                  # lea r9d, [rbx - 48]
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 24
    .byte 0xc7,0x44,0x24,0x28,0x2a,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 42
    .byte 0xc7,0x44,0x24,0x20,0x05,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 5
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_DeferWindowPos-.-4 # call qword ptr [rip + __imp_DeferWindowPos]
.LBB25_3:
    .byte 0x48,0x8b,0x15 ; .long g_app+80-.-4  # mov rdx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x28,0x3a,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 314
    .byte 0xc7,0x44,0x24,0x20,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 68
    .byte 0x48,0x8b,0x35 ; .long __imp_DeferWindowPos-.-4 # mov rsi, qword ptr [rip + __imp_DeferWindowPos]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xff,0xd6                            # call rsi
    .byte 0x41,0x8d,0x4f,0x48                  # lea ecx, [r15 + 72]
    .byte 0x48,0x8b,0x15 ; .long g_app+88-.-4  # mov rdx, qword ptr [rip + g_app+88 (preview_canvas)]
    .byte 0x44,0x89,0x64,0x24,0x30             # mov dword ptr [rsp + 48], r12d
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x28,0x3a,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 314
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xff,0xd6                            # call rsi
    .byte 0x43,0x8d,0x0c,0x27                  # lea ecx, [r15 + r12]
    .byte 0x83,0xc1,0x4c                       # add ecx, 76
    .byte 0x48,0x8b,0x15 ; .long g_app+96-.-4  # mov rdx, qword ptr [rip + g_app+96 (histogram)]
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x87,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 135
    .byte 0xc7,0x44,0x24,0x28,0x3a,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 314
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    .byte 0xff,0xd6                            # call rsi
    .byte 0x8d,0x8b,0xb8,0xfe,0xff,0xff        # lea ecx, [rbx - 328]
    .byte 0x48,0x8b,0x15 ; .long g_app+104-.-4 # mov rdx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x44,0x89,0x74,0x24,0x30             # mov dword ptr [rsp + 48], r14d
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x20,0x44,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 68
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x44,0x01,0x00,0x00        # mov r9d, 324
    .byte 0xff,0xd6                            # call rsi
    .byte 0x83,0xc7,0xe8                       # add edi, -24
    .byte 0x48,0x8b,0x15 ; .long g_app+112-.-4 # mov rdx, qword ptr [rip + g_app+112 (statusbar)]
    .byte 0x89,0x5c,0x24,0x28                  # mov dword ptr [rsp + 40], ebx
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0xc7,0x44,0x24,0x38,0x14,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 20
    .byte 0xc7,0x44,0x24,0x30,0x18,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 24
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_EndDeferWindowPos-.-4 # call qword ptr [rip + __imp_EndDeferWindowPos]
.LBB25_4:
    .byte 0x48,0x8b,0x0d ; .long g_app+112-.-4 # mov rcx, qword ptr [rip + g_app+112 (statusbar)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB25_6
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x60                  # add rsp, 96
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB25_6:
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# save_window_placement(hwnd)
    .def save_window_placement; .scl 3; .type 32; .endef
    .p2align 2
save_window_placement:
    .seh_proc save_window_placement
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x60                  # sub rsp, 96
    .seh_stackalloc 96
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB26_5
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB26_5
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x40             # movups xmmword ptr [rsp + 64], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x30             # movups xmmword ptr [rsp + 48], xmm0
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x2c,0x2c,0x00,0x00,0x00 # mov dword ptr [rsp + 44], 44
    .byte 0x48,0x8d,0x54,0x24,0x2c             # lea rdx, [rsp + 44]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_GetWindowPlacement-.-4 # call qword ptr [rip + __imp_GetWindowPlacement]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB26_5
    .byte 0x8b,0x44,0x24,0x50                  # mov eax, dword ptr [rsp + 80]
    .byte 0x44,0x8b,0x44,0x24,0x48             # mov r8d, dword ptr [rsp + 72]
    .byte 0x44,0x8b,0x4c,0x24,0x4c             # mov r9d, dword ptr [rsp + 76]
    .byte 0x44,0x29,0xc0                       # sub eax, r8d
    .byte 0x8b,0x54,0x24,0x54                  # mov edx, dword ptr [rsp + 84]
    .byte 0x44,0x29,0xca                       # sub edx, r9d
    .byte 0x3d,0xe0,0x01,0x00,0x00             # cmp eax, 480
    .byte 0x0f,0x9c,0xc1                       # setl cl
    .byte 0x81,0xfa,0x68,0x01,0x00,0x00        # cmp edx, 360
    .byte 0x41,0x0f,0x9c,0xc2                  # setl r10b
    .byte 0x41,0x08,0xca                       # or r10b, cl
    jne .LBB26_5
    .byte 0xc6,0x05 ; .long g_settings+16424-.-5 ; .byte 0x01 # mov byte ptr [rip + g_settings+16424 (has_win_placement)], 1
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x44,0x89,0x05 ; .long g_settings+16428-.-4 # mov dword ptr [rip + g_settings+16428 (win_x)], r8d
    .byte 0x44,0x89,0x0d ; .long g_settings+16432-.-4 # mov dword ptr [rip + g_settings+16432 (win_y)], r9d
    .byte 0x89,0x05 ; .long g_settings+16436-.-4 # mov dword ptr [rip + g_settings+16436 (win_w)], eax
    .byte 0x83,0x7c,0x24,0x34,0x03             # cmp dword ptr [rsp + 52], 3
    .byte 0x89,0x15 ; .long g_settings+16440-.-4 # mov dword ptr [rip + g_settings+16440 (win_h)], edx
    .byte 0x0f,0x94,0x05 ; .long g_settings+16444-.-4 # sete byte ptr [rip + g_settings+16444 (win_maximized)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
.LBB26_5:
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB26_7
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x60                  # add rsp, 96
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB26_7:
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# pick_update_prompt_owner
    .def pick_update_prompt_owner; .scl 3; .type 32; .endef
    .p2align 2
pick_update_prompt_owner:
    .seh_proc pick_update_prompt_owner
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0xe8 ; .long xui_fullscreen_get_active-.-4 # call xui_fullscreen_get_active
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB27_2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .byte 0x85,0xc9                            # test ecx, ecx
    jne .LBB27_7
.LBB27_2:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB27_6
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB27_6
    .byte 0x48,0x8b,0x05 ; .long g_app-.-4     # mov rax, qword ptr [rip + g_app]
    jmp .LBB27_7
.LBB27_6:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB27_7:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# handle_update_prompt(owner, rel, show_uptodate_msg)
    .def handle_update_prompt; .scl 3; .type 32; .endef
    .p2align 2
handle_update_prompt:
    .seh_proc handle_update_prompt
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x40,0x06,0x00,0x00   # sub rsp, 1600
    .seh_stackalloc 1600
    .seh_endprologue
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x38,0x06,0x00,0x00 # mov qword ptr [rsp + 1592], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xe8 ; .long _time64-.-4             # call _time64
    .byte 0x48,0x89,0x05 ; .long g_settings+272-.-4 # mov qword ptr [rip + g_settings+272 (last_update_check_unix)], rax
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
    .byte 0x80,0xbe,0x99,0x14,0x00,0x00,0x01   # cmp byte ptr [rsi + 5273], 1
    jne .LBB28_19
    .byte 0x48,0x8d,0x0d ; .long g_app+2272-.-4 # lea rcx, [rip + g_app+2272 (pending_update)]
    .byte 0x41,0xb8,0xa0,0x14,0x00,0x00        # mov r8d, 5280
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long memcpy-.-4              # call memcpy
    .byte 0xc6,0x05 ; .long g_app+7552-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+7552 (has_pending_update)], 1
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0xc6,0x05 ; .long g_app+7554-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+7554 (update_prompt_open)], 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xui_dlg_update_available-.-4 # call xui_dlg_update_available
    .byte 0xc6,0x05 ; .long g_app+7554-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+7554 (update_prompt_open)], 0
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    je .LBB28_16
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    jne .LBB28_21
    .byte 0x80,0xbe,0xcc,0x11,0x00,0x00,0x00   # cmp byte ptr [rsi + 4556], 0
    je .LBB28_16
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB28_21
    .byte 0xe8 ; .long xui_fullscreen_confirm_edits-.-4 # call xui_fullscreen_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB28_21
    .byte 0x48,0x8d,0x5c,0x24,0x30             # lea rbx, [rsp + 48]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xupdate_download_asset-.-4 # call xupdate_download_asset
    .byte 0x84,0xc0                            # test al, al
    je .LBB28_15
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xupdate_launch_installer-.-4 # call xupdate_launch_installer
    .byte 0x84,0xc0                            # test al, al
    je .LBB28_15
    .byte 0xe8 ; .long xui_fullscreen_get_active-.-4 # call xui_fullscreen_get_active
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB28_10
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_PostQuitMessage-.-4 # call qword ptr [rip + __imp_PostQuitMessage]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB28_21
.LBB28_19:
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB28_21
    .byte 0x48,0x8d,0x05 ; .long W_1_5_0_d874afe2-.-4 # lea rax, [rip + W_1_5_0_d874afe2]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_No_newer_xImageMachine_package_i_04bae6a7-.-4 # lea r9, [rip + W_No_newer_xImageMachine_package_i_04bae6a7]
    .byte 0x48,0x8d,0xb4,0x24,0x38,0x02,0x00,0x00 # lea rsi, [rsp + 568]
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x4c,0x8d,0x05 ; .long W_Check_for_Updates_e1a93933-.-4 # lea r8, [rip + W_Check_for_Updates_e1a93933]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xb9,0x40,0x00,0x00,0x00        # mov r9d, 64
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    jmp .LBB28_21
.LBB28_15:
    .byte 0x48,0x8d,0x15 ; .long W_Download_failed_Opening_GitHub_r_e16d179d-.-4 # lea rdx, [rip + W_Download_failed_Opening_GitHub_r_e16d179d]
    .byte 0x4c,0x8d,0x05 ; .long W_Auto_Update_5bab3779-.-4 # lea r8, [rip + W_Auto_Update_5bab3779]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB28_16:
    .byte 0x80,0xbe,0xcc,0x10,0x00,0x00,0x00   # cmp byte ptr [rsi + 4300], 0
    je .LBB28_21
    .byte 0x48,0x81,0xc6,0xcc,0x10,0x00,0x00   # add rsi, 4300
    .byte 0x48,0x8d,0xbc,0x24,0x38,0x02,0x00,0x00 # lea rdi, [rsp + 568]
    .byte 0x41,0xb8,0x00,0x04,0x00,0x00        # mov r8d, 1024
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xc7,0x44,0x24,0x28,0x00,0x02,0x00,0x00 # mov dword ptr [rsp + 40], 512
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x66,0x83,0xbc,0x24,0x38,0x02,0x00,0x00,0x00 # cmp word ptr [rsp + 568], 0
    je .LBB28_21
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x84,0x24,0x38,0x02,0x00,0x00 # lea r8, [rsp + 568]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_ShellExecuteW-.-4 # call qword ptr [rip + __imp_ShellExecuteW]
.LBB28_21:
    .byte 0x48,0x8b,0x84,0x24,0x38,0x06,0x00,0x00 # mov rax, qword ptr [rsp + 1592]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB28_23
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x40,0x06,0x00,0x00   # add rsp, 1600
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB28_10:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB28_21
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_21
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB28_14
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xe8 ; .long save_window_placement-.-4 # call save_window_placement
.LBB28_14:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB28_21
.LBB28_23:
    .byte 0x48,0x8b,0x8c,0x24,0x38,0x06,0x00,0x00 # mov rcx, qword ptr [rsp + 1592]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tree_populate_children(tree, item)
    .def tree_populate_children; .scl 3; .type 32; .endef
    .p2align 2
tree_populate_children:
    .seh_proc tree_populate_children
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
    .byte 0x0f,0x29,0xb4,0x24,0x10,0x07,0x00,0x00 # movaps xmmword ptr [rsp + 1808], xmm6
    .seh_savexmm xmm6, 1808
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x08,0x07,0x00,0x00 # mov qword ptr [rsp + 1800], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB29_2
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_4
.LBB29_2:
    .byte 0x48,0x8b,0x84,0x24,0x08,0x07,0x00,0x00 # mov rax, qword ptr [rsp + 1800]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB29_40
    .byte 0x0f,0x28,0xb4,0x24,0x10,0x07,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 1808]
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
.LBB29_4:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 688], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xd0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 720], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x02,0x00,0x00 # movaps xmmword ptr [rsp + 704], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xe0,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 736], 0
    .byte 0xc7,0x84,0x24,0xb0,0x02,0x00,0x00,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 688], 4
    .byte 0x48,0x89,0xbc,0x24,0xb8,0x02,0x00,0x00 # mov qword ptr [rsp + 696], rdi
    .byte 0x4c,0x8d,0x8c,0x24,0xb0,0x02,0x00,0x00 # lea r9, [rsp + 688]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x3e,0x11,0x00,0x00             # mov edx, 4414
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB29_2
    .byte 0x48,0x8b,0x9c,0x24,0xe0,0x02,0x00,0x00 # mov rbx, qword ptr [rsp + 736]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB29_2
    .byte 0x66,0x83,0x3b,0x00                  # cmp word ptr [rbx], 0
    je .LBB29_2
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_9
    .byte 0x0f,0xb7,0x44,0x43,0xfe             # movzx eax, word ptr [rbx + 2*rax - 2]
    .byte 0x66,0x83,0xf8,0x2f                  # cmp ax, 47
    .byte 0x48,0x8d,0x0d ; .long W_s_s_f667551f-.-4 # lea rcx, [rip + W_s_s_f667551f]
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
    .byte 0x4c,0x0f,0x44,0xc9                  # cmove r9, rcx
    .byte 0x66,0x83,0xf8,0x5c                  # cmp ax, 92
    .byte 0x4c,0x0f,0x44,0xc9                  # cmove r9, rcx
    jmp .LBB29_10
.LBB29_9:
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
.LBB29_10:
    .byte 0x48,0x8d,0x05 ; .long W_symbol_8feeb8b4-.-4 # lea rax, [rip + W_symbol_8feeb8b4]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x5c,0x24,0x20             # mov qword ptr [rsp + 32], rbx
    .byte 0x48,0x8d,0x8c,0x24,0x00,0x05,0x00,0x00 # lea rcx, [rsp + 1280]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xb9,0x00,0x01,0x00,0x00             # mov ecx, 256
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_2
    .byte 0x48,0x89,0xc5                       # mov rbp, rax
    .byte 0xc7,0x44,0x24,0x28,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 2
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x8c,0x24,0x00,0x05,0x00,0x00 # lea rcx, [rsp + 1280]
    .byte 0x4c,0x8d,0x84,0x24,0xb0,0x02,0x00,0x00 # lea r8, [rsp + 688]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_FindFirstFileExW-.-4 # call qword ptr [rip + __imp_FindFirstFileExW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    je .LBB29_30
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0xc7,0x44,0x24,0x3c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 60], 0
    .byte 0x41,0xbc,0x20,0x00,0x00,0x00        # mov r12d, 32
    .byte 0x4c,0x8d,0xac,0x24,0xb0,0x02,0x00,0x00 # lea r13, [rsp + 688]
    jmp .LBB29_15
.LBB29_13:
    .byte 0x49,0x89,0xee                       # mov r14, rbp
.LBB29_14:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_FindNextFileW-.-4 # call qword ptr [rip + __imp_FindNextFileW]
    .byte 0x4c,0x89,0xf5                       # mov rbp, r14
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB29_33
.LBB29_15:  # inner loop
    .byte 0x8b,0x84,0x24,0xb0,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 688]
    .byte 0xa8,0x10                            # test al, 16
    je .LBB29_13
    .byte 0x66,0x83,0xbc,0x24,0xdc,0x02,0x00,0x00,0x2e # cmp word ptr [rsp + 732], 46
    jne .LBB29_21
    .byte 0x0f,0xb7,0x8c,0x24,0xde,0x02,0x00,0x00 # movzx ecx, word ptr [rsp + 734]
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB29_13
    .byte 0x66,0x83,0xf9,0x2e                  # cmp cx, 46
    jne .LBB29_21
    .byte 0x66,0x83,0xbc,0x24,0xe0,0x02,0x00,0x00,0x00 # cmp word ptr [rsp + 736], 0
    je .LBB29_13
.LBB29_21:
    .byte 0xa8,0x02                            # test al, 2
    je .LBB29_24
    .byte 0x80,0x3d ; .long g_settings+285-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+285 (show_hidden)], 0
    je .LBB29_13
.LBB29_24:
    .byte 0x44,0x39,0x64,0x24,0x3c             # cmp dword ptr [rsp + 60], r12d
    jge .LBB29_27
    .byte 0x49,0x89,0xee                       # mov r14, rbp
    jmp .LBB29_28
.LBB29_27:
    .byte 0x45,0x01,0xe4                       # add r12d, r12d
    .byte 0x49,0x63,0xd4                       # movsxd rdx, r12d
    .byte 0x48,0xc1,0xe2,0x03                  # shl rdx, 3
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_32
.LBB29_28:
    .byte 0x48,0x8d,0x8c,0x24,0xdc,0x02,0x00,0x00 # lea rcx, [rsp + 732]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB29_14
    .byte 0x8b,0x54,0x24,0x3c                  # mov edx, dword ptr [rsp + 60]
    .byte 0x48,0x63,0xca                       # movsxd rcx, edx
    .byte 0xff,0xc2                            # inc edx
    .byte 0x89,0x54,0x24,0x3c                  # mov dword ptr [rsp + 60], edx
    .byte 0x49,0x89,0x04,0xce                  # mov qword ptr [r14 + 8*rcx], rax
    jmp .LBB29_14
.LBB29_30:
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long free-.-4                # call free
.LBB29_31:
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x84,0x24,0xa0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 160], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xc0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 192], xmm0
    .byte 0x0f,0x29,0x84,0x24,0xb0,0x00,0x00,0x00 # movaps xmmword ptr [rsp + 176], xmm0
    .byte 0x48,0xc7,0x84,0x24,0xd0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 208], 0
    .byte 0xc7,0x84,0x24,0xa0,0x00,0x00,0x00,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 160], 64
    .byte 0x48,0x89,0xbc,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rdi
    .byte 0x4c,0x8d,0x8c,0x24,0xa0,0x00,0x00,0x00 # lea r9, [rsp + 160]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x3f,0x11,0x00,0x00             # mov edx, 4415
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB29_2
.LBB29_32:
    .byte 0x49,0x89,0xee                       # mov r14, rbp
.LBB29_33:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_FindClose-.-4 # call qword ptr [rip + __imp_FindClose]
    .byte 0x8b,0x6c,0x24,0x3c                  # mov ebp, dword ptr [rsp + 60]
    .byte 0x83,0xfd,0x02                       # cmp ebp, 2
    jl .LBB29_35
    .byte 0x41,0x89,0xef                       # mov r15d, ebp
    .byte 0x4c,0x8d,0x0d ; .long cmp_wstr_ptr_ci-.-4 # lea r9, [rip + cmp_wstr_ptr_ci]
    .byte 0x41,0xb8,0x08,0x00,0x00,0x00        # mov r8d, 8
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0xe8 ; .long qsort-.-4               # call qsort
    jmp .LBB29_36
.LBB29_35:
    .byte 0x41,0xbf,0x01,0x00,0x00,0x00        # mov r15d, 1
    .byte 0x83,0xfd,0x01                       # cmp ebp, 1
    jne .LBB29_39
.LBB29_36:
    .byte 0x48,0x8d,0x6c,0x24,0x50             # lea rbp, [rsp + 80]
    .byte 0x49,0x89,0xdd                       # mov r13, rbx
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0xa4,0x24,0xa0,0x00,0x00,0x00 # lea r12, [rsp + 160]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
.LBB29_37:  # inner loop
    .byte 0x4d,0x8b,0x04,0xde                  # mov r8, qword ptr [r14 + 8*rbx]
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xe8 ; .long join_path-.-4           # call join_path
    .byte 0x49,0x8b,0x04,0xde                  # mov rax, qword ptr [r14 + 8*rbx]
    .byte 0x0f,0x11,0x75,0x40                  # movups xmmword ptr [rbp + 64], xmm6
    .byte 0x0f,0x11,0x75,0x30                  # movups xmmword ptr [rbp + 48], xmm6
    .byte 0x0f,0x11,0x75,0x20                  # movups xmmword ptr [rbp + 32], xmm6
    .byte 0x0f,0x11,0x75,0x10                  # movups xmmword ptr [rbp + 16], xmm6
    .byte 0x0f,0x11,0x75,0x00                  # movups xmmword ptr [rbp], xmm6
    .byte 0x48,0x89,0x7c,0x24,0x40             # mov qword ptr [rsp + 64], rdi
    .byte 0x48,0xc7,0x44,0x24,0x48,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 72], -65534
    .byte 0xc7,0x44,0x24,0x50,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 80], 69
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0xc7,0x44,0x24,0x7c,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 124], 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4c,0x8d,0x4c,0x24,0x40             # lea r9, [rsp + 64]
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x49,0x8b,0x0c,0xde                  # mov rcx, qword ptr [r14 + 8*rbx]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x49,0x39,0xdf                       # cmp r15, rbx
    jne .LBB29_37
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB29_2
.LBB29_39:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x85,0xed                            # test ebp, ebp
    jne .LBB29_2
    jmp .LBB29_31
.LBB29_40:
    .byte 0x48,0x8b,0x8c,0x24,0x08,0x07,0x00,0x00 # mov rcx, qword ptr [rsp + 1800]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# navigate_to_folder_ex(folder, select_file, load_preview)
    .def navigate_to_folder_ex; .scl 3; .type 32; .endef
    .p2align 2
navigate_to_folder_ex:
    .seh_proc navigate_to_folder_ex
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
    .byte 0x48,0x81,0xec,0xf8,0x0a,0x00,0x00   # sub rsp, 2808
    .seh_stackalloc 2808
    .seh_endprologue
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xf0,0x0a,0x00,0x00 # mov qword ptr [rsp + 2800], rax
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x08,0x00,0x00 # lea rcx, [rsp + 2280]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x06,0x00,0x00 # lea rcx, [rsp + 1760]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB30_3
    .byte 0x66,0x83,0x3f,0x00                  # cmp word ptr [rdi], 0
    je .LBB30_3
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x06,0x00,0x00 # lea rcx, [rsp + 1760]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB30_3:
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x08,0x00,0x00 # lea rdx, [rsp + 2280]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    je .LBB30_135
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x08,0x00,0x00 # lea rcx, [rsp + 2280]
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB30_135
    .byte 0xa8,0x10                            # test al, 16
    jne .LBB30_7
    .byte 0x48,0x8d,0xb4,0x24,0xe0,0x06,0x00,0x00 # lea rsi, [rsp + 1760]
    .byte 0x48,0x8d,0xbc,0x24,0xe8,0x08,0x00,0x00 # lea rdi, [rsp + 2280]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long xsettings_get_parent_dir-.-4 # call xsettings_get_parent_dir
    .byte 0x84,0xc0                            # test al, al
    je .LBB30_135
.LBB30_7:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB30_135
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB30_10
    .byte 0x48,0x8d,0x35 ; .long g_app+15120-.-4 # lea rsi, [rip + g_app+15120 (prev_cs)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB30_10:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+2256-.-4 # mov rcx, qword ptr [rip + g_app+2256 (preview_thumb)]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_app+2256-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+2256 (preview_thumb)], 0
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x08,0x00,0x00 # lea rdx, [rsp + 2280]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB30_12
    .byte 0x48,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea rdx, [rip + A_data_66d982d3]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x4c,0x8d,0x84,0x24,0xe8,0x08,0x00,0x00 # lea r8, [rsp + 2280]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB30_14
.LBB30_12:
    .byte 0x48,0x8d,0x0d ; .long g_app+128-.-4 # lea rcx, [rip + g_app+128 (current_folder)]
    .byte 0x4c,0x8d,0x84,0x24,0xe8,0x08,0x00,0x00 # lea r8, [rsp + 2280]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x85,0xed                            # test ebp, ebp
    jne .LBB30_14
    .byte 0x48,0x8d,0x0d ; .long g_settings+294-.-4 # lea rcx, [rip + g_settings+294 (last_folder)]
    .byte 0x48,0x8d,0x94,0x24,0xe8,0x08,0x00,0x00 # lea rdx, [rsp + 2280]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB30_15
.LBB30_14:
    .byte 0x48,0x8d,0x0d ; .long g_settings+294-.-4 # lea rcx, [rip + g_settings+294 (last_folder)]
    .byte 0x4c,0x8d,0x84,0x24,0xe8,0x08,0x00,0x00 # lea r8, [rsp + 2280]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x0d ; .long g_settings-.-4 # lea rcx, [rip + g_settings]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xsettings_save-.-4      # call xsettings_save
.LBB30_15:
    .byte 0x48,0x8b,0x0d ; .long g_app+16-.-4  # mov rcx, qword ptr [rip + g_app+16 (addr_edit)]
    .byte 0x48,0x8b,0x3d ; .long __imp_SetWindowTextW-.-4 # mov rdi, qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x08,0x00,0x00 # lea rsi, [rsp + 2280]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_xImageMachine_s_7a4d8f11-.-4 # lea r9, [rip + W_xImageMachine_s_7a4d8f11]
    .byte 0x48,0x8d,0xb4,0x24,0x88,0x02,0x00,0x00 # lea rsi, [rsp + 648]
    .byte 0xba,0x24,0x01,0x00,0x00             # mov edx, 292
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0xb9,0x80,0x00,0x00,0x00             # mov ecx, 128
    .byte 0xba,0x58,0x04,0x00,0x00             # mov edx, 1112
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x66,0x83,0xbc,0x24,0xe8,0x08,0x00,0x00,0x00 # cmp word ptr [rsp + 2280], 0
    je .LBB30_20
    .byte 0x48,0x8d,0xb4,0x24,0xe8,0x08,0x00,0x00 # lea rsi, [rsp + 2280]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB30_21
    .byte 0x0f,0xb7,0x84,0x44,0xe6,0x08,0x00,0x00 # movzx eax, word ptr [rsp + 2*rax + 2278]
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB30_19
    .byte 0x83,0xf8,0x2f                       # cmp eax, 47
    jne .LBB30_21
.LBB30_19:
    .byte 0x48,0x8d,0x05 ; .long W_symbol_8feeb8b4-.-4 # lea rax, [rip + W_symbol_8feeb8b4]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_f667551f-.-4 # lea r9, [rip + W_s_s_f667551f]
    jmp .LBB30_22
.LBB30_20:
    .byte 0x4c,0x8d,0x05 ; .long W_symbol_8feeb8b4-.-4 # lea r8, [rip + W_symbol_8feeb8b4]
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x04,0x00,0x00 # lea rcx, [rsp + 1240]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB30_23
.LBB30_21:
    .byte 0x48,0x8d,0x05 ; .long W_symbol_8feeb8b4-.-4 # lea rax, [rip + W_symbol_8feeb8b4]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x89,0x74,0x24,0x20             # mov qword ptr [rsp + 32], rsi
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
.LBB30_22:
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x04,0x00,0x00 # lea rcx, [rsp + 1240]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB30_23:
    .byte 0xc7,0x44,0x24,0x28,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 2
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x8c,0x24,0xd8,0x04,0x00,0x00 # lea rcx, [rsp + 1240]
    .byte 0x4c,0x8d,0x84,0x24,0x88,0x02,0x00,0x00 # lea r8, [rsp + 648]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_FindFirstFileExW-.-4 # call qword ptr [rip + __imp_FindFirstFileExW]
    .byte 0x48,0x83,0xf8,0xff                  # cmp rax, -1
    .byte 0x88,0x5c,0x24,0x37                  # mov byte ptr [rsp + 55], bl
    je .LBB30_56
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x89,0x6c,0x24,0x38                  # mov dword ptr [rsp + 56], ebp
    .byte 0xbb,0x80,0x00,0x00,0x00             # mov ebx, 128
    .byte 0x48,0x8d,0xac,0x24,0xb4,0x02,0x00,0x00 # lea rbp, [rsp + 692]
    .byte 0x4c,0x8d,0xac,0x24,0x88,0x02,0x00,0x00 # lea r13, [rsp + 648]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    jmp .LBB30_27
.LBB30_25:
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
.LBB30_26:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0xff,0x15 ; .long __imp_FindNextFileW-.-4 # call qword ptr [rip + __imp_FindNextFileW]
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB30_55
.LBB30_27:  # inner loop
    .byte 0x66,0x83,0xbc,0x24,0xb4,0x02,0x00,0x00,0x2e # cmp word ptr [rsp + 692], 46
    jne .LBB30_32
    .byte 0x0f,0xb7,0x84,0x24,0xb6,0x02,0x00,0x00 # movzx eax, word ptr [rsp + 694]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB30_25
    .byte 0x66,0x83,0xf8,0x2e                  # cmp ax, 46
    jne .LBB30_32
    .byte 0x66,0x83,0xbc,0x24,0xb8,0x02,0x00,0x00,0x00 # cmp word ptr [rsp + 696], 0
    je .LBB30_25
.LBB30_32:
    .byte 0x44,0x8b,0xb4,0x24,0x88,0x02,0x00,0x00 # mov r14d, dword ptr [rsp + 648]
    .byte 0x41,0xf6,0xc6,0x02                  # test r14b, 2
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x0a,0x05 ; .long g_settings+285-.-4 # or al, byte ptr [rip + g_settings+285 (show_hidden)]
    .byte 0x3c,0x01                            # cmp al, 1
    jne .LBB30_25
    .byte 0x41,0x83,0xe6,0x10                  # and r14d, 16
    je .LBB30_37
    .byte 0x80,0x3d ; .long g_settings+284-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+284 (show_folders)], 0
    je .LBB30_25
.LBB30_37:
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    jne .LBB30_39
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long ximg_is_supported_file-.-4 # call ximg_is_supported_file
    .byte 0x84,0xc0                            # test al, al
    je .LBB30_25
.LBB30_39:
    .byte 0x41,0x39,0xdc                       # cmp r12d, ebx
    jge .LBB30_41
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
    jmp .LBB30_42
.LBB30_41:
    .byte 0x01,0xdb                            # add ebx, ebx
    .byte 0x48,0x63,0xc3                       # movsxd rax, ebx
    .byte 0x48,0x69,0xd0,0x58,0x04,0x00,0x00   # imul rdx, rax, 1112
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long realloc-.-4             # call realloc
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB30_54
.LBB30_42:
    .byte 0x89,0x5c,0x24,0x48                  # mov dword ptr [rsp + 72], ebx
    .byte 0x48,0x89,0xeb                       # mov rbx, rbp
    .byte 0x49,0x63,0xc4                       # movsxd rax, r12d
    .byte 0x48,0x69,0xe8,0x58,0x04,0x00,0x00   # imul rbp, rax, 1112
    .byte 0x48,0x01,0xf5                       # add rbp, rsi
    .byte 0x41,0xb8,0x58,0x04,0x00,0x00        # mov r8d, 1112
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0x83,0xbc,0x24,0xe8,0x08,0x00,0x00,0x00 # cmp word ptr [rsp + 2280], 0
    je .LBB30_47
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x08,0x00,0x00 # lea rcx, [rsp + 2280]
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB30_48
    .byte 0x0f,0xb7,0x84,0x44,0xe6,0x08,0x00,0x00 # movzx eax, word ptr [rsp + 2*rax + 2278]
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB30_46
    .byte 0x83,0xf8,0x2f                       # cmp eax, 47
    jne .LBB30_48
.LBB30_46:
    .byte 0x44,0x89,0xe7                       # mov edi, r12d
    .byte 0x49,0x89,0xdd                       # mov r13, rbx
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0x8d,0x84,0x24,0xe8,0x08,0x00,0x00 # lea rax, [rsp + 2280]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_f667551f-.-4 # lea r9, [rip + W_s_s_f667551f]
    jmp .LBB30_49
.LBB30_47:
    .byte 0x44,0x89,0xe7                       # mov edi, r12d
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0x89,0xdd                       # mov r13, rbx
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB30_50
.LBB30_48:
    .byte 0x44,0x89,0xe7                       # mov edi, r12d
    .byte 0x49,0x89,0xdd                       # mov r13, rbx
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0x8d,0x84,0x24,0xe8,0x08,0x00,0x00 # lea rax, [rsp + 2280]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
.LBB30_49:
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB30_50:
    .byte 0x45,0x89,0xf4                       # mov r12d, r14d
    .byte 0x41,0xc1,0xec,0x04                  # shr r12d, 4
    .byte 0xff,0xc7                            # inc edi
    .byte 0x48,0x8d,0x8d,0x08,0x02,0x00,0x00   # lea rcx, [rbp + 520]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x44,0x88,0xa5,0x10,0x04,0x00,0x00   # mov byte ptr [rbp + 1040], r12b
    .byte 0x48,0x8b,0x84,0x24,0x9c,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 668]
    .byte 0x48,0x89,0x85,0x20,0x04,0x00,0x00   # mov qword ptr [rbp + 1056], rax
    .byte 0x8b,0x84,0x24,0xa4,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 676]
    .byte 0x8b,0x8c,0x24,0xa8,0x02,0x00,0x00   # mov ecx, dword ptr [rsp + 680]
    .byte 0x48,0xc1,0xe0,0x20                  # shl rax, 32
    .byte 0x48,0x09,0xc8                       # or rax, rcx
    .byte 0x48,0x89,0x85,0x18,0x04,0x00,0x00   # mov qword ptr [rbp + 1048], rax
    .byte 0x45,0x85,0xf6                       # test r14d, r14d
    jne .LBB30_52
    .byte 0x4c,0x8d,0x8d,0x38,0x04,0x00,0x00   # lea r9, [rbp + 1080]
    .byte 0x4c,0x8d,0x85,0x34,0x04,0x00,0x00   # lea r8, [rbp + 1076]
    .byte 0x48,0x8d,0x95,0x30,0x04,0x00,0x00   # lea rdx, [rbp + 1072]
    .byte 0x48,0x89,0xe9                       # mov rcx, rbp
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
.LBB30_52:
    .byte 0x41,0x89,0xfc                       # mov r12d, edi
    .byte 0x48,0x89,0xdd                       # mov rbp, rbx
    .byte 0x8b,0x5c,0x24,0x48                  # mov ebx, dword ptr [rsp + 72]
    .byte 0x4c,0x8d,0xac,0x24,0x88,0x02,0x00,0x00 # lea r13, [rsp + 648]
    jmp .LBB30_26
.LBB30_54:
    .byte 0x48,0x89,0xfe                       # mov rsi, rdi
.LBB30_55:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_FindClose-.-4 # call qword ptr [rip + __imp_FindClose]
    .byte 0x48,0x89,0xf7                       # mov rdi, rsi
    .byte 0x8b,0x6c,0x24,0x38                  # mov ebp, dword ptr [rsp + 56]
.LBB30_56:
    .byte 0x8b,0x05 ; .long g_settings+280-.-4 # mov eax, dword ptr [rip + g_settings+280 (thumb_size)]
    .byte 0x83,0xf8,0x41                       # cmp eax, 65
    .byte 0xb9,0x40,0x00,0x00,0x00             # mov ecx, 64
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0x48,0x89,0x4c,0x24,0x78             # mov qword ptr [rsp + 120], rcx
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_58
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB30_58:
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0xff,0x05 ; .long g_app+15052-.-4    # inc dword ptr [rip + g_app+15052 (thumb_gen)]
    .byte 0x4c,0x8b,0x3d ; .long g_app+1176-.-4 # mov r15, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x8b,0x35 ; .long g_app+1184-.-4     # mov esi, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x4d,0x85,0xff                       # test r15, r15
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x20,0xc1                            # and cl, al
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x0f,0x9f,0xc0                       # setg al
    .byte 0x45,0x85,0xe4                       # test r12d, r12d
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB30_96
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x83,0xc0,0xf2                       # add eax, -14
    .byte 0x89,0x44,0x24,0x64                  # mov dword ptr [rsp + 100], eax
    .byte 0x8d,0x04,0x75,0x10,0x00,0x00,0x00   # lea eax, [2*rsi + 16]
    .byte 0xb9,0x40,0x00,0x00,0x00             # mov ecx, 64
.LBB30_60:  # inner loop
    .byte 0x41,0x89,0xcd                       # mov r13d, ecx
    .byte 0x42,0x8d,0x0c,0x6d,0x00,0x00,0x00,0x00 # lea ecx, [2*r13]
    .byte 0x41,0x39,0xc5                       # cmp r13d, eax
    jl .LBB30_60
    .byte 0x49,0x63,0xcd                       # movsxd rcx, r13d
    .byte 0x48,0xc1,0xe1,0x02                  # shl rcx, 2
    .byte 0xe8 ; .long malloc-.-4              # call malloc
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB30_96
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x44,0x89,0x64,0x24,0x54             # mov dword ptr [rsp + 84], r12d
    .byte 0x45,0x85,0xed                       # test r13d, r13d
    jle .LBB30_64
    .byte 0x45,0x89,0xe8                       # mov r8d, r13d
    .byte 0x49,0xc1,0xe0,0x02                  # shl r8, 2
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xb2,0xff                            # mov dl, -1
    .byte 0xe8 ; .long memset-.-4              # call memset
.LBB30_64:
    .byte 0x45,0x8d,0x65,0xff                  # lea r12d, [r13 - 1]
    .byte 0x49,0x8d,0x87,0x0a,0x02,0x00,0x00   # lea rax, [r15 + 522]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x89,0x74,0x24,0x70             # mov qword ptr [rsp + 112], rsi
    jmp .LBB30_66
.LBB30_65:
    .byte 0x48,0xff,0xc1                       # inc rcx
    .byte 0x48,0x05,0x58,0x04,0x00,0x00        # add rax, 1112
    .byte 0x48,0x39,0xf1                       # cmp rcx, rsi
    je .LBB30_75
.LBB30_66:  # loop
    .byte 0x48,0x69,0xd1,0x58,0x04,0x00,0x00   # imul rdx, rcx, 1112
    .byte 0x41,0x80,0xbc,0x17,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r15 + rdx + 1040], 0
    jne .LBB30_65
    .byte 0x4c,0x01,0xfa                       # add rdx, r15
    .byte 0x48,0x83,0xba,0x40,0x04,0x00,0x00,0x00 # cmp qword ptr [rdx + 1088], 0
    je .LBB30_65
    .byte 0x83,0xba,0x48,0x04,0x00,0x00,0x02   # cmp dword ptr [rdx + 1096], 2
    jne .LBB30_65
    .byte 0x44,0x0f,0xb7,0x8a,0x08,0x02,0x00,0x00 # movzx r9d, word ptr [rdx + 520]
    .byte 0xba,0xc5,0x9d,0x1c,0x81             # mov edx, -2128831035
    .byte 0x66,0x45,0x85,0xc9                  # test r9w, r9w
    je .LBB30_72
    .byte 0x49,0x89,0xc0                       # mov r8, rax
.LBB30_71:                              .byte 0x45,0x8d,0x51,0xbf                  # lea r10d, [r9 - 65]
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x83,0xcb,0x20                       # or ebx, 32
    .byte 0x66,0x41,0x83,0xfa,0x1a             # cmp r10w, 26
    .byte 0x41,0x0f,0x43,0xd9                  # cmovae ebx, r9d
    .byte 0x44,0x0f,0xb6,0xcb                  # movzx r9d, bl
    .byte 0x41,0x31,0xd1                       # xor r9d, edx
    .byte 0x41,0x69,0xd1,0x93,0x01,0x00,0x01   # imul edx, r9d, 16777619
    .byte 0x0f,0xb6,0xf7                       # movzx esi, bh
    .byte 0x31,0xd6                            # xor esi, edx
    .byte 0x69,0xd6,0x93,0x01,0x00,0x01        # imul edx, esi, 16777619
    .byte 0x45,0x0f,0xb7,0x08                  # movzx r9d, word ptr [r8]
    .byte 0x49,0x83,0xc0,0x02                  # add r8, 2
    .byte 0x66,0x45,0x85,0xc9                  # test r9w, r9w
    jne .LBB30_71
.LBB30_72:                              .byte 0x41,0x89,0xd0                       # mov r8d, edx
    .byte 0x45,0x21,0xe0                       # and r8d, r12d
    .byte 0x44,0x89,0xc2                       # mov edx, r8d
    .byte 0xff,0xc2                            # inc edx
    .byte 0x43,0x83,0x3c,0x86,0xff             # cmp dword ptr [r14 + 4*r8], -1
    jne .LBB30_72
    .byte 0x43,0x89,0x0c,0x86                  # mov dword ptr [r14 + 4*r8], ecx
    .byte 0x48,0x8b,0x74,0x24,0x70             # mov rsi, qword ptr [rsp + 112]
    jmp .LBB30_65
.LBB30_96:
    .byte 0x31,0xc0                            # xor eax, eax
    jmp .LBB30_97
.LBB30_75:
    .byte 0x4c,0x89,0xfb                       # mov rbx, r15
    .byte 0x8b,0x44,0x24,0x54                  # mov eax, dword ptr [rsp + 84]
    .byte 0x48,0x8d,0x8f,0x0a,0x02,0x00,0x00   # lea rcx, [rdi + 522]
    .byte 0x48,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], rcx
    .byte 0x48,0xc7,0x44,0x24,0x68,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 104], 0
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x89,0x7c,0x24,0x38             # mov qword ptr [rsp + 56], rdi
    .byte 0x4c,0x89,0x6c,0x24,0x58             # mov qword ptr [rsp + 88], r13
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    jmp .LBB30_79
.LBB30_76:
    .byte 0x48,0x8b,0x7c,0x24,0x38             # mov rdi, qword ptr [rsp + 56]
    .byte 0x4c,0x8b,0x6c,0x24,0x58             # mov r13, qword ptr [rsp + 88]
.LBB30_77:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
.LBB30_78:
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x81,0x44,0x24,0x48,0x58,0x04,0x00,0x00 # add qword ptr [rsp + 72], 1112
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    je .LBB30_95
.LBB30_79:  # loop
    .byte 0x49,0x69,0xef,0x58,0x04,0x00,0x00   # imul rbp, r15, 1112
    .byte 0x80,0xbc,0x2f,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdi + rbp + 1040], 0
    jne .LBB30_78
    .byte 0x48,0x01,0xfd                       # add rbp, rdi
    .byte 0x0f,0xb7,0x8d,0x08,0x02,0x00,0x00   # movzx ecx, word ptr [rbp + 520]
    .byte 0xbf,0xc5,0x9d,0x1c,0x81             # mov edi, -2128831035
    .byte 0x66,0x85,0xc9                       # test cx, cx
    je .LBB30_83
    .byte 0x48,0x8b,0x44,0x24,0x48             # mov rax, qword ptr [rsp + 72]
.LBB30_82:                              .byte 0x44,0x8d,0x41,0xbf                  # lea r8d, [rcx - 65]
    .byte 0x89,0xca                            # mov edx, ecx
    .byte 0x83,0xca,0x20                       # or edx, 32
    .byte 0x66,0x41,0x83,0xf8,0x1a             # cmp r8w, 26
    .byte 0x0f,0x43,0xd1                       # cmovae edx, ecx
    .byte 0x0f,0xb6,0xca                       # movzx ecx, dl
    .byte 0x31,0xf9                            # xor ecx, edi
    .byte 0x69,0xc9,0x93,0x01,0x00,0x01        # imul ecx, ecx, 16777619
    .byte 0x0f,0xb6,0xd6                       # movzx edx, dh
    .byte 0x31,0xca                            # xor edx, ecx
    .byte 0x69,0xfa,0x93,0x01,0x00,0x01        # imul edi, edx, 16777619
    .byte 0x0f,0xb7,0x08                       # movzx ecx, word ptr [rax]
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x66,0x85,0xc9                       # test cx, cx
    jne .LBB30_82
.LBB30_83:
    .byte 0x45,0x85,0xed                       # test r13d, r13d
    jle .LBB30_94
    # kill: def $r13d killed $r13d killed $r13
    jmp .LBB30_86
.LBB30_85:
    .byte 0xff,0xc7                            # inc edi
    .byte 0x41,0xff,0xcd                       # dec r13d
    je .LBB30_76
.LBB30_86:                              .byte 0x44,0x21,0xe7                       # and edi, r12d
    .byte 0x49,0x63,0x04,0xbe                  # movsxd rax, dword ptr [r14 + 4*rdi]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    js .LBB30_76
    .byte 0x48,0x69,0xf0,0x58,0x04,0x00,0x00   # imul rsi, rax, 1112
    .byte 0x48,0x8d,0x0c,0x33                  # lea rcx, [rbx + rsi]
    .byte 0x48,0x81,0xc1,0x08,0x02,0x00,0x00   # add rcx, 520
    .byte 0x48,0x8d,0x95,0x08,0x02,0x00,0x00   # lea rdx, [rbp + 520]
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB30_85
    .byte 0x48,0x01,0xde                       # add rsi, rbx
    .byte 0x48,0x8b,0x86,0x18,0x04,0x00,0x00   # mov rax, qword ptr [rsi + 1048]
    .byte 0x48,0x3b,0x85,0x18,0x04,0x00,0x00   # cmp rax, qword ptr [rbp + 1048]
    jne .LBB30_85
    .byte 0x48,0x8d,0x8e,0x20,0x04,0x00,0x00   # lea rcx, [rsi + 1056]
    .byte 0x48,0x8d,0x95,0x20,0x04,0x00,0x00   # lea rdx, [rbp + 1056]
    .byte 0xff,0x15 ; .long __imp_CompareFileTime-.-4 # call qword ptr [rip + __imp_CompareFileTime]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB30_85
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x39,0x86,0x4c,0x04,0x00,0x00        # cmp dword ptr [rsi + 1100], eax
    jne .LBB30_85
    .byte 0x8b,0x44,0x24,0x64                  # mov eax, dword ptr [rsp + 100]
    .byte 0x39,0x86,0x50,0x04,0x00,0x00        # cmp dword ptr [rsi + 1104], eax
    jne .LBB30_85
    .byte 0x48,0x8b,0x86,0x40,0x04,0x00,0x00   # mov rax, qword ptr [rsi + 1088]
    .byte 0x48,0x89,0x85,0x40,0x04,0x00,0x00   # mov qword ptr [rbp + 1088], rax
    .byte 0x48,0xc7,0x86,0x40,0x04,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 1088], 0
    .byte 0x8b,0x86,0x28,0x04,0x00,0x00        # mov eax, dword ptr [rsi + 1064]
    .byte 0x89,0x85,0x28,0x04,0x00,0x00        # mov dword ptr [rbp + 1064], eax
    .byte 0x8b,0x86,0x2c,0x04,0x00,0x00        # mov eax, dword ptr [rsi + 1068]
    .byte 0x89,0x85,0x2c,0x04,0x00,0x00        # mov dword ptr [rbp + 1068], eax
    .byte 0x8b,0x86,0x4c,0x04,0x00,0x00        # mov eax, dword ptr [rsi + 1100]
    .byte 0x89,0x85,0x4c,0x04,0x00,0x00        # mov dword ptr [rbp + 1100], eax
    .byte 0x8b,0x86,0x50,0x04,0x00,0x00        # mov eax, dword ptr [rsi + 1104]
    .byte 0x89,0x85,0x50,0x04,0x00,0x00        # mov dword ptr [rbp + 1104], eax
    .byte 0xc7,0x85,0x48,0x04,0x00,0x00,0x02,0x00,0x00,0x00 # mov dword ptr [rbp + 1096], 2
    .byte 0xc6,0x85,0x54,0x04,0x00,0x00,0x01   # mov byte ptr [rbp + 1108], 1
    .byte 0x48,0x8b,0x85,0x40,0x04,0x00,0x00   # mov rax, qword ptr [rbp + 1088]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x48,0x8b,0x7c,0x24,0x38             # mov rdi, qword ptr [rsp + 56]
    .byte 0x4c,0x8b,0x6c,0x24,0x58             # mov r13, qword ptr [rsp + 88]
    je .LBB30_77
    .byte 0x48,0x63,0x48,0x08                  # movsxd rcx, dword ptr [rax + 8]
    .byte 0x48,0x63,0x40,0x04                  # movsxd rax, dword ptr [rax + 4]
    .byte 0x48,0x0f,0xaf,0xc1                  # imul rax, rcx
    .byte 0x48,0x01,0x44,0x24,0x68             # add qword ptr [rsp + 104], rax
    jmp .LBB30_77
.LBB30_94:
    .byte 0x48,0x8b,0x7c,0x24,0x38             # mov rdi, qword ptr [rsp + 56]
    jmp .LBB30_77
.LBB30_95:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x44,0x8b,0x64,0x24,0x54             # mov r12d, dword ptr [rsp + 84]
    .byte 0x49,0x89,0xdf                       # mov r15, rbx
    .byte 0x48,0x8b,0x74,0x24,0x70             # mov rsi, qword ptr [rsp + 112]
    .byte 0x48,0x8b,0x44,0x24,0x68             # mov rax, qword ptr [rsp + 104]
.LBB30_97:
    .byte 0x48,0x89,0x3d ; .long g_app+1176-.-4 # mov qword ptr [rip + g_app+1176 (all_items)], rdi
    .byte 0x44,0x89,0x25 ; .long g_app+1184-.-4 # mov dword ptr [rip + g_app+1184 (all_count)], r12d
    .byte 0x48,0x89,0x05 ; .long g_app+15088-.-4 # mov qword ptr [rip + g_app+15088 (thumb_mem_bytes)], rax
    .byte 0xc7,0x05 ; .long g_app+1200-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+1200 (vis_count)], 0
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_99
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB30_99:
    .byte 0x85,0xf6                            # test esi, esi
    jle .LBB30_102
    .byte 0x48,0x69,0xf6,0x58,0x04,0x00,0x00   # imul rsi, rsi, 1112
    .byte 0x31,0xff                            # xor edi, edi
.LBB30_101:  # inner loop
    .byte 0x49,0x8b,0x8c,0x3f,0x40,0x04,0x00,0x00 # mov rcx, qword ptr [r15 + rdi + 1088]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x81,0xc7,0x58,0x04,0x00,0x00   # add rdi, 1112
    .byte 0x48,0x39,0xfe                       # cmp rsi, rdi
    jne .LBB30_101
.LBB30_102:
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_104
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB30_104:
    .byte 0x8b,0x3d ; .long g_app+15104-.-4    # mov edi, dword ptr [rip + g_app+15104 (retired_count)]
    .byte 0x85,0xff                            # test edi, edi
    jle .LBB30_125
    .byte 0x48,0x8b,0x35 ; .long g_app+15096-.-4 # mov rsi, qword ptr [rip + g_app+15096 (retired_thumbs)]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x05 ; .long g_app+15096-.-4 # movups xmmword ptr [rip + g_app+15096 (retired_thumbs)], xmm0
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_107
.LBB30_106:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB30_107:
    .byte 0x85,0xff                            # test edi, edi
    je .LBB30_110
    .byte 0x89,0xff                            # mov edi, edi
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB30_109:  # inner loop
    .byte 0x48,0x8b,0x0c,0xde                  # mov rcx, qword ptr [rsi + 8*rbx]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x39,0xdf                       # cmp rdi, rbx
    jne .LBB30_109
.LBB30_110:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0xe8 ; .long apply_filter_and_sort-.-4 # call apply_filter_and_sort
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0x83,0xbc,0x24,0xe0,0x06,0x00,0x00,0x00 # cmp word ptr [rsp + 1760], 0
    je .LBB30_113
    .byte 0x48,0x8d,0x8c,0x24,0xe0,0x06,0x00,0x00 # lea rcx, [rsp + 1760]
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x66,0x83,0xbc,0x24,0x80,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 128], 0
    je .LBB30_126
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
.LBB30_113:
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jle .LBB30_146
.LBB30_114:
    .byte 0xbe,0xff,0xff,0xff,0xff             # mov esi, -1
    .byte 0x0f,0xb7,0x84,0x24,0x80,0x00,0x00,0x00 # movzx eax, word ptr [rsp + 128]
    .byte 0x31,0xdb                            # xor ebx, ebx
    .byte 0x4c,0x8d,0xb4,0x24,0x80,0x00,0x00,0x00 # lea r14, [rsp + 128]
    jmp .LBB30_118
.LBB30_115:
    .byte 0x89,0xdd                            # mov ebp, ebx
.LBB30_116:
    .byte 0x85,0xf6                            # test esi, esi
    .byte 0x0f,0x49,0xee                       # cmovns ebp, esi
    .byte 0x41,0x80,0xbf,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r15 + 1040], 0
    .byte 0x0f,0x44,0xf5                       # cmove esi, ebp
    .byte 0x31,0xc0                            # xor eax, eax
.LBB30_117:
    .byte 0x48,0xff,0xc3                       # inc rbx
    .byte 0x48,0x63,0x0d ; .long g_app+1200-.-4 # movsxd rcx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x39,0xcb                       # cmp rbx, rcx
    jge .LBB30_128
.LBB30_118:  # inner loop
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x0c,0x99                  # movsxd rcx, dword ptr [rcx + 4*rbx]
    .byte 0x4c,0x69,0xf9,0x58,0x04,0x00,0x00   # imul r15, rcx, 1112
    .byte 0x4c,0x03,0x3d ; .long g_app+1176-.-4 # add r15, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    je .LBB30_115
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB30_127
    .byte 0x89,0xdd                            # mov ebp, ebx
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB30_124
    .byte 0x66,0x83,0x3f,0x00                  # cmp word ptr [rdi], 0
    je .LBB30_124
    .byte 0x41,0x80,0xbf,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r15 + 1040], 0
    jne .LBB30_124
    .byte 0x49,0x8d,0x8f,0x08,0x02,0x00,0x00   # lea rcx, [r15 + 520]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB30_145
.LBB30_124:
    .byte 0x0f,0xb7,0x84,0x24,0x80,0x00,0x00,0x00 # movzx eax, word ptr [rsp + 128]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jne .LBB30_117
    jmp .LBB30_116
.LBB30_125:
    .byte 0x31,0xf6                            # xor esi, esi
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    je .LBB30_106
    jmp .LBB30_107
.LBB30_126:
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x83,0x3d ; .long g_app+1200-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1200 (vis_count)], 0
    jg .LBB30_114
    jmp .LBB30_146
.LBB30_127:
    .byte 0x89,0xde                            # mov esi, ebx
.LBB30_128:
    .byte 0x85,0xf6                            # test esi, esi
    js .LBB30_146
.LBB30_129:
    .byte 0x89,0x35 ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], esi
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xc6,0x04,0x08,0x01                  # mov byte ptr [rax + rcx], 1
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0xe8 ; .long ensure_vis_item_visible-.-4 # call ensure_vis_item_visible
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x89,0xf7                            # mov edi, esi
    .byte 0x83,0xef,0x18                       # sub edi, 24
    .byte 0x0f,0x42,0xf8                       # cmovb edi, eax
    .byte 0x8d,0x46,0x28                       # lea eax, [rsi + 40]
    .byte 0x8b,0x0d ; .long g_app+1200-.-4     # mov ecx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x8d,0x59,0xff                       # lea ebx, [rcx - 1]
    .byte 0x39,0xc8                            # cmp eax, ecx
    .byte 0x0f,0x4c,0xd8                       # cmovl ebx, eax
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_130
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB30_141
    .byte 0x8d,0x48,0xff                       # lea ecx, [rax - 1]
    .byte 0x39,0xc7                            # cmp edi, eax
    .byte 0x0f,0x43,0xf9                       # cmovae edi, ecx
    .byte 0x39,0xfb                            # cmp ebx, edi
    .byte 0x0f,0x4e,0xdf                       # cmovle ebx, edi
    .byte 0x39,0xc3                            # cmp ebx, eax
    .byte 0x0f,0x43,0xd9                       # cmovae ebx, ecx
    .byte 0x8b,0x05 ; .long g_app+15072-.-4    # mov eax, dword ptr [rip + g_app+15072 (vis_first_hint)]
    .byte 0x39,0xf8                            # cmp eax, edi
    jne .LBB30_140
    .byte 0x8b,0x05 ; .long g_app+15076-.-4    # mov eax, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0x39,0xd8                            # cmp eax, ebx
    je .LBB30_143
.LBB30_140:
    .byte 0x89,0x3d ; .long g_app+15072-.-4    # mov dword ptr [rip + g_app+15072 (vis_first_hint)], edi
    .byte 0x89,0x1d ; .long g_app+15076-.-4    # mov dword ptr [rip + g_app+15076 (vis_last_hint)], ebx
    .byte 0xff,0xc3                            # inc ebx
    .byte 0x89,0x1d ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], ebx
    .byte 0xff,0xcf                            # dec edi
    jmp .LBB30_142
.LBB30_130:
    .byte 0x80,0x7c,0x24,0x37,0x00             # cmp byte ptr [rsp + 55], 0
    je .LBB30_131
.LBB30_144:
    .byte 0x89,0xf1                            # mov ecx, esi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long load_preview_for_vis_index-.-4 # call load_preview_for_vis_index
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_132
    jmp .LBB30_147
.LBB30_141:
    .byte 0xc7,0x05 ; .long g_app+15072-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15076-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15076 (vis_last_hint)], 0
    .byte 0xc7,0x05 ; .long g_app+15080-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15080 (ring_down)], 0
    .byte 0xbf,0xff,0xff,0xff,0xff             # mov edi, -1
.LBB30_142:
    .byte 0x89,0x3d ; .long g_app+15084-.-4    # mov dword ptr [rip + g_app+15084 (ring_up)], edi
.LBB30_143:
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x80,0x7c,0x24,0x37,0x00             # cmp byte ptr [rsp + 55], 0
    jne .LBB30_144
.LBB30_131:
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB30_132
.LBB30_147:
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
    .byte 0x80,0x3d ; .long g_app+1169-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+1169 (tree_user_nav)], 0
    je .LBB30_133
    jmp .LBB30_134
.LBB30_145:
    .byte 0x89,0xee                            # mov esi, ebp
    .byte 0x85,0xf6                            # test esi, esi
    jns .LBB30_129
.LBB30_146:
    .byte 0x48,0x8d,0x0d ; .long g_app+1224-.-4 # lea rcx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    je .LBB30_147
.LBB30_132:
    .byte 0x80,0x3d ; .long g_app+1169-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_app+1169 (tree_user_nav)], 0
    jne .LBB30_134
.LBB30_133:
    .byte 0x48,0x8d,0x8c,0x24,0xe8,0x08,0x00,0x00 # lea rcx, [rsp + 2280]
    .byte 0xe8 ; .long tree_sync_to_folder-.-4 # call tree_sync_to_folder
.LBB30_134:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
.LBB30_135:
    .byte 0x48,0x8b,0x84,0x24,0xf0,0x0a,0x00,0x00 # mov rax, qword ptr [rsp + 2800]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB30_148
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xf8,0x0a,0x00,0x00   # add rsp, 2808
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
.LBB30_148:
    .byte 0x48,0x8b,0x8c,0x24,0xf0,0x0a,0x00,0x00 # mov rcx, qword ptr [rsp + 2800]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tree_ensure_sel_visible
    .def tree_ensure_sel_visible; .scl 3; .type 32; .endef
    .p2align 2
tree_ensure_sel_visible:
    .seh_proc tree_ensure_sel_visible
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
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB31_6
    .byte 0x41,0xb8,0x09,0x00,0x00,0x00        # mov r8d, 9
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB31_6
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x14,0x11,0x00,0x00             # mov edx, 4372
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x06,0x00,0x00,0x00        # mov r8d, 6
    .byte 0xba,0x14,0x01,0x00,0x00             # mov edx, 276
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x89,0x74,0x24,0x30             # mov qword ptr [rsp + 48], rsi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x04,0x11,0x00,0x00             # mov edx, 4356
    .byte 0xff,0xd7                            # call rdi
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB31_6
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB31_6
    .byte 0x8b,0x44,0x24,0x38                  # mov eax, dword ptr [rsp + 56]
    .byte 0x3b,0x44,0x24,0x28                  # cmp eax, dword ptr [rsp + 40]
    jle .LBB31_6
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x14,0x11,0x00,0x00             # mov edx, 4372
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB31_6:
    .byte 0x48,0x8b,0x44,0x24,0x40             # mov rax, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB31_8
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x48                  # add rsp, 72
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB31_8:
    .byte 0x48,0x8b,0x4c,0x24,0x40             # mov rcx, qword ptr [rsp + 64]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# install_handoff_preview(img_owned, path, vis_idx)
    .def install_handoff_preview; .scl 3; .type 32; .endef
    .p2align 2
install_handoff_preview:
    .seh_proc install_handoff_preview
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
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB32_12
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB32_12
    .byte 0x44,0x89,0xc3                       # mov ebx, r8d
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x80,0x3d ; .long g_app+15168-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+15168 (prev_cs_ready)], 1
    jne .LBB32_4
    .byte 0x4c,0x8d,0x35 ; .long g_app+15120-.-4 # lea r14, [rip + g_app+15120 (prev_cs)]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x05 ; .long g_app+15188-.-4    # inc dword ptr [rip + g_app+15188 (prev_gen)]
    .byte 0xc6,0x05 ; .long g_app+15192-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+15192 (prev_pending)], 0
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB32_4:
    .byte 0xc7,0x05 ; .long g_app+2264-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+2264 (frame_idx)], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long is_multiframe_ext-.-4   # call is_multiframe_ext
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB32_6
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
.LBB32_6:
    .byte 0x89,0x05 ; .long g_app+2268-.-4     # mov dword ptr [rip + g_app+2268 (frame_cnt)], eax
    .byte 0x85,0xdb                            # test ebx, ebx
    js .LBB32_9
    .byte 0x3b,0x1d ; .long g_app+1200-.-4     # cmp ebx, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB32_9
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x89,0xda                            # mov edx, ebx
    .byte 0x48,0x63,0x0c,0x91                  # movsxd rcx, dword ptr [rcx + 4*rdx]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x44,0x8b,0x07                       # mov r8d, dword ptr [rdi]
    .byte 0x44,0x89,0x84,0x08,0x28,0x04,0x00,0x00 # mov dword ptr [rax + rcx + 1064], r8d
    .byte 0x8b,0x57,0x04                       # mov edx, dword ptr [rdi + 4]
    .byte 0x89,0x94,0x08,0x2c,0x04,0x00,0x00   # mov dword ptr [rax + rcx + 1068], edx
.LBB32_9:
    .byte 0x48,0x8d,0x1d ; .long g_app+1224-.-4 # lea rbx, [rip + g_app+1224 (session)]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .byte 0xe8 ; .long xsession_init_take-.-4  # call xsession_init_take
    .byte 0xe8 ; .long refresh_preview_session-.-4 # call refresh_preview_session
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB32_11
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB32_11
    .byte 0x48,0x8b,0x0d ; .long g_app+120-.-4 # mov rcx, qword ptr [rip + g_app+120 (mirror_fs)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xe9 ; .long xui_fullscreen_mirror_show-.-4 # jmp xui_fullscreen_mirror_show
.LBB32_12:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xe9 ; .long ximg_free-.-4           # jmp ximg_free
.LBB32_11:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# ensure_selected_image
    .def ensure_selected_image; .scl 3; .type 32; .endef
    .p2align 2
ensure_selected_image:
    .seh_proc ensure_selected_image
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x8b,0x35 ; .long g_app+1204-.-4     # mov esi, dword ptr [rip + g_app+1204 (selected_vis)]
    .byte 0x85,0xf6                            # test esi, esi
    js .LBB33_4
    .byte 0x3b,0x35 ; .long g_app+1200-.-4     # cmp esi, dword ptr [rip + g_app+1200 (vis_count)]
    jge .LBB33_4
    .byte 0x48,0x8b,0x3d ; .long g_app+1176-.-4 # mov rdi, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0xb0                  # movsxd rax, dword ptr [rax + 4*rsi]
    .byte 0x48,0x69,0xc0,0x58,0x04,0x00,0x00   # imul rax, rax, 1112
    .byte 0x80,0xbc,0x07,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [rdi + rax + 1040], 0
    jne .LBB33_3
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x80,0x3c,0x31,0x01                  # cmp byte ptr [rcx + rsi], 1
    jne .LBB33_3
    .byte 0x48,0x01,0xc7                       # add rdi, rax
    .byte 0x48,0x83,0x3d ; .long g_app+1224-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1224 (session)], 0
    je .LBB33_9
    .byte 0x48,0x8d,0x0d ; .long g_app+1724-.-4 # lea rcx, [rip + g_app+1724]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB33_12
.LBB33_9:
    .byte 0x48,0x8b,0x0d ; .long g_app-.-4     # mov rcx, qword ptr [rip + g_app]
    .byte 0x48,0x8d,0x15 ; .long g_app+1224-.-4 # lea rdx, [rip + g_app+1224 (session)]
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB33_3
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB33_3
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0x89,0xf0                       # mov r8d, esi
    .byte 0xe8 ; .long install_handoff_preview-.-4 # call install_handoff_preview
.LBB33_12:
    .byte 0xb0,0x01                            # mov al, 1
    jmp .LBB33_5
.LBB33_4:
    .byte 0x48,0x83,0x3d ; .long g_app+1224-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+1224 (session)], 0
    .byte 0x0f,0x95,0xc0                       # setne al
    jmp .LBB33_5
.LBB33_3:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB33_5:
    # kill: def $al killed $al killed $eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# apply_filter_and_sort
    .def apply_filter_and_sort; .scl 3; .type 32; .endef
    .p2align 2
apply_filter_and_sort:
    .seh_proc apply_filter_and_sort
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
    .byte 0x48,0x81,0xec,0x30,0x01,0x00,0x00   # sub rsp, 304
    .seh_stackalloc 304
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x01,0x00,0x00 # mov qword ptr [rsp + 296], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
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
    .byte 0x0f,0x29,0x44,0x24,0x70             # movaps xmmword ptr [rsp + 112], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x20             # movaps xmmword ptr [rsp + 32], xmm0
    .byte 0x48,0x8b,0x0d ; .long g_app+24-.-4  # mov rcx, qword ptr [rip + g_app+24 (filter_edit)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB34_2
    .byte 0x48,0x8d,0x54,0x24,0x20             # lea rdx, [rsp + 32]
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
.LBB34_2:
    .byte 0x48,0x8b,0x0d ; .long g_app+32-.-4  # mov rcx, qword ptr [rip + g_app+32 (chk_tagged)]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB34_3
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x83,0xf8,0x02                  # cmp rax, 2
    .byte 0x0f,0x94,0xc3                       # sete bl
    jmp .LBB34_5
.LBB34_3:
    .byte 0x31,0xdb                            # xor ebx, ebx
.LBB34_5:
    .byte 0x48,0x8b,0x0d ; .long g_app+40-.-4  # mov rcx, qword ptr [rip + g_app+40 (cmb_rating)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB34_7
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0xba,0x47,0x01,0x00,0x00             # mov edx, 327
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x4f,0xf8                       # cmovg edi, eax
.LBB34_7:
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB34_9
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB34_9:
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x0d ; .long g_app+1208-.-4 # mov rcx, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x8b,0x05 ; .long g_app+1184-.-4     # mov eax, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0x05 ; .long g_app+1192-.-4 # mov qword ptr [rip + g_app+1192 (vis_indices)], rax
    .byte 0x8b,0x05 ; .long g_app+1184-.-4     # mov eax, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x48,0x63,0xc8                       # movsxd rcx, eax
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0x05 ; .long g_app+1208-.-4 # mov qword ptr [rip + g_app+1208 (selected_flags)], rax
    .byte 0xc7,0x05 ; .long g_app+1200-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+1200 (vis_count)], 0
    .byte 0x83,0x3d ; .long g_app+1184-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_app+1184 (all_count)], 0
    jle .LBB34_10
    .byte 0x41,0xbe,0x34,0x04,0x00,0x00        # mov r14d, 1076
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x48,0x8d,0x74,0x24,0x20             # lea rsi, [rsp + 32]
    .byte 0x4c,0x8b,0x25 ; .long __imp_StrStrIW-.-4 # mov r12, qword ptr [rip + __imp_StrStrIW]
    jmp .LBB34_13
.LBB34_20:
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x0d ; .long g_app+1200-.-4 # movsxd rcx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x8d,0x51,0x01                       # lea edx, [rcx + 1]
    .byte 0x89,0x15 ; .long g_app+1200-.-4     # mov dword ptr [rip + g_app+1200 (vis_count)], edx
    .byte 0x44,0x89,0x3c,0x88                  # mov dword ptr [rax + 4*rcx], r15d
.LBB34_21:
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x05 ; .long g_app+1184-.-4 # movsxd rax, dword ptr [rip + g_app+1184 (all_count)]
    .byte 0x49,0x81,0xc6,0x58,0x04,0x00,0x00   # add r14, 1112
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jge .LBB34_22
.LBB34_13:  # inner loop
    .byte 0x4c,0x8b,0x2d ; .long g_app+1176-.-4 # mov r13, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x66,0x83,0x7c,0x24,0x20,0x00        # cmp word ptr [rsp + 32], 0
    je .LBB34_15
    .byte 0x4b,0x8d,0x0c,0x2e                  # lea rcx, [r14 + r13]
    .byte 0x48,0x81,0xc1,0xd4,0xfd,0xff,0xff   # add rcx, -556
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB34_21
.LBB34_15:
    .byte 0x43,0x80,0x7c,0x35,0xdc,0x00        # cmp byte ptr [r13 + r14 - 36], 0
    jne .LBB34_20
    .byte 0x84,0xdb                            # test bl, bl
    je .LBB34_18
    .byte 0x43,0x80,0x7c,0x35,0xfc,0x01        # cmp byte ptr [r13 + r14 - 4], 1
    jne .LBB34_21
.LBB34_18:
    .byte 0x85,0xff                            # test edi, edi
    je .LBB34_20
    .byte 0x43,0x39,0x7c,0x35,0x00             # cmp dword ptr [r13 + r14], edi
    jge .LBB34_20
    jmp .LBB34_21
.LBB34_22:
    .byte 0x48,0x63,0x15 ; .long g_app+1200-.-4 # movsxd rdx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x83,0xfa,0x01                  # cmp rdx, 1
    jle .LBB34_24
    .byte 0x48,0x8b,0x0d ; .long g_app+1192-.-4 # mov rcx, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4c,0x8d,0x0d ; .long cmp_browser_idx-.-4 # lea r9, [rip + cmp_browser_idx]
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0xe8 ; .long qsort-.-4               # call qsort
    .byte 0x8b,0x15 ; .long g_app+1200-.-4     # mov edx, dword ptr [rip + g_app+1200 (vis_count)]
.LBB34_24:
    .byte 0xc7,0x05 ; .long g_app+1204-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+1204 (selected_vis)], -1
    .byte 0x85,0xd2                            # test edx, edx
    jle .LBB34_11
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x48,0x8d,0x35 ; .long g_app+1724-.-4 # lea rsi, [rip + g_app+1724]
.LBB34_26:  # inner loop
    .byte 0x48,0x8b,0x05 ; .long g_app+1192-.-4 # mov rax, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x48,0x63,0x04,0xb8                  # movsxd rax, dword ptr [rax + 4*rdi]
    .byte 0x48,0x69,0xc8,0x58,0x04,0x00,0x00   # imul rcx, rax, 1112
    .byte 0x48,0x03,0x0d ; .long g_app+1176-.-4 # add rcx, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB34_27
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x48,0x63,0x05 ; .long g_app+1200-.-4 # movsxd rax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x39,0xc7                       # cmp rdi, rax
    jl .LBB34_26
    jmp .LBB34_29
.LBB34_10:
    .byte 0xc7,0x05 ; .long g_app+1204-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+1204 (selected_vis)], -1
.LBB34_11:
    .byte 0xc7,0x05 ; .long g_app+1216-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+1216 (scroll_y)], 0
    .byte 0xc7,0x05 ; .long g_app+15072-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], 0
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB34_30
.LBB34_27:
    .byte 0x89,0x3d ; .long g_app+1204-.-4     # mov dword ptr [rip + g_app+1204 (selected_vis)], edi
    .byte 0x48,0x8b,0x05 ; .long g_app+1208-.-4 # mov rax, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0xc6,0x04,0x38,0x01                  # mov byte ptr [rax + rdi], 1
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
.LBB34_29:
    .byte 0xc7,0x05 ; .long g_app+1216-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+1216 (scroll_y)], 0
    .byte 0xc7,0x05 ; .long g_app+15072-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov dword ptr [rip + g_app+15072 (vis_first_hint)], 0
    .byte 0x83,0xf8,0x30                       # cmp eax, 48
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0x0f,0x4c,0xd0                       # cmovl edx, eax
    .byte 0xff,0xca                            # dec edx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x4f,0xca                       # cmovg ecx, edx
.LBB34_30:
    .byte 0x89,0x0d ; .long g_app+15076-.-4    # mov dword ptr [rip + g_app+15076 (vis_last_hint)], ecx
    .byte 0x8b,0x05 ; .long g_app+15076-.-4    # mov eax, dword ptr [rip + g_app+15076 (vis_last_hint)]
    .byte 0xff,0xc0                            # inc eax
    .byte 0x89,0x05 ; .long g_app+15080-.-4    # mov dword ptr [rip + g_app+15080 (ring_down)], eax
    .byte 0xc7,0x05 ; .long g_app+15084-.-8 ; .byte 0xff,0xff,0xff,0xff # mov dword ptr [rip + g_app+15084 (ring_up)], -1
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB34_33
    .byte 0x48,0x8d,0x0d ; .long g_app+14896-.-4 # lea rcx, [rip + g_app+14896 (thumb_cs)]
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x80,0x3d ; .long g_app+14944-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_app+14944 (thumb_cs_ready)], 1
    jne .LBB34_33
    .byte 0x48,0x8d,0x0d ; .long g_app+14936-.-4 # lea rcx, [rip + g_app+14936 (thumb_cv)]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
.LBB34_33:
    .byte 0x48,0x8b,0x0d ; .long g_app+104-.-4 # mov rcx, qword ptr [rip + g_app+104 (thumb_grid)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    .byte 0xe8 ; .long update_status_bar-.-4   # call update_status_bar
    .byte 0x48,0x8b,0x84,0x24,0x28,0x01,0x00,0x00 # mov rax, qword ptr [rsp + 296]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB34_35
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x30,0x01,0x00,0x00   # add rsp, 304
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5d                            # pop r13
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB34_35:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x01,0x00,0x00 # mov rcx, qword ptr [rsp + 296]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tree_sync_to_folder(folder)
    .def tree_sync_to_folder; .scl 3; .type 32; .endef
    .p2align 2
tree_sync_to_folder:
    .seh_proc tree_sync_to_folder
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
    .byte 0x48,0x81,0xec,0x48,0x09,0x00,0x00   # sub rsp, 2376
    .seh_stackalloc 2376
    .byte 0x0f,0x29,0xb4,0x24,0x30,0x09,0x00,0x00 # movaps xmmword ptr [rsp + 2352], xmm6
    .seh_savexmm xmm6, 2352
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x28,0x09,0x00,0x00 # mov qword ptr [rsp + 2344], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB35_52
    .byte 0x48,0x83,0x3d ; .long g_app+80-.-5 ; .byte 0x00 # cmp qword ptr [rip + g_app+80 (tree)], 0
    je .LBB35_52
    .byte 0x66,0x83,0x39,0x00                  # cmp word ptr [rcx], 0
    je .LBB35_52
    .byte 0x48,0x8d,0xb4,0x24,0x20,0x07,0x00,0x00 # lea rsi, [rsp + 1824]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x41,0xb8,0x04,0x01,0x00,0x00        # mov r8d, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xsettings_normalize_path-.-4 # call xsettings_normalize_path
    .byte 0x84,0xc0                            # test al, al
    je .LBB35_52
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x05,0x00,0x00 # lea rcx, [rsp + 1304]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x66,0x83,0x3d ; .long g_app+648-.-5 ; .byte 0x00 # cmp word ptr [rip + g_app+648 (tree_root)], 0
    je .LBB35_11
    .byte 0x48,0x8d,0x3d ; .long g_app+648-.-4 # lea rdi, [rip + g_app+648 (tree_root)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x07,0x00,0x00 # lea rcx, [rsp + 1824]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long _wcsnicmp-.-4           # call _wcsnicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB35_52
    .byte 0x0f,0xb7,0x84,0x74,0x20,0x07,0x00,0x00 # movzx eax, word ptr [rsp + 2*rsi + 1824]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB35_9
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB35_9
    .byte 0x48,0x8d,0x05 ; .long g_app-.-4     # lea rax, [rip + g_app]
    .byte 0x66,0x83,0xbc,0x70,0x86,0x02,0x00,0x00,0x5c # cmp word ptr [rax + 2*rsi + 646], 92
    jne .LBB35_52
.LBB35_9:
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_52
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8d,0x05 ; .long g_app+648-.-4 # lea r8, [rip + g_app+648 (tree_root)]
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x05,0x00,0x00 # lea rcx, [rsp + 1304]
    jmp .LBB35_15
.LBB35_11:
    .byte 0x0f,0xb7,0x84,0x24,0x20,0x07,0x00,0x00 # movzx eax, word ptr [rsp + 1824]
    .byte 0x0f,0xb7,0x8c,0x24,0x22,0x07,0x00,0x00 # movzx ecx, word ptr [rsp + 1826]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x66,0x83,0xf9,0x3a                  # cmp cx, 58
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x20,0xd0                       # and r8b, dl
    .byte 0x41,0x80,0xf8,0x01                  # cmp r8b, 1
    jne .LBB35_16
    .byte 0x8d,0x48,0x9f                       # lea ecx, [rax - 97]
    .byte 0x8d,0x50,0xe0                       # lea edx, [rax - 32]
    .byte 0x66,0x83,0xf9,0x1a                  # cmp cx, 26
    .byte 0x0f,0x43,0xd0                       # cmovae edx, eax
    .byte 0x66,0x89,0x94,0x24,0xc8,0x00,0x00,0x00 # mov word ptr [rsp + 200], dx
    .byte 0xc7,0x84,0x24,0xca,0x00,0x00,0x00,0x3a,0x00,0x5c,0x00 # mov dword ptr [rsp + 202], 6029370
    .byte 0x66,0xc7,0x84,0x24,0xce,0x00,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 206], 0
    .byte 0x48,0xc7,0x84,0x24,0xd0,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 208], 0
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea r8, [rsp + 200]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long tree_find_child_by_path-.-4 # call tree_find_child_by_path
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB35_14
    .byte 0x48,0x8d,0xb4,0x24,0xc8,0x00,0x00,0x00 # lea rsi, [rsp + 200]
    .byte 0x48,0x8d,0xbc,0x24,0xd0,0x02,0x00,0x00 # lea rdi, [rsp + 720]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long tree_format_drive_label-.-4 # call tree_format_drive_label
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0xc7,0xc2,0x00,0x00,0xff,0xff   # mov rdx, -65536
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long tree_add_dir-.-4        # call tree_add_dir
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_52
.LBB35_14:
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x8d,0x8c,0x24,0x18,0x05,0x00,0x00 # lea rcx, [rsp + 1304]
    .byte 0x4c,0x8d,0x84,0x24,0xc8,0x00,0x00,0x00 # lea r8, [rsp + 200]
.LBB35_15:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB35_25:
    .byte 0xc6,0x05 ; .long g_app+1168-.-5 ; .byte 0x01 # mov byte ptr [rip + g_app+1168 (tree_syncing)], 1
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x0b,0x00,0x00,0x00             # mov edx, 11
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x8d,0xbc,0x24,0x18,0x05,0x00,0x00 # lea rdi, [rsp + 1304]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x8d,0x1c,0x44                  # lea rbx, [rsp + 2*rax]
    .byte 0x48,0x81,0xc3,0x1e,0x07,0x00,0x00   # add rbx, 1822
.LBB35_26:  # inner loop
    .byte 0x0f,0xb7,0x43,0x02                  # movzx eax, word ptr [rbx + 2]
    .byte 0x48,0x83,0xc3,0x02                  # add rbx, 2
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB35_26
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB35_28
.LBB35_48:
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x09,0x00,0x00,0x00        # mov r8d, 9
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    je .LBB35_50
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb8,0x09,0x00,0x00,0x00        # mov r8d, 9
    .byte 0xba,0x0b,0x11,0x00,0x00             # mov edx, 4363
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x0b,0x00,0x00,0x00             # mov edx, 11
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0xe8 ; .long tree_ensure_sel_visible-.-4 # call tree_ensure_sel_visible
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xff,0x15 ; .long __imp_InvalidateRect-.-4 # call qword ptr [rip + __imp_InvalidateRect]
    jmp .LBB35_51
.LBB35_16:
    .byte 0x83,0xf0,0x5c                       # xor eax, 92
    .byte 0x83,0xf1,0x5c                       # xor ecx, 92
    .byte 0x66,0x09,0xc1                       # or cx, ax
    jne .LBB35_52
    .byte 0x48,0x8d,0x8c,0x24,0x24,0x07,0x00,0x00 # lea rcx, [rsp + 1828]
    .byte 0x66,0xba,0x5c,0x00                  # mov dx, 92
    .byte 0xe8 ; .long wcschr-.-4              # call wcschr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_52
    .byte 0x66,0x83,0x78,0x02,0x00             # cmp word ptr [rax + 2], 0
    je .LBB35_52
    .byte 0x48,0x83,0xc0,0x02                  # add rax, 2
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x66,0xba,0x5c,0x00                  # mov dx, 92
    .byte 0xe8 ; .long wcschr-.-4              # call wcschr
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_21
    .byte 0x48,0x29,0xf0                       # sub rax, rsi
    .byte 0x48,0xd1,0xf8                       # sar rax
    jmp .LBB35_22
.LBB35_28:
    .byte 0x48,0x8d,0x6c,0x24,0x78             # lea rbp, [rsp + 120]
    .byte 0x4c,0x8d,0xb4,0x24,0xd0,0x02,0x00,0x00 # lea r14, [rsp + 720]
    .byte 0x4c,0x8d,0xbc,0x24,0xc8,0x00,0x00,0x00 # lea r15, [rsp + 200]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    jmp .LBB35_30
.LBB35_47:
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    .byte 0xba,0x02,0x11,0x00,0x00             # mov edx, 4354
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xe6                       # mov rsi, r12
.LBB35_29:
    .byte 0x66,0x83,0x3b,0x00                  # cmp word ptr [rbx], 0
    je .LBB35_48
.LBB35_30:  # loop
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x66,0xba,0x5c,0x00                  # mov dx, 92
    .byte 0xe8 ; .long wcschr-.-4              # call wcschr
    .byte 0x49,0x89,0xc5                       # mov r13, rax
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4d,0x85,0xed                       # test r13, r13
    je .LBB35_33
    .byte 0x4d,0x89,0xec                       # mov r12, r13
    .byte 0x49,0x29,0xdc                       # sub r12, rbx
    .byte 0x49,0xd1,0xfc                       # sar r12
    .byte 0x49,0x81,0xfc,0x03,0x01,0x00,0x00   # cmp r12, 259
    .byte 0xb8,0x03,0x01,0x00,0x00             # mov eax, 259
    .byte 0x4c,0x0f,0x43,0xe0                  # cmovae r12, rax
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xe1                       # mov r9, r12
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x44,0x89,0xe0                       # mov eax, r12d
    .byte 0x66,0xc7,0x84,0x44,0xd0,0x02,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2*rax + 720], 0
    .byte 0x4c,0x89,0xeb                       # mov rbx, r13
.LBB35_32:                              .byte 0x66,0x83,0x7b,0x02,0x5c             # cmp word ptr [rbx + 2], 92
    .byte 0x48,0x8d,0x5b,0x02                  # lea rbx, [rbx + 2]
    je .LBB35_32
    .byte 0x66,0x83,0xbc,0x24,0xd0,0x02,0x00,0x00,0x00 # cmp word ptr [rsp + 720], 0
    jne .LBB35_35
    jmp .LBB35_29
.LBB35_33:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x8d,0x1c,0x43                  # lea rbx, [rbx + 2*rax]
    .byte 0x66,0x83,0xbc,0x24,0xd0,0x02,0x00,0x00,0x00 # cmp word ptr [rsp + 720], 0
    je .LBB35_29
.LBB35_35:
    .byte 0x66,0x83,0xbc,0x24,0x18,0x05,0x00,0x00,0x00 # cmp word ptr [rsp + 1304], 0
    je .LBB35_36
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_41
    .byte 0x0f,0xb7,0x84,0x44,0x16,0x05,0x00,0x00 # movzx eax, word ptr [rsp + 2*rax + 1302]
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB35_40
    .byte 0x83,0xf8,0x2f                       # cmp eax, 47
    jne .LBB35_41
.LBB35_40:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_f667551f-.-4 # lea r9, [rip + W_s_s_f667551f]
    jmp .LBB35_42
.LBB35_36:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB35_43
.LBB35_41:
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
.LBB35_42:
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB35_43:
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long tree_populate_children-.-4 # call tree_populate_children
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long tree_find_child_by_path-.-4 # call tree_find_child_by_path
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB35_47
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_GetFileAttributesW-.-4 # call qword ptr [rip + __imp_GetFileAttributesW]
    .byte 0x83,0xf8,0xff                       # cmp eax, -1
    je .LBB35_48
    .byte 0x83,0xe0,0x10                       # and eax, 16
    je .LBB35_48
    .byte 0x0f,0x29,0x74,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm6
    .byte 0x48,0xc7,0x44,0x24,0x60,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 96], 0
    .byte 0xc7,0x44,0x24,0x30,0x40,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 64
    .byte 0x48,0x89,0x74,0x24,0x38             # mov qword ptr [rsp + 56], rsi
    .byte 0xc7,0x44,0x24,0x5c,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 92], 1
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0xba,0x3f,0x11,0x00,0x00             # mov edx, 4415
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4c,0x8d,0x4c,0x24,0x30             # lea r9, [rsp + 48]
    .byte 0x4c,0x8b,0x2d ; .long __imp_SendMessageW-.-4 # mov r13, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x4c,0x8b,0x25 ; .long g_app+80-.-4  # mov r12, qword ptr [rip + g_app+80 (tree)]
    .byte 0x0f,0x11,0x75,0x40                  # movups xmmword ptr [rbp + 64], xmm6
    .byte 0x0f,0x11,0x75,0x30                  # movups xmmword ptr [rbp + 48], xmm6
    .byte 0x0f,0x11,0x75,0x20                  # movups xmmword ptr [rbp + 32], xmm6
    .byte 0x0f,0x11,0x75,0x10                  # movups xmmword ptr [rbp + 16], xmm6
    .byte 0x0f,0x11,0x75,0x00                  # movups xmmword ptr [rbp], xmm6
    .byte 0x48,0x89,0x74,0x24,0x68             # mov qword ptr [rsp + 104], rsi
    .byte 0x48,0xc7,0x44,0x24,0x70,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 112], -65534
    .byte 0xc7,0x44,0x24,0x78,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 120], 69
    .byte 0x4c,0x89,0xb4,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], r14
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x84,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rax
    .byte 0xc7,0x84,0x24,0xa4,0x00,0x00,0x00,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 164], 1
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4c,0x8d,0x4c,0x24,0x68             # lea r9, [rsp + 104]
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB35_47
    jmp .LBB35_48
.LBB35_50:
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x0b,0x00,0x00,0x00             # mov edx, 11
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0xe8 ; .long tree_ensure_sel_visible-.-4 # call tree_ensure_sel_visible
.LBB35_51:
    .byte 0xc6,0x05 ; .long g_app+1168-.-5 ; .byte 0x00 # mov byte ptr [rip + g_app+1168 (tree_syncing)], 0
.LBB35_52:
    .byte 0x48,0x8b,0x84,0x24,0x28,0x09,0x00,0x00 # mov rax, qword ptr [rsp + 2344]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB35_54
    .byte 0x0f,0x28,0xb4,0x24,0x30,0x09,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 2352]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x48,0x09,0x00,0x00   # add rsp, 2376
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
.LBB35_21:
    .byte 0x48,0x8d,0x8c,0x24,0x20,0x07,0x00,0x00 # lea rcx, [rsp + 1824]
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
.LBB35_22:
    .byte 0x48,0x3d,0x03,0x01,0x00,0x00        # cmp rax, 259
    .byte 0xbe,0x03,0x01,0x00,0x00             # mov esi, 259
    .byte 0x48,0x0f,0x42,0xf0                  # cmovb rsi, rax
    .byte 0x48,0x8d,0xbc,0x24,0x18,0x05,0x00,0x00 # lea rdi, [rsp + 1304]
    .byte 0x4c,0x8d,0x84,0x24,0x20,0x07,0x00,0x00 # lea r8, [rsp + 1824]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0x89,0xf1                       # mov r9, rsi
    .byte 0xe8 ; .long wcsncpy_s-.-4           # call wcsncpy_s
    .byte 0x89,0xf0                            # mov eax, esi
    .byte 0x66,0xc7,0x84,0x44,0x18,0x05,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 2*rax + 1304], 0
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long tree_find_child_by_path-.-4 # call tree_find_child_by_path
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB35_24
    .byte 0x48,0x8b,0x0d ; .long g_app+80-.-4  # mov rcx, qword ptr [rip + g_app+80 (tree)]
    .byte 0x4c,0x8d,0x84,0x24,0x18,0x05,0x00,0x00 # lea r8, [rsp + 1304]
    .byte 0x48,0xc7,0xc2,0x00,0x00,0xff,0xff   # mov rdx, -65536
    .byte 0x4d,0x89,0xc1                       # mov r9, r8
    .byte 0xe8 ; .long tree_add_dir-.-4        # call tree_add_dir
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB35_52
.LBB35_24:
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    jmp .LBB35_25
.LBB35_54:
    .byte 0x48,0x8b,0x8c,0x24,0x28,0x09,0x00,0x00 # mov rcx, qword ptr [rsp + 2344]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# collect_selected_files(out_list, fallback_all)
    .def collect_selected_files; .scl 3; .type 32; .endef
    .p2align 2
collect_selected_files:
    .seh_proc collect_selected_files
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
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x89,0xd3                            # mov ebx, edx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x8b,0x05 ; .long g_app+1200-.-4     # mov eax, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x0f,0x4d,0xc8                       # cmovge ecx, eax
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x63,0x15 ; .long g_app+1200-.-4 # movsxd rdx, dword ptr [rip + g_app+1200 (vis_count)]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    jle .LBB36_1
    .byte 0x4c,0x8b,0x0d ; .long g_app+1176-.-4 # mov r9, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x1d ; .long g_app+1192-.-4 # mov r11, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4c,0x8b,0x15 ; .long g_app+1208-.-4 # mov r10, qword ptr [rip + g_app+1208 (selected_flags)]
    .byte 0x49,0x89,0xd0                       # mov r8, rdx
    .byte 0x49,0xff,0xc8                       # dec r8
    je .LBB36_3
    .byte 0x41,0x89,0xd6                       # mov r14d, edx
    .byte 0x41,0x81,0xe6,0xfe,0xff,0xff,0x7f   # and r14d, 2147483646
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB36_12
.LBB36_18:
    .byte 0x48,0x83,0xc7,0x02                  # add rdi, 2
    .byte 0x49,0x39,0xfe                       # cmp r14, rdi
    je .LBB36_4
.LBB36_12:  # inner loop
    .byte 0x4d,0x63,0x3c,0xbb                  # movsxd r15, dword ptr [r11 + 4*rdi]
    .byte 0x4d,0x69,0xff,0x58,0x04,0x00,0x00   # imul r15, r15, 1112
    .byte 0x43,0x80,0xbc,0x39,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + r15 + 1040], 0
    jne .LBB36_15
    .byte 0x41,0x80,0x3c,0x3a,0x01             # cmp byte ptr [r10 + rdi], 1
    jne .LBB36_15
    .byte 0x4d,0x01,0xcf                       # add r15, r9
    .byte 0x4c,0x63,0xe1                       # movsxd r12, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x4e,0x89,0x3c,0xe0                  # mov qword ptr [rax + 8*r12], r15
.LBB36_15:
    .byte 0x4d,0x63,0x7c,0xbb,0x04             # movsxd r15, dword ptr [r11 + 4*rdi + 4]
    .byte 0x4d,0x69,0xff,0x58,0x04,0x00,0x00   # imul r15, r15, 1112
    .byte 0x43,0x80,0xbc,0x39,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + r15 + 1040], 0
    jne .LBB36_18
    .byte 0x41,0x80,0x7c,0x3a,0x01,0x01        # cmp byte ptr [r10 + rdi + 1], 1
    jne .LBB36_18
    .byte 0x4d,0x01,0xcf                       # add r15, r9
    .byte 0x4c,0x63,0xe1                       # movsxd r12, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x4e,0x89,0x3c,0xe0                  # mov qword ptr [rax + 8*r12], r15
    jmp .LBB36_18
.LBB36_4:
    .byte 0xf6,0xc2,0x01                       # test dl, 1
    jne .LBB36_5
    jmp .LBB36_8
.LBB36_1:
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB36_28
.LBB36_3:
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB36_5:
    .byte 0x4d,0x63,0x1c,0xbb                  # movsxd r11, dword ptr [r11 + 4*rdi]
    .byte 0x4d,0x69,0xdb,0x58,0x04,0x00,0x00   # imul r11, r11, 1112
    .byte 0x43,0x80,0xbc,0x19,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + r11 + 1040], 0
    jne .LBB36_8
    .byte 0x41,0x80,0x3c,0x3a,0x01             # cmp byte ptr [r10 + rdi], 1
    jne .LBB36_8
    .byte 0x4d,0x01,0xd9                       # add r9, r11
    .byte 0x4c,0x63,0xd1                       # movsxd r10, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x4e,0x89,0x0c,0xd0                  # mov qword ptr [rax + 8*r10], r9
.LBB36_8:
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x41,0x0f,0x95,0xc1                  # setne r9b
    .byte 0x80,0xf3,0x01                       # xor bl, 1
    .byte 0x44,0x08,0xcb                       # or bl, r9b
    jne .LBB36_28
    .byte 0x4c,0x8b,0x0d ; .long g_app+1176-.-4 # mov r9, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x4c,0x8b,0x15 ; .long g_app+1192-.-4 # mov r10, qword ptr [rip + g_app+1192 (vis_indices)]
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB36_10
    .byte 0x41,0x89,0xd3                       # mov r11d, edx
    .byte 0x41,0x81,0xe3,0xfe,0xff,0xff,0x7f   # and r11d, 2147483646
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x31,0xc9                            # xor ecx, ecx
    jmp .LBB36_20
.LBB36_24:
    .byte 0x49,0x83,0xc0,0x02                  # add r8, 2
    .byte 0x4d,0x39,0xc3                       # cmp r11, r8
    je .LBB36_25
.LBB36_20:  # inner loop
    .byte 0x4b,0x63,0x3c,0x82                  # movsxd rdi, dword ptr [r10 + 4*r8]
    .byte 0x48,0x69,0xff,0x58,0x04,0x00,0x00   # imul rdi, rdi, 1112
    .byte 0x41,0x80,0xbc,0x39,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + rdi + 1040], 0
    jne .LBB36_22
    .byte 0x4c,0x01,0xcf                       # add rdi, r9
    .byte 0x48,0x63,0xd9                       # movsxd rbx, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x48,0x89,0x3c,0xd8                  # mov qword ptr [rax + 8*rbx], rdi
.LBB36_22:
    .byte 0x4b,0x63,0x7c,0x82,0x04             # movsxd rdi, dword ptr [r10 + 4*r8 + 4]
    .byte 0x48,0x69,0xff,0x58,0x04,0x00,0x00   # imul rdi, rdi, 1112
    .byte 0x41,0x80,0xbc,0x39,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + rdi + 1040], 0
    jne .LBB36_24
    .byte 0x4c,0x01,0xcf                       # add rdi, r9
    .byte 0x48,0x63,0xd9                       # movsxd rbx, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x48,0x89,0x3c,0xd8                  # mov qword ptr [rax + 8*rbx], rdi
    jmp .LBB36_24
.LBB36_25:
    .byte 0xf6,0xc2,0x01                       # test dl, 1
    jne .LBB36_26
    jmp .LBB36_28
.LBB36_10:
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB36_26:
    .byte 0x4b,0x63,0x14,0x82                  # movsxd rdx, dword ptr [r10 + 4*r8]
    .byte 0x48,0x69,0xd2,0x58,0x04,0x00,0x00   # imul rdx, rdx, 1112
    .byte 0x41,0x80,0xbc,0x11,0x10,0x04,0x00,0x00,0x00 # cmp byte ptr [r9 + rdx + 1040], 0
    jne .LBB36_28
    .byte 0x49,0x01,0xd1                       # add r9, rdx
    .byte 0x48,0x63,0xd1                       # movsxd rdx, ecx
    .byte 0xff,0xc1                            # inc ecx
    .byte 0x4c,0x89,0x0c,0xd0                  # mov qword ptr [rax + 8*rdx], r9
.LBB36_28:
    .byte 0x48,0x89,0x06                       # mov qword ptr [rsi], rax
    .byte 0x89,0xc8                            # mov eax, ecx
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5c                            # pop r12
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# enum_secondary_mon(hMon, dc, r, data)
    .def enum_secondary_mon; .scl 3; .type 32; .endef
    .p2align 2
enum_secondary_mon:
    .seh_proc enum_secondary_mon
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x58                  # sub rsp, 88
    .seh_stackalloc 88
    .seh_endprologue
    .byte 0x4c,0x89,0xce                       # mov rsi, r9
    .byte 0x4c,0x89,0xc7                       # mov rdi, r8
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0xc7,0x44,0x24,0x28,0x28,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 40
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0xff,0x15 ; .long __imp_GetMonitorInfoW-.-4 # call qword ptr [rip + __imp_GetMonitorInfoW]
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
    .byte 0x85,0xc9                            # test ecx, ecx
    je .LBB37_3
    .byte 0xf6,0x44,0x24,0x4c,0x01             # test byte ptr [rsp + 76], 1
    jne .LBB37_3
    .byte 0x0f,0x10,0x07                       # movups xmm0, xmmword ptr [rdi]
    .byte 0x0f,0x11,0x06                       # movups xmmword ptr [rsi], xmm0
    .byte 0x31,0xc0                            # xor eax, eax
.LBB37_3:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB37_5
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x58                  # add rsp, 88
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB37_5:
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# save_captured_and_select(cap)
    .def save_captured_and_select; .scl 3; .type 32; .endef
    .p2align 2
save_captured_and_select:
    .seh_proc save_captured_and_select
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x80,0x02,0x00,0x00   # sub rsp, 640
    .seh_stackalloc 640
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x78,0x02,0x00,0x00 # mov qword ptr [rsp + 632], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB38_2
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8d,0x4c,0x24,0x60             # lea rcx, [rsp + 96]
    .byte 0xff,0x15 ; .long __imp_GetLocalTime-.-4 # call qword ptr [rip + __imp_GetLocalTime]
    .byte 0x0f,0xb7,0x44,0x24,0x6c             # movzx eax, word ptr [rsp + 108]
    .byte 0x0f,0xb7,0x4c,0x24,0x6a             # movzx ecx, word ptr [rsp + 106]
    .byte 0x0f,0xb7,0x54,0x24,0x68             # movzx edx, word ptr [rsp + 104]
    .byte 0x44,0x0f,0xb7,0x44,0x24,0x66        # movzx r8d, word ptr [rsp + 102]
    .byte 0x44,0x0f,0xb7,0x4c,0x24,0x62        # movzx r9d, word ptr [rsp + 98]
    .byte 0x44,0x0f,0xb7,0x54,0x24,0x60        # movzx r10d, word ptr [rsp + 96]
    .byte 0x89,0x44,0x24,0x50                  # mov dword ptr [rsp + 80], eax
    .byte 0x89,0x4c,0x24,0x48                  # mov dword ptr [rsp + 72], ecx
    .byte 0x89,0x54,0x24,0x40                  # mov dword ptr [rsp + 64], edx
    .byte 0x44,0x89,0x44,0x24,0x38             # mov dword ptr [rsp + 56], r8d
    .byte 0x44,0x89,0x4c,0x24,0x30             # mov dword ptr [rsp + 48], r9d
    .byte 0x44,0x89,0x54,0x24,0x28             # mov dword ptr [rsp + 40], r10d
    .byte 0x48,0x8d,0x3d ; .long g_app+128-.-4 # lea rdi, [rip + g_app+128 (current_folder)]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Capture_04d_02d_02d_02d_02d_02_ec5ab82e-.-4 # lea r9, [rip + W_s_Capture_04d_02d_02d_02d_02d_02_ec5ab82e]
    .byte 0x48,0x8d,0x5c,0x24,0x70             # lea rbx, [rsp + 112]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x5f,0x00,0x00,0x00        # mov r8d, 95
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long navigate_to_folder_ex-.-4 # call navigate_to_folder_ex
.LBB38_2:
    .byte 0x48,0x8b,0x84,0x24,0x78,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 632]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB38_4
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x80,0x02,0x00,0x00   # add rsp, 640
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB38_4:
    .byte 0x48,0x8b,0x8c,0x24,0x78,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 632]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# thumb_destroy_grid_gdi
    .def thumb_destroy_grid_gdi; .scl 3; .type 32; .endef
    .p2align 2
thumb_destroy_grid_gdi:
    .seh_proc thumb_destroy_grid_gdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_app+15776-.-4 # mov rcx, qword ptr [rip + g_app+15776 (grid_pen_sel)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_2
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15776-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15776 (grid_pen_sel)], 0
.LBB39_2:
    .byte 0x48,0x8b,0x0d ; .long g_app+15784-.-4 # mov rcx, qword ptr [rip + g_app+15784 (grid_pen_norm)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_4
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15784-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15784 (grid_pen_norm)], 0
.LBB39_4:
    .byte 0x48,0x8b,0x0d ; .long g_app+15792-.-4 # mov rcx, qword ptr [rip + g_app+15792 (grid_br_cbg)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_6
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15792-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15792 (grid_br_cbg)], 0
.LBB39_6:
    .byte 0x48,0x8b,0x0d ; .long g_app+15800-.-4 # mov rcx, qword ptr [rip + g_app+15800 (grid_br_tag1)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_8
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15800-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15800 (grid_br_tag1)], 0
.LBB39_8:
    .byte 0x48,0x8b,0x0d ; .long g_app+15808-.-4 # mov rcx, qword ptr [rip + g_app+15808 (grid_br_tag0)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_10
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15808-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15808 (grid_br_tag0)], 0
.LBB39_10:
    .byte 0x48,0x8b,0x0d ; .long g_app+15816-.-4 # mov rcx, qword ptr [rip + g_app+15816 (grid_br_star)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_12
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15816-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15816 (grid_br_star)], 0
.LBB39_12:
    .byte 0x48,0x8b,0x0d ; .long g_app+15824-.-4 # mov rcx, qword ptr [rip + g_app+15824 (grid_br_ftab)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_14
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15824-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15824 (grid_br_ftab)], 0
.LBB39_14:
    .byte 0x48,0x8b,0x0d ; .long g_app+15832-.-4 # mov rcx, qword ptr [rip + g_app+15832 (grid_br_fbod)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_16
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15832-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15832 (grid_br_fbod)], 0
.LBB39_16:
    .byte 0x48,0x8b,0x0d ; .long g_app+15840-.-4 # mov rcx, qword ptr [rip + g_app+15840 (grid_br_fhi)]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB39_18
    .byte 0xff,0x15 ; .long __imp_DeleteObject-.-4 # call qword ptr [rip + __imp_DeleteObject]
    .byte 0x48,0xc7,0x05 ; .long g_app+15840-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_app+15840 (grid_br_fhi)], 0
.LBB39_18:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# tree_free_params(tree, item)
    .def tree_free_params; .scl 3; .type 32; .endef
    .p2align 2
tree_free_params:
    .seh_proc tree_free_params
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
    .byte 0x0f,0x29,0x74,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm6
    .seh_savexmm xmm6, 96
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB40_7
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x4c,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov r14, qword ptr [rip + __imp_SendMessageW]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x48,0x8d,0x5c,0x24,0x20             # lea rbx, [rsp + 32]
    jmp .LBB40_2
.LBB40_6:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB40_7
.LBB40_2:  # inner loop
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB40_4
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long tree_free_params-.-4    # call tree_free_params
.LBB40_4:
    .byte 0x0f,0x29,0x74,0x24,0x20             # movaps xmmword ptr [rsp + 32], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm6
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x89,0x7c,0x24,0x28             # mov qword ptr [rsp + 40], rdi
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x3e,0x11,0x00,0x00             # mov edx, 4414
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x20,0xc2                            # and dl, al
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB40_6
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB40_6
.LBB40_7:
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB40_9
    .byte 0x0f,0x28,0x74,0x24,0x60             # movaps xmm6, xmmword ptr [rsp + 96]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x78                  # add rsp, 120
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB40_9:
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tree_add_dir(tree, parent, label, path)
    .def tree_add_dir; .scl 3; .type 32; .endef
    .p2align 2
tree_add_dir:
    .seh_proc tree_add_dir
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x81,0xec,0x90,0x00,0x00,0x00   # sub rsp, 144
    .seh_stackalloc 144
    .seh_endprologue
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rax
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x38             # movups xmmword ptr [rsp + 56], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x48             # movups xmmword ptr [rsp + 72], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x78             # movups xmmword ptr [rsp + 120], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x68             # movups xmmword ptr [rsp + 104], xmm0
    .byte 0x0f,0x11,0x44,0x24,0x58             # movups xmmword ptr [rsp + 88], xmm0
    .byte 0x48,0x89,0x54,0x24,0x28             # mov qword ptr [rsp + 40], rdx
    .byte 0x48,0xc7,0x44,0x24,0x30,0x02,0x00,0xff,0xff # mov qword ptr [rsp + 48], -65534
    .byte 0xc7,0x44,0x24,0x38,0x45,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 69
    .byte 0x4c,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], r8
    .byte 0x4c,0x89,0xc9                       # mov rcx, r9
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x89,0x44,0x24,0x68             # mov qword ptr [rsp + 104], rax
    .byte 0xc7,0x44,0x24,0x64,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 100], 1
    .byte 0x4c,0x8d,0x4c,0x24,0x28             # lea r9, [rsp + 40]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x32,0x11,0x00,0x00             # mov edx, 4402
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB41_2
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x90,0x00,0x00,0x00   # add rsp, 144
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB41_2:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 136]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# tree_format_drive_label(root, out, cap)
    .def tree_format_drive_label; .scl 3; .type 32; .endef
    .globl __xmm@000000000000000000000000003a0000

    .section .rdata,"dr",discard,__xmm@000000000000000000000000003a0000
    .p2align 4, 0x0
__xmm@000000000000000000000000003a0000:
    .zero 2
    .short 58                              # 0x3a
    .short 0                               # 0x0
    .short 0                               # 0x0
    .zero 2
    .zero 2
    .zero 2
    .zero 2
    .text
    .p2align 2
tree_format_drive_label:
    .seh_proc tree_format_drive_label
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
    .byte 0x48,0x81,0xec,0xa8,0x02,0x00,0x00   # sub rsp, 680
    .seh_stackalloc 680
    .seh_endprologue
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xa0,0x02,0x00,0x00 # mov qword ptr [rsp + 672], rax
    .byte 0xff,0x15 ; .long __imp_GetDriveTypeW-.-4 # call qword ptr [rip + __imp_GetDriveTypeW]
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    jne .LBB42_17
    .byte 0x48,0x8d,0x4c,0x24,0x52             # lea rcx, [rsp + 82]
    .byte 0x41,0xb8,0x06,0x02,0x00,0x00        # mov r8d, 518
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x0f,0xb7,0x2f                       # movzx ebp, word ptr [rdi]
    .byte 0x66,0xc7,0x44,0x24,0x50,0x00,0x00   # mov word ptr [rsp + 80], 0
    .byte 0x89,0x6c,0x24,0x20                  # mov dword ptr [rsp + 32], ebp
    .byte 0x4c,0x8d,0x0d ; .long W_Network_c_f781774c-.-4 # lea r9, [rip + W_Network_c_f781774c]
    .byte 0x48,0x8d,0x9c,0x24,0x60,0x02,0x00,0x00 # lea rbx, [rsp + 608]
    .byte 0xba,0x20,0x00,0x00,0x00             # mov edx, 32
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x48,0x8d,0x44,0x24,0x48             # lea rax, [rsp + 72]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0xc7,0xc1,0x01,0x00,0x00,0x80   # mov rcx, -2147483647
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0xb9,0x19,0x00,0x02,0x00        # mov r9d, 131097
    .byte 0xff,0x15 ; .long __imp_RegOpenKeyExW-.-4 # call qword ptr [rip + __imp_RegOpenKeyExW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB42_2
    .byte 0x80,0x3d ; .long query_network_drive_remote.mpr_tried-.-5 ; .byte 0x00 # cmp byte ptr [rip + query_network_drive_remote.mpr_tried], 0
    je .LBB42_7
    jmp .LBB42_9
.LBB42_17:
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    ja .LBB42_16
    .byte 0xb9,0x4c,0x00,0x00,0x00             # mov ecx, 76
    .byte 0x0f,0xa3,0xc1                       # bt ecx, eax
    jae .LBB42_16
    .byte 0x41,0x89,0xc6                       # mov r14d, eax
    .byte 0xc7,0x84,0x24,0x60,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 608], 0
    .byte 0x4c,0x8b,0x3d ; .long __imp_SetThreadErrorMode-.-4 # mov r15, qword ptr [rip + __imp_SetThreadErrorMode]
    .byte 0x48,0x8d,0x94,0x24,0x60,0x02,0x00,0x00 # lea rdx, [rsp + 608]
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x66,0x0f,0xef,0xc0                  # pxor xmm0, xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x40,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 320], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x30,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 304], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x20,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 288], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x10,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 272], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x00,0x01,0x00,0x00 # movdqa xmmword ptr [rsp + 256], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xf0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 240], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xe0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 224], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xd0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 208], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xc0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 192], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xb0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 176], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0xa0,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 160], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x90,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 144], xmm0
    .byte 0x66,0x0f,0x7f,0x84,0x24,0x80,0x00,0x00,0x00 # movdqa xmmword ptr [rsp + 128], xmm0
    .byte 0x66,0x0f,0x7f,0x44,0x24,0x70        # movdqa xmmword ptr [rsp + 112], xmm0
    .byte 0x66,0x0f,0x7f,0x44,0x24,0x60        # movdqa xmmword ptr [rsp + 96], xmm0
    .byte 0x66,0x0f,0x7f,0x44,0x24,0x50        # movdqa xmmword ptr [rsp + 80], xmm0
    .byte 0xf3,0x0f,0x7f,0x44,0x24,0x20        # movdqu xmmword ptr [rsp + 32], xmm0
    .byte 0xc7,0x44,0x24,0x38,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 0
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0x48,0x8d,0x5c,0x24,0x50             # lea rbx, [rsp + 80]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x41,0xb8,0x80,0x00,0x00,0x00        # mov r8d, 128
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_GetVolumeInformationW-.-4 # call qword ptr [rip + __imp_GetVolumeInformationW]
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0x8b,0x8c,0x24,0x60,0x02,0x00,0x00   # mov ecx, dword ptr [rsp + 608]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x85,0xed                            # test ebp, ebp
    je .LBB42_23
    .byte 0x66,0x83,0x7c,0x24,0x50,0x00        # cmp word ptr [rsp + 80], 0
    je .LBB42_23
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    jmp .LBB42_22
.LBB42_23:
    .byte 0x41,0x83,0xfe,0x03                  # cmp r14d, 3
    jne .LBB42_16
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_Local_Disk_0d1aeac3-.-4 # lea r9, [rip + W_s_Local_Disk_0d1aeac3]
    jmp .LBB42_25
.LBB42_2:
    .byte 0xc7,0x84,0x24,0x58,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 600], 0
    .byte 0xc7,0x44,0x24,0x44,0x08,0x02,0x00,0x00 # mov dword ptr [rsp + 68], 520
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x8d,0x44,0x24,0x44             # lea rax, [rsp + 68]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x48,0x8d,0x44,0x24,0x50             # lea rax, [rsp + 80]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x48,0x8d,0x15 ; .long W_RemotePath_bba841cd-.-4 # lea rdx, [rip + W_RemotePath_bba841cd]
    .byte 0x4c,0x8d,0x8c,0x24,0x58,0x02,0x00,0x00 # lea r9, [rsp + 600]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_RegQueryValueExW-.-4 # call qword ptr [rip + __imp_RegQueryValueExW]
    .byte 0x89,0xc3                            # mov ebx, eax
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0xff,0x15 ; .long __imp_RegCloseKey-.-4 # call qword ptr [rip + __imp_RegCloseKey]
    .byte 0x85,0xdb                            # test ebx, ebx
    je .LBB42_3
.LBB42_5:
    .byte 0x66,0xc7,0x44,0x24,0x50,0x00,0x00   # mov word ptr [rsp + 80], 0
    .byte 0x80,0x3d ; .long query_network_drive_remote.mpr_tried-.-5 ; .byte 0x00 # cmp byte ptr [rip + query_network_drive_remote.mpr_tried], 0
    jne .LBB42_9
.LBB42_7:
    .byte 0xc6,0x05 ; .long query_network_drive_remote.mpr_tried-.-5 ; .byte 0x01 # mov byte ptr [rip + query_network_drive_remote.mpr_tried], 1
    .byte 0x48,0x8d,0x0d ; .long W_mpr_dll_841855b8-.-4 # lea rcx, [rip + W_mpr_dll_841855b8]
    .byte 0xff,0x15 ; .long __imp_LoadLibraryW-.-4 # call qword ptr [rip + __imp_LoadLibraryW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB42_9
    .byte 0x48,0x8d,0x15 ; .long A_WNetGetConnectionW_cbaf3455-.-4 # lea rdx, [rip + A_WNetGetConnectionW_cbaf3455]
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xff,0x15 ; .long __imp_GetProcAddress-.-4 # call qword ptr [rip + __imp_GetProcAddress]
    .byte 0x48,0x89,0x05 ; .long query_network_drive_remote.pWNetGetConnectionW-.-4 # mov qword ptr [rip + query_network_drive_remote.pWNetGetConnectionW], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB42_11
    jmp .LBB42_16
.LBB42_9:
    .byte 0x48,0x8b,0x05 ; .long query_network_drive_remote.pWNetGetConnectionW-.-4 # mov rax, qword ptr [rip + query_network_drive_remote.pWNetGetConnectionW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB42_16
.LBB42_11:
    .byte 0x66,0x0f,0x6e,0x05 ; .long __xmm@000000000000000000000000003a0000-.-4 # movd xmm0, dword ptr [rip + __xmm@000000000000000000000000003a0000]
    .byte 0x66,0x0f,0xc4,0xc5,0x00             # pinsrw xmm0, ebp, 0
    .byte 0x66,0x0f,0xd6,0x84,0x24,0x58,0x02,0x00,0x00 # movq qword ptr [rsp + 600], xmm0
    .byte 0xc7,0x44,0x24,0x44,0x04,0x01,0x00,0x00 # mov dword ptr [rsp + 68], 260
    .byte 0x48,0x8d,0x8c,0x24,0x58,0x02,0x00,0x00 # lea rcx, [rsp + 600]
    .byte 0x48,0x8d,0x54,0x24,0x50             # lea rdx, [rsp + 80]
    .byte 0x4c,0x8d,0x44,0x24,0x44             # lea r8, [rsp + 68]
    .byte 0xff,0xd0                            # call rax
    .byte 0x3d,0xb1,0x04,0x00,0x00             # cmp eax, 1201
    je .LBB42_13
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB42_15
.LBB42_13:
    .byte 0x66,0x83,0x7c,0x24,0x50,0x00        # cmp word ptr [rsp + 80], 0
    jne .LBB42_14
.LBB42_15:
    .byte 0x66,0xc7,0x44,0x24,0x50,0x00,0x00   # mov word ptr [rsp + 80], 0
.LBB42_16:
    .byte 0xba,0x24,0x01,0x00,0x00             # mov edx, 292
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    jmp .LBB42_26
.LBB42_3:
    .byte 0x8b,0x84,0x24,0x58,0x02,0x00,0x00   # mov eax, dword ptr [rsp + 600]
    .byte 0x83,0xc0,0xfd                       # add eax, -3
    .byte 0x83,0xf8,0xfe                       # cmp eax, -2
    jb .LBB42_5
    .byte 0x66,0x83,0x7c,0x24,0x50,0x00        # cmp word ptr [rsp + 80], 0
    je .LBB42_5
.LBB42_14:
    .byte 0x66,0xc7,0x84,0x24,0x56,0x02,0x00,0x00,0x00,0x00 # mov word ptr [rsp + 598], 0
    .byte 0x48,0x8d,0x44,0x24,0x50             # lea rax, [rsp + 80]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
.LBB42_22:
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_2c070dad-.-4 # lea r9, [rip + W_s_s_2c070dad]
.LBB42_25:
    .byte 0xba,0x24,0x01,0x00,0x00             # mov edx, 292
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
.LBB42_26:
    .byte 0x48,0x8b,0x84,0x24,0xa0,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 672]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB42_28
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x02,0x00,0x00   # add rsp, 680
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB42_28:
    .byte 0x48,0x8b,0x8c,0x24,0xa0,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 672]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# join_path(out, cap, dir, child)
    .def join_path; .scl 3; .type 32; .endef
    .p2align 2
join_path:
    .seh_proc join_path
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x30                  # sub rsp, 48
    .seh_stackalloc 48
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB43_7
    .byte 0x4c,0x89,0xc3                       # mov rbx, r8
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x66,0x83,0x3a,0x00                  # cmp word ptr [rdx], 0
    je .LBB43_8
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long wcslen-.-4              # call wcslen
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB43_9
    .byte 0x0f,0xb7,0x44,0x47,0xfe             # movzx eax, word ptr [rdi + 2*rax - 2]
    .byte 0x83,0xf8,0x5c                       # cmp eax, 92
    je .LBB43_5
    .byte 0x83,0xf8,0x2f                       # cmp eax, 47
    jne .LBB43_9
.LBB43_5:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x48,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea rax, [rip + A_data_66d982d3]
    .byte 0x48,0x0f,0x45,0xc3                  # cmovne rax, rbx
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_f667551f-.-4 # lea r9, [rip + W_s_s_f667551f]
    jmp .LBB43_6
.LBB43_8:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x4c,0x0f,0x45,0xc3                  # cmovne r8, rbx
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long wcscpy_s-.-4            # jmp wcscpy_s
.LBB43_9:
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x48,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea rax, [rip + A_data_66d982d3]
    .byte 0x48,0x0f,0x45,0xc3                  # cmovne rax, rbx
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
.LBB43_6:
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x90                                 # nop
.LBB43_7:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x30                  # add rsp, 48
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# cmp_wstr_ptr_ci(a, b)
    .def cmp_wstr_ptr_ci; .scl 3; .type 32; .endef
    .p2align 2
cmp_wstr_ptr_ci:
    .byte 0x48,0x8b,0x09                       # mov rcx, qword ptr [rcx]
    .byte 0x48,0x8b,0x12                       # mov rdx, qword ptr [rdx]
    .byte 0xe9 ; .long _wcsicmp-.-4            # jmp _wcsicmp

# cmp_browser_idx(a, b)
    .def cmp_browser_idx; .scl 3; .type 32; .endef
    .p2align 2
cmp_browser_idx:
    .seh_proc cmp_browser_idx
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long g_app+1176-.-4 # mov rax, qword ptr [rip + g_app+1176 (all_items)]
    .byte 0x48,0x63,0x09                       # movsxd rcx, dword ptr [rcx]
    .byte 0x48,0x69,0xc9,0x58,0x04,0x00,0x00   # imul rcx, rcx, 1112
    .byte 0x48,0x63,0x12                       # movsxd rdx, dword ptr [rdx]
    .byte 0x48,0x69,0xd2,0x58,0x04,0x00,0x00   # imul rdx, rdx, 1112
    .byte 0x44,0x0f,0xb6,0x84,0x08,0x10,0x04,0x00,0x00 # movzx r8d, byte ptr [rax + rcx + 1040]
    .byte 0x44,0x3a,0x84,0x10,0x10,0x04,0x00,0x00 # cmp r8b, byte ptr [rax + rdx + 1040]
    jne .LBB45_1
    .byte 0x48,0x01,0xc1                       # add rcx, rax
    .byte 0x48,0x01,0xc2                       # add rdx, rax
    .byte 0x8b,0x05 ; .long g_settings+288-.-4 # mov eax, dword ptr [rip + g_settings+288 (sort_field)]
    .byte 0xff,0xc8                            # dec eax
    .byte 0x83,0xf8,0x04                       # cmp eax, 4
    ja .LBB45_9
    .byte 0x4c,0x8d,0x05 ; .long .LJTI45_0-.-4 # lea r8, [rip + .LJTI45_0]
    .byte 0x49,0x63,0x04,0x80                  # movsxd rax, dword ptr [r8 + 4*rax]
    .byte 0x4c,0x01,0xc0                       # add rax, r8
    .byte 0xff,0xe0                            # jmp rax
.LBB45_4:
    .byte 0x48,0x81,0xc2,0x20,0x04,0x00,0x00   # add rdx, 1056
    .byte 0x48,0x81,0xc1,0x20,0x04,0x00,0x00   # add rcx, 1056
    .byte 0xff,0x15 ; .long __imp_CompareFileTime-.-4 # call qword ptr [rip + __imp_CompareFileTime]
    jmp .LBB45_11
.LBB45_1:
    .byte 0x41,0x0f,0xb6,0xc0                  # movzx eax, r8b
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x83,0xc8,0x01                       # or eax, 1
    jmp .LBB45_12
.LBB45_8:
    .byte 0x8b,0x81,0x38,0x04,0x00,0x00        # mov eax, dword ptr [rcx + 1080]
    .byte 0x2b,0x82,0x38,0x04,0x00,0x00        # sub eax, dword ptr [rdx + 1080]
    jmp .LBB45_11
.LBB45_6:
    .byte 0x48,0x81,0xc2,0x08,0x02,0x00,0x00   # add rdx, 520
    .byte 0x48,0x8b,0x1d ; .long __imp_PathFindExtensionW-.-4 # mov rbx, qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x89,0xd1                       # mov rcx, rdx
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x81,0xc6,0x08,0x02,0x00,0x00   # add rsi, 520
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0xd3                            # call rbx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    jmp .LBB45_10
.LBB45_7:
    .byte 0x8b,0x81,0x34,0x04,0x00,0x00        # mov eax, dword ptr [rcx + 1076]
    .byte 0x2b,0x82,0x34,0x04,0x00,0x00        # sub eax, dword ptr [rdx + 1076]
    jmp .LBB45_11
.LBB45_5:
    .byte 0x48,0x8b,0x81,0x18,0x04,0x00,0x00   # mov rax, qword ptr [rcx + 1048]
    .byte 0x48,0x3b,0x82,0x18,0x04,0x00,0x00   # cmp rax, qword ptr [rdx + 1048]
    .byte 0x0f,0x9c,0xc0                       # setl al
    .byte 0x0f,0x9f,0xc1                       # setg cl
    .byte 0x28,0xc1                            # sub cl, al
    .byte 0x0f,0xbe,0xc1                       # movsx eax, cl
    jmp .LBB45_11
.LBB45_9:
    .byte 0x48,0x81,0xc2,0x08,0x02,0x00,0x00   # add rdx, 520
    .byte 0x48,0x81,0xc1,0x08,0x02,0x00,0x00   # add rcx, 520
.LBB45_10:
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
.LBB45_11:
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x80,0x3d ; .long g_settings+292-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+292 (sort_desc)], 0
    .byte 0x0f,0x44,0xc8                       # cmove ecx, eax
    .byte 0x89,0xc8                            # mov eax, ecx
.LBB45_12:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI45_0:
    .long .LBB45_4-.LJTI45_0
    .long .LBB45_5-.LJTI45_0
    .long .LBB45_6-.LJTI45_0
    .long .LBB45_7-.LJTI45_0
    .long .LBB45_8-.LJTI45_0
    .text
    .seh_endproc

# tree_find_child_by_path(tree, parent, target_path)
    .def tree_find_child_by_path; .scl 3; .type 32; .endef
    .p2align 2
tree_find_child_by_path:
    .seh_proc tree_find_child_by_path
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
    .byte 0x48,0x83,0xec,0x70                  # sub rsp, 112
    .seh_stackalloc 112
    .byte 0x0f,0x29,0x74,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm6
    .seh_savexmm xmm6, 96
    .seh_endprologue
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB46_2
    .byte 0x49,0x89,0xd1                       # mov r9, rdx
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    jmp .LBB46_3
.LBB46_2:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB46_3:
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB46_10
    .byte 0x4c,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov r15, qword ptr [rip + __imp_SendMessageW]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x4c,0x8d,0x74,0x24,0x20             # lea r14, [rsp + 32]
    jmp .LBB46_5
.LBB46_9:
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x0a,0x11,0x00,0x00             # mov edx, 4362
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB46_10
.LBB46_5:  # inner loop
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB46_9
    .byte 0x0f,0x29,0x74,0x24,0x20             # movaps xmmword ptr [rsp + 32], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm6
    .byte 0x0f,0x29,0x74,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm6
    .byte 0x48,0xc7,0x44,0x24,0x50,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 80], 0
    .byte 0xc7,0x44,0x24,0x20,0x04,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 4
    .byte 0x48,0x89,0x5c,0x24,0x28             # mov qword ptr [rsp + 40], rbx
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x3e,0x11,0x00,0x00             # mov edx, 4414
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB46_9
    .byte 0x48,0x8b,0x4c,0x24,0x50             # mov rcx, qword ptr [rsp + 80]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB46_9
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB46_9
.LBB46_10:
    .byte 0x48,0x8b,0x44,0x24,0x58             # mov rax, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB46_12
    .byte 0x48,0x89,0xd8                       # mov rax, rbx
    .byte 0x0f,0x28,0x74,0x24,0x60             # movaps xmm6, xmmword ptr [rsp + 96]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x70                  # add rsp, 112
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB46_12:
    .byte 0x48,0x8b,0x4c,0x24,0x58             # mov rcx, qword ptr [rsp + 88]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# update_check_thread(param)
    .def update_check_thread; .scl 3; .type 32; .endef
    .p2align 2
update_check_thread:
    .seh_proc update_check_thread
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB47_9
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0xa0,0x14,0x00,0x00             # mov edx, 5280
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB47_6
    .byte 0x48,0x8d,0x96,0x88,0x00,0x00,0x00   # lea rdx, [rsi + 136]
    .byte 0x48,0x8d,0x4e,0x08                  # lea rcx, [rsi + 8]
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long xupdate_check_github-.-4 # call xupdate_check_github
    .byte 0x84,0xc0                            # test al, al
    je .LBB47_6
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB47_5
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x0a,0x80,0x00,0x00             # mov edx, 32778
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB47_8
.LBB47_5:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    jmp .LBB47_8
.LBB47_6:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB47_8
    .byte 0x48,0x8b,0x0e                       # mov rcx, qword ptr [rsi]
    .byte 0xba,0x0a,0x80,0x00,0x00             # mov edx, 32778
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_PostMessageW-.-4 # call qword ptr [rip + __imp_PostMessageW]
.LBB47_8:
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long free-.-4                # call free
.LBB47_9:
    .byte 0x31,0xc0                            # xor eax, eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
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
    .lcomm g_app,16376,16                  # @g_app

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_xImageMachine_SingleInstance_fef31195
    .globl W_xImageMachine_SingleInstance_fef31195
    .p2align 1, 0x0
W_xImageMachine_SingleInstance_fef31195:
    # 'xImageMachine_SingleInstance'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,95,83,105
    .short 110,103,108,101,73,110,115,116,97,110,99,101,0

    .section .rdata,"dr",discard,W_xImageMachineMainClass_3843f126
    .globl W_xImageMachineMainClass_3843f126
    .p2align 1, 0x0
W_xImageMachineMainClass_3843f126:
    # 'xImageMachineMainClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,77,97,105
    .short 110,67,108,97,115,115,0

    .section .rdata,"dr",discard,W_xImageMachine_a3b5be7f
    .globl W_xImageMachine_a3b5be7f
    .p2align 1, 0x0
W_xImageMachine_a3b5be7f:
    # 'xImageMachine'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_xImageMachine_is_already_running_d220d71a
    .globl W_xImageMachine_is_already_running_d220d71a
    .p2align 1, 0x0
W_xImageMachine_is_already_running_d220d71a:
    # 'xImageMachine is already running.'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,105,115
    .short 32,97,108,114,101,97,100,121,32,114,117,110,110,105,110,103
    .short 46,0

    .section .rdata,"dr",discard,W_xImageMachineThumbGridClass_009feb9c
    .globl W_xImageMachineThumbGridClass_009feb9c
    .p2align 1, 0x0
W_xImageMachineThumbGridClass_009feb9c:
    # 'xImageMachineThumbGridClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,84,104,117
    .short 109,98,71,114,105,100,67,108,97,115,115,0

    .section .rdata,"dr",discard,W_xImageMachineStatusBarClass_88bffa48
    .globl W_xImageMachineStatusBarClass_88bffa48
    .p2align 1, 0x0
W_xImageMachineStatusBarClass_88bffa48:
    # 'xImageMachineStatusBarClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,83,116,97
    .short 116,117,115,66,97,114,67,108,97,115,115,0

    .section .rdata,"dr",discard,W_C_4f07e6f9
    .globl W_C_4f07e6f9
    .p2align 1, 0x0
W_C_4f07e6f9:
    # 'C:\\'
    .short 67,58,92,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage

    .section .rdata,"dr",discard,W_gif_58375eac
    .globl W_gif_58375eac
    .p2align 1, 0x0
W_gif_58375eac:
    # '.gif'
    .short 46,103,105,102,0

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

    .section .rdata,"dr",discard,W_webp_51e8bb06
    .globl W_webp_51e8bb06
    .p2align 1, 0x0
W_webp_51e8bb06:
    # '.webp'
    .short 46,119,101,98,112,0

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

    .section .rdata,"dr",discard,W_d_images_s_a09203c9
    .globl W_d_images_s_a09203c9
    .p2align 1, 0x0
W_d_images_s_a09203c9:
    # ' %d images (%s)'
    .short 32,37,100,32,105,109,97,103,101,115,32,40,37,115,41,0

    .section .rdata,"dr",discard,W_d_selected_e0a34b3e
    .globl W_d_selected_e0a34b3e
    .p2align 1, 0x0
W_d_selected_e0a34b3e:
    # ' %d selected'
    .short 32,37,100,32,115,101,108,101,99,116,101,100,0

    .section .rdata,"dr",discard,W_symbol_8feeb8b4
    .globl W_symbol_8feeb8b4
    .p2align 2, 0x0
W_symbol_8feeb8b4:
    # '*'
    .short 42,0

    .section .rdata,"dr",discard,W_s_s_dx_d_Page_d_d_db32dc1e
    .globl W_s_s_dx_d_Page_d_d_db32dc1e
    .p2align 1, 0x0
W_s_s_dx_d_Page_d_d_db32dc1e:
    # ' %s%s  |  %dx%d  |  Page %d/%d'
    .short 32,37,115,37,115,32,32,124,32,32,37,100,120,37,100,32
    .short 32,124,32,32,80,97,103,101,32,37,100,47,37,100,0

    .section .rdata,"dr",discard,W_Ready_d315cb48
    .globl W_Ready_d315cb48
    .p2align 1, 0x0
W_Ready_d315cb48:
    # ' Ready'
    .short 32,82,101,97,100,121,0

    .section .rdata,"dr",discard,W_Light_606bf482
    .globl W_Light_606bf482
    .p2align 1, 0x0
W_Light_606bf482:
    # 'Light'
    .short 76,105,103,104,116,0

    .section .rdata,"dr",discard,W_Dark_e9ac00d2
    .globl W_Dark_e9ac00d2
    .p2align 1, 0x0
W_Dark_e9ac00d2:
    # 'Dark'
    .short 68,97,114,107,0

    .section .rdata,"dr",discard,W_Follow_System_Dark_6605ebac
    .globl W_Follow_System_Dark_6605ebac
    .p2align 1, 0x0
W_Follow_System_Dark_6605ebac:
    # 'Follow System (Dark)'
    .short 70,111,108,108,111,119,32,83,121,115,116,101,109,32,40,68
    .short 97,114,107,41,0

    .section .rdata,"dr",discard,W_Follow_System_Light_f3d6ff1e
    .globl W_Follow_System_Light_f3d6ff1e
    .p2align 1, 0x0
W_Follow_System_Light_f3d6ff1e:
    # 'Follow System (Light)'
    .short 70,111,108,108,111,119,32,83,121,115,116,101,109,32,40,76
    .short 105,103,104,116,41,0

    .section .rdata,"dr",discard,W_UPDATE_READY_bb1ae078
    .globl W_UPDATE_READY_bb1ae078
    .p2align 1, 0x0
W_UPDATE_READY_bb1ae078:
    # '[UPDATE READY] '
    .short 91,85,80,68,65,84,69,32,82,69,65,68,89,93,32,0

    .section .rdata,"dr",discard,W_PORTABLE_bfb53691
    .globl W_PORTABLE_bfb53691
    .p2align 1, 0x0
W_PORTABLE_bfb53691:
    # '[PORTABLE] '
    .short 91,80,79,82,84,65,66,76,69,93,32,0

    .section .rdata,"dr",discard,W_s_sTheme_s_f967e907
    .globl W_s_sTheme_s_f967e907
    .p2align 1, 0x0
W_s_sTheme_s_f967e907:
    # ' %s%sTheme: %s'
    .short 32,37,115,37,115,84,104,101,109,101,58,32,37,115,0

    .section .rdata,"dr",discard,W_lld_B_2b617a11
    .globl W_lld_B_2b617a11
    .p2align 1, 0x0
W_lld_B_2b617a11:
    # '%lld B'
    .short 37,108,108,100,32,66,0

    .section .rdata,"dr",discard,W_1f_KB_7f41e6f7
    .globl W_1f_KB_7f41e6f7
    .p2align 1, 0x0
W_1f_KB_7f41e6f7:
    # '%.1f KB'
    .short 37,46,49,102,32,75,66,0

    .section .rdata,"dr",discard,W_2f_MB_0d9e2cb0
    .globl W_2f_MB_0d9e2cb0
    .p2align 1, 0x0
W_2f_MB_0d9e2cb0:
    # '%.2f MB'
    .short 37,46,50,102,32,77,66,0
    .data
    .p2align 2, 0x0
thumb_grid_proc.drag_idx:
    .long 4294967295                      # 0xffffffff

    .section .rdata,"dr",discard,W_Could_not_save_the_tag_07de71a5
    .globl W_Could_not_save_the_tag_07de71a5
    .p2align 1, 0x0
W_Could_not_save_the_tag_07de71a5:
    # 'Could not save the tag.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,116,97,103,46,0

    .section .rdata,"dr",discard,W_Could_not_save_the_new_order_7e14c4bb
    .globl W_Could_not_save_the_new_order_7e14c4bb
    .p2align 1, 0x0
W_Could_not_save_the_new_order_7e14c4bb:
    # 'Could not save the new order.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,110,101,119,32,111,114,100,101,114,46,0

    .section .rdata,"dr",discard,W_Open_in_Full_Screen_Enter_b74df12a
    .globl W_Open_in_Full_Screen_Enter_b74df12a
    .p2align 1, 0x0
W_Open_in_Full_Screen_Enter_b74df12a:
    # 'Open in Full Screen (Enter)'
    .short 79,112,101,110,32,105,110,32,70,117,108,108,32,83,99,114
    .short 101,101,110,32,40,69,110,116,101,114,41,0

    .section .rdata,"dr",discard,W_Compare_Selected_up_to_4_7a6442cb
    .globl W_Compare_Selected_up_to_4_7a6442cb
    .p2align 1, 0x0
W_Compare_Selected_up_to_4_7a6442cb:
    # 'Compare Selected (up to 4)...'
    .short 67,111,109,112,97,114,101,32,83,101,108,101,99,116,101,100
    .short 32,40,117,112,32,116,111,32,52,41,46,46,46,0

    .section .rdata,"dr",discard,W_Start_Slideshow_c5dc927a
    .globl W_Start_Slideshow_c5dc927a
    .p2align 1, 0x0
W_Start_Slideshow_c5dc927a:
    # 'Start Slideshow...'
    .short 83,116,97,114,116,32,83,108,105,100,101,115,104,111,119,46
    .short 46,46,0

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

    .section .rdata,"dr",discard,W_Tag_Untag_Selected_a0cb2570
    .globl W_Tag_Untag_Selected_a0cb2570
    .p2align 1, 0x0
W_Tag_Untag_Selected_a0cb2570:
    # 'Tag / Untag Selected (\\)'
    .short 84,97,103,32,47,32,85,110,116,97,103,32,83,101,108,101
    .short 99,116,101,100,32,40,92,41,0

    .section .rdata,"dr",discard,W_Rate_5_Stars_2ebf5287
    .globl W_Rate_5_Stars_2ebf5287
    .p2align 1, 0x0
W_Rate_5_Stars_2ebf5287:
    # 'Rate 5 Stars'
    .short 82,97,116,101,32,53,32,83,116,97,114,115,0

    .section .rdata,"dr",discard,W_Clear_Rating_fcaf0a39
    .globl W_Clear_Rating_fcaf0a39
    .p2align 1, 0x0
W_Clear_Rating_fcaf0a39:
    # 'Clear Rating'
    .short 67,108,101,97,114,32,82,97,116,105,110,103,0

    .section .rdata,"dr",discard,W_Rotate_Left_90_b5a3f529
    .globl W_Rotate_Left_90_b5a3f529
    .p2align 1, 0x0
W_Rotate_Left_90_b5a3f529:
    # 'Rotate Left 90'
    .short 82,111,116,97,116,101,32,76,101,102,116,32,57,48,0

    .section .rdata,"dr",discard,W_Rotate_Right_90_f64bf803
    .globl W_Rotate_Right_90_f64bf803
    .p2align 1, 0x0
W_Rotate_Right_90_f64bf803:
    # 'Rotate Right 90'
    .short 82,111,116,97,116,101,32,82,105,103,104,116,32,57,48,0

    .section .rdata,"dr",discard,W_Crop_Board_256ef76a
    .globl W_Crop_Board_256ef76a
    .p2align 1, 0x0
W_Crop_Board_256ef76a:
    # 'Crop Board...'
    .short 67,114,111,112,32,66,111,97,114,100,46,46,46,0

    .section .rdata,"dr",discard,W_Draw_Board_8140ec3a
    .globl W_Draw_Board_8140ec3a
    .p2align 1, 0x0
W_Draw_Board_8140ec3a:
    # 'Draw Board...'
    .short 68,114,97,119,32,66,111,97,114,100,46,46,46,0

    .section .rdata,"dr",discard,W_Batch_Convert_Rename_25d960b2
    .globl W_Batch_Convert_Rename_25d960b2
    .p2align 1, 0x0
W_Batch_Convert_Rename_25d960b2:
    # 'Batch Convert / Rename...'
    .short 66,97,116,99,104,32,67,111,110,118,101,114,116,32,47,32
    .short 82,101,110,97,109,101,46,46,46,0

    .section .rdata,"dr",discard,W_Edit_with_External_Program_E_a123662b
    .globl W_Edit_with_External_Program_E_a123662b
    .p2align 1, 0x0
W_Edit_with_External_Program_E_a123662b:
    # 'Edit with External Program (E)'
    .short 69,100,105,116,32,119,105,116,104,32,69,120,116,101,114,110
    .short 97,108,32,80,114,111,103,114,97,109,32,40,69,41,0

    .section .rdata,"dr",discard,W_Copy_to_Folder_71afaee9
    .globl W_Copy_to_Folder_71afaee9
    .p2align 1, 0x0
W_Copy_to_Folder_71afaee9:
    # 'Copy to Folder...'
    .short 67,111,112,121,32,116,111,32,70,111,108,100,101,114,46,46
    .short 46,0

    .section .rdata,"dr",discard,W_Move_to_Folder_16a2e7a7
    .globl W_Move_to_Folder_16a2e7a7
    .p2align 1, 0x0
W_Move_to_Folder_16a2e7a7:
    # 'Move to Folder...'
    .short 77,111,118,101,32,116,111,32,70,111,108,100,101,114,46,46
    .short 46,0

    .section .rdata,"dr",discard,W_Rename_e614475d
    .globl W_Rename_e614475d
    .p2align 1, 0x0
W_Rename_e614475d:
    # 'Rename...'
    .short 82,101,110,97,109,101,46,46,46,0

    .section .rdata,"dr",discard,W_Delete_92e9fb98
    .globl W_Delete_92e9fb98
    .p2align 1, 0x0
W_Delete_92e9fb98:
    # 'Delete'
    .short 68,101,108,101,116,101,0

    .section .rdata,"dr",discard,W_Contact_Sheet_6bc95216
    .globl W_Contact_Sheet_6bc95216
    .p2align 1, 0x0
W_Contact_Sheet_6bc95216:
    # 'Contact Sheet...'
    .short 67,111,110,116,97,99,116,32,83,104,101,101,116,46,46,46
    .short 0

    .section .rdata,"dr",discard,W_Photo_Montage_Wallpaper_Anywhere_a7ca0dc4
    .globl W_Photo_Montage_Wallpaper_Anywhere_a7ca0dc4
    .p2align 1, 0x0
W_Photo_Montage_Wallpaper_Anywhere_a7ca0dc4:
    # 'Photo Montage (Wallpaper Anywhere)...'
    .short 80,104,111,116,111,32,77,111,110,116,97,103,101,32,40,87
    .short 97,108,108,112,97,112,101,114,32,65,110,121,119,104,101,114
    .short 101,41,46,46,46,0

    .section .rdata,"dr",discard,W_Set_as_Desktop_Wallpaper_4136a3d8
    .globl W_Set_as_Desktop_Wallpaper_4136a3d8
    .p2align 1, 0x0
W_Set_as_Desktop_Wallpaper_4136a3d8:
    # 'Set as Desktop Wallpaper'
    .short 83,101,116,32,97,115,32,68,101,115,107,116,111,112,32,87
    .short 97,108,108,112,97,112,101,114,0

    .section .rdata,"dr",discard,W_Open_in_Explorer_W_f5209ab6
    .globl W_Open_in_Explorer_W_f5209ab6
    .p2align 1, 0x0
W_Open_in_Explorer_W_f5209ab6:
    # 'Open in Explorer (W)'
    .short 79,112,101,110,32,105,110,32,69,120,112,108,111,114,101,114
    .short 32,40,87,41,0

    .section .rdata,"dr",discard,W_No_images_match_the_current_filt_c8f8f525
    .globl W_No_images_match_the_current_filt_c8f8f525
    .p2align 1, 0x0
W_No_images_match_the_current_filt_c8f8f525:
    # 'No images match the current filter.'
    .short 78,111,32,105,109,97,103,101,115,32,109,97,116,99,104,32
    .short 116,104,101,32,99,117,114,114,101,110,116,32,102,105,108,116
    .short 101,114,46,0

    .section .rdata,"dr",discard,W_No_supported_images_in_this_fold_98abe7ab
    .globl W_No_supported_images_in_this_fold_98abe7ab
    .p2align 1, 0x0
W_No_supported_images_in_this_fold_98abe7ab:
    # 'No supported images in this folder.'
    .short 78,111,32,115,117,112,112,111,114,116,101,100,32,105,109,97
    .short 103,101,115,32,105,110,32,116,104,105,115,32,102,111,108,100
    .short 101,114,46,0

    .section .rdata,"dr",discard,W_symbol_bd8ee09e
    .globl W_symbol_bd8ee09e
    .p2align 1, 0x0
W_symbol_bd8ee09e:
    # '...'
    .short 46,46,46,0

    .section .rdata,"dr",discard,W_IMG_a2b7b322
    .globl W_IMG_a2b7b322
    .p2align 1, 0x0
W_IMG_a2b7b322:
    # 'IMG'
    .short 73,77,71,0

    .section .rdata,"dr",discard,W_T_95886bb8
    .globl W_T_95886bb8
    .p2align 2, 0x0
W_T_95886bb8:
    # 'T'
    .short 84,0

    .section .rdata,"dr",discard,W_dx_d_s_c043580e
    .globl W_dx_d_s_c043580e
    .p2align 1, 0x0
W_dx_d_s_c043580e:
    # '%dx%d | %s'
    .short 37,100,120,37,100,32,124,32,37,115,0

    .section .rdata,"dr",discard,W_Up_bd726de7
    .globl W_Up_bd726de7
    .p2align 2, 0x0
W_Up_bd726de7:
    # 'Up'
    .short 85,112,0

    .section .rdata,"dr",discard,W_Refr_8af8c116
    .globl W_Refr_8af8c116
    .p2align 1, 0x0
W_Refr_8af8c116:
    # 'Refr'
    .short 82,101,102,114,0

    .section .rdata,"dr",discard,W_Full_Screen_dffb47cb
    .globl W_Full_Screen_dffb47cb
    .p2align 1, 0x0
W_Full_Screen_dffb47cb:
    # 'Full Screen'
    .short 70,117,108,108,32,83,99,114,101,101,110,0

    .section .rdata,"dr",discard,W_Compare_b2d02582
    .globl W_Compare_b2d02582
    .p2align 1, 0x0
W_Compare_b2d02582:
    # 'Compare'
    .short 67,111,109,112,97,114,101,0

    .section .rdata,"dr",discard,W_Slideshow_7e9bf2d3
    .globl W_Slideshow_7e9bf2d3
    .p2align 1, 0x0
W_Slideshow_7e9bf2d3:
    # 'Slideshow'
    .short 83,108,105,100,101,115,104,111,119,0

    .section .rdata,"dr",discard,W_RotL_48b18c4f
    .globl W_RotL_48b18c4f
    .p2align 1, 0x0
W_RotL_48b18c4f:
    # 'RotL'
    .short 82,111,116,76,0

    .section .rdata,"dr",discard,W_RotR_e1efdbc6
    .globl W_RotR_e1efdbc6
    .p2align 1, 0x0
W_RotR_e1efdbc6:
    # 'RotR'
    .short 82,111,116,82,0

    .section .rdata,"dr",discard,W_Crop_183f3a8c
    .globl W_Crop_183f3a8c
    .p2align 1, 0x0
W_Crop_183f3a8c:
    # 'Crop'
    .short 67,114,111,112,0

    .section .rdata,"dr",discard,W_Draw_157d71b2
    .globl W_Draw_157d71b2
    .p2align 1, 0x0
W_Draw_157d71b2:
    # 'Draw'
    .short 68,114,97,119,0

    .section .rdata,"dr",discard,W_Batch_3ee9a475
    .globl W_Batch_3ee9a475
    .p2align 1, 0x0
W_Batch_3ee9a475:
    # 'Batch'
    .short 66,97,116,99,104,0

    .section .rdata,"dr",discard,W_Capture_bda5da02
    .globl W_Capture_bda5da02
    .p2align 1, 0x0
W_Capture_bda5da02:
    # 'Capture'
    .short 67,97,112,116,117,114,101,0

    .section .rdata,"dr",discard,W_Print_f92cb113
    .globl W_Print_f92cb113
    .p2align 1, 0x0
W_Print_f92cb113:
    # 'Print'
    .short 80,114,105,110,116,0

    .section .rdata,"dr",discard,W_System_7a0a2f39
    .globl W_System_7a0a2f39
    .p2align 1, 0x0
W_System_7a0a2f39:
    # 'System'
    .short 83,121,115,116,101,109,0

    .section .rdata,"dr",discard,W_Settings_6d2a8d8e
    .globl W_Settings_6d2a8d8e
    .p2align 1, 0x0
W_Settings_6d2a8d8e:
    # 'Settings'
    .short 83,101,116,116,105,110,103,115,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.main_wndproc.tbtns:
    .quad W_Up_bd726de7
    .long 2001                            # 0x7d1
    .long 36                              # 0x24
    .quad W_Refr_8af8c116
    .long 2002                            # 0x7d2
    .long 42                              # 0x2a
    .quad W_Full_Screen_dffb47cb
    .long 2003                            # 0x7d3
    .long 74                              # 0x4a
    .quad W_Compare_b2d02582
    .long 2004                            # 0x7d4
    .long 64                              # 0x40
    .quad W_Slideshow_7e9bf2d3
    .long 2005                            # 0x7d5
    .long 68                              # 0x44
    .quad W_RotL_48b18c4f
    .long 2006                            # 0x7d6
    .long 42                              # 0x2a
    .quad W_RotR_e1efdbc6
    .long 2007                            # 0x7d7
    .long 42                              # 0x2a
    .quad W_Crop_183f3a8c
    .long 2008                            # 0x7d8
    .long 46                              # 0x2e
    .quad W_Draw_157d71b2
    .long 2009                            # 0x7d9
    .long 46                              # 0x2e
    .quad W_Batch_3ee9a475
    .long 2010                            # 0x7da
    .long 48                              # 0x30
    .quad W_Capture_bda5da02
    .long 2011                            # 0x7db
    .long 58                              # 0x3a
    .quad W_Print_f92cb113
    .long 2012                            # 0x7dc
    .long 44                              # 0x2c
    .quad W_System_7a0a2f39
    .long 2013                            # 0x7dd
    .long 56                              # 0x38
    .quad W_Settings_6d2a8d8e
    .long 2014                            # 0x7de
    .long 58                              # 0x3a

    .section .rdata,"dr",discard,W_BUTTON_474b80ab
    .globl W_BUTTON_474b80ab
    .p2align 1, 0x0
W_BUTTON_474b80ab:
    # 'BUTTON'
    .short 66,85,84,84,79,78,0

    .section .rdata,"dr",discard,W_EDIT_dadb7f0d
    .globl W_EDIT_dadb7f0d
    .p2align 1, 0x0
W_EDIT_dadb7f0d:
    # 'EDIT'
    .short 69,68,73,84,0

    .section .rdata,"dr",discard,W_Go_bbf0178a
    .globl W_Go_bbf0178a
    .p2align 2, 0x0
W_Go_bbf0178a:
    # 'Go'
    .short 71,111,0

    .section .rdata,"dr",discard,W_Filter_eb8a9fc1
    .globl W_Filter_eb8a9fc1
    .p2align 1, 0x0
W_Filter_eb8a9fc1:
    # 'Filter:'
    .short 70,105,108,116,101,114,58,0

    .section .rdata,"dr",discard,W_STATIC_65e68c48
    .globl W_STATIC_65e68c48
    .p2align 1, 0x0
W_STATIC_65e68c48:
    # 'STATIC'
    .short 83,84,65,84,73,67,0

    .section .rdata,"dr",discard,W_Tagged_Only_6023cf94
    .globl W_Tagged_Only_6023cf94
    .p2align 1, 0x0
W_Tagged_Only_6023cf94:
    # 'Tagged Only'
    .short 84,97,103,103,101,100,32,79,110,108,121,0

    .section .rdata,"dr",discard,W_COMBOBOX_64185edf
    .globl W_COMBOBOX_64185edf
    .p2align 1, 0x0
W_COMBOBOX_64185edf:
    # 'COMBOBOX'
    .short 67,79,77,66,79,66,79,88,0

    .section .rdata,"dr",discard,W_All_71fefd7f
    .globl W_All_71fefd7f
    .p2align 1, 0x0
W_All_71fefd7f:
    # 'All *'
    .short 65,108,108,32,42,0

    .section .rdata,"dr",discard,W_1_2f1f2585
    .globl W_1_2f1f2585
    .p2align 1, 0x0
W_1_2f1f2585:
    # '1*+'
    .short 49,42,43,0

    .section .rdata,"dr",discard,W_2_69f30e08
    .globl W_2_69f30e08
    .p2align 1, 0x0
W_2_69f30e08:
    # '2*+'
    .short 50,42,43,0

    .section .rdata,"dr",discard,W_3_fe199d1e
    .globl W_3_fe199d1e
    .p2align 1, 0x0
W_3_fe199d1e:
    # '3*+'
    .short 51,42,43,0

    .section .rdata,"dr",discard,W_4_cc556af9
    .globl W_4_cc556af9
    .p2align 1, 0x0
W_4_cc556af9:
    # '4*+'
    .short 52,42,43,0

    .section .rdata,"dr",discard,W_5_a08c15d3
    .globl W_5_a08c15d3
    .p2align 2, 0x0
W_5_a08c15d3:
    # '5*'
    .short 53,42,0

    .section .rdata,"dr",discard,W_Sort_Name_7184f9f9
    .globl W_Sort_Name_7184f9f9
    .p2align 1, 0x0
W_Sort_Name_7184f9f9:
    # 'Sort: Name'
    .short 83,111,114,116,58,32,78,97,109,101,0

    .section .rdata,"dr",discard,W_Sort_Modified_386d1d26
    .globl W_Sort_Modified_386d1d26
    .p2align 1, 0x0
W_Sort_Modified_386d1d26:
    # 'Sort: Modified'
    .short 83,111,114,116,58,32,77,111,100,105,102,105,101,100,0

    .section .rdata,"dr",discard,W_Sort_Size_3f89efa5
    .globl W_Sort_Size_3f89efa5
    .p2align 1, 0x0
W_Sort_Size_3f89efa5:
    # 'Sort: Size'
    .short 83,111,114,116,58,32,83,105,122,101,0

    .section .rdata,"dr",discard,W_Sort_Type_90f75c66
    .globl W_Sort_Type_90f75c66
    .p2align 1, 0x0
W_Sort_Type_90f75c66:
    # 'Sort: Type'
    .short 83,111,114,116,58,32,84,121,112,101,0

    .section .rdata,"dr",discard,W_Sort_Rating_703ce1ce
    .globl W_Sort_Rating_703ce1ce
    .p2align 1, 0x0
W_Sort_Rating_703ce1ce:
    # 'Sort: Rating'
    .short 83,111,114,116,58,32,82,97,116,105,110,103,0

    .section .rdata,"dr",discard,W_Sort_Custom_0261665c
    .globl W_Sort_Custom_0261665c
    .p2align 1, 0x0
W_Sort_Custom_0261665c:
    # 'Sort: Custom'
    .short 83,111,114,116,58,32,67,117,115,116,111,109,0

    .section .rdata,"dr",discard,W_Desc_5125aa89
    .globl W_Desc_5125aa89
    .p2align 1, 0x0
W_Desc_5125aa89:
    # 'Desc'
    .short 68,101,115,99,0

    .section .rdata,"dr",discard,W_Asc_c3740867
    .globl W_Asc_c3740867
    .p2align 1, 0x0
W_Asc_c3740867:
    # 'Asc'
    .short 65,115,99,0

    .section .rdata,"dr",discard,W_Thumb_38545e9f
    .globl W_Thumb_38545e9f
    .p2align 1, 0x0
W_Thumb_38545e9f:
    # 'Thumb:'
    .short 84,104,117,109,98,58,0

    .section .rdata,"dr",discard,W_msctls_trackbar32_5860ba6e
    .globl W_msctls_trackbar32_5860ba6e
    .p2align 1, 0x0
W_msctls_trackbar32_5860ba6e:
    # 'msctls_trackbar32'
    .short 109,115,99,116,108,115,95,116,114,97,99,107,98,97,114,51
    .short 50,0

    .section .rdata,"dr",discard,W_SysTreeView32_d6a31fdb
    .globl W_SysTreeView32_d6a31fdb
    .p2align 1, 0x0
W_SysTreeView32_d6a31fdb:
    # 'SysTreeView32'
    .short 83,121,115,84,114,101,101,86,105,101,119,51,50,0

    .section .rdata,"dr",discard,W_ImmersiveColorSet_714dc195
    .globl W_ImmersiveColorSet_714dc195
    .p2align 1, 0x0
W_ImmersiveColorSet_714dc195:
    # 'ImmersiveColorSet'
    .short 73,109,109,101,114,115,105,118,101,67,111,108,111,114,83,101
    .short 116,0

    .section .rdata,"dr",discard,W_Set_Root_Here_a9a9ab1e
    .globl W_Set_Root_Here_a9a9ab1e
    .p2align 1, 0x0
W_Set_Root_Here_a9a9ab1e:
    # 'Set Root Here'
    .short 83,101,116,32,82,111,111,116,32,72,101,114,101,0

    .section .rdata,"dr",discard,W_Reset_Root_to_Computer_b3b6b3a2
    .globl W_Reset_Root_to_Computer_b3b6b3a2
    .p2align 1, 0x0
W_Reset_Root_to_Computer_b3b6b3a2:
    # 'Reset Root to Computer'
    .short 82,101,115,101,116,32,82,111,111,116,32,116,111,32,67,111
    .short 109,112,117,116,101,114,0

    .section .rdata,"dr",discard,W_Add_to_Favorites_39114297
    .globl W_Add_to_Favorites_39114297
    .p2align 1, 0x0
W_Add_to_Favorites_39114297:
    # 'Add to Favorites'
    .short 65,100,100,32,116,111,32,70,97,118,111,114,105,116,101,115
    .short 0

    .section .rdata,"dr",discard,W_Open_in_Explorer_e634c326
    .globl W_Open_in_Explorer_e634c326
    .p2align 1, 0x0
W_Open_in_Explorer_e634c326:
    # 'Open in Explorer'
    .short 79,112,101,110,32,105,110,32,69,120,112,108,111,114,101,114
    .short 0

    .section .rdata,"dr",discard,W_Images_jpg_jpeg_png_bmp_gif_tif__086474fd
    .globl W_Images_jpg_jpeg_png_bmp_gif_tif__086474fd
    .p2align 1, 0x0
W_Images_jpg_jpeg_png_bmp_gif_tif__086474fd:
    # 'Images\x00*.jpg;*.jpeg;*.png;*.bmp;*.gif;*.tif;*.tiff;*.webp;*.heic;*.ico;*.tga;*.pcx;*.psd;*.psb;*.cr2;*.nef;*.arw;*.dng\x00Photoshop (*.psd;*.psb)\x00*.psd;*.psb\x00All Files\x00*.*'
    .short 73,109,97,103,101,115,0,42,46,106,112,103,59,42,46,106
    .short 112,101,103,59,42,46,112,110,103,59,42,46,98,109,112,59
    .short 42,46,103,105,102,59,42,46,116,105,102,59,42,46,116,105
    .short 102,102,59,42,46,119,101,98,112,59,42,46,104,101,105,99
    .short 59,42,46,105,99,111,59,42,46,116,103,97,59,42,46,112
    .short 99,120,59,42,46,112,115,100,59,42,46,112,115,98,59,42
    .short 46,99,114,50,59,42,46,110,101,102,59,42,46,97,114,119
    .short 59,42,46,100,110,103,0,80,104,111,116,111,115,104,111,112
    .short 32,40,42,46,112,115,100,59,42,46,112,115,98,41,0,42
    .short 46,112,115,100,59,42,46,112,115,98,0,65,108,108,32,70
    .short 105,108,101,115,0,42,46,42,0,0

    .section .rdata,"dr",discard,W_s_a57a5573
    .globl W_s_a57a5573
    .p2align 1, 0x0
W_s_a57a5573:
    # '"%s"'
    .short 34,37,115,34,0

    .section .rdata,"dr",discard,W_open_e494eeef
    .globl W_open_e494eeef
    .p2align 1, 0x0
W_open_e494eeef:
    # 'open'
    .short 111,112,101,110,0

    .section .rdata,"dr",discard,W_Copy_To_Folder_0a1e1e07
    .globl W_Copy_To_Folder_0a1e1e07
    .p2align 1, 0x0
W_Copy_To_Folder_0a1e1e07:
    # 'Copy To Folder'
    .short 67,111,112,121,32,84,111,32,70,111,108,100,101,114,0

    .section .rdata,"dr",discard,W_Move_To_Folder_2eac5d48
    .globl W_Move_To_Folder_2eac5d48
    .p2align 1, 0x0
W_Move_To_Folder_2eac5d48:
    # 'Move To Folder'
    .short 77,111,118,101,32,84,111,32,70,111,108,100,101,114,0

    .section .rdata,"dr",discard,W_s_s_7b622107
    .globl W_s_s_7b622107
    .p2align 1, 0x0
W_s_s_7b622107:
    # '%s\\%s'
    .short 37,115,92,37,115,0

    .section .rdata,"dr",discard,W_New_filename_c0996587
    .globl W_New_filename_c0996587
    .p2align 1, 0x0
W_New_filename_c0996587:
    # 'New filename:'
    .short 78,101,119,32,102,105,108,101,110,97,109,101,58,0

    .section .rdata,"dr",discard,W_Rename_Image_ae346bbb
    .globl W_Rename_Image_ae346bbb
    .p2align 1, 0x0
W_Rename_Image_ae346bbb:
    # 'Rename Image'
    .short 82,101,110,97,109,101,32,73,109,97,103,101,0

    .section .rdata,"dr",discard,W_Confirm_Delete_f6fd8c85
    .globl W_Confirm_Delete_f6fd8c85
    .p2align 1, 0x0
W_Confirm_Delete_f6fd8c85:
    # 'Confirm Delete'
    .short 67,111,110,102,105,114,109,32,68,101,108,101,116,101,0

    .section .rdata,"dr",discard,W_Delete_selected_image_s_155be9ec
    .globl W_Delete_selected_image_s_155be9ec
    .p2align 1, 0x0
W_Delete_selected_image_s_155be9ec:
    # 'Delete selected image(s)?'
    .short 68,101,108,101,116,101,32,115,101,108,101,99,116,101,100,32
    .short 105,109,97,103,101,40,115,41,63,0

    .section .rdata,"dr",discard,W_Some_files_could_not_be_deleted_94cc8980
    .globl W_Some_files_could_not_be_deleted_94cc8980
    .p2align 1, 0x0
W_Some_files_could_not_be_deleted_94cc8980:
    # 'Some files could not be deleted.'
    .short 83,111,109,101,32,102,105,108,101,115,32,99,111,117,108,100
    .short 32,110,111,116,32,98,101,32,100,101,108,101,116,101,100,46
    .short 0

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

    .section .rdata,"dr",discard,W_Dual_Monitor_5b8385e3
    .globl W_Dual_Monitor_5b8385e3
    .p2align 1, 0x0
W_Dual_Monitor_5b8385e3:
    # 'Dual Monitor'
    .short 68,117,97,108,32,77,111,110,105,116,111,114,0

    .section .rdata,"dr",discard,W_Only_one_monitor_detected_cebe31fb
    .globl W_Only_one_monitor_detected_cebe31fb
    .p2align 1, 0x0
W_Only_one_monitor_detected_cebe31fb:
    # 'Only one monitor detected.'
    .short 79,110,108,121,32,111,110,101,32,109,111,110,105,116,111,114
    .short 32,100,101,116,101,99,116,101,100,46,0

    .section .rdata,"dr",discard,W_Could_not_save_tags_or_ratings_f02406f2
    .globl W_Could_not_save_tags_or_ratings_f02406f2
    .p2align 1, 0x0
W_Could_not_save_tags_or_ratings_f02406f2:
    # 'Could not save tags or ratings.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 97,103,115,32,111,114,32,114,97,116,105,110,103,115,46,0

    .section .rdata,"dr",discard,W_Select_2_to_4_images_to_compare_d367761e
    .globl W_Select_2_to_4_images_to_compare_d367761e
    .p2align 1, 0x0
W_Select_2_to_4_images_to_compare_d367761e:
    # 'Select 2 to 4 images to compare.'
    .short 83,101,108,101,99,116,32,50,32,116,111,32,52,32,105,109
    .short 97,103,101,115,32,116,111,32,99,111,109,112,97,114,101,46
    .short 0

    .section .rdata,"dr",discard,W_Check_for_Updates_e1a93933
    .globl W_Check_for_Updates_e1a93933
    .p2align 1, 0x0
W_Check_for_Updates_e1a93933:
    # 'Check for Updates'
    .short 67,104,101,99,107,32,102,111,114,32,85,112,100,97,116,101
    .short 115,0

    .section .rdata,"dr",discard,W_No_published_GitHub_releases_fou_075c7a99
    .globl W_No_published_GitHub_releases_fou_075c7a99
    .p2align 1, 0x0
W_No_published_GitHub_releases_fou_075c7a99:
    # 'No published GitHub releases found yet (or repository is private without XIMAGE_GITHUB_TOKEN).'
    .short 78,111,32,112,117,98,108,105,115,104,101,100,32,71,105,116
    .short 72,117,98,32,114,101,108,101,97,115,101,115,32,102,111,117
    .short 110,100,32,121,101,116,32,40,111,114,32,114,101,112,111,115
    .short 105,116,111,114,121,32,105,115,32,112,114,105,118,97,116,101
    .short 32,119,105,116,104,111,117,116,32,88,73,77,65,71,69,95
    .short 71,73,84,72,85,66,95,84,79,75,69,78,41,46,0

    .section .rdata,"dr",discard,W_Thumbnail_cache_cleared_74930360
    .globl W_Thumbnail_cache_cleared_74930360
    .p2align 1, 0x0
W_Thumbnail_cache_cleared_74930360:
    # 'Thumbnail cache cleared.'
    .short 84,104,117,109,98,110,97,105,108,32,99,97,99,104,101,32
    .short 99,108,101,97,114,101,100,46,0

    .section .rdata,"dr",discard,W_About_xImageMachine_8e48df46
    .globl W_About_xImageMachine_8e48df46
    .p2align 1, 0x0
W_About_xImageMachine_8e48df46:
    # 'About xImageMachine'
    .short 65,98,111,117,116,32,120,73,109,97,103,101,77,97,99,104
    .short 105,110,101,0

    .section .rdata,"dr",discard,W_xImageMachine_v1_5_0_Desktop_ima_be5e9d0c
    .globl W_xImageMachine_v1_5_0_Desktop_ima_be5e9d0c
    .p2align 1, 0x0
W_xImageMachine_v1_5_0_Desktop_ima_be5e9d0c:
    # 'xImageMachine v1.5.0\n\nDesktop image browser, full-screen viewer, editor, batch converter, and slideshow studio for Windows x64.\n\n- Light, Dark, and Follow System themes (default: Follow System)\n- Updates for xImageMachine only\n- Native x86-64 machine code'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,118,49
    .short 46,53,46,48,10,10,68,101,115,107,116,111,112,32,105,109
    .short 97,103,101,32,98,114,111,119,115,101,114,44,32,102,117,108
    .short 108,45,115,99,114,101,101,110,32,118,105,101,119,101,114,44
    .short 32,101,100,105,116,111,114,44,32,98,97,116,99,104,32,99
    .short 111,110,118,101,114,116,101,114,44,32,97,110,100,32,115,108
    .short 105,100,101,115,104,111,119,32,115,116,117,100,105,111,32,102
    .short 111,114,32,87,105,110,100,111,119,115,32,120,54,52,46,10
    .short 10,45,32,76,105,103,104,116,44,32,68,97,114,107,44,32
    .short 97,110,100,32,70,111,108,108,111,119,32,83,121,115,116,101
    .short 109,32,116,104,101,109,101,115,32,40,100,101,102,97,117,108
    .short 116,58,32,70,111,108,108,111,119,32,83,121,115,116,101,109
    .short 41,10,45,32,85,112,100,97,116,101,115,32,102,111,114,32
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,111,110
    .short 108,121,10,45,32,78,97,116,105,118,101,32,120,56,54,45
    .short 54,52,32,109,97,99,104,105,110,101,32,99,111,100,101,0

    .section .rdata,"dr",discard,W_Pictures_e973272d
    .globl W_Pictures_e973272d
    .p2align 1, 0x0
W_Pictures_e973272d:
    # 'Pictures'
    .short 80,105,99,116,117,114,101,115,0

    .section .rdata,"dr",discard,W_Desktop_b9a10e25
    .globl W_Desktop_b9a10e25
    .p2align 1, 0x0
W_Desktop_b9a10e25:
    # 'Desktop'
    .short 68,101,115,107,116,111,112,0

    .section .rdata,"dr",discard,W_Documents_371b4261
    .globl W_Documents_371b4261
    .p2align 1, 0x0
W_Documents_371b4261:
    # 'Documents'
    .short 68,111,99,117,109,101,110,116,115,0

    .section .rdata,"dr",discard,W_s_s_2c070dad
    .globl W_s_s_2c070dad
    .p2align 1, 0x0
W_s_s_2c070dad:
    # '%s (%s)'
    .short 37,115,32,40,37,115,41,0

    .section .rdata,"dr",discard,W_s_Local_Disk_0d1aeac3
    .globl W_s_Local_Disk_0d1aeac3
    .p2align 1, 0x0
W_s_Local_Disk_0d1aeac3:
    # '%s (Local Disk)'
    .short 37,115,32,40,76,111,99,97,108,32,68,105,115,107,41,0

    .section .rdata,"dr",discard,W_Network_c_f781774c
    .globl W_Network_c_f781774c
    .p2align 1, 0x0
W_Network_c_f781774c:
    # 'Network\\%c'
    .short 78,101,116,119,111,114,107,92,37,99,0

    .section .rdata,"dr",discard,W_RemotePath_bba841cd
    .globl W_RemotePath_bba841cd
    .p2align 1, 0x0
W_RemotePath_bba841cd:
    # 'RemotePath'
    .short 82,101,109,111,116,101,80,97,116,104,0
    .lcomm query_network_drive_remote.pWNetGetConnectionW,8,8 # @query_network_drive_remote.pWNetGetConnectionW
    .lcomm query_network_drive_remote.mpr_tried,1 # @query_network_drive_remote.mpr_tried

    .section .rdata,"dr",discard,W_mpr_dll_841855b8
    .globl W_mpr_dll_841855b8
    .p2align 1, 0x0
W_mpr_dll_841855b8:
    # 'mpr.dll'
    .short 109,112,114,46,100,108,108,0

    .section .rdata,"dr",discard,A_WNetGetConnectionW_cbaf3455
    .globl A_WNetGetConnectionW_cbaf3455
    .p2align 1, 0x0
A_WNetGetConnectionW_cbaf3455:
    .asciz	"WNetGetConnectionW"

    .section .rdata,"dr",discard,W_Auto_Update_5bab3779
    .globl W_Auto_Update_5bab3779
    .p2align 1, 0x0
W_Auto_Update_5bab3779:
    # 'Auto-Update'
    .short 65,117,116,111,45,85,112,100,97,116,101,0

    .section .rdata,"dr",discard,W_Download_failed_Opening_GitHub_r_e16d179d
    .globl W_Download_failed_Opening_GitHub_r_e16d179d
    .p2align 1, 0x0
W_Download_failed_Opening_GitHub_r_e16d179d:
    # 'Download failed. Opening GitHub release page instead.'
    .short 68,111,119,110,108,111,97,100,32,102,97,105,108,101,100,46
    .short 32,79,112,101,110,105,110,103,32,71,105,116,72,117,98,32
    .short 114,101,108,101,97,115,101,32,112,97,103,101,32,105,110,115
    .short 116,101,97,100,46,0

    .section .rdata,"dr",discard,W_1_5_0_d874afe2
    .globl W_1_5_0_d874afe2
    .p2align 1, 0x0
W_1_5_0_d874afe2:
    # '1.5.0'
    .short 49,46,53,46,48,0

    .section .rdata,"dr",discard,W_No_newer_xImageMachine_package_i_04bae6a7
    .globl W_No_newer_xImageMachine_package_i_04bae6a7
    .p2align 1, 0x0
W_No_newer_xImageMachine_package_i_04bae6a7:
    # 'No newer xImageMachine package is available for v%s.'
    .short 78,111,32,110,101,119,101,114,32,120,73,109,97,103,101,77
    .short 97,99,104,105,110,101,32,112,97,99,107,97,103,101,32,105
    .short 115,32,97,118,97,105,108,97,98,108,101,32,102,111,114,32
    .short 118,37,115,46,0

    .section .rdata,"dr",discard,W_s_s_f667551f
    .globl W_s_s_f667551f
    .p2align 1, 0x0
W_s_s_f667551f:
    # '%s%s'
    .short 37,115,37,115,0

    .section .rdata,"dr",discard,W_xImageMachine_s_7a4d8f11
    .globl W_xImageMachine_s_7a4d8f11
    .p2align 1, 0x0
W_xImageMachine_s_7a4d8f11:
    # 'xImageMachine - %s'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,45,32
    .short 37,115,0

    .section .rdata,"dr",discard,W_s_Capture_04d_02d_02d_02d_02d_02_ec5ab82e
    .globl W_s_Capture_04d_02d_02d_02d_02d_02_ec5ab82e
    .p2align 1, 0x0
W_s_Capture_04d_02d_02d_02d_02d_02_ec5ab82e:
    # '%s\\Capture_%04d%02d%02d_%02d%02d%02d.png'
    .short 37,115,92,67,97,112,116,117,114,101,95,37,48,52,100,37
    .short 48,50,100,37,48,50,100,95,37,48,50,100,37,48,50,100
    .short 37,48,50,100,46,112,110,103,0
    .globl _fltused
