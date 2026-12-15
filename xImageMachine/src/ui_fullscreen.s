# xImageMachine | Windows x64
# Full-screen viewing, panels, frame timing and secondary display.
# Local jumps use labels so the assembler can choose 8-bit or 32-bit offsets.

    .def @feat.00; .scl 3; .type 0; .endef
    .globl @feat.00
@feat.00 = 0
    .file "ui_fullscreen.s"

# xui_fullscreen_confirm_edits
    .def xui_fullscreen_confirm_edits; .scl 2; .type 32; .endef
    .text
    .globl xui_fullscreen_confirm_edits
    .p2align 2
xui_fullscreen_confirm_edits:
    .seh_proc xui_fullscreen_confirm_edits
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_active_fs-.-4 # mov rcx, qword ptr [rip + g_active_fs]
    .byte 0x40,0xb6,0x01                       # mov sil, 1
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB0_9
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB0_9
    .byte 0x48,0x8b,0x3d ; .long g_active_fs-.-4 # mov rdi, qword ptr [rip + g_active_fs]
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB0_9
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB0_9
    .byte 0x80,0xb8,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rax + 1564], 1
    jne .LBB0_9
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x48,0x81,0xc2,0x20,0x02,0x00,0x00   # add rdx, 544
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB0_6
    .byte 0x80,0xbb,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rbx + 1564], 0
    jne .LBB0_9
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    jmp .LBB0_9
.LBB0_6:
    .byte 0x31,0xf6                            # xor esi, esi
.LBB0_9:
    .byte 0x89,0xf0                            # mov eax, esi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_fullscreen_get_active
    .def xui_fullscreen_get_active; .scl 2; .type 32; .endef
    .globl xui_fullscreen_get_active
    .p2align 2
xui_fullscreen_get_active:
    .seh_proc xui_fullscreen_get_active
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_active_fs-.-4 # mov rcx, qword ptr [rip + g_active_fs]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB1_4
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB1_4
    .byte 0x48,0x8b,0x05 ; .long g_active_fs-.-4 # mov rax, qword ptr [rip + g_active_fs]
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB1_4:
    .byte 0x31,0xc0                            # xor eax, eax
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_fullscreen_close_active
    .def xui_fullscreen_close_active; .scl 2; .type 32; .endef
    .globl xui_fullscreen_close_active
    .p2align 2
xui_fullscreen_close_active:
    .seh_proc xui_fullscreen_close_active
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x8b,0x0d ; .long g_active_fs-.-4 # mov rcx, qword ptr [rip + g_active_fs]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB2_2
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB2_2
    .byte 0x48,0x8b,0x0d ; .long g_active_fs-.-4 # mov rcx, qword ptr [rip + g_active_fs]
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB2_2:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_fullscreen_get_last_path(out, cap)
    .def xui_fullscreen_get_last_path; .scl 2; .type 32; .endef
    .globl xui_fullscreen_get_last_path
    .p2align 2
xui_fullscreen_get_last_path:
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB3_2
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB3_2
    .byte 0x4c,0x8d,0x05 ; .long g_last_fs_path-.-4 # lea r8, [rip + g_last_fs_path]
    .byte 0xe9 ; .long wcscpy_s-.-4            # jmp wcscpy_s
.LBB3_2:
    .byte 0xc3                                 # ret

# xui_fullscreen_was_modified
    .def xui_fullscreen_was_modified; .scl 2; .type 32; .endef
    .globl xui_fullscreen_was_modified
    .p2align 2
xui_fullscreen_was_modified:
    .byte 0x0f,0xb6,0x05 ; .long g_fs_folder_modified-.-4 # movzx eax, byte ptr [rip + g_fs_folder_modified]
    .byte 0xc3                                 # ret

# xui_fullscreen_take_last_image(out_path, cap)
    .def xui_fullscreen_take_last_image; .scl 2; .type 32; .endef
    .globl xui_fullscreen_take_last_image
    .p2align 2
xui_fullscreen_take_last_image:
    .seh_proc xui_fullscreen_take_last_image
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x48,0x83,0xec,0x20                  # sub rsp, 32
    .seh_stackalloc 32
    .seh_endprologue
    .byte 0x48,0x8b,0x35 ; .long g_last_fs_img-.-4 # mov rsi, qword ptr [rip + g_last_fs_img]
    .byte 0x48,0xc7,0x05 ; .long g_last_fs_img-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_last_fs_img], 0
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc0                       # sete al
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x08,0xc0                       # or r8b, al
    jne .LBB5_2
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    .byte 0x48,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea rax, [rip + A_data_66d982d3]
    .byte 0x4c,0x8d,0x05 ; .long g_last_fs_img_path-.-4 # lea r8, [rip + g_last_fs_img_path]
    .byte 0x4c,0x0f,0x44,0xc0                  # cmove r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB5_2:
    .byte 0x66,0xc7,0x05 ; .long g_last_fs_img_path-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_last_fs_img_path], 0
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x20                  # add rsp, 32
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_fullscreen_open(owner, paths, count, start_idx, folder, monitor_rect)
    .def xui_fullscreen_open; .scl 2; .type 32; .endef
    .globl xui_fullscreen_open
    .p2align 2
xui_fullscreen_open:
    .seh_proc xui_fullscreen_open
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
    .seh_endprologue
    .byte 0x44,0x89,0xcd                       # mov ebp, r9d
    .byte 0x45,0x89,0xc7                       # mov r15d, r8d
    .byte 0x49,0x89,0xd6                       # mov r14, rdx
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0x4c,0x8b,0xa4,0x24,0x50,0x01,0x00,0x00 # mov r12, qword ptr [rsp + 336]
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long register_fs_class-.-4   # call register_fs_class
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x00,0x07,0x00,0x00             # mov edx, 1792
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x44,0x89,0x78,0x08                  # mov dword ptr [rax + 8], r15d
    .byte 0x89,0x68,0x0c                       # mov dword ptr [rax + 12], ebp
    .byte 0x4d,0x85,0xe4                       # test r12, r12
    je .LBB6_2
    .byte 0x48,0x8d,0x4b,0x14                  # lea rcx, [rbx + 20]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB6_2:
    .byte 0x48,0x8b,0xb4,0x24,0x58,0x01,0x00,0x00 # mov rsi, qword ptr [rsp + 344]
    .byte 0x45,0x85,0xff                       # test r15d, r15d
    jle .LBB6_5
    .byte 0x45,0x89,0xfc                       # mov r12d, r15d
    .byte 0xba,0x08,0x00,0x00,0x00             # mov edx, 8
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0x48,0x89,0x03                       # mov qword ptr [rbx], rax
    .byte 0x31,0xff                            # xor edi, edi
.LBB6_4:  # inner loop
    .byte 0x49,0x8b,0x0c,0xfe                  # mov rcx, qword ptr [r14 + 8*rdi]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x8b,0x0b                       # mov rcx, qword ptr [rbx]
    .byte 0x48,0x89,0x04,0xf9                  # mov qword ptr [rcx + 8*rdi], rax
    .byte 0x48,0xff,0xc7                       # inc rdi
    .byte 0x49,0x39,0xfc                       # cmp r12, rdi
    jne .LBB6_4
.LBB6_5:
    .byte 0x4c,0x8b,0x2d ; .long __imp_GetSystemMetrics-.-4 # mov r13, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0x31,0xff                            # xor edi, edi
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x41,0x89,0xc4                       # mov r12d, eax
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0x41,0xff,0xd5                       # call r13
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_6
    .byte 0x8b,0x06                            # mov eax, dword ptr [rsi]
    .byte 0x8b,0x7e,0x04                       # mov edi, dword ptr [rsi + 4]
    .byte 0x44,0x8b,0x66,0x08                  # mov r12d, dword ptr [rsi + 8]
    .byte 0x89,0x44,0x24,0x6c                  # mov dword ptr [rsp + 108], eax
    .byte 0x41,0x29,0xc4                       # sub r12d, eax
    .byte 0x44,0x8b,0x6e,0x0c                  # mov r13d, dword ptr [rsi + 12]
    .byte 0x41,0x29,0xfd                       # sub r13d, edi
    jmp .LBB6_8
.LBB6_6:
    .byte 0x41,0x89,0xc5                       # mov r13d, eax
    .byte 0xc7,0x44,0x24,0x6c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 108], 0
.LBB6_8:
    .byte 0x48,0x8b,0x74,0x24,0x70             # mov rsi, qword ptr [rsp + 112]
    .byte 0x66,0xc7,0x05 ; .long g_last_fs_path-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_last_fs_path], 0
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x00 # mov byte ptr [rip + g_fs_folder_modified], 0
    .byte 0x48,0x8b,0x0d ; .long g_last_fs_img-.-4 # mov rcx, qword ptr [rip + g_last_fs_img]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x05 ; .long g_last_fs_img-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_last_fs_img], 0
    .byte 0x66,0xc7,0x05 ; .long g_last_fs_img_path-.-6 ; .byte 0x00,0x00 # mov word ptr [rip + g_last_fs_img_path], 0
    .byte 0x85,0xed                            # test ebp, ebp
    .byte 0x0f,0x98,0xc0                       # sets al
    .byte 0x44,0x39,0xfd                       # cmp ebp, r15d
    .byte 0x0f,0x9d,0xc1                       # setge cl
    .byte 0x08,0xc1                            # or cl, al
    jne .LBB6_11
    .byte 0x89,0xe8                            # mov eax, ebp
    .byte 0x4d,0x8b,0x04,0xc6                  # mov r8, qword ptr [r14 + 8*rax]
    .byte 0x4d,0x85,0xc0                       # test r8, r8
    je .LBB6_11
    .byte 0x48,0x8d,0x0d ; .long g_last_fs_path-.-4 # lea rcx, [rip + g_last_fs_path]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB6_11:
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_12
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0xc1,0xe1,0x12                       # shl ecx, 18
    .byte 0x83,0xc9,0x08                       # or ecx, 8
    jmp .LBB6_14
.LBB6_12:
    .byte 0xb9,0x08,0x00,0x04,0x00             # mov ecx, 262152
.LBB6_14:
    .byte 0x48,0x89,0x5c,0x24,0x58             # mov qword ptr [rsp + 88], rbx
    .byte 0x48,0x8b,0x44,0x24,0x78             # mov rax, qword ptr [rsp + 120]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x44,0x89,0x6c,0x24,0x38             # mov dword ptr [rsp + 56], r13d
    .byte 0x44,0x89,0x64,0x24,0x30             # mov dword ptr [rsp + 48], r12d
    .byte 0x89,0x7c,0x24,0x28                  # mov dword ptr [rsp + 40], edi
    .byte 0x8b,0x44,0x24,0x6c                  # mov eax, dword ptr [rsp + 108]
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineFullScreenClass_044c2a87-.-4 # lea rdx, [rip + W_xImageMachineFullScreenClass_044c2a87]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_Full_Screen_f8f3f32d-.-4 # lea r8, [rip + W_xImageMachine_Full_Screen_f8f3f32d]
    .byte 0x41,0xb9,0x00,0x00,0x00,0x90        # mov r9d, -1879048192
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x48,0x89,0x05 ; .long g_active_fs-.-4 # mov qword ptr [rip + g_active_fs], rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_BringWindowToTop-.-4 # call qword ptr [rip + __imp_BringWindowToTop]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetActiveWindow-.-4 # call qword ptr [rip + __imp_SetActiveWindow]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_16
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
.LBB6_16:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_29
    .byte 0x48,0x8d,0x9c,0x24,0xb0,0x00,0x00,0x00 # lea rbx, [rsp + 176]
    .byte 0x4c,0x8b,0x35 ; .long __imp_GetMessageW-.-4 # mov r14, qword ptr [rip + __imp_GetMessageW]
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetWindowLongPtrW-.-4 # mov r15, qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x8b,0x2d ; .long __imp_IsWindow-.-4 # mov rbp, qword ptr [rip + __imp_IsWindow]
    .byte 0x4c,0x8b,0x25 ; .long __imp_TranslateMessage-.-4 # mov r12, qword ptr [rip + __imp_TranslateMessage]
    .byte 0x4c,0x8b,0x2d ; .long __imp_DispatchMessageW-.-4 # mov r13, qword ptr [rip + __imp_DispatchMessageW]
    jmp .LBB6_18
.LBB6_27:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x41,0xff,0xd5                       # call r13
.LBB6_28:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0xd5                            # call rbp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_29
.LBB6_18:  # inner loop
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_29
    .byte 0x81,0xbc,0x24,0xb8,0x00,0x00,0x00,0x00,0x01,0x00,0x00 # cmp dword ptr [rsp + 184], 256
    jne .LBB6_27
    .byte 0x48,0x8b,0x94,0x24,0xb0,0x00,0x00,0x00 # mov rdx, qword ptr [rsp + 176]
    .byte 0x48,0x39,0xfa                       # cmp rdx, rdi
    je .LBB6_22
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_IsChild-.-4  # call qword ptr [rip + __imp_IsChild]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_27
.LBB6_22:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_24
    .byte 0x48,0x8b,0x80,0x78,0x06,0x00,0x00   # mov rax, qword ptr [rax + 1656]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB6_24
    .byte 0x4c,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 192]
    .byte 0x48,0x39,0x84,0x24,0xb0,0x00,0x00,0x00 # cmp qword ptr [rsp + 176], rax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x49,0x83,0xf8,0x1b                  # cmp r8, 27
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x08,0xc1                            # or cl, al
    .byte 0x80,0xf9,0x01                       # cmp cl, 1
    jne .LBB6_27
    jmp .LBB6_26
.LBB6_24:
    .byte 0x4c,0x8b,0x84,0x24,0xc0,0x00,0x00,0x00 # mov r8, qword ptr [rsp + 192]
.LBB6_26:
    .byte 0x4c,0x8b,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov r9, qword ptr [rsp + 200]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0x00,0x01,0x00,0x00             # mov edx, 256
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB6_28
.LBB6_29:
    .byte 0x48,0x39,0x3d ; .long g_active_fs-.-4 # cmp qword ptr [rip + g_active_fs], rdi
    jne .LBB6_31
    .byte 0x48,0xc7,0x05 ; .long g_active_fs-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_active_fs], 0
.LBB6_31:
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb8,0x12,0x00,0x00,0x00        # mov r8d, 18
    .byte 0x41,0xb9,0x12,0x00,0x00,0x00        # mov r9d, 18
    .byte 0xff,0x15 ; .long __imp_PeekMessageW-.-4 # call qword ptr [rip + __imp_PeekMessageW]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB6_35
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
    .byte 0x85,0xff                            # test edi, edi
    jne .LBB6_35
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_IsWindowVisible-.-4 # call qword ptr [rip + __imp_IsWindowVisible]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB6_35
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetForegroundWindow-.-4 # call qword ptr [rip + __imp_SetForegroundWindow]
.LBB6_35:
    .byte 0x48,0x8b,0x84,0x24,0xe0,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 224]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB6_37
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
.LBB6_37:
    .byte 0x48,0x8b,0x8c,0x24,0xe0,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 224]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# register_fs_class(hInst)
    .def register_fs_class; .scl 3; .type 32; .endef
    .p2align 2
register_fs_class:
    .seh_proc register_fs_class
    .byte 0x41,0x56                            # push r14
    .seh_pushreg r14
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x81,0xec,0x88,0x00,0x00,0x00   # sub rsp, 136
    .seh_stackalloc 136
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rax
    .byte 0x80,0x3d ; .long register_fs_class.done-.-5 ; .byte 0x00 # cmp byte ptr [rip + register_fs_class.done], 0
    jne .LBB7_2
    .byte 0xc6,0x05 ; .long register_fs_class.done-.-5 ; .byte 0x01 # mov byte ptr [rip + register_fs_class.done], 1
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x29,0x44,0x24,0x30             # movaps xmmword ptr [rsp + 48], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x40             # movaps xmmword ptr [rsp + 64], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x60             # movaps xmmword ptr [rsp + 96], xmm0
    .byte 0x0f,0x29,0x44,0x24,0x50             # movaps xmmword ptr [rsp + 80], xmm0
    .byte 0xc7,0x44,0x24,0x30,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 80
    .byte 0x48,0x8d,0x05 ; .long fs_wndproc-.-4 # lea rax, [rip + fs_wndproc]
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x48,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], rcx
    .byte 0x48,0x8b,0x1d ; .long __imp_GetSystemMetrics-.-4 # mov rbx, qword ptr [rip + __imp_GetSystemMetrics]
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0xb9,0x0c,0x00,0x00,0x00             # mov ecx, 12
    .byte 0xff,0xd3                            # call rbx
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0xb9,0x0b,0x00,0x00,0x00             # mov ecx, 11
    .byte 0xff,0xd3                            # call rbx
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x4c,0x8b,0x35 ; .long __imp_LoadImageW-.-4 # mov r14, qword ptr [rip + __imp_LoadImageW]
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0xb9,0x32,0x00,0x00,0x00             # mov ecx, 50
    .byte 0xff,0xd3                            # call rbx
    .byte 0x89,0xc7                            # mov edi, eax
    .byte 0xb9,0x31,0x00,0x00,0x00             # mov ecx, 49
    .byte 0xff,0xd3                            # call rbx
    .byte 0x89,0x7c,0x24,0x20                  # mov dword ptr [rsp + 32], edi
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xba,0x65,0x00,0x00,0x00             # mov edx, 101
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0xff,0xd6                       # call r14
    .byte 0x48,0x89,0x44,0x24,0x78             # mov qword ptr [rsp + 120], rax
    .byte 0xba,0x00,0x7f,0x00,0x00             # mov edx, 32512
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_LoadCursorW-.-4 # call qword ptr [rip + __imp_LoadCursorW]
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0xb9,0x04,0x00,0x00,0x00             # mov ecx, 4
    .byte 0xff,0x15 ; .long __imp_GetStockObject-.-4 # call qword ptr [rip + __imp_GetStockObject]
    .byte 0x48,0x89,0x44,0x24,0x60             # mov qword ptr [rsp + 96], rax
    .byte 0x48,0x8d,0x05 ; .long W_xImageMachineFullScreenClass_044c2a87-.-4 # lea rax, [rip + W_xImageMachineFullScreenClass_044c2a87]
    .byte 0x48,0x89,0x44,0x24,0x70             # mov qword ptr [rsp + 112], rax
    .byte 0x48,0x8d,0x4c,0x24,0x30             # lea rcx, [rsp + 48]
    .byte 0xff,0x15 ; .long __imp_RegisterClassExW-.-4 # call qword ptr [rip + __imp_RegisterClassExW]
.LBB7_2:
    .byte 0x48,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov rax, qword ptr [rsp + 128]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB7_4
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x88,0x00,0x00,0x00   # add rsp, 136
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB7_4:
    .byte 0x48,0x8b,0x8c,0x24,0x80,0x00,0x00,0x00 # mov rcx, qword ptr [rsp + 128]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# xui_fullscreen_open_mirror(owner, monitor_rect)
    .def xui_fullscreen_open_mirror; .scl 2; .type 32; .endef
    .globl xui_fullscreen_open_mirror
    .p2align 2
xui_fullscreen_open_mirror:
    .seh_proc xui_fullscreen_open_mirror
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x53                                 # push rbx
    .seh_pushreg rbx
    .byte 0x48,0x83,0xec,0x60                  # sub rsp, 96
    .seh_stackalloc 96
    .seh_endprologue
    .byte 0x48,0x89,0xd7                       # mov rdi, rdx
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_GetModuleHandleW-.-4 # call qword ptr [rip + __imp_GetModuleHandleW]
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long register_fs_class-.-4   # call register_fs_class
    .byte 0xb9,0x01,0x00,0x00,0x00             # mov ecx, 1
    .byte 0xba,0x00,0x07,0x00,0x00             # mov edx, 1792
    .byte 0xe8 ; .long calloc-.-4              # call calloc
    .byte 0xc6,0x80,0x30,0x06,0x00,0x00,0x01   # mov byte ptr [rax + 1584], 1
    .byte 0x8b,0x0f                            # mov ecx, dword ptr [rdi]
    .byte 0x8b,0x57,0x04                       # mov edx, dword ptr [rdi + 4]
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
    .byte 0x41,0x29,0xc8                       # sub r8d, ecx
    .byte 0x44,0x8b,0x4f,0x0c                  # mov r9d, dword ptr [rdi + 12]
    .byte 0x41,0x29,0xd1                       # sub r9d, edx
    .byte 0x48,0x89,0x44,0x24,0x58             # mov qword ptr [rsp + 88], rax
    .byte 0x48,0x89,0x5c,0x24,0x50             # mov qword ptr [rsp + 80], rbx
    .byte 0x48,0x89,0x74,0x24,0x40             # mov qword ptr [rsp + 64], rsi
    .byte 0x44,0x89,0x4c,0x24,0x38             # mov dword ptr [rsp + 56], r9d
    .byte 0x44,0x89,0x44,0x24,0x30             # mov dword ptr [rsp + 48], r8d
    .byte 0x89,0x54,0x24,0x28                  # mov dword ptr [rsp + 40], edx
    .byte 0x89,0x4c,0x24,0x20                  # mov dword ptr [rsp + 32], ecx
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineFullScreenClass_044c2a87-.-4 # lea rdx, [rip + W_xImageMachineFullScreenClass_044c2a87]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_Secondary_Monitor_66d272e4-.-4 # lea r8, [rip + W_xImageMachine_Secondary_Monitor_66d272e4]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x00,0x90        # mov r9d, -1879048192
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xe8 ; .long xtheme_apply_window-.-4 # call xtheme_apply_window
    .byte 0x48,0x89,0xf0                       # mov rax, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x60                  # add rsp, 96
    .byte 0x5b                                 # pop rbx
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
    .seh_endproc

# xui_fullscreen_mirror_show(fs_hwnd, path)
    .def xui_fullscreen_mirror_show; .scl 2; .type 32; .endef
    .globl xui_fullscreen_mirror_show
    .p2align 2
xui_fullscreen_mirror_show:
    .seh_proc xui_fullscreen_mirror_show
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB9_5
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0xff,0x15 ; .long __imp_IsWindow-.-4 # call qword ptr [rip + __imp_IsWindow]
    .byte 0x48,0x85,0xf6                       # test rsi, rsi
    je .LBB9_5
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB9_5
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_5
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB9_5
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xe9 ; .long ximg_free-.-4           # jmp ximg_free
.LBB9_5:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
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

# fs_wndproc(hwnd, msg, wp, lp)
    .def fs_wndproc; .scl 3; .type 32; .endef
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
fs_wndproc:
    .seh_proc fs_wndproc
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
    .byte 0xb8,0xa8,0x1a,0x00,0x00             # mov eax, 6824
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 6824
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x1a,0x00,0x00 # movaps xmmword ptr [rsp + 6800], xmm6
    .seh_savexmm xmm6, 6800
    .seh_endprologue
    .byte 0x4c,0x89,0xcb                       # mov rbx, r9
    .byte 0x4d,0x89,0xc6                       # mov r14, r8
    .byte 0x41,0x89,0xd7                       # mov r15d, edx
    .byte 0x49,0x89,0xcd                       # mov r13, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x88,0x1a,0x00,0x00 # mov qword ptr [rsp + 6792], rax
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0xff,0x15 ; .long __imp_GetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_GetWindowLongPtrW]
    .byte 0x48,0x89,0xc7                       # mov rdi, rax
    .byte 0x41,0x81,0xff,0x12,0x01,0x00,0x00   # cmp r15d, 274
    jg .LBB11_11
    .byte 0x41,0x83,0xff,0x0f                  # cmp r15d, 15
    jle .LBB11_15
    .byte 0x41,0x83,0xff,0x10                  # cmp r15d, 16
    je .LBB11_50
    .byte 0x41,0x81,0xff,0x00,0x01,0x00,0x00   # cmp r15d, 256
    je .LBB11_56
    .byte 0x41,0x81,0xff,0x11,0x01,0x00,0x00   # cmp r15d, 273
    jne .LBB11_152
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_152
    .byte 0x41,0x81,0xfe,0x69,0x10,0x01,0x00   # cmp r14d, 69737
    jne .LBB11_86
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0xba,0x88,0x01,0x00,0x00             # mov edx, 392
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB11_37
    .byte 0x44,0x39,0x47,0x08                  # cmp dword ptr [rdi + 8], r8d
    jle .LBB11_85
    .byte 0x44,0x39,0x47,0x0c                  # cmp dword ptr [rdi + 12], r8d
    je .LBB11_85
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    # kill: def $r8d killed $r8d killed $r8
    jmp .LBB11_74
.LBB11_11:
    .byte 0x41,0x8d,0x8f,0xf5,0x7f,0xff,0xff   # lea ecx, [r15 - 32779]
    .byte 0x83,0xf9,0x08                       # cmp ecx, 8
    ja .LBB11_34
    .byte 0x48,0x8d,0x15 ; .long .LJTI11_0-.-4 # lea rdx, [rip + .LJTI11_0]
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xe1                            # jmp rcx
.LBB11_13:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_85
.LBB11_14:
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
    .byte 0x41,0xff,0xc0                       # inc r8d
    jmp .LBB11_73
.LBB11_15:
    .byte 0x41,0x83,0xff,0x01                  # cmp r15d, 1
    je .LBB11_39
    .byte 0x41,0x83,0xff,0x02                  # cmp r15d, 2
    jne .LBB11_152
    .byte 0x4c,0x39,0x2d ; .long g_active_fs-.-4 # cmp qword ptr [rip + g_active_fs], r13
    jne .LBB11_19
    .byte 0x48,0xc7,0x05 ; .long g_active_fs-.-8 ; .byte 0x00,0x00,0x00,0x00 # mov qword ptr [rip + g_active_fs], 0
.LBB11_19:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_85
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xba,0x63,0x00,0x00,0x00             # mov edx, 99
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_KillTimer-.-4 # call qword ptr [rip + __imp_KillTimer]
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_24
    .byte 0x48,0x8d,0x9e,0x98,0x06,0x00,0x00   # lea rbx, [rsi + 1688]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xc6,0x87,0xc9,0x06,0x00,0x00,0x01   # mov byte ptr [rdi + 1737], 1
    .byte 0xff,0x87,0xcc,0x06,0x00,0x00        # inc dword ptr [rdi + 1740]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8d,0x8e,0xc0,0x06,0x00,0x00   # lea rcx, [rsi + 1728]
    .byte 0xff,0x15 ; .long __imp_WakeAllConditionVariable-.-4 # call qword ptr [rip + __imp_WakeAllConditionVariable]
    .byte 0x48,0x8b,0x8f,0xf8,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1784]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_23
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0xff,0x15 ; .long __imp_WaitForSingleObject-.-4 # call qword ptr [rip + __imp_WaitForSingleObject]
    .byte 0x48,0x8b,0x8f,0xf8,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1784]
    .byte 0xff,0x15 ; .long __imp_CloseHandle-.-4 # call qword ptr [rip + __imp_CloseHandle]
    .byte 0x48,0xc7,0x87,0xf8,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1784], 0
.LBB11_23:
    .byte 0x48,0x8b,0x8f,0xe0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1760]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xe0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1760], 0
    .byte 0x48,0x8b,0x8f,0xf0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1776]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xf0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1776], 0
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_DeleteCriticalSection-.-4 # call qword ptr [rip + __imp_DeleteCriticalSection]
    .byte 0xc6,0x87,0xc8,0x06,0x00,0x00,0x00   # mov byte ptr [rdi + 1736], 0
.LBB11_24:
    .byte 0x80,0xbf,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1584], 0
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    jne .LBB11_30
    .byte 0x48,0x83,0xbf,0x20,0x02,0x00,0x00,0x00 # cmp qword ptr [rdi + 544], 0
    je .LBB11_30
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_30
    .byte 0x80,0xbf,0x1d,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1565], 0
    jne .LBB11_30
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_30
    .byte 0x48,0x8d,0x99,0x14,0x04,0x00,0x00   # lea rbx, [rcx + 1044]
    .byte 0x48,0x8b,0x0d ; .long g_last_fs_img-.-4 # mov rcx, qword ptr [rip + g_last_fs_img]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0x8b,0x87,0x20,0x02,0x00,0x00   # mov rax, qword ptr [rdi + 544]
    .byte 0x48,0x89,0x05 ; .long g_last_fs_img-.-4 # mov qword ptr [rip + g_last_fs_img], rax
    .byte 0x48,0xc7,0x87,0x20,0x02,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 544], 0
    .byte 0x48,0x8d,0x0d ; .long g_last_fs_img_path-.-4 # lea rcx, [rip + g_last_fs_img_path]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
.LBB11_30:
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x83,0x7f,0x08,0x00                  # cmp dword ptr [rdi + 8], 0
    jle .LBB11_33
    .byte 0x31,0xf6                            # xor esi, esi
.LBB11_32:  # inner loop
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x8b,0x0c,0xf0                  # mov rcx, qword ptr [rax + 8*rsi]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0xff,0xc6                       # inc rsi
    .byte 0x48,0x63,0x47,0x08                  # movsxd rax, dword ptr [rdi + 8]
    .byte 0x48,0x39,0xc6                       # cmp rsi, rax
    jl .LBB11_32
.LBB11_33:
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    jmp .LBB11_85
.LBB11_34:
    .byte 0x41,0x81,0xff,0x13,0x01,0x00,0x00   # cmp r15d, 275
    je .LBB11_82
    .byte 0x41,0x81,0xff,0x38,0x01,0x00,0x00   # cmp r15d, 312
    jne .LBB11_152
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme-.-4        # mov edx, dword ptr [rip + g_theme]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+56-.-4 # mov rax, qword ptr [rip + g_theme+56]
    jmp .LBB11_37
.LBB11_39:
    .byte 0x48,0x8b,0x3b                       # mov rdi, qword ptr [rbx]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0xeb,0xff,0xff,0xff             # mov edx, -21
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xff,0x15 ; .long __imp_SetWindowLongPtrW-.-4 # call qword ptr [rip + __imp_SetWindowLongPtrW]
    .byte 0x48,0x8d,0x94,0x24,0x80,0x18,0x00,0x00 # lea rdx, [rsp + 6272]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x44,0x8b,0xbc,0x24,0x88,0x18,0x00,0x00 # mov r15d, dword ptr [rsp + 6280]
    .byte 0x44,0x8b,0xb4,0x24,0x8c,0x18,0x00,0x00 # mov r14d, dword ptr [rsp + 6284]
    .byte 0x48,0x8b,0x53,0x08                  # mov rdx, qword ptr [rbx + 8]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0xa1,0x0f,0x00,0x00        # mov r8d, 4001
    .byte 0xe8 ; .long xui_canvas_create-.-4   # call xui_canvas_create
    .byte 0x48,0x89,0x87,0x38,0x06,0x00,0x00   # mov qword ptr [rdi + 1592], rax
    .byte 0x44,0x89,0x74,0x24,0x20             # mov dword ptr [rsp + 32], r14d
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x89,0xf9                       # mov r9d, r15d
    .byte 0xff,0x15 ; .long __imp_MoveWindow-.-4 # call qword ptr [rip + __imp_MoveWindow]
    .byte 0x80,0xbf,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1584], 0
    jne .LBB11_48
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x41,0x8d,0x4f,0xe8                  # lea ecx, [r15 - 24]
    .byte 0x44,0x0f,0xb6,0x0d ; .long g_settings+823-.-4 # movzx r9d, byte ptr [rip + g_settings+823 (fs_show_filename)]
    .byte 0x41,0x83,0xc9,0x04                  # or r9d, 4
    .byte 0x41,0xc1,0xe1,0x1c                  # shl r9d, 28
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x4c,0x89,0x6c,0x24,0x40             # mov qword ptr [rsp + 64], r13
    .byte 0x89,0x4c,0x24,0x30                  # mov dword ptr [rsp + 48], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x16,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 22
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x0c,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 12
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x48,0x8b,0x2d ; .long __imp_CreateWindowExW-.-4 # mov rbp, qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x80,0x06,0x00,0x00   # mov qword ptr [rdi + 1664], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+120-.-4 # mov r8, qword ptr [rip + g_theme+120]
    .byte 0x48,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov rsi, qword ptr [rip + __imp_SendMessageW]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x80,0x10,0x00,0x00 # movaps xmmword ptr [rsp + 4224], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xc0,0x10,0x00,0x00 # movaps xmmword ptr [rsp + 4288], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xb0,0x10,0x00,0x00 # movaps xmmword ptr [rsp + 4272], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0xa0,0x10,0x00,0x00 # movaps xmmword ptr [rsp + 4256], xmm6
    .byte 0x0f,0x29,0xb4,0x24,0x90,0x10,0x00,0x00 # movaps xmmword ptr [rsp + 4240], xmm6
    .byte 0xc7,0x84,0x24,0x80,0x10,0x00,0x00,0x50,0x00,0x00,0x00 # mov dword ptr [rsp + 4224], 80
    .byte 0x48,0x8d,0x05 ; .long fs_panel_proc-.-4 # lea rax, [rip + fs_panel_proc]
    .byte 0x48,0x89,0x84,0x24,0x88,0x10,0x00,0x00 # mov qword ptr [rsp + 4232], rax
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x48,0x89,0x84,0x24,0x98,0x10,0x00,0x00 # mov qword ptr [rsp + 4248], rax
    .byte 0x4c,0x8d,0x25 ; .long W_xImageMachineFsFlyout_970fae31-.-4 # lea r12, [rip + W_xImageMachineFsFlyout_970fae31]
    .byte 0x4c,0x89,0xa4,0x24,0xc0,0x10,0x00,0x00 # mov qword ptr [rsp + 4288], r12
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x10,0x00,0x00 # lea rcx, [rsp + 4224]
    .byte 0xff,0x15 ; .long __imp_RegisterClassExW-.-4 # call qword ptr [rip + __imp_RegisterClassExW]
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x4c,0x89,0x6c,0x24,0x60             # mov qword ptr [rsp + 96], r13
    .byte 0x4c,0x89,0x6c,0x24,0x40             # mov qword ptr [rsp + 64], r13
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x6c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 108
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x41,0xbd,0x08,0x00,0x00,0x00        # mov r13d, 8
    .byte 0xb9,0x08,0x00,0x00,0x00             # mov ecx, 8
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x4c,0x8d,0x25 ; .long A_data_66d982d3-.-4 # lea r12, [rip + A_data_66d982d3]
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x41,0xb9,0x00,0x00,0x80,0x40        # mov r9d, 1082130432
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x40,0x06,0x00,0x00   # mov qword ptr [rdi + 1600], rax
    .byte 0x48,0x8b,0x4b,0x08                  # mov rcx, qword ptr [rbx + 8]
    .byte 0x4c,0x89,0x7c,0x24,0x78             # mov qword ptr [rsp + 120], r15
    .byte 0x41,0x8d,0x57,0xf0                  # lea edx, [r15 - 16]
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x89,0x54,0x24,0x30                  # mov dword ptr [rsp + 48], edx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x69,0x10,0x00,0x00 # mov qword ptr [rsp + 72], 4201
    .byte 0xc7,0x44,0x24,0x38,0x5c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 92
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 8
    .byte 0x48,0x8d,0x15 ; .long W_LISTBOX_38dfa9d3-.-4 # lea rdx, [rip + W_LISTBOX_38dfa9d3]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xe0                       # mov r8, r12
    .byte 0x41,0xb9,0x01,0x02,0x10,0x50        # mov r9d, 1343226369
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x60,0x06,0x00,0x00   # mov qword ptr [rdi + 1632], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0x41,0xb8,0xa0,0x00,0x00,0x00        # mov r8d, 160
    .byte 0xba,0x95,0x01,0x00,0x00             # mov edx, 405
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0xc7,0x87,0x90,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1680], -1
    .byte 0xc7,0x47,0x10,0x01,0x00,0x00,0x00   # mov dword ptr [rdi + 16], 1
    .byte 0x83,0x7f,0x08,0x02                  # cmp dword ptr [rdi + 8], 2
    jl .LBB11_43
    .byte 0x48,0x8d,0x8f,0x98,0x06,0x00,0x00   # lea rcx, [rdi + 1688]
    .byte 0xff,0x15 ; .long __imp_InitializeCriticalSection-.-4 # call qword ptr [rip + __imp_InitializeCriticalSection]
    .byte 0x48,0x8d,0x8f,0xc0,0x06,0x00,0x00   # lea rcx, [rdi + 1728]
    .byte 0xff,0x15 ; .long __imp_InitializeConditionVariable-.-4 # call qword ptr [rip + __imp_InitializeConditionVariable]
    .byte 0xc6,0x87,0xc8,0x06,0x00,0x00,0x01   # mov byte ptr [rdi + 1736], 1
    .byte 0xc7,0x87,0xe8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1768], -1
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
    .byte 0x89,0x87,0xd0,0x06,0x00,0x00        # mov dword ptr [rdi + 1744], eax
    .byte 0x48,0xb8,0x01,0x00,0x00,0x00,0xff,0xff,0xff,0xff # movabs rax, -4294967295
    .byte 0x48,0x89,0x87,0xd4,0x06,0x00,0x00   # mov qword ptr [rdi + 1748], rax
    .byte 0x48,0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x4c,0x8d,0x05 ; .long fs_prefetch_thread_fn-.-4 # lea r8, [rip + fs_prefetch_thread_fn]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_CreateThread-.-4 # call qword ptr [rip + __imp_CreateThread]
    .byte 0x48,0x89,0x87,0xf8,0x06,0x00,0x00   # mov qword ptr [rdi + 1784], rax
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_43
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0xff,0xff,0xff,0xff             # mov edx, -1
    .byte 0xff,0x15 ; .long __imp_SetThreadPriority-.-4 # call qword ptr [rip + __imp_SetThreadPriority]
.LBB11_43:
    .byte 0x41,0x8d,0x4e,0xca                  # lea ecx, [r14 - 54]
    .byte 0x4c,0x89,0x74,0x24,0x70             # mov qword ptr [rsp + 112], r14
    .byte 0x41,0x8d,0x86,0xdc,0xfd,0xff,0xff   # lea eax, [r14 - 548]
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    .byte 0x41,0x0f,0x4c,0xc5                  # cmovl eax, r13d
    .byte 0x89,0x4c,0x24,0x6c                  # mov dword ptr [rsp + 108], ecx
    .byte 0x81,0xf9,0x5e,0x02,0x00,0x00        # cmp ecx, 606
    .byte 0xb9,0x70,0x00,0x00,0x00             # mov ecx, 112
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0xee,0x01,0x00,0x00 # mov dword ptr [rsp + 56], 494
    .byte 0xc7,0x44,0x24,0x30,0xb8,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 184
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineFsFlyout_970fae31-.-4 # lea rdx, [rip + W_xImageMachineFsFlyout_970fae31]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x41,0xb9,0x00,0x00,0x80,0x40        # mov r9d, 1082130432
    .byte 0xff,0x15 ; .long __imp_CreateWindowExW-.-4 # call qword ptr [rip + __imp_CreateWindowExW]
    .byte 0x48,0x89,0x87,0x48,0x06,0x00,0x00   # mov qword ptr [rdi + 1608], rax
    .byte 0x4c,0x8d,0x35 ; .long .L__const.fs_wndproc.lbtns-.-4 # lea r14, [rip + .L__const.fs_wndproc.lbtns]
    .byte 0x4c,0x8d,0x3d ; .long W_BUTTON_474b80ab-.-4 # lea r15, [rip + W_BUTTON_474b80ab]
.LBB11_44:  # inner loop
    .byte 0x4b,0x63,0x44,0x34,0x08             # movsxd rax, dword ptr [r12 + r14 + 8]
    .byte 0x4f,0x8b,0x04,0x34                  # mov r8, qword ptr [r12 + r14]
    .byte 0x48,0x8b,0x8f,0x48,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1608]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x44,0x89,0x6c,0x24,0x28             # mov dword ptr [rsp + 40], r13d
    .byte 0xc7,0x44,0x24,0x38,0x1a,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 26
    .byte 0xc7,0x44,0x24,0x30,0xa6,0x00,0x00,0x00 # mov dword ptr [rsp + 48], 166
    .byte 0xc7,0x44,0x24,0x20,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 8
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xfa                       # mov rdx, r15
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x41,0x83,0xc5,0x1e                  # add r13d, 30
    .byte 0x49,0x83,0xc4,0x10                  # add r12, 16
    .byte 0x49,0x81,0xfc,0x00,0x01,0x00,0x00   # cmp r12, 256
    jne .LBB11_44
    .byte 0x48,0x8b,0x44,0x24,0x70             # mov rax, qword ptr [rsp + 112]
    .byte 0x05,0xf6,0xfd,0xff,0xff             # add eax, -522
    .byte 0x83,0xf8,0x09                       # cmp eax, 9
    .byte 0x41,0xbf,0x08,0x00,0x00,0x00        # mov r15d, 8
    .byte 0x41,0x0f,0x4c,0xc7                  # cmovl eax, r15d
    .byte 0x81,0x7c,0x24,0x6c,0x44,0x02,0x00,0x00 # cmp dword ptr [rsp + 108], 580
    .byte 0xb9,0x70,0x00,0x00,0x00             # mov ecx, 112
    .byte 0x0f,0x4c,0xc8                       # cmovl ecx, eax
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x4c,0x8b,0x74,0x24,0x78             # mov r14, qword ptr [rsp + 120]
    .byte 0x41,0x8d,0x96,0xe1,0xfe,0xff,0xff   # lea edx, [r14 - 287]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x8b,0x44,0x24,0x60             # mov rax, qword ptr [rsp + 96]
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x89,0x54,0x24,0x20                  # mov dword ptr [rsp + 32], edx
    .byte 0x89,0x4c,0x24,0x28                  # mov dword ptr [rsp + 40], ecx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0xd4,0x01,0x00,0x00 # mov dword ptr [rsp + 56], 468
    .byte 0xc7,0x44,0x24,0x30,0x1f,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 287
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineFsFlyout_970fae31-.-4 # lea rdx, [rip + W_xImageMachineFsFlyout_970fae31]
    .byte 0x4c,0x8d,0x2d ; .long A_data_66d982d3-.-4 # lea r13, [rip + A_data_66d982d3]
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x41,0xb9,0x00,0x00,0x80,0x40        # mov r9d, 1082130432
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x50,0x06,0x00,0x00   # mov qword ptr [rdi + 1616], rax
    .byte 0x48,0x8b,0x4b,0x08                  # mov rcx, qword ptr [rbx + 8]
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x9b,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 155
    .byte 0xc7,0x44,0x24,0x30,0x09,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 265
    .byte 0xc7,0x44,0x24,0x28,0x08,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 8
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 10
    .byte 0x48,0x8d,0x15 ; .long W_STATIC_65e68c48-.-4 # lea rdx, [rip + W_STATIC_65e68c48]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x41,0xb9,0x00,0x00,0x00,0x50        # mov r9d, 1342177280
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x68,0x06,0x00,0x00   # mov qword ptr [rdi + 1640], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x53,0x08                  # mov rdx, qword ptr [rbx + 8]
    .byte 0x48,0x8b,0x8f,0x50,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1616]
    .byte 0x41,0xb8,0x6a,0x10,0x00,0x00        # mov r8d, 4202
    .byte 0xe8 ; .long xui_hist_create-.-4     # call xui_hist_create
    .byte 0x48,0x89,0x87,0x70,0x06,0x00,0x00   # mov qword ptr [rdi + 1648], rax
    .byte 0xc7,0x44,0x24,0x28,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 0
    .byte 0xc7,0x44,0x24,0x20,0x96,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 150
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x0a,0x00,0x00,0x00             # mov edx, 10
    .byte 0x41,0xb8,0xa8,0x00,0x00,0x00        # mov r8d, 168
    .byte 0x41,0xb9,0x09,0x01,0x00,0x00        # mov r9d, 265
    .byte 0xff,0x15 ; .long __imp_MoveWindow-.-4 # call qword ptr [rip + __imp_MoveWindow]
    .byte 0x48,0x8b,0x43,0x08                  # mov rax, qword ptr [rbx + 8]
    .byte 0x48,0x8b,0x8f,0x50,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1616]
    .byte 0x48,0x89,0x44,0x24,0x50             # mov qword ptr [rsp + 80], rax
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x60,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 96
    .byte 0xc7,0x44,0x24,0x30,0x09,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 265
    .byte 0xc7,0x44,0x24,0x28,0x46,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 326
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 10
    .byte 0x48,0x8d,0x15 ; .long W_EDIT_dadb7f0d-.-4 # lea rdx, [rip + W_EDIT_dadb7f0d]
    .byte 0xb9,0x00,0x02,0x00,0x00             # mov ecx, 512
    .byte 0x4d,0x89,0xe8                       # mov r8, r13
    .byte 0x41,0xb9,0x44,0x00,0x00,0x50        # mov r9d, 1342177348
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x78,0x06,0x00,0x00   # mov qword ptr [rdi + 1656], rax
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8b,0x8f,0x78,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1656]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xtheme_style_control-.-4 # call xtheme_style_control
    .byte 0x48,0x8b,0x87,0x50,0x06,0x00,0x00   # mov rax, qword ptr [rdi + 1616]
    .byte 0x0f,0x57,0xf6                       # xorps xmm6, xmm6
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x44,0x24,0x40             # mov qword ptr [rsp + 64], rax
    .byte 0x48,0xc7,0x44,0x24,0x48,0x22,0x10,0x00,0x00 # mov qword ptr [rsp + 72], 4130
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x30,0x09,0x01,0x00,0x00 # mov dword ptr [rsp + 48], 265
    .byte 0xc7,0x44,0x24,0x28,0xac,0x01,0x00,0x00 # mov dword ptr [rsp + 40], 428
    .byte 0xc7,0x44,0x24,0x20,0x0a,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 10
    .byte 0x4c,0x8d,0x2d ; .long W_BUTTON_474b80ab-.-4 # lea r13, [rip + W_BUTTON_474b80ab]
    .byte 0x4c,0x8d,0x05 ; .long W_Save_JPEG_Comment_Lossless_2e299ccb-.-4 # lea r8, [rip + W_Save_JPEG_Comment_Lossless_2e299ccb]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8d,0x0d ; .long W_Quit_App_Esc_bc8d66db-.-4 # lea rcx, [rip + W_Quit_App_Esc_bc8d66db]
    .byte 0x80,0x3d ; .long g_settings+846-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+846 (esc_to_exit)], 0
    .byte 0x48,0x8d,0x05 ; .long W_Quit_App_1683344b-.-4 # lea rax, [rip + W_Quit_App_1683344b]
    .byte 0x48,0x0f,0x45,0xc1                  # cmovne rax, rcx
    .byte 0x48,0x8d,0x0d ; .long W_symbol_1078786e-.-4 # lea rcx, [rip + W_symbol_1078786e]
    .byte 0x48,0x89,0x8c,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], rcx
    .byte 0x48,0xb9,0x15,0x10,0x00,0x00,0x24,0x00,0x00,0x00 # movabs rcx, 154618826773
    .byte 0x48,0x89,0x8c,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Prev_09a8c511-.-4 # lea rcx, [rip + W_Prev_09a8c511]
    .byte 0x48,0x89,0x8c,0x24,0x90,0x00,0x00,0x00 # mov qword ptr [rsp + 144], rcx
    .byte 0x48,0xb9,0x16,0x10,0x00,0x00,0x3c,0x00,0x00,0x00 # movabs rcx, 257698041878
    .byte 0x48,0x89,0x8c,0x24,0x98,0x00,0x00,0x00 # mov qword ptr [rsp + 152], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Next_63d5f3b8-.-4 # lea rcx, [rip + W_Next_63d5f3b8]
    .byte 0x48,0x89,0x8c,0x24,0xa0,0x00,0x00,0x00 # mov qword ptr [rsp + 160], rcx
    .byte 0x48,0xb9,0x17,0x10,0x00,0x00,0x3c,0x00,0x00,0x00 # movabs rcx, 257698041879
    .byte 0x48,0x89,0x8c,0x24,0xa8,0x00,0x00,0x00 # mov qword ptr [rsp + 168], rcx
    .byte 0x48,0x8d,0x0d ; .long W_symbol_e55d7fe2-.-4 # lea rcx, [rip + W_symbol_e55d7fe2]
    .byte 0x48,0x89,0x8c,0x24,0xb0,0x00,0x00,0x00 # mov qword ptr [rsp + 176], rcx
    .byte 0x48,0xb9,0x18,0x10,0x00,0x00,0x24,0x00,0x00,0x00 # movabs rcx, 154618826776
    .byte 0x48,0x89,0x8c,0x24,0xb8,0x00,0x00,0x00 # mov qword ptr [rsp + 184], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Fit_4edfac21-.-4 # lea rcx, [rip + W_Fit_4edfac21]
    .byte 0x48,0x89,0x8c,0x24,0xc0,0x00,0x00,0x00 # mov qword ptr [rsp + 192], rcx
    .byte 0x48,0xb9,0x19,0x10,0x00,0x00,0x2a,0x00,0x00,0x00 # movabs rcx, 180388630553
    .byte 0x48,0x89,0x8c,0x24,0xc8,0x00,0x00,0x00 # mov qword ptr [rsp + 200], rcx
    .byte 0x48,0x8d,0x0d ; .long W_100_449392f4-.-4 # lea rcx, [rip + W_100_449392f4]
    .byte 0x48,0x89,0x8c,0x24,0xd0,0x00,0x00,0x00 # mov qword ptr [rsp + 208], rcx
    .byte 0x48,0xb9,0x1a,0x10,0x00,0x00,0x30,0x00,0x00,0x00 # movabs rcx, 206158434330
    .byte 0x48,0x89,0x8c,0x24,0xd8,0x00,0x00,0x00 # mov qword ptr [rsp + 216], rcx
    .byte 0x48,0x8d,0x0d ; .long W_symbol_97694fb5-.-4 # lea rcx, [rip + W_symbol_97694fb5]
    .byte 0x48,0x89,0x8c,0x24,0xe0,0x00,0x00,0x00 # mov qword ptr [rsp + 224], rcx
    .byte 0x48,0xb9,0x1c,0x10,0x00,0x00,0x20,0x00,0x00,0x00 # movabs rcx, 137438957596
    .byte 0x48,0x89,0x8c,0x24,0xe8,0x00,0x00,0x00 # mov qword ptr [rsp + 232], rcx
    .byte 0x48,0x8d,0x0d ; .long W_symbol_7d753b36-.-4 # lea rcx, [rip + W_symbol_7d753b36]
    .byte 0x48,0x89,0x8c,0x24,0xf0,0x00,0x00,0x00 # mov qword ptr [rsp + 240], rcx
    .byte 0x48,0xb9,0x1b,0x10,0x00,0x00,0x20,0x00,0x00,0x00 # movabs rcx, 137438957595
    .byte 0x48,0x89,0x8c,0x24,0xf8,0x00,0x00,0x00 # mov qword ptr [rsp + 248], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Tag_cf5d8e72-.-4 # lea rcx, [rip + W_Tag_cf5d8e72]
    .byte 0x48,0x89,0x8c,0x24,0x00,0x01,0x00,0x00 # mov qword ptr [rsp + 256], rcx
    .byte 0x48,0xb9,0x1d,0x10,0x00,0x00,0x30,0x00,0x00,0x00 # movabs rcx, 206158434333
    .byte 0x48,0x89,0x8c,0x24,0x08,0x01,0x00,0x00 # mov qword ptr [rsp + 264], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Slideshow_7e9bf2d3-.-4 # lea rcx, [rip + W_Slideshow_7e9bf2d3]
    .byte 0x48,0x89,0x8c,0x24,0x10,0x01,0x00,0x00 # mov qword ptr [rsp + 272], rcx
    .byte 0x48,0xb9,0x1e,0x10,0x00,0x00,0x4c,0x00,0x00,0x00 # movabs rcx, 326417518622
    .byte 0x48,0x89,0x8c,0x24,0x18,0x01,0x00,0x00 # mov qword ptr [rsp + 280], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Delete_92e9fb98-.-4 # lea rcx, [rip + W_Delete_92e9fb98]
    .byte 0x48,0x89,0x8c,0x24,0x20,0x01,0x00,0x00 # mov qword ptr [rsp + 288], rcx
    .byte 0x48,0xb9,0x1f,0x10,0x00,0x00,0x3c,0x00,0x00,0x00 # movabs rcx, 257698041887
    .byte 0x48,0x89,0x8c,0x24,0x28,0x01,0x00,0x00 # mov qword ptr [rsp + 296], rcx
    .byte 0x48,0x8d,0x0d ; .long W_Exit_Full_Screen_Enter_64d1e7cc-.-4 # lea rcx, [rip + W_Exit_Full_Screen_Enter_64d1e7cc]
    .byte 0x48,0x89,0x8c,0x24,0x30,0x01,0x00,0x00 # mov qword ptr [rsp + 304], rcx
    .byte 0x48,0xb9,0x20,0x10,0x00,0x00,0x9a,0x00,0x00,0x00 # movabs rcx, 661424967712
    .byte 0x48,0x89,0x8c,0x24,0x38,0x01,0x00,0x00 # mov qword ptr [rsp + 312], rcx
    .byte 0x48,0x89,0x84,0x24,0x40,0x01,0x00,0x00 # mov qword ptr [rsp + 320], rax
    .byte 0x48,0xb8,0x21,0x10,0x00,0x00,0x66,0x00,0x00,0x00 # movabs rax, 438086668321
    .byte 0x48,0x89,0x84,0x24,0x48,0x01,0x00,0x00 # mov qword ptr [rsp + 328], rax
    .byte 0x44,0x89,0xf0                       # mov eax, r14d
    .byte 0x41,0x81,0xc6,0xa0,0xfc,0xff,0xff   # add r14d, -864
    .byte 0x41,0xc1,0xee,0x1f                  # shr r14d, 31
    .byte 0x44,0x01,0xf0                       # add eax, r14d
    .byte 0x05,0xa0,0xfc,0xff,0xff             # add eax, -864
    .byte 0xd1,0xf8                            # sar eax
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x41,0x0f,0x4e,0xc4                  # cmovle eax, r12d
    .byte 0x48,0x8b,0x4b,0x08                  # mov rcx, qword ptr [rbx + 8]
    .byte 0x48,0x8b,0x54,0x24,0x70             # mov rdx, qword ptr [rsp + 112]
    .byte 0x83,0xc2,0xce                       # add edx, -50
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x8b,0x4c,0x24,0x60             # mov rcx, qword ptr [rsp + 96]
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x89,0x54,0x24,0x28                  # mov dword ptr [rsp + 40], edx
    .byte 0x89,0x44,0x24,0x20                  # mov dword ptr [rsp + 32], eax
    .byte 0x48,0xc7,0x44,0x24,0x58,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 88], 0
    .byte 0x48,0xc7,0x44,0x24,0x48,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 72], 0
    .byte 0xc7,0x44,0x24,0x38,0x2c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 44
    .byte 0xc7,0x44,0x24,0x30,0x60,0x03,0x00,0x00 # mov dword ptr [rsp + 48], 864
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x48,0x8d,0x15 ; .long W_xImageMachineFsFlyout_970fae31-.-4 # lea rdx, [rip + W_xImageMachineFsFlyout_970fae31]
    .byte 0x4c,0x8d,0x05 ; .long A_data_66d982d3-.-4 # lea r8, [rip + A_data_66d982d3]
    .byte 0x41,0xb9,0x00,0x00,0x80,0x40        # mov r9d, 1082130432
    .byte 0xff,0xd5                            # call rbp
    .byte 0x48,0x89,0x87,0x58,0x06,0x00,0x00   # mov qword ptr [rdi + 1624], rax
.LBB11_46:  # inner loop
    .byte 0x42,0x8b,0x9c,0x24,0x8c,0x00,0x00,0x00 # mov ebx, dword ptr [rsp + r12 + 140]
    .byte 0x4a,0x63,0x84,0x24,0x88,0x00,0x00,0x00 # movsxd rax, dword ptr [rsp + r12 + 136]
    .byte 0x4e,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov r8, qword ptr [rsp + r12 + 128]
    .byte 0x48,0x8b,0x8f,0x58,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1624]
    .byte 0x0f,0x11,0x74,0x24,0x50             # movups xmmword ptr [rsp + 80], xmm6
    .byte 0x48,0x89,0x44,0x24,0x48             # mov qword ptr [rsp + 72], rax
    .byte 0x48,0x89,0x4c,0x24,0x40             # mov qword ptr [rsp + 64], rcx
    .byte 0x89,0x5c,0x24,0x30                  # mov dword ptr [rsp + 48], ebx
    .byte 0x44,0x89,0x7c,0x24,0x20             # mov dword ptr [rsp + 32], r15d
    .byte 0xc7,0x44,0x24,0x38,0x1c,0x00,0x00,0x00 # mov dword ptr [rsp + 56], 28
    .byte 0xc7,0x44,0x24,0x28,0x07,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 7
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x4c,0x89,0xea                       # mov rdx, r13
    .byte 0x41,0xb9,0x0b,0x00,0x00,0x50        # mov r9d, 1342177291
    .byte 0xff,0xd5                            # call rbp
    .byte 0x4c,0x8b,0x05 ; .long g_theme+128-.-4 # mov r8, qword ptr [rip + g_theme+128]
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x30,0x00,0x00,0x00             # mov edx, 48
    .byte 0xff,0xd6                            # call rsi
    .byte 0x41,0x01,0xdf                       # add r15d, ebx
    .byte 0x41,0x83,0xc7,0x05                  # add r15d, 5
    .byte 0x49,0x83,0xc4,0x10                  # add r12, 16
    .byte 0x49,0x81,0xfc,0xd0,0x00,0x00,0x00   # cmp r12, 208
    jne .LBB11_46
    .byte 0xba,0x63,0x00,0x00,0x00             # mov edx, 99
    .byte 0x4c,0x8b,0x6c,0x24,0x60             # mov r13, qword ptr [rsp + 96]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x3c,0x00,0x00,0x00        # mov r8d, 60
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SetTimer-.-4 # call qword ptr [rip + __imp_SetTimer]
.LBB11_48:
    .byte 0x83,0x7f,0x08,0x00                  # cmp dword ptr [rdi + 8], 0
    jle .LBB11_85
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
    jmp .LBB11_73
.LBB11_50:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_55
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1564], 1
    jne .LBB11_55
    .byte 0x48,0x05,0x20,0x02,0x00,0x00        # add rax, 544
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_85
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_55
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB11_55:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB11_85
.LBB11_56:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_152
    .byte 0x49,0x8d,0x4e,0xf8                  # lea rcx, [r14 - 8]
    .byte 0x48,0x81,0xf9,0xd4,0x00,0x00,0x00   # cmp rcx, 212
    ja .LBB11_143
    .byte 0x48,0x8d,0x15 ; .long .LJTI11_3-.-4 # lea rdx, [rip + .LJTI11_3]
    .byte 0x48,0x63,0x0c,0x8a                  # movsxd rcx, dword ptr [rdx + 4*rcx]
    .byte 0x48,0x01,0xd1                       # add rcx, rdx
    .byte 0xff,0xe1                            # jmp rcx
.LBB11_59:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jns .LBB11_71
    .byte 0x83,0xbf,0x2c,0x06,0x00,0x00,0x02   # cmp dword ptr [rdi + 1580], 2
    jl .LBB11_71
    .byte 0x44,0x8b,0x8f,0x28,0x06,0x00,0x00   # mov r9d, dword ptr [rdi + 1576]
    .byte 0x41,0xff,0xc9                       # dec r9d
    jmp .LBB11_100
.LBB11_62:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_85
    .byte 0x80,0xbf,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1584], 0
    jne .LBB11_85
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x48,0x83,0xbf,0x20,0x02,0x00,0x00,0x00 # cmp qword ptr [rdi + 544], 0
    je .LBB11_37
    .byte 0x0f,0xb7,0xb7,0x14,0x04,0x00,0x00   # movzx esi, word ptr [rdi + 1044]
    .byte 0xc6,0x84,0x24,0x80,0x18,0x00,0x00,0x00 # mov byte ptr [rsp + 6272], 0
    .byte 0xc7,0x84,0x24,0x80,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 128], 0
    .byte 0xc7,0x84,0x24,0x80,0x10,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 4224], 0
    .byte 0x66,0x85,0xf6                       # test si, si
    je .LBB11_101
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0x48,0x8d,0x94,0x24,0x80,0x18,0x00,0x00 # lea rdx, [rsp + 6272]
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea r8, [rsp + 128]
    .byte 0x4c,0x8d,0x8c,0x24,0x80,0x10,0x00,0x00 # lea r9, [rsp + 4224]
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0x8b,0x84,0x24,0x80,0x00,0x00,0x00   # mov eax, dword ptr [rsp + 128]
    .byte 0x0f,0xb6,0x8c,0x24,0x80,0x18,0x00,0x00 # movzx ecx, byte ptr [rsp + 6272]
    jmp .LBB11_102
.LBB11_67:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_81
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB11_81
    .byte 0x44,0x8b,0x53,0x0c                  # mov r10d, dword ptr [rbx + 12]
    .byte 0x8b,0x13                            # mov edx, dword ptr [rbx]
    .byte 0x44,0x8b,0x43,0x04                  # mov r8d, dword ptr [rbx + 4]
    .byte 0x45,0x29,0xc2                       # sub r10d, r8d
    .byte 0x44,0x8b,0x4b,0x08                  # mov r9d, dword ptr [rbx + 8]
    .byte 0x41,0x29,0xd1                       # sub r9d, edx
    .byte 0x44,0x89,0x54,0x24,0x20             # mov dword ptr [rsp + 32], r10d
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xedit_redeye_removal-.-4 # call xedit_redeye_removal
    jmp .LBB11_79
.LBB11_70:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_85
.LBB11_71:
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
.LBB11_72:
    .byte 0x41,0xff,0xc8                       # dec r8d
.LBB11_73:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
.LBB11_74:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB11_75:
    .byte 0xe8 ; .long fs_load_index-.-4       # call fs_load_index
    jmp .LBB11_85
.LBB11_76:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_81
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    .byte 0x0f,0x94,0xc2                       # sete dl
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    .byte 0x41,0x0f,0x94,0xc0                  # sete r8b
    .byte 0x41,0x08,0xd0                       # or r8b, dl
    jne .LBB11_81
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0xe8 ; .long xedit_clone_or_heal-.-4 # call xedit_clone_or_heal
.LBB11_79:
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_81
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_refresh_view-.-4     # call fs_refresh_view
.LBB11_81:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long free-.-4                # call free
.LBB11_85:
    .byte 0x31,0xc0                            # xor eax, eax
.LBB11_37:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6792]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB11_328
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x1a,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 6800]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x1a,0x00,0x00   # add rsp, 6824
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
.LBB11_82:
    .byte 0x49,0x83,0xfe,0x63                  # cmp r14, 99
    .byte 0x0f,0x94,0xc1                       # sete cl
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x20,0xc8                            # and al, cl
    .byte 0x3c,0x01                            # cmp al, 1
    jne .LBB11_85
    .byte 0x80,0xbf,0x8c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1676], 0
    jne .LBB11_85
    .byte 0x48,0x8d,0x9c,0x24,0x80,0x00,0x00,0x00 # lea rbx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_GetCursorPos-.-4 # call qword ptr [rip + __imp_GetCursorPos]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xff,0x15 ; .long __imp_ScreenToClient-.-4 # call qword ptr [rip + __imp_ScreenToClient]
    .byte 0x44,0x8b,0x84,0x24,0x80,0x00,0x00,0x00 # mov r8d, dword ptr [rsp + 128]
    .byte 0x44,0x8b,0x8c,0x24,0x84,0x00,0x00,0x00 # mov r9d, dword ptr [rsp + 132]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xe8 ; .long fs_update_flyouts-.-4   # call fs_update_flyouts
    jmp .LBB11_85
.LBB11_86:
    .byte 0x49,0x89,0xc4                       # mov r12, rax
    .byte 0x41,0x0f,0xb7,0xc6                  # movzx eax, r14w
    .byte 0x8d,0x88,0x15,0xfc,0xff,0xff        # lea ecx, [rax - 1003]
    .byte 0x81,0xf9,0x5a,0x02,0x00,0x00        # cmp ecx, 602
    ja .LBB11_91
    .byte 0x41,0x0f,0xb7,0xde                  # movzx ebx, r14w
    .byte 0x48,0x8d,0x05 ; .long .LJTI11_1-.-4 # lea rax, [rip + .LJTI11_1]
    .byte 0x48,0x63,0x0c,0x88                  # movsxd rcx, dword ptr [rax + 4*rcx]
    .byte 0x48,0x01,0xc1                       # add rcx, rax
    .byte 0xff,0xe1                            # jmp rcx
.LBB11_88:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0x81,0xc3,0x74,0xfa,0xff,0xff        # add ebx, -1420
    .byte 0xc7,0x44,0x24,0x20,0x02,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 2
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0x89,0xd8                       # mov r8d, ebx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x84,0xc0                            # test al, al
    jne .LBB11_194
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_rating_33f56613-.-4 # lea rdx, [rip + W_Could_not_save_the_rating_33f56613]
    jmp .LBB11_319
.LBB11_91:
    .byte 0x05,0xfb,0xef,0xff,0xff             # add eax, -4101
    .byte 0x83,0xf8,0x1d                       # cmp eax, 29
    ja .LBB11_321
    .byte 0x48,0x8d,0x0d ; .long .LJTI11_2-.-4 # lea rcx, [rip + .LJTI11_2]
    .byte 0x48,0x63,0x04,0x81                  # movsxd rax, dword ptr [rcx + 4*rax]
    .byte 0x48,0x01,0xc8                       # add rax, rcx
    .byte 0xff,0xe0                            # jmp rax
.LBB11_93:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x49,0x8d,0x94,0x24,0x14,0x04,0x00,0x00 # lea rdx, [r12 + 1044]
    .byte 0x44,0x8b,0x05 ; .long g_settings+848-.-4 # mov r8d, dword ptr [rip + g_settings+848 (default_jpeg_quality)]
    .byte 0xe8 ; .long ximg_save-.-4           # call ximg_save
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_322
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_prefetch_invalidate-.-4 # call fs_prefetch_invalidate
    jmp .LBB11_299
.LBB11_97:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jns .LBB11_14
    .byte 0x83,0xbf,0x2c,0x06,0x00,0x00,0x02   # cmp dword ptr [rdi + 1580], 2
    jl .LBB11_14
    .byte 0x44,0x8b,0x8f,0x28,0x06,0x00,0x00   # mov r9d, dword ptr [rdi + 1576]
    .byte 0x41,0xff,0xc1                       # inc r9d
.LBB11_100:
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    jmp .LBB11_75
.LBB11_101:
    .byte 0x31,0xc9                            # xor ecx, ecx
.LBB11_102:
    .byte 0x66,0x85,0xf6                       # test si, si
    .byte 0x0f,0x95,0xc2                       # setne dl
    .byte 0x83,0xbf,0x10,0x04,0x00,0x00,0x00   # cmp dword ptr [rdi + 1040], 0
    .byte 0x41,0x0f,0x9f,0xc1                  # setg r9b
    .byte 0x83,0xbf,0x18,0x03,0x00,0x00,0x00   # cmp dword ptr [rdi + 792], 0
    .byte 0x41,0x0f,0x9f,0xc0                  # setg r8b
    .byte 0x89,0x44,0x24,0x28                  # mov dword ptr [rsp + 40], eax
    .byte 0x88,0x4c,0x24,0x20                  # mov byte ptr [rsp + 32], cl
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xe8 ; .long xui_build_image_context_menu-.-4 # call xui_build_image_context_menu
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_85
    .byte 0x49,0x89,0xc6                       # mov r14, rax
    .byte 0x44,0x0f,0xbf,0xc3                  # movsx r8d, bx
    .byte 0xc1,0xfb,0x10                       # sar ebx, 16
    .byte 0xc6,0x87,0x8c,0x06,0x00,0x00,0x01   # mov byte ptr [rdi + 1676], 1
    .byte 0x4c,0x89,0x6c,0x24,0x28             # mov qword ptr [rsp + 40], r13
    .byte 0x48,0xc7,0x44,0x24,0x30,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 48], 0
    .byte 0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 0
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0x41,0x89,0xd9                       # mov r9d, ebx
    .byte 0xff,0x15 ; .long __imp_TrackPopupMenu-.-4 # call qword ptr [rip + __imp_TrackPopupMenu]
    .byte 0xc6,0x87,0x8c,0x06,0x00,0x00,0x00   # mov byte ptr [rdi + 1676], 0
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_DestroyMenu-.-4 # call qword ptr [rip + __imp_DestroyMenu]
    jmp .LBB11_85
.LBB11_104:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3fe999999999999a-.-4 # movsd xmm1, qword ptr [rip + 0.8]
    jmp .LBB11_108
.LBB11_105:
    .byte 0xf7,0xc3,0x00,0x00,0x00,0x40        # test ebx, 1073741824
    jne .LBB11_85
.LBB11_106:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x10,0x00,0x00,0x00             # mov edx, 16
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB11_317
.LBB11_107:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3ff4000000000000-.-4 # movsd xmm1, qword ptr [rip + 1.25]
.LBB11_108:
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    jmp .LBB11_85
.LBB11_109:
    .byte 0x41,0xb8,0x1d,0x10,0x00,0x00        # mov r8d, 4125
    jmp .LBB11_316
.LBB11_110:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_148
    .byte 0x41,0xb8,0xed,0x03,0x00,0x00        # mov r8d, 1005
    jmp .LBB11_316
.LBB11_112:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jns .LBB11_152
    .byte 0x41,0xb8,0x07,0x10,0x00,0x00        # mov r8d, 4103
    jmp .LBB11_316
.LBB11_114:
    .byte 0x41,0xb8,0x0b,0x10,0x00,0x00        # mov r8d, 4107
    jmp .LBB11_316
.LBB11_115:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_149
    .byte 0x41,0xb8,0x0c,0x10,0x00,0x00        # mov r8d, 4108
    jmp .LBB11_316
.LBB11_117:
    .byte 0x41,0xb8,0x14,0x10,0x00,0x00        # mov r8d, 4116
    jmp .LBB11_316
.LBB11_118:
    .byte 0x41,0xb8,0x0d,0x10,0x00,0x00        # mov r8d, 4109
    jmp .LBB11_316
.LBB11_119:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB11_74
.LBB11_120:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_150
    .byte 0x41,0xb8,0x5b,0x04,0x00,0x00        # mov r8d, 1115
    jmp .LBB11_316
.LBB11_122:
    .byte 0x48,0x89,0xc6                       # mov rsi, rax
    .byte 0x4c,0x8b,0x3d ; .long __imp_GetKeyState-.-4 # mov r15, qword ptr [rip + __imp_GetKeyState]
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x89,0xc5                            # mov ebp, eax
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x41,0x89,0xc6                       # mov r14d, eax
    .byte 0xb9,0x12,0x00,0x00,0x00             # mov ecx, 18
    .byte 0x41,0xff,0xd7                       # call r15
    .byte 0x89,0xc1                            # mov ecx, eax
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0xf7,0xc3,0x00,0x00,0x00,0x40        # test ebx, 1073741824
    jne .LBB11_37
    .byte 0x66,0x85,0xed                       # test bp, bp
    js .LBB11_37
    .byte 0x66,0x45,0x85,0xf6                  # test r14w, r14w
    js .LBB11_37
    .byte 0x66,0x85,0xc9                       # test cx, cx
    js .LBB11_37
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1564], 1
    jne .LBB11_130
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0x48,0x81,0xc2,0x20,0x02,0x00,0x00   # add rdx, 544
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_85
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_130
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB11_130:
    .byte 0x80,0x3d ; .long g_settings+846-.-5 ; .byte 0x01 # cmp byte ptr [rip + g_settings+846 (esc_to_exit)], 1
    jne .LBB11_55
    jmp .LBB11_230
.LBB11_131:
    .byte 0x41,0xb8,0xee,0x03,0x00,0x00        # mov r8d, 1006
    jmp .LBB11_316
.LBB11_132:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_151
    .byte 0x41,0xb8,0x1e,0x10,0x00,0x00        # mov r8d, 4126
    jmp .LBB11_316
.LBB11_134:
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
    jmp .LBB11_72
.LBB11_135:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jns .LBB11_152
    .byte 0x41,0xb8,0x4e,0x04,0x00,0x00        # mov r8d, 1102
    jmp .LBB11_316
.LBB11_137:
    .byte 0x41,0xb8,0xf4,0x03,0x00,0x00        # mov r8d, 1012
    jmp .LBB11_316
.LBB11_138:
    .byte 0x41,0xb8,0x0e,0x10,0x00,0x00        # mov r8d, 4110
    jmp .LBB11_316
.LBB11_139:
    .byte 0x41,0xb8,0xef,0x03,0x00,0x00        # mov r8d, 1007
    jmp .LBB11_316
.LBB11_140:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    jns .LBB11_152
    .byte 0x41,0xb8,0xf2,0x03,0x00,0x00        # mov r8d, 1010
    jmp .LBB11_316
.LBB11_142:
    .byte 0x41,0xb8,0x09,0x10,0x00,0x00        # mov r8d, 4105
    jmp .LBB11_316
.LBB11_143:
    .byte 0x49,0x8d,0x46,0xd0                  # lea rax, [r14 - 48]
    .byte 0x48,0x83,0xf8,0x05                  # cmp rax, 5
    ja .LBB11_146
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_152
    .byte 0x49,0x81,0xc6,0x5c,0x05,0x00,0x00   # add r14, 1372
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    jmp .LBB11_317
.LBB11_146:
    .byte 0x49,0x83,0xfe,0x2e                  # cmp r14, 46
    jne .LBB11_152
    .byte 0x41,0xb8,0x1f,0x10,0x00,0x00        # mov r8d, 4127
    jmp .LBB11_316
.LBB11_148:
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x41,0x0f,0x98,0xc0                  # sets r8b
    .byte 0x49,0x81,0xc0,0x5d,0x04,0x00,0x00   # add r8, 1117
    jmp .LBB11_316
.LBB11_149:
    .byte 0x41,0xb8,0x08,0x10,0x00,0x00        # mov r8d, 4104
    jmp .LBB11_316
.LBB11_150:
    .byte 0x41,0xb8,0x0a,0x10,0x00,0x00        # mov r8d, 4106
    jmp .LBB11_316
.LBB11_151:
    .byte 0xb9,0x11,0x00,0x00,0x00             # mov ecx, 17
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x66,0x85,0xc0                       # test ax, ax
    js .LBB11_315
.LBB11_152:
    .byte 0x48,0x8b,0x84,0x24,0x88,0x1a,0x00,0x00 # mov rax, qword ptr [rsp + 6792]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB11_328
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x44,0x89,0xfa                       # mov edx, r15d
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0x49,0x89,0xd9                       # mov r9, rbx
    .byte 0x0f,0x28,0xb4,0x24,0x90,0x1a,0x00,0x00 # movaps xmm6, xmmword ptr [rsp + 6800]
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xa8,0x1a,0x00,0x00   # add rsp, 6824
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
.LBB11_154:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x8d,0xbc,0x24,0x80,0x00,0x00,0x00 # lea r15, [rsp + 128]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x81,0xfb,0xed,0x03,0x00,0x00        # cmp ebx, 1005
    .byte 0x48,0x8d,0x05 ; .long W_Copy_To_Folder_0a1e1e07-.-4 # lea rax, [rip + W_Copy_To_Folder_0a1e1e07]
    .byte 0x48,0x8d,0x15 ; .long W_Move_To_Folder_2eac5d48-.-4 # lea rdx, [rip + W_Move_To_Folder_2eac5d48]
    .byte 0x48,0x0f,0x44,0xd0                  # cmove rdx, rax
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4d,0x89,0xf8                       # mov r8, r15
    .byte 0xe8 ; .long xui_browse_folder-.-4   # call xui_browse_folder
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x4d,0x8d,0xb4,0x24,0x14,0x04,0x00,0x00 # lea r14, [r12 + 1044]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x89,0x44,0x24,0x28             # mov qword ptr [rsp + 40], rax
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x10,0x00,0x00 # lea rcx, [rsp + 4224]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB11_321
    .byte 0x81,0xfb,0xee,0x03,0x00,0x00        # cmp ebx, 1006
    jne .LBB11_323
    .byte 0x49,0x8d,0x9c,0x24,0x20,0x02,0x00,0x00 # lea rbx, [r12 + 544]
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1564], 1
    jne .LBB11_162
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_162
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB11_162:
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x10,0x00,0x00 # lea r8, [rsp + 4224]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x41,0xb1,0x01                       # mov r9b, 1
    .byte 0xe8 ; .long xui_transfer_file-.-4   # call xui_transfer_file
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_166
    .byte 0x80,0xbf,0x8d,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1677], 1
    jne .LBB11_166
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0xba,0x82,0x01,0x00,0x00             # mov edx, 386
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB11_166:
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_168
    .byte 0x49,0x8d,0x8c,0x24,0x98,0x06,0x00,0x00 # lea rcx, [r12 + 1688]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
.LBB11_168:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_prefetch_invalidate-.-4 # call fs_prefetch_invalidate
    jmp .LBB11_183
.LBB11_169:
    .byte 0x83,0x7f,0x08,0x00                  # cmp dword ptr [rdi + 8], 0
    jle .LBB11_321
    .byte 0x48,0x83,0xbf,0x20,0x02,0x00,0x00,0x00 # cmp qword ptr [rdi + 544], 0
    je .LBB11_321
    .byte 0x48,0x8d,0x15 ; .long W_Delete_current_image_b7d649ab-.-4 # lea rdx, [rip + W_Delete_current_image_b7d649ab]
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb9,0x34,0x00,0x00,0x00        # mov r9d, 52
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
    .byte 0x83,0xf8,0x06                       # cmp eax, 6
    jne .LBB11_321
    .byte 0x49,0x8d,0x9c,0x24,0x20,0x02,0x00,0x00 # lea rbx, [r12 + 544]
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1564], 1
    jne .LBB11_176
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_176
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB11_176:
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x0c,0xc8                  # mov rcx, qword ptr [rax + 8*rcx]
    .byte 0xff,0x15 ; .long __imp_DeleteFileW-.-4 # call qword ptr [rip + __imp_DeleteFileW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB11_326
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x0c,0xc8                  # mov rcx, qword ptr [rax + 8*rcx]
    .byte 0xe8 ; .long xdb_remove-.-4          # call xdb_remove
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_180
    .byte 0x80,0xbf,0x8d,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1677], 1
    jne .LBB11_180
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0xba,0x82,0x01,0x00,0x00             # mov edx, 386
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB11_180:
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_183
    .byte 0x49,0x8d,0x8c,0x24,0x98,0x06,0x00,0x00 # lea rcx, [r12 + 1688]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_183
    .byte 0xff,0x87,0xcc,0x06,0x00,0x00        # inc dword ptr [rdi + 1740]
    .byte 0x48,0x8b,0x8f,0xe0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1760]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xe0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1760], 0
    .byte 0xc7,0x87,0xd8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1752], -1
    .byte 0x48,0x8b,0x8f,0xf0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1776]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xf0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1776], 0
    .byte 0xc7,0x87,0xe8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1768], -1
.LBB11_183:
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x48,0x63,0x4f,0x0c                  # movsxd rcx, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x0c,0xc8                  # mov rcx, qword ptr [rax + 8*rcx]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8b,0x07                       # mov rax, qword ptr [rdi]
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0x4a,0x8d,0x0c,0xc0                  # lea rcx, [rax + 8*r8]
    .byte 0x41,0x8d,0x50,0x01                  # lea edx, [r8 + 1]
    .byte 0x48,0x63,0xd2                       # movsxd rdx, edx
    .byte 0x48,0x8d,0x14,0xd0                  # lea rdx, [rax + 8*rdx]
    .byte 0x41,0xf7,0xd0                       # not r8d
    .byte 0x44,0x03,0x47,0x08                  # add r8d, dword ptr [rdi + 8]
    .byte 0x4d,0x63,0xc0                       # movsxd r8, r8d
    .byte 0x49,0xc1,0xe0,0x03                  # shl r8, 3
    .byte 0xe8 ; .long memmove-.-4             # call memmove
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
    .byte 0x41,0xff,0xc8                       # dec r8d
    .byte 0x44,0x89,0x47,0x08                  # mov dword ptr [rdi + 8], r8d
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_185
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x98,0x06,0x00,0x00   # add rcx, 1688
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
.LBB11_185:
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    jle .LBB11_327
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
    .byte 0x41,0xff,0xc8                       # dec r8d
    .byte 0x44,0x39,0xc0                       # cmp eax, r8d
    .byte 0x44,0x0f,0x4c,0xc0                  # cmovl r8d, eax
    jmp .LBB11_309
.LBB11_187:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xe8 ; .long xedit_flip_h-.-4        # call xedit_flip_h
    jmp .LBB11_277
.LBB11_189:
    .byte 0x83,0x3d ; .long g_settings+9188-.-5 ; .byte 0x00 # cmp dword ptr [rip + g_settings+9188 (editor_count)], 0
    jle .LBB11_321
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x81,0xc2,0x14,0x04,0x00,0x00   # add rdx, 1044
    .byte 0x48,0x8d,0x0d ; .long g_settings+9192-.-4 # lea rcx, [rip + g_settings+9192 (editors)]
    .byte 0xe8 ; .long xexternal_launch-.-4    # call xexternal_launch
    jmp .LBB11_321
.LBB11_192:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x14,0x04,0x00,0x00   # add rbx, 1044
    .byte 0xc6,0x84,0x24,0x80,0x00,0x00,0x00,0x00 # mov byte ptr [rsp + 128], 0
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0x0f,0xb6,0x94,0x24,0x80,0x00,0x00,0x00 # movzx edx, byte ptr [rsp + 128]
    .byte 0x80,0xf2,0x01                       # xor dl, 1
    .byte 0xc7,0x44,0x24,0x20,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 32], 1
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_update-.-4          # call xdb_update
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_318
.LBB11_194:
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    .byte 0xc6,0x87,0x94,0x06,0x00,0x00,0x01   # mov byte ptr [rdi + 1684], 1
    .byte 0x80,0xbf,0x8a,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1674], 1
    jne .LBB11_321
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_sync_right_panel-.-4 # call fs_sync_right_panel
    jmp .LBB11_321
.LBB11_196:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3fe999999999999a-.-4 # movsd xmm1, qword ptr [rip + 0.8]
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    jmp .LBB11_321
.LBB11_197:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB11_295
.LBB11_199:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_dlg_resize-.-4      # call xui_dlg_resize
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB11_297
    jmp .LBB11_321
.LBB11_201:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    jmp .LBB11_321
.LBB11_202:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xe8 ; .long xedit_flip_v-.-4        # call xedit_flip_v
    jmp .LBB11_277
.LBB11_204:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    jmp .LBB11_295
.LBB11_206:
    .byte 0x4c,0x8b,0xb7,0x20,0x02,0x00,0x00   # mov r14, qword ptr [rdi + 544]
    .byte 0x4d,0x85,0xf6                       # test r14, r14
    je .LBB11_321
    .byte 0x4c,0x8d,0xbc,0x24,0x80,0x00,0x00,0x00 # lea r15, [rsp + 128]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x49,0x8d,0x9c,0x24,0x14,0x04,0x00,0x00 # lea rbx, [r12 + 1044]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0x4d,0x89,0xf9                       # mov r9, r15
    .byte 0xe8 ; .long xui_dlg_save_as_compare-.-4 # call xui_dlg_save_as_compare
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x66,0x83,0xbc,0x24,0x80,0x00,0x00,0x00,0x00 # cmp word ptr [rsp + 128], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0xe8 ; .long xsession_mark_saved-.-4 # call xsession_mark_saved
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x00,0x00,0x00 # lea rcx, [rsp + 128]
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    .byte 0x0f,0x95,0x87,0x1d,0x06,0x00,0x00   # setne byte ptr [rdi + 1565]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_prefetch_invalidate-.-4 # call fs_prefetch_invalidate
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    jmp .LBB11_321
.LBB11_210:
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
    .byte 0x41,0xff,0xc0                       # inc r8d
    jmp .LBB11_309
.LBB11_211:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xf2,0x0f,0x10,0x0d ; .long __real@3ff4000000000000-.-4 # movsd xmm1, qword ptr [rip + 1.25]
    .byte 0xe8 ; .long xui_canvas_zoom_step-.-4 # call xui_canvas_zoom_step
    jmp .LBB11_321
.LBB11_212:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_dlg_draw-.-4        # call xui_dlg_draw
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB11_297
    jmp .LBB11_321
.LBB11_214:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0xe8 ; .long xsession_undo-.-4       # call xsession_undo
    jmp .LBB11_252
.LBB11_215:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_dlg_crop-.-4        # call xui_dlg_crop
    .byte 0x48,0x85,0xc0                       # test rax, rax
    jne .LBB11_297
    jmp .LBB11_321
.LBB11_217:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    jmp .LBB11_321
.LBB11_218:
    .byte 0x44,0x8b,0x47,0x0c                  # mov r8d, dword ptr [rdi + 12]
    jmp .LBB11_308
.LBB11_219:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    jmp .LBB11_276
.LBB11_221:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    jmp .LBB11_321
.LBB11_222:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xe8 ; .long xui_canvas_fit-.-4      # call xui_canvas_fit
    jmp .LBB11_321
.LBB11_223:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xe8 ; .long xui_canvas_actual_size-.-4 # call xui_canvas_actual_size
    jmp .LBB11_321
.LBB11_224:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    jmp .LBB11_276
.LBB11_226:
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1564], 1
    jne .LBB11_230
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x81,0xc2,0x20,0x02,0x00,0x00   # add rdx, 544
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_85
    .byte 0x80,0xbf,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rdi + 1564], 0
    jne .LBB11_230
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB11_230:
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0xff,0x15 ; .long __imp_PostQuitMessage-.-4 # call qword ptr [rip + __imp_PostQuitMessage]
    jmp .LBB11_55
.LBB11_231:
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
    .byte 0x48,0x8b,0x17                       # mov rdx, qword ptr [rdi]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_dlg_slideshow-.-4   # call xui_dlg_slideshow
    jmp .LBB11_321
.LBB11_232:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x02,0x00,0x00,0x00        # mov r9d, 2
    jmp .LBB11_296
.LBB11_234:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xcreate_set_wallpaper-.-4 # call xcreate_set_wallpaper
    jmp .LBB11_321
.LBB11_236:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x81,0xc2,0x14,0x04,0x00,0x00   # add rdx, 1044
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_copy_file_to_clipboard-.-4 # call ximg_copy_file_to_clipboard
    jmp .LBB11_321
.LBB11_238:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    jmp .LBB11_295
.LBB11_240:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x01,0x00,0x00,0x00        # mov r9d, 1
    jmp .LBB11_296
.LBB11_242:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xcreate_set_wallpaper-.-4 # call xcreate_set_wallpaper
    jmp .LBB11_321
.LBB11_244:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB11_277
.LBB11_246:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x05,0x00,0x00,0x00        # mov r9d, 5
    jmp .LBB11_296
.LBB11_248:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x04,0x00,0x00,0x00        # mov r9d, 4
    jmp .LBB11_296
.LBB11_250:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0xe8 ; .long xui_canvas_toggle_fit_actual-.-4 # call xui_canvas_toggle_fit_actual
    jmp .LBB11_321
.LBB11_251:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
    .byte 0xe8 ; .long xsession_redo-.-4       # call xsession_redo
.LBB11_252:
    .byte 0x84,0xc0                            # test al, al
    jne .LBB11_299
    jmp .LBB11_321
.LBB11_253:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
    .byte 0xe8 ; .long xcreate_set_wallpaper-.-4 # call xcreate_set_wallpaper
    jmp .LBB11_321
.LBB11_255:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x02,0x00,0x00,0x00        # mov r8d, 2
    jmp .LBB11_295
.LBB11_257:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x49,0x8d,0x9c,0x24,0x14,0x04,0x00,0x00 # lea rbx, [r12 + 1044]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x8d,0xb4,0x24,0x80,0x00,0x00,0x00 # lea r14, [rsp + 128]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0x89,0xc0                       # mov r8, rax
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0xc7,0x44,0x24,0x20,0x04,0x01,0x00,0x00 # mov qword ptr [rsp + 32], 260
    .byte 0x48,0x8d,0x15 ; .long W_Rename_Image_ae346bbb-.-4 # lea rdx, [rip + W_Rename_Image_ae346bbb]
    .byte 0x4c,0x8d,0x05 ; .long W_New_filename_c0996587-.-4 # lea r8, [rip + W_New_filename_c0996587]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4d,0x89,0xf1                       # mov r9, r14
    .byte 0xe8 ; .long xui_dlg_input_text-.-4  # call xui_dlg_input_text
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x4c,0x8d,0xbc,0x24,0x80,0x10,0x00,0x00 # lea r15, [rsp + 4224]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0x49,0x89,0xd8                       # mov r8, rbx
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xff,0x15 ; .long __imp_PathRemoveFileSpecW-.-4 # call qword ptr [rip + __imp_PathRemoveFileSpecW]
    .byte 0x4c,0x89,0x74,0x24,0x28             # mov qword ptr [rsp + 40], r14
    .byte 0x4c,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], r15
    .byte 0x4c,0x8d,0x0d ; .long W_s_s_7b622107-.-4 # lea r9, [rip + W_s_s_7b622107]
    .byte 0x4c,0x8d,0xb4,0x24,0x80,0x18,0x00,0x00 # lea r14, [rsp + 6272]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xff,0x15 ; .long __imp_MoveFileW-.-4 # call qword ptr [rip + __imp_MoveFileW]
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB11_321
    .byte 0x4c,0x8d,0xb4,0x24,0x80,0x18,0x00,0x00 # lea r14, [rsp + 6272]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0xe8 ; .long xdb_rename_entry-.-4    # call xdb_rename_entry
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x48,0x8d,0x0d ; .long g_last_fs_path-.-4 # lea rcx, [rip + g_last_fs_path]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x4d,0x89,0xf0                       # mov r8, r14
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB11_269
    .byte 0x3b,0x47,0x08                       # cmp eax, dword ptr [rdi + 8]
    jge .LBB11_269
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_264
    .byte 0x49,0x8d,0x8c,0x24,0x98,0x06,0x00,0x00 # lea rcx, [r12 + 1688]
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x8b,0x47,0x0c                       # mov eax, dword ptr [rdi + 12]
.LBB11_264:
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x48,0x98                            # cdqe
    .byte 0x48,0x8b,0x0c,0xc1                  # mov rcx, qword ptr [rcx + 8*rax]
    .byte 0xe8 ; .long free-.-4                # call free
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x18,0x00,0x00 # lea rcx, [rsp + 6272]
    .byte 0xe8 ; .long _wcsdup-.-4             # call _wcsdup
    .byte 0x48,0x8b,0x0f                       # mov rcx, qword ptr [rdi]
    .byte 0x48,0x63,0x57,0x0c                  # movsxd rdx, dword ptr [rdi + 12]
    .byte 0x48,0x89,0x04,0xd1                  # mov qword ptr [rcx + 8*rdx], rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_prefetch_invalidate-.-4 # call fs_prefetch_invalidate
    .byte 0x80,0xbf,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1736], 1
    jne .LBB11_266
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x98,0x06,0x00,0x00   # add rcx, 1688
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB11_266:
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_269
    .byte 0x80,0xbf,0x8d,0x06,0x00,0x00,0x01   # cmp byte ptr [rdi + 1677], 1
    jne .LBB11_269
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x35 ; .long __imp_SendMessageW-.-4 # mov rsi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x82,0x01,0x00,0x00             # mov edx, 386
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
    .byte 0x48,0x8d,0x8c,0x24,0x80,0x18,0x00,0x00 # lea rcx, [rsp + 6272]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0xba,0x81,0x01,0x00,0x00             # mov edx, 385
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd6                            # call rsi
    .byte 0x4c,0x63,0x47,0x0c                  # movsxd r8, dword ptr [rdi + 12]
    .byte 0x48,0x8b,0x8f,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1632]
    .byte 0xba,0x86,0x01,0x00,0x00             # mov edx, 390
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd6                            # call rsi
.LBB11_269:
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
    jmp .LBB11_299
.LBB11_270:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_copy_to_clipboard-.-4 # call ximg_copy_to_clipboard
    jmp .LBB11_321
.LBB11_272:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x04,0x00,0x00,0x00             # mov edx, 4
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB11_277
.LBB11_274:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x02,0x00,0x00,0x00             # mov edx, 2
.LBB11_276:
    .byte 0xe8 ; .long xedit_rotate90-.-4      # call xedit_rotate90
.LBB11_277:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    jmp .LBB11_298
.LBB11_278:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x81,0xc2,0x14,0x04,0x00,0x00   # add rdx, 1044
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long ximg_copy_text_to_clipboard-.-4 # call ximg_copy_text_to_clipboard
    jmp .LBB11_321
.LBB11_280:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x49,0x81,0xc4,0x14,0x04,0x00,0x00   # add r12, 1044
    .byte 0x4c,0x89,0x64,0x24,0x20             # mov qword ptr [rsp + 32], r12
    .byte 0x4c,0x8d,0x0d ; .long W_select_s_e773caaf-.-4 # lea r9, [rip + W_select_s_e773caaf]
    .byte 0x48,0x8d,0xbc,0x24,0x80,0x00,0x00,0x00 # lea rdi, [rsp + 128]
    .byte 0xba,0x14,0x01,0x00,0x00             # mov edx, 276
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0xc7,0x44,0x24,0x28,0x01,0x00,0x00,0x00 # mov dword ptr [rsp + 40], 1
    .byte 0x48,0xc7,0x44,0x24,0x20,0x00,0x00,0x00,0x00 # mov qword ptr [rsp + 32], 0
    .byte 0x48,0x8d,0x15 ; .long W_open_e494eeef-.-4 # lea rdx, [rip + W_open_e494eeef]
    .byte 0x4c,0x8d,0x05 ; .long W_explorer_exe_3149293b-.-4 # lea r8, [rip + W_explorer_exe_3149293b]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0xff,0x15 ; .long __imp_ShellExecuteW-.-4 # call qword ptr [rip + __imp_ShellExecuteW]
    jmp .LBB11_321
.LBB11_282:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe2                       # mov rdx, r12
    .byte 0x48,0x81,0xc2,0x14,0x04,0x00,0x00   # add rdx, 1044
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xe8 ; .long xui_dlg_exif_comment-.-4 # call xui_dlg_exif_comment
    jmp .LBB11_321
.LBB11_284:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x03,0x00,0x00,0x00        # mov r8d, 3
    jmp .LBB11_295
.LBB11_286:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x49,0x81,0xc4,0x14,0x04,0x00,0x00   # add r12, 1044
    .byte 0x4c,0x89,0xa4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r12
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xe8 ; .long xui_dlg_print-.-4       # call xui_dlg_print
    jmp .LBB11_321
.LBB11_288:
    .byte 0x66,0x83,0xbf,0x14,0x04,0x00,0x00,0x00 # cmp word ptr [rdi + 1044], 0
    je .LBB11_321
    .byte 0x49,0x81,0xc4,0x14,0x04,0x00,0x00   # add r12, 1044
    .byte 0x4c,0x89,0xa4,0x24,0x80,0x00,0x00,0x00 # mov qword ptr [rsp + 128], r12
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xe8 ; .long xui_dlg_email-.-4       # call xui_dlg_email
    jmp .LBB11_321
.LBB11_290:
    .byte 0x48,0x8b,0x8f,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1592]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    jmp .LBB11_321
.LBB11_291:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB11_277
.LBB11_293:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x04,0x00,0x00,0x00        # mov r8d, 4
.LBB11_295:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
.LBB11_296:
    .byte 0xe8 ; .long xui_dlg_adjust_effects-.-4 # call xui_dlg_adjust_effects
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB11_321
.LBB11_297:
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x20,0x02,0x00,0x00   # add rcx, 544
.LBB11_298:
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xsession_commit-.-4     # call xsession_commit
.LBB11_299:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long fs_refresh_view-.-4     # call fs_refresh_view
    jmp .LBB11_321
.LBB11_300:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x01,0x00,0x00,0x00             # mov edx, 1
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB11_277
.LBB11_302:
    .byte 0x48,0x8b,0x8f,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB11_321
    .byte 0x4c,0x89,0xe3                       # mov rbx, r12
    .byte 0x48,0x81,0xc3,0x20,0x02,0x00,0x00   # add rbx, 544
    .byte 0xba,0x03,0x00,0x00,0x00             # mov edx, 3
    .byte 0xe8 ; .long xedit_color_effect-.-4  # call xedit_color_effect
    jmp .LBB11_277
.LBB11_304:
    .byte 0x48,0x8b,0x97,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB11_321
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb8,0x05,0x00,0x00,0x00        # mov r8d, 5
    .byte 0x41,0xb9,0x03,0x00,0x00,0x00        # mov r9d, 3
    jmp .LBB11_296
.LBB11_306:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    jmp .LBB11_310
.LBB11_307:
    .byte 0x44,0x8b,0x47,0x08                  # mov r8d, dword ptr [rdi + 8]
.LBB11_308:
    .byte 0x41,0xff,0xc8                       # dec r8d
.LBB11_309:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
.LBB11_310:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long fs_load_index-.-4       # call fs_load_index
    jmp .LBB11_321
.LBB11_311:
    .byte 0x48,0x83,0xbf,0x78,0x06,0x00,0x00,0x00 # cmp qword ptr [rdi + 1656], 0
    je .LBB11_321
    .byte 0x4c,0x89,0xe1                       # mov rcx, r12
    .byte 0x48,0x81,0xc1,0x14,0x04,0x00,0x00   # add rcx, 1044
    .byte 0x48,0x89,0xcb                       # mov rbx, rcx
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x84,0xc0                            # test al, al
    je .LBB11_321
    .byte 0x48,0x8b,0x8f,0x78,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1656]
    .byte 0x48,0x8d,0xbc,0x24,0x80,0x10,0x00,0x00 # lea rdi, [rsp + 4224]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0x00,0x04,0x00,0x00        # mov r8d, 1024
    .byte 0xff,0x15 ; .long __imp_GetWindowTextW-.-4 # call qword ptr [rip + __imp_GetWindowTextW]
    .byte 0x0f,0x57,0xc0                       # xorps xmm0, xmm0
    .byte 0x0f,0x11,0x44,0x24,0x30             # movups xmmword ptr [rsp + 48], xmm0
    .byte 0x48,0x8d,0x84,0x24,0x80,0x00,0x00,0x00 # lea rax, [rsp + 128]
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0xc7,0x44,0x24,0x28,0x00,0x10,0x00,0x00 # mov dword ptr [rsp + 40], 4096
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_WideCharToMultiByte-.-4 # call qword ptr [rip + __imp_WideCharToMultiByte]
    .byte 0x85,0xc0                            # test eax, eax
    jle .LBB11_324
    .byte 0x48,0x8d,0x94,0x24,0x80,0x00,0x00,0x00 # lea rdx, [rsp + 128]
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0xe8 ; .long xmeta_write_jpeg_comment_lossless-.-4 # call xmeta_write_jpeg_comment_lossless
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0x41,0x89,0xc1                       # mov r9d, eax
    .byte 0x41,0x83,0xe1,0x01                  # and r9d, 1
    .byte 0x41,0xc1,0xe1,0x04                  # shl r9d, 4
    .byte 0x41,0x83,0xc1,0x30                  # add r9d, 48
    .byte 0x48,0x8d,0x0d ; .long W_JPEG_comment_saved_losslessly_e0114618-.-4 # lea rcx, [rip + W_JPEG_comment_saved_losslessly_e0114618]
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_comment_54ffe902-.-4 # lea rdx, [rip + W_Could_not_save_the_comment_54ffe902]
    .byte 0xa8,0x01                            # test al, 1
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
    jmp .LBB11_325
.LBB11_315:
    .byte 0xb9,0x10,0x00,0x00,0x00             # mov ecx, 16
    .byte 0xff,0x15 ; .long __imp_GetKeyState-.-4 # call qword ptr [rip + __imp_GetKeyState]
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x66,0x85,0xc0                       # test ax, ax
    .byte 0x41,0x0f,0x98,0xc0                  # sets r8b
    .byte 0x49,0x81,0xc0,0x05,0x10,0x00,0x00   # add r8, 4101
.LBB11_316:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
.LBB11_317:
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB11_85
.LBB11_318:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_tag_07de71a5-.-4 # lea rdx, [rip + W_Could_not_save_the_tag_07de71a5]
.LBB11_319:
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
.LBB11_320:
    .byte 0xe8 ; .long xui_msgbox-.-4          # call xui_msgbox
.LBB11_321:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_SetFocus-.-4 # call qword ptr [rip + __imp_SetFocus]
    jmp .LBB11_85
.LBB11_322:
    .byte 0x41,0xb8,0x06,0x10,0x00,0x00        # mov r8d, 4102
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
    jmp .LBB11_321
.LBB11_323:
    .byte 0x4c,0x8d,0x84,0x24,0x80,0x10,0x00,0x00 # lea r8, [rsp + 4224]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0x4c,0x89,0xf2                       # mov rdx, r14
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xui_transfer_file-.-4   # call xui_transfer_file
    jmp .LBB11_321
.LBB11_324:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_save_the_comment_54ffe902-.-4 # lea rdx, [rip + W_Could_not_save_the_comment_54ffe902]
    .byte 0x41,0xb9,0x30,0x00,0x00,0x00        # mov r9d, 48
.LBB11_325:
    .byte 0x4c,0x8d,0x05 ; .long W_xImageMachine_a3b5be7f-.-4 # lea r8, [rip + W_xImageMachine_a3b5be7f]
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    jmp .LBB11_320
.LBB11_326:
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_delete_this_image_1cb51a9c-.-4 # lea rdx, [rip + W_Could_not_delete_this_image_1cb51a9c]
    jmp .LBB11_319
.LBB11_327:
    .byte 0x4c,0x89,0xe9                       # mov rcx, r13
    .byte 0xff,0x15 ; .long __imp_DestroyWindow-.-4 # call qword ptr [rip + __imp_DestroyWindow]
    jmp .LBB11_321
.LBB11_328:
    .byte 0x48,0x8b,0x8c,0x24,0x88,0x1a,0x00,0x00 # mov rcx, qword ptr [rsp + 6792]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .section .rdata,"dr"
    .p2align 2, 0x0
.LJTI11_0:
    .long .LBB11_13-.LJTI11_0
    .long .LBB11_70-.LJTI11_0
    .long .LBB11_76-.LJTI11_0
    .long .LBB11_67-.LJTI11_0
    .long .LBB11_152-.LJTI11_0
    .long .LBB11_152-.LJTI11_0
    .long .LBB11_152-.LJTI11_0
    .long .LBB11_152-.LJTI11_0
    .long .LBB11_62-.LJTI11_0
.LJTI11_1:
    .long .LBB11_93-.LJTI11_1
    .long .LBB11_206-.LJTI11_1
    .long .LBB11_154-.LJTI11_1
    .long .LBB11_154-.LJTI11_1
    .long .LBB11_257-.LJTI11_1
    .long .LBB11_169-.LJTI11_1
    .long .LBB11_288-.LJTI11_1
    .long .LBB11_286-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_280-.LJTI11_1
    .long .LBB11_226-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_214-.LJTI11_1
    .long .LBB11_251-.LJTI11_1
    .long .LBB11_199-.LJTI11_1
    .long .LBB11_215-.LJTI11_1
    .long .LBB11_212-.LJTI11_1
    .long .LBB11_219-.LJTI11_1
    .long .LBB11_224-.LJTI11_1
    .long .LBB11_274-.LJTI11_1
    .long .LBB11_187-.LJTI11_1
    .long .LBB11_202-.LJTI11_1
    .long .LBB11_201-.LJTI11_1
    .long .LBB11_221-.LJTI11_1
    .long .LBB11_217-.LJTI11_1
    .long .LBB11_290-.LJTI11_1
    .long .LBB11_282-.LJTI11_1
    .long .LBB11_189-.LJTI11_1
    .long .LBB11_270-.LJTI11_1
    .long .LBB11_236-.LJTI11_1
    .long .LBB11_278-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_197-.LJTI11_1
    .long .LBB11_238-.LJTI11_1
    .long .LBB11_255-.LJTI11_1
    .long .LBB11_284-.LJTI11_1
    .long .LBB11_291-.LJTI11_1
    .long .LBB11_300-.LJTI11_1
    .long .LBB11_244-.LJTI11_1
    .long .LBB11_302-.LJTI11_1
    .long .LBB11_272-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_293-.LJTI11_1
    .long .LBB11_204-.LJTI11_1
    .long .LBB11_240-.LJTI11_1
    .long .LBB11_232-.LJTI11_1
    .long .LBB11_304-.LJTI11_1
    .long .LBB11_248-.LJTI11_1
    .long .LBB11_246-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_106-.LJTI11_1
    .long .LBB11_250-.LJTI11_1
    .long .LBB11_211-.LJTI11_1
    .long .LBB11_196-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_192-.LJTI11_1
    .long .LBB11_223-.LJTI11_1
    .long .LBB11_222-.LJTI11_1
    .long .LBB11_210-.LJTI11_1
    .long .LBB11_218-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_88-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_231-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_321-.LJTI11_1
    .long .LBB11_234-.LJTI11_1
    .long .LBB11_242-.LJTI11_1
    .long .LBB11_253-.LJTI11_1
.LJTI11_2:
    .long .LBB11_93-.LJTI11_2
    .long .LBB11_206-.LJTI11_2
    .long .LBB11_214-.LJTI11_2
    .long .LBB11_199-.LJTI11_2
    .long .LBB11_215-.LJTI11_2
    .long .LBB11_212-.LJTI11_2
    .long .LBB11_219-.LJTI11_2
    .long .LBB11_224-.LJTI11_2
    .long .LBB11_187-.LJTI11_2
    .long .LBB11_202-.LJTI11_2
    .long .LBB11_197-.LJTI11_2
    .long .LBB11_204-.LJTI11_2
    .long .LBB11_217-.LJTI11_2
    .long .LBB11_201-.LJTI11_2
    .long .LBB11_221-.LJTI11_2
    .long .LBB11_189-.LJTI11_2
    .long .LBB11_306-.LJTI11_2
    .long .LBB11_218-.LJTI11_2
    .long .LBB11_210-.LJTI11_2
    .long .LBB11_307-.LJTI11_2
    .long .LBB11_222-.LJTI11_2
    .long .LBB11_223-.LJTI11_2
    .long .LBB11_211-.LJTI11_2
    .long .LBB11_196-.LJTI11_2
    .long .LBB11_192-.LJTI11_2
    .long .LBB11_231-.LJTI11_2
    .long .LBB11_169-.LJTI11_2
    .long .LBB11_106-.LJTI11_2
    .long .LBB11_226-.LJTI11_2
    .long .LBB11_311-.LJTI11_2
.LJTI11_3:
    .long .LBB11_59-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_105-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_122-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_97-.LJTI11_3
    .long .LBB11_59-.LJTI11_3
    .long .LBB11_97-.LJTI11_3
    .long .LBB11_134-.LJTI11_3
    .long .LBB11_119-.LJTI11_3
    .long .LBB11_59-.LJTI11_3
    .long .LBB11_59-.LJTI11_3
    .long .LBB11_97-.LJTI11_3
    .long .LBB11_97-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_110-.LJTI11_3
    .long .LBB11_120-.LJTI11_3
    .long .LBB11_117-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_118-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_114-.LJTI11_3
    .long .LBB11_131-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_140-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_115-.LJTI11_3
    .long .LBB11_132-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_138-.LJTI11_3
    .long .LBB11_137-.LJTI11_3
    .long .LBB11_142-.LJTI11_3
    .long .LBB11_135-.LJTI11_3
    .long .LBB11_112-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_107-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_104-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_139-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_105-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_107-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_104-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_143-.LJTI11_3
    .long .LBB11_109-.LJTI11_3
    .text
    .seh_endproc

# fs_panel_proc(hwnd, msg, wp, lp)
    .def fs_panel_proc; .scl 3; .type 32; .endef
    .p2align 2
fs_panel_proc:
    .seh_proc fs_panel_proc
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x4c,0x89,0xc6                       # mov rsi, r8
    # kill: def $edx killed $edx def $rdx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x81,0xfa,0x10,0x01,0x00,0x00        # cmp edx, 272
    jle .LBB12_1
    .byte 0x81,0xfa,0x11,0x01,0x00,0x00        # cmp edx, 273
    je .LBB12_8
    .byte 0x81,0xfa,0x35,0x01,0x00,0x00        # cmp edx, 309
    je .LBB12_7
    .byte 0x81,0xfa,0x38,0x01,0x00,0x00        # cmp edx, 312
    jne .LBB12_10
.LBB12_7:
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme+8-.-4      # mov edx, dword ptr [rip + g_theme+8]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+72-.-4 # mov rax, qword ptr [rip + g_theme+72]
    jmp .LBB12_16
.LBB12_1:
    .byte 0x83,0xfa,0x14                       # cmp edx, 20
    je .LBB12_14
    .byte 0x83,0xfa,0x2b                       # cmp edx, 43
    jne .LBB12_10
    .byte 0x4c,0x89,0xc9                       # mov rcx, r9
    .byte 0xe8 ; .long xtheme_draw_button-.-4  # call xtheme_draw_button
    jmp .LBB12_15
.LBB12_8:
    .byte 0x4c,0x89,0xcf                       # mov rdi, r9
    .byte 0xff,0x15 ; .long __imp_GetParent-.-4 # call qword ptr [rip + __imp_GetParent]
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB12_18
    .byte 0x49,0x89,0xf9                       # mov r9, rdi
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0xba,0x11,0x01,0x00,0x00             # mov edx, 273
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB12_14:
    .byte 0x48,0x8d,0x7c,0x24,0x20             # lea rdi, [rsp + 32]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x4c,0x8b,0x05 ; .long g_theme+72-.-4 # mov r8, qword ptr [rip + g_theme+72]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_FillRect-.-4 # call qword ptr [rip + __imp_FillRect]
.LBB12_15:
    .byte 0xb8,0x01,0x00,0x00,0x00             # mov eax, 1
.LBB12_16:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xca                       # cmp rdx, rcx
    jne .LBB12_18
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB12_10:
    .byte 0x8d,0x82,0xcd,0xfe,0xff,0xff        # lea eax, [rdx - 307]
    .byte 0x83,0xf8,0x01                       # cmp eax, 1
    ja .LBB12_12
    .byte 0x8b,0x15 ; .long g_theme+24-.-4     # mov edx, dword ptr [rip + g_theme+24]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetTextColor-.-4 # call qword ptr [rip + __imp_SetTextColor]
    .byte 0x8b,0x15 ; .long g_theme+44-.-4     # mov edx, dword ptr [rip + g_theme+44]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_SetBkColor-.-4 # call qword ptr [rip + __imp_SetBkColor]
    .byte 0x48,0x8b,0x05 ; .long g_theme+88-.-4 # mov rax, qword ptr [rip + g_theme+88]
    jmp .LBB12_16
.LBB12_12:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x4c,0x8b,0x05 ; .long __security_cookie-.-4 # mov r8, qword ptr [rip + __security_cookie]
    .byte 0x49,0x39,0xc0                       # cmp r8, rax
    jne .LBB12_18
    # kill: def $edx killed $edx killed $rdx
    .byte 0x49,0x89,0xf0                       # mov r8, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_DefWindowProcW-.-4 # rex64 jmp qword ptr [rip + __imp_DefWindowProcW]
.LBB12_18:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_prefetch_thread_fn(param)
    .def fs_prefetch_thread_fn; .scl 3; .type 32; .endef
    .p2align 2
fs_prefetch_thread_fn:
    .seh_proc fs_prefetch_thread_fn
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
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x30,0x02,0x00,0x00 # mov qword ptr [rsp + 560], rax
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xff,0x15 ; .long __imp_CoInitializeEx-.-4 # call qword ptr [rip + __imp_CoInitializeEx]
    .byte 0x48,0x8d,0xbe,0x98,0x06,0x00,0x00   # lea rdi, [rsi + 1688]
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x80,0xbe,0xc9,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1737], 0
    je .LBB13_1
.LBB13_32:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB13_33:
    .byte 0xff,0x15 ; .long __imp_CoUninitialize-.-4 # call qword ptr [rip + __imp_CoUninitialize]
    .byte 0x48,0x8b,0x84,0x24,0x30,0x02,0x00,0x00 # mov rax, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB13_46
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
.LBB13_1:
    .byte 0x48,0x8d,0x9e,0xc0,0x06,0x00,0x00   # lea rbx, [rsi + 1728]
    .byte 0x4c,0x8d,0xbe,0xd8,0x06,0x00,0x00   # lea r15, [rsi + 1752]
    .byte 0x41,0xbe,0xff,0xff,0xff,0xff        # mov r14d, -1
    .byte 0x4c,0x8b,0x25 ; .long __imp_SleepConditionVariableCS-.-4 # mov r12, qword ptr [rip + __imp_SleepConditionVariableCS]
    jmp .LBB13_2
.LBB13_4:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x80,0xbe,0xc9,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1737], 0
    jne .LBB13_32
.LBB13_2:  # inner loop
    .byte 0x8b,0x46,0x08                       # mov eax, dword ptr [rsi + 8]
    .byte 0x83,0xf8,0x02                       # cmp eax, 2
    jl .LBB13_4
    .byte 0x48,0x83,0x3e,0x00                  # cmp qword ptr [rsi], 0
    je .LBB13_4
    .byte 0x8b,0xae,0xd0,0x06,0x00,0x00        # mov ebp, dword ptr [rsi + 1744]
    .byte 0x8b,0x8e,0xd4,0x06,0x00,0x00        # mov ecx, dword ptr [rsi + 1748]
    .byte 0xc1,0xf9,0x1f                       # sar ecx, 31
    .byte 0x83,0xc9,0x01                       # or ecx, 1
    .byte 0x41,0x89,0xcd                       # mov r13d, ecx
    .byte 0x41,0x01,0xed                       # add r13d, ebp
    js .LBB13_6
    .byte 0x41,0x39,0xc5                       # cmp r13d, eax
    jb .LBB13_9
    .byte 0x44,0x0f,0xb6,0x2d ; .long g_settings+824-.-4 # movzx r13d, byte ptr [rip + g_settings+824 (wrap_navigation)]
    .byte 0x41,0x83,0xf5,0x01                  # xor r13d, 1
    .byte 0x41,0xf7,0xdd                       # neg r13d
.LBB13_9:
    .byte 0x29,0xcd                            # sub ebp, ecx
    js .LBB13_10
.LBB13_11:
    .byte 0x39,0xc5                            # cmp ebp, eax
    jb .LBB13_13
    .byte 0x0f,0xb6,0x2d ; .long g_settings+824-.-4 # movzx ebp, byte ptr [rip + g_settings+824 (wrap_navigation)]
    .byte 0x83,0xf5,0x01                       # xor ebp, 1
    .byte 0xf7,0xdd                            # neg ebp
    jmp .LBB13_13
.LBB13_6:
    .byte 0x44,0x8d,0x68,0xff                  # lea r13d, [rax - 1]
    .byte 0x80,0x3d ; .long g_settings+824-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+824 (wrap_navigation)], 0
    .byte 0x45,0x0f,0x44,0xee                  # cmove r13d, r14d
    .byte 0x29,0xcd                            # sub ebp, ecx
    jns .LBB13_11
.LBB13_10:
    .byte 0xff,0xc8                            # dec eax
    .byte 0x80,0x3d ; .long g_settings+824-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+824 (wrap_navigation)], 0
    .byte 0x41,0x0f,0x44,0xc6                  # cmove eax, r14d
    .byte 0x89,0xc5                            # mov ebp, eax
.LBB13_13:
    .byte 0x41,0x8b,0x07                       # mov eax, dword ptr [r15]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_17
    .byte 0x44,0x39,0xe8                       # cmp eax, r13d
    je .LBB13_17
    .byte 0x39,0xe8                            # cmp eax, ebp
    je .LBB13_17
    .byte 0x48,0x8b,0x8e,0xe0,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1760]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x86,0xe0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 1760], 0
    .byte 0xc7,0x86,0xd8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rsi + 1752], -1
.LBB13_17:
    .byte 0x8b,0x86,0xe8,0x06,0x00,0x00        # mov eax, dword ptr [rsi + 1768]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB13_21
    .byte 0x44,0x39,0xe8                       # cmp eax, r13d
    je .LBB13_21
    .byte 0x39,0xe8                            # cmp eax, ebp
    je .LBB13_21
    .byte 0x48,0x8b,0x8e,0xf0,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1776]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x86,0xf0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rsi + 1776], 0
    .byte 0xc7,0x86,0xe8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rsi + 1768], -1
    .byte 0xb8,0xff,0xff,0xff,0xff             # mov eax, -1
.LBB13_21:
    .byte 0x45,0x85,0xed                       # test r13d, r13d
    js .LBB13_26
    .byte 0x44,0x3b,0xae,0xd0,0x06,0x00,0x00   # cmp r13d, dword ptr [rsi + 1744]
    je .LBB13_26
    .byte 0x44,0x3b,0x6e,0x08                  # cmp r13d, dword ptr [rsi + 8]
    jge .LBB13_26
    .byte 0x45,0x39,0x2f                       # cmp dword ptr [r15], r13d
    je .LBB13_26
    .byte 0x44,0x39,0xe8                       # cmp eax, r13d
    jne .LBB13_35
.LBB13_26:
    .byte 0x85,0xed                            # test ebp, ebp
    js .LBB13_31
    .byte 0x3b,0xae,0xd0,0x06,0x00,0x00        # cmp ebp, dword ptr [rsi + 1744]
    je .LBB13_31
    .byte 0x3b,0x6e,0x08                       # cmp ebp, dword ptr [rsi + 8]
    jge .LBB13_31
    .byte 0x41,0x39,0x2f                       # cmp dword ptr [r15], ebp
    je .LBB13_31
    .byte 0x41,0x89,0xed                       # mov r13d, ebp
    .byte 0x39,0xe8                            # cmp eax, ebp
    je .LBB13_31
.LBB13_35:
    .byte 0x4d,0x89,0xfe                       # mov r14, r15
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x44,0x89,0xe9                       # mov ecx, r13d
    .byte 0x4c,0x8b,0x04,0xc8                  # mov r8, qword ptr [rax + 8*rcx]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
    .byte 0x44,0x8b,0xa6,0xcc,0x06,0x00,0x00   # mov r12d, dword ptr [rsi + 1740]
    .byte 0x0f,0xb6,0x2d ; .long g_settings+821-.-4 # movzx ebp, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x44,0x0f,0xb6,0xbe,0xc9,0x06,0x00,0x00 # movzx r15d, byte ptr [rsi + 1737]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x45,0x84,0xff                       # test r15b, r15b
    jne .LBB13_33
    .byte 0x66,0x83,0x7c,0x24,0x28,0x00        # cmp word ptr [rsp + 40], 0
    je .LBB13_45
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0x89,0xe8                       # mov r8d, ebp
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x80,0xbe,0xc9,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1737], 0
    jne .LBB13_44
    .byte 0x44,0x3b,0xa6,0xcc,0x06,0x00,0x00   # cmp r12d, dword ptr [rsi + 1740]
    jne .LBB13_44
    .byte 0x41,0x83,0x3e,0x00                  # cmp dword ptr [r14], 0
    js .LBB13_40
    .byte 0x41,0xbc,0x01,0x00,0x00,0x00        # mov r12d, 1
    .byte 0x83,0xbe,0xe8,0x06,0x00,0x00,0x00   # cmp dword ptr [rsi + 1768], 0
    js .LBB13_43
    .byte 0x48,0x8b,0x8e,0xf0,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1776]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB13_43
.LBB13_31:
    .byte 0x48,0x89,0xd9                       # mov rcx, rbx
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0x41,0xb8,0xff,0xff,0xff,0xff        # mov r8d, -1
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x80,0xbe,0xc9,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1737], 1
    jne .LBB13_2
    jmp .LBB13_32
.LBB13_44:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    jmp .LBB13_45
.LBB13_40:
    .byte 0x45,0x31,0xe4                       # xor r12d, r12d
.LBB13_43:
    .byte 0x41,0xc1,0xe4,0x04                  # shl r12d, 4
    .byte 0x47,0x89,0x2c,0x26                  # mov dword ptr [r14 + r12], r13d
    .byte 0x4f,0x89,0x7c,0x26,0x08             # mov qword ptr [r14 + r12 + 8], r15
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
.LBB13_45:
    .byte 0x41,0xb8,0x08,0x02,0x00,0x00        # mov r8d, 520
    .byte 0x48,0x8d,0x4c,0x24,0x28             # lea rcx, [rsp + 40]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x80,0xbe,0xc9,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1737], 0
    .byte 0x4d,0x89,0xf7                       # mov r15, r14
    .byte 0x41,0xbe,0xff,0xff,0xff,0xff        # mov r14d, -1
    .byte 0x4c,0x8b,0x25 ; .long __imp_SleepConditionVariableCS-.-4 # mov r12, qword ptr [rip + __imp_SleepConditionVariableCS]
    je .LBB13_2
    jmp .LBB13_32
.LBB13_46:
    .byte 0x48,0x8b,0x8c,0x24,0x30,0x02,0x00,0x00 # mov rcx, qword ptr [rsp + 560]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_load_index(hwnd, st, index, frame)
    .def fs_load_index; .scl 3; .type 32; .endef
    .p2align 2
fs_load_index:
    .seh_proc fs_load_index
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
    .byte 0x48,0x83,0xec,0x38                  # sub rsp, 56
    .seh_stackalloc 56
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x83,0x7a,0x08,0x00                  # cmp dword ptr [rdx + 8], 0
    jle .LBB14_50
    .byte 0x44,0x89,0xcb                       # mov ebx, r9d
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x80,0xba,0x1c,0x06,0x00,0x00,0x01   # cmp byte ptr [rdx + 1564], 1
    jne .LBB14_5
    .byte 0x44,0x89,0xc7                       # mov edi, r8d
    .byte 0x48,0x8d,0x96,0x20,0x02,0x00,0x00   # lea rdx, [rsi + 544]
    .byte 0xe8 ; .long xui_confirm_edits-.-4   # call xui_confirm_edits
    .byte 0x84,0xc0                            # test al, al
    je .LBB14_8
    .byte 0x80,0xbe,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1564], 0
    .byte 0x41,0x89,0xf8                       # mov r8d, edi
    jne .LBB14_5
    .byte 0xc6,0x05 ; .long g_fs_folder_modified-.-5 ; .byte 0x01 # mov byte ptr [rip + g_fs_folder_modified], 1
.LBB14_5:
    .byte 0x8b,0x46,0x0c                       # mov eax, dword ptr [rsi + 12]
    .byte 0x45,0x85,0xc0                       # test r8d, r8d
    js .LBB14_6
    .byte 0x8b,0x4e,0x08                       # mov ecx, dword ptr [rsi + 8]
    .byte 0x41,0x39,0xc8                       # cmp r8d, ecx
    .byte 0x0f,0x9c,0xc2                       # setl dl
    .byte 0xff,0xc9                            # dec ecx
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xf6,0x05 ; .long g_settings+824-.-5 ; .byte 0x01 # test byte ptr [rip + g_settings+824 (wrap_navigation)], 1
    .byte 0x44,0x0f,0x44,0xc9                  # cmove r9d, ecx
    jmp .LBB14_13
.LBB14_6:
    .byte 0x8b,0x4e,0x08                       # mov ecx, dword ptr [rsi + 8]
    .byte 0x80,0x3d ; .long g_settings+824-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+824 (wrap_navigation)], 0
    je .LBB14_7
    .byte 0x44,0x8d,0x41,0xff                  # lea r8d, [rcx - 1]
    .byte 0xf7,0xd9                            # neg ecx
    .byte 0x0f,0x91,0xc2                       # setno dl
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0x44,0x89,0xc1                       # mov ecx, r8d
    jmp .LBB14_13
.LBB14_8:
    .byte 0x80,0xbe,0x8d,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1677], 1
    jne .LBB14_50
    .byte 0x4c,0x63,0x46,0x0c                  # movsxd r8, dword ptr [rsi + 12]
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x15 ; .long __security_cookie-.-4 # mov rdx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc2                       # cmp rdx, rax
    jne .LBB14_52
    .byte 0xba,0x86,0x01,0x00,0x00             # mov edx, 390
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_SendMessageW-.-4 # rex64 jmp qword ptr [rip + __imp_SendMessageW]
.LBB14_7:
    .byte 0x85,0xc9                            # test ecx, ecx
    .byte 0x0f,0x9f,0xc2                       # setg dl
    .byte 0xff,0xc9                            # dec ecx
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x41,0x89,0xc9                       # mov r9d, ecx
.LBB14_13:
    .byte 0x84,0xd2                            # test dl, dl
    .byte 0x45,0x0f,0x44,0xc1                  # cmove r8d, r9d
    .byte 0x41,0x39,0xc0                       # cmp r8d, eax
    .byte 0x0f,0x9c,0xc2                       # setl dl
    .byte 0x31,0xc1                            # xor ecx, eax
    .byte 0x44,0x09,0xc1                       # or ecx, r8d
    .byte 0x0f,0x95,0xc0                       # setne al
    .byte 0x20,0xd0                            # and al, dl
    .byte 0x0f,0xb6,0xc0                       # movzx eax, al
    .byte 0xf7,0xd8                            # neg eax
    .byte 0x83,0xc8,0x01                       # or eax, 1
    .byte 0x89,0x46,0x10                       # mov dword ptr [rsi + 16], eax
    .byte 0x44,0x89,0x46,0x0c                  # mov dword ptr [rsi + 12], r8d
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x49,0x63,0xc8                       # movsxd rcx, r8d
    .byte 0x48,0x8b,0x3c,0xc8                  # mov rdi, qword ptr [rax + 8*rcx]
    .byte 0x80,0xbe,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1584], 0
    jne .LBB14_17
    .byte 0x48,0x85,0xff                       # test rdi, rdi
    je .LBB14_17
    .byte 0x66,0x83,0x3f,0x00                  # cmp word ptr [rdi], 0
    je .LBB14_17
    .byte 0x48,0x8d,0x0d ; .long g_last_fs_path-.-4 # lea rcx, [rip + g_last_fs_path]
    .byte 0xba,0x04,0x01,0x00,0x00             # mov edx, 260
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long wcscpy_s-.-4            # call wcscpy_s
.LBB14_17:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_PathFindExtensionW-.-4 # call qword ptr [rip + __imp_PathFindExtensionW]
    .byte 0x41,0xbe,0x01,0x00,0x00,0x00        # mov r14d, 1
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB14_28
    .byte 0x49,0x89,0xc7                       # mov r15, rax
    .byte 0x66,0x83,0x38,0x00                  # cmp word ptr [rax], 0
    je .LBB14_28
    .byte 0x48,0x8d,0x15 ; .long W_gif_58375eac-.-4 # lea rdx, [rip + W_gif_58375eac]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_tif_0a181207-.-4 # lea rdx, [rip + W_tif_0a181207]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_tiff_cef5d3ff-.-4 # lea rdx, [rip + W_tiff_cef5d3ff]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_webp_51e8bb06-.-4 # lea rdx, [rip + W_webp_51e8bb06]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_heic_d3fdfc05-.-4 # lea rdx, [rip + W_heic_d3fdfc05]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_heif_30a0531b-.-4 # lea rdx, [rip + W_heif_30a0531b]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_ico_e7beae2f-.-4 # lea rdx, [rip + W_ico_e7beae2f]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    je .LBB14_27
    .byte 0x48,0x8d,0x15 ; .long W_cur_6ca89468-.-4 # lea rdx, [rip + W_cur_6ca89468]
    .byte 0x4c,0x89,0xf9                       # mov rcx, r15
    .byte 0xe8 ; .long _wcsicmp-.-4            # call _wcsicmp
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB14_28
.LBB14_27:
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_get_frame_count-.-4 # call ximg_get_frame_count
    .byte 0x41,0x89,0xc6                       # mov r14d, eax
.LBB14_28:
    .byte 0x44,0x89,0xb6,0x2c,0x06,0x00,0x00   # mov dword ptr [rsi + 1580], r14d
    .byte 0x41,0x8d,0x56,0xff                  # lea edx, [r14 - 1]
    .byte 0x85,0xdb                            # test ebx, ebx
    .byte 0x0f,0x49,0xd3                       # cmovns edx, ebx
    .byte 0x31,0xc0                            # xor eax, eax
    .byte 0x44,0x39,0xf2                       # cmp edx, r14d
    .byte 0x0f,0x4c,0xc2                       # cmovl eax, edx
    .byte 0x89,0x86,0x28,0x06,0x00,0x00        # mov dword ptr [rsi + 1576], eax
    .byte 0x85,0xc0                            # test eax, eax
    jne .LBB14_42
    .byte 0x80,0xbe,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1736], 1
    .byte 0xba,0x00,0x00,0x00,0x00             # mov edx, 0
    jne .LBB14_42
    .byte 0x8b,0x6e,0x0c                       # mov ebp, dword ptr [rsi + 12]
    .byte 0x4c,0x8d,0xb6,0x98,0x06,0x00,0x00   # lea r14, [rsi + 1688]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x39,0xae,0xd8,0x06,0x00,0x00        # cmp dword ptr [rsi + 1752], ebp
    jne .LBB14_33
    .byte 0x48,0x8b,0x9e,0xe0,0x06,0x00,0x00   # mov rbx, qword ptr [rsi + 1760]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB14_33
    .byte 0x48,0x8d,0x86,0xd8,0x06,0x00,0x00   # lea rax, [rsi + 1752]
    jmp .LBB14_36
.LBB14_33:
    .byte 0x39,0xae,0xe8,0x06,0x00,0x00        # cmp dword ptr [rsi + 1768], ebp
    jne .LBB14_41
    .byte 0x48,0x8b,0x9e,0xf0,0x06,0x00,0x00   # mov rbx, qword ptr [rsi + 1776]
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB14_41
    .byte 0x48,0x8d,0x86,0xe8,0x06,0x00,0x00   # lea rax, [rsi + 1768]
.LBB14_36:
    .byte 0x48,0xc7,0x40,0x08,0x00,0x00,0x00,0x00 # mov qword ptr [rax + 8], 0
    .byte 0xc7,0x00,0xff,0xff,0xff,0xff        # mov dword ptr [rax], -1
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x4c,0x8d,0xb6,0x20,0x02,0x00,0x00   # lea r14, [rsi + 544]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    jmp .LBB14_37
.LBB14_41:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x8b,0x96,0x28,0x06,0x00,0x00        # mov edx, dword ptr [rsi + 1576]
.LBB14_42:
    .byte 0x44,0x0f,0xb6,0x05 ; .long g_settings+821-.-4 # movzx r8d, byte ptr [rip + g_settings+821 (auto_rotate_exif)]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_load-.-4           # call ximg_load
    .byte 0x48,0x89,0xc3                       # mov rbx, rax
    .byte 0x4c,0x8d,0xb6,0x20,0x02,0x00,0x00   # lea r14, [rsi + 544]
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0xe8 ; .long xsession_free-.-4       # call xsession_free
    .byte 0x48,0x85,0xdb                       # test rbx, rbx
    je .LBB14_43
.LBB14_37:
    .byte 0x4c,0x89,0xf1                       # mov rcx, r14
    .byte 0x48,0x89,0xda                       # mov rdx, rbx
    .byte 0x49,0x89,0xf8                       # mov r8, rdi
    .byte 0xe8 ; .long xsession_init_take-.-4  # call xsession_init_take
    .byte 0x48,0x8b,0x8e,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1592]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long xui_canvas_set_tool-.-4 # call xui_canvas_set_tool
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fs_refresh_view-.-4     # call fs_refresh_view
    .byte 0x83,0xbe,0x28,0x06,0x00,0x00,0x00   # cmp dword ptr [rsi + 1576], 0
    jne .LBB14_44
    .byte 0x83,0xbe,0x2c,0x06,0x00,0x00,0x02   # cmp dword ptr [rsi + 1580], 2
    jl .LBB14_44
    .byte 0xc7,0x44,0x24,0x2c,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 44], 0
    .byte 0x48,0x8d,0x54,0x24,0x2c             # lea rdx, [rsp + 44]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xe8 ; .long ximg_load_animation-.-4 # call ximg_load_animation
    .byte 0x48,0x85,0xc0                       # test rax, rax
    .byte 0x0f,0x95,0xc1                       # setne cl
    .byte 0x44,0x8b,0x44,0x24,0x2c             # mov r8d, dword ptr [rsp + 44]
    .byte 0x41,0x83,0xf8,0x02                  # cmp r8d, 2
    .byte 0x0f,0x9d,0xc2                       # setge dl
    .byte 0x20,0xca                            # and dl, cl
    .byte 0x80,0xfa,0x01                       # cmp dl, 1
    jne .LBB14_44
    .byte 0x48,0x8b,0x8e,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1592]
    .byte 0x48,0x89,0xc2                       # mov rdx, rax
    .byte 0xe8 ; .long xui_canvas_set_animation-.-4 # call xui_canvas_set_animation
    jmp .LBB14_44
.LBB14_43:
    .byte 0x48,0x8b,0x8e,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1592]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0x48,0x8b,0x8e,0x80,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1664]
    .byte 0x48,0x8d,0x15 ; .long W_Could_not_open_this_image_ce4c7db9-.-4 # lea rdx, [rip + W_Could_not_open_this_image_ce4c7db9]
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0xc6,0x86,0x94,0x06,0x00,0x00,0x01   # mov byte ptr [rsi + 1684], 1
.LBB14_44:
    .byte 0x80,0xbe,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1736], 1
    jne .LBB14_47
    .byte 0x83,0x7e,0x08,0x02                  # cmp dword ptr [rsi + 8], 2
    jl .LBB14_47
    .byte 0x48,0x8d,0xbe,0x98,0x06,0x00,0x00   # lea rdi, [rsi + 1688]
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0x48,0x8b,0x46,0x0c                  # mov rax, qword ptr [rsi + 12]
    .byte 0x48,0x89,0x86,0xd0,0x06,0x00,0x00   # mov qword ptr [rsi + 1744], rax
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0xff,0x15 ; .long __imp_LeaveCriticalSection-.-4 # call qword ptr [rip + __imp_LeaveCriticalSection]
    .byte 0x48,0x8d,0x8e,0xc0,0x06,0x00,0x00   # lea rcx, [rsi + 1728]
    .byte 0xff,0x15 ; .long __imp_WakeConditionVariable-.-4 # call qword ptr [rip + __imp_WakeConditionVariable]
.LBB14_47:
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB14_50
    .byte 0x80,0xbe,0x8d,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1677], 1
    jne .LBB14_50
    .byte 0x4c,0x63,0x46,0x0c                  # movsxd r8, dword ptr [rsi + 12]
    .byte 0xba,0x86,0x01,0x00,0x00             # mov edx, 390
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0x15 ; .long __imp_SendMessageW-.-4 # call qword ptr [rip + __imp_SendMessageW]
.LBB14_50:
    .byte 0x48,0x8b,0x44,0x24,0x30             # mov rax, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB14_52
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x38                  # add rsp, 56
    .byte 0x5b                                 # pop rbx
    .byte 0x5d                                 # pop rbp
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .byte 0x41,0x5e                            # pop r14
    .byte 0x41,0x5f                            # pop r15
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB14_52:
    .byte 0x48,0x8b,0x4c,0x24,0x30             # mov rcx, qword ptr [rsp + 48]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_update_flyouts(hwnd, st, mx, my)
    .def fs_update_flyouts; .scl 3; .type 32; .endef
    .p2align 2
fs_update_flyouts:
    .seh_proc fs_update_flyouts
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
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x44,0x24,0x38             # mov qword ptr [rsp + 56], rax
    .byte 0x80,0xba,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rdx + 1584], 0
    jne .LBB15_28
    .byte 0x44,0x89,0xcf                       # mov edi, r9d
    .byte 0x48,0x89,0xd6                       # mov rsi, rdx
    .byte 0x45,0x89,0xc7                       # mov r15d, r8d
    .byte 0x48,0x8d,0x54,0x24,0x28             # lea rdx, [rsp + 40]
    .byte 0xff,0x15 ; .long __imp_GetClientRect-.-4 # call qword ptr [rip + __imp_GetClientRect]
    .byte 0x8b,0x44,0x24,0x34                  # mov eax, dword ptr [rsp + 52]
    .byte 0xb3,0x01                            # mov bl, 1
    .byte 0x83,0xff,0x19                       # cmp edi, 25
    jl .LBB15_2
    .byte 0x44,0x8b,0x44,0x24,0x30             # mov r8d, dword ptr [rsp + 48]
    .byte 0x83,0xff,0x74                       # cmp edi, 116
    ja .LBB15_5
    .byte 0x80,0xbe,0x88,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1672], 0
    je .LBB15_5
.LBB15_2:
    .byte 0x45,0x31,0xf6                       # xor r14d, r14d
    .byte 0xb1,0x01                            # mov cl, 1
    .byte 0xb2,0x01                            # mov dl, 1
    .byte 0x31,0xed                            # xor ebp, ebp
.LBB15_9:
    .byte 0x44,0x8d,0x40,0xe8                  # lea r8d, [rax - 24]
    .byte 0x44,0x39,0xc7                       # cmp edi, r8d
    jl .LBB15_10
    .byte 0x38,0x96,0x88,0x06,0x00,0x00        # cmp byte ptr [rsi + 1672], dl
    jne .LBB15_12
.LBB15_20:
    .byte 0x44,0x38,0xb6,0x89,0x06,0x00,0x00   # cmp byte ptr [rsi + 1673], r14b
    jne .LBB15_21
.LBB15_22:
    .byte 0x40,0x38,0xae,0x8a,0x06,0x00,0x00   # cmp byte ptr [rsi + 1674], bpl
    jne .LBB15_23
.LBB15_26:
    .byte 0x38,0x9e,0x8b,0x06,0x00,0x00        # cmp byte ptr [rsi + 1675], bl
    je .LBB15_28
.LBB15_27:
    .byte 0x88,0x9e,0x8b,0x06,0x00,0x00        # mov byte ptr [rsi + 1675], bl
    .byte 0x0f,0xb6,0xc3                       # movzx eax, bl
    .byte 0x8d,0x14,0x80                       # lea edx, [rax + 4*rax]
    .byte 0x48,0x8b,0x8e,0x58,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1624]
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
.LBB15_28:
    .byte 0x48,0x8b,0x44,0x24,0x38             # mov rax, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB15_30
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
.LBB15_10:
    .byte 0x83,0xc0,0xc8                       # add eax, -56
    .byte 0x39,0xc7                            # cmp edi, eax
    .byte 0x0f,0x9d,0xc3                       # setge bl
    .byte 0x22,0x9e,0x8b,0x06,0x00,0x00        # and bl, byte ptr [rsi + 1675]
    .byte 0x38,0x96,0x88,0x06,0x00,0x00        # cmp byte ptr [rsi + 1672], dl
    je .LBB15_20
.LBB15_12:
    .byte 0x88,0x96,0x88,0x06,0x00,0x00        # mov byte ptr [rsi + 1672], dl
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x84,0xc9                            # test cl, cl
    je .LBB15_19
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB15_19
    .byte 0x80,0xbe,0x8d,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1677], 0
    jne .LBB15_19
    .byte 0xc6,0x86,0x8d,0x06,0x00,0x00,0x01   # mov byte ptr [rsi + 1677], 1
    .byte 0x48,0x8b,0x3d ; .long __imp_SendMessageW-.-4 # mov rdi, qword ptr [rip + __imp_SendMessageW]
    .byte 0xba,0x0b,0x00,0x00,0x00             # mov edx, 11
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x4c,0x63,0x46,0x08                  # movsxd r8, dword ptr [rsi + 8]
    .byte 0x44,0x89,0xc0                       # mov eax, r8d
    .byte 0xc1,0xe0,0x06                       # shl eax, 6
    .byte 0x4c,0x63,0xc8                       # movsxd r9, eax
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0xba,0xa8,0x01,0x00,0x00             # mov edx, 424
    .byte 0xff,0xd7                            # call rdi
    .byte 0x83,0x7e,0x08,0x00                  # cmp dword ptr [rsi + 8], 0
    jle .LBB15_18
    .byte 0x45,0x31,0xff                       # xor r15d, r15d
    .byte 0x4c,0x8b,0x25 ; .long __imp_PathFindFileNameW-.-4 # mov r12, qword ptr [rip + __imp_PathFindFileNameW]
.LBB15_17:  # inner loop
    .byte 0x48,0x8b,0x06                       # mov rax, qword ptr [rsi]
    .byte 0x4a,0x8b,0x0c,0xf8                  # mov rcx, qword ptr [rax + 8*r15]
    .byte 0x41,0xff,0xd4                       # call r12
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0xba,0x80,0x01,0x00,0x00             # mov edx, 384
    .byte 0x45,0x31,0xc0                       # xor r8d, r8d
    .byte 0x49,0x89,0xc1                       # mov r9, rax
    .byte 0xff,0xd7                            # call rdi
    .byte 0x49,0xff,0xc7                       # inc r15
    .byte 0x48,0x63,0x46,0x08                  # movsxd rax, dword ptr [rsi + 8]
    .byte 0x49,0x39,0xc7                       # cmp r15, rax
    jl .LBB15_17
.LBB15_18:
    .byte 0x4c,0x63,0x46,0x0c                  # movsxd r8, dword ptr [rsi + 12]
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0xba,0x86,0x01,0x00,0x00             # mov edx, 390
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0x48,0x8b,0x8e,0x60,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1632]
    .byte 0x41,0xb8,0x01,0x00,0x00,0x00        # mov r8d, 1
    .byte 0xba,0x0b,0x00,0x00,0x00             # mov edx, 11
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xff,0xd7                            # call rdi
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
.LBB15_19:
    .byte 0x48,0x8b,0x8e,0x40,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1600]
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x44,0x38,0xb6,0x89,0x06,0x00,0x00   # cmp byte ptr [rsi + 1673], r14b
    je .LBB15_22
.LBB15_21:
    .byte 0x44,0x88,0xb6,0x89,0x06,0x00,0x00   # mov byte ptr [rsi + 1673], r14b
    .byte 0x41,0x0f,0xb6,0xc6                  # movzx eax, r14b
    .byte 0x8d,0x14,0x80                       # lea edx, [rax + 4*rax]
    .byte 0x48,0x8b,0x8e,0x48,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1608]
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x40,0x38,0xae,0x8a,0x06,0x00,0x00   # cmp byte ptr [rsi + 1674], bpl
    je .LBB15_26
.LBB15_23:
    .byte 0x40,0x88,0xae,0x8a,0x06,0x00,0x00   # mov byte ptr [rsi + 1674], bpl
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x40,0x84,0xed                       # test bpl, bpl
    je .LBB15_25
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fs_sync_right_panel-.-4 # call fs_sync_right_panel
    .byte 0xba,0x05,0x00,0x00,0x00             # mov edx, 5
.LBB15_25:
    .byte 0x48,0x8b,0x8e,0x50,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1616]
    .byte 0xff,0x15 ; .long __imp_ShowWindow-.-4 # call qword ptr [rip + __imp_ShowWindow]
    .byte 0x38,0x9e,0x8b,0x06,0x00,0x00        # cmp byte ptr [rsi + 1675], bl
    jne .LBB15_27
    jmp .LBB15_28
.LBB15_5:
    .byte 0x40,0xb5,0x01                       # mov bpl, 1
    .byte 0x41,0xb6,0x01                       # mov r14b, 1
    .byte 0x41,0x83,0xff,0x17                  # cmp r15d, 23
    jl .LBB15_7
    .byte 0x41,0x81,0xff,0xbf,0x00,0x00,0x00   # cmp r15d, 191
    .byte 0x41,0x0f,0x92,0xc6                  # setb r14b
    .byte 0x44,0x22,0xb6,0x89,0x06,0x00,0x00   # and r14b, byte ptr [rsi + 1673]
.LBB15_7:
    .byte 0x45,0x8d,0x48,0xea                  # lea r9d, [r8 - 22]
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x45,0x39,0xcf                       # cmp r15d, r9d
    jge .LBB15_9
    .byte 0x41,0x81,0xc0,0xde,0xfe,0xff,0xff   # add r8d, -290
    .byte 0x45,0x39,0xc7                       # cmp r15d, r8d
    .byte 0x40,0x0f,0x9d,0xc5                  # setge bpl
    .byte 0x40,0x22,0xae,0x8a,0x06,0x00,0x00   # and bpl, byte ptr [rsi + 1674]
    .byte 0x31,0xc9                            # xor ecx, ecx
    .byte 0x31,0xd2                            # xor edx, edx
    jmp .LBB15_9
.LBB15_30:
    .byte 0x48,0x8b,0x4c,0x24,0x38             # mov rcx, qword ptr [rsp + 56]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_refresh_view(hwnd, st)
    .def fs_refresh_view; .scl 3; .type 32; .endef
    .p2align 2
fs_refresh_view:
    .seh_proc fs_refresh_view
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x81,0xec,0x68,0x04,0x00,0x00   # sub rsp, 1128
    .seh_stackalloc 1128
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0x60,0x04,0x00,0x00 # mov qword ptr [rsp + 1120], rax
    .byte 0x48,0x8b,0x91,0x20,0x02,0x00,0x00   # mov rdx, qword ptr [rcx + 544]
    .byte 0x48,0x85,0xd2                       # test rdx, rdx
    je .LBB16_8
    .byte 0x48,0x89,0xce                       # mov rsi, rcx
    .byte 0x48,0x8b,0x89,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rcx + 1592]
    .byte 0x41,0xb0,0x01                       # mov r8b, 1
    .byte 0xe8 ; .long xui_canvas_set_image-.-4 # call xui_canvas_set_image
    .byte 0xc6,0x86,0x94,0x06,0x00,0x00,0x01   # mov byte ptr [rsi + 1684], 1
    .byte 0x80,0xbe,0x8a,0x06,0x00,0x00,0x01   # cmp byte ptr [rsi + 1674], 1
    jne .LBB16_3
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long fs_sync_right_panel-.-4 # call fs_sync_right_panel
.LBB16_3:
    .byte 0x48,0x83,0xbe,0x80,0x06,0x00,0x00,0x00 # cmp qword ptr [rsi + 1664], 0
    je .LBB16_6
    .byte 0x80,0x3d ; .long g_settings+823-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+823 (fs_show_filename)], 0
    je .LBB16_6
    .byte 0x48,0x8d,0x8e,0x14,0x04,0x00,0x00   # lea rcx, [rsi + 1044]
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x48,0x8d,0x0d ; .long W_Enter_Browser_Esc_Exit_App_d30a19bd-.-4 # lea rcx, [rip + W_Enter_Browser_Esc_Exit_App_d30a19bd]
    .byte 0x48,0x8d,0x15 ; .long W_Enter_Esc_Browser_a76e8d03-.-4 # lea rdx, [rip + W_Enter_Esc_Browser_a76e8d03]
    .byte 0x80,0x3d ; .long g_settings+846-.-5 ; .byte 0x00 # cmp byte ptr [rip + g_settings+846 (esc_to_exit)], 0
    .byte 0x48,0x0f,0x45,0xd1                  # cmovne rdx, rcx
    .byte 0x48,0x8b,0x8e,0x20,0x02,0x00,0x00   # mov rcx, qword ptr [rsi + 544]
    .byte 0x44,0x8b,0x01                       # mov r8d, dword ptr [rcx]
    .byte 0x4c,0x8d,0x0d ; .long W_symbol_8feeb8b4-.-4 # lea r9, [rip + W_symbol_8feeb8b4]
    .byte 0x4c,0x8d,0x15 ; .long A_data_66d982d3-.-4 # lea r10, [rip + A_data_66d982d3]
    .byte 0x80,0xbe,0x1c,0x06,0x00,0x00,0x00   # cmp byte ptr [rsi + 1564], 0
    .byte 0x4d,0x0f,0x45,0xd1                  # cmovne r10, r9
    .byte 0x8b,0x49,0x04                       # mov ecx, dword ptr [rcx + 4]
    .byte 0x44,0x8b,0x4e,0x08                  # mov r9d, dword ptr [rsi + 8]
    .byte 0x44,0x8b,0x5e,0x0c                  # mov r11d, dword ptr [rsi + 12]
    .byte 0x41,0x83,0xf9,0x02                  # cmp r9d, 2
    .byte 0xbf,0x01,0x00,0x00,0x00             # mov edi, 1
    .byte 0x41,0x0f,0x4d,0xf9                  # cmovge edi, r9d
    .byte 0x41,0xff,0xc3                       # inc r11d
    .byte 0x48,0x89,0x54,0x24,0x50             # mov qword ptr [rsp + 80], rdx
    .byte 0x89,0x4c,0x24,0x48                  # mov dword ptr [rsp + 72], ecx
    .byte 0x44,0x89,0x44,0x24,0x40             # mov dword ptr [rsp + 64], r8d
    .byte 0x4c,0x89,0x54,0x24,0x38             # mov qword ptr [rsp + 56], r10
    .byte 0x48,0x89,0x44,0x24,0x30             # mov qword ptr [rsp + 48], rax
    .byte 0x89,0x7c,0x24,0x28                  # mov dword ptr [rsp + 40], edi
    .byte 0x44,0x89,0x5c,0x24,0x20             # mov dword ptr [rsp + 32], r11d
    .byte 0x4c,0x8d,0x0d ; .long W_d_d_s_s_dx_d_Arrows_Prev_Next_Sc_06cbda0c-.-4 # lea r9, [rip + W_d_d_s_s_dx_d_Arrows_Prev_Next_Sc_06cbda0c]
    .byte 0x48,0x8d,0x7c,0x24,0x60             # lea rdi, [rsp + 96]
    .byte 0xba,0x00,0x02,0x00,0x00             # mov edx, 512
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x8e,0x80,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1664]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
.LBB16_6:
    .byte 0x48,0x8b,0x8e,0x38,0x06,0x00,0x00   # mov rcx, qword ptr [rsi + 1592]
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB16_8
    .byte 0xff,0x15 ; .long __imp_UpdateWindow-.-4 # call qword ptr [rip + __imp_UpdateWindow]
.LBB16_8:
    .byte 0x48,0x8b,0x84,0x24,0x60,0x04,0x00,0x00 # mov rax, qword ptr [rsp + 1120]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB16_10
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0x68,0x04,0x00,0x00   # add rsp, 1128
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0xc3                                 # ret
.LBB16_10:
    .byte 0x48,0x8b,0x8c,0x24,0x60,0x04,0x00,0x00 # mov rcx, qword ptr [rsp + 1120]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_prefetch_invalidate(st)
    .def fs_prefetch_invalidate; .scl 3; .type 32; .endef
    .p2align 2
fs_prefetch_invalidate:
    .seh_proc fs_prefetch_invalidate
    .byte 0x56                                 # push rsi
    .seh_pushreg rsi
    .byte 0x57                                 # push rdi
    .seh_pushreg rdi
    .byte 0x48,0x83,0xec,0x28                  # sub rsp, 40
    .seh_stackalloc 40
    .seh_endprologue
    .byte 0x80,0xb9,0xc8,0x06,0x00,0x00,0x01   # cmp byte ptr [rcx + 1736], 1
    jne .LBB17_1
    .byte 0x48,0x8d,0xb1,0x98,0x06,0x00,0x00   # lea rsi, [rcx + 1688]
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_EnterCriticalSection-.-4 # call qword ptr [rip + __imp_EnterCriticalSection]
    .byte 0xff,0x87,0xcc,0x06,0x00,0x00        # inc dword ptr [rdi + 1740]
    .byte 0x48,0x8b,0x8f,0xe0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1760]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xe0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1760], 0
    .byte 0xc7,0x87,0xd8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1752], -1
    .byte 0x48,0x8b,0x8f,0xf0,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1776]
    .byte 0xe8 ; .long ximg_free-.-4           # call ximg_free
    .byte 0x48,0xc7,0x87,0xf0,0x06,0x00,0x00,0x00,0x00,0x00,0x00 # mov qword ptr [rdi + 1776], 0
    .byte 0xc7,0x87,0xe8,0x06,0x00,0x00,0xff,0xff,0xff,0xff # mov dword ptr [rdi + 1768], -1
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
    .byte 0x5e                                 # pop rsi
    .seh_endepilogue
    .byte 0x48,0xff,0x25 ; .long __imp_LeaveCriticalSection-.-4 # rex64 jmp qword ptr [rip + __imp_LeaveCriticalSection]
.LBB17_1:
    .seh_startepilogue
    .byte 0x48,0x83,0xc4,0x28                  # add rsp, 40
    .byte 0x5f                                 # pop rdi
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
    jne .LBB18_2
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
.LBB18_2:
    .byte 0x48,0x8b,0x4c,0x24,0x48             # mov rcx, qword ptr [rsp + 72]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc

# fs_sync_right_panel(st)
    .def fs_sync_right_panel; .scl 3; .type 32; .endef
    .text
    .p2align 2
fs_sync_right_panel:
    .seh_proc fs_sync_right_panel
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
    .byte 0xb8,0xb8,0x20,0x00,0x00             # mov eax, 8376
    .byte 0xe8 ; .long __chkstk-.-4            # call __chkstk
    .byte 0x48,0x29,0xc4                       # sub rsp, rax
    .seh_stackalloc 8376
    .seh_endprologue
    .byte 0x48,0x8b,0x05 ; .long __security_cookie-.-4 # mov rax, qword ptr [rip + __security_cookie]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x89,0x84,0x24,0xb0,0x20,0x00,0x00 # mov qword ptr [rsp + 8368], rax
    .byte 0x48,0x85,0xc9                       # test rcx, rcx
    je .LBB19_16
    .byte 0x80,0xb9,0x30,0x06,0x00,0x00,0x00   # cmp byte ptr [rcx + 1584], 0
    jne .LBB19_16
    .byte 0x80,0xb9,0x8a,0x06,0x00,0x00,0x01   # cmp byte ptr [rcx + 1674], 1
    jne .LBB19_16
    .byte 0x80,0xb9,0x94,0x06,0x00,0x00,0x01   # cmp byte ptr [rcx + 1684], 1
    jne .LBB19_5
    .byte 0x8b,0x41,0x0c                       # mov eax, dword ptr [rcx + 12]
    jmp .LBB19_6
.LBB19_5:
    .byte 0x8b,0x41,0x0c                       # mov eax, dword ptr [rcx + 12]
    .byte 0x39,0x81,0x90,0x06,0x00,0x00        # cmp dword ptr [rcx + 1680], eax
    je .LBB19_16
.LBB19_6:
    .byte 0x89,0x81,0x90,0x06,0x00,0x00        # mov dword ptr [rcx + 1680], eax
    .byte 0xc6,0x81,0x94,0x06,0x00,0x00,0x00   # mov byte ptr [rcx + 1684], 0
    .byte 0x48,0x83,0xb9,0x70,0x06,0x00,0x00,0x00 # cmp qword ptr [rcx + 1648], 0
    je .LBB19_9
    .byte 0x48,0x8b,0x81,0x20,0x02,0x00,0x00   # mov rax, qword ptr [rcx + 544]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_9
    .byte 0x48,0x8d,0xb4,0x24,0x98,0x10,0x00,0x00 # lea rsi, [rsp + 4248]
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xc1                       # mov rcx, rax
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xedit_compute_histogram-.-4 # call xedit_compute_histogram
    .byte 0x48,0x8b,0x8f,0x70,0x06,0x00,0x00   # mov rcx, qword ptr [rdi + 1648]
    .byte 0x48,0x89,0xf2                       # mov rdx, rsi
    .byte 0xe8 ; .long xui_hist_set_data-.-4   # call xui_hist_set_data
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
.LBB19_9:
    .byte 0x48,0x83,0xb9,0x68,0x06,0x00,0x00,0x00 # cmp qword ptr [rcx + 1640], 0
    je .LBB19_16
    .byte 0x8b,0x41,0x0c                       # mov eax, dword ptr [rcx + 12]
    .byte 0x85,0xc0                            # test eax, eax
    js .LBB19_16
    .byte 0x3b,0x41,0x08                       # cmp eax, dword ptr [rcx + 8]
    jge .LBB19_16
    .byte 0x48,0x8b,0x11                       # mov rdx, qword ptr [rcx]
    .byte 0x48,0x8b,0x34,0xc2                  # mov rsi, qword ptr [rdx + 8*rax]
    .byte 0x48,0x8d,0x94,0x24,0x98,0x10,0x00,0x00 # lea rdx, [rsp + 4248]
    .byte 0x48,0x89,0xcf                       # mov rdi, rcx
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xmeta_read-.-4          # call xmeta_read
    .byte 0x48,0x89,0xbc,0x24,0x88,0x00,0x00,0x00 # mov qword ptr [rsp + 136], rdi
    .byte 0x48,0x8b,0x87,0x20,0x02,0x00,0x00   # mov rax, qword ptr [rdi + 544]
    .byte 0x48,0x85,0xc0                       # test rax, rax
    je .LBB19_14
    .byte 0x8b,0x08                            # mov ecx, dword ptr [rax]
    .byte 0x89,0x8c,0x24,0xa0,0x12,0x00,0x00   # mov dword ptr [rsp + 4768], ecx
    .byte 0x8b,0x40,0x04                       # mov eax, dword ptr [rax + 4]
    .byte 0x89,0x84,0x24,0xa4,0x12,0x00,0x00   # mov dword ptr [rsp + 4772], eax
.LBB19_14:
    .byte 0xc6,0x84,0x24,0x97,0x00,0x00,0x00,0x00 # mov byte ptr [rsp + 151], 0
    .byte 0xc7,0x84,0x24,0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00 # mov dword ptr [rsp + 144], 0
    .byte 0x48,0x8d,0x94,0x24,0x97,0x00,0x00,0x00 # lea rdx, [rsp + 151]
    .byte 0x4c,0x8d,0x84,0x24,0x90,0x00,0x00,0x00 # lea r8, [rsp + 144]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0x45,0x31,0xc9                       # xor r9d, r9d
    .byte 0xe8 ; .long xdb_get_meta-.-4        # call xdb_get_meta
    .byte 0x8b,0xbc,0x24,0x90,0x00,0x00,0x00   # mov edi, dword ptr [rsp + 144]
    .byte 0x48,0x8d,0x05 ; .long W_Yes_6fd4a1cf-.-4 # lea rax, [rip + W_Yes_6fd4a1cf]
    .byte 0x4c,0x8d,0x35 ; .long W_No_e4d6bedf-.-4 # lea r14, [rip + W_No_e4d6bedf]
    .byte 0x80,0xbc,0x24,0x97,0x00,0x00,0x00,0x00 # cmp byte ptr [rsp + 151], 0
    .byte 0x4c,0x0f,0x45,0xf0                  # cmovne r14, rax
    .byte 0x4c,0x8d,0xa4,0x24,0xf0,0x14,0x00,0x00 # lea r12, [rsp + 5360]
    .byte 0x4c,0x8d,0xac,0x24,0x70,0x14,0x00,0x00 # lea r13, [rsp + 5232]
    .byte 0x48,0x8b,0x9c,0x24,0xa8,0x12,0x00,0x00 # mov rbx, qword ptr [rsp + 4776]
    .byte 0x8b,0xac,0x24,0xa0,0x12,0x00,0x00   # mov ebp, dword ptr [rsp + 4768]
    .byte 0x44,0x8b,0xbc,0x24,0xa4,0x12,0x00,0x00 # mov r15d, dword ptr [rsp + 4772]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xff,0x15 ; .long __imp_PathFindFileNameW-.-4 # call qword ptr [rip + __imp_PathFindFileNameW]
    .byte 0x89,0xbc,0x24,0x80,0x00,0x00,0x00   # mov dword ptr [rsp + 128], edi
    .byte 0x4c,0x89,0x74,0x24,0x78             # mov qword ptr [rsp + 120], r14
    .byte 0x48,0x8d,0x8c,0x24,0x30,0x15,0x00,0x00 # lea rcx, [rsp + 5424]
    .byte 0x48,0x89,0x4c,0x24,0x70             # mov qword ptr [rsp + 112], rcx
    .byte 0x4c,0x89,0x64,0x24,0x68             # mov qword ptr [rsp + 104], r12
    .byte 0x4c,0x89,0x6c,0x24,0x60             # mov qword ptr [rsp + 96], r13
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x13,0x00,0x00 # lea rcx, [rsp + 5104]
    .byte 0x48,0x89,0x4c,0x24,0x58             # mov qword ptr [rsp + 88], rcx
    .byte 0x48,0x8d,0x8c,0x24,0x70,0x13,0x00,0x00 # lea rcx, [rsp + 4976]
    .byte 0x48,0x89,0x4c,0x24,0x50             # mov qword ptr [rsp + 80], rcx
    .byte 0x48,0x8d,0x8c,0x24,0xf0,0x12,0x00,0x00 # lea rcx, [rsp + 4848]
    .byte 0x48,0x89,0x4c,0x24,0x48             # mov qword ptr [rsp + 72], rcx
    .byte 0x48,0x89,0x5c,0x24,0x40             # mov qword ptr [rsp + 64], rbx
    .byte 0x48,0x8d,0x8c,0x24,0xb0,0x12,0x00,0x00 # lea rcx, [rsp + 4784]
    .byte 0x48,0x89,0x4c,0x24,0x38             # mov qword ptr [rsp + 56], rcx
    .byte 0x44,0x89,0x7c,0x24,0x30             # mov dword ptr [rsp + 48], r15d
    .byte 0x89,0x6c,0x24,0x28                  # mov dword ptr [rsp + 40], ebp
    .byte 0x48,0x89,0x44,0x24,0x20             # mov qword ptr [rsp + 32], rax
    .byte 0x4c,0x8d,0x0d ; .long W_File_s_Size_dx_d_s_Bytes_lld_Cam_5a04bf8c-.-4 # lea r9, [rip + W_File_s_Size_dx_d_s_Bytes_lld_Cam_5a04bf8c]
    .byte 0x48,0x8d,0xbc,0x24,0x98,0x08,0x00,0x00 # lea rdi, [rsp + 2200]
    .byte 0xba,0x00,0x04,0x00,0x00             # mov edx, 1024
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x49,0xc7,0xc0,0xff,0xff,0xff,0xff   # mov r8, -1
    .byte 0xe8 ; .long _snwprintf_s-.-4        # call _snwprintf_s
    .byte 0x48,0x8b,0x9c,0x24,0x88,0x00,0x00,0x00 # mov rbx, qword ptr [rsp + 136]
    .byte 0x48,0x8b,0x8b,0x68,0x06,0x00,0x00   # mov rcx, qword ptr [rbx + 1640]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x83,0xbb,0x78,0x06,0x00,0x00,0x00 # cmp qword ptr [rbx + 1656], 0
    je .LBB19_16
    .byte 0x48,0x8d,0xbc,0x24,0x98,0x00,0x00,0x00 # lea rdi, [rsp + 152]
    .byte 0x41,0xb8,0x00,0x08,0x00,0x00        # mov r8d, 2048
    .byte 0x48,0x89,0xf9                       # mov rcx, rdi
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0xe8 ; .long memset-.-4              # call memset
    .byte 0x4c,0x8d,0x84,0x24,0xb4,0x15,0x00,0x00 # lea r8, [rsp + 5556]
    .byte 0x48,0x89,0x7c,0x24,0x20             # mov qword ptr [rsp + 32], rdi
    .byte 0xc7,0x44,0x24,0x28,0x00,0x04,0x00,0x00 # mov dword ptr [rsp + 40], 1024
    .byte 0xb9,0xe9,0xfd,0x00,0x00             # mov ecx, 65001
    .byte 0x31,0xd2                            # xor edx, edx
    .byte 0x41,0xb9,0xff,0xff,0xff,0xff        # mov r9d, -1
    .byte 0xff,0x15 ; .long __imp_MultiByteToWideChar-.-4 # call qword ptr [rip + __imp_MultiByteToWideChar]
    .byte 0x48,0x8b,0x8b,0x78,0x06,0x00,0x00   # mov rcx, qword ptr [rbx + 1656]
    .byte 0x48,0x89,0xfa                       # mov rdx, rdi
    .byte 0xff,0x15 ; .long __imp_SetWindowTextW-.-4 # call qword ptr [rip + __imp_SetWindowTextW]
    .byte 0x48,0x89,0xf1                       # mov rcx, rsi
    .byte 0xe8 ; .long xmeta_is_jpeg-.-4       # call xmeta_is_jpeg
    .byte 0x0f,0xb6,0xd0                       # movzx edx, al
    .byte 0x48,0x8b,0x8b,0x78,0x06,0x00,0x00   # mov rcx, qword ptr [rbx + 1656]
    .byte 0xff,0x15 ; .long __imp_EnableWindow-.-4 # call qword ptr [rip + __imp_EnableWindow]
.LBB19_16:
    .byte 0x48,0x8b,0x84,0x24,0xb0,0x20,0x00,0x00 # mov rax, qword ptr [rsp + 8368]
    .byte 0x48,0x31,0xe0                       # xor rax, rsp
    .byte 0x48,0x8b,0x0d ; .long __security_cookie-.-4 # mov rcx, qword ptr [rip + __security_cookie]
    .byte 0x48,0x39,0xc1                       # cmp rcx, rax
    jne .LBB19_18
    .seh_startepilogue
    .byte 0x48,0x81,0xc4,0xb8,0x20,0x00,0x00   # add rsp, 8376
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
.LBB19_18:
    .byte 0x48,0x8b,0x8c,0x24,0xb0,0x20,0x00,0x00 # mov rcx, qword ptr [rsp + 8368]
    .byte 0x48,0x31,0xe1                       # xor rcx, rsp
    .byte 0xe8 ; .long __security_check_cookie-.-4 # call __security_check_cookie
    .byte 0xcc                                 # int3
    .seh_endproc
    .lcomm g_active_fs,8,8                 # @g_active_fs
    .lcomm g_last_fs_path,520,16           # @g_last_fs_path
    .lcomm g_fs_folder_modified,1          # @g_fs_folder_modified
    .lcomm g_last_fs_img,8,8               # @g_last_fs_img
    .lcomm g_last_fs_img_path,520,16       # @g_last_fs_img_path

    .section .rdata,"dr",discard,A_data_66d982d3
    .globl A_data_66d982d3
    .p2align 2, 0x0
A_data_66d982d3:
    .zero 2

    .section .rdata,"dr",discard,W_xImageMachine_Full_Screen_f8f3f32d
    .globl W_xImageMachine_Full_Screen_f8f3f32d
    .p2align 1, 0x0
W_xImageMachine_Full_Screen_f8f3f32d:
    # 'xImageMachine Full Screen'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,70,117
    .short 108,108,32,83,99,114,101,101,110,0

    .section .rdata,"dr",discard,W_xImageMachineFullScreenClass_044c2a87
    .globl W_xImageMachineFullScreenClass_044c2a87
    .p2align 1, 0x0
W_xImageMachineFullScreenClass_044c2a87:
    # 'xImageMachineFullScreenClass'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,70,117,108
    .short 108,83,99,114,101,101,110,67,108,97,115,115,0

    .section .rdata,"dr",discard,W_xImageMachine_Secondary_Monitor_66d272e4
    .globl W_xImageMachine_Secondary_Monitor_66d272e4
    .p2align 1, 0x0
W_xImageMachine_Secondary_Monitor_66d272e4:
    # 'xImageMachine Secondary Monitor'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,32,83,101
    .short 99,111,110,100,97,114,121,32,77,111,110,105,116,111,114,0
    .lcomm __local_stdio_printf_options._OptionsStorage,8,8 # @__local_stdio_printf_options._OptionsStorage
    .lcomm register_fs_class.done,1        # @register_fs_class.done

    .section .rdata,"dr",discard,W_STATIC_65e68c48
    .globl W_STATIC_65e68c48
    .p2align 1, 0x0
W_STATIC_65e68c48:
    # 'STATIC'
    .short 83,84,65,84,73,67,0

    .section .rdata,"dr",discard,W_xImageMachineFsFlyout_970fae31
    .globl W_xImageMachineFsFlyout_970fae31
    .p2align 1, 0x0
W_xImageMachineFsFlyout_970fae31:
    # 'xImageMachineFsFlyout'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,70,115,70
    .short 108,121,111,117,116,0

    .section .rdata,"dr",discard,W_LISTBOX_38dfa9d3
    .globl W_LISTBOX_38dfa9d3
    .p2align 1, 0x0
W_LISTBOX_38dfa9d3:
    # 'LISTBOX'
    .short 76,73,83,84,66,79,88,0

    .section .rdata,"dr",discard,W_Save_Edits_Ctrl_S_aa35f616
    .globl W_Save_Edits_Ctrl_S_aa35f616
    .p2align 1, 0x0
W_Save_Edits_Ctrl_S_aa35f616:
    # 'Save Edits (Ctrl+S)'
    .short 83,97,118,101,32,69,100,105,116,115,32,40,67,116,114,108
    .short 43,83,41,0

    .section .rdata,"dr",discard,W_Save_As_Quality_3bccf11f
    .globl W_Save_As_Quality_3bccf11f
    .p2align 1, 0x0
W_Save_As_Quality_3bccf11f:
    # 'Save As (Quality)...'
    .short 83,97,118,101,32,65,115,32,40,81,117,97,108,105,116,121
    .short 41,46,46,46,0

    .section .rdata,"dr",discard,W_Undo_Ctrl_Z_eac9acff
    .globl W_Undo_Ctrl_Z_eac9acff
    .p2align 1, 0x0
W_Undo_Ctrl_Z_eac9acff:
    # 'Undo (Ctrl+Z)'
    .short 85,110,100,111,32,40,67,116,114,108,43,90,41,0

    .section .rdata,"dr",discard,W_Resize_11_Filters_9c916bee
    .globl W_Resize_11_Filters_9c916bee
    .p2align 1, 0x0
W_Resize_11_Filters_9c916bee:
    # 'Resize (11 Filters)...'
    .short 82,101,115,105,122,101,32,40,49,49,32,70,105,108,116,101
    .short 114,115,41,46,46,46,0

    .section .rdata,"dr",discard,W_Crop_Board_X_cee2d0fd
    .globl W_Crop_Board_X_cee2d0fd
    .p2align 1, 0x0
W_Crop_Board_X_cee2d0fd:
    # 'Crop Board (X)'
    .short 67,114,111,112,32,66,111,97,114,100,32,40,88,41,0

    .section .rdata,"dr",discard,W_Draw_Board_Ctrl_D_d774635a
    .globl W_Draw_Board_Ctrl_D_d774635a
    .p2align 1, 0x0
W_Draw_Board_Ctrl_D_d774635a:
    # 'Draw Board (Ctrl+D)'
    .short 68,114,97,119,32,66,111,97,114,100,32,40,67,116,114,108
    .short 43,68,41,0

    .section .rdata,"dr",discard,W_Rotate_Left_90_L_b256e2a6
    .globl W_Rotate_Left_90_L_b256e2a6
    .p2align 1, 0x0
W_Rotate_Left_90_L_b256e2a6:
    # 'Rotate Left 90 (L)'
    .short 82,111,116,97,116,101,32,76,101,102,116,32,57,48,32,40
    .short 76,41,0

    .section .rdata,"dr",discard,W_Rotate_Right_90_R_effc05cd
    .globl W_Rotate_Right_90_R_effc05cd
    .p2align 1, 0x0
W_Rotate_Right_90_R_effc05cd:
    # 'Rotate Right 90 (R)'
    .short 82,111,116,97,116,101,32,82,105,103,104,116,32,57,48,32
    .short 40,82,41,0

    .section .rdata,"dr",discard,W_Flip_Horizontal_H_683b1c3a
    .globl W_Flip_Horizontal_H_683b1c3a
    .p2align 1, 0x0
W_Flip_Horizontal_H_683b1c3a:
    # 'Flip Horizontal (H)'
    .short 70,108,105,112,32,72,111,114,105,122,111,110,116,97,108,32
    .short 40,72,41,0

    .section .rdata,"dr",discard,W_Flip_Vertical_V_42f8455a
    .globl W_Flip_Vertical_V_42f8455a
    .p2align 1, 0x0
W_Flip_Vertical_V_42f8455a:
    # 'Flip Vertical (V)'
    .short 70,108,105,112,32,86,101,114,116,105,99,97,108,32,40,86
    .short 41,0

    .section .rdata,"dr",discard,W_Adjust_Colors_Levels_7ecfedcc
    .globl W_Adjust_Colors_Levels_7ecfedcc
    .p2align 1, 0x0
W_Adjust_Colors_Levels_7ecfedcc:
    # 'Adjust Colors/Levels'
    .short 65,100,106,117,115,116,32,67,111,108,111,114,115,47,76,101
    .short 118,101,108,115,0

    .section .rdata,"dr",discard,W_Special_Effects_50192137
    .globl W_Special_Effects_50192137
    .p2align 1, 0x0
W_Special_Effects_50192137:
    # 'Special Effects...'
    .short 83,112,101,99,105,97,108,32,69,102,102,101,99,116,115,46
    .short 46,46,0

    .section .rdata,"dr",discard,W_Red_Eye_Removal_e63ed68d
    .globl W_Red_Eye_Removal_e63ed68d
    .p2align 1, 0x0
W_Red_Eye_Removal_e63ed68d:
    # 'Red-Eye Removal'
    .short 82,101,100,45,69,121,101,32,82,101,109,111,118,97,108,0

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

    .section .rdata,"dr",discard,W_External_Editor_E_f5eef99c
    .globl W_External_Editor_E_f5eef99c
    .p2align 1, 0x0
W_External_Editor_E_f5eef99c:
    # 'External Editor (E)'
    .short 69,120,116,101,114,110,97,108,32,69,100,105,116,111,114,32
    .short 40,69,41,0
    .section .rdata,"dr"
    .p2align 3, 0x0
.L__const.fs_wndproc.lbtns:
    .quad W_Save_Edits_Ctrl_S_aa35f616
    .long 4101                            # 0x1005
    .zero 4
    .quad W_Save_As_Quality_3bccf11f
    .long 4102                            # 0x1006
    .zero 4
    .quad W_Undo_Ctrl_Z_eac9acff
    .long 4103                            # 0x1007
    .zero 4
    .quad W_Resize_11_Filters_9c916bee
    .long 4104                            # 0x1008
    .zero 4
    .quad W_Crop_Board_X_cee2d0fd
    .long 4105                            # 0x1009
    .zero 4
    .quad W_Draw_Board_Ctrl_D_d774635a
    .long 4106                            # 0x100a
    .zero 4
    .quad W_Rotate_Left_90_L_b256e2a6
    .long 4107                            # 0x100b
    .zero 4
    .quad W_Rotate_Right_90_R_effc05cd
    .long 4108                            # 0x100c
    .zero 4
    .quad W_Flip_Horizontal_H_683b1c3a
    .long 4109                            # 0x100d
    .zero 4
    .quad W_Flip_Vertical_V_42f8455a
    .long 4110                            # 0x100e
    .zero 4
    .quad W_Adjust_Colors_Levels_7ecfedcc
    .long 4111                            # 0x100f
    .zero 4
    .quad W_Special_Effects_50192137
    .long 4112                            # 0x1010
    .zero 4
    .quad W_Red_Eye_Removal_e63ed68d
    .long 4113                            # 0x1011
    .zero 4
    .quad W_Clone_Stamp_Tool_faaf639a
    .long 4114                            # 0x1012
    .zero 4
    .quad W_Healing_Brush_Tool_a68d8c49
    .long 4115                            # 0x1013
    .zero 4
    .quad W_External_Editor_E_f5eef99c
    .long 4116                            # 0x1014
    .zero 4

    .section .rdata,"dr",discard,W_EDIT_dadb7f0d
    .globl W_EDIT_dadb7f0d
    .p2align 1, 0x0
W_EDIT_dadb7f0d:
    # 'EDIT'
    .short 69,68,73,84,0

    .section .rdata,"dr",discard,W_Save_JPEG_Comment_Lossless_2e299ccb
    .globl W_Save_JPEG_Comment_Lossless_2e299ccb
    .p2align 1, 0x0
W_Save_JPEG_Comment_Lossless_2e299ccb:
    # 'Save JPEG Comment (Lossless)'
    .short 83,97,118,101,32,74,80,69,71,32,67,111,109,109,101,110
    .short 116,32,40,76,111,115,115,108,101,115,115,41,0

    .section .rdata,"dr",discard,W_Quit_App_Esc_bc8d66db
    .globl W_Quit_App_Esc_bc8d66db
    .p2align 1, 0x0
W_Quit_App_Esc_bc8d66db:
    # 'Quit App (Esc)'
    .short 81,117,105,116,32,65,112,112,32,40,69,115,99,41,0

    .section .rdata,"dr",discard,W_Quit_App_1683344b
    .globl W_Quit_App_1683344b
    .p2align 1, 0x0
W_Quit_App_1683344b:
    # 'Quit App'
    .short 81,117,105,116,32,65,112,112,0

    .section .rdata,"dr",discard,W_symbol_1078786e
    .globl W_symbol_1078786e
    .p2align 2, 0x0
W_symbol_1078786e:
    # '|<'
    .short 124,60,0

    .section .rdata,"dr",discard,W_Prev_09a8c511
    .globl W_Prev_09a8c511
    .p2align 1, 0x0
W_Prev_09a8c511:
    # '< Prev'
    .short 60,32,80,114,101,118,0

    .section .rdata,"dr",discard,W_Next_63d5f3b8
    .globl W_Next_63d5f3b8
    .p2align 1, 0x0
W_Next_63d5f3b8:
    # 'Next >'
    .short 78,101,120,116,32,62,0

    .section .rdata,"dr",discard,W_symbol_e55d7fe2
    .globl W_symbol_e55d7fe2
    .p2align 2, 0x0
W_symbol_e55d7fe2:
    # '>|'
    .short 62,124,0

    .section .rdata,"dr",discard,W_Fit_4edfac21
    .globl W_Fit_4edfac21
    .p2align 1, 0x0
W_Fit_4edfac21:
    # 'Fit'
    .short 70,105,116,0

    .section .rdata,"dr",discard,W_100_449392f4
    .globl W_100_449392f4
    .p2align 1, 0x0
W_100_449392f4:
    # '100%'
    .short 49,48,48,37,0

    .section .rdata,"dr",discard,W_symbol_97694fb5
    .globl W_symbol_97694fb5
    .p2align 2, 0x0
W_symbol_97694fb5:
    # '-'
    .short 45,0

    .section .rdata,"dr",discard,W_symbol_7d753b36
    .globl W_symbol_7d753b36
    .p2align 2, 0x0
W_symbol_7d753b36:
    # '+'
    .short 43,0

    .section .rdata,"dr",discard,W_Tag_cf5d8e72
    .globl W_Tag_cf5d8e72
    .p2align 1, 0x0
W_Tag_cf5d8e72:
    # 'Tag'
    .short 84,97,103,0

    .section .rdata,"dr",discard,W_Slideshow_7e9bf2d3
    .globl W_Slideshow_7e9bf2d3
    .p2align 1, 0x0
W_Slideshow_7e9bf2d3:
    # 'Slideshow'
    .short 83,108,105,100,101,115,104,111,119,0

    .section .rdata,"dr",discard,W_Delete_92e9fb98
    .globl W_Delete_92e9fb98
    .p2align 1, 0x0
W_Delete_92e9fb98:
    # 'Delete'
    .short 68,101,108,101,116,101,0

    .section .rdata,"dr",discard,W_Exit_Full_Screen_Enter_64d1e7cc
    .globl W_Exit_Full_Screen_Enter_64d1e7cc
    .p2align 1, 0x0
W_Exit_Full_Screen_Enter_64d1e7cc:
    # 'Exit Full Screen (Enter)'
    .short 69,120,105,116,32,70,117,108,108,32,83,99,114,101,101,110
    .short 32,40,69,110,116,101,114,41,0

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

    .section .rdata,"dr",discard,W_open_e494eeef
    .globl W_open_e494eeef
    .p2align 1, 0x0
W_open_e494eeef:
    # 'open'
    .short 111,112,101,110,0

    .section .rdata,"dr",discard,W_xImageMachine_a3b5be7f
    .globl W_xImageMachine_a3b5be7f
    .p2align 1, 0x0
W_xImageMachine_a3b5be7f:
    # 'xImageMachine'
    .short 120,73,109,97,103,101,77,97,99,104,105,110,101,0

    .section .rdata,"dr",discard,W_Could_not_save_the_tag_07de71a5
    .globl W_Could_not_save_the_tag_07de71a5
    .p2align 1, 0x0
W_Could_not_save_the_tag_07de71a5:
    # 'Could not save the tag.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,116,97,103,46,0

    .section .rdata,"dr",discard,W_Could_not_save_the_rating_33f56613
    .globl W_Could_not_save_the_rating_33f56613
    .p2align 1, 0x0
W_Could_not_save_the_rating_33f56613:
    # 'Could not save the rating.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,114,97,116,105,110,103,46,0

    .section .rdata,"dr",discard,W_Delete_current_image_b7d649ab
    .globl W_Delete_current_image_b7d649ab
    .p2align 1, 0x0
W_Delete_current_image_b7d649ab:
    # 'Delete current image?'
    .short 68,101,108,101,116,101,32,99,117,114,114,101,110,116,32,105
    .short 109,97,103,101,63,0

    .section .rdata,"dr",discard,W_Could_not_delete_this_image_1cb51a9c
    .globl W_Could_not_delete_this_image_1cb51a9c
    .p2align 1, 0x0
W_Could_not_delete_this_image_1cb51a9c:
    # 'Could not delete this image.'
    .short 67,111,117,108,100,32,110,111,116,32,100,101,108,101,116,101
    .short 32,116,104,105,115,32,105,109,97,103,101,46,0

    .section .rdata,"dr",discard,W_JPEG_comment_saved_losslessly_e0114618
    .globl W_JPEG_comment_saved_losslessly_e0114618
    .p2align 1, 0x0
W_JPEG_comment_saved_losslessly_e0114618:
    # 'JPEG comment saved losslessly.'
    .short 74,80,69,71,32,99,111,109,109,101,110,116,32,115,97,118
    .short 101,100,32,108,111,115,115,108,101,115,115,108,121,46,0

    .section .rdata,"dr",discard,W_Could_not_save_the_comment_54ffe902
    .globl W_Could_not_save_the_comment_54ffe902
    .p2align 1, 0x0
W_Could_not_save_the_comment_54ffe902:
    # 'Could not save the comment.'
    .short 67,111,117,108,100,32,110,111,116,32,115,97,118,101,32,116
    .short 104,101,32,99,111,109,109,101,110,116,46,0

    .section .rdata,"dr",discard,W_BUTTON_474b80ab
    .globl W_BUTTON_474b80ab
    .p2align 1, 0x0
W_BUTTON_474b80ab:
    # 'BUTTON'
    .short 66,85,84,84,79,78,0

    .section .rdata,"dr",discard,W_Could_not_open_this_image_ce4c7db9
    .globl W_Could_not_open_this_image_ce4c7db9
    .p2align 1, 0x0
W_Could_not_open_this_image_ce4c7db9:
    # 'Could not open this image'
    .short 67,111,117,108,100,32,110,111,116,32,111,112,101,110,32,116
    .short 104,105,115,32,105,109,97,103,101,0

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

    .section .rdata,"dr",discard,W_Enter_Browser_Esc_Exit_App_d30a19bd
    .globl W_Enter_Browser_Esc_Exit_App_d30a19bd
    .p2align 1, 0x0
W_Enter_Browser_Esc_Exit_App_d30a19bd:
    # 'Enter: Browser  |  Esc: Exit App'
    .short 69,110,116,101,114,58,32,66,114,111,119,115,101,114,32,32
    .short 124,32,32,69,115,99,58,32,69,120,105,116,32,65,112,112
    .short 0

    .section .rdata,"dr",discard,W_Enter_Esc_Browser_a76e8d03
    .globl W_Enter_Esc_Browser_a76e8d03
    .p2align 1, 0x0
W_Enter_Esc_Browser_a76e8d03:
    # 'Enter/Esc: Browser'
    .short 69,110,116,101,114,47,69,115,99,58,32,66,114,111,119,115
    .short 101,114,0

    .section .rdata,"dr",discard,W_symbol_8feeb8b4
    .globl W_symbol_8feeb8b4
    .p2align 2, 0x0
W_symbol_8feeb8b4:
    # '*'
    .short 42,0

    .section .rdata,"dr",discard,W_d_d_s_s_dx_d_Arrows_Prev_Next_Sc_06cbda0c
    .globl W_d_d_s_s_dx_d_Arrows_Prev_Next_Sc_06cbda0c
    .p2align 1, 0x0
W_d_d_s_s_dx_d_Arrows_Prev_Next_Sc_06cbda0c:
    # '[%d/%d] %s%s  (%dx%d)  |  Arrows: Prev/Next  |  Screen edges: Fly-Out Panels  |  %s'
    .short 91,37,100,47,37,100,93,32,37,115,37,115,32,32,40,37
    .short 100,120,37,100,41,32,32,124,32,32,65,114,114,111,119,115
    .short 58,32,80,114,101,118,47,78,101,120,116,32,32,124,32,32
    .short 83,99,114,101,101,110,32,101,100,103,101,115,58,32,70,108
    .short 121,45,79,117,116,32,80,97,110,101,108,115,32,32,124,32
    .short 32,37,115,0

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

    .section .rdata,"dr",discard,W_File_s_Size_dx_d_s_Bytes_lld_Cam_5a04bf8c
    .globl W_File_s_Size_dx_d_s_Bytes_lld_Cam_5a04bf8c
    .p2align 1, 0x0
W_File_s_Size_dx_d_s_Bytes_lld_Cam_5a04bf8c:
    # 'File: %s\r\nSize: %dx%d (%s)\r\nBytes: %lld\r\nCamera: %s %s\r\nDate: %s\r\nExp: %s  %s  ISO %s\r\nTag: %s  Rating: %d/5'
    .short 70,105,108,101,58,32,37,115,13,10,83,105,122,101,58,32
    .short 37,100,120,37,100,32,40,37,115,41,13,10,66,121,116,101
    .short 115,58,32,37,108,108,100,13,10,67,97,109,101,114,97,58
    .short 32,37,115,32,37,115,13,10,68,97,116,101,58,32,37,115
    .short 13,10,69,120,112,58,32,37,115,32,32,37,115,32,32,73
    .short 83,79,32,37,115,13,10,84,97,103,58,32,37,115,32,32
    .short 82,97,116,105,110,103,58,32,37,100,47,53,0
    .globl _fltused
